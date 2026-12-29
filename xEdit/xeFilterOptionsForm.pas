{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeFilterOptionsForm;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.IniFiles,

  Vcl.CheckLst,
  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Menus,
  Vcl.StdCtrls,

  wbInterface,
  wbRecordFilter;

const
  sFilterSection = 'Filter';

type
  TPresetUse = (
    puLoad,
    puSave,
    puCompare
  );

  TfrmFilterOptions = class(TForm)
    clbConflictAll: TCheckListBox;
    clbConflictThis: TCheckListBox;
    cbInherit: TCheckBox;
    cbConflictAll: TCheckBox;
    cbConflictThis: TCheckBox;
    cbByInjectionStatus: TCheckBox;
    cbInjected: TCheckBox;
    cbByNotReachableStatus: TCheckBox;
    cbNotReachable: TCheckBox;
    cbByReferencesInjectedStatus: TCheckBox;
    cbReferencesInjected: TCheckBox;
    cbByEditorID: TCheckBox;
    cbByName: TCheckBox;
    edEditorID: TEdit;
    edName: TEdit;
    clbRecordSignatures: TCheckListBox;
    cbRecordSignature: TCheckBox;
    pmuSelection: TPopupMenu;
    mniSelectAll: TMenuItem;
    mniSelectNone: TMenuItem;
    mniInvertSelection: TMenuItem;
    cbByPersistent: TCheckBox;
    cbPersistent: TCheckBox;
    cbUnnecessaryPersistent: TCheckBox;
    cbMasterIsTemporary: TCheckBox;
    cbByVWD: TCheckBox;
    cbVWD: TCheckBox;
    cbIsMaster: TCheckBox;
    cbPersistentPosChanged: TCheckBox;
    cbBaseRecordSignature: TCheckBox;
    clbBaseRecordSignatures: TCheckListBox;
    cbByBaseEditorID: TCheckBox;
    edBaseEditorID: TEdit;
    cbByBaseName: TCheckBox;
    edBaseName: TEdit;
    cbByHasVWDMesh: TCheckBox;
    cbHasVWDMesh: TCheckBox;
    cbFlattenBlocks: TCheckBox;
    cbFlattenCellChilds: TCheckBox;
    cbAssignPersWrldChild: TCheckBox;
    cbScaledActors: TCheckBox;
    cbDeleted: TCheckBox;
    pnlOptions: TPanel;
    pnlBottom: TPanel;
    btnFilter: TButton;
    btnCancel: TButton;
    pnlBevel: TPanel;
    cmbPreset: TComboBox;
    Label1: TLabel;
    btnFilterAdd: TButton;
    btnFilterDel: TButton;
    btnFilterSave: TButton;
    cbByHasPrecombinedMesh: TCheckBox;
    cbHasPrecombinedMesh: TCheckBox;
    cbByElementValue: TCheckBox;
    edElementValue: TEdit;
    cbRegexComparison: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure mniSelectionClick(Sender: TObject);
    procedure cmbPresetSelect(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFilterAddClick(Sender: TObject);
    procedure btnFilterDelClick(Sender: TObject);
    procedure btnFilterSaveClick(Sender: TObject);
    procedure clbKeyPress(Sender: TObject; var Key: Char);
  private
    Settings: TMemIniFile;
    function GetRecordSignatures: string;
    procedure SetRecordSignatures(const Value: string);
    function GetBaseRecordSignatures: string;
    procedure SetBaseRecordSignatures(const Value: string);
    function UsePreset(aUse: TPresetUse; const aPresetName: string): Boolean;
    function GetConflictAll: TConflictAllSet;
    procedure SetConflictAll(aValue: TConflictAllSet);
    function GetConflictThis: TConflictThisSet;
    procedure SetConflictThis(aValue: TConflictThisSet);
    { Private declarations }
  public
    procedure SetSettings(aIni: TMemIniFile);
    procedure GetFilter(aFilter: TwbRecordFilter);

    procedure FilterListPresets(aStrings: TStrings);
    procedure FilterLoadPreset(const aPresetName: string = '');
    function FilterHasPresetChanged(const aPresetName: string = ''): Boolean;
    procedure FilterSavePreset(const aPresetName: string = '');

    property RecordSignatures: string
      read GetRecordSignatures
      write SetRecordSignatures;
    property BaseRecordSignatures: string
      read GetBaseRecordSignatures
      write SetBaseRecordSignatures;
    property ConflictAll: TConflictAllSet
      read GetConflictAll
      write SetConflictAll;
    property ConflictThis: TConflictThisSet
      read GetConflictThis
      write SetConflictThis;
  end;

implementation

{$R *.dfm}

uses
  System.SysUtils,
  System.TypInfo,
  System.UITypes,

  Vcl.Dialogs,

  Winapi.Windows,

  xeInit,

  xeMainForm;

procedure TfrmFilterOptions.FormCreate(Sender: TObject);
var
  i : Integer;
  s : string;
begin
  var lGameDef := xeContext.GameDefObj;
  xeApplyFontAndScale(Self);

  clbConflictAll.Items.Add('Single Record');
  clbConflictAll.Items.Add('Multiple but no conflict');
  clbConflictAll.Items.Add('Benign Conflict');
  clbConflictAll.Items.Add('Override without conflict');
  clbConflictAll.Items.Add('Conflict');
  clbConflictAll.Items.Add('Critical Conflict');

  clbConflictThis.Items.Add('Not Defined');
  clbConflictThis.Items.Add('Identical to Master');
  clbConflictThis.Items.Add('Single Record');
  clbConflictThis.Items.Add('Hidden by Mod Group');
  clbConflictThis.Items.Add('Master');
  clbConflictThis.Items.Add('Benign conflict');
  clbConflictThis.Items.Add('Override without conflict');
  clbConflictThis.Items.Add('Identical to Master but conflict winner');
  clbConflictThis.Items.Add('Conflict winner');
  clbConflictThis.Items.Add('Conflict loser');

  for i := Low(lGameDef.RecordDefs) to High(lGameDef.RecordDefs) do
    with lGameDef.RecordDefs[i].rdeDef do begin
      s := DefaultSignature + ' - ' + GetName;
      clbRecordSignatures.Items.Add(s);
      if ReferenceSignatureCount > 0 then
        clbBaseRecordSignatures.Items.Add(s);
    end;
  clbRecordSignatures.Sorted := True;
  clbBaseRecordSignatures.Sorted := True;
end;

procedure TfrmFilterOptions.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) and not ((ActiveControl is TCustomCombo) and TCustomCombo(ActiveControl).DroppedDown) then
    ModalResult := mrCancel;
end;

procedure TfrmFilterOptions.FormShow(Sender: TObject);
var
  i: integer;
begin
  FilterListPresets(cmbPreset.Items);
  i := cmbPreset.Items.IndexOf(Settings.ReadString('View', 'LastUsedFilter', ''));
  if i <> -1 then
    cmbPreset.ItemIndex := i
  else
    cmbPreset.ItemIndex := 0;
  cmbPresetSelect(nil);
end;

procedure TfrmFilterOptions.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if ModalResult = mrOk then begin
    Settings.WriteString('View', 'LastUsedFilter', cmbPreset.Text);
    if (cmbPreset.Text = '') or
      (
        FilterHasPresetChanged(cmbPreset.Text) and
        (MessageDlg('The Filter has changed from the preset, do you want to save ' +
          'the changes over the existing preset "'+cmbPreset.Text+'"?', mtConfirmation, mbYesNo, 0) = mrYes)
      ) then
      FilterSavePreset(cmbPreset.Text);
  end;
end;

function TfrmFilterOptions.GetBaseRecordSignatures: string;
var
  i : Integer;
begin
  Result := '';
  for i := 0 to Pred(clbBaseRecordSignatures.Items.Count) do
    if clbBaseRecordSignatures.Checked[i] then begin
      if Result <> '' then
        Result := Result + ',';
      Result := Result + Copy(clbBaseRecordSignatures.Items[i], 1, 4);
    end;
end;

function TfrmFilterOptions.GetRecordSignatures: string;
var
  i : Integer;
begin
  Result := '';
  for i := 0 to Pred(clbRecordSignatures.Items.Count) do
    if clbRecordSignatures.Checked[i] then begin
      if Result <> '' then
        Result := Result + ',';
      Result := Result + Copy(clbRecordSignatures.Items[i], 1, 4);
    end;
end;

procedure TfrmFilterOptions.mniSelectionClick(Sender: TObject);
var
  clb : TCheckListBox;
  i   : Integer;
begin
  clb := pmuSelection.PopupComponent as TCheckListBox;
  clb.Items.BeginUpdate;
  try
    for i := 0 to Pred(clb.Items.Count) do
      if Sender = mniSelectAll then
        clb.Checked[i] := True
      else if Sender = mniSelectNone then
        clb.Checked[i] := False
      else if Sender = mniInvertSelection then
        clb.Checked[i] := not clb.Checked[i];
  finally
    clb.Items.EndUpdate;
  end;
end;

procedure TfrmFilterOptions.SetBaseRecordSignatures(const Value: string);
var
  i, Dummy: Integer;
begin
  with TStringList.Create do try
    CommaText := Value;
    Sorted := True;
    for i := 0 to Pred(clbBaseRecordSignatures.Items.Count) do
      clbBaseRecordSignatures.Checked[i] := Find(Copy(clbBaseRecordSignatures.Items[i], 1, 4), Dummy);
  finally
    Free;
  end;
end;

procedure TfrmFilterOptions.SetRecordSignatures(const Value: string);
var
  i, Dummy: Integer;
begin
  with TStringList.Create do try
    CommaText := Value;
    Sorted := True;
    for i := 0 to Pred(clbRecordSignatures.Items.Count) do
      clbRecordSignatures.Checked[i] := Find(Copy(clbRecordSignatures.Items[i], 1, 4), Dummy);
  finally
    Free;
  end;
end;

procedure TfrmFilterOptions.SetSettings(aIni: TMemIniFile);
begin
  Settings := aIni;
end;

procedure TfrmFilterOptions.GetFilter(aFilter: TwbRecordFilter);
begin
  aFilter.Clear;
  aFilter.Ask(rcConflictAll, cbConflictAll.Checked);
  aFilter.Ask(rcConflictThis, cbConflictThis.Checked);
  aFilter.Ask(rcInjected, cbByInjectionStatus.Checked, cbInjected.Checked);
  aFilter.Ask(rcReferencesInjected, cbByReferencesInjectedStatus.Checked, cbReferencesInjected.Checked);
  aFilter.Ask(rcNotReachable, cbByNotReachableStatus.Checked, cbNotReachable.Checked);
  aFilter.Ask(rcDeleted, cbDeleted.Checked);
  aFilter.Ask(rcSignature, cbRecordSignature.Checked, RecordSignatures);
  aFilter.Ask(rcEditorID, cbByEditorID.Checked, edEditorID.Text);
  aFilter.Ask(rcName, cbByName.Checked, edName.Text);
  aFilter.Ask(rcElementValue, cbByElementValue.Checked, edElementValue.Text);
  aFilter.Ask(rcVisibleWhenDistant, cbByVWD.Checked, cbVWD.Checked);
  aFilter.Ask(rcBaseSignature, cbBaseRecordSignature.Checked, BaseRecordSignatures);
  aFilter.Ask(rcScaledActor, cbScaledActors.Checked);
  aFilter.Ask(rcBaseEditorID, cbByBaseEditorID.Checked, edBaseEditorID.Text);
  aFilter.Ask(rcBaseName, cbByBaseName.Checked, edBaseName.Text);
  aFilter.Ask(rcHasVWDMesh, cbByHasVWDMesh.Checked, cbHasVWDMesh.Checked);
  aFilter.Ask(rcPersistent, cbByPersistent.Checked, cbPersistent.Checked);
  aFilter.Ask(rcUnnecessaryPersistent, cbUnnecessaryPersistent.Checked);
  aFilter.Ask(rcMasterIsTemporary, cbMasterIsTemporary.Checked);
  aFilter.Ask(rcOrIsMaster, cbIsMaster.Checked);
  aFilter.Ask(rcPositionChanged, cbPersistentPosChanged.Checked);
  aFilter.Ask(rcHasPrecombinedMesh, cbByHasPrecombinedMesh.Checked, cbHasPrecombinedMesh.Checked);
  aFilter.UseRegex := cbRegexComparison.Checked;
  aFilter.ConflictAll := ConflictAll;
  aFilter.ConflictThis := ConflictThis;
end;

procedure TfrmFilterOptions.SetConflictAll(aValue: TConflictAllSet);
begin
  for var i := 0 to Pred(clbConflictAll.Items.Count) do
    clbConflictAll.Checked[i] := TConflictAll(Succ(i)) in aValue;
end;

function TfrmFilterOptions.GetConflictAll: TConflictAllSet;
begin
  Result := [];
  for var i := 0 to Pred(clbConflictAll.Items.Count) do
    if clbConflictAll.Checked[i] then
      Include(Result, TConflictAll(Succ(i)));
end;

procedure TfrmFilterOptions.SetConflictThis(aValue: TConflictThisSet);
begin
  for var i := 0 to Pred(clbConflictThis.Items.Count) do
    clbConflictThis.Checked[i] := TConflictThis(i + 2) in aValue;
end;

function TfrmFilterOptions.GetConflictThis: TConflictThisSet;
begin
  Result := [];
  for var i := 0 to Pred(clbConflictThis.Items.Count) do
    if clbConflictThis.Checked[i] then
      Include(Result, TConflictThis(i + 2));
end;

function TfrmFilterOptions.UsePreset(aUse: TPresetUse; const aPresetName: string): Boolean;
var
  lSection : string;
  lSame    : Boolean;

  procedure UseBool(const aKey: string; var aValue: Boolean; aDefault: Boolean);
  begin
    case aUse of
      puLoad:
        aValue := Settings.ReadBool(lSection, aKey, aDefault);
      puSave:
        Settings.WriteBool(lSection, aKey, aValue);
      puCompare:
        lSame := lSame and (aValue = Settings.ReadBool(lSection, aKey, aDefault));
    end;
  end;

  procedure UseBox(const aKey: string; aBox: TCheckBox; aDefault: Boolean = False);
  begin
    var lValue := aBox.Checked;
    UseBool(aKey, lValue, aDefault);
    if aUse = puLoad then
      aBox.Checked := lValue;
  end;

  procedure UseText(const aKey: string; var aValue: string);
  begin
    case aUse of
      puLoad:
        aValue := Settings.ReadString(lSection, aKey, '');
      puSave:
        Settings.WriteString(lSection, aKey, aValue);
      puCompare:
        lSame := lSame and (aValue = Settings.ReadString(lSection, aKey, ''));
    end;
  end;

  procedure UseEdit(const aKey: string; aEdit: TEdit);
  begin
    var lValue: string := aEdit.Text;
    UseText(aKey, lValue);
    if aUse = puLoad then
      aEdit.Text := lValue;
  end;

begin
  lSection := Trim(sFilterSection + ' ' + aPresetName);
  lSame := Settings.SectionExists(lSection);

  UseBox('ConflictAll', cbConflictAll, True);
  UseBox('ConflictThis', cbConflictThis, True);

  UseBox('ByInjectStatus', cbByInjectionStatus);
  UseBox('InjectStatus', cbInjected, True);

  if cbByNotReachableStatus.Enabled then
    UseBox('ByNotReachableStatus', cbByNotReachableStatus)
  else if aUse = puLoad then
    cbByNotReachableStatus.Checked := False;
  UseBox('NotReachableStatus', cbNotReachable, True);

  UseBox('ByReferencesInjectedStatus', cbByReferencesInjectedStatus);
  UseBox('ReferencesInjectedStatus', cbReferencesInjected, True);

  UseBox('ByEditorID', cbByEditorID);
  UseEdit('EditorID', edEditorID);

  UseBox('ByName', cbByName);
  UseEdit('Name', edName);

  UseBox('ByBaseEditorID', cbByBaseEditorID);
  UseEdit('BaseEditorID', edBaseEditorID);

  UseBox('ByBaseName', cbByBaseName);
  UseEdit('BaseName', edBaseName);

  UseBox('ByElementValue', cbByElementValue);
  UseEdit('ElementValue', edElementValue);

  UseBox('RegexComparison', cbRegexComparison);

  UseBox('ScaledActors', cbScaledActors);

  UseBox('BySignature', cbRecordSignature);
  var lSignatures := RecordSignatures;
  UseText('Signatures', lSignatures);
  if aUse = puLoad then
    RecordSignatures := lSignatures;

  UseBox('ByBaseSignature', cbBaseRecordSignature);
  lSignatures := BaseRecordSignatures;
  UseText('BaseSignatures', lSignatures);
  if aUse = puLoad then
    BaseRecordSignatures := lSignatures;

  UseBox('ByPersistent', cbByPersistent);
  UseBox('Persistent', cbPersistent, True);
  UseBox('UnnecessaryPersistent', cbUnnecessaryPersistent);
  UseBox('MasterIsTemporary', cbMasterIsTemporary);
  UseBox('IsMaster', cbIsMaster);
  UseBox('PersistentPosChanged', cbPersistentPosChanged);

  UseBox('Deleted', cbDeleted);

  UseBox('ByVWD', cbByVWD);
  UseBox('VWD', cbVWD, True);

  UseBox('ByHasVWDMesh', cbByHasVWDMesh);
  UseBox('HasVWDMesh', cbHasVWDMesh, True);

  UseBox('ByHasPrecombinedMesh', cbByHasPrecombinedMesh);
  UseBox('HasPrecombinedMesh', cbHasPrecombinedMesh, True);

  UseBox('FlattenBlocks', cbFlattenBlocks);
  UseBox('FlattenCellChilds', cbFlattenCellChilds);
  UseBox('AssignPersWrldChild', cbAssignPersWrldChild);
  UseBox('InheritConflictByParent', cbInherit, True);

  var lConflictAll := ConflictAll;
  for var lValue := Low(TConflictAll) to High(TConflictAll) do begin
    var lChecked := lValue in lConflictAll;
    UseBool(GetEnumName(TypeInfo(TConflictAll), Ord(lValue)), lChecked, True);
    if lChecked then
      Include(lConflictAll, lValue)
    else
      Exclude(lConflictAll, lValue);
  end;
  var lConflictThis := ConflictThis;
  for var lValue := Low(TConflictThis) to High(TConflictThis) do begin
    var lChecked := lValue in lConflictThis;
    UseBool(GetEnumName(TypeInfo(TConflictThis), Ord(lValue)), lChecked, True);
    if lChecked then
      Include(lConflictThis, lValue)
    else
      Exclude(lConflictThis, lValue);
  end;
  if aUse = puLoad then begin
    ConflictAll := lConflictAll;
    ConflictThis := lConflictThis;
  end;

  Result := lSame;
end;

function TfrmFilterOptions.FilterHasPresetChanged(const aPresetName: string): Boolean;
begin
  Result := not UsePreset(puCompare, aPresetName);
end;

procedure TfrmFilterOptions.FilterListPresets(aStrings: TStrings);
var
  sl: TStringList;
  i: integer;
  s: string;
begin
  sl := TStringList.Create;
  try
    Settings.ReadSections(sl);
    sl.Sort;
    for i := 0 to Pred(sl.Count) do
      if SameText(Copy(sl[i], 1, Length(sFilterSection)), sFilterSection) then begin
        s := Trim(Copy(sl[i], Length(sFilterSection) + 1, Length(sl[i])));
        if s <> '' then
          aStrings.Add(s);
      end;
    aStrings.Insert(0, '');
  finally
    sl.Free;
  end;
end;

procedure TfrmFilterOptions.btnFilterAddClick(Sender: TObject);
var
  s: string;
begin
  if not InputQuery('Filter', 'Preset name', s) then
    Exit;
  s := Trim(s);
  if (s <> '') and (cmbPreset.Items.IndexOf(s) = -1) then begin
    cmbPreset.Items.Add(s);
    cmbPreset.ItemIndex := Pred(cmbPreset.Items.Count);
  end;
end;

procedure TfrmFilterOptions.btnFilterDelClick(Sender: TObject);
var
  i: integer;
begin
  if cmbPreset.ItemIndex = 0 then begin
    FilterLoadPreset('fictionalsectiontosetdefaultvalues');
    Exit;
  end;
  i := cmbPreset.ItemIndex;
  Settings.EraseSection(Trim(sFilterSection + ' ' + cmbPreset.Text));
  Settings.UpdateFile;
  cmbPreset.Items.Delete(i);
  if i > cmbPreset.Items.Count - 1 then Dec(i);
  cmbPreset.ItemIndex := i;
  cmbPresetSelect(nil);
end;

procedure TfrmFilterOptions.btnFilterSaveClick(Sender: TObject);
begin
  FilterSavePreset(cmbPreset.Text);
end;

procedure TfrmFilterOptions.clbKeyPress(Sender: TObject;
  var Key: Char);
begin
  if CharInSet(Key, ['+','-','*']) then begin
    pmuSelection.PopupComponent := Sender as TComponent;
    case Key of
      '+': mniSelectionClick(mniSelectAll);
      '-': mniSelectionClick(mniSelectNone);
      '*': mniSelectionClick(mniInvertSelection);
    end;
    Key := #0;
  end;
end;

procedure TfrmFilterOptions.cmbPresetSelect(Sender: TObject);
begin
  FilterLoadPreset(cmbPreset.Text);
end;

procedure TfrmFilterOptions.FilterLoadPreset(const aPresetName: string = '');
begin
  UsePreset(puLoad, aPresetName);
end;

procedure TfrmFilterOptions.FilterSavePreset(const aPresetName: string = '');
begin
  UsePreset(puSave, aPresetName);
  Settings.UpdateFile;
end;

end.
