unit wbDefinitionsReflection;

{$I wbDefines.inc}

interface

uses
  wbDefinitionsCommon,
  wbInterface;

function wbREFLStringToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbREFLStringToInt(const aString: string; const aElement: IwbElement): Int64;
function wbREFLDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbREFLShouldInclude(aBasePtr: Pointer; aEndPtr: Pointer; const aArray: IwbElement): Boolean;

function wbREFLColor(const aGameDef: TwbGameDefCommon; const aName: string): IwbValueDef;
function wbREFLEffect(const aName: string): IwbValueDef;
function wbREFLFloat(const aName: string; const aDefaultValue: Integer = 0): IwbValueDef;
function wbREFLFormID(const aName: string; const aSigs: TwbSignatures = []): IwbValueDef;
function wbREFLWwiseGUID(const aName: string = 'GUID'): IwbValueDef;

function wbREFLColorEnum : IwbEnumDef;
function wbREFLFloatEnum : IwbEnumDef;

function wbREFLOperationEnum : IwbStringDefFormater;

function wbReflection(const aGameDef: TwbGameDefCommon; const aSig  : TwbSignature;
                      const aData : IwbValueDef = nil)
                                  : IwbRecordMemberDef;

implementation

uses
  System.SysUtils,
  System.Variants,

  wbDefinitionsSignatures,
  wbHelpers;

function wbREFLStringToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  if not Assigned(aElement) then
    Exit('');

  if not (aType in [ctToEditValue, ctToSortKey, ctToStr, ctToSummary, ctCheck]) then
    Exit('');

  if aInt < 0 then begin
    if aType = ctCheck then
      Exit('');
    case aInt of
      Integer($FFFFFF01): Exit('Null');
      Integer($FFFFFF02): Exit('String');
      Integer($FFFFFF03): Exit('List');
      Integer($FFFFFF04): Exit('Map');
      Integer($FFFFFF05): Exit('Ref');
      Integer($FFFFFF08): Exit('Int8');
      Integer($FFFFFF09): Exit('UInt8');
      Integer($FFFFFF0A): Exit('Int16');
      Integer($FFFFFF0B): Exit('UInt16');
      Integer($FFFFFF0C): Exit('Int32');
      Integer($FFFFFF0D): Exit('UInt32');
      Integer($FFFFFF0E): Exit('Int64');
      Integer($FFFFFF0F): Exit('UInt64');
      Integer($FFFFFF10): Exit('Bool');
      Integer($FFFFFF11): Exit('Float');
      Integer($FFFFFF12): Exit('Double');
      Integer($FFFFFF13): Exit('Diff');
    else
      Exit('<Warning: Unknown Type>');
    end;
  end else begin
    var lSubRecord := aElement.ContainingSubRecord;
    if not Assigned(lSubRecord) then
      Exit('');

    var lStringTable := lSubRecord.ElementByPath['String Table\Strings'] as IwbDataContainer;
    if not Assigned(lStringTable) then
      Exit('');

    var lBasePtr : PAnsiChar := lStringTable.DataBasePtr;
    var lEndPtr  : PAnsiChar := lStringTable.DataEndPtr;
    if aInt >= lEndPtr - lBasePtr then
      Exit('<Warning: Offset outside String Table>');
    if aType = ctCheck then
      Exit('');

    var lStringPtr : PAnsiChar := @lBasePtr[aInt];
    var lLength := 0;
    while (lStringPtr + lLength < lEndPtr) and (lStringPtr[lLength] <> #0) do
      Inc(lLength);
    var lString : AnsiString;
    SetString(lString, lStringPtr, lLength);
    Result := string(lString);
  end;
end;

function wbREFLStringToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := 0;
  if aString = '' then
    Exit;

  if not Assigned(aElement) then
    Exit;

  if aString = 'Null'   then Exit($FFFFFF01) else
  if aString = 'String' then Exit($FFFFFF02) else
  if aString = 'List'   then Exit($FFFFFF03) else
  if aString = 'Map'    then Exit($FFFFFF04) else
  if aString = 'Ref'    then Exit($FFFFFF05) else
  if aString = 'Int8'   then Exit($FFFFFF08) else
  if aString = 'UInt8'  then Exit($FFFFFF09) else
  if aString = 'Int16'  then Exit($FFFFFF0A) else
  if aString = 'UInt16' then Exit($FFFFFF0B) else
  if aString = 'Int32'  then Exit($FFFFFF0C) else
  if aString = 'UInt32' then Exit($FFFFFF0D) else
  if aString = 'Int64'  then Exit($FFFFFF0E) else
  if aString = 'UInt64' then Exit($FFFFFF0F) else
  if aString = 'Bool'   then Exit($FFFFFF10) else
  if aString = 'Float'  then Exit($FFFFFF11) else
  if aString = 'Double' then Exit($FFFFFF12) else
  if aString = 'Diff'   then Exit($FFFFFF13) else

  begin
    var lSubRecord := aElement.ContainingSubRecord;
    if not Assigned(lSubRecord) then
      Exit;

    var lStringTable := lSubRecord.ElementByPath['String Table\Strings'] as IwbContainerElementRef;
    if not Assigned(lStringTable) then
      Exit;

    var lTablePtr := (lStringTable as IwbDataContainer).DataBasePtr;
    for var i := 0 to Pred(lStringTable.ElementCount) do begin
      var lString := lStringTable.Elements[i];
      if aString = lString.EditValue then begin
        var lStringPtr := (lString as IwbDataContainer).DataBasePtr;
        Result := Int64(lStringPtr) - Int64(lTablePtr);
        Exit;
      end;
    end;
  end;
end;

function wbREFLDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  var lContainer : IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  Result := lContainer.Elements[0].NativeValue;
end;

function wbREFLShouldInclude(aBasePtr: Pointer; aEndPtr: Pointer; const aArray: IwbElement): Boolean;
begin
  Result := PWord(aBasePtr)^ <> $FFFF;
end;

function wbREFLColor(const aGameDef: TwbGameDefCommon; const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbLenString('Operation', 2)
        .SetFormater(wbREFLOperationEnum)
        .SetDefaultEditValue('Replace'),
      aGameDef.wbFloatRGBA('Value'),
      wbFloat('Blend Amount').SetDefaultNativeValue(1)
    ]).SetSummaryKey([1])
      .IncludeFlag(dfCollapsed)
end;

function wbREFLEffect(const aName: string): IwbValueDef;
begin
  Result :=
    wbStructSK([0], aName, [
      wbREFLFormID('Spell', [SPEL,NULL]),
      wbFloat('Threshold')
    ]).SetSummaryKey([0])
      .IncludeFlag(dfCollapsed);
end;

function wbREFLFloat(const aName: string; const aDefaultValue: Integer = 0): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbLenString('Operation', 2)
        .SetFormater(wbREFLOperationEnum)
        .SetDefaultEditValue('Replace'),
      wbFloat('Value').SetDefaultNativeValue(aDefaultValue),
      wbFloat('Blend Amount').SetDefaultNativeValue(1)
    ]).SetSummaryKey([1])
      .IncludeFlag(dfCollapsed)
end;

function wbREFLFormID(const aName : string;
                      const aSigs : TwbSignatures = [])
                                  : IwbValueDef;
begin
  Result :=
    wbStructSK([1], aName, [
      wbInteger('Data Type', itS32, wbREFLStringToStr, wbREFLStringToInt).SetDefaultEditValue('UInt32'),
      wbFormIDCK(aName, aSigs)
    ]).SetSummaryKey([1])
      .IncludeFlag(dfCollapsed);
end;

