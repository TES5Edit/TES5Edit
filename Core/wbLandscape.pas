{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbLandscape;

{$I wbDefines.inc}

interface

uses
  System.Classes,
  System.Generics.Collections,
  System.SysUtils,

  wbInterface;

const
  cLandCells   = 17 * 17;
  cLandSquares = 16 * 16;
  cLandMap     = 9;

type
  TLandPart = (lpHeights, lpColors, lpTextures, lpBase);

  TLandLayout = record
    Points     : Integer; // in a row, and in a column
    HasSquares : Boolean; // one texture a square, by a number that counts in the own plugin, where the others have layers
    constructor Create(aGameDef: TwbGameDef);
    function Count: Integer;
  end;

  TLandOpacity = packed record
    loPosition : Word;
    loUnused   : Word;
    loOpacity  : Single;
  end;

  TLandLayer = class
  public
    Quadrant : Integer;
    Number   : Integer;
    Texture  : Cardinal;
    Element  : IwbElement;
    Stored   : array[0..Pred(cLandCells)] of TLandOpacity;
    Kept     : array[0..Pred(cLandCells)] of Byte; // as a kit keeps an opacity: whole 255ths, cut off
    function Read(const aBytes: TBytes): Boolean;
  end;

  TLandBase = record
    Texture : Cardinal;
    Element : IwbElement;
  end;

  TwbLandscapeMerge = class;

  TLandVersion = class
  private
    lvMerge   : TwbLandscapeMerge;
    lvLeftOut : string;
    procedure Read(aIsWhole: Boolean);
    procedure ReadSquares;
    procedure ReadLayers(const aRecord: IwbContainerElementRef);
  public
    Rec     : IwbMainRecord;
    Flags   : Cardinal;
    HasFlags : Boolean;
    Offset  : Single;
    Rest    : TBytes;
    Heights : TArray<Single>;
    Normals : TBytes;
    Colors  : TBytes;
    Others  : TBytes;
    Map     : TBytes;
    Squares : TArray<string>;
    HasList : Boolean;
    Bases   : array[0..3] of TLandBase;
    Layers  : TObjectList<TLandLayer>;
    constructor Create(aMerge: TwbLandscapeMerge; const aRecord: IwbMainRecord; aIsWhole: Boolean);
    destructor Destroy; override;
    procedure LetGo;
    function LayerOf(aQuadrant: Integer; aTexture: Cardinal): TLandLayer;
  end;

  TLandLayerPlan = record
    Texture : Cardinal;
    Donor   : Integer;
  end;

  // one landscape with all its versions; without IsPlanned a neighbor that is only read
  TLandscape = class
  strict private
    type
      TSame = reference to function(aLeft, aRight: Integer): Boolean;
  strict private
    lsMerge      : TwbLandscapeMerge;
    lsPoints     : Integer;
    lsKnows      : TArray<TArray<Boolean>>;
    lsHeads      : TArray<TArray<Integer>>;
    lsForm       : IwbMainRecord; // what is copied
    lsNeighbors  : array[-1..1, -1..1] of TLandscape;
    lsHasNeighbors : Boolean;
    lsSources    : TArray<Integer>;
    lsBases      : array[0..3] of Integer;
    lsLayers     : array[0..3] of TArray<TLandLayerPlan>;
    lsOverlaps   : array[TLandPart] of Integer;
    lsInvolved   : array[TLandPart] of TArray<Boolean>;
    lsJoined     : TBytes;
    lsPresent    : TLandVersion;
    lsIsPresentRead : Boolean;
    function LiveClaims(const aSame: TSame): TArray<Integer>;
    function Settled(aPart: TLandPart; const aSame: TSame): Integer;
    function SamePaint(aPoint, aLeft, aRight: Integer): Boolean;
    procedure KeepLine;
    procedure FindForm;
    procedure PlanPaint;
    procedure PlanSquares;
    procedure PlanMap;
    procedure PlanLayers;
    function LayersRefusal: string;
    function Current: TLandVersion;
    function Standing: TLandVersion;
    function FinalHeight(aRow, aColumn: Integer; out aHeight: Single): Boolean;
    function SeenHeight(aVersion, aRow, aColumn: Integer; out aHeight: Single): Boolean;
    function Fits(aVersion, aPoint: Integer): Boolean;
    procedure Compute(aPoint: Integer; var aInto: TBytes);
    function Encoded: TBytes;
    function MissingParents: TDynMainRecords;
    procedure WriteLayers(const aRecord: IwbMainRecord);
    procedure BringTextures;
    function Numbers: TBytes;
  public
    Master    : IwbMainRecord;
    Versions  : TObjectList<TLandVersion>;
    Present   : IwbMainRecord; // what the target holds, where that is no version
    World     : IwbMainRecord;
    Cell      : IwbMainRecord;
    Grid      : TwbGridCell;
    HasGrid   : Boolean;
    IsPlanned : Boolean;
    IsNeeded  : Boolean;
    IsWritten : Boolean;
    IsRemoved : Boolean; // made anew, the target keeps no version of it
    IsCellRemoved : Boolean; // nor of its cell, which holds nothing else
    IsThere   : Boolean; // the target holds the result already
    IsFailed  : Boolean;
    LeftOut   : string;
    Heights   : TArray<Single>;
    Colors    : TBytes;
    Normals   : TBytes;
    Map       : TBytes;
    IsKept    : Boolean; // plugins have landscapes of their own there: the target's is not taken for an old result
    Gaps      : Integer;
    constructor Create(aMerge: TwbLandscapeMerge; const aMaster: IwbMainRecord; aIsPlanned: Boolean);
    destructor Destroy; override;
    function Winner: TLandVersion;
    function HoldsResult(const aRecord: IwbMainRecord): Boolean;
    function FinalFlags: Cardinal;
    function Name: string;
    function HasOverlap: Boolean;
    function OverlapText: string;
    procedure Plan;
    procedure PlanNormals;
    procedure JoinBorders;
    procedure TakeJoined;
    procedure LetGo;
    procedure ReportMasters(aMasters: TwbFilesSet);
    procedure Write;
  end;

  /// <summary>Combines what the versions of landscapes changed into one override each. Nothing is written before Write.</summary>
  TwbLandscapeMerge = class
  strict private
    type
      TPalette = TDictionary<Int64, IwbMainRecord>;
  strict private
    lmLayout     : TLandLayout;
    lmPalettes   : TObjectDictionary<Pointer, TPalette>;
    lmTarget     : IwbFile;
    lmAnew       : Boolean;
    lmReport     : TProc<string>;
    lmPlanned    : TObjectList<TLandscape>;
    lmRead       : TObjectList<TLandscape>;
    lmByRecord   : TDictionary<Cardinal, TLandscape>;
    lmNeighbors  : TDictionary<string, TLandscape>;
    lmCodec      : IwbSubRecordCodec;
    lmUnread     : Integer;
    lmRenewed    : TList<IwbMainRecord>;
    procedure PlanParents;
    class function LandAt(const aBeside: IwbMainRecord; const aGrid: TwbGridCell): IwbMainRecord; static;
    function LandBelow(const aWorld: IwbMainRecord; const aGrid: TwbGridCell): IwbMainRecord;
  protected
    procedure Report(const aText: string);
    property Layout: TLandLayout read lmLayout;
    function PaletteOf(const aFile: IwbFile): TPalette;
    function TextureNamed(const aFile: IwbFile; const aName: string; out aNumber: Int64): IwbMainRecord;
    procedure Bring(const aTexture: IwbMainRecord);
    procedure ForgetPalette(const aFile: IwbFile);
    function NeighborAt(const aLand, aWorld: IwbMainRecord; const aGrid: TwbGridCell): TLandscape;
    property Codec: IwbSubRecordCodec read lmCodec;
    function IsTarget(const aFile: IwbFile): Boolean;
    function WinnerBelowTarget(const aRecord: IwbMainRecord): IwbMainRecord;
    function IsDeletedInTheEnd(const aRecord: IwbMainRecord; out aBy: IwbMainRecord): Boolean;
    property Target: IwbFile read lmTarget;
    property IsAnew: Boolean read lmAnew;
  public
    /// <param name="aTarget">The file that will take the results, nil where it is not there yet.</param>
    /// <param name="aAnew">The versions aTarget holds already are no changes of their own, but replaced.</param>
    constructor Create(const aTarget: IwbFile; aAnew: Boolean; const aReport: TProc<string>);
    destructor Destroy; override;
    /// <summary>The landscapes that aElement is or holds and that more than one plugin overrides, each by its master, once; with aHeldBy instead those that only that plugin overrides.</summary>
    class procedure Collect(const aElement: IwbElement; aInto: TList<IwbMainRecord>; aKnown: THashSet<Pointer>; const aHeldBy: IwbFile = nil); static;
    class function IsSupported(aGameDef: TwbGameDef): Boolean; static;
    /// <summary>Whether landscapes can stand in aElement or below it, by its kind alone.</summary>
    class function MayHold(const aElement: IwbElement): Boolean; static;
    class function VersionsOf(const aMaster: IwbMainRecord): TDynMainRecords; static;
    procedure Plan(aLandscapes: TList<IwbMainRecord>);
    function NeededCount(aWithOverlap: Boolean): Integer;
    function LeftOutCount: Integer;
    function HasWork(aWithOverlaps: Boolean): Boolean;
    function Write(const aTarget: IwbFile; aWithOverlaps: Boolean): Integer;
    /// <summary>What became of the landscapes, in numbers.</summary>
    function Summary: string;
  end;

implementation

uses
  System.Math,

  wbDefinitionsCommon;

const
  cLandUnit  = 128.0; // between two points
  cCompressed = Cardinal($00040000);
  cRing      : array[0..7, 0..1] of Integer = ((1, 0), (1, 1), (0, 1), (-1, 1), (-1, 0), (-1, -1), (0, -1), (1, -1));
  cPartNames : array[TLandPart] of string = ('heights', 'colors', 'textures', 'base textures');

type
  TLandCopy = record
    Quadrant : Integer;
    Position : Integer;
  end;

var
  _Copies : array[0..Pred(33 * 33)] of TArray<TLandCopy>; // where a point of the ground stands in the quadrants

function PointOf(aQuadrant, aPosition: Integer): Integer;
begin
  Result := (aPosition div 17 + 16 * (aQuadrant div 2)) * 33 + aPosition mod 17 + 16 * (aQuadrant mod 2);
end;

procedure InitCopies;
begin
  for var lQuadrant := 0 to 3 do
    for var lPosition := 0 to Pred(cLandCells) do begin
      var lCopy: TLandCopy;
      lCopy.Quadrant := lQuadrant;
      lCopy.Position := lPosition;
      var lPoint := PointOf(lQuadrant, lPosition);
      _Copies[lPoint] := _Copies[lPoint] + [lCopy];
    end;
end;

function SameBytes(const aLeft, aRight: TBytes): Boolean;
begin
  Result := (Length(aLeft) = Length(aRight)) and ((Length(aLeft) = 0) or CompareMem(@aLeft[0], @aRight[0], Length(aLeft)));
end;

function SameTriple(const aLeft, aRight: TBytes; aPoint: Integer): Boolean; inline;
begin
  Result := (aLeft[aPoint * 3] = aRight[aPoint * 3]) and (aLeft[aPoint * 3 + 1] = aRight[aPoint * 3 + 1]) and (aLeft[aPoint * 3 + 2] = aRight[aPoint * 3 + 2]);
end;

procedure TakeTriple(const aFrom: TBytes; var aTo: TBytes; aPoint: Integer); inline;
begin
  Move(aFrom[aPoint * 3], aTo[aPoint * 3], 3);
end;

function StoredOf(const aContainer: IwbContainerBase; const aSignature: TwbSignature): TBytes;
var
  lSubRecord : IwbSubRecord;
begin
  Result := nil;
  if Supports(aContainer.RecordBySignature[aSignature], IwbSubRecord, lSubRecord) then
    Result := lSubRecord.StoredBytes;
end;

// what a record holds, whatever file it stands in and whatever numbers its masters have there; without what a copy leaves out and the tables that a save makes
function SameRecord(const aLeft, aRight: IwbMainRecord): Boolean;

  function PartsOf(const aRecord: IwbMainRecord): TDynElements;
  var
    lParts     : IwbContainerElementRef;
    lSubRecord : IwbSubRecord;
  begin
    Result := nil;
    lParts := aRecord as IwbContainerElementRef;
    for var i := 0 to Pred(lParts.ElementCount) do begin
      var lPart := lParts.Elements[i];
      if not (lPart.ElementType in [etSubRecord, etSubRecordArray, etSubRecordStruct, etSubRecordUnion]) then
        Continue;
      if Assigned(lPart.Def) and (dfNoCopyAsOverride in lPart.Def.DefFlags) then
        Continue;
      if Supports(lPart, IwbSubRecord, lSubRecord) and ((lSubRecord.Signature = 'OFST') or (lSubRecord.Signature = 'CLSZ')) then
        Continue;
      Result := Result + [lPart];
    end;
  end;

  function SameElement(const aOne, aOther: IwbElement): Boolean;
  var
    lOne, lOther : IwbContainerElementRef;
  begin
    Result := aOne.Name = aOther.Name;
    if not Result then
      Exit;
    if Supports(aOne, IwbContainerElementRef, lOne) and Supports(aOther, IwbContainerElementRef, lOther) and (lOne.ElementCount + lOther.ElementCount > 0) then begin
      Result := lOne.ElementCount = lOther.ElementCount;
      for var i := 0 to Pred(lOne.ElementCount) do
        if Result then
          Result := SameElement(lOne.Elements[i], lOther.Elements[i]);
    end else
      Result := aOne.SortKey[True] = aOther.SortKey[True];
  end;

begin
  var lLeft := PartsOf(aLeft);
  var lRight := PartsOf(aRight);
  Result := (Length(lLeft) = Length(lRight)) and ((aLeft.Flags._Flags xor aRight.Flags._Flags) and not cCompressed = 0);
  for var i := 0 to High(lLeft) do
    if Result then
      Result := SameElement(lLeft[i], lRight[i]);
end;

function HoldsOnly(const aElement: IwbElement; const aLand: IwbMainRecord): Boolean;
var
  lRecord : IwbMainRecord;
  lGroup  : IwbContainerElementRef;
begin
  Result := True;
  if Supports(aElement, IwbMainRecord, lRecord) then
    Exit((lRecord.Signature = 'LAND') and lRecord.MasterOrSelf.Equals(aLand));
  if Supports(aElement, IwbContainerElementRef, lGroup) then
    for var i := 0 to Pred(lGroup.ElementCount) do
      if Result then
        Result := HoldsOnly(lGroup.Elements[i], aLand);
end;

// nil for one that can not be read
function ReadVersion(aMerge: TwbLandscapeMerge; const aRecord: IwbMainRecord; aIsWhole: Boolean): TLandVersion;
begin
  try
    Result := TLandVersion.Create(aMerge, aRecord, aIsWhole);
  except
    on E: EAbort do
      raise;
    on E: Exception do
      Result := nil;
  end;
end;

{ TLandLayout }

constructor TLandLayout.Create(aGameDef: TwbGameDef);
begin
  HasSquares := aGameDef.IsMorrowind;
  Points := 33;
  if HasSquares then
    Points := 65;
end;

function TLandLayout.Count: Integer;
begin
  Result := Points * Points;
end;

{ TLandLayer }

function TLandLayer.Read(const aBytes: TBytes): Boolean;
begin
  var lSeen: set of Byte := [];
  var lSeenMore: set of Byte := [];
  Result := Length(aBytes) mod SizeOf(TLandOpacity) = 0;
  for var i := 0 to Pred(Length(aBytes) div SizeOf(TLandOpacity)) do begin
    var lOpacity: TLandOpacity;
    Move(aBytes[i * SizeOf(TLandOpacity)], lOpacity, SizeOf(TLandOpacity));
    if (lOpacity.loPosition >= cLandCells) or lOpacity.loOpacity.IsNan then
      Exit(False);
    if lOpacity.loPosition < 256 then begin
      if Byte(lOpacity.loPosition) in lSeen then
        Exit(False);
      Include(lSeen, Byte(lOpacity.loPosition));
    end else begin
      if Byte(lOpacity.loPosition - 256) in lSeenMore then
        Exit(False);
      Include(lSeenMore, Byte(lOpacity.loPosition - 256));
    end;
    Stored[lOpacity.loPosition] := lOpacity;
    Kept[lOpacity.loPosition] := Trunc(EnsureRange(lOpacity.loOpacity, 0, 1) * 255 + 0.0001);
  end;
end;

{ TLandVersion }

constructor TLandVersion.Create(aMerge: TwbLandscapeMerge; const aRecord: IwbMainRecord; aIsWhole: Boolean);
begin
  inherited Create;
  lvMerge := aMerge;
  Rec := aRecord;
  Layers := TObjectList<TLandLayer>.Create;
  Read(aIsWhole);
end;

destructor TLandVersion.Destroy;
begin
  Layers.Free;
  inherited;
end;

// all but what the landscapes around ask for
procedure TLandVersion.LetGo;
begin
  Layers.Clear;
  for var lQuadrant := 0 to 3 do
    Bases[lQuadrant].Element := nil;
  Colors := nil;
  Others := nil;
  Map := nil;
  Squares := nil;
end;

function TLandVersion.LayerOf(aQuadrant: Integer; aTexture: Cardinal): TLandLayer;
begin
  for Result in Layers do
    if (Result.Quadrant = aQuadrant) and (Result.Texture = aTexture) then
      Exit;
  Result := nil;
end;

procedure TLandVersion.Read(aIsWhole: Boolean);
var
  lKeepAlive : IwbContainerElementRef;
  lReason    : string;
begin
  lKeepAlive := Rec as IwbContainerElementRef;
  if Rec.IsDeleted then begin
    lvLeftOut := 'it is deleted';
    Exit;
  end;

  var lCount := lvMerge.Layout.Count;
  var lBytes := StoredOf(Rec, 'DATA');
  HasFlags := Length(lBytes) >= SizeOf(Flags);
  if HasFlags then
    Flags := PCardinal(@lBytes[0])^;

  lBytes := StoredOf(Rec, 'VHGT');
  if Length(lBytes) > 0 then begin
    lBytes := lvMerge.Codec.Decode(@lBytes[0], Length(lBytes), lReason);
    if Length(lBytes) = 0 then begin
      lvLeftOut := lReason;
      Exit;
    end;
    Move(lBytes[0], Offset, SizeOf(Offset));
    SetLength(Heights, lCount);
    Move(lBytes[SizeOf(Offset)], Heights[0], lCount * SizeOf(Single));
    Rest := Copy(lBytes, SizeOf(Offset) + lCount * SizeOf(Single));
  end;

  Normals := StoredOf(Rec, 'VNML');
  Colors := StoredOf(Rec, 'VCLR');
  if (Length(Normals) > 0) and (Length(Normals) <> lCount * 3) or (Length(Colors) > 0) and (Length(Colors) <> lCount * 3) then begin
    lvLeftOut := 'its normals or colors are not ' + IntToStr(lCount * 3) + ' bytes';
    Normals := nil;
    Exit;
  end;
  if aIsWhole then
    if lvMerge.Layout.HasSquares then
      ReadSquares
    else
      ReadLayers(lKeepAlive);
end;

procedure TLandVersion.ReadSquares;
var
  lTexture : IwbMainRecord;
begin
  Map := StoredOf(Rec, 'WNAM');
  if (Length(Map) > 0) and (Length(Map) <> cLandMap * cLandMap) then begin
    lvLeftOut := 'its heights for the world map are not ' + IntToStr(cLandMap * cLandMap) + ' bytes';
    Exit;
  end;
  SetLength(Squares, cLandSquares);
  var lBytes := StoredOf(Rec, 'VTEX');
  if Length(lBytes) = 0 then
    Exit;
  if Length(lBytes) <> cLandSquares * SizeOf(Word) then begin
    lvLeftOut := 'its textures are not ' + IntToStr(cLandSquares * SizeOf(Word)) + ' bytes';
    Exit;
  end;
  HasList := True;
  var lPalette := lvMerge.PaletteOf(Rec._File);
  for var i := 0 to Pred(cLandSquares) do begin
    var lNumber := PWord(@lBytes[i * SizeOf(Word)])^;
    if lNumber = 0 then
      Continue;
    if not lPalette.TryGetValue(Pred(Int64(lNumber)), lTexture) then begin
      lvLeftOut := Format('its texture number %d names none', [lNumber]);
      Exit;
    end;
    Squares[i] := lTexture.EditorID.ToLower;
  end;
end;

procedure TLandVersion.ReadLayers(const aRecord: IwbContainerElementRef);
var
  lLayers : IwbContainerElementRef;
  lEntry  : IwbContainerElementRef;
  lBytes  : TBytes;

  function TextureOf(const aBytes: TBytes): Cardinal;
  begin
    Result := PCardinal(@aBytes[0])^;
    if Result <> 0 then
      Result := Rec._File.FileFormIDtoLoadOrderFormID(TwbFormID.FromCardinal(Result), Rec.MastersUpdated).ToCardinal;
  end;

begin
  for var i := 0 to Pred(aRecord.ElementCount) do begin
    var lSubRecord: IwbSubRecord;
    if Supports(aRecord.Elements[i], IwbSubRecord, lSubRecord) and ((lSubRecord.Signature = 'VTEX') or (lSubRecord.Signature = 'MPCD')) then begin
      lBytes := Copy(lSubRecord.StoredBytes);
      if lSubRecord.Signature = 'VTEX' then
        for var j := 0 to Pred(Length(lBytes) div SizeOf(Cardinal)) do
          PCardinal(@lBytes[j * SizeOf(Cardinal)])^ := TextureOf(Copy(lBytes, j * SizeOf(Cardinal), SizeOf(Cardinal)));
      Others := Others + BytesOf(IntToStr(Length(lBytes))) + lBytes;
    end
    else if aRecord.Elements[i].ElementType = etSubRecordArray then
      if Supports(aRecord.Elements[i], IwbContainerElementRef, lEntry) then
        for var j := 0 to Pred(lEntry.ElementCount) do
          if Supports(lEntry.Elements[j], IwbSubRecord, lSubRecord) and (lSubRecord.Signature = 'MPCD') then
            Others := Others + BytesOf(IntToStr(Length(lSubRecord.StoredBytes))) + lSubRecord.StoredBytes;
  end;

  if Supports(Rec.ElementByName['Layers'], IwbContainerElementRef, lLayers) then
    for var i := 0 to Pred(lLayers.ElementCount) do
      if Supports(lLayers.Elements[i], IwbContainerElementRef, lEntry) then begin
        lBytes := StoredOf(lEntry, 'BTXT');
        var lIsBase := Length(lBytes) >= 5;
        if not lIsBase then
          lBytes := StoredOf(lEntry, 'ATXT');
        if (Length(lBytes) < 5) or (lBytes[4] > 3) then begin
          lvLeftOut := 'a layer has no quadrant';
          Exit;
        end;
        if lIsBase then begin
          if Assigned(Bases[lBytes[4]].Element) then begin
            lvLeftOut := 'a quadrant has two base layers';
            Exit;
          end;
          Bases[lBytes[4]].Texture := TextureOf(lBytes);
          Bases[lBytes[4]].Element := lEntry;
        end else begin
          if Assigned(LayerOf(lBytes[4], TextureOf(lBytes))) then begin
            lvLeftOut := 'a quadrant has a texture twice';
            Exit;
          end;
          var lLayer := TLandLayer.Create;
          Layers.Add(lLayer);
          lLayer.Quadrant := lBytes[4];
          if Length(lBytes) >= 8 then
            lLayer.Number := PSmallInt(@lBytes[6])^;
          lLayer.Texture := TextureOf(lBytes);
          lLayer.Element := lEntry;
          if not lLayer.Read(StoredOf(lEntry, 'VTXT')) then begin
            lvLeftOut := 'the opacities of a layer can not be read';
            Exit;
          end;
        end;
      end;
end;

{ TLandscape }

constructor TLandscape.Create(aMerge: TwbLandscapeMerge; const aMaster: IwbMainRecord; aIsPlanned: Boolean);
var
  lGroup : IwbGroupRecord;
begin
  inherited Create;
  lsMerge := aMerge;
  lsPoints := aMerge.Layout.Points;
  Master := aMaster;
  IsPlanned := aIsPlanned;
  Versions := TObjectList<TLandVersion>.Create;

  for var lRecord in TwbLandscapeMerge.VersionsOf(aMaster) do
    if aIsPlanned and aMerge.IsAnew and aMerge.IsTarget(lRecord._File) and not lRecord.Equals(aMaster) then
      Present := lRecord
    else
      Versions.Add(TLandVersion.Create(aMerge, lRecord, aIsPlanned));
  if not Assigned(Present) and aMerge.IsTarget(Winner.Rec._File) then
    Present := Winner.Rec;

  if not aMerge.Layout.HasSquares then
    lsForm := Winner.Rec
  else begin
    HasGrid := aMaster.GetGridCell(Grid);
    FindForm;
    if aIsPlanned then
      KeepLine;
    FindForm;
  end;
  var lContainer := aMaster.Container;
  while Assigned(lContainer) and not Assigned(Cell) and not aMerge.Layout.HasSquares do begin
    if Supports(lContainer, IwbGroupRecord, lGroup) and (lGroup.GroupType in [6, 8, 9, 10]) then
      Cell := lGroup.ChildrenOf;
    lContainer := lContainer.Container;
  end;
  while Assigned(lContainer) and not Assigned(World) do begin
    if Supports(lContainer, IwbGroupRecord, lGroup) and (lGroup.GroupType = 1) then
      World := lGroup.ChildrenOf;
    lContainer := lContainer.Container;
  end;
  if not aMerge.Layout.HasSquares then
    HasGrid := Assigned(World) and Assigned(Cell) and Cell.GetGridCell(Grid);

  // who knows whom, and of those a version knows the ones no other of them knows
  SetLength(lsKnows, Versions.Count, Versions.Count);
  SetLength(lsHeads, Versions.Count);
  for var i := 1 to Pred(Versions.Count) do begin
    for var lFile in Versions[i].Rec._File.AllMasters do
      for var j := 0 to Pred(i) do
        if Versions[j].Rec._File.Equals(lFile) then
          lsKnows[i, j] := True;
  end;
  for var i := 1 to Pred(Versions.Count) do begin
    for var j := 0 to Pred(i) do
      if lsKnows[i, j] then begin
        var lIsHead := True;
        for var k := Succ(j) to Pred(i) do
          if lsKnows[i, k] and lsKnows[k, j] then
            lIsHead := False;
        if lIsHead then
          lsHeads[i] := lsHeads[i] + [j];
      end;
    if Length(lsHeads[i]) = 0 then
      lsHeads[i] := [0];
  end;
  for var lPart := Low(TLandPart) to High(TLandPart) do
    SetLength(lsInvolved[lPart], Versions.Count);
end;

// Two plugins can make a landscape for one empty cell, and neither is built on the other. Only the versions that have a beginning in common with the winning one count.
procedure TLandscape.KeepLine;
var
  lStarts : TArray<TArray<Boolean>>;
begin
  SetLength(lStarts, Versions.Count, Versions.Count);
  for var i := 0 to Pred(Versions.Count) do begin
    for var lFile in Versions[i].Rec._File.AllMasters do
      for var j := 0 to Pred(i) do
        if Versions[j].Rec._File.Equals(lFile) then begin
          lStarts[i, i] := True; // it has a beginning, which is taken over below
          for var lStart := 0 to Pred(i) do
            lStarts[i, lStart] := lStarts[i, lStart] or lStarts[j, lStart];
        end;
    lStarts[i, i] := not lStarts[i, i];
  end;
  for var i := Pred(Pred(Versions.Count)) downto 0 do begin
    var lIsInLine := False;
    for var lStart := 0 to i do
      lIsInLine := lIsInLine or lStarts[i, lStart] and lStarts[High(lStarts), lStart];
    if not lIsInLine then begin
      Versions.Delete(i);
      IsKept := Assigned(Present);
    end;
  end;
end;

// A Morrowind landscape can stand behind any cell or none, and only one that stands in its own can be copied. Every part is written into the copy anyway.
procedure TLandscape.FindForm;
var
  lGroup : IwbGroupRecord;
  lGrid  : TwbGridCell;
begin
  for var i := Pred(Versions.Count) downto 0 do
    if Supports(Versions[i].Rec.Container, IwbGroupRecord, lGroup) and (lGroup.GroupType = 9) and lGroup.ChildrenOf.GetGridCell(lGrid) and (lGrid = Grid) then begin
      lsForm := Versions[i].Rec;
      Cell := lGroup.ChildrenOf;
      Exit;
    end;
end;

destructor TLandscape.Destroy;
begin
  lsPresent.Free;
  Versions.Free;
  inherited;
end;

function TLandscape.Winner: TLandVersion;
begin
  Result := Versions.Last;
end;

function TLandscape.Name: string;
begin
  Result := Master.Name;
  if lsMerge.Layout.HasSquares and HasGrid then
    Result := Format('%s at %d, %d', [Result, Grid.x, Grid.y]);
end;

function TLandscape.LiveClaims(const aSame: TSame): TArray<Integer>;
begin
  Result := nil;
  var lLast := Pred(Versions.Count);
  var lIsSame := True;
  for var i := 0 to Pred(lLast) do
    if lIsSame then
      lIsSame := aSame(i, lLast);
  if lIsSame then
    Exit;

  var lClaims: TArray<Boolean>;
  SetLength(lClaims, Versions.Count);
  for var i := 1 to lLast do
    for var lHead in lsHeads[i] do
      if not lClaims[i] then
        lClaims[i] := not aSame(i, lHead);
  for var i := 1 to lLast do
    if lClaims[i] then begin
      var lIsOut := False;
      for var j := Succ(i) to lLast do
        if lClaims[j] and lsKnows[j, i] then
          lIsOut := True;
      if not lIsOut then
        Result := Result + [i];
    end;
end;

// the version whose value stands at a place
function TLandscape.Settled(aPart: TLandPart; const aSame: TSame): Integer;
begin
  Result := Pred(Versions.Count);
  var lLive := LiveClaims(aSame);
  if Length(lLive) = 0 then
    Exit;
  Result := lLive[High(lLive)];
  var lIsOverlap := False;
  for var i in lLive do
    if not aSame(i, Result) then
      lIsOverlap := True;
  if lIsOverlap then begin
    Inc(lsOverlaps[aPart]);
    for var i in lLive do
      lsInvolved[aPart, i] := True;
  end;
end;

function TLandscape.SamePaint(aPoint, aLeft, aRight: Integer): Boolean;

  function Covers(aFirst, aSecond: TLandVersion): Boolean;
  begin
    for var lCopy in _Copies[aPoint] do
      for var lLayer in aFirst.Layers do
        if lLayer.Quadrant = lCopy.Quadrant then begin
          var lOther := aSecond.LayerOf(lLayer.Quadrant, lLayer.Texture);
          if Assigned(lOther) then begin
            if lOther.Kept[lCopy.Position] <> lLayer.Kept[lCopy.Position] then
              Exit(False);
          end else if lLayer.Kept[lCopy.Position] <> 0 then
            Exit(False);
        end;
    Result := True;
  end;

begin
  Result := Covers(Versions[aLeft], Versions[aRight]) and Covers(Versions[aRight], Versions[aLeft]);
end;

function TLandscape.HasOverlap: Boolean;
begin
  Result := False;
  for var lPart := Low(TLandPart) to High(TLandPart) do
    if lsOverlaps[lPart] > 0 then
      Exit(True);
end;

function TLandscape.OverlapText: string;
begin
  Result := '';
  for var lPart := Low(TLandPart) to High(TLandPart) do
    if lsOverlaps[lPart] > 0 then begin
      var lFiles := '';
      for var i := 0 to High(lsInvolved[lPart]) do
        if lsInvolved[lPart, i] then begin
          if lFiles <> '' then
            lFiles := lFiles + ', ';
          lFiles := lFiles + Versions[i].Rec._File.FileName;
        end;
      if Result <> '' then
        Result := Result + '; ';
      Result := Result + Format('%s at %d (%s)', [cPartNames[lPart], lsOverlaps[lPart], lFiles]);
    end;
  Result := Name + ': changed differently: ' + Result;
end;

procedure TLandscape.Plan;

  procedure Leave(const aVersion: TLandVersion; const aReason: string);
  begin
    LeftOut := aReason;
    if Assigned(aVersion) then
      LeftOut := aVersion.Rec._File.FileName + ': ' + aReason;
  end;

begin
  var lBy: IwbMainRecord;
  for var lParent in TDynMainRecords.Create(World, Cell) do
    if Assigned(lParent) and lsMerge.IsDeletedInTheEnd(lParent, lBy) then begin
      Leave(nil, lBy._File.FileName + ' deletes ' + lBy.Name);
      Exit;
    end;
  for var lVersion in Versions do
    if lVersion.lvLeftOut <> '' then begin
      Leave(lVersion, lVersion.lvLeftOut);
      Exit;
    end;
  if not Assigned(lsForm) then begin
    Leave(nil, 'it stands in its own cell in no plugin');
    Exit;
  end;
  for var lVersion in Versions do
    if (Length(lVersion.Heights) <> Length(Winner.Heights)) or (Length(lVersion.Normals) <> Length(Winner.Normals)) or not SameBytes(lVersion.Others, Winner.Others) then begin
      Leave(nil, 'the versions do not have the same parts');
      Exit;
    end;

  Heights := Copy(Winner.Heights);
  Normals := Copy(Winner.Normals);
  Colors := Copy(Winner.Colors);
  for var lPoint := 0 to High(Heights) do begin
    Heights[lPoint] := Versions[Settled(lpHeights, function(aLeft, aRight: Integer): Boolean
      begin
        Result := Versions[aLeft].Heights[lPoint] = Versions[aRight].Heights[lPoint];
      end)].Heights[lPoint];
    if Heights[lPoint] <> Winner.Heights[lPoint] then
      IsNeeded := True;
  end;

  var lHasColors := False;
  for var lVersion in Versions do
    lHasColors := lHasColors or (Length(lVersion.Colors) > 0);
  if lHasColors then begin
    var lWhite: TBytes;
    SetLength(lWhite, lsMerge.Layout.Count * 3);
    FillChar(lWhite[0], Length(lWhite), $FF);
    for var lVersion in Versions do
      if Length(lVersion.Colors) = 0 then
        lVersion.Colors := lWhite;
    var lResult := Copy(Winner.Colors);
    for var lPoint := 0 to Pred(lsMerge.Layout.Count) do
      TakeTriple(Versions[Settled(lpColors, function(aLeft, aRight: Integer): Boolean
        begin
          Result := SameTriple(Versions[aLeft].Colors, Versions[aRight].Colors, lPoint);
        end)].Colors, lResult, lPoint);
    if not SameBytes(lResult, Winner.Colors) then begin
      IsNeeded := True;
      Colors := lResult;
    end;
  end;

  if lsMerge.Layout.HasSquares then begin
    PlanSquares;
    PlanMap;
  end else
    PlanPaint;
  if not IsNeeded then
    Exit;

  var lRefusal := LayersRefusal;
  if lRefusal <> '' then begin
    IsNeeded := False;
    Leave(nil, lRefusal);
    Exit;
  end;
  if (Length(Heights) > 0) and not CompareMem(@Heights[0], @Winner.Heights[0], Length(Heights) * SizeOf(Single)) and (Length(Encoded) = 0) then begin
    IsNeeded := False;
    Leave(nil, 'the changes side by side make a step that can not be stored');
  end;
end;

// what is painted, and the base textures
procedure TLandscape.PlanPaint;
begin
  var lLast := Pred(Versions.Count);
  SetLength(lsSources, lsMerge.Layout.Count);
  for var lPoint := 0 to High(lsSources) do begin
    lsSources[lPoint] := Settled(lpTextures, function(aLeft, aRight: Integer): Boolean
      begin
        Result := SamePaint(lPoint, aLeft, aRight);
      end);
    if (lsSources[lPoint] <> lLast) and not SamePaint(lPoint, lsSources[lPoint], lLast) then
      IsNeeded := True
    else
      lsSources[lPoint] := lLast;
  end;
  for var lQuadrant := 0 to 3 do begin
    lsBases[lQuadrant] := Settled(lpBase, function(aLeft, aRight: Integer): Boolean
      begin
        Result := (Versions[aLeft].Bases[lQuadrant].Texture = Versions[aRight].Bases[lQuadrant].Texture) and
          (Assigned(Versions[aLeft].Bases[lQuadrant].Element) = Assigned(Versions[aRight].Bases[lQuadrant].Element));
      end);
    if (Versions[lsBases[lQuadrant]].Bases[lQuadrant].Texture <> Winner.Bases[lQuadrant].Texture) or
       (Assigned(Versions[lsBases[lQuadrant]].Bases[lQuadrant].Element) <> Assigned(Winner.Bases[lQuadrant].Element)) then
      IsNeeded := True
    else
      lsBases[lQuadrant] := lLast;
  end;
  PlanLayers;
end;

// Morrowind's textures
procedure TLandscape.PlanSquares;
begin
  var lLast := Pred(Versions.Count);
  SetLength(lsSources, cLandSquares);
  for var lSquare := 0 to Pred(cLandSquares) do begin
    lsSources[lSquare] := Settled(lpTextures, function(aLeft, aRight: Integer): Boolean
      begin
        Result := Versions[aLeft].Squares[lSquare] = Versions[aRight].Squares[lSquare];
      end);
    if Versions[lsSources[lSquare]].Squares[lSquare] <> Winner.Squares[lSquare] then
      IsNeeded := True
    else
      lsSources[lSquare] := lLast;
  end;
end;

// The heights the world map shows, every seventh point. They follow from the heights, but a plugin may have made them by hand, which counts where the ground below is the one it was made for.
procedure TLandscape.PlanMap;
begin
  Map := Copy(Winner.Map);
  if (Length(Map) = 0) or (Length(Heights) = 0) then
    Exit;
  for var i := 0 to High(Map) do begin
    var lPoint := (i div cLandMap * lsPoints + i mod cLandMap) * 7;
    var lLive := LiveClaims(function(aLeft, aRight: Integer): Boolean
      begin
        Result := (Length(Versions[aLeft].Map) = 0) or (Length(Versions[aRight].Map) = 0) or (Versions[aLeft].Map[i] = Versions[aRight].Map[i]);
      end);
    for var j := Pred(Versions.Count) downto 0 do
      lLive := [j] + lLive;
    var lSource := -1;
    for var j := High(lLive) downto 0 do
      if (lSource < 0) and (Length(Versions[lLive[j]].Map) > 0) and (Versions[lLive[j]].Heights[lPoint] = Heights[lPoint]) then
        lSource := lLive[j];
    if lSource >= 0 then
      Map[i] := Versions[lSource].Map[i]
    else if Heights[lPoint] > 0 then
      Map[i] := Byte(EnsureRange(Floor(Heights[lPoint] / 128), -128, 127))
    else
      Map[i] := Byte(EnsureRange(Floor(Heights[lPoint] / 16), -128, 127));
  end;
  if not SameBytes(Map, Winner.Map) then
    IsNeeded := True;
end;

function TLandscape.LayersRefusal: string;
begin
  Result := '';
  if lsMerge.Layout.HasSquares then
    Exit;
  var lGameDef := Master.GameDefObj;
  for var lQuadrant := 0 to 3 do begin
    var lMost := 9;
    if lGameDef.IsOblivion then
      lMost := 8
    else if lGameDef.IsFallout3 or lGameDef.IsSkyrim then
      lMost := 6;
    for var lVersion in Versions do begin
      var lCount := 0;
      for var lLayer in lVersion.Layers do
        if lLayer.Quadrant = lQuadrant then
          Inc(lCount);
      lMost := Max(lMost, lCount);
    end;
    if Length(lsLayers[lQuadrant]) > lMost then
      Exit(Format('a quadrant would have %d layers, %d are known to work', [Length(lsLayers[lQuadrant]), lMost]));
  end;
end;

procedure TLandscape.PlanLayers;
var
  lList  : TList<TLandLayerPlan>;

  function IndexOf(aTexture: Cardinal): Integer;
  begin
    for Result := 0 to Pred(lList.Count) do
      if lList[Result].Texture = aTexture then
        Exit;
    Result := -1;
  end;

  // whether a texture is in the result, with aBy as far as that version gives it
  function IsPainted(aQuadrant: Integer; aTexture: Cardinal; aBy: Integer = -1): Boolean;
  begin
    for var lPosition := 0 to Pred(cLandCells) do begin
      var lSource := lsSources[PointOf(aQuadrant, lPosition)];
      if (aBy >= 0) and (lSource <> aBy) then
        Continue;
      var lLayer := Versions[lSource].LayerOf(aQuadrant, aTexture);
      if Assigned(lLayer) and (lLayer.Kept[lPosition] > 0) then
        Exit(True);
    end;
    Result := False;
  end;

begin
  lList := TList<TLandLayerPlan>.Create;
  try
    for var lQuadrant := 0 to 3 do begin
      lList.Clear;
      var lPlan: TLandLayerPlan;
      lPlan.Donor := Pred(Versions.Count);
      for var lLayer in Winner.Layers do
        if (lLayer.Quadrant = lQuadrant) and IsPainted(lQuadrant, lLayer.Texture) then begin
          lPlan.Texture := lLayer.Texture;
          lList.Add(lPlan);
        end;
      for var i := 0 to Pred(Pred(Versions.Count)) do begin
        var lAt := 0;
        for var lLayer in Versions[i].Layers do
          if lLayer.Quadrant = lQuadrant then begin
            var lFound := IndexOf(lLayer.Texture);
            if lFound >= 0 then
              lAt := Succ(lFound)
            else if IsPainted(lQuadrant, lLayer.Texture, i) then begin
              while (lAt < lList.Count) and (lList[lAt].Donor < i) do
                Inc(lAt);
              lPlan.Texture := lLayer.Texture;
              lPlan.Donor := i;
              lList.Insert(lAt, lPlan);
              Inc(lAt);
            end;
          end;
      end;
      lsLayers[lQuadrant] := lList.ToArray;
    end;
  finally
    lList.Free;
  end;
end;

// the version that wins before the run
function TLandscape.Current: TLandVersion;
begin
  Result := Winner;
  if Assigned(Present) and not Present.Equals(Winner.Rec) then begin
    if not lsIsPresentRead then
      lsPresent := ReadVersion(lsMerge, Present, False);
    lsIsPresentRead := True;
    if Assigned(lsPresent) and (lsPresent.lvLeftOut = '') then
      Result := lsPresent;
  end;
end;

// the one that wins behind it where no new one is written
function TLandscape.Standing: TLandVersion;
begin
  if IsRemoved then
    Result := Winner
  else
    Result := Current;
end;

// the height a point has in the end; one row or column outside are the neighboring landscapes' points next to the border
function TLandscape.FinalHeight(aRow, aColumn: Integer; out aHeight: Single): Boolean;
begin
  var dy := Ord(aRow >= lsPoints) - Ord(aRow < 0);
  var dx := Ord(aColumn >= lsPoints) - Ord(aColumn < 0);
  var lThere := Self;
  if (dx <> 0) or (dy <> 0) then begin
    lThere := lsNeighbors[dy, dx];
    Dec(aRow, dy * Pred(lsPoints));
    Dec(aColumn, dx * Pred(lsPoints));
  end;
  Result := Assigned(lThere);
  if not Result then
    Exit;
  var lHeights := lThere.Heights;
  if not lThere.IsWritten then
    lHeights := lThere.Standing.Heights;
  Result := Length(lHeights) > 0;
  if Result then
    aHeight := lHeights[aRow * lsPoints + aColumn];
end;

// the height a point had for the author of a version
function TLandscape.SeenHeight(aVersion, aRow, aColumn: Integer; out aHeight: Single): Boolean;
begin
  var dy := Ord(aRow >= lsPoints) - Ord(aRow < 0);
  var dx := Ord(aColumn >= lsPoints) - Ord(aColumn < 0);
  var lSeen := Versions[aVersion];
  if (dx <> 0) or (dy <> 0) then begin
    var lThere := lsNeighbors[dy, dx];
    if not Assigned(lThere) then
      Exit(False);
    Dec(aRow, dy * Pred(lsPoints));
    Dec(aColumn, dx * Pred(lsPoints));
    var lFile := lSeen.Rec._File;
    lSeen := nil;
    for var i := 0 to Pred(lThere.Versions.Count) do begin
      var lOther := lThere.Versions[i].Rec._File;
      var lIsKnown := lOther.Equals(lFile);
      if not lIsKnown then
        for var lMaster in lFile.AllMasters do
          lIsKnown := lIsKnown or lMaster.Equals(lOther);
      if lIsKnown then
        lSeen := lThere.Versions[i];
    end;
    if not Assigned(lSeen) then
      Exit(False);
  end;
  Result := Length(lSeen.Heights) > 0;
  if Result then
    aHeight := lSeen.Heights[aRow * lsPoints + aColumn];
end;

function TLandscape.Fits(aVersion, aPoint: Integer): Boolean;
var
  lFinal, lSeen : Single;
begin
  var lRow := aPoint div lsPoints;
  var lColumn := aPoint mod lsPoints;
  if Versions[aVersion].Heights[aPoint] <> Heights[aPoint] then
    Exit(False);
  var lStep := 1 + Ord(Odd(lRow + lColumn));
  var i := 0;
  while i <= High(cRing) do begin
    var lHasFinal := FinalHeight(lRow + cRing[i, 1], lColumn + cRing[i, 0], lFinal);
    if lHasFinal <> SeenHeight(aVersion, lRow + cRing[i, 1], lColumn + cRing[i, 0], lSeen) then
      Exit(False);
    if lHasFinal and (lFinal <> lSeen) then
      Exit(False);
    Inc(i, lStep);
  end;
  Result := True;
end;

// as the kits do: the unit normals of the faces around the point summed up, eight faces where row + column is even, four at the others
procedure TLandscape.Compute(aPoint: Integer; var aInto: TBytes);
var
  lThis, lOne, lTwo : Single;
  lSum              : array[0..2] of Double;
begin
  var lRow := aPoint div lsPoints;
  var lColumn := aPoint mod lsPoints;
  if not FinalHeight(lRow, lColumn, lThis) then
    Exit;
  FillChar(lSum, SizeOf(lSum), 0);
  var lStep := 1 + Ord(Odd(lRow + lColumn));
  var i := 0;
  while i <= High(cRing) do begin
    var j := (i + lStep) mod Length(cRing);
    if FinalHeight(lRow + cRing[i, 1], lColumn + cRing[i, 0], lOne) and FinalHeight(lRow + cRing[j, 1], lColumn + cRing[j, 0], lTwo) then begin
      var lOneUp: Double := lOne - lThis;
      var lTwoUp: Double := lTwo - lThis;
      var x := cRing[i, 1] * cLandUnit * lTwoUp - lOneUp * cRing[j, 1] * cLandUnit;
      var y := lOneUp * cRing[j, 0] * cLandUnit - cRing[i, 0] * cLandUnit * lTwoUp;
      var z := (cRing[i, 0] * cRing[j, 1] - cRing[i, 1] * cRing[j, 0]) * cLandUnit * cLandUnit;
      var lLength := Sqrt(x * x + y * y + z * z);
      lSum[0] := lSum[0] + x / lLength;
      lSum[1] := lSum[1] + y / lLength;
      lSum[2] := lSum[2] + z / lLength;
    end;
    Inc(i, lStep);
  end;
  var lLength := Sqrt(lSum[0] * lSum[0] + lSum[1] * lSum[1] + lSum[2] * lSum[2]);
  if lLength > 0 then
    for i := 0 to 2 do
      aInto[aPoint * 3 + i] := Byte(ShortInt(Trunc(lSum[i] / lLength * 127)));
end;

procedure TLandscape.PlanNormals;
begin
  if HasGrid and not lsHasNeighbors then
    for var dy := -1 to 1 do
      for var dx := -1 to 1 do
        if (dx <> 0) or (dy <> 0) then begin
          var lGrid := Grid;
          Inc(lGrid.x, dx);
          Inc(lGrid.y, dy);
          lsNeighbors[dy, dx] := lsMerge.NeighborAt(Master, World, lGrid);
        end;
  lsHasNeighbors := True;
  if (Length(Normals) = 0) or (Length(Heights) = 0) then
    Exit;

  for var lPoint := 0 to Pred(lsMerge.Layout.Count) do begin
    var lLive := LiveClaims(function(aLeft, aRight: Integer): Boolean
      begin
        Result := SameTriple(Versions[aLeft].Normals, Versions[aRight].Normals, lPoint);
      end);
    var lSource := -1;
    if Length(lLive) > 0 then begin
      for var i := High(lLive) downto 0 do
        if (lSource < 0) and Fits(lLive[i], lPoint) then
          lSource := lLive[i];
    end else
      for var i := Pred(Versions.Count) downto 0 do
        if (lSource < 0) and Fits(i, lPoint) then
          lSource := i;
    if lSource >= 0 then
      TakeTriple(Versions[lSource].Normals, Normals, lPoint)
    else
      Compute(lPoint, Normals);
  end;
end;

// a point on a border stands in two landscapes, at a corner in four: it has one normal. That of a landscape that is not written stands, else it is worked out.
procedure TLandscape.JoinBorders;
begin
  lsJoined := Copy(Normals);
  if Length(Heights) = 0 then
    Exit;
  for var lRow := 0 to Pred(lsPoints) do
    for var lColumn := 0 to Pred(lsPoints) do begin
      if (lRow > 0) and (lRow < Pred(lsPoints)) and (lColumn > 0) and (lColumn < Pred(lsPoints)) then
        Continue;
      var lPoint := lRow * lsPoints + lColumn;
      var lIsGap := False;
      var lDiffers := False;
      var lIsAsBefore := (Length(Normals) > 0) and (Length(Winner.Normals) > 0) and CompareMem(@Normals[lPoint * 3], @Winner.Normals[lPoint * 3], 3);
      var lOutside: TLandscape := nil;
      var lOutsideAt := 0;
      for var dy := -1 to 1 do
        for var dx := -1 to 1 do begin
          if (dx = 0) and (dy = 0) or (dy < 0) and (lRow > 0) or (dy > 0) and (lRow < Pred(lsPoints)) or (dx < 0) and (lColumn > 0) or (dx > 0) and (lColumn < Pred(lsPoints)) then
            Continue;
          var lThere := lsNeighbors[dy, dx];
          if not Assigned(lThere) then
            Continue;
          var lOther := (lRow - dy * Pred(lsPoints)) * lsPoints + lColumn - dx * Pred(lsPoints);
          var lHeights := lThere.Standing.Heights;
          var lNormals := lThere.Standing.Normals;
          if lThere.IsWritten then begin
            lHeights := lThere.Heights;
            lNormals := lThere.Normals;
          end;
          if Length(lHeights) = 0 then
            Continue;
          if Heights[lPoint] <> lHeights[lOther] then begin
            var lMine := Current.Heights;
            var lTheirs := lThere.Current.Heights;
            lIsGap := lIsGap or (Length(lMine) > 0) and (Length(lTheirs) > 0) and (lMine[lPoint] = lTheirs[lOther]);
            Continue;
          end;
          if (Length(Normals) = 0) or (Length(lNormals) = 0) then
            Continue;
          lDiffers := lDiffers or not CompareMem(@Normals[lPoint * 3], @lNormals[lOther * 3], 3);
          if lThere.IsWritten then
            lIsAsBefore := lIsAsBefore and (Length(lThere.Winner.Normals) > 0) and CompareMem(@lNormals[lOther * 3], @lThere.Winner.Normals[lOther * 3], 3)
          else if not Assigned(lOutside) then begin
            lOutside := lThere;
            lOutsideAt := lOther;
          end;
        end;
      if lIsGap then
        Inc(Gaps);
      if lDiffers and not lIsAsBefore then
        if Assigned(lOutside) then
          Move(lOutside.Standing.Normals[lOutsideAt * 3], lsJoined[lPoint * 3], 3)
        else
          Compute(lPoint, lsJoined);
    end;
end;

procedure TLandscape.TakeJoined;
begin
  Normals := lsJoined;
end;

// the heights as they will be stored, nil where what is stored would not be what was worked out
function TLandscape.Encoded: TBytes;
var
  lReason : string;
  lHeld   : TBytes;

  function EncodedFrom(const aOffset: Single): TBytes;
  begin
    Move(aOffset, lHeld[0], SizeOf(aOffset));
    Result := lsMerge.Codec.Encode(lHeld);
    if not SameBytes(lsMerge.Codec.Decode(@Result[0], Length(Result), lReason), lHeld) then
      Result := nil;
  end;

begin
  SetLength(lHeld, SizeOf(Single) + Length(Heights) * SizeOf(Single));
  Move(Heights[0], lHeld[SizeOf(Single)], Length(Heights) * SizeOf(Single));
  lHeld := lHeld + Winner.Rest;
  Result := EncodedFrom(Winner.Offset);
  if Length(Result) = 0 then
    Result := EncodedFrom(Heights[0] / 8);
end;

procedure TLandscape.LetGo;
begin
  Heights := nil;
  Colors := nil;
  Normals := nil;
  Map := nil;
  lsSources := nil;
  for var lVersion in Versions do
    lVersion.LetGo;
end;

// A copy brings the cell and the worldspace around it along, out of the target's masters. Those that win are often in none of them, so they go in by themselves.
function TLandscape.MissingParents: TDynMainRecords;
begin
  Result := nil;
  for var lParent in TDynMainRecords.Create(World, Cell) do
    if Assigned(lParent) and not Assigned(lsMerge.Target.ContainedRecordByLoadOrderFormID[lParent.LoadOrderFormID, True]) then begin
      var lWinner := lsMerge.WinnerBelowTarget(lParent);
      if Assigned(lWinner) then
        Result := Result + [lWinner];
    end;
end;

procedure TLandscape.ReportMasters(aMasters: TwbFilesSet);
begin
  for var lParent in MissingParents do
    lParent.ReportRequiredMastersForCopy(aMasters, False, False, lsMerge.Target);
  lsForm.ReportRequiredMastersForCopy(aMasters, False, False, lsMerge.Target);
  for var lQuadrant := 0 to 3 do begin
    for var lPlan in lsLayers[lQuadrant] do
      if lPlan.Donor < Pred(Versions.Count) then
        Versions[lPlan.Donor].LayerOf(lQuadrant, lPlan.Texture).Element.ReportRequiredMastersForCopy(aMasters, False, True, lsMerge.Target);
    var lBase := Versions[lsBases[lQuadrant]].Bases[lQuadrant].Element;
    if Assigned(lBase) and (lsBases[lQuadrant] < Pred(Versions.Count)) then
      lBase.ReportRequiredMastersForCopy(aMasters, False, True, lsMerge.Target);
  end;
end;

procedure TLandscape.WriteLayers(const aRecord: IwbMainRecord);
var
  lEntry : IwbContainerElementRef;
  lNow   : TLandVersion;

  function Entry(const aElement: IwbElement): IwbContainerElementRef;
  begin
    if not Supports(aElement, IwbContainerElementRef, Result) then
      raise Exception.Create('A layer can not be added to ' + aRecord.Name);
  end;

  // the first entry that is added takes the place of the one a new list comes with
  function Layers: IwbContainerElementRef;
  begin
    if not Supports(aRecord.ElementByName['Layers'], IwbContainerElementRef, Result) then
      Result := Entry(aRecord.Add('Layers', True));
  end;

  procedure SetNumber(const aEntry: IwbContainerElementRef; const aSignature: TwbSignature; aNumber: SmallInt);
  var
    lHeader : IwbSubRecord;
  begin
    lHeader := aEntry.RecordBySignature[aSignature] as IwbSubRecord;
    var lBytes := lHeader.StoredBytes;
    if (Length(lBytes) >= 8) and (PSmallInt(@lBytes[6])^ <> aNumber) then begin
      PSmallInt(@lBytes[6])^ := aNumber;
      lHeader.StoredBytes := lBytes;
    end;
  end;

  procedure SetOpacities(const aEntry: IwbContainerElementRef; aQuadrant: Integer; aTexture: Cardinal);
  begin
    var lBytes: TBytes := nil;
    for var lPosition := 0 to Pred(cLandCells) do begin
      var lLayer := Versions[lsSources[PointOf(aQuadrant, lPosition)]].LayerOf(aQuadrant, aTexture);
      if Assigned(lLayer) and (lLayer.Stored[lPosition].loOpacity <> 0) then begin
        SetLength(lBytes, Length(lBytes) + SizeOf(TLandOpacity));
        Move(lLayer.Stored[lPosition], lBytes[Length(lBytes) - SizeOf(TLandOpacity)], SizeOf(TLandOpacity));
      end;
    end;
    if SameBytes(StoredOf(aEntry, 'VTXT'), lBytes) then
      Exit;
    if not Assigned(aEntry.RecordBySignature['VTXT']) then
      aEntry.Add('VTXT', True);
    (aEntry.RecordBySignature['VTXT'] as IwbSubRecord).StoredBytes := lBytes;
  end;

begin
  lNow := TLandVersion.Create(lsMerge, aRecord, True);
  try
    for var lQuadrant := 0 to 3 do begin
      var lSource := Versions[lsBases[lQuadrant]].Bases[lQuadrant];
      if (lNow.Bases[lQuadrant].Texture <> lSource.Texture) or (Assigned(lNow.Bases[lQuadrant].Element) <> Assigned(lSource.Element)) then begin
        if Assigned(lSource.Element) then
          SetNumber(Entry(Layers.Assign(wbAssignAdd, lSource.Element, False)), 'BTXT', -1);
        if Assigned(lNow.Bases[lQuadrant].Element) then
          lNow.Bases[lQuadrant].Element.Remove;
      end;

      for var lLayer in lNow.Layers do
        if lLayer.Quadrant = lQuadrant then begin
          var lIsKept := False;
          for var lPlan in lsLayers[lQuadrant] do
            lIsKept := lIsKept or (lPlan.Texture = lLayer.Texture);
          if not lIsKept then
            lLayer.Element.Remove;
        end;
      for var i := 0 to High(lsLayers[lQuadrant]) do begin
        var lPlan := lsLayers[lQuadrant, i];
        var lOwn := lNow.LayerOf(lQuadrant, lPlan.Texture);
        if Assigned(lOwn) then
          lEntry := Entry(lOwn.Element)
        else
          lEntry := Entry(Layers.Assign(wbAssignAdd, Versions[lPlan.Donor].LayerOf(lQuadrant, lPlan.Texture).Element, False));
        SetNumber(lEntry, 'ATXT', i);
        SetOpacities(lEntry, lQuadrant, lPlan.Texture);
      end;
    end;
  finally
    lNow.Free;
  end;
end;

// the textures of other versions, each as the last plugin has it: the winning version brings its own along
procedure TLandscape.BringTextures;
var
  lNumber : Int64;
begin
  for var i := 0 to High(lsSources) do begin
    var lName := Versions[lsSources[i]].Squares[i];
    if (lsSources[i] = Pred(Versions.Count)) and lsForm.Equals(Winner.Rec) or (lName = '') or Assigned(lsMerge.TextureNamed(lsMerge.Target, lName, lNumber)) then
      Continue;
    lsMerge.Bring(lsMerge.TextureNamed(Versions[lsSources[i]].Rec._File, lName, lNumber));
  end;
end;

// the list with the numbers the target has for the textures, nil where there is none at all
function TLandscape.Numbers: TBytes;
var
  lNumber : Int64;
begin
  Result := nil;
  if Winner.HasList then
    SetLength(Result, cLandSquares * SizeOf(Word));
  for var i := 0 to High(lsSources) do begin
    var lName := Versions[lsSources[i]].Squares[i];
    if lName = '' then
      Continue;
    if not Assigned(lsMerge.TextureNamed(lsMerge.Target, lName, lNumber)) then
      raise Exception.Create('the land texture "' + lName + '" is not in ' + lsMerge.Target.FileName);
    if (lNumber < 0) or (lNumber >= High(Word)) then
      raise Exception.Create(Format('the land texture "%s" has the number %d there, which no square can hold', [lName, lNumber]));
    SetLength(Result, cLandSquares * SizeOf(Word));
    PWord(@Result[i * SizeOf(Word)])^ := Succ(lNumber);
  end;
end;

function TLandscape.FinalFlags: Cardinal;
begin
  Result := Winner.Flags;
  if not Winner.HasFlags then
    Exit;
  if Length(Colors) > 0 then
    Result := Result or 2;
  if lsMerge.Layout.HasSquares then begin
    for var i := 0 to High(lsSources) do
      if Versions[lsSources[i]].Squares[i] <> '' then
        Exit(Result or 4);
    Exit;
  end;
  for var lQuadrant := 0 to 3 do
    if (Length(lsLayers[lQuadrant]) > 0) or Assigned(Versions[lsBases[lQuadrant]].Bases[lQuadrant].Element) then
      Result := Result or 4;
end;

function TLandscape.HoldsResult(const aRecord: IwbMainRecord): Boolean;
begin
  var lThere := ReadVersion(lsMerge, aRecord, True);
  if not Assigned(lThere) then
    Exit(False);
  try
    Result := (lThere.lvLeftOut = '') and (lThere.Flags = FinalFlags) and (Length(lThere.Heights) = Length(Heights)) and SameBytes(lThere.Normals, Normals) and SameBytes(lThere.Others, Winner.Others) and
      SameBytes(lThere.Colors, Colors) and
      SameBytes(lThere.Map, Map) and
      ((Length(Heights) = 0) or CompareMem(@lThere.Heights[0], @Heights[0], Length(Heights) * SizeOf(Single)));
    for var i := 0 to High(lThere.Squares) do
      if Result then
        Result := lThere.Squares[i] = Versions[lsSources[i]].Squares[i];
    for var lQuadrant := 0 to 3 do
      if Result and not lsMerge.Layout.HasSquares then begin
        var lBase := Versions[lsBases[lQuadrant]].Bases[lQuadrant];
        Result := (lThere.Bases[lQuadrant].Texture = lBase.Texture) and (Assigned(lThere.Bases[lQuadrant].Element) = Assigned(lBase.Element));
        var lCount := 0;
        for var lLayer in lThere.Layers do
          if Result and (lLayer.Quadrant = lQuadrant) then begin
            Result := (lCount < Length(lsLayers[lQuadrant])) and (lsLayers[lQuadrant, lCount].Texture = lLayer.Texture) and (lLayer.Number = lCount);
            Inc(lCount);
            for var lPosition := 0 to Pred(cLandCells) do
              if Result then begin
                var lOpacity: Single := 0;
                var lSource := Versions[lsSources[PointOf(lQuadrant, lPosition)]].LayerOf(lQuadrant, lLayer.Texture);
                if Assigned(lSource) then
                  lOpacity := lSource.Stored[lPosition].loOpacity;
                Result := lLayer.Stored[lPosition].loOpacity = lOpacity;
              end;
          end;
        Result := Result and (lCount = Length(lsLayers[lQuadrant]));
      end;
  finally
    lThere.Free;
  end;
end;

// A new version, or one in the place of the target's old one, is taken out again where it can not be finished; the target's own, where that is the winning one, is changed as it stands.
procedure TLandscape.Write;
var
  lRecord : IwbMainRecord;

  procedure Put(const aSignature: TwbSignature; const aBytes: TBytes);
  begin
    if (Length(aBytes) = 0) and lsMerge.Layout.HasSquares and Assigned(lRecord.RecordBySignature[aSignature]) then
      lRecord.RecordBySignature[aSignature].Remove;
    if (Length(aBytes) = 0) or SameBytes(StoredOf(lRecord, aSignature), aBytes) then
      Exit;
    if not Assigned(lRecord.RecordBySignature[aSignature]) then
      lRecord.Add(string(aSignature), True);
    (lRecord.RecordBySignature[aSignature] as IwbSubRecord).StoredBytes := aBytes;
  end;

begin
  var lIsOwn := Assigned(Present) and Present.Equals(Winner.Rec);
  if lsMerge.Layout.HasSquares then
    BringTextures;
  if lIsOwn then
    lRecord := Present
  else begin
    for var lParent in MissingParents do
      if not Assigned(lParent.CopyInto(lsMerge.Target, [], wbNoCopyRules)) then
        raise Exception.Create(lParent.Name + ' can not be copied into ' + lsMerge.Target.FileName);
    if not Supports(lsMerge.Target.AddCopy(lsForm, [cfDeepCopy, cfAllowOverwrite], wbNoCopyRules), IwbMainRecord, lRecord) then
      raise Exception.Create('it can not be copied into ' + lsMerge.Target.FileName);
  end;
  try
    if Length(Heights) = 0 then
      Put('VHGT', nil)
    else
      if CompareMem(@Heights[0], @Winner.Heights[0], Length(Heights) * SizeOf(Single)) then
        Put('VHGT', StoredOf(Winner.Rec, 'VHGT'))
      else
        Put('VHGT', Encoded);
    Put('VNML', Normals);
    Put('VCLR', Colors);
    if lsMerge.Layout.HasSquares then begin
      lsMerge.ForgetPalette(lsMerge.Target);
      Put('WNAM', Map);
      Put('VTEX', Numbers);
    end else
      WriteLayers(lRecord);

    if Winner.HasFlags then begin
      var lFlags := FinalFlags;
      var lBytes := StoredOf(Winner.Rec, 'DATA');
      Move(lFlags, lBytes[0], SizeOf(lFlags));
      Put('DATA', lBytes);
    end;
  except
    on E: Exception do begin
      if lIsOwn and not (E is EAbort) then
        raise Exception.Create(E.Message + '. Its version in "' + lsMerge.Target.FileName + '" is half changed now: do not save it like this');
      if not lIsOwn then begin
        Present := nil;
        lRecord.Remove;
      end;
      raise;
    end;
  end;
end;

{ TwbLandscapeMerge }

constructor TwbLandscapeMerge.Create(const aTarget: IwbFile; aAnew: Boolean; const aReport: TProc<string>);
begin
  inherited Create;
  lmTarget := aTarget;
  lmAnew := aAnew;
  lmReport := aReport;
  lmPalettes := TObjectDictionary<Pointer, TPalette>.Create([doOwnsValues]);
  lmPlanned := TObjectList<TLandscape>.Create;
  lmRead := TObjectList<TLandscape>.Create;
  lmByRecord := TDictionary<Cardinal, TLandscape>.Create;
  lmNeighbors := TDictionary<string, TLandscape>.Create;
  lmRenewed := TList<IwbMainRecord>.Create;
end;

destructor TwbLandscapeMerge.Destroy;
begin
  lmRenewed.Free;
  lmNeighbors.Free;
  lmByRecord.Free;
  lmRead.Free;
  lmPlanned.Free;
  lmPalettes.Free;
  inherited;
end;

class function TwbLandscapeMerge.IsSupported(aGameDef: TwbGameDef): Boolean;
begin
  Result := aGameDef.IsMorrowind or aGameDef.IsOblivion or aGameDef.IsFallout3 or aGameDef.IsSkyrim or aGameDef.IsFallout4 or aGameDef.IsFallout76;
end;

class function TwbLandscapeMerge.MayHold(const aElement: IwbElement): Boolean;
var
  lFile   : IwbFile;
  lGroup  : IwbGroupRecord;
  lRecord : IwbMainRecord;
begin
  var lIsMorrowind := Assigned(aElement) and aElement.GameDefObj.IsMorrowind;
  if Supports(aElement, IwbFile, lFile) then
    Exit(Assigned(lFile.GroupBySignature['WRLD']) or lIsMorrowind and (Assigned(lFile.GroupBySignature['CELL']) or Assigned(lFile.GroupBySignature['LAND'])));
  if Supports(aElement, IwbGroupRecord, lGroup) then begin
    var lLabel := lGroup.GroupLabel;
    Exit((lGroup.GroupType in [1, 4, 5, 6, 8, 9, 10]) or (lGroup.GroupType = 0) and
      ((TwbSignature(lLabel) = 'WRLD') or lIsMorrowind and ((TwbSignature(lLabel) = 'CELL') or (TwbSignature(lLabel) = 'LAND'))));
  end;
  Result := Supports(aElement, IwbMainRecord, lRecord) and ((lRecord.Signature = 'WRLD') or (lRecord.Signature = 'CELL') or (lRecord.Signature = 'LAND'));
end;

function TwbLandscapeMerge.IsTarget(const aFile: IwbFile): Boolean;
begin
  Result := Assigned(lmTarget) and lmTarget.Equals(aFile);
end;

// partial forms are passed over, as by every copy
function TwbLandscapeMerge.WinnerBelowTarget(const aRecord: IwbMainRecord): IwbMainRecord;
begin
  Result := nil;
  for var lVersion in VersionsOf(aRecord.MasterOrSelf) do
    if not IsTarget(lVersion._File) and not lVersion.IsPartialForm and (not Assigned(lmTarget) or (lVersion._File.LoadOrder < lmTarget.LoadOrder)) then
      Result := lVersion;
end;

function TwbLandscapeMerge.IsDeletedInTheEnd(const aRecord: IwbMainRecord; out aBy: IwbMainRecord): Boolean;
begin
  aBy := nil;
  var lIsHeld := False;
  for var lVersion in VersionsOf(aRecord.MasterOrSelf) do begin
    if IsTarget(lVersion._File) then begin
      lIsHeld := True;
      if lVersion.IsDeleted then begin
        aBy := lVersion;
        Exit(True);
      end;
    end;
    if not lVersion.IsPartialForm then
      aBy := lVersion;
  end;
  Result := Assigned(aBy) and aBy.IsDeleted;
  if Result or lIsHeld then
    Exit;
  aBy := WinnerBelowTarget(aRecord);
  Result := Assigned(aBy) and aBy.IsDeleted;
end;

// Morrowind's land textures by the numbers they have in a plugin
function TwbLandscapeMerge.PaletteOf(const aFile: IwbFile): TPalette;
var
  lTexture : IwbMainRecord;
  lNumber  : IwbElement;
begin
  if lmPalettes.TryGetValue(aFile.ElementID, Result) then
    Exit;
  Result := TPalette.Create;
  lmPalettes.Add(aFile.ElementID, Result);
  for var lElement in aFile.LandTextures(False) do
    if Supports(lElement, IwbMainRecord, lTexture) and not lTexture.IsMarkedDeleted and not lTexture.Flags.IsIgnored and (lTexture.EditorID <> '') then begin
      lNumber := lTexture.RecordBySignature['INTV'];
      if Assigned(lNumber) then
        Result.TryAdd(lNumber.NativeValue, lTexture);
    end;
end;

function TwbLandscapeMerge.TextureNamed(const aFile: IwbFile; const aName: string; out aNumber: Int64): IwbMainRecord;
begin
  for var lEntry in PaletteOf(aFile) do
    if SameText(lEntry.Value.EditorID, aName) then begin
      aNumber := lEntry.Key;
      Exit(lEntry.Value);
    end;
  Result := nil;
end;

procedure TwbLandscapeMerge.Bring(const aTexture: IwbMainRecord);
begin
  var lLast := aTexture;
  for var lVersion in VersionsOf(aTexture.MasterOrSelf) do
    if not lVersion.IsMarkedDeleted and not lVersion.Flags.IsIgnored then
      lLast := lVersion;
  if Assigned(lmTarget.ContainedRecordByLoadOrderFormID[lLast.LoadOrderFormID, True]) or not Assigned(lmTarget.AddCopy(lLast, [cfDeepCopy], wbNoCopyRules)) then
    raise Exception.Create(lLast.Name + ' can not be copied into ' + lmTarget.FileName);
  ForgetPalette(lmTarget);
end;

procedure TwbLandscapeMerge.ForgetPalette(const aFile: IwbFile);
begin
  lmPalettes.Remove(aFile.ElementID);
end;

procedure TwbLandscapeMerge.Report(const aText: string);
begin
  if Assigned(lmReport) then
    lmReport(aText);
end;

class function TwbLandscapeMerge.VersionsOf(const aMaster: IwbMainRecord): TDynMainRecords;
begin
  Result := [aMaster];
  for var i := 0 to Pred(aMaster.OverrideCount) do
    if (aMaster.Overrides[i].Signature = aMaster.Signature) and ([fsIsCompareLoad, fsIsDeltaPatch] * aMaster.Overrides[i]._File.FileStates <> [fsIsCompareLoad]) then
      Result := Result + [aMaster.Overrides[i]];
  for var i := 2 to High(Result) do
    for var j := i downto 2 do
      if Result[j]._File.LoadOrder < Result[Pred(j)]._File.LoadOrder then begin
        var lRecord := Result[j];
        Result[j] := Result[Pred(j)];
        Result[Pred(j)] := lRecord;
      end;
end;

class procedure TwbLandscapeMerge.Collect(const aElement: IwbElement; aInto: TList<IwbMainRecord>; aKnown: THashSet<Pointer>; const aHeldBy: IwbFile);
var
  lRecord    : IwbMainRecord;
  lContainer : IwbContainerElementRef;
  lGroup     : IwbGroupRecord;
  lGrid      : TwbGridCell;

  function IsWanted(const aMaster: IwbMainRecord): Boolean;
  begin
    if (aMaster.OverrideCount = 0) or not Assigned(aHeldBy) and (aMaster.OverrideCount = 1) then
      Exit(False);
    var lVersions := VersionsOf(aMaster);
    if Assigned(aHeldBy) then
      Result := (Length(lVersions) = 2) and aHeldBy.Equals(lVersions[1]._File)
    else
      Result := Length(lVersions) > 2;
  end;

begin
  if Supports(aElement, IwbMainRecord, lRecord) then begin
    if (lRecord.Signature = 'CELL') and lRecord.GameDefObj.IsMorrowind then begin
      if not lRecord.GetGridCell(lGrid) then
        Exit;
      lRecord := LandAt(lRecord, lGrid);
      if not Assigned(lRecord) then
        Exit;
    end;
    if lRecord.Signature = 'LAND' then begin
      lRecord := lRecord.MasterOrSelf;
      if not aKnown.Contains(lRecord.ElementID) and IsWanted(lRecord) then begin
        aKnown.Add(lRecord.ElementID);
        aInto.Add(lRecord);
      end;
    end else
      for var lVersion in VersionsOf(lRecord.MasterOrSelf) do
        if Assigned(lVersion.ChildGroup) then
          Collect(lVersion.ChildGroup, aInto, aKnown, aHeldBy);
    Exit;
  end;
  if Supports(aElement, IwbFile) then begin
    for var lSignature in TArray<TwbSignature>.Create('WRLD', 'CELL', 'LAND') do
      if (lSignature = 'WRLD') or aElement.GameDefObj.IsMorrowind then begin
        lGroup := (aElement as IwbFile).GroupBySignature[lSignature];
        if Assigned(lGroup) then
          Collect(lGroup, aInto, aKnown, aHeldBy);
      end;
    Exit;
  end;
  if Supports(aElement, IwbGroupRecord, lGroup) and ((lGroup.GroupType <> 8) or not aElement.GameDefObj.IsMorrowind) and Supports(aElement, IwbContainerElementRef, lContainer) then
    for var i := 0 to Pred(lContainer.ElementCount) do
      if Supports(lContainer.Elements[i], IwbGroupRecord) then
        Collect(lContainer.Elements[i], aInto, aKnown, aHeldBy)
      else if Supports(lContainer.Elements[i], IwbMainRecord, lRecord) and ((lRecord.Signature = 'LAND') or (lRecord.Signature = 'CELL') and lRecord.GameDefObj.IsMorrowind) then
        Collect(lRecord, aInto, aKnown, aHeldBy);
end;

// Morrowind: a landscape goes by its grid alone, whatever stands around it in a file
class function TwbLandscapeMerge.LandAt(const aBeside: IwbMainRecord; const aGrid: TwbGridCell): IwbMainRecord;
const
  cLand : TwbSignature = 'LAND';
var
  lDef : PwbMainRecordDef;
  lKey : TwbFormID;
begin
  if aBeside.GameDefObj.FindRecordDef(cLand, lDef) and aGrid.ToGridKey(lDef^.GetGridFormIDBase, lKey) then
    for var lFile in aBeside.ContextObj.Files do begin
      Result := lFile.ContainedRecordByLoadOrderFormID[lKey, True];
      if Assigned(Result) and (Result.Signature = 'LAND') then
        Exit(Result.MasterOrSelf);
    end;
  Result := nil;
end;

function TwbLandscapeMerge.LandBelow(const aWorld: IwbMainRecord; const aGrid: TwbGridCell): IwbMainRecord;
begin
  for var lWorldVersion in VersionsOf(aWorld) do begin
    var lCell := lWorldVersion.ChildByGridCell[aGrid];
    if Assigned(lCell) then begin
      for var lCellVersion in VersionsOf(lCell.MasterOrSelf) do begin
        Result := lCellVersion.ChildBySignature['LAND'];
        if Assigned(Result) then
          Exit(Result.MasterOrSelf);
      end;
      Break;
    end;
  end;
  Result := nil;
end;

function TwbLandscapeMerge.NeighborAt(const aLand, aWorld: IwbMainRecord; const aGrid: TwbGridCell): TLandscape;
var
  lLand : IwbMainRecord;
begin
  var lKey := Format('%d %d', [aGrid.x, aGrid.y]);
  if Assigned(aWorld) then
    lKey := aWorld.MasterOrSelf.LoadOrderFormID.ToString + ' ' + lKey;
  if lmNeighbors.TryGetValue(lKey, Result) then
    Exit;
  Result := nil;
  if lmLayout.HasSquares then
    lLand := LandAt(aLand, aGrid)
  else
    lLand := LandBelow(aWorld.MasterOrSelf, aGrid);
  if Assigned(lLand) and not lmByRecord.TryGetValue(lLand.LoadOrderFormID.ToCardinal, Result) then begin
    try
      Result := TLandscape.Create(Self, lLand, False);
    except
      on E: EAbort do
        raise;
      on E: Exception do begin
        Result := nil;
        Report(Format('%s can not be read, and the border to it is not looked at: %s', [lLand.Name, E.Message]));
      end;
    end;
    if Assigned(Result) then begin
      lmRead.Add(Result);
      lmByRecord.Add(lLand.LoadOrderFormID.ToCardinal, Result);
    end;
  end;
  lmNeighbors.Add(lKey, Result);
end;

procedure TwbLandscapeMerge.Plan(aLandscapes: TList<IwbMainRecord>);
begin
  if aLandscapes.Count > 0 then
    lmLayout := TLandLayout.Create(aLandscapes[0].GameDefObj);
  lmCodec := wbLandHeightsCodec(lmLayout.Points);
  for var lMaster in aLandscapes do begin
    var lLandscape: TLandscape;
    try
      lLandscape := TLandscape.Create(Self, lMaster, True);
    except
      on E: EAbort do
        raise;
      on E: Exception do begin
        Inc(lmUnread);
        Report(Format('%s: not combined, %s', [lMaster.Name, E.Message]));
        Continue;
      end;
    end;
    lmPlanned.Add(lLandscape);
    lmByRecord.AddOrSetValue(lMaster.LoadOrderFormID.ToCardinal, lLandscape);
    lLandscape.Plan;
    if lLandscape.LeftOut <> '' then
      Report(Format('%s: not combined, %s', [lLandscape.Name, lLandscape.LeftOut]))
    else if lLandscape.IsNeeded and lLandscape.HasOverlap then
      Report(lLandscape.OverlapText);
    if not lLandscape.IsNeeded then
      lLandscape.LetGo;
  end;
end;

function TwbLandscapeMerge.NeededCount(aWithOverlap: Boolean): Integer;
begin
  Result := 0;
  for var lLandscape in lmPlanned do
    if lLandscape.IsNeeded and (lLandscape.HasOverlap = aWithOverlap) then
      Inc(Result);
end;

function TwbLandscapeMerge.LeftOutCount: Integer;
begin
  Result := lmUnread;
  for var lLandscape in lmPlanned do
    if lLandscape.LeftOut <> '' then
      Inc(Result);
end;

// Made anew, a cell that holds nothing but its landscape is the winning one again. A worldspace, or a cell with more in it, is that only where it is a copy of another plugin's version: else it is the user's, or its plugin has changed since.
procedure TwbLandscapeMerge.PlanParents;
begin
  lmRenewed.Clear;
  if not lmAnew then
    Exit;
  var lSeen := THashSet<Cardinal>.Create;
  try
    for var lLandscape in lmPlanned do
      if Assigned(lLandscape.Present) or lLandscape.IsWritten then
        for var lParent in TDynMainRecords.Create(lLandscape.World, lLandscape.Cell) do
          if Assigned(lParent) and lSeen.Add(lParent.LoadOrderFormID.ToCardinal) then begin
            var lOwn := lmTarget.ContainedRecordByLoadOrderFormID[lParent.LoadOrderFormID, True];
            if not Assigned(lOwn) then
              Continue;
            var lIsCopy := (lOwn.Signature = 'CELL') and Assigned(lOwn.ChildGroup) and HoldsOnly(lOwn.ChildGroup, lLandscape.Master);
            lLandscape.IsCellRemoved := lIsCopy and lLandscape.IsRemoved;
            var lWinner := WinnerBelowTarget(lParent);
            if lLandscape.IsCellRemoved or not Assigned(lWinner) or lWinner.IsDeleted or SameRecord(lOwn, lWinner) then
              Continue;
            for var lVersion in VersionsOf(lParent.MasterOrSelf) do
              if not lIsCopy and (lVersion._File.LoadOrder < lmTarget.LoadOrder) then
                lIsCopy := SameRecord(lOwn, lVersion);
            if lIsCopy then
              lmRenewed.Add(lWinner)
            else
              Report(Format('%s: "%s" has a version of its own, which stays and hides what "%s" has there', [lOwn.Name, lmTarget.FileName, lWinner._File.FileName]));
          end;
  finally
    lSeen.Free;
  end;
end;

function TwbLandscapeMerge.HasWork(aWithOverlaps: Boolean): Boolean;
begin
  Result := False;
  for var lLandscape in lmPlanned do begin
    lLandscape.IsWritten := lLandscape.IsNeeded and (aWithOverlaps or not lLandscape.HasOverlap);
    lLandscape.IsRemoved := lmAnew and not lLandscape.IsWritten and not lLandscape.IsKept and Assigned(lLandscape.Present) and not lLandscape.Present.Equals(lLandscape.Winner.Rec);
    Result := Result or lLandscape.IsWritten or lLandscape.IsRemoved;
  end;
end;

function TwbLandscapeMerge.Summary: string;
var
  lText : string;

  procedure Tell(aCount: Integer; const aOne, aMany: string);
  begin
    if aCount = 0 then
      Exit;
    if lText <> '' then
      lText := lText + ', ';
    if aCount = 1 then
      lText := lText + '1 ' + aOne
    else
      lText := lText + IntToStr(aCount) + ' ' + aMany;
  end;

begin
  var lAll := lmUnread;
  var lWritten := 0;
  var lThere := 0;
  var lDeclined := 0;
  var lNeedless := 0;
  var lLeftOut := lmUnread;
  var lFailed := 0;
  var lRemoved := 0;
  for var lLandscape in lmPlanned do begin
    Inc(lRemoved, Ord(lLandscape.IsRemoved));
    Inc(lAll);
    if lLandscape.IsFailed then
      Inc(lFailed)
    else if lLandscape.IsThere then
      Inc(lThere)
    else if lLandscape.IsWritten then
      Inc(lWritten)
    else if lLandscape.LeftOut <> '' then
      Inc(lLeftOut)
    else if lLandscape.IsNeeded then
      Inc(lDeclined)
    else
      Inc(lNeedless);
  end;
  lText := '';
  Tell(lWritten, 'is combined', 'are combined');
  Tell(lThere, 'was there already', 'were there already');
  Tell(lDeclined, 'is left to the last plugin, with the same places changed differently', 'are left to the last plugin, with the same places changed differently');
  Tell(lNeedless, 'needs nothing', 'need nothing');
  Tell(lLeftOut, 'is left out', 'are left out');
  Tell(lFailed, 'could not be written', 'could not be written');
  Result := Format('Landscapes that more than one plugin changes: %d. %s.', [lAll, lText]).Replace('. .', '.');
  lText := '';
  Tell(lRemoved, 'old version was removed', 'old versions were removed');
  if lText <> '' then
    Result := Result + ' ' + lText + '.';
end;

function TwbLandscapeMerge.Write(const aTarget: IwbFile; aWithOverlaps: Boolean): Integer;
var
  lMasters : TwbFilesSet;
  lNames   : TStringList;
  lBefore  : TDynElements;
begin
  Result := 0;
  if not HasWork(aWithOverlaps) then
    Exit;
  lmTarget := aTarget;
  for var lLandscape in lmPlanned do
    if lLandscape.IsWritten then
      lLandscape.PlanNormals;
  for var lLandscape in lmPlanned do
    if lLandscape.IsWritten then
      lLandscape.JoinBorders;
  for var lLandscape in lmPlanned do
    if lLandscape.IsWritten then begin
      lLandscape.TakeJoined;
      if Assigned(lLandscape.Present) and lLandscape.HoldsResult(lLandscape.Present) then begin
        lLandscape.IsWritten := False;
        lLandscape.IsThere := True;
      end;
    end;

  PlanParents;
  lBefore := nil;
  if lmLayout.HasSquares then
    lBefore := lmTarget.LandTextures(False);

  lMasters := TwbFilesSet.Create;
  lNames := TStringList.Create;
  try
    for var lWinner in lmRenewed do
      lWinner.ReportRequiredMastersForCopy(lMasters, False, False, lmTarget);
    for var lLandscape in lmPlanned do
      if lLandscape.IsWritten then
        lLandscape.ReportMasters(lMasters);
    for var lFile in lmTarget.RequiredMastersFor(lMasters) do
      lNames.Add(lFile.FileName);
    lmTarget.AddMastersIfMissing(lNames);
  finally
    lNames.Free;
    lMasters.Free;
  end;

  for var lWinner in lmRenewed do
    if not Assigned(lmTarget.AddCopy(lWinner, [cfDeepCopy, cfAllowOverwrite], wbNoCopyRules)) then
      Report(Format('Error: %s can not be copied into "%s", which keeps an older version of it', [lWinner.Name, lmTarget.FileName]));
  for var lLandscape in lmPlanned do
    if lLandscape.IsRemoved then begin
      var lOld := lLandscape.Present;
      lLandscape.Present := nil;
      if lLandscape.IsCellRemoved then
        lOld := lmTarget.ContainedRecordByLoadOrderFormID[lLandscape.Cell.LoadOrderFormID, True];
      lOld.Remove;
    end else if lLandscape.IsWritten then
      try
        lLandscape.Write;
        Inc(Result);
        if lLandscape.Gaps > 0 then
          Report(Format('%s: at %d points of its border it does not meet the landscapes around it any more', [lLandscape.Name, lLandscape.Gaps]));
      except
        on E: EAbort do
          raise;
        on E: Exception do begin
          lLandscape.IsFailed := True;
          Report(Format('Error: %s could not be written: %s', [lLandscape.Name, E.Message]));
        end;
      end;

  // a winning version brings all its textures along, those too that others painted over
  if lmLayout.HasSquares then begin
    lBefore := lBefore + lmTarget.LandTextures(True);
    for var lTexture in lmTarget.LandTextures(False) do begin
      var lIsKept := False;
      for var lOther in lBefore do
        lIsKept := lIsKept or lOther.Equals(lTexture);
      if not lIsKept then
        lTexture.Remove;
    end;
  end;
end;

initialization
  InitCopies;
end.
