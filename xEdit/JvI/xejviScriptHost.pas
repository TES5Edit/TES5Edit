{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xejviScriptHost;

{$I xeDefines.inc}

interface

implementation

uses
  System.Classes,
  System.RegularExpressionsCore,
  System.SysUtils,

  JvInterpreter,

  wbDataFormat,
  xeInit,
  wbInterface,
  wbRecordFilter,

  xeMainForm,
  xeScriptHost;

type
  TxejviScript = class(TInterfacedObject, IxeScript)
  protected {private}
    FScriptPath : string;
    FScript     : string;
    FProgram    : TJvInterpreterProgram;

    procedure JvInterpreterProgramGetUnitSource(UnitName: string; var Source: string; var Done: Boolean);
    procedure JvInterpreterProgramStatement(Sender: TObject);
    procedure JvInterpreterProgramSetValue(Sender: TObject; Identifier: string; const Value: Variant; Args: TJvInterpreterArgs; var Done: Boolean);
  protected
    constructor Create(const aScriptFile: string; aScript: string);

    { IxeScript }
    function CallFunction(const aName: string; const aParams: array of Variant): Variant;
    function FunctionExists(const aName: string): Boolean;
    function FunctionIsEmpty(const aName: string): Boolean;
    function GetLastErrorLocation: string;
  public
    destructor Destroy; override; final;
  end;

  TxejviScriptHost = class(TxeScriptHost)
  protected
    class function GetName: string; override; final;
    function CreateScriptInternal(const aScriptFile, aScript: string): IxeScript; override; final;
  public
    constructor Create; override; final;
  end;

type
  TFilterVariable = record
    Name      : string;
    Criterion : TwbRecordCriterion;
    IsValue   : Boolean;
  end;

const
  FilterVariables : array[0..36] of TFilterVariable = (
    (Name: 'FilterScripted'; Criterion: rcScript),
    (Name: 'FilterConflictAll'; Criterion: rcConflictAll),
    (Name: 'FilterConflictThis'; Criterion: rcConflictThis),
    (Name: 'FilterByInjectStatus'; Criterion: rcInjected),
    (Name: 'FilterInjectStatus'; Criterion: rcInjected; IsValue: True),
    (Name: 'FilterByReferencesInjectedStatus'; Criterion: rcReferencesInjected),
    (Name: 'FilterReferencesInjectedStatus'; Criterion: rcReferencesInjected; IsValue: True),
    (Name: 'FilterByNotReachableStatus'; Criterion: rcNotReachable),
    (Name: 'FilterNotReachableStatus'; Criterion: rcNotReachable; IsValue: True),
    (Name: 'FilterDeleted'; Criterion: rcDeleted),
    (Name: 'FilterBySignature'; Criterion: rcSignature),
    (Name: 'FilterSignatures'; Criterion: rcSignature; IsValue: True),
    (Name: 'FilterByEditorID'; Criterion: rcEditorID),
    (Name: 'FilterEditorID'; Criterion: rcEditorID; IsValue: True),
    (Name: 'FilterByName'; Criterion: rcName),
    (Name: 'FilterName'; Criterion: rcName; IsValue: True),
    (Name: 'FilterByElementValue'; Criterion: rcElementValue),
    (Name: 'FilterElementValue'; Criterion: rcElementValue; IsValue: True),
    (Name: 'FilterByVWD'; Criterion: rcVisibleWhenDistant),
    (Name: 'FilterVWD'; Criterion: rcVisibleWhenDistant; IsValue: True),
    (Name: 'FilterByBaseSignature'; Criterion: rcBaseSignature),
    (Name: 'FilterBaseSignatures'; Criterion: rcBaseSignature; IsValue: True),
    (Name: 'FilterScaledActors'; Criterion: rcScaledActor),
    (Name: 'FilterByBaseEditorID'; Criterion: rcBaseEditorID),
    (Name: 'FilterBaseEditorID'; Criterion: rcBaseEditorID; IsValue: True),
    (Name: 'FilterByBaseName'; Criterion: rcBaseName),
    (Name: 'FilterBaseName'; Criterion: rcBaseName; IsValue: True),
    (Name: 'FilterByHasVWDMesh'; Criterion: rcHasVWDMesh),
    (Name: 'FilterHasVWDMesh'; Criterion: rcHasVWDMesh; IsValue: True),
    (Name: 'FilterByPersistent'; Criterion: rcPersistent),
    (Name: 'FilterPersistent'; Criterion: rcPersistent; IsValue: True),
    (Name: 'FilterUnnecessaryPersistent'; Criterion: rcUnnecessaryPersistent),
    (Name: 'FilterMasterIsTemporary'; Criterion: rcMasterIsTemporary),
    (Name: 'FilterIsMaster'; Criterion: rcOrIsMaster),
    (Name: 'FilterPersistentPosChanged'; Criterion: rcPositionChanged),
    (Name: 'FilterByHasPrecombinedMesh'; Criterion: rcHasPrecombinedMesh),
    (Name: 'FilterHasPrecombinedMesh'; Criterion: rcHasPrecombinedMesh; IsValue: True)
  );

function SetFilterVariable(aFilter: TwbRecordFilter; const aName: string; const aValue: Variant): Boolean;
begin
  for var lVariable in FilterVariables do
    if SameText(aName, lVariable.Name) then begin
      if not lVariable.IsValue then
        aFilter.Ask(lVariable.Criterion, Boolean(aValue))
      else if lVariable.Criterion in rcsText then
        aFilter.Texts[lVariable.Criterion] := aValue
      else
        aFilter.Want(lVariable.Criterion, aValue);
      Exit(True);
    end;
  Result := False;
end;

procedure TxejviScript.JvInterpreterProgramSetValue(Sender: TObject;
  Identifier: string; const Value: Variant; Args: TJvInterpreterArgs;
  var Done: Boolean);
var
  i, v: Integer;
begin
  with frmMain, FrontNav do
  if SameText(Identifier, 'ScriptProcessElements') then begin
    ScriptProcessElements := [];
    v := V2S(Value);
    for i := Integer(Low(TwbElementType)) to Integer(High(TwbElementType)) do
      if (v and (1 shl i)) > 0 then
        Include(ScriptProcessElements, TwbElementType(i));
    if ScriptProcessElements = [] then
      ScriptProcessElements := [etMainRecord];
    Done := True;
  end else
  if SameText(Identifier, 'ScriptProcessSignatures') then begin
    var sl := TStringList.Create;
    try
      sl.CommaText := Value;
      for i := 0 to Pred(sl.Count) do begin
        var s := Trim(sl[i]);
        if Length(s) <> 4 then
          JvInterpreterErrorN(ieDirectInvalidArgument, 0, Format('ScriptProcessSignatures expects a comma separated list of 4 character signatures. The signature "%s" is not a valid candidate.', [s])); // or ieNotEnoughParams, ieIncompatibleTypes or others.
        sl[i] := UpperCase(s); // trimmed and semi-validated so set uppercase to simplify check later
      end;
      ScriptProcessSignatures := sl.CommaText;
    finally
      sl.free;
    end;
    Done := True;
  end else
  if SameText(Identifier, 'wbOutputPath') then begin
    xeContext.Settings.OutputPath := Value;
    Done := True;
  end else
  if SameText(Identifier, 'FilterConflictAllSet') then begin
    RecordFilter.ConflictAll := [];
    v := V2S(Value);
    for i := Integer(Low(TConflictAll)) to Integer(High(TConflictAll)) do
      if (v and (1 shl i)) > 0 then
        Include(RecordFilter.ConflictAll, TConflictAll(i));
    Done := True;
  end else
  if SameText(Identifier, 'FilterConflictThisSet') then begin
    RecordFilter.ConflictThis := [];
    v := V2S(Value);
    for i := Integer(Low(TConflictThis)) to Integer(High(TConflictThis)) do
      if (v and (1 shl i)) > 0 then
        Include(RecordFilter.ConflictThis, TConflictThis(i));
    Done := True;
  end else
  if SameText(Identifier, 'FilterByRegexComparison') then begin
    RecordFilter.UseRegex := Value;
    Done := True;
  end else
  if SetFilterVariable(RecordFilter, Identifier, Value) then
    Done := True
  else
  if SameText(Identifier, 'FlattenBlocks') then begin
    FlattenBlocks := Value;
    Done := True;
  end else
  if SameText(Identifier, 'FlattenCellChilds') then begin
    FlattenCellChilds := Value;
    Done := True;
  end else
  if SameText(Identifier, 'AssignPersWrldChild') then begin
    AssignPersWrldChild := Value;
    Done := True;
  end else
  if SameText(Identifier, 'InheritConflictByParent') then begin
    InheritConflictByParent := Value;
    Done := True;
  end
  else if SameText(Identifier, 'dfFloatDecimalDigits') then begin
    Assert(dfFloatDecimalDigits > 0, 'dfFloatDecimalDigits must be greater than 0');
    dfFloatDecimalDigits := Value;
    Done := True;
  end;
end;


procedure TxejviScript.JvInterpreterProgramStatement(Sender: TObject);
begin
  wbTick;
end;

type
  PUnitInfo = ^TUnitInfo;
  TUnitInfo = record
    UnitName: string;
    Found: PBoolean;
  end;

procedure HasUnitProc(const Name: string; NameType: TNameType; Flags: Byte; Param: Pointer);
var
  s: string;
begin
  case NameType of
    ntContainsUnit:
      with PUnitInfo(Param)^ do begin
        s := Name;
        s := StringReplace(s, 'system.', '', [rfReplaceAll, rfIgnoreCase]);
        s := StringReplace(s, 'vcl.',    '', [rfReplaceAll, rfIgnoreCase]);
        s := StringReplace(s, 'winapi.', '', [rfReplaceAll, rfIgnoreCase]);
        s := StringReplace(s, 'data.',   '', [rfReplaceAll, rfIgnoreCase]);
        s := StringReplace(s, 'web.',    '', [rfReplaceAll, rfIgnoreCase]);
        if SameText(s, UnitName) then
          Found^ := True;
      end;
  end;
end;

function IsUnitCompiledIn(Module: HMODULE; const UnitName: string): Boolean;
var
  Info: TUnitInfo;
  Flags: Integer;
begin
  Result := False;
  Info.UnitName := UnitName;
  Info.Found := @Result;
  GetPackageInfo(Module, @Info, Flags, HasUnitProc);
end;

function TxejviScript.CallFunction(const aName: string; const aParams: array of Variant): Variant;
begin
  FProgram.CallFunction(aName, nil, aParams);
  Result := FProgram.VResult;
end;

constructor TxejviScript.Create(const aScriptFile: string; aScript: string);
begin
  inherited Create;
  // Try to remove namespaces from unit names in uses clause if script is written in newer Delphi version
  // jvInterpreter doesn't support them (causes syntax error)
  with TPerlRegEx.Create do try
    Subject := aScript;
    RegEx := '^\s*uses\s+(.+?);';
    Options := [preCaseLess, preSingleLine, preMultiLine];
    while MatchAgain do begin
      var i := MatchedOffset;
      var s := MatchedText;
      s := StringReplace(s, 'system.', '', [rfReplaceAll, rfIgnoreCase]);
      s := StringReplace(s, 'vcl.',    '', [rfReplaceAll, rfIgnoreCase]);
      s := StringReplace(s, 'winapi.', '', [rfReplaceAll, rfIgnoreCase]);
      s := StringReplace(s, 'data.',   '', [rfReplaceAll, rfIgnoreCase]);
      s := StringReplace(s, 'web.',    '', [rfReplaceAll, rfIgnoreCase]);
      if s <> MatchedText then begin
        aScript := Copy(aScript, 1, i-1) + s + Copy(aScript, i + Length(MatchedText), Length(aScript));
        Subject := aScript;
      end;
      Start := i + Length(s);
    end;
  finally
    Free;
  end;

  FScriptPath := ExtractFilePath(aScriptFile);
  if FScriptPath = '' then
    FScriptPath := xeContext.Settings.ScriptsPath;
  FScript := aScript;

  FProgram := TJvInterpreterProgram.Create(nil);
  FProgram.OnSetValue := JvInterpreterProgramSetValue;
  FProgram.OnGetUnitSource := JvInterpreterProgramGetUnitSource;
  FProgram.OnStatement := JvInterpreterProgramStatement;
  FProgram.Pas.Text := FScript;
  FProgram.Compile;
end;

destructor TxejviScript.Destroy;
begin
  inherited;
  FreeAndNil(FProgram);
end;

function TxejviScript.FunctionExists(const aName: string): Boolean;
begin
  Result := FProgram.FunctionExists('', aName);
end;

function TxejviScript.FunctionIsEmpty(const aName: string): Boolean;
var
  FunctionDesc: TJvInterpreterFunctionDesc;
  Body: string;
  P, I: Integer;
begin
  Result := False;
  FunctionDesc := nil;
  for I := FProgram.Adapter.SrcFunctionList.Count - 1 downto 0 do begin
    var SrcFun := TJvInterpreterSrcFunction(FProgram.Adapter.SrcFunctionList.Items[I]);
    if SameText(SrcFun.FunctionDesc.Identifier, aName) then begin
      FunctionDesc := SrcFun.FunctionDesc;
      Break;
    end;
  end;
  if not Assigned(FunctionDesc) then
    Exit;

  Body := Copy(FScript, FunctionDesc.PosBeg, FunctionDesc.PosEnd - FunctionDesc.PosBeg);
  Body := LowerCase(Body);

  // skip any var section before begin
  P := Pos('begin', Body);
  if P = 0 then
    Exit;
  Body := Copy(Body, P, Length(Body) - P + 1);

  // strip all whitespace to normalize
  I := 1;
  while I <= Length(Body) do
    if CharInSet(Body[I], [' ', #9, #10, #13]) then
      Delete(Body, I, 1)
    else
      Inc(I);

  // trivially empty: no statements, or only Result := 0
  Result := (Body = 'beginend') or
            (Body = 'beginend;') or
            (Body = 'beginend.') or
            (Body = 'beginresult:=0;end') or
            (Body = 'beginresult:=0;end;') or
            (Body = 'beginresult:=0;end.');
end;

function TxejviScript.GetLastErrorLocation: string;
begin
  var LastError := FProgram.LastError;
  if Assigned(LastError) then
    Result := 'unit ' + LastError.ErrUnitName + ' line ' + IntToStr(LastError.ErrLine)
  else
    Result := '';
end;

procedure TxejviScript.JvInterpreterProgramGetUnitSource(UnitName: string; var Source: string; var Done: Boolean);
var
  UnitFile: string;
begin
  // return empty unit source code if the standard one is used
  if SameText(UnitName, 'xEditAPI') or SameText(UnitName, 'UITypes') or IsUnitCompiledIn(HInstance, UnitName) then begin
    Source := 'unit ' + UnitName + '; end.';
    Done := True;
    Exit;
  end;

  // look next to the script first so scripts in subdirectories can ship their own units
  UnitFile := FScriptPath + UnitName + '.pas';
  if not FileExists(UnitFile) then begin
    UnitFile := xeContext.Settings.ScriptsPath + UnitName + '.pas';
    if not FileExists(UnitFile) then
      raise Exception.CreateFmt('Cannot find unit "%s" in "%s" or "%s"', [UnitName, FScriptPath, xeContext.Settings.ScriptsPath]);
  end;

  with TStringList.Create do try
    LoadFromFile(UnitFile);
    Source := Text;
    Done := True;
  finally
    Free;
  end;
end;


{ TxejviScriptHost }

constructor TxejviScriptHost.Create;
begin
  inherited;
  wbVarPointer := varPointer;
end;

function TxejviScriptHost.CreateScriptInternal(const aScriptFile, aScript: string): IxeScript;
begin
  Result := TxejviScript.Create(aScriptFile, aScript);
end;

class function TxejviScriptHost.GetName: string;
begin
  Result := 'JvI';
end;

initialization
  TxejviScriptHost.Register;
end.