function wbREFLWwiseGUID(const aName: string = 'GUID'): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbInteger('Data Type', itS32, wbREFLStringToStr, wbREFLStringToInt).SetDefaultEditValue('UInt32'),
      wbUnknown(8)
    ]);
end;

function wbREFLColorEnum : IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0} 'Red',
    {1} 'Green',
    {2} 'Blue',
    {3} 'Alpha'
    ]);
end;

function wbREFLFloatEnum : IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0} 'Operation',
    {1} 'Value',
    {2} 'Blend Amount'
    ]);
end;

function wbREFLOperationEnum : IwbStringDefFormater;
begin
  Result :=
    wbStringEnum([
    {0} 'Add',
    {1} 'Greater',
    {2} 'Multiply',
    {4} 'Replace'
    ]);
end;

const
  rsBETH = $48544542;
  rsSTRT = $54525453;
  rsTYPE = $45505954;
  rsCLAS = $53414C43;
  rsOBJT = $544A424F;
  rsDIFF = $46464944;
  rsLIST = $5453494C;
  rsMAPC = $4350414D;
  rsUSER = $52455355;
  rsUSRD = $44525355;

type
  TwbReflectionField = packed record
    rfName   : Cardinal;
    rfType   : Cardinal;
    rfOffset : Word;
    rfSize   : Word;
  end;
  PwbReflectionFields = ^TwbReflectionFields;
  TwbReflectionFields = array[Word] of TwbReflectionField;

  TwbReflectionClass = record
    rcName       : Cardinal;
    rcFlags      : Word;
    rcFieldCount : Word;
    rcFields     : PwbReflectionFields;
    rcIsChunkRef : Boolean;
  end;

  TwbReflectionPlace = record
    rpSignature : Cardinal;
    rpClass     : Cardinal;
  end;

  TwbReflectionReader = record
  private const
    rtNull   = $FFFFFF01;
    rtUInt32 = $FFFFFF0D;
    cfUser   = $0004;
    MaxDepth = 64;
    MaxValuesPerByte = 64;
  private
    rrBasePtr    : PByte;
    rrPtr        : PByte;
    rrEndPtr     : PByte;
    rrStrings    : PByte;
    rrStringsEnd : PByte;
    rrClasses    : TArray<TwbReflectionClass>;
    rrClassCount : Integer;
    rrChunkRefs  : Boolean;
    rrIsDiff     : Boolean;
    rrChunks     : Integer;
    rrPlaces     : TArray<TwbReflectionPlace>;
    rrPlaceCount : Integer;
    rrDepth      : Integer;
    rrValuesLeft : Int64;
    rrFormIDs    : TArray<Integer>;
    rrFormIDCount: Integer;

    function StringIs(aOffset: Cardinal; const aText: AnsiString): Boolean;
    function AddClass(aPtr: PByte; aSize: Cardinal): Boolean;
    procedure AddFormID;
    function AddPlace(aSignature: Cardinal; aClass: Cardinal = 0): Boolean;
    procedure ReversePlaces(aFrom: Integer);
    function Skip(aSize: Cardinal): Boolean;
    function ReadCardinal(out aValue: Cardinal): Boolean;
    function ReadField(const aClass: TwbReflectionClass; aIndex: Integer): Boolean;
    function ReadFields(const aClass: TwbReflectionClass): Boolean;
    function ReadValue(aType: Cardinal; aInUserChunk: Boolean = False): Boolean;
    function ReadValues(aKeyType, aType, aCount: Cardinal): Boolean;
    function ReadChunk(const aPlace: TwbReflectionPlace): Boolean;
  public
    function Read(aBasePtr, aEndPtr: Pointer; out aFormIDs: TArray<Integer>): Boolean;
  end;

function TwbReflectionReader.StringIs(aOffset: Cardinal; const aText: AnsiString): Boolean;
begin
  var lLength := Succ(Length(aText));
  Result := Assigned(rrStrings) and (Int64(aOffset) + lLength <= rrStringsEnd - rrStrings) and CompareMem(rrStrings + aOffset, PAnsiChar(aText), lLength);
