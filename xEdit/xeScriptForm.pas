{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeScriptForm;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.SysUtils,

  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.StdCtrls,

  Winapi.Messages,

  SynHighlighterPas,
  SynMemo,

  xeMainForm;

const
  sNewScript = '<new script>';
  sNewScriptName = '_newscript_';
  sScriptExt = '.pas';

type
  TComboBox = class(Vcl.StdCtrls.TComboBox)
  protected {private}
    FOnBeforeWheel: TNotifyEvent;
    FOnAfterWheel: TNotifyEvent;
  protected
    procedure WMMouseWheel(var Message: TWMMouseWheel); message WM_MOUSEWHEEL;

    property OnBeforeWheel: TNotifyEvent read FOnBeforeWheel write FOnBeforeWheel;
    property OnAfterWheel: TNotifyEvent read FOnAfterWheel write FOnAfterWheel;
  end;

  TfrmScript = class(TForm)
    pnlTop: TPanel;
    cmbScripts: TComboBox;
    pnlBottom: TPanel;
    btnCancel: TButton;
    btnOK: TButton;
    pnlStatus: TPanel;
    lblPosition: TLabel;
    btnSave: TButton;
    dlgSave: TSaveDialog;
    chkScriptsSubDir: TCheckBox;
    edFilter: TEdit;
    lblScript: TLabel;
    lblFilter: TLabel;
    procedure FormShow(Sender: TObject);
    procedure cmbScriptsChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSaveClick(Sender: TObject);
    procedure EditorKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EditorMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure chkScriptsSubDirClick(Sender: TObject);
    procedure edFilterChange(Sender: TObject);
    procedure cmbScriptsSelect(Sender: TObject);
    procedure cmbScriptsEnter(Sender: TObject);
    procedure cmbScriptsExit(Sender: TObject);
    procedure cmbScriptsCloseUp(Sender: TObject);
    procedure cmbScriptsKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edFilterKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cmbScriptsDropDown(Sender: TObject);
    procedure cmbScriptsBeforeWheel(Sender: TObject);
    procedure cmbScriptsAfterWheel(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EditorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EditorKeyPress(Sender: TObject; var Key: Char);
  private
    Highlighter : TSynPasSyn;
    ScriptSelectionChanged : Boolean;
    LastCloseUp : UInt64;
    SelectionOnDropDown: string;
    ScriptSelectionChangedOnDropDown : Boolean;
    SelectionOnEnter: string;
    SaveOverride: string;
    ScriptEncoding: TEncoding;
    function LoadedScript: string;
    function ScriptFileName(const aName: string): string;
    function SaveScript: Boolean;
    function HasChanges: Boolean;
    function MayDrop(const aQuestion: string): Boolean;
    function Indent(const aText, aPrefix: string): string;
    function Dedent(const aText, aPrefix: string): string;
    procedure DoScriptSelectionChange;
  public
    { Public declarations }
    Editor: TSynMemo;
    Path: string;
    LastUsedScript: string;
    ScriptFile: string;
    Script: string;
    procedure UpdateCaretPos;
    procedure ReadScriptsList;
  end;

var
  frmScript: TfrmScript;

implementation

{$R *.dfm}

uses
  System.IOUtils,
  System.StrUtils,
  System.UITypes,

  Vcl.Graphics,

  Winapi.Windows;

procedure TfrmScript.btnSaveClick(Sender: TObject);
begin
  SaveScript;
end;

function TfrmScript.LoadedScript: string;
begin
  Result := SaveOverride;
  if Result = '' then
    Result := sNewScript;
end;

function TfrmScript.ScriptFileName(const aName: string): string;
begin
  if aName = sNewScript then
    Result := Path + sNewScriptName + sScriptExt
  else
    Result := TPath.Combine(Path, aName + sScriptExt);
end;

function TfrmScript.SaveScript: Boolean;
begin
  var lName := LoadedScript;

  var lFileName := ScriptFileName(lName);
  if lName = sNewScript then begin
    dlgSave.InitialDir := Path;
    if not dlgSave.Execute then
      Exit(False);
    lFileName := dlgSave.FileName;
    if not SameText(ExtractFileExt(lFileName), sScriptExt) then begin
      MessageDlg('The name of a script has to end in ' + sScriptExt + '.', mtError, [mbOK], 0);
      Exit(False);
    end;
    lName := ChangeFileExt(lFileName, '');
    if StartsText(Path, lName) then
      Delete(lName, 1, Length(Path));
  end;

  with TStringList.Create do try
    Text := Editor.Lines.Text.Replace(#9, #32#32);
    var lEncoding := ScriptEncoding;
    if not Assigned(lEncoding) then
      lEncoding := TEncoding.Default;
    if lEncoding.GetString(lEncoding.GetBytes(Text)) <> Text then
      lEncoding := TEncoding.UTF8;
    try
      CopyFile(PChar(lFileName), PChar(lFileName + '.backup.' + FormatDateTime('yyyy_mm_dd_hh_nn_ss', Now)), True);
      SaveToFile(lFileName, lEncoding);
    except
      on E: Exception do begin
        MessageDlg('The script could not be saved: ' + E.Message, mtError, [mbOK], 0);
        Exit(False);
      end;
    end;
  finally
    Free;
  end;

  lblPosition.Caption := Format('Saved: %s', [ExtractFileName(lFileName)]);
  Editor.Modified := False;
  if lName <> LoadedScript then begin
    var lSelected := cmbScripts.Text = LoadedScript;
    SaveOverride := lName;
    var lIndex := cmbScripts.Items.IndexOf(lName);
    if lIndex < 0 then
      lIndex := cmbScripts.Items.Add(lName);
    if lSelected then
      cmbScripts.ItemIndex := lIndex;
  end;
  Result := True;
end;

function TfrmScript.HasChanges: Boolean;
begin
  Result := Editor.Modified and ((LoadedScript <> sNewScript) or (string(Editor.Text).Trim <> ''));
end;

function TfrmScript.MayDrop(const aQuestion: string): Boolean;
begin
  Result := not HasChanges;
  if not Result then
    case MessageDlg(aQuestion, mtConfirmation, mbYesNoCancel, 0) of
      mrYes:
        Result := SaveScript;
      mrNo:
        Result := True;
    end;
end;

procedure TfrmScript.cmbScriptsAfterWheel(Sender: TObject);
begin
  if not (cmbScripts.Focused or cmbScripts.DroppedDown) then begin
    if SelectionOnEnter <> cmbScripts.Text then
      ScriptSelectionChanged := True;
    if ScriptSelectionChanged then
      DoScriptSelectionChange;
  end;
end;

procedure TfrmScript.cmbScriptsBeforeWheel(Sender: TObject);
begin
  if not (cmbScripts.Focused or cmbScripts.DroppedDown) then begin
    ScriptSelectionChanged := False;
    SelectionOnEnter := cmbScripts.Text;
  end;
end;

procedure TfrmScript.cmbScriptsChange(Sender: TObject);
begin
  ScriptSelectionChanged := True;
end;

procedure TfrmScript.cmbScriptsCloseUp(Sender: TObject);
begin
  if ScriptSelectionChanged then
    DoScriptSelectionChange
  else
    LastCloseUp := GetTickCount64;
end;

procedure TfrmScript.cmbScriptsDropDown(Sender: TObject);
begin
  SelectionOnDropDown := cmbScripts.Text;
  ScriptSelectionChangedOnDropDown := ScriptSelectionChanged;
end;

procedure TfrmScript.cmbScriptsEnter(Sender: TObject);
begin
  ScriptSelectionChanged := False;
  SelectionOnEnter := cmbScripts.Text;
end;

procedure TfrmScript.cmbScriptsExit(Sender: TObject);
begin
  if ScriptSelectionChanged then
    DoScriptSelectionChange;
end;

procedure TfrmScript.cmbScriptsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: begin
      Key := 0;
      if ScriptSelectionChanged then
        DoScriptSelectionChange
      else
        Editor.SetFocus;
    end;
  end;
end;

procedure TfrmScript.cmbScriptsSelect(Sender: TObject);
begin
  ScriptSelectionChanged := True;
  if (GetTickCount64 - LastCloseUp) < 50 then
    DoScriptSelectionChange;
end;

procedure TfrmScript.DoScriptSelectionChange;
var
  s: string;
begin
  ScriptSelectionChanged := False;
  if cmbScripts.ItemIndex = -1 then
    Exit;

  s := cmbScripts.Items[cmbScripts.ItemIndex];
  if s = SaveOverride then
    Exit;

  if not MayDrop('The previous script ("' + SaveOverride + '") has been modified. Do you want to save it before loading the new script?') then begin
    cmbScripts.ItemIndex := cmbScripts.Items.IndexOf(SaveOverride);
    Exit;
  end;

  SaveOverride := s;

  Editor.Lines.Clear;

  with TStringList.Create do try
    if (s <> sNewScript) or FileExists(ScriptFileName(s)) then try
      LoadFromFile(ScriptFileName(s));
    except
      on E: Exception do
        MessageDlg('The script "' + s + '" could not be read: ' + E.Message, mtError, [mbOK], 0);
    end;
    ScriptEncoding := Encoding;
    Editor.Lines.Text := Text.Replace(#9, #32#32);
    Editor.Modified := False;
    if not edFilter.Focused then
      Editor.SetFocus;
    UpdateCaretPos;
  finally
    Free;
  end;
  ScriptSelectionChanged := False;
end;

procedure TfrmScript.edFilterChange(Sender: TObject);
begin
  if Self.Active then
    ReadScriptsList;
end;

procedure TfrmScript.edFilterKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: begin
      Key := 0;
      cmbScripts.SetFocus;
      cmbScripts.DroppedDown := True;
    end;
  end;
end;

procedure TfrmScript.UpdateCaretPos;
begin
  with Editor.CaretPos do
    lblPosition.Caption := Format('Line:%d Col:%d', [y, x]);
end;

procedure TfrmScript.EditorMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  UpdateCaretPos;
end;

function TfrmScript.Indent(const aText, aPrefix: string): String;
begin
  var lines := TStringList.Create;
  try
    lines.Text := aText.TrimRight;

    for var i := 0 to Pred(lines.Count) do
      if lines[i].Trim.Length > 0 then
        lines[i] := aPrefix + lines[i];

    Result := lines.Text.TrimRight + aText.Substring(aText.TrimRight.Length);
  finally
    lines.Free;
  end;
end;

function TfrmScript.Dedent(const aText, aPrefix: string): String;
begin
  var lines := TStringList.Create;
  try
    lines.Text := aText.TrimRight;

    for var i := 0 to Pred(lines.Count) do
      if lines[i].Trim.Length > 0 then
        if lines[i].StartsWith(aPrefix) then
          lines[i] := StringReplace(lines[i], aPrefix, '', [])
        else
          lines[i] := lines[i].TrimLeft;

    Result := lines.Text.TrimRight + aText.Substring(aText.TrimRight.Length);
  finally
    lines.Free;
  end;
end;

procedure TfrmScript.EditorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_TAB: begin
      Key := 0;
      if Editor.SelLength > 0 then
        if Shift = [ssShift] then
          Editor.SelText := Dedent(Editor.SelText, '  ')
        else
          Editor.SelText := Indent(Editor.SelText, '  ')
      else if Shift <> [ssShift] then
      begin
        SendMessage(Editor.Handle, WM_CHAR, Ord(' '), 0);
        SendMessage(Editor.Handle, WM_CHAR, Ord(' '), 0);
      end;
    end;
  end;
end;

procedure TfrmScript.EditorKeyPress(Sender: TObject; var Key: Char);
begin
  case Key of
    #9: begin
      Key := #0;
    end;
  end;
end;

procedure TfrmScript.EditorKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  UpdateCaretPos;
end;

procedure TfrmScript.chkScriptsSubDirClick(Sender: TObject);
begin
  if Self.Active then begin
    ReadScriptsList;
    cmbScripts.SetFocus;
  end;
end;

procedure TfrmScript.ReadScriptsList;
var
  sl1, sl2: TStringList;
  f, sname: string;
  so: TSearchOption;
  i : Integer;
  s : string;
  CurrentSelection: string;
begin
  CurrentSelection := cmbScripts.Text;
  if CurrentSelection = '' then
    CurrentSelection := SaveOverride;

  sl1 := TStringList.Create;
  sl2 := TStringList.Create;
  try
    if chkScriptsSubDir.Checked then
      so := TSearchOption.soAllDirectories
    else
      so := TSearchOption.soTopDirectoryOnly;
    for f in TDirectory.GetFiles(Path, '*' + sScriptExt, so) do begin
      sname := ChangeFileExt(Copy(f, Length(Path) + 1, Length(f)), '');
      if SameText(sNewScriptName, sname) then Continue;
      if Pos('\', sname) <> 0 then
        sl1.Add(sname)
      else
        sl2.Add(sname);
    end;
    sl1.Sort;
    sl2.Sort;
    sl1.AddStrings(sl2);
    sl1.Insert(0, sNewScript);
    s := edFilter.Text;
    s := s.ToLower.Trim;
    if s <> '' then
      for i := Pred(sl1.Count) downto 0 do
        if not sl1[i].ToLower.Contains(s) then
          sl1.Delete(i);
    cmbScripts.Items.Assign(sl1);
  finally
    sl1.Free;
    sl2.Free;
  end;

  if CurrentSelection = '' then begin
    CurrentSelection := LastUsedScript;
    ScriptSelectionChanged := True;
  end;

  i := cmbScripts.Items.IndexOf(CurrentSelection);
  if i = -1 then begin
    if HasChanges then begin
      cmbScripts.ItemIndex := -1;
      ScriptSelectionChanged := False;
      Exit;
    end;
    i := 0;
    ScriptSelectionChanged := True;
  end;
  cmbScripts.ItemIndex := i;

  if ScriptSelectionChanged then
    DoScriptSelectionChange;
end;

procedure TfrmScript.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if not MayDrop('The script has been modified. Do you want to save it?') then begin
    Action := caNone;
    Exit;
  end;
  if ModalResult = mrOk then begin
    Script := Editor.Lines.Text;
    LastUsedScript := LoadedScript;
    ScriptFile := ScriptFileName(LastUsedScript);
  end;
end;

procedure TfrmScript.FormCreate(Sender: TObject);
begin
  Editor := TSynMemo.Create(Self);
  Editor.SetBounds(0, 89, 682, 284);
  Editor.Align := alClient;
  Editor.Font.Charset := DEFAULT_CHARSET;
  Editor.Font.Color := clWindowText;
  Editor.Font.Height := -11;
  Editor.Font.Name := 'Courier New';
  Editor.Font.Style := [];
  Editor.ParentFont := False;
  Editor.ScrollBars := ssBoth;
  Editor.WantTabs := True;
  Editor.WordWrap := False;
  Editor.OnKeyDown := EditorKeyDown;
  Editor.OnKeyPress := EditorKeyPress;
  Editor.OnKeyUp := EditorKeyUp;
  Editor.OnMouseUp := EditorMouseUp;
  Editor.Parent := Self;

  cmbScripts.OnBeforeWheel := cmbScriptsBeforeWheel;
  cmbScripts.OnAfterWheel := cmbScriptsAfterWheel;

  Highlighter := TSynPasSyn.Create(Self);
  Editor.Highlighter := Highlighter;
  if frmMain.MonospaceFontName <> '' then
    Editor.Font.Name := frmMain.MonospaceFontName;
end;

procedure TfrmScript.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    if edFilter.Focused then begin
      edFilter.Text := '';
      edFilterChange(Sender);
    end else if cmbScripts.Focused then begin
      if not cmbScripts.DroppedDown then begin
        cmbScripts.ItemIndex := cmbScripts.Items.IndexOf(LoadedScript);
        ScriptSelectionChanged := False;
      end else
        if SelectionOnDropDown <> cmbScripts.Text then begin
          cmbScripts.ItemIndex := cmbScripts.Items.IndexOf(SelectionOnDropDown);
          ScriptSelectionChanged := ScriptSelectionChangedOnDropDown;
        end;
    end else
      ModalResult := mrCancel;
end;

procedure TfrmScript.FormShow(Sender: TObject);
begin
  ScriptSelectionChanged := True;
  ReadScriptsList;
end;

{ TComboBox }

procedure TComboBox.WMMouseWheel(var Message: TWMMouseWheel);
begin
  if Assigned(FOnBeforeWheel) then
    FOnBeforeWheel(Self);
  inherited;
  if Assigned(FOnAfterWheel) then
    FOnAfterWheel(Self);
end;

end.
