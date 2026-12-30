{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeLocalizationForm;

{$I xeDefines.inc}

interface

uses
  VirtualTrees.Types,
  System.Classes,
  System.IniFiles,

  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.ExtDlgs,
  Vcl.Forms,
  Vcl.Menus,
  Vcl.StdCtrls,

  VirtualTrees,
  VirtualEditTree;

type
  TfrmLocalization = class(TForm)
    Panel1: TPanel;
    vetStrings: TVirtualEditTree;
    Panel2: TPanel;
    Splitter1: TSplitter;
    memoText: TMemo;
    pnlControls: TPanel;
    btnSave: TButton;
    pmuStrings: TPopupMenu;
    mniFileExport: TMenuItem;
    dlgExport: TSaveTextFileDialog;
    procedure vetStringsInitNode(Sender: TBaseVirtualTree; ParentNode,
      Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure vetStringsInitChildren(Sender: TBaseVirtualTree;
      Node: PVirtualNode; var ChildCount: Cardinal);
    procedure vetStringsGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure FormCreate(Sender: TObject);
    procedure vetStringsChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure btnSaveClick(Sender: TObject);
    procedure vetStringsPaintText(Sender: TBaseVirtualTree;
      const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex;
      TextType: TVSTTextType);
    procedure memoTextChange(Sender: TObject);
    procedure pmuStringsPopup(Sender: TObject);
    procedure mniFileExportClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    TextNode: PVirtualNode;
    procedure StoreText;
    function LeaveText: Boolean;
  public
    Settings: TMemIniFile;
    { Public declarations }
    procedure EditValue(const aStringsFileName: string; aID: Cardinal);
  end;

var
  frmLocalization: TfrmLocalization;

implementation

{$R *.dfm}

uses
  System.SysUtils,
  System.UITypes,

  Vcl.Graphics,

  wbHelpers,
  wbInterface,

  xeInit,
  xeMainForm;

type
  TTreeData = record
    lFile: TwbLocalizationFile;
    ID: Cardinal;
  end;
  PTreeData = ^TTreeData;

procedure TfrmLocalization.FormCreate(Sender: TObject);
begin
  Settings := frmMain.Settings;
  LoadFont(Settings, 'UI', 'FontViewer', memoText.Font);

  xeApplyFontAndScale(Self);

  vetStrings.NodeDataSize := SizeOf(TTreeData);
  vetStrings.RootNodeCount := xeContext.LocalizationHandler.Count;
  pnlControls.Visible := false;
end;

procedure TfrmLocalization.memoTextChange(Sender: TObject);
begin
  if memoText.Modified and Assigned(TextNode) then
    pnlControls.Visible := true;
end;

procedure TfrmLocalization.mniFileExportClick(Sender: TObject);
var
  Data: PTreeData;
begin
  Data := vetStrings.GetNodeData(vetStrings.FocusedNode);
  dlgExport.FileName := Data.lFile.Name + '.txt';

  if not dlgExport.Execute then
    Exit;

  Data.lFile.ExportToFile(dlgExport.FileName);
end;

procedure TfrmLocalization.pmuStringsPopup(Sender: TObject);
//var
//  Data: PTreeData;
begin
  {Data :=} vetStrings.GetNodeData(vetStrings.FocusedNode);

  mniFileExport.Visible := Assigned(vetStrings.FocusedNode) and (vetStrings.FocusedNode.Parent = vetStrings.RootNode);
end;

procedure TfrmLocalization.vetStringsChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
var
  Data: PTreeData;
begin
  Data := Sender.GetNodeData(Node);
  if not Assigned(Data) or (Node = TextNode) then
    Exit;
  if not LeaveText then begin
    vetStrings.FocusedNode := TextNode;
    vetStrings.Selected[TextNode] := True;
    Exit;
  end;

  memoText.Lines.Clear;
  if Data.ID <> 0 then
    memoText.Lines.Text := Data.lFile[Data.ID];
  TextNode := Node;
  memoText.ReadOnly := (Data.ID = 0) or not xeContext.Settings.EditAllowed or xeContext.Settings.DontSave;
  pnlControls.Visible := false;
end;

procedure TfrmLocalization.vetStringsGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: string);
var
  Data: PTreeData;
begin
  Data := Sender.GetNodeData(Node);
  case Column of
    0: begin
      if Data.ID > 0 then
        CellText := IntToHex(Data.ID, 8)
      else
        CellText := Data.lFile.Name;
    end;
    1: begin
      if Data.ID > 0 then
        CellText := Data.lFile[Data.ID]
      else
        CellText := '';
    end;
  end;
end;

procedure TfrmLocalization.vetStringsInitChildren(Sender: TBaseVirtualTree;
  Node: PVirtualNode; var ChildCount: Cardinal);
var
  Data: PTreeData;
begin
  Data := Sender.GetNodeData(Node);
  if Data.ID = 0 then
    ChildCount := Data.lFile.Count
  else
    ChildCount := 0;
end;

procedure TfrmLocalization.vetStringsInitNode(Sender: TBaseVirtualTree;
  ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
var
  Data: PTreeData;
begin
  Data := Sender.GetNodeData(Node);
  if ParentNode = nil then begin
    Data.ID := 0;
    Data.lFile := xeContext.LocalizationHandler[Node.Index];
    if Data.lFile.Count > 0 then
      Include(InitialStates, ivsHasChildren);
  end else begin
    Data.lFile := PTreeData(Sender.GetNodeData(Node.Parent)).lFile;
    Data.ID := Data.lFile.IndexToID(Node.Index);
  end;
end;

procedure TfrmLocalization.vetStringsPaintText(Sender: TBaseVirtualTree;
  const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex;
  TextType: TVSTTextType);
var
  Data: PTreeData;
begin
  if Node.Parent <> Sender.RootNode then
    Exit;

  TargetCanvas.Font.Color := clWindowText;
  Data := Sender.GetNodeData(Node);
  if Assigned(Data) then
    if Data.lFile.Modified then
      TargetCanvas.Font.Style := [fsBold];
end;

procedure TfrmLocalization.btnSaveClick(Sender: TObject);
begin
  StoreText;
end;

procedure TfrmLocalization.StoreText;
var
  Data: PTreeData;
begin
  Data := vetStrings.GetNodeData(TextNode);
  Data.lFile[Data.ID] := memoText.Lines.Text;
  xeContext.LocalizationHandler.TextsChanged;
  memoText.Modified := false;
  pnlControls.Visible := false;
  vetStrings.Invalidate;
end;

function TfrmLocalization.LeaveText: Boolean;
var
  Data: PTreeData;
begin
  Result := True;
  if not Assigned(TextNode) or not memoText.Modified then
    Exit;
  Data := vetStrings.GetNodeData(TextNode);
  if memoText.Lines.Text = AdjustLineBreaks(Data.lFile[Data.ID]) then
    Exit;
  case MessageDlg(Format('The text of %s in %s was changed. Save it?', [IntToHex(Data.ID, 8), Data.lFile.Name]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
    mrYes: StoreText;
    mrCancel: Result := False;
  end;
end;

procedure TfrmLocalization.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := LeaveText;
end;

procedure TfrmLocalization.EditValue(const aStringsFileName: string; aID: Cardinal);
var
  Data: PTreeData;
  Node: PVirtualNode;
begin
  Node := vetStrings.GetFirst;
  while Assigned(Node) do begin
    Data := vetStrings.GetNodeData(Node);
    if Data.ID = aID then
      if SameText(Data.lFile.Name, aStringsFileName) then begin
        vetStrings.FocusedNode := Node;
        vetStrings.Selected[vetStrings.FocusedNode] := True;
        vetStrings.ScrollIntoView(Node, True);
        Exit;
      end;
    Node := vetStrings.GetNext(Node);
  end;
end;


end.