end;

function TwbReflectionReader.AddClass(aPtr: PByte; aSize: Cardinal): Boolean;
begin
  var lClass: TwbReflectionClass;
  if (aSize < 12) or not Assigned(rrStrings) then
    Exit(False);
  lClass.rcName := PCardinal(aPtr)^;
  lClass.rcFlags := PWord(aPtr + 8)^;
  lClass.rcFieldCount := PWord(aPtr + 10)^;
  lClass.rcFields := Pointer(aPtr + 12);
  if aSize <> 12 + Cardinal(lClass.rcFieldCount) * SizeOf(TwbReflectionField) then
    Exit(False);
  lClass.rcIsChunkRef := StringIs(lClass.rcName, 'NavMeshSplineExtraData::ChunkDataRef');
  rrChunkRefs := rrChunkRefs or lClass.rcIsChunkRef;

  if rrClassCount = Length(rrClasses) then
    SetLength(rrClasses, 16 + 2 * rrClassCount);
  rrClasses[rrClassCount] := lClass;
  Inc(rrClassCount);
  Result := True;
end;

procedure TwbReflectionReader.AddFormID;
begin
  if rrFormIDCount = Length(rrFormIDs) then
    SetLength(rrFormIDs, 4 + 2 * rrFormIDCount);
  rrFormIDs[rrFormIDCount] := rrPtr - rrBasePtr;
  Inc(rrFormIDCount);
end;

function TwbReflectionReader.AddPlace(aSignature, aClass: Cardinal): Boolean;
begin
  Result := rrPlaceCount < rrChunks;
  if Result then begin
    if rrPlaceCount = Length(rrPlaces) then
      SetLength(rrPlaces, 16 + 2 * rrPlaceCount);
    rrPlaces[rrPlaceCount].rpSignature := aSignature;
    rrPlaces[rrPlaceCount].rpClass := aClass;
    Inc(rrPlaceCount);
  end;
end;

procedure TwbReflectionReader.ReversePlaces(aFrom: Integer);
begin
  var lTo := Pred(rrPlaceCount);
  while aFrom < lTo do begin
    var lPlace := rrPlaces[aFrom];
    rrPlaces[aFrom] := rrPlaces[lTo];
    rrPlaces[lTo] := lPlace;
    Inc(aFrom);
    Dec(lTo);
  end;
end;

function TwbReflectionReader.Skip(aSize: Cardinal): Boolean;
begin
  Result := Int64(aSize) <= rrEndPtr - rrPtr;
  if Result then
    Inc(rrPtr, aSize);
end;

function TwbReflectionReader.ReadCardinal(out aValue: Cardinal): Boolean;
begin
  Result := rrEndPtr - rrPtr >= SizeOf(Cardinal);
  if Result then begin
    aValue := PCardinal(rrPtr)^;
    Inc(rrPtr, SizeOf(Cardinal));
  end;
end;

function TwbReflectionReader.ReadField(const aClass: TwbReflectionClass; aIndex: Integer): Boolean;
begin
  var lField := aClass.rcFields^[aIndex];
  if aClass.rcIsChunkRef and (lField.rfType = rtUInt32) and StringIs(lField.rfName, 'RefID') then
    AddFormID;
  Result := ReadValue(lField.rfType);
end;

function TwbReflectionReader.ReadFields(const aClass: TwbReflectionClass): Boolean;
begin
  if not rrIsDiff then begin
    for var lIndex := 0 to Integer(aClass.rcFieldCount) - 1 do
      if not ReadField(aClass, lIndex) then
        Exit(False);
    Exit(True);
  end;

  repeat
    if rrEndPtr - rrPtr < SizeOf(Word) then
      Exit(False);
    var lIndex := PWord(rrPtr)^;
    Inc(rrPtr, SizeOf(Word));
    if lIndex = $FFFF then
      Exit(True);
    if (lIndex >= aClass.rcFieldCount) or not ReadField(aClass, lIndex) then
      Exit(False);
  until False;
