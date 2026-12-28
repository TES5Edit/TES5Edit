unit wbRecordFilter;

interface

uses
  System.Generics.Collections,
  System.RegularExpressionsCore,

  wbInterface,
  wbConflict;

type
  TwbRecordCriterion = (
    rcCanConflict,
    rcConflictAll,
    rcConflictThis,
    rcInjected,
    rcReferencesInjected,
    rcNotReachable,
    rcDeleted,
    rcSignature,
    rcEditorID,
    rcName,
    rcElementValue,
    rcVisibleWhenDistant,
    rcBaseSignature,
    rcScaledActor,
    rcBaseFormID,
    rcBaseEditorID,
    rcBaseName,
    rcHasVWDMesh,
    rcPersistent,
    rcUnnecessaryPersistent,
    rcMasterIsTemporary,
    rcOrIsMaster,
    rcPositionChanged,
    rcHasPrecombinedMesh,
    rcScript
  );
  TwbRecordCriteria = set of TwbRecordCriterion;

const
  rcsText   = [rcSignature, rcEditorID, rcName, rcElementValue, rcBaseSignature, rcBaseEditorID, rcBaseName];
  rcsOneRun = [rcCanConflict, rcScript];

type
  TwbRecordFilter = class
  public
    Criteria     : TwbRecordCriteria;
    Wanted       : TwbRecordCriteria;
    Texts        : array[TwbRecordCriterion] of string;
    UseRegex     : Boolean;
    ConflictAll  : TConflictAllSet;
    ConflictThis : TConflictThisSet;
    procedure Clear;
    procedure Ask(aCriterion: TwbRecordCriterion; aAsked: Boolean = True); overload;
    procedure Ask(aCriterion: TwbRecordCriterion; aAsked, aWanted: Boolean); overload;
    procedure Ask(aCriterion: TwbRecordCriterion; aAsked: Boolean; const aText: string); overload;
    procedure Want(aCriterion: TwbRecordCriterion; aWanted: Boolean);
  end;

  TwbRecordFilterScript = reference to function(const aMainRecord: IwbMainRecord): Boolean;

  TwbRecordFilterRun = class
  private type
    TSignatures = THashSet<TwbSignature>;
  private
    frConflictView    : TwbConflictView;
    frScript          : TwbRecordFilterScript;
    frCriteria        : TwbRecordCriteria;
    frWanted          : TwbRecordCriteria;
    frConflictAll     : TConflictAllSet;
    frConflictThis    : TConflictThisSet;
    frUpperTexts      : array[TwbRecordCriterion] of string;
    frRegexes         : array[TwbRecordCriterion] of TPerlRegEx;
    frBaseFormID      : TwbFormID;
    frSignatures      : TSignatures;
    frBaseSignatures  : TSignatures;
    frTopGroups       : TSignatures;
    frKeepsReferences : Boolean;
    procedure KeepSignatures(const aSignatures: array of TwbSignature);
    procedure PrepareTexts(aFilter: TwbRecordFilter);
    procedure PrepareSignatures(aFilter: TwbRecordFilter);
    procedure PrepareTopGroups;
    function Matches(aCriterion: TwbRecordCriterion; const aText: string): Boolean;
    function HoldsValue(const aElement: IwbElement): Boolean;
    function RecordHoldsValue(const aMainRecord: IwbMainRecord): Boolean;
    function AcceptsReference(const aMainRecord: IwbMainRecord): Boolean;
    function AcceptsPersistent(const aMainRecord: IwbMainRecord): Boolean;
  public
    constructor Create(aFilter: TwbRecordFilter; aConflictView: TwbConflictView; aReachableBuilt: Boolean; const aScript: TwbRecordFilterScript);
    destructor Destroy; override; final;
    function AcceptsNothing: Boolean;
    function AcceptsTopGroup(const aSignature: TwbSignature): Boolean;
    function AcceptsChain(const aMainRecord: IwbMainRecord): Boolean;
    function Accepts(const aElement: IwbElement): Boolean;
    function AcceptsVerdict(aConflictAll: TConflictAll; aConflictThis: TConflictThis): Boolean;
    function LimitsTopGroups: Boolean;
    function NeedsReferencedBy: Boolean;
    property Criteria: TwbRecordCriteria read frCriteria;
    property KeepsReferences: Boolean read frKeepsReferences;
  end;

implementation

