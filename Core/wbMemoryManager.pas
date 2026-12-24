{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbMemoryManager;

{$O+}{$R-}{$Q-}

interface

{$IFDEF CPUX64}
function wbSmallBlockBytesInUse: Int64;
function wbSmallBlockBytesReserved: Int64;
function wbLargeBlockBytesInUse: Int64;
{$ENDIF}

implementation

{$IFDEF CPUX64}

uses
  Winapi.Windows;

const
  cMinSmall   = 32;
  cMaxSmall   = 16384;
  cSteps      = cMaxSmall div 16;
  cClassCount = 71;
  cSpanSize   = 65536;
  cChunkSize  = 64 * cSpanSize;
  cBatchBytes = 16384;
  cMaxBatch   = 128;
  cMaxMedium  = 4 * cSpanSize;
  cMaxKept    = 16 * cSpanSize;
  cLargeClass = 255;
  cKeptSizes  = 8;
  cFreeMark   = NativeUInt($5BADF00D9E3779B9);

type
  PFreeBlock = ^TFreeBlock;
  TFreeBlock = record
    fbNext      : PFreeBlock;
    fbMark      : NativeUInt;
    fbNextBatch : PFreeBlock;
  end;

  PLargeBlock = ^TLargeBlock;
  TLargeBlock = record
    lbSize : NativeInt;
    lbMark : NativeUInt;
  end;

  PClassCache = ^TClassCache;
  TClassCache = record
    ccFree  : PFreeBlock;
    ccSpare : PFreeBlock;
    ccCount : NativeInt;
  end;

  PThreadCache = ^TThreadCache;
  TThreadCache = record
    tcClasses    : array[1..cClassCount] of TClassCache;
    tcLarge      : array[0..Pred(cKeptSizes)] of PLargeBlock;
    tcNext       : PThreadCache;
    tcNextUnused : PThreadCache;
  end;

  PCentral = ^TCentral;
  TCentral = record
    ceLock    : NativeInt;
    ceBatches : PFreeBlock;
    ceLoose   : PFreeBlock;
    cePos     : PByte;
    ceEnd     : PByte;
    ceCarved  : NativeInt;
    ceFree    : NativeInt;
    cePadding : array[0..8] of NativeInt;
  end;

  PSpanClasses = ^TSpanClasses;
  TSpanClasses = array[0..$FFFF] of Byte;

  TFlsCallback = procedure(aData: Pointer); stdcall;

var
  _RtlManager   : TMemoryManagerEx;
  _ClassOfStep  : array[0..cSteps] of Byte;
  _ClassSize    : array[1..cClassCount] of NativeInt;
  _BatchCount   : array[1..cClassCount] of NativeInt;
  _Central      : array[1..cClassCount] of TCentral;
  _SpanClasses  : array[0..$7FFF] of PSpanClasses;
  _SpanLock     : NativeInt;
  _ChunkPos     : PByte;
  _ChunkEnd     : PByte;
  _ChunkCount   : NativeInt;
  _LargeInUse   : Int64;
  _Caches       : PThreadCache;
  _UnusedCaches : PThreadCache;
  _FlsIndex     : Cardinal;
  _Ending       : Boolean;

threadvar
  _Cache : PThreadCache;

function FlsAlloc(aCallback: TFlsCallback): Cardinal; stdcall; external kernel32;
function FlsGetValue(aIndex: Cardinal): Pointer; stdcall; external kernel32;
function FlsSetValue(aIndex: Cardinal; aData: Pointer): BOOL; stdcall; external kernel32;

procedure Lock(var aLock: NativeInt);
var
  lSpins : Integer;
begin
  lSpins := 0;
  while AtomicExchange(aLock, 1) <> 0 do
    repeat
      if lSpins < 100 then begin
        YieldProcessor;
        Inc(lSpins);
      end else
        SwitchToThread;
    until aLock = 0;
end;

procedure Unlock(var aLock: NativeInt); inline;
begin
  AtomicExchange(aLock, 0);
end;

function SetClassOf(aSpan: Pointer; aClass: Byte): Boolean;
var
  lClasses : PSpanClasses;
begin
  lClasses := _SpanClasses[NativeUInt(aSpan) shr 32];
  if not Assigned(lClasses) then begin
    lClasses := VirtualAlloc(nil, SizeOf(TSpanClasses), MEM_RESERVE or MEM_COMMIT, PAGE_READWRITE);
    if not Assigned(lClasses) then
      Exit(False);
    _SpanClasses[NativeUInt(aSpan) shr 32] := lClasses;
  end;
  lClasses[(NativeUInt(aSpan) shr 16) and $FFFF] := aClass;
  Result := True;
end;

function NewSpan(aClass: Integer): PByte;
begin
  Result := nil;
  Lock(_SpanLock);
  if _ChunkPos = _ChunkEnd then begin
    _ChunkPos := VirtualAlloc(nil, cChunkSize, MEM_RESERVE or MEM_COMMIT, PAGE_READWRITE);
    _ChunkEnd := _ChunkPos;
    if Assigned(_ChunkPos) then begin
      Inc(_ChunkEnd, cChunkSize);
      Inc(_ChunkCount);
    end;
  end;
  if (_ChunkPos <> _ChunkEnd) and SetClassOf(_ChunkPos, aClass) then begin
    Result := _ChunkPos;
    Inc(_ChunkPos, cSpanSize);
  end;
  Unlock(_SpanLock);
end;

function KeptSizeIndex(aBytes: NativeInt): Integer; inline;
begin
  if aBytes <= 8 * cSpanSize then
    Result := (aBytes - cMaxMedium - 1) div cSpanSize
  else
    Result := 4 + (aBytes - 8 * cSpanSize - 1) div (2 * cSpanSize);
end;

function KeptSize(aIndex: Integer): NativeInt; inline;
begin
  if aIndex < 4 then
    Result := cMaxMedium + Succ(aIndex) * cSpanSize
  else
    Result := 8 * cSpanSize + (aIndex - 3) * 2 * cSpanSize;
end;

function NewLargeBlock(aSize: NativeInt): Pointer;
var
  lSize    : NativeUInt;
  lBlock   : PLargeBlock;
  lIsKnown : Boolean;
begin
  lSize := NativeUInt(aSize) + SizeOf(TLargeBlock);
  if lSize <= cMaxKept then
    lSize := KeptSize(KeptSizeIndex(lSize))
  else
    lSize := (lSize + Pred(cSpanSize)) and not NativeUInt(Pred(cSpanSize));
  lBlock := VirtualAlloc(nil, lSize, MEM_RESERVE or MEM_COMMIT, PAGE_READWRITE);
  if not Assigned(lBlock) then
    Exit(nil);
  Lock(_SpanLock);
  lIsKnown := SetClassOf(lBlock, cLargeClass);
  Unlock(_SpanLock);
  if not lIsKnown then begin
    VirtualFree(lBlock, 0, MEM_RELEASE);
    Exit(nil);
  end;
  lBlock.lbSize := lSize - SizeOf(TLargeBlock);
  AtomicIncrement(_LargeInUse, lBlock.lbSize);
  Result := PByte(lBlock) + SizeOf(TLargeBlock);
end;

procedure ReleaseLargeBlock(aBlock: PLargeBlock);
begin
  if not Assigned(aBlock) then
    Exit;
  // Once it is released, Windows can give its address to another thread.
  SetClassOf(aBlock, 0);
  VirtualFree(aBlock, 0, MEM_RELEASE);
end;

procedure ReturnCache(aCache: PThreadCache);
begin
  Lock(_SpanLock);
  aCache.tcNextUnused := _UnusedCaches;
  _UnusedCaches := aCache;
  Unlock(_SpanLock);
end;

function NewCache: PThreadCache;
begin
  Result := FlsGetValue(_FlsIndex);
  if not Assigned(Result) then begin
    Lock(_SpanLock);
    Result := _UnusedCaches;
    if Assigned(Result) then
      _UnusedCaches := Result.tcNextUnused;
    Unlock(_SpanLock);
    if not Assigned(Result) then begin
      Result := VirtualAlloc(nil, SizeOf(TThreadCache), MEM_RESERVE or MEM_COMMIT, PAGE_READWRITE);
      if not Assigned(Result) then
        Exit;
      Lock(_SpanLock);
      Result.tcNext := _Caches;
      _Caches := Result;
      Unlock(_SpanLock);
    end;
    if not FlsSetValue(_FlsIndex, Result) then begin
      ReturnCache(Result);
      Exit(nil);
    end;
  end;
  _Cache := Result;
end;

procedure GiveBatch(aClass: Integer; aFirst: PFreeBlock);
begin
  with _Central[aClass] do begin
    Lock(ceLock);
    aFirst.fbNextBatch := ceBatches;
    ceBatches := aFirst;
    Inc(ceFree, _BatchCount[aClass]);
    Unlock(ceLock);
  end;
end;

procedure GiveLoose(aClass: Integer; aFirst: PFreeBlock; aCount: NativeInt);
var
  lLast : PFreeBlock;
begin
  if not Assigned(aFirst) then
    Exit;
  lLast := aFirst;
  while Assigned(lLast.fbNext) do
    lLast := lLast.fbNext;
  with _Central[aClass] do begin
    Lock(ceLock);
    lLast.fbNext := ceLoose;
    ceLoose := aFirst;
    Inc(ceFree, aCount);
    Unlock(ceLock);
  end;
end;

procedure ReleaseCache(aData: Pointer); stdcall;
var
  lCache : PThreadCache;
begin
  // ExitProcess ends the other threads first, whatever lock one of them holds, and then runs this for the thread that called it.
  if _Ending or (GetCurrentThreadId = MainThreadID) then
    Exit;
  lCache := aData;
  if not Assigned(lCache) then
    Exit;
  _Cache := nil;
  FlsSetValue(_FlsIndex, nil);
  for var lClass := 1 to cClassCount do
    with lCache.tcClasses[lClass] do begin
      if Assigned(ccSpare) then
        GiveBatch(lClass, ccSpare);
      GiveLoose(lClass, ccFree, ccCount);
      ccSpare := nil;
      ccFree := nil;
      ccCount := 0;
    end;
  for var lIndex := 0 to Pred(cKeptSizes) do begin
    ReleaseLargeBlock(lCache.tcLarge[lIndex]);
    lCache.tcLarge[lIndex] := nil;
  end;
  ReturnCache(lCache);
end;

function TakeBatch(aClass: Integer; out aCount: NativeInt): PFreeBlock;
var
  lBatch : NativeInt;
  lSize  : NativeInt;
  lBlock : PFreeBlock;
begin
  lBatch := _BatchCount[aClass];
  lSize := _ClassSize[aClass];
  with _Central[aClass] do begin
    Lock(ceLock);

    Result := ceBatches;
    if Assigned(Result) then begin
      ceBatches := Result.fbNextBatch;
      Dec(ceFree, lBatch);
      Unlock(ceLock);
      aCount := lBatch;
      Exit;
    end;

    Result := ceLoose;
    if Assigned(Result) then begin
      aCount := 1;
      lBlock := Result;
      while (aCount < lBatch) and Assigned(lBlock.fbNext) do begin
        lBlock := lBlock.fbNext;
        Inc(aCount);
      end;
      ceLoose := lBlock.fbNext;
      lBlock.fbNext := nil;
      Dec(ceFree, aCount);
      Unlock(ceLock);
      Exit;
    end;

    aCount := (ceEnd - cePos) div lSize;
    if aCount < 1 then begin
      cePos := NewSpan(aClass);
      ceEnd := cePos;
      if not Assigned(cePos) then begin
        Unlock(ceLock);
        Exit;
      end;
      Inc(ceEnd, cSpanSize);
      aCount := cSpanSize div lSize;
    end;
    if aCount > lBatch then
      aCount := lBatch;
    Result := PFreeBlock(cePos);
    Inc(cePos, aCount * lSize);
    Inc(ceCarved, aCount);
    Unlock(ceLock);
  end;

  lBlock := Result;
  for var lIndex := 2 to aCount do begin
    lBlock.fbNext := PFreeBlock(PByte(lBlock) + lSize);
    lBlock.fbMark := cFreeMark xor NativeUInt(lBlock);
    lBlock := lBlock.fbNext;
  end;
  lBlock.fbNext := nil;
  lBlock.fbMark := cFreeMark xor NativeUInt(lBlock);
end;

function RefillAndGet(aCache: PClassCache; aClass: Integer): Pointer;
var
  lFirst : PFreeBlock;
  lCount : NativeInt;
begin
  lFirst := aCache.ccSpare;
  if Assigned(lFirst) then begin
    aCache.ccSpare := nil;
    lCount := _BatchCount[aClass];
  end else begin
    lFirst := TakeBatch(aClass, lCount);
    if not Assigned(lFirst) then
      Exit(nil);
  end;
  aCache.ccFree := lFirst.fbNext;
  aCache.ccCount := Pred(lCount);
  lFirst.fbMark := 0;
  Result := lFirst;
end;

function LargeGetMem(aSize: NativeInt): Pointer;
var
  lCache : PThreadCache;
  lBlock : PLargeBlock;
  lIndex : Integer;
begin
  if aSize <= cMaxMedium then
    Exit(_RtlManager.GetMem(aSize));
  lCache := _Cache;
  if Assigned(lCache) and (aSize <= cMaxKept - SizeOf(TLargeBlock)) then begin
    lIndex := KeptSizeIndex(aSize + SizeOf(TLargeBlock));
    lBlock := lCache.tcLarge[lIndex];
    if Assigned(lBlock) then begin
      lCache.tcLarge[lIndex] := nil;
      lBlock.lbMark := 0;
      AtomicIncrement(_LargeInUse, lBlock.lbSize);
      Exit(PByte(lBlock) + SizeOf(TLargeBlock));
    end;
  end;
  Result := NewLargeBlock(aSize);
end;

function SmallGetMem(aSize: NativeInt): Pointer;
var
  lCache : PThreadCache;
  lClass : PClassCache;
  lIndex : Integer;
begin
  if NativeUInt(Pred(aSize)) >= cMaxSmall then
    Exit(LargeGetMem(aSize));
  lCache := _Cache;
  if not Assigned(lCache) then begin
    lCache := NewCache;
    if not Assigned(lCache) then
      Exit(nil);
  end;
  lIndex := _ClassOfStep[(aSize + 15) shr 4];
  lClass := @lCache.tcClasses[lIndex];
  Result := lClass.ccFree;
  if not Assigned(Result) then
    Exit(RefillAndGet(lClass, lIndex));
  lClass.ccFree := PFreeBlock(Result).fbNext;
  Dec(lClass.ccCount);
  PFreeBlock(Result).fbMark := 0;
end;

function ClassOf(aBlock: Pointer): Integer; inline;
var
  lClasses : PSpanClasses;
begin
  Result := 0;
  lClasses := _SpanClasses[(NativeUInt(aBlock) shr 32) and $7FFF];
  if Assigned(lClasses) then
    Result := lClasses[(NativeUInt(aBlock) shr 16) and $FFFF];
end;

function LargeFreeMem(aBlock: Pointer): Integer;
var
  lCache    : PThreadCache;
  lBlock    : PLargeBlock;
  lReleased : PLargeBlock;
begin
  lBlock := Pointer(PByte(aBlock) - SizeOf(TLargeBlock));
  if lBlock.lbMark = cFreeMark xor NativeUInt(lBlock) then
    Exit(1);
  AtomicDecrement(_LargeInUse, lBlock.lbSize);
  lReleased := lBlock;
  lCache := _Cache;
  if Assigned(lCache) and (lBlock.lbSize < cMaxKept) then begin
    var lIndex := KeptSizeIndex(lBlock.lbSize + SizeOf(TLargeBlock));
    lReleased := lCache.tcLarge[lIndex];
    lBlock.lbMark := cFreeMark xor NativeUInt(lBlock);
    lCache.tcLarge[lIndex] := lBlock;
  end;
  ReleaseLargeBlock(lReleased);
  Result := 0;
end;

function SmallFreeMem(aBlock: Pointer): Integer;
var
  lCache : PThreadCache;
  lClass : PClassCache;
  lIndex : Integer;
begin
  lIndex := ClassOf(aBlock);
  if lIndex = 0 then
    Exit(_RtlManager.FreeMem(aBlock));
  if lIndex = cLargeClass then
    Exit(LargeFreeMem(aBlock));
  if PFreeBlock(aBlock).fbMark = cFreeMark xor NativeUInt(aBlock) then
    Exit(1);
  lCache := _Cache;
  if not Assigned(lCache) then begin
    lCache := NewCache;
    if not Assigned(lCache) then begin
      PFreeBlock(aBlock).fbNext := nil;
      PFreeBlock(aBlock).fbMark := cFreeMark xor NativeUInt(aBlock);
      GiveLoose(lIndex, aBlock, 1);
      Exit(0);
    end;
  end;
  lClass := @lCache.tcClasses[lIndex];
  if lClass.ccCount = _BatchCount[lIndex] then begin
    if Assigned(lClass.ccSpare) then
      GiveBatch(lIndex, lClass.ccSpare);
    lClass.ccSpare := lClass.ccFree;
    lClass.ccFree := nil;
    lClass.ccCount := 0;
  end;
  PFreeBlock(aBlock).fbNext := lClass.ccFree;
  PFreeBlock(aBlock).fbMark := cFreeMark xor NativeUInt(aBlock);
  lClass.ccFree := aBlock;
  Inc(lClass.ccCount);
  Result := 0;
end;

function SmallReallocMem(aBlock: Pointer; aSize: NativeInt): Pointer;
var
  lIndex : Integer;
  lOld   : NativeInt;
  lNew   : NativeInt;
begin
  lIndex := ClassOf(aBlock);
  if lIndex = 0 then
    Exit(_RtlManager.ReallocMem(aBlock, aSize));

  if lIndex = cLargeClass then
    lOld := PLargeBlock(PByte(aBlock) - SizeOf(TLargeBlock)).lbSize
  else
    lOld := _ClassSize[lIndex];
  lNew := aSize;
  if aSize <= lOld then begin
    if (aSize >= lOld div 2) or (lOld <= 64) then
      Exit(aBlock);
  end else begin
    lNew := lOld + lOld div 4 + 16;
    if lNew < aSize then
      lNew := aSize;
  end;

  Result := SmallGetMem(lNew);
  if not Assigned(Result) then
    Exit;
  if aSize < lOld then
    Move(aBlock^, Result^, aSize)
  else
    Move(aBlock^, Result^, lOld);
  SmallFreeMem(aBlock);
end;

function SmallAllocMem(aSize: NativeInt): Pointer;
begin
  if NativeUInt(Pred(aSize)) >= cMaxSmall then
    if aSize > cMaxMedium then
      Exit(NewLargeBlock(aSize))
    else
      Exit(_RtlManager.AllocMem(aSize));
  Result := SmallGetMem(aSize);
  if Assigned(Result) then
    FillChar(Result^, aSize, 0);
end;

function wbSmallBlockBytesInUse: Int64;
var
  lCache : PThreadCache;
begin
  Result := 0;
  for var lClass := 1 to cClassCount do begin
    var lCount := _Central[lClass].ceCarved - _Central[lClass].ceFree;
    lCache := _Caches;
    while Assigned(lCache) do begin
      Dec(lCount, lCache.tcClasses[lClass].ccCount);
      if Assigned(lCache.tcClasses[lClass].ccSpare) then
        Dec(lCount, _BatchCount[lClass]);
      lCache := lCache.tcNext;
    end;
    Inc(Result, lCount * _ClassSize[lClass]);
  end;
end;

function wbSmallBlockBytesReserved: Int64;
begin
  Result := Int64(_ChunkCount) * cChunkSize;
end;

function wbLargeBlockBytesInUse: Int64;
begin
  Result := _LargeInUse;
end;

procedure InitClasses;
var
  lSize  : NativeInt;
  lStep  : NativeInt;
  lClass : Integer;
  lFrom  : Integer;
begin
  lSize := cMinSmall - 16;
  lStep := 16;
  lFrom := 0;
  for lClass := 1 to cClassCount do begin
    Inc(lSize, lStep);
    _ClassSize[lClass] := lSize;
    _BatchCount[lClass] := cBatchBytes div lSize;
    if _BatchCount[lClass] < 2 then
      _BatchCount[lClass] := 2;
    if _BatchCount[lClass] > cMaxBatch then
      _BatchCount[lClass] := cMaxBatch;
    while lFrom < lSize div 16 do begin
      Inc(lFrom);
      _ClassOfStep[lFrom] := lClass;
    end;
    if (lSize >= 512) and (lSize and Pred(lSize) = 0) then
      lStep := lSize div 8;
  end;
end;

procedure Install;
var
  lManager : TMemoryManagerEx;
begin
  InitClasses;
  _FlsIndex := FlsAlloc(ReleaseCache);
  if _FlsIndex = High(Cardinal) then
    Exit;
  GetMemoryManager(_RtlManager);
  lManager := _RtlManager;
  lManager.GetMem := SmallGetMem;
  lManager.FreeMem := SmallFreeMem;
  lManager.ReallocMem := SmallReallocMem;
  lManager.AllocMem := SmallAllocMem;
  SetMemoryManager(lManager);
end;
{$ENDIF}

initialization
  NeverSleepOnMMThreadContention := True;
{$IFDEF CPUX64}
  Install;

finalization
  _Ending := True;
{$ENDIF}

end.