end;

function TwbReflectionReader.ReadValue(aType: Cardinal; aInUserChunk: Boolean): Boolean;
begin
  Dec(rrValuesLeft);
  if rrValuesLeft < 0 then
    Exit(False);

  case aType of
    rtNull:
      Exit(True);
    $FFFFFF02:
      Exit((rrEndPtr - rrPtr >= SizeOf(Word)) and Skip(SizeOf(Word) + Cardinal(PWord(rrPtr)^)));
    $FFFFFF03:
      Exit(AddPlace(rsLIST));
    $FFFFFF04:
      Exit(AddPlace(rsMAPC));
    $FFFFFF05: begin
      var lType: Cardinal;
      if not ReadCardinal(lType) then
        Exit(False);
      if lType = rtUInt32 then
        AddFormID;
      if rrDepth >= MaxDepth then
        Exit(False);
      Inc(rrDepth);
      Result := ReadValue(lType);
      Dec(rrDepth);
      Exit;
    end;
    $FFFFFF08, $FFFFFF09, $FFFFFF10:
      Exit(Skip(1));
    $FFFFFF0A, $FFFFFF0B:
      Exit(Skip(2));
    $FFFFFF0C, rtUInt32, $FFFFFF11:
      Exit(Skip(4));
    $FFFFFF0E, $FFFFFF0F, $FFFFFF12:
      Exit(Skip(8));
  end;

  for var lIndex := 0 to Pred(rrClassCount) do
    if rrClasses[lIndex].rcName = aType then begin
      if (rrClasses[lIndex].rcFlags and cfUser <> 0) and not aInUserChunk then
        if rrIsDiff then
          Exit(AddPlace(rsUSRD, aType))
        else
          Exit(AddPlace(rsUSER, aType));
      if rrDepth >= MaxDepth then
        Exit(False);
      Inc(rrDepth);
      Result := ReadFields(rrClasses[lIndex]);
      Dec(rrDepth);
      Exit;
    end;

  Result := False;
end;

function TwbReflectionReader.ReadValues(aKeyType, aType, aCount: Cardinal): Boolean;
begin
  while aCount > 0 do begin
    var lPtr := rrPtr;
    var lPlaceCount := rrPlaceCount;
    if not (ReadValue(aKeyType) and ReadValue(aType)) then
      Exit(False);
    if (rrPtr = lPtr) and (rrPlaceCount = lPlaceCount) then
      Break;
    Dec(aCount);
  end;
  Result := True;
end;

function TwbReflectionReader.ReadChunk(const aPlace: TwbReflectionPlace): Boolean;
begin
  var lType, lKeyType, lCount: Cardinal;
  if not ReadCardinal(lType) then
    Exit(False);

  case aPlace.rpSignature of
    rsOBJT, rsDIFF:
      Result := ReadValue(lType);
    rsLIST:
      Result := ReadCardinal(lCount) and ReadValues(rtNull, lType, lCount);
    rsMAPC: begin
      lKeyType := lType;
      Result := ReadCardinal(lType) and ReadCardinal(lCount) and ReadValues(lKeyType, lType, lCount);
    end;
  else begin
    if lType <> aPlace.rpClass then
      Exit(False);
    var lIsSoundHook := StringIs(lType, 'BGSAudio::WwiseSoundHook');
    while rrEndPtr - rrPtr > SizeOf(Cardinal) do begin
      if not ReadCardinal(lType) then
        Exit(False);
      if lIsSoundHook and (lType = rtUInt32) then
        AddFormID;
      if not ReadValue(lType, True) then
        Exit(False);
    end;
    Result := Skip(SizeOf(Cardinal));
  end;
  end;

  Result := Result and (rrPtr = rrEndPtr);