uses
  System.Classes,
  System.Math,
  System.SysUtils,

  wbImplementation;

const
  rcsBaseRecord       = [rcBaseEditorID, rcBaseName, rcHasVWDMesh];
  rcsReference        = rcsBaseRecord + [rcVisibleWhenDistant, rcBaseSignature, rcScaledActor, rcBaseFormID, rcPersistent, rcHasPrecombinedMesh];
  rcsMainRecord       = rcsReference + [rcInjected, rcReferencesInjected, rcNotReachable, rcDeleted, rcSignature, rcEditorID, rcName, rcElementValue, rcScript];
  rcsWithPersistent   = [rcUnnecessaryPersistent, rcMasterIsTemporary, rcOrIsMaster, rcPositionChanged];
  rcsWithUnnecessary  = [rcMasterIsTemporary, rcOrIsMaster];

function IsMasterTemporary(const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := not aMainRecord.IsMaster and not aMainRecord.Master.IsPersistent;
end;

function IsUnnecessaryPersistent(const aMainRecord: IwbMainRecord): Boolean;
var
  lTeleport : IwbContainerElementRef;
  lBase     : IwbMainRecord;
begin
  if aMainRecord.IsDeleted then
    Exit(IsMasterTemporary(aMainRecord));

  Result := False;
  if (aMainRecord.Signature <> 'ACHR') and (aMainRecord.Signature <> 'REFR') then
    Exit;

  var lGameDef := aMainRecord.GameDefObj;
  if gcReferencesEmbeddedInCell in lGameDef.Capabilities then begin
    lBase := aMainRecord.BaseRecord;
    Exit(Assigned(lBase) and
      aMainRecord.Def.IsValidBaseSignature(lBase.Signature) and
      (lBase.Flags._Flags and $400 = 0) and
      (lBase.Signature <> 'NPC_') and
      (lBase.Signature <> 'CREA') and
      not (Supports(aMainRecord.ElementByName['Teleport Data'], IwbContainerElementRef, lTeleport) and
        Assigned(lTeleport.ElementBySignature['DODT'])));
  end;

  if (lGameDef.IsSkyrim or lGameDef.IsFallout4 or lGameDef.IsFallout76 or lGameDef.IsStarfield) and (aMainRecord.Flags._Flags and $10000 <> 0) then
    Exit;

  if aMainRecord.ReferencedByCount > 0 then
    Exit;

  if Assigned(aMainRecord.RecordBySignature['XTEL']) then
    Exit;

  var lName := aMainRecord.RecordBySignature['NAME'];
  if not Assigned(lName) then
    Exit;
  var lBaseID: Int64 := lName.NativeValue;
  case lBaseID of
    $4, $5, $6, $10, $12, $15, $1F, $34, $3B, $138C0, $3DF55:
      Exit;
  end;
  if not Supports(lName.LinksTo, IwbMainRecord, lBase) then
    Exit;

  Result := not (
    Assigned(lBase.RecordBySignature['SCRI']) or
    ((lBase.Signature = 'ACTI') and Assigned(lBase.RecordBySignature['WNAM'])) or
    (lBase.Signature = 'SBSP') or
    (lBase.Signature = 'TXST'));
end;

{ TwbRecordFilter }

procedure TwbRecordFilter.Clear;
begin
  Criteria := [];
  Wanted := [];
  for var lCriterion := Low(Texts) to High(Texts) do
    Texts[lCriterion] := '';
  UseRegex := False;
  ConflictAll := [];
  ConflictThis := [];
end;

procedure TwbRecordFilter.Ask(aCriterion: TwbRecordCriterion; aAsked: Boolean);
begin
  if aAsked then
    Include(Criteria, aCriterion)
  else
    Exclude(Criteria, aCriterion);
end;

procedure TwbRecordFilter.Ask(aCriterion: TwbRecordCriterion; aAsked, aWanted: Boolean);
begin
  Ask(aCriterion, aAsked);
  Want(aCriterion, aWanted);
end;

procedure TwbRecordFilter.Ask(aCriterion: TwbRecordCriterion; aAsked: Boolean; const aText: string);
begin
  Ask(aCriterion, aAsked);
  Texts[aCriterion] := aText;
end;

procedure TwbRecordFilter.Want(aCriterion: TwbRecordCriterion; aWanted: Boolean);
begin
  if aWanted then
    Include(Wanted, aCriterion)
  else
    Exclude(Wanted, aCriterion);
end;

{ TwbRecordFilterRun }

constructor TwbRecordFilterRun.Create(aFilter: TwbRecordFilter; aConflictView: TwbConflictView; aReachableBuilt: Boolean; const aScript: TwbRecordFilterScript);
begin
  inherited Create;
  frConflictView := aConflictView;
  frScript := aScript;
  frWanted := aFilter.Wanted;
  frConflictAll := aFilter.ConflictAll;
  frConflictThis := aFilter.ConflictThis;

  frCriteria := aFilter.Criteria - [rcBaseFormID];
  if frConflictAll = [Low(TConflictAll)..High(TConflictAll)] then
    Exclude(frCriteria, rcConflictAll);
  if frConflictThis = [Low(TConflictThis)..High(TConflictThis)] then
    Exclude(frCriteria, rcConflictThis);
  if not aReachableBuilt then
    Exclude(frCriteria, rcNotReachable);
  if not (rcPersistent in frCriteria) then
    frCriteria := frCriteria - rcsWithPersistent;
  if not (rcUnnecessaryPersistent in frCriteria) then
    frCriteria := frCriteria - rcsWithUnnecessary;

  if (rcBaseEditorID in frCriteria) and (Length(aFilter.Texts[rcBaseEditorID]) in [8, 9]) then
    try
      frBaseFormID := TwbFormID.FromStr(aFilter.Texts[rcBaseEditorID]);
      frCriteria := frCriteria - [rcBaseEditorID] + [rcBaseFormID];
    except
      on E: Exception do;
    end;

  PrepareTexts(aFilter);
  PrepareSignatures(aFilter);
  PrepareTopGroups;
end;

destructor TwbRecordFilterRun.Destroy;
begin
  for var lRegex in frRegexes do
    lRegex.Free;
  frSignatures.Free;
  frBaseSignatures.Free;
  frTopGroups.Free;
  inherited;
end;

procedure TwbRecordFilterRun.PrepareTexts(aFilter: TwbRecordFilter);
begin
  for var lCriterion in (rcsText - [rcSignature, rcBaseSignature]) * frCriteria do
    if aFilter.UseRegex then begin
      var lRegex := TPerlRegEx.Create;
      frRegexes[lCriterion] := lRegex;
      lRegex.RegEx := aFilter.Texts[lCriterion];
      lRegex.Options := [preCaseLess, preMultiLine];
      lRegex.Compile;
    end else
      frUpperTexts[lCriterion] := AnsiUpperCase(aFilter.Texts[lCriterion]);
end;

procedure TwbRecordFilterRun.KeepSignatures(const aSignatures: array of TwbSignature);
begin
  var lKept := TSignatures.Create;
  for var lSignature in aSignatures do
    if not Assigned(frSignatures) or frSignatures.Contains(lSignature) then
      lKept.Add(lSignature);
  frSignatures.Free;
  frSignatures := lKept;
end;

procedure TwbRecordFilterRun.PrepareSignatures(aFilter: TwbRecordFilter);

  function Parse(aCriterion: TwbRecordCriterion): TSignatures;
  begin
    if not (aCriterion in frCriteria) then
      Exit(nil);
    Result := TSignatures.Create;
    var lList := TStringList.Create;
    try
      lList.CommaText := UpperCase(aFilter.Texts[aCriterion]);
      for var lText in lList do
        if Length(lText) = 4 then
          Result.Add(StrToSignature(lText));
    finally
      lList.Free;
    end;
  end;

begin
  var lGameDef := frConflictView.Context.GameDefObj;
  frSignatures := Parse(rcSignature);
  frBaseSignatures := Parse(rcBaseSignature);

  if rcScaledActor in frCriteria then
    if gcReferencesEmbeddedInCell in lGameDef.Capabilities then
      KeepSignatures(['REFR'])
    else
      KeepSignatures(['ACHR', 'ACRE']);
  if rcHasVWDMesh in frCriteria then
    KeepSignatures(['REFR']);

  if not Assigned(frBaseSignatures) then
    Exit;
  var lPlacing := TSignatures.Create;
  try
    for var i := Low(lGameDef.RecordDefs) to High(lGameDef.RecordDefs) do begin
      var lDef := lGameDef.RecordDefs[i].rdeDef;
      if lDef.IsReference then
        for var j := 0 to Pred(lDef.BaseSignatureCount) do
          if frBaseSignatures.Contains(lDef.BaseSignatures[j]) then
            lPlacing.Add(lDef.DefaultSignature);
    end;
    KeepSignatures(lPlacing.ToArray);
  finally
    lPlacing.Free;
  end;
end;

procedure TwbRecordFilterRun.PrepareTopGroups;
var
  lDef : PwbMainRecordDef;

  procedure AddGroupOf(const aSignatures: array of TwbSignature; const aGroup: TwbSignature);
  begin
    for var lSignature in aSignatures do
      if frTopGroups.Contains(lSignature) then begin
        frTopGroups.Add(aGroup);
        Exit;
      end;
  end;

begin
  frKeepsReferences := not Assigned(frSignatures);
  if frKeepsReferences then
    Exit;

  var lGameDef := frConflictView.Context.GameDefObj;
  frTopGroups := TSignatures.Create(frSignatures);
  for var lSignature in frSignatures do
    if lGameDef.FindRecordDef(lSignature, lDef) and lDef^.IsReference then
      frKeepsReferences := True;
  if frKeepsReferences then
    frTopGroups.Add('CELL');
  AddGroupOf(['LAND', 'PGRD', 'NAVM'], 'CELL');
  AddGroupOf(['ROAD', 'CELL'], 'WRLD');
  AddGroupOf(['INFO'], 'DIAL');
  if gcVWDAsQuestChildren in lGameDef.Capabilities then
    AddGroupOf(['DIAL', 'DLBR', 'SCEN'], 'QUST');
end;

function TwbRecordFilterRun.LimitsTopGroups: Boolean;
begin
  Result := Assigned(frTopGroups);
end;

function TwbRecordFilterRun.AcceptsTopGroup(const aSignature: TwbSignature): Boolean;
begin
  Result := not Assigned(frTopGroups) or frTopGroups.Contains(aSignature);
end;

function TwbRecordFilterRun.AcceptsNothing: Boolean;
begin
  Result :=
    ((rcConflictAll in frCriteria) and (frConflictAll = [])) or
    ((rcConflictThis in frCriteria) and (frConflictThis = [])) or
    ((frCriteria * rcsBaseRecord <> []) and not frKeepsReferences) or
    (Assigned(frSignatures) and frSignatures.IsEmpty);
end;

function TwbRecordFilterRun.NeedsReferencedBy: Boolean;
begin
  Result := (rcUnnecessaryPersistent in frCriteria) and (rcPersistent in frWanted) and
    not (gcReferencesEmbeddedInCell in frConflictView.Context.GameDefObj.Capabilities);
end;

function TwbRecordFilterRun.AcceptsChain(const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := not (rcCanConflict in frCriteria) or (aMainRecord.MasterOrSelf.OverrideCount > 1);
end;

function TwbRecordFilterRun.AcceptsVerdict(aConflictAll: TConflictAll; aConflictThis: TConflictThis): Boolean;
begin
  Result :=
    (not (rcConflictAll in frCriteria) or (aConflictAll in frConflictAll)) and
    (not (rcConflictThis in frCriteria) or (aConflictThis in frConflictThis));
end;

function TwbRecordFilterRun.Matches(aCriterion: TwbRecordCriterion; const aText: string): Boolean;
begin
  var lRegex := frRegexes[aCriterion];
  if not Assigned(lRegex) then
    Exit(Pos(frUpperTexts[aCriterion], AnsiUpperCase(aText)) > 0);
  lRegex.Subject := aText;
  Result := lRegex.Match;
end;

function TwbRecordFilterRun.HoldsValue(const aElement: IwbElement): Boolean;
var
  lContainer : IwbContainerElementRef;
begin
  Result := False;
  if not Supports(aElement, IwbContainerElementRef, lContainer) then
    Exit;
  if lContainer.ElementCount = 0 then
    Exit(Matches(rcElementValue, aElement.Value));
  for var i := 0 to Pred(lContainer.ElementCount) do
    if HoldsValue(lContainer.Elements[i]) then
      Exit(True);
end;

function TwbRecordFilterRun.RecordHoldsValue(const aMainRecord: IwbMainRecord): Boolean;
begin
  var lKeepAlive := wbCreateMainRecordKeepAliveRoot(aMainRecord);
  Result := HoldsValue(aMainRecord);
end;

function TwbRecordFilterRun.Accepts(const aElement: IwbElement): Boolean;
var
  lMainRecord : IwbMainRecord;
begin
  if frCriteria * rcsMainRecord = [] then
    Exit(True);

  Result := False;
  if not Supports(aElement, IwbMainRecord, lMainRecord) then
    Exit;
  if (rcInjected in frCriteria) and (lMainRecord.IsInjected <> (rcInjected in frWanted)) then
    Exit;
  if (rcReferencesInjected in frCriteria) and (lMainRecord.ReferencesInjected <> (rcReferencesInjected in frWanted)) then
    Exit;
  if (rcNotReachable in frCriteria) and (lMainRecord.IsNotReachable <> (rcNotReachable in frWanted)) then
    Exit;
  if (rcDeleted in frCriteria) and not lMainRecord.IsDeleted then
    Exit;
  if Assigned(frSignatures) and not frSignatures.Contains(lMainRecord.Signature) then
    Exit;
  var lAsksReference := frCriteria * rcsReference <> [];
  if lAsksReference and not (Assigned(lMainRecord.Def) and lMainRecord.Def.IsReference) then
    Exit;
  if (rcEditorID in frCriteria) and not Matches(rcEditorID, lMainRecord.EditorID) then
    Exit;
  if (rcName in frCriteria) and not Matches(rcName, lMainRecord.DisplayName[True]) then
    Exit;
  if (rcElementValue in frCriteria) and not RecordHoldsValue(lMainRecord) then
    Exit;
  if lAsksReference and not AcceptsReference(lMainRecord) then
    Exit;
  Result := not (rcScript in frCriteria) or (Assigned(frScript) and frScript(lMainRecord));
end;

function TwbRecordFilterRun.AcceptsReference(const aMainRecord: IwbMainRecord): Boolean;
var
  lScale : IwbRecord;
begin
  Result := False;
  if (rcVisibleWhenDistant in frCriteria) and (aMainRecord.IsVisibleWhenDistant <> (rcVisibleWhenDistant in frWanted)) then
    Exit;
  if (rcBaseFormID in frCriteria) and (aMainRecord.BaseRecordID <> frBaseFormID) then
    Exit;
  if Assigned(frBaseSignatures) and not frBaseSignatures.Contains(aMainRecord.BaseRecordSignature) then
    Exit;

  if rcScaledActor in frCriteria then begin
    if not Supports(aMainRecord.RecordBySignature['XSCL'], IwbRecord, lScale) or SameValue(lScale.NativeValue, 1) then
      Exit;
    if gcReferencesEmbeddedInCell in frConflictView.Context.GameDefObj.Capabilities then begin
      var lBaseSignature := aMainRecord.BaseRecordSignature;
      if (lBaseSignature <> 'NPC_') and (lBaseSignature <> 'CREA') and (lBaseSignature <> 'LEVC') then
        Exit;
    end;
  end;

  if frCriteria * rcsBaseRecord <> [] then begin
    var lBase := aMainRecord.BaseRecord;
    if not Assigned(lBase) then
      Exit;
    if (rcBaseEditorID in frCriteria) and not Matches(rcBaseEditorID, lBase.EditorID) then
      Exit;
    if (rcBaseName in frCriteria) and not Matches(rcBaseName, lBase.DisplayName[True]) then
      Exit;
    if (rcHasVWDMesh in frCriteria) and (lBase.HasVisibleWhenDistantMesh <> (rcHasVWDMesh in frWanted)) then
      Exit;
  end;

  if (rcPersistent in frCriteria) and not AcceptsPersistent(aMainRecord) then
    Exit;
  Result := not (rcHasPrecombinedMesh in frCriteria) or (aMainRecord.HasPrecombinedMesh = (rcHasPrecombinedMesh in frWanted));
end;

function TwbRecordFilterRun.AcceptsPersistent(const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;
  if aMainRecord.IsPersistent <> (rcPersistent in frWanted) then
    Exit;
  if (rcUnnecessaryPersistent in frCriteria) and not IsUnnecessaryPersistent(aMainRecord) then
    Exit;
  if (rcMasterIsTemporary in frCriteria) and not IsMasterTemporary(aMainRecord) and not ((rcOrIsMaster in frCriteria) and aMainRecord.IsMaster) then
    Exit;
  Result := not (rcPositionChanged in frCriteria) or frConflictView.IsPositionChanged(aMainRecord);
end;

end.
