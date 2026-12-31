{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeFilesFrame;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.SysUtils,

  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Mask,
  Vcl.StdCtrls,

  Winapi.Windows,

  VirtualTrees,
  VirtualTrees.AncestorVCL,
  VirtualTrees.BaseAncestorVCL,
  VirtualTrees.BaseTree,
  VirtualTrees.Types,
  VirtualEditTree,

  wbConflict,
  wbInterface,
  wbModOrganizer,
  wbResourceTree,

  xeHost,
  xeTreeFrame,
  xeViewFrame;

type
  TxeFilesFrame = class(TxeTreeFrame)
    vstFiles: TVirtualEditTree;
    pnlFilePath: TPanel;
    edFilePath: TLabeledEdit;
    procedure edFilePathChange(Sender: TObject);
    procedure edFilePathEnter(Sender: TObject);
    procedure edFilePathKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure vstFilesChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstFilesFreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstFilesGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure vstFilesIncrementalSearch(Sender: TBaseVirtualTree; Node: PVirtualNode; const SearchText: string; var Result: Integer);
    procedure vstFilesInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
    procedure vstFilesInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure vstFilesPaintText(Sender: TBaseVirtualTree; const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType);
  private
    ffFirst    : IxeNavigation;
    ffTree     : TwbResourceTree;
    ffSelected : IxeVersions;
    ffPath     : string;
    function ShownFile: IxeVersions;
    function ChildNamed(aNode: PVirtualNode; const aName: string): PVirtualNode;
    function NodeOf(const aContainer: IwbResourceContainer; const aName: string): PVirtualNode;
    function NamesTo(aNode: PVirtualNode): TArray<string>;
    function PlaceOf(aNode: PVirtualNode): TArray<string>;
    function NodeAt(const aPlace: TArray<string>): PVirtualNode;
    procedure SelectNode(aNode: PVirtualNode);
    function BelowData(const aPath: string; out aFrom: IwbResourceContainer): string;
  protected
    function GetConflictView: TwbConflictView; override; final;
  public
    constructor CreateFor(aOwner: TComponent; const aHost: IxeHost; const aFirst: IxeNavigation); reintroduce;
    destructor Destroy; override;
    procedure ReadRoots;
    function SelectFile(const aPath: string): Boolean;
    procedure ShowRoots(const aMods: TwbActiveMods);

    {--- TxeTreeFrame ---}
    function Tree: TVirtualEditTree; override; final;
    function MessageControls: TArray<TControl>; override; final;
    function ShortCaption: string; override; final;
    procedure ShowPathNow; override; final;
    procedure ApplyPathColor; override; final;
    procedure SelectRecords(const aRecords: TDynMainRecords); override; final;
    procedure ShowSelection; override; final;
    function DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean; override; final;
  end;

implementation

{$R *.dfm}

uses
  System.StrUtils,
  System.UITypes,

  wbResourceElements,

  xeInit;

type
  TxeFilesFolder = class
  public
    ffoRoot      : TwbResourceRoot;
    ffoContainer : IwbResourceContainer;
    ffoPath      : string;
    ffoArchives  : TArray<IwbResourceContainer>;
    ffoContent   : TwbResourceFolder;
    constructor Create(aRoot: TwbResourceRoot; const aContainer: IwbResourceContainer; const aPath: string);
    function Read: Integer;
    function NameOf(aIndex: Integer): string;
    function FolderAt(aIndex: Integer): TxeFilesFolder;
  end;

  TxeFileVersions = class(TInterfacedObject, IxeVersions)
  private
    fvTree      : TwbResourceTree;
    fvContainer : IwbResourceContainer;
    fvName      : string;
    function GetName: string;
    function Read: TxeVersions;
  public
    constructor Create(aTree: TwbResourceTree; const aContainer: IwbResourceContainer; const aName: string);
  end;

{ TxeFilesFolder }

constructor TxeFilesFolder.Create(aRoot: TwbResourceRoot; const aContainer: IwbResourceContainer; const aPath: string);
begin
  inherited Create;
  ffoRoot := aRoot;
  ffoContainer := aContainer;
  ffoPath := aPath;
end;

function TxeFilesFolder.Read: Integer;
begin
  ffoContent := ffoContainer.ReadFolder(ffoPath);
  for var lArchive in ffoArchives do begin
    var lIndex := IndexText(ExtractFileName(lArchive.Name), ffoContent.Files);
    if lIndex >= 0 then
      Delete(ffoContent.Files, lIndex, 1);
  end;
  Result := Length(ffoArchives) + Length(ffoContent.Folders) + Length(ffoContent.Files);
end;

function TxeFilesFolder.NameOf(aIndex: Integer): string;
begin
  if aIndex < Length(ffoArchives) then
    Exit(ExtractFileName(ffoArchives[aIndex].Name));
  Dec(aIndex, Length(ffoArchives));
  if aIndex < Length(ffoContent.Folders) then
    Exit(ffoContent.Folders[aIndex]);
  Result := ffoContent.Files[aIndex - Length(ffoContent.Folders)];
end;

function TxeFilesFolder.FolderAt(aIndex: Integer): TxeFilesFolder;
begin
  if aIndex < Length(ffoArchives) then
    Exit(TxeFilesFolder.Create(ffoRoot, ffoArchives[aIndex], ''));
  if aIndex < Length(ffoArchives) + Length(ffoContent.Folders) then
    Exit(TxeFilesFolder.Create(ffoRoot, ffoContainer, ffoPath + NameOf(aIndex) + '\'));
  Result := nil;
end;

{ TxeFileVersions }

constructor TxeFileVersions.Create(aTree: TwbResourceTree; const aContainer: IwbResourceContainer; const aName: string);
begin
  inherited Create;
  fvTree := aTree;
  fvContainer := aContainer;
  fvName := aName;
end;

function TxeFileVersions.GetName: string;
begin
  Result := fvName;
end;

function TxeFileVersions.Read: TxeVersions;
begin
  var lFound := fvTree.Versions(fvName);
  SetLength(Result.Elements, Length(lFound));
  SetLength(Result.Captions, Length(lFound));
  Result.Active := High(lFound);
  for var i := Low(lFound) to High(lFound) do begin
    var lContainer := lFound[i].Container;
    Result.Captions[i] := fvTree.OriginOf(lContainer);
    Result.Elements[i] := wbCreateResourceElement(xeContext, lFound[i], fvName, Result.Captions[i]);
    if SameText(lContainer.Name, fvContainer.Name) then
      Result.Active := i;
  end;
end;

{ TxeFilesFrame }

constructor TxeFilesFrame.CreateFor(aOwner: TComponent; const aHost: IxeHost; const aFirst: IxeNavigation);
begin
  ffFirst := aFirst;
  inherited CreateFor(aOwner, aHost);
end;

destructor TxeFilesFrame.Destroy;
begin
  inherited;
  ffTree.Free;
end;

procedure TxeFilesFrame.ReadRoots;
begin
  var lCursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  try
    ShowRoots(wbActiveMods(xeContext));
  finally
    Screen.Cursor := lCursor;
  end;
end;

procedure TxeFilesFrame.ShowRoots(const aMods: TwbActiveMods);
var
  lOpen  : TArray<TArray<string>>;
  lShown : IxeVersions;
begin
  if aMods.Problem <> '' then
    Host.PostAddMessage(aMods.Problem);
  var lTree := TwbResourceTree.Create(xeContext, aMods.Mods);

  var lNode := vstFiles.GetFirstInitialized;
  while Assigned(lNode) do begin
    if vstFiles.Expanded[lNode] then
      lOpen := lOpen + [PlaceOf(lNode)];
    lNode := vstFiles.GetNextInitialized(lNode);
  end;
  var lSelected := PlaceOf(vstFiles.GetFirstSelected);
  var lOffset := vstFiles.OffsetXY;
  if FollowingView.IsPinned then
    lShown := FollowingView.ActiveVersions;

  vstFiles.BeginUpdate;
  try
    vstFiles.Clear;
    ffSelected := nil;
    FollowingView.SetActiveVersions(nil);
    ffTree.Free;
    ffTree := lTree;
    vstFiles.RootNodeCount := Length(ffTree.Roots);
    for var lPlace in lOpen do begin
      lNode := NodeAt(lPlace);
      if Assigned(lNode) then
        vstFiles.Expanded[lNode] := True;
    end;
  finally
    vstFiles.EndUpdate;
  end;
  SelectNode(NodeAt(lSelected));
  vstFiles.OffsetXY := lOffset;
  if Assigned(lShown) then begin
    lShown := TxeFileVersions.Create(ffTree, (lShown as TxeFileVersions).fvContainer, lShown.Name);
    FollowingView.DoSetActiveVersions(lShown);
    if not Assigned(FollowingView.ActiveVersions) then
      ShowPathNow;
  end;
end;

function FolderOf(aTree: TBaseVirtualTree; aNode: PVirtualNode): TxeFilesFolder;
begin
  Result := TxeFilesFolder(PPointer(aTree.GetNodeData(aNode))^);
end;

procedure TxeFilesFrame.vstFilesInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
var
  lFolder : TxeFilesFolder;
begin
  if Assigned(ParentNode) then
    lFolder := FolderOf(Sender, ParentNode).FolderAt(Node.Index)
  else begin
    var lRoot := ffTree.Roots[Node.Index];
    lFolder := TxeFilesFolder.Create(lRoot, lRoot.Containers[High(lRoot.Containers)], '');
    lFolder.ffoArchives := Copy(lRoot.Containers, 0, High(lRoot.Containers));
  end;
  PPointer(Sender.GetNodeData(Node))^ := lFolder;
  if Assigned(lFolder) then
    Include(InitialStates, ivsHasChildren);
end;

procedure TxeFilesFrame.vstFilesInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
begin
  ChildCount := FolderOf(Sender, Node).Read;
end;

procedure TxeFilesFrame.vstFilesFreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode);
begin
  FolderOf(Sender, Node).Free;
end;

procedure TxeFilesFrame.vstFilesGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
begin
  var lParent := Sender.NodeParent[Node];
  if Assigned(lParent) then
    CellText := FolderOf(Sender, lParent).NameOf(Node.Index)
  else
    CellText := FolderOf(Sender, Node).ffoRoot.Name;
end;

procedure TxeFilesFrame.vstFilesIncrementalSearch(Sender: TBaseVirtualTree; Node: PVirtualNode; const SearchText: string; var Result: Integer);
begin
  Host.UserActed;
  Result := StrLIComp(PChar(SearchText), PChar(vstFiles.Text[Node, 0, False]), Length(SearchText));
end;

procedure TxeFilesFrame.vstFilesPaintText(Sender: TBaseVirtualTree; const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType);
begin
  TargetCanvas.Font.Color := wbDarker(ConflictThisToColor(ctUnknown));
end;

function TxeFilesFrame.ShownFile: IxeVersions;
begin
  Result := nil;
  var lNode := vstFiles.GetFirstSelected;
  if not Assigned(lNode) or Assigned(FolderOf(vstFiles, lNode)) then
    Exit;
  var lFolder := FolderOf(vstFiles, vstFiles.NodeParent[lNode]);
  Result := TxeFileVersions.Create(ffTree, lFolder.ffoContainer, lFolder.ffoPath + lFolder.NameOf(lNode.Index));
end;

function TxeFilesFrame.ChildNamed(aNode: PVirtualNode; const aName: string): PVirtualNode;
begin
  Result := vstFiles.GetFirstChild(aNode);
  while Assigned(Result) and not SameText(vstFiles.Text[Result, 0, False], aName) do
    Result := vstFiles.GetNextSibling(Result);
end;

function TxeFilesFrame.NodeOf(const aContainer: IwbResourceContainer; const aName: string): PVirtualNode;
begin
  var lRoot := ffTree.RootOf(aContainer);
  Result := vstFiles.GetFirst;
  while Assigned(Result) and (FolderOf(vstFiles, Result).ffoRoot <> lRoot) do
    Result := vstFiles.GetNextSibling(Result);
  if Assigned(Result) and (lRoot.Kind = rrMod) and not Supports(aContainer, IwbFolder) then
    Result := ChildNamed(Result, ExtractFileName(aContainer.Name));
  for var lPart in aName.Split(['\']) do
    if Assigned(Result) then
      Result := ChildNamed(Result, lPart);
end;

function TxeFilesFrame.NamesTo(aNode: PVirtualNode): TArray<string>;
begin
  Result := nil;
  while Assigned(aNode) do begin
    Result := [vstFiles.Text[aNode, 0, False]] + Result;
    aNode := vstFiles.NodeParent[aNode];
  end;
end;

function TxeFilesFrame.PlaceOf(aNode: PVirtualNode): TArray<string>;
begin
  Result := NamesTo(aNode);
  if not Assigned(Result) then
    Exit;
  while Assigned(vstFiles.NodeParent[aNode]) do
    aNode := vstFiles.NodeParent[aNode];
  Result[0] := FolderOf(vstFiles, aNode).ffoContainer.Name;
end;

function TxeFilesFrame.NodeAt(const aPlace: TArray<string>): PVirtualNode;
begin
  Result := nil;
  if not Assigned(aPlace) then
    Exit;
  Result := vstFiles.GetFirst;
  while Assigned(Result) and not SameText(FolderOf(vstFiles, Result).ffoContainer.Name, aPlace[0]) do
    Result := vstFiles.GetNextSibling(Result);
  for var i := 1 to High(aPlace) do
    if Assigned(Result) then
      Result := ChildNamed(Result, aPlace[i]);
end;

procedure TxeFilesFrame.SelectNode(aNode: PVirtualNode);
begin
  if not Assigned(aNode) then
    Exit;
  vstFiles.FullyVisible[aNode] := True;
  if vstFiles.Selected[aNode] then begin
    if not FollowingView.IsPinned then begin
      ShowSelection;
      Host.ShowPage(FollowingView, xpView);
    end;
    Exit;
  end;
  vstFiles.ClearSelection;
  vstFiles.FocusedNode := aNode;
  vstFiles.Selected[aNode] := True;
end;

function TxeFilesFrame.BelowData(const aPath: string; out aFrom: IwbResourceContainer): string;
const
  cData = 'data\';
begin
  aFrom := nil;
  Result := aPath.Trim([' ', '"']).Replace('/', '\');
  var lIsShare := Result.StartsWith('\\');
  while Result.Contains('\\') do
    Result := Result.Replace('\\', '\');
  if lIsShare then
    Result := '\' + Result;
  if lIsShare or (Result.Substring(1, 1) = ':') then begin
    for var lRoot in ffTree.Roots do
      for var lContainer in lRoot.Containers do begin
        var lFolder := IncludeTrailingPathDelimiter(lContainer.Name);
        if Supports(lContainer, IwbFolder) and StartsText(lFolder, Result) then begin
          if lRoot.Kind = rrMod then
            aFrom := lContainer;
          Exit(Result.Substring(Length(lFolder)));
        end;
      end;
    Result := Result.Substring(Succ(Result.ToLowerInvariant.LastIndexOf('\' + cData)));
  end;
  Result := Result.Trim(['\']);
  if StartsText(cData, Result) then
    Result := Result.Substring(Length(cData));
end;

function TxeFilesFrame.SelectFile(const aPath: string): Boolean;
const
  cBelow : array[0..5] of string = ('', 'meshes\', 'textures\', 'materials\', 'sound\', 'music\');
begin
  Result := False;
  if not Assigned(ffTree) then
    Exit;
  var lFrom: IwbResourceContainer;
  var lPath := BelowData(aPath, lFrom);
  if lPath = '' then
    Exit;

  var lNode: PVirtualNode := nil;
  if Assigned(lFrom) then begin
    if lFrom.ResourceExists(lPath) then
      lNode := NodeOf(lFrom, lPath);
  end else
    for var lBelow in cBelow do begin
      var lFound := ffTree.Versions(lBelow + lPath);
      for var i := High(lFound) downto Low(lFound) do
        if not Assigned(lNode) then
          lNode := NodeOf(lFound[i].Container, lBelow + lPath);
      if Assigned(lFound) then
        Break;
    end;

  Result := Assigned(lNode) and not Assigned(FolderOf(vstFiles, lNode));
  if Result then begin
    SelectNode(lNode);
    vstFiles.ScrollIntoView(lNode, True);
  end;
end;

procedure TxeFilesFrame.edFilePathChange(Sender: TObject);
begin
  edFilePath.Color := clWindow;
end;

procedure TxeFilesFrame.edFilePathEnter(Sender: TObject);
begin
  edFilePath.SelectAll;
end;

procedure TxeFilesFrame.edFilePathKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key <> VK_RETURN) or (Shift <> []) then
    Exit;
  Key := 0;
  Host.UserActed;
  if SelectFile(edFilePath.Text) then
    edFilePath.Color := wbLighter(clLime, 0.85)
  else
    edFilePath.Color := wbLighter(clRed, 0.85);
  edFilePath.SelectAll;
end;

procedure TxeFilesFrame.vstFilesChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
begin
  ffSelected := ShownFile;
  if not FollowingView.IsPinned then
    ShowSelection;
end;

function TxeFilesFrame.Tree: TVirtualEditTree;
begin
  Result := vstFiles;
end;

function TxeFilesFrame.MessageControls: TArray<TControl>;
begin
  Result := [vstFiles, edFilePath];
end;

function TxeFilesFrame.ShortCaption: string;
begin
  Result := 'Game Files';
end;

procedure TxeFilesFrame.ShowPathNow;
begin
  if not (FollowingView.IsPinned and Assigned(FollowingView.ActiveVersions)) then begin
    ffPath := '';
    var lNames := NamesTo(vstFiles.GetFirstSelected);
    if Assigned(lNames) then
      ffPath := ' ' + string.Join(' \ ', lNames);
  end;
  if ffPath <> '' then
    ApplyPathColor;
  Host.ShowPath(Self, ffPath);
end;

procedure TxeFilesFrame.ApplyPathColor;
begin
  Host.ColorPath(Self, caUnknown, ctUnknown);
end;

function TxeFilesFrame.GetConflictView: TwbConflictView;
begin
  Result := ffFirst.ConflictView;
end;

procedure TxeFilesFrame.SelectRecords(const aRecords: TDynMainRecords);
begin
end;

procedure TxeFilesFrame.ShowSelection;
begin
  ShowPathNow;
  FollowingView.SetActiveVersions(ffSelected);
end;

function TxeFilesFrame.DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean;
begin
  aElement := nil;
  Result := False;
end;

end.