end;

function TwbReflectionReader.Read(aBasePtr, aEndPtr: Pointer; out aFormIDs: TArray<Integer>): Boolean;

  function HoldsFormIDType(aPtr: PByte): Boolean;
  begin
    Result := True;
    while PByte(aEndPtr) - aPtr >= SizeOf(Cardinal) do begin
      if PCardinal(aPtr)^ = rtUInt32 then
        Exit;
      Inc(aPtr);
    end;
    Result := False;
  end;

begin
  Self := Default(TwbReflectionReader);
  aFormIDs := nil;
  rrBasePtr := aBasePtr;

  var lObjectPtr: PByte := nil;
  var lChunkCount: Cardinal := 0;
  var lStatedChunkCount: Cardinal := 0;
  var lStatedClassCount: Cardinal := 0;
  var lPtr := rrBasePtr;
  while lPtr <> aEndPtr do begin
    if PByte(aEndPtr) - lPtr < 8 then
      Exit(False);
    var lSignature := PCardinal(lPtr)^;
    var lSize := PCardinal(lPtr + 4)^;
    if (lPtr = rrBasePtr) <> (lSignature = rsBETH) then
      Exit(False);
    Inc(lPtr, 8);
    if Int64(lSize) > PByte(aEndPtr) - lPtr then
      Exit(False);
    Inc(lChunkCount);

    case lSignature of
      rsBETH: begin
        if (lSize < 8) or (PCardinal(lPtr)^ <> 4) then
          Exit(False);
        lStatedChunkCount := PCardinal(lPtr + 4)^;
      end;
      rsSTRT: begin
        if Assigned(lObjectPtr) or Assigned(rrStrings) then
          Exit(False);
        rrStrings := lPtr;
        rrStringsEnd := lPtr + lSize;
      end;
      rsTYPE: begin
        if Assigned(lObjectPtr) or (lSize < 4) then
          Exit(False);
        lStatedClassCount := PCardinal(lPtr)^;
      end;
      rsCLAS:
        if Assigned(lObjectPtr) or not AddClass(lPtr, lSize) then
          Exit(False);
      rsOBJT, rsDIFF, rsLIST, rsMAPC, rsUSER, rsUSRD: begin
        if Assigned(lObjectPtr) = ((lSignature = rsOBJT) or (lSignature = rsDIFF)) then
          Exit(False);
        if not Assigned(lObjectPtr) then begin
          lObjectPtr := lPtr - 8;
          rrIsDiff := lSignature = rsDIFF;
        end;
        Inc(rrChunks);
      end;
    else
      Exit(False);
    end;
    Inc(lPtr, lSize);
  end;

  if not Assigned(lObjectPtr) or (lChunkCount <> lStatedChunkCount) or (Cardinal(rrClassCount) <> lStatedClassCount) then
    Exit(False);
  if not rrChunkRefs and not HoldsFormIDType(lObjectPtr) then
    Exit(True);

  rrValuesLeft := Int64(MaxValuesPerByte) * (PByte(aEndPtr) - lObjectPtr);
  lPtr := lObjectPtr;
  AddPlace(PCardinal(lPtr)^);
  while lPtr <> aEndPtr do begin
    if rrPlaceCount = 0 then
      Exit(False);
    Dec(rrPlaceCount);
    var lPlace := rrPlaces[rrPlaceCount];
    if lPlace.rpSignature <> PCardinal(lPtr)^ then
      Exit(False);

    var lFirstPlace := rrPlaceCount;
    rrPtr := lPtr + 8;
    rrEndPtr := rrPtr + PCardinal(lPtr + 4)^;
    if not ReadChunk(lPlace) then
      Exit(False);
    ReversePlaces(lFirstPlace);
    lPtr := rrEndPtr;
  end;

  Result := rrPlaceCount = 0;
  if Result then
    aFormIDs := Copy(rrFormIDs, 0, rrFormIDCount);
end;

function wbReflectionFormIDs(aBasePtr, aEndPtr: Pointer; out aOffsets: TArray<Integer>): Boolean;
begin
  var lReader: TwbReflectionReader;
  Result := lReader.Read(aBasePtr, aEndPtr, aOffsets);
end;

function wbReflection(const aGameDef: TwbGameDefCommon; const aSig  : TwbSignature;
                      const aData : IwbValueDef = nil)
                                  : IwbRecordMemberDef;
begin
  var lBoolean := False;
  if not Assigned(aData) then
    lBoolean := True;

  Result :=
    wbSubRecord(aSig, 'Reflection', wbStruct('', [
      wbStruct('Reflection Header', [
        wbString('Signature', 4).SetDefaultEditValue('BETH'),
        wbInteger('Data Size', itU32).SetDefaultNativeValue(8),
        wbInteger('Version', itU32),
        wbInteger('Chunk Count', itU32)
      ]).IncludeFlag(dfFastAssign)
        .IncludeFlag(dfInternalEditOnly),
      wbStruct('String Table', [
        wbString('Signature', 4).SetDefaultEditValue('STRT'),
        wbInteger('Data Size', itU32),
        wbArray('Strings',
          wbString('String')
        ).SetShouldInclude(function(aBasePtr: Pointer; aEndPtr: Pointer; const aArray: IwbElement): Boolean
         begin
           Result := (NativeUInt(aEndPtr) - NativeUInt(aBasePtr) < 4) or (PLongWord(aBasePtr)^ <> $45505954);
         end).IncludeFlag(dfNoStringListTerminator)
      ]).SetSummaryKey([2])
        .IncludeFlag(dfCollapsed)
        .IncludeFlag(dfInternalEditOnly),
      wbStruct('Type', [
        wbString('Signature', 4).SetDefaultEditValue('TYPE'),
        wbInteger('Data Size', itU32).SetDefaultNativeValue(4),
        wbInteger('Class Count', itU32)
      ]).SetSummaryKey([2])
        .SetSummaryMemberPrefixSuffix(2, 'Class Count: ', '')
        .IncludeFlag(dfCollapsed)
        .IncludeFlag(dfInternalEditOnly),
      wbArray('Classes',
        wbStruct('Class', [
          wbString('Signature', 4).SetDefaultEditValue('CLAS'),
          wbInteger('Data Size', itU32),
          wbInteger('Class Name', itS32, wbREFLStringToStr, wbREFLStringToInt),
          wbInteger('Form', itS32, wbREFLStringToStr, wbREFLStringToInt),
          wbInteger('Flags', itU16,
            wbFlags(wbSparseFlags([
            2, 'User',
            3, 'Struct'
            ], False, 4))
          ).IncludeFlag(dfCollapsed, clpFlags in aGameDef.DefineOptions.Collapse),
          wbArray('Fields',
            wbStruct('Field', [
              wbInteger('Field Name', itS32, wbREFLStringToStr, wbREFLStringToInt),
              wbInteger('Field Type', itS32, wbREFLStringToStr, wbREFLStringToInt),
              wbInteger('Offset', itU16),
              wbInteger('Size', itU16)
            ]).SetSummaryKey([0])
              .IncludeFlag(dfCollapsed),
          -2).IncludeFlag(dfCollapsed)
        ]).SetSummaryKey([2])
          .IncludeFlag(dfCollapsed)
      ).SetCountPath('Type\Class Count', True)
       .IncludeFlag(dfCollapsed)
       .IncludeFlag(dfInternalEditOnly),
      IfThen(lBoolean, wbUnknown(0), nil),
      aData
    ]).SetStoredFormIDs(wbReflectionFormIDs)).IncludeFlag(dfCanContainReflection)
      .IncludeFlag(dfFastAssign)
      .IncludeFlag(dfIsReflection);
end;

end.
