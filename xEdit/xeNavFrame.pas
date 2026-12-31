{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeNavFrame;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.SysUtils,
  System.Types,

  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,

  Winapi.ActiveX,
  Winapi.Messages,
  Winapi.Windows,

  VirtualTrees,
  VirtualTrees.AncestorVCL,
  VirtualTrees.BaseAncestorVCL,
  VirtualTrees.BaseTree,
  VirtualTrees.Types,
  VirtualEditTree,

  wbConflict,
  wbInterface,
  wbRecordFilter,

  xeHost,
  xeTreeFrame,
  xeViewFrame;

type
  TNavNodeFlag = (
    nnfInjected,
    nnfNotReachable,
    nnfReferencesInjected,
    nnfFilterChecked
  );

  TNavNodeFlags = set of TNavNodeFlag;

  PNavNodeData = ^TNavNodeData;
  TNavNodeData = record
    Element         : IwbElement;
    Container       : IwbContainer;
    ConflictAll     : TConflictAll;
    ConflictThis    : TConflictThis;
    OrgConflictAll  : TConflictAll;
    OrgConflictThis : TConflictThis;
    ElementGen      : Integer;
    ContainerGen    : Integer;
    ViewEpoch       : Cardinal;
    MissingElements : TDynElements;
    Flags           : TNavNodeFlags;
  end;

  TxeFilterOption = (foFlattenBlocks, foFlattenCellChilds, foAssignPersWrldChild, foInheritConflictByParent);
  TxeFilterOptions = set of TxeFilterOption;

  TxeNavFrame = class(TxeTreeFrame)
    lblFilterHint: TLabel;
    vstNav: TVirtualEditTree;
    pnlSearch: TPanel;
    pnlNavTopFormID: TPanel;
    edFormIDSearch: TLabeledEdit;
    pnlNavTopEditorID: TPanel;
    edEditorIDSearch: TLabeledEdit;
    pnlNavBottom: TPanel;
    edFileNameFilter: TLabeledEdit;
    cbRegExFilter: TCheckBox;
    procedure vstNavBeforeItemErase(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; ItemRect: TRect; var ItemColor: TColor; var EraseAction: TItemEraseAction);
    procedure vstNavChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstNavCompareNodes(Sender: TBaseVirtualTree; Node1, Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
    procedure vstNavDragAllowed(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure vstNavDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
    procedure vstNavExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode; var Allowed: Boolean);
    procedure vstNavFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
    procedure vstNavFreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstNavGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure vstNavHeaderClick(Sender: TVTHeader; const HitInfo: TVTHeaderHitInfo);
    procedure vstNavIncrementalSearch(Sender: TBaseVirtualTree; Node: PVirtualNode; const SearchText: string; var Result: Integer);
    procedure vstNavInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
    procedure vstNavInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure vstNavKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure vstNavKeyPress(Sender: TObject; var Key: Char);
    procedure vstNavPaintText(Sender: TBaseVirtualTree; const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType);
    procedure edFormIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edFormIDSearchChange(Sender: TObject);
    procedure edFormIDSearchEnter(Sender: TObject);
    procedure edEditorIDSearchChange(Sender: TObject);
    procedure edEditorIDSearchEnter(Sender: TObject);
    procedure edEditorIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edFileNameFilterChange(Sender: TObject);
    procedure edFileNameFilterKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbRegExFilterClick(Sender: TObject);
    procedure FrameResize(Sender: TObject);
    procedure edFileNameFilterKeyPress(Sender: TObject; var Key: Char);
  private
    vstNavInitChildrenGeneration: UInt64;
    vstNavLastCollapsedChildrenCleanup: UInt64;
    FilterRun: TwbRecordFilterRun;
    nfGroupsOfRecords: set of Byte;
    nfFilterName: string;
    nfShownName: string;
    nfForCleaning: Boolean;
    nfHiddenChanges: Cardinal;
    nfEpoch: Cardinal;
    nfSweptAt: UInt64;
    nfPaintedAt: Integer;
    nfPaintedEpoch: Cardinal;
    nfPath: string;
    nfPathConflictAll: TConflictAll;
    nfPathConflictThis: TConflictThis;
    procedure ColorPath;
    procedure TakePath(const aPath: string);
    function IsNameShown(const aName: string): Boolean;
  protected
    function GetConflictView: TwbConflictView; override; final;
  public
    ConflictView: TwbConflictView;
    ModGroupsExist: Boolean;
    SortDue: Boolean;
    SweepDue: Boolean;

    RecordFilter: TwbRecordFilter;
    FilterPreset: Boolean;
    FilterApplied: Boolean;
    FilterNoGameMaster: Boolean;
    FilterWithoutViewModes: Boolean;
    FilterCriteria: TwbRecordCriteria;
    ShownOptions: TxeFilterOptions;
    FlattenBlocks: Boolean;
    FlattenCellChilds: Boolean;
    AssignPersWrldChild: Boolean;
    InheritConflictByParent: Boolean;

    NavSearchRunning: Boolean;
    vstNavLastChangeNode: Pointer;
    vstNavLastCheckedForChanges: UInt64;
    NavFocusedElement: IwbElement;
{$IFDEF XE_TEST_CONTROL_POINTS}
    TestNavChangeCount: Integer;
{$ENDIF}

    constructor CreateFor(aOwner: TComponent; const aHost: IxeHost); reintroduce;
    destructor Destroy; override;
    procedure TakeGame;
    procedure TakeMenus(aNodeMenu, aHeaderMenu: TPopupMenu);
    procedure TakeFrom(aOther: TxeNavFrame; const aFiles: TwbFiles);
    function IsFiltered: Boolean;
    function FilterForCleaning: Boolean;
    procedure DropNodes(const aElement: IwbElement);
    procedure DropGoneNodes;

    procedure AddFile(const aFile: IwbFile);
    procedure SortAgain;

    {--- TxeTreeFrame ---}
    function Tree: TVirtualEditTree; override; final;
    function MessageControls: TArray<TControl>; override; final;
    function ShortCaption: string; override; final;
    procedure Refresh; override; final;
    procedure ShowPathNow; override; final;
    procedure ApplyPathColor; override; final;
    procedure SelectRecords(const aRecords: TDynMainRecords); override; final;
    procedure ShowSelection; override; final;
    function DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean; override; final;

    procedure ClearConflict(Sender: TBaseVirtualTree; Node: PVirtualNode; Data: Pointer; var Abort: Boolean);
    function NavCheckForChanges: Boolean;
    procedure NavCleanupCollapsedNodeChildren;
    procedure NavUpdate(aForce: Boolean);
    procedure PaintWhenDue;
    function NavPathText(aNode: PVirtualNode): string;
    function FindNodeForElement(const aElement: IwbElement): PVirtualNode;
    function FindNodeOrAncestorForElement(const aElement: IwbElement): PVirtualNode;
    function FindNodeForElementIn(aParent: PVirtualNode; const aElement: IwbElement): PVirtualNode;
    function FindNextNodeByEditorID(var aNode: PVirtualNode; const aEditorID: string; aStopAt: UInt64 = 0): Boolean;
    procedure InheritStateFromChildren(Node: PVirtualNode; NodeData: PNavNodeData);
    procedure ReInitTree(aNoGameMaster: Boolean; aFiles: TwbFiles);
    procedure FilterDone;
    procedure RequireNoFilterRunning;
    procedure GoToChanged(aForward: Boolean);
    procedure ApplyFilterPreset(aSelectedFiles, aFlat: Boolean; const aName: string = 'Filter');
    function LastBelow(aNode: PVirtualNode): PVirtualNode;
    function PreviousBelow(aStart, aNode: PVirtualNode): PVirtualNode;
    function IsInSight(aNode: PVirtualNode): Boolean;
    function SelectedInSight: TNodeArray;
    function FocusedInSight: PVirtualNode;
    function RemovableSelection(ContainsChilds: PBoolean): TNodeArray;
    function EditableSelection(ContainsChilds: PBoolean): TNodeArray;
    function SelectionIncludesNonCopyNewRecords: Boolean;
    function SelectionIncludesAnyDeepCopyRecords: Boolean;
    function SelectionIncludesOnlyDeepCopyRecords: Boolean;
    function SelectionCopyRefused(aAsNew, aDeep: Boolean): Boolean;
    function SelectionIncludesOnlyREFR(Selection: TNodeArray): Boolean;
    function SelectionIncludesAnyNotVWD(Selection: TNodeArray): Boolean;
    function SelectionIncludesAnyVWD(Selection: TNodeArray): Boolean;
    function GetFocusedNavElementSafely: IwbElement;
    procedure TryViewOrCompareSelectedRecords(aElement: IwbElement);
    procedure ConflictLevelForMainRecord(const aMainRecord: IwbMainRecord; out aConflictAll: TConflictAll; out aConflictThis: TConflictThis);
    function NodeDatasForMainRecord(const aMainRecord: IwbMainRecord): TwbDynConflictNodeDatas;
    procedure ResetAllConflict;
    procedure DisableConflictViewModes;
    procedure ApplyFilter(aSelectedFiles: Boolean; const aName: string = 'Filter');
    procedure RemoveFilter;
    procedure ShowWholeTree;
    procedure FilterConflicts(aSelectedFiles: Boolean);
    procedure FilterCleaning(aSelectedFiles: Boolean);
  end;

implementation

{$R *.dfm}

uses
  System.Math,
  System.RegularExpressionsCore,
  System.StrUtils,
  System.UITypes,

  Vcl.ClipBrd,
  Vcl.Dialogs,

  wbHelpers,
  wbImplementation,
  wbSort,

  xeFileSelectForm,
  xeFilterOptionsForm,
  xeInit;

{ TxeNavFrame }

constructor TxeNavFrame.CreateFor(aOwner: TComponent; const aHost: IxeHost);
begin
  ConflictView := TwbConflictView.Create(xeContext);
  ConflictView.QuickShowConflicts := xeQuickShowConflicts;
  RecordFilter := TwbRecordFilter.Create;
  inherited CreateFor(aOwner, aHost);
  vstNav.NodeDataSize := SizeOf(TNavNodeData);
end;

destructor TxeNavFrame.Destroy;
begin
  inherited;
  FreeAndNil(RecordFilter);
  FreeAndNil(ConflictView);
end;

procedure TxeNavFrame.TakeGame;
begin
  nfGroupsOfRecords := [1, 6, 7];
  if gcVWDAsQuestChildren in xeContext.GameDefObj.Capabilities then
    Include(nfGroupsOfRecords, 10);
end;

procedure TxeNavFrame.TakeMenus(aNodeMenu, aHeaderMenu: TPopupMenu);
begin
  vstNav.PopupMenu := aNodeMenu;
  vstNav.Header.PopupMenu := aHeaderMenu;
end;

procedure TxeNavFrame.TakeFrom(aOther: TxeNavFrame; const aFiles: TwbFiles);
begin
  var lTree := aOther.vstNav;
  vstNav.Header.SortColumn := lTree.Header.SortColumn;
  vstNav.Header.SortDirection := lTree.Header.SortDirection;
  for var i := 0 to Pred(vstNav.Header.Columns.Count) do begin
    vstNav.Header.Columns[i].Position := lTree.Header.Columns[i].Position;
    vstNav.Header.Columns[i].Width := lTree.Header.Columns[i].Width;
  end;
  TakeGame;
  ConflictView.TakeFrom(aOther.ConflictView);
  ModGroupsExist := aOther.ModGroupsExist;
  vstNav.BeginUpdate;
  try
    for var lFile in aFiles do
      AddFile(lFile);
  finally
    vstNav.EndUpdate;
  end;
end;

function TxeNavFrame.Tree: TVirtualEditTree;
begin
  Result := vstNav;
end;

function TxeNavFrame.MessageControls: TArray<TControl>;
begin
  Result := [vstNav, edEditorIDSearch, edFormIDSearch];
end;

function TxeNavFrame.ShortCaption: string;
begin
  if FilterApplied then
    Result := nfShownName
  else
    Result := 'All';
end;

function TxeNavFrame.FilterForCleaning: Boolean;
begin
  Result := nfForCleaning and (nfHiddenChanges = ConflictView.Hidden.Changes) and (nfEpoch = ConflictView.Epoch);
end;

function TxeNavFrame.IsFiltered: Boolean;
begin
  Result := not (toAutoFreeOnCollapse in vstNav.TreeOptions.AutoOptions);
end;

procedure TxeNavFrame.Refresh;
begin
  if IsFiltered then begin
    if nfSweptAt <> wbGlobalModifedGeneration then begin
      nfSweptAt := wbGlobalModifedGeneration;
      DropGoneNodes;
    end;
  end else
    NavUpdate(False);
  if SortDue then begin
    SortDue := False;
    SortAgain;
  end;
end;

procedure TxeNavFrame.DropNodes(const aElement: IwbElement);

  procedure Drop(const aOne: IwbElement);
  begin
    var lNode := FindNodeForElement(aOne);
    if Assigned(lNode) then
      vstNav.DeleteNode(lNode);
  end;

var
  lRecord: IwbMainRecord;
begin
  if not IsFiltered then
    Exit;
  var lGroup: IwbGroupRecord := nil;
  if Supports(aElement, IwbMainRecord, lRecord) then
    lGroup := lRecord.ChildGroup;
  Drop(aElement);
  if Assigned(lGroup) then
    Drop(lGroup);
end;

procedure TxeNavFrame.DropGoneNodes;
begin
  SweepDue := False;
  if not IsFiltered then
    Exit;
  vstNav.BeginUpdate;
  try
    var lNode := vstNav.GetLast;
    while Assigned(lNode) do begin
      var lBefore := vstNav.GetPrevious(lNode);
      var lData: PNavNodeData := vstNav.GetNodeData(lNode);
      if Assigned(lData) and Assigned(lData.Element) and not Assigned(lData.Element._File) then
        vstNav.DeleteNode(lNode);
      lNode := lBefore;
    end;
  finally
    vstNav.EndUpdate;
  end;
end;

function TxeNavFrame.GetConflictView: TwbConflictView;
begin
  Result := ConflictView;
end;

procedure TxeNavFrame.AddFile(const aFile: IwbFile);
begin
  vstNav.AddChild(nil, Pointer(aFile));
  aFile._AddRef;
end;

procedure TxeNavFrame.SortAgain;
begin
  vstNav.Header.SortTree;
  vstNav.ScrollIntoView(vstNav.FocusedNode, True);
end;

procedure TxeNavFrame.ShowPathNow;
begin
  if FollowingView.IsPinned then begin
    if FollowingView.ViewShows = vsNothing then
      nfPath := '';
    Host.ColorPath(Self, nfPathConflictAll, nfPathConflictThis);
    Host.ShowPath(Self, nfPath);
  end else if Assigned(vstNav.FocusedNode) then begin
    ColorPath;
    TakePath(NavPathText(vstNav.FocusedNode));
  end else
    TakePath('');
end;

procedure TxeNavFrame.TakePath(const aPath: string);
begin
  nfPath := aPath;
  Host.ShowPath(Self, aPath);
end;

procedure TxeNavFrame.ApplyPathColor;
begin
  if not FollowingView.IsPinned then
    ColorPath;
end;

procedure TxeNavFrame.ColorPath;
begin
  var lData: PNavNodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if Assigned(lData) then begin
    nfPathConflictAll := lData.ConflictAll;
    nfPathConflictThis := lData.ConflictThis;
    Host.ColorPath(Self, nfPathConflictAll, nfPathConflictThis);
  end;
end;

function FindSortElement(const aElement: IwbElement): IwbElement;
var
  GroupRecord                 : IwbGroupRecord;
begin
  if Supports(aElement, IwbGroupRecord, GroupRecord) then begin
    Result := GroupRecord.ChildrenOf;
    if Assigned(Result) then
      Exit;
  end;
  Result := aElement;
end;

procedure TxeNavFrame.vstNavBeforeItemErase(Sender: TBaseVirtualTree;
  TargetCanvas: TCanvas; Node: PVirtualNode; ItemRect: TRect;
  var ItemColor: TColor; var EraseAction: TItemEraseAction);
var
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  if xeContext.LoaderDone then begin
    NodeData := Sender.GetNodeData(Node);

    if Assigned(NodeData) and Assigned(NodeData.Element) and
      (NodeData.Element.ElementType = etMainRecord) then begin
      MainRecord := NodeData.Element as IwbMainRecord;

      if (NodeData.ConflictAll = caUnknown) or (MainRecord.ElementGeneration <> NodeData.ElementGen) or
        (NodeData.ViewEpoch <> ConflictView.Epoch) then begin
        ConflictLevelForMainRecord(MainRecord, NodeData.ConflictAll, NodeData.ConflictThis);
        with NodeData^ do begin
          OrgConflictAll  := ConflictAll;
          OrgConflictThis := ConflictThis;
        end;
        NodeData.ElementGen := MainRecord.ElementGeneration;
        NodeData.ViewEpoch := ConflictView.Epoch;
        if MainRecord.IsInjected then
          Include(NodeData.Flags, nnfInjected)
        else
          Exclude(NodeData.Flags, nnfInjected);
        if MainRecord.IsNotReachable then
          Include(NodeData.Flags, nnfNotReachable)
        else
          Exclude(NodeData.Flags, nnfNotReachable);
        if MainRecord.ReferencesInjected then
          Include(NodeData.Flags, nnfReferencesInjected)
        else
          Exclude(NodeData.Flags, nnfReferencesInjected);
      end;
      if Node = Sender.FocusedNode then
        ApplyPathColor;
    end;

    if NodeData.ConflictAll >= caNoConflict then
      ItemColor := wbLighter(ConflictAllToColor(NodeData.ConflictAll), 0.85)
    else
      Exit;

    EraseAction := eaColor;
  end;
end;

procedure TxeNavFrame.vstNavChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
var
  NodeData                    : PNavNodeData;
  Element                     : IwbElement;

  HeaderType                  : TwbElementType;
begin
  HeaderType := etValue;
  vstNavLastChangeNode := Node;
{$IFDEF XE_TEST_CONTROL_POINTS}
  Inc(TestNavChangeCount);
{$ENDIF}
  NodeData := Sender.GetNodeData(Sender.FocusedNode);
  if Assigned(NodeData) then begin
    Element := NodeData.Element;
    if Assigned(Element) then begin
      HeaderType := Element.ElementType;
      if not (Element.ElementType in [etFile, etMainRecord, etStructChapter]) and not Element.TreeHead then
        Element := nil;
    end;

    if not FollowingView.IsPinned then begin
      ApplyPathColor;
      TakePath(NavPathText(Node));
    end;
  end
  else if not FollowingView.IsPinned then
    TakePath('');

  if not FollowingView.IsPinned then
    TryViewOrCompareSelectedRecords(Element);

  if not wbShowGroupRecordCount then
    if HeaderType = etGroupRecord then
      HeaderType := etValue;

  case HeaderType of
    etFile: begin
      if wbShowFileFlags then
        Sender.Header.Columns[1].Text := 'Flags'
      else
        Sender.Header.Columns[1].Text := '';
      Sender.Header.Columns[2].Text := 'CRC32';
    end;
    etGroupRecord: begin
      Sender.Header.Columns[1].Text := '';
      Sender.Header.Columns[2].Text := 'Child Count';
    end;
    etStructChapter: begin
      Sender.Header.Columns[1].Text := 'Type';
      Sender.Header.Columns[2].Text := 'Name';
    end;
  else
    Sender.Header.Columns[1].Text := 'EditorID';
    Sender.Header.Columns[2].Text := 'Name';
  end;

  if Host.ViewOptions.ShowDelay < 1 then begin
    vstNav.Repaint;
    FollowingView.RepaintNow;
    Sleep(10);
  end;
end;

procedure TxeNavFrame.vstNavCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
var
  Element1     : IwbElement;
  Element2     : IwbElement;
  Container    : IwbContainerElementRef;
  SortElement1 : IwbElement;
  SortElement2 : IwbElement;
  GroupRecord1 : IwbGroupRecord;
  GroupRecord2 : IwbGroupRecord;
  MainRecord1  : IwbMainRecord;
  MainRecord2  : IwbMainRecord;
begin
  Element1 := PNavNodeData(Sender.GetNodeData(Node1)).Element;
  Element2 := PNavNodeData(Sender.GetNodeData(Node2)).Element;
  Result := 0;

  if Element1 = Element2 then begin
    Result := 0;
    Exit;
  end;

  if Assigned(Element1) <> Assigned(Element2) then begin
    if Assigned(Element1) then
      Result := -1
    else
      Result := 1;
    Exit;
  end
  else if not Assigned(Element1) then begin
    Result := 0;
    Exit;
  end;

  if Element1.TreeHead then begin
    Result := -1;
    Exit;
  end else if Element2.TreeHead then begin
    Result := 1;
    Exit;
  end;

  {"ChildrenOf" groups always sort like their owner}
  SortElement1 := FindSortElement(Element1);
  SortElement2 := FindSortElement(Element2);

  if Assigned(SortElement1) <> Assigned(SortElement2) then begin
    if Assigned(SortElement1) then
      Result := -1
    else
      Result := 1;
    Exit;
  end
  else if not Assigned(SortElement1) then begin
    Result := 0;
    Exit;
  end;

  Result := CmpI32(Ord(SortElement1.ElementType), Ord(SortElement2.ElementType));
  if Result = 0 then
    case SortElement1.ElementType of
      etFile: begin
          Assert(SortElement2.ElementType = etFile);

          case Host.FilesBy of
            fbLoadOrder : Column := 0;
            fbFileName  : Column := 1;
          end;

          case Column of
            1, 2: Result := CompareText((SortElement1 as IwbFile).FileName, (SortElement2 as IwbFile).FileName);
          else
            Result := CmpI32((SortElement1 as IwbFile).LoadOrder, (SortElement2 as IwbFile).LoadOrder);
          end;

          Exit;
        end;
      etGroupRecord: begin
          Assert(SortElement2.ElementType = etGroupRecord);
          GroupRecord1 := SortElement1 as IwbGroupRecord;
          GroupRecord2 := SortElement2 as IwbGroupRecord;
          Result := CmpW32(GroupRecord1.GroupType, GroupRecord2.GroupType);
          if Result = 0 then
            case GroupRecord1.GroupType of
              0: begin
                var lLabel1 := TwbSignature(GroupRecord1.GroupLabel);
                var lLabel2 := TwbSignature(GroupRecord2.GroupLabel);
                var lName1: string := lLabel1;
                var lName2: string := lLabel2;
                if xeSortGroupsByFullName then begin
                  var lRecordDef: PwbMainRecordDef;
                  if xeContext.GameDefObj.FindRecordDef(lLabel1, lRecordDef) then
                    lName1 := lRecordDef.Name;
                  if xeContext.GameDefObj.FindRecordDef(lLabel2, lRecordDef) then
                    lName2 := lRecordDef.Name;
                end;
                Result := CompareText(
                  lName1,
                  lName2);
              end;
              2, 3: Result := CmpI32(
                  Integer(GroupRecord1.GroupLabel),
                  Integer(GroupRecord2.GroupLabel));
              4, 5: begin
                  Result := CmpI32(
                    LongRecSmall(GroupRecord1.GroupLabel).Hi,
                    LongRecSmall(GroupRecord2.GroupLabel).Hi);
                  if Result = 0 then
                    Result := CmpI32(
                      LongRecSmall(GroupRecord1.GroupLabel).Lo,
                      LongRecSmall(GroupRecord2.GroupLabel).Lo);
                end;
              1, 6..10: Result := CmpW32(GroupRecord1.GroupLabel, GroupRecord2.GroupLabel);
            else
              Assert(False);
            end;
        end;
      etMainRecord: begin
          Assert(SortElement2.ElementType = etMainRecord);
          MainRecord1 := SortElement1 as IwbMainRecord;
          MainRecord2 := SortElement2 as IwbMainRecord;
          Result := 0;
          case Column of
            1: Result := CompareText(MainRecord1.EditorID, MainRecord2.EditorID);
            2: Result := CompareText(MainRecord1.DisplayNameKey, MainRecord2.DisplayNameKey);
          end;
          if Result = 0 then begin
            Result := CmpI32(MainRecord1.SortPriority, MainRecord2.SortPriority);
            if xeContext.Settings.SortINFO and Host.InfosByPrevious and (MainRecord1.Signature = 'INFO') and (MainRecord2.Signature = 'INFO') then begin
              if Supports(MainRecord1.Container, IwbGroupRecord, GroupRecord1) then
                GroupRecord1.Sort;
              Result := CmpW32(MainRecord1.SortOrder, MainRecord2.SortOrder);
            end;
            if Result = 0 then begin
              Result := TwbFormID.Compare(MainRecord1.LoadOrderFormID, MainRecord2.LoadOrderFormID);
              if Result = 0 then
                Result := CmpW32(Cardinal(Pointer(MainRecord1)), Cardinal(Pointer(MainRecord2)));
            end;
          end;
        end
    else
      Result := CmpI32(Element1.SortPriority, Element2.SortPriority);
      if Result = 0 then
        Result := CmpI32(Element1.SortOrder, Element2.SortOrder);
      if (Result = 0) and Assigned(Element1.Container) and Assigned(Element2.Container) and
         (Element1.Container = Element2.Container) then begin
        Container := Element1.Container as IwbContainerElementRef;
        if Container.ElementType = etArray then
          Result := CmpI32(Container.IndexOf(Element1), Container.IndexOf(Element2));
      end;

      if Result = 0 then
        Result := CmpW32(Cardinal(Pointer(Element1)), Cardinal(Pointer(Element2)));
      Exit;
    end;

  if Result = 0 then
    if Element1 <> SortElement1 then begin
      if Element2 <> SortElement2 then begin
        {both are groups of the same element }
        GroupRecord1 := Element1 as IwbGroupRecord;
        GroupRecord2 := Element2 as IwbGroupRecord;
        Result := CmpI32(GroupRecord1.GroupType, GroupRecord2.GroupType);
        if Result = 0 then
          Result := CmpW32(GroupRecord1.GroupLabel, GroupRecord2.GroupLabel);
      end
      else begin
        {element1 is a group of element2}
        Result := 1;
      end;
    end
    else begin
      if Element2 <> SortElement2 then begin
        {element2 is a group of element1}
        Result := -1;
      end
      else begin
        {really seems to be the same}
      end;
    end;
end;

procedure TxeNavFrame.vstNavDragAllowed(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
begin
  Allowed := False;
  if not Assigned(Node) then
    Exit;
  var lNodeData: PNavNodeData := Sender.GetNodeData(Node);
  if not Assigned(lNodeData) then
    Exit;
  if not Supports(lNodeData.Element, IwbMainRecord) then
    Exit;
  Allowed := True;
end;

procedure TxeNavFrame.vstNavDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
begin
  Accept := False;
end;

procedure TxeNavFrame.vstNavExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode;
  var Allowed: Boolean);
begin
  // Fullexpand when Alt is pressed
  // No fullexpand if script is running because it can be hotkeyed to Alt+...
  // and use JumpTo() command which expands the navigation tree
  if (GetKeyState(VK_MENU) < 0) and not Host.HasScript and not NavSearchRunning then
    Sender.FullExpand(Node);
end;

procedure TxeNavFrame.vstNavFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
begin
  if vstNavLastChangeNode <> Node then
    vstNavChange(Sender, Node);
end;

procedure TxeNavFrame.vstNavFreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode);
begin
  with PNavNodeData(Sender.GetNodeData(Node))^ do begin
    MissingElements := nil;
    Element := nil;
    Container := nil;
    ConflictAll := caUnknown;
    ConflictThis := ctUnknown;
    OrgConflictAll := caUnknown;
    OrgConflictThis := ctUnknown;
    ElementGen := 0;
    ContainerGen := 0;
  end;
end;

procedure TxeNavFrame.vstNavGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: string);
var
  Element      : IwbElement;
  MainRecord   : IwbMainRecord;
  GroupRecord  : IwbGroupRecord;
  Chapter      : IwbChapter;
  _File        : IwbFile;
  s            : string;
begin
  CellText := '';

  Element := PNavNodeData(Sender.GetNodeData(Node)).Element;

  if Assigned(Element) then begin
    if TextType = ttNormal then begin
      if Element.ElementType = etGroupRecord then begin
        GroupRecord := Element as IwbGroupRecord;
        if Column < 1 then
          CellText := GroupRecord.ShortName;
        if wbShowGroupRecordCount and (Column = 2) then
          if GroupRecord.ElementCount <> 0 then
            CellText := IntToStr(GroupRecord.ElementCount);
        Exit;
      end
      else if Element.ElementType = etMainRecord then begin
        MainRecord := Element as IwbMainRecord;
        case Column of
          -1, 0: begin
              if MainRecord.Signature = xeContext.GameDefObj.HeaderSignature then
                CellText := 'File Header'
              else begin
                CellText := MainRecord.LoadOrderFormID.ToDisplayString(xeContext.SlotLayout);
              end;
            end;
          1: CellText := MainRecord.EditorID;
          2: CellText := MainRecord.DisplayName[True];
        end;
        Exit;
      end
      else if Element.ElementType = etStructChapter then begin
        Chapter := Element as IwbChapter;
        case Column of
          -1, 0: CellText := Element.Name;
          1: CellText := Chapter.ChapterTypeName;
          2: CellText := Chapter.ChapterName;
        end;
        Exit;
      end else if Element.ElementType = etFile then begin
        _File := Element as IwbFile;
        case Column of
          -1, 0: CellText := _File.Name;
          1: begin
            s := '';
            if wbShowFileFlags and Assigned(_File.Header) then begin
              if _File.Header.IsESM then
                s := '<ESM>';
              if _File.Header.IsLight then
                s := s + '<' + xeContext.GameDefObj.Identity.LightName + '>';
              if _File.Header.IsMedium then
                s := s + '<Medium>';
              if _File.Header.IsUpdate then
                s := s + '<Update>';
              if _File.Header.IsLocalized then
                s := s + '<Localized>';
            end;
            CellText := s;
          end;
          2: if not (fsIsHardcoded in _File.FileStates) then
               if _File.CRC32.IsValid then
                  CellText := _File.CRC32.ToString;
        end;
        Exit;
      end;

      if Column < 1 then
        CellText := Element.Name
      else
        CellText := Element.Value;
    end
    else begin
      if (Column < 1) and (Element.ElementType = etMainRecord) then begin
        if Supports(Element.Container, IwbGroupRecord, GroupRecord) and (GroupRecord.GroupType in [1, 8..10]) then begin
          MainRecord := Element as IwbMainRecord;
          if Assigned(MainRecord.Def) then begin
            if MainRecord.HasPrecombinedMesh then
              CellText := '[' + MainRecord.Def.GetName + ']'
            else
              CellText := MainRecord.Def.GetName;
          end else
            CellText := MainRecord.Signature;
        end;
      end;
    end;
  end;
end;

procedure TxeNavFrame.vstNavHeaderClick(Sender: TVTHeader; const HitInfo: TVTHeaderHitInfo);
begin
  with HitInfo do begin
    Host.UserActed;

    if Button <> mbLeft then
      Exit;

    if Sender.SortColumn = Column then
      if Sender.SortDirection = sdAscending then
        Sender.SortDirection := sdDescending
      else
        Sender.SortDirection := sdAscending
    else begin
      Sender.SortColumn := Column;
    end;
    vstNav.ScrollIntoView(vstNav.FocusedNode, True);
  end;
end;

procedure TxeNavFrame.vstNavIncrementalSearch(Sender: TBaseVirtualTree; Node: PVirtualNode; const SearchText: string; var Result: Integer);
var
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
  GroupRecord                 : IwbGroupRecord;
  _File                       : IwbFile;
  CompareText                 : string;
  s                           : string;
  i                           : Integer;
begin
  Host.UserActed;

  Result := 1;

  CompareText := '';

  Element := PNavNodeData(Sender.GetNodeData(Node)).Element;
  if Assigned(Element) then
    if Element.ElementType = etGroupRecord then begin
      GroupRecord := Element as IwbGroupRecord;
      if GroupRecord.GroupType = 0 then
        CompareText := GroupRecord.ShortName;
    end
    else if Element.ElementType = etMainRecord then begin
      MainRecord := Element as IwbMainRecord;
      case vstNav.Header.SortColumn of
        -1, 0: begin
            if MainRecord.Signature = 'TES4' then
              CompareText := 'File Header'
            else
              CompareText := MainRecord.LoadOrderFormID.ToDisplayString(xeContext.SlotLayout);
          end;
        1: CompareText := MainRecord.EditorID;
        2: CompareText := MainRecord.DisplayName[True];
      end;
    end
    else if Element.ElementType = etFile then begin
      _File := Element as IwbFile;
      CompareText := _File.FileName;
    end;

  s := SearchText;

  if Length(s) > Length(CompareText) then
    Exit;

  for i := 1 to Length(s) do
    if UpCase(s[i]) <> UpCase(CompareText[i]) then
      Exit;

  Result := 0;
end;

procedure TxeNavFrame.vstNavInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
var
  Container                   : IwbContainerElementRef;
  NodeData                    : PNavNodeData;
  ChildNode                   : PVirtualNode;
  ChildNodeData               : PNavNodeData;
  i, j                        : Integer;
begin
  NodeData := Sender.GetNodeData(Node);

  if Assigned(NodeData) and Supports(NodeData.Container, IwbContainerElementRef, Container) then begin
    Inc(vstNavInitChildrenGeneration);
    ChildCount := Container.ElementCount;
    NodeData.MissingElements := nil;

    ChildNode := Node.FirstChild;
    if Assigned(ChildNode) then begin
      for i := 0 to Pred(Integer(ChildCount)) do
        Container.Elements[i].Found := False;
      while Assigned(ChildNode) do begin
        ChildNodeData := Sender.GetNodeData(ChildNode);
        if Assigned(ChildNodeData) then begin
          if Assigned(ChildNodeData.Element) then begin
            if not Container.Equals(ChildNodeData.Element.Container) then begin
              Sender.DeleteChildren(ChildNode);
              vstNavFreeNode(Sender, ChildNode);
              ChildNode.States := ChildNode.States - [vsInitialized, vsChecking,
                vsCutOrCopy, vsDeleting, vsHasChildren, vsExpanded, vsHeightMeasured];
            end else
              ChildNodeData.Element.Found := True;
          end else begin
            vstNavFreeNode(Sender, ChildNode);
            ChildNode.States := ChildNode.States - [vsInitialized, vsChecking,
              vsCutOrCopy, vsDeleting, vsHasChildren, vsExpanded, vsHeightMeasured];
          end;
        end;
        ChildNode := ChildNode.NextSibling;
      end;
      SetLength(NodeData.MissingElements, ChildCount);
      j := 0;
      for i := 0 to Pred(Integer(ChildCount)) do
        if not Container.Elements[i].Found then begin
          NodeData.MissingElements[j] := Container.Elements[i];
          Inc(j);
        end;
      SetLength(NodeData.MissingElements, j);
    end;
  end else
    ChildCount := 0;
end;

procedure TxeNavFrame.vstNavInitNode(Sender: TBaseVirtualTree; ParentNode,
  Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
var
  NodeData       : PNavNodeData;
  ParentNodeData : PNavNodeData;
  Element        : IwbElement;
  Container      : IwbContainerElementRef;
  Container2     : IwbContainerElementRef;
  GroupRecord    : IwbGroupRecord;
  MainRecord     : IwbMainRecord;
  i              : Integer;
  FoundGroup     : Boolean;
  SiblingNode    : PVirtualNode;
  SiblingNodeData: PNavNodeData;
  AdditionalWorkReq : Boolean;
begin
  AdditionalWorkReq := ivsReInit in InitialStates;

  GroupRecord := nil;
  NodeData := PNavNodeData(Sender.GetNodeData(Node));
  with NodeData^ do begin
    ElementGen := 0;
    ContainerGen := 0;
    ConflictAll := caUnknown;
    ConflictThis := ctUnknown;
    OrgConflictAll := caUnknown;
    OrgConflictThis := ctUnknown;
  end;

  GroupRecord := nil;
  Element := NodeData.Element;
  ParentNodeData := Sender.GetNodeData(Node.Parent);
  if Assigned(ParentNodeData) then
    Container := ParentNodeData.Container as IwbContainerElementRef;
  if not Assigned(Element) then begin
    if Assigned(ParentNodeData) then begin
      i := Length(ParentNodeData.MissingElements);
      if i > 0 then begin
        Dec(i);
        Element := ParentNodeData.MissingElements[i];
        SetLength(ParentNodeData.MissingElements, i);
        AdditionalWorkReq := True;
      end else
        if Assigned(Container) and (Node.Index < Cardinal(Container.ElementCount)) then begin
          Element := Container.Elements[Node.Index];
          if Assigned(Element) and (Element.ElementType = etMainRecord) then
            if Integer(Succ(Node.Index)) < Container.ElementCount then begin
              if Supports(Container.Elements[Succ(Node.Index)], IwbGroupRecord, GroupRecord) then begin
                if (not (GroupRecord.GroupType in nfGroupsOfRecords)) or
                  ((Element as IwbMainRecord).FormID.ToCardinal <> GroupRecord.GroupLabel) then
                  GroupRecord := nil;
              end;
            end;
        end;
      NodeData.Element := Element;
    end;
  end;

  if not Assigned(Element) then begin
    Include(InitialStates, ivsHidden);
    Exit;
  end;

  if AdditionalWorkReq then
    if not Assigned(GroupRecord) then
      if Supports(Element, IwbMainRecord, MainRecord) then begin
        GroupRecord := MainRecord.ChildGroup;
        if Assigned(GroupRecord) then begin
          FoundGroup := False;
          SiblingNode := Node.PrevSibling;
          while Assigned(SiblingNode) do begin
            SiblingNodeData := Sender.GetNodeData(SiblingNode);
            if GroupRecord.Equals(SiblingNodeData.Element) then begin
              FoundGroup := True;
              Break;
            end;
            SiblingNode := SiblingNode.PrevSibling;
          end;
          if not FoundGroup then begin
            SiblingNode := Node.NextSibling;
            while not FoundGroup and Assigned(SiblingNode) do begin
              SiblingNodeData := Sender.GetNodeData(SiblingNode);
              if GroupRecord.Equals(SiblingNodeData.Element) then begin
                FoundGroup := True;
                Break;
              end;
              SiblingNode := SiblingNode.NextSibling;
            end;
          end;
          if FoundGroup and Assigned(SiblingNode) then begin
            Sender.IsVisible[SiblingNode] := False;
            Sender.HasChildren[SiblingNode] := False;
            vstNavFreeNode(Sender, SiblingNode);
          end;
        end;
      end;

  if not (Element.ElementType in [etMainRecord, etStructChapter]) and not Element.TreeHead then begin
    if Supports(Element, IwbContainerElementRef, Container) and (Container.ElementCount > 0) then begin
      Include(InitialStates, ivsHasChildren);
      NodeData.Container := IInterface(Container) as IwbContainer;
    end
  end else if Assigned(GroupRecord) then begin
    if GroupRecord.ElementCount > 0 then
      Include(InitialStates, ivsHasChildren);
    NodeData.Container := GroupRecord;
  end else if Element.ElementType = etStructChapter then
    if Supports(Element, IwbContainerElementRef, Container) and (Container.ElementCount > 0) then
      for i := 0 to Pred(Container.ElementCount) do
        if (Container.Elements[i].TreeBranch) and
            Supports(Container.Elements[i], IwbContainerElementRef, Container2) and (Container2.ElementCount > 0) then begin
          Include(InitialStates, ivsHasChildren);
          NodeData.Container := Container.Elements[i] as IwbContainer;
          Break;
        end;

  if Supports(Element, IwbGroupRecord, GroupRecord) and (GroupRecord.GroupType in nfGroupsOfRecords) then begin
    FoundGroup := False;
    if Node.Index > 0 then begin
      Container := PNavNodeData(Sender.GetNodeData(Node.Parent)).Container as IwbContainerElementRef;
      if Assigned(Container) and (Integer(Node.Index) < Container.ElementCount) then begin
        Element := Container.Elements[Pred(Node.Index)];
        if (Element.ElementType = etMainRecord) and
          ((Element as IwbMainRecord).FormID.ToCardinal = GroupRecord.GroupLabel) then begin
          FoundGroup := True;
        end;
      end;
    end;
    if AdditionalWorkReq then begin
      if not FoundGroup then begin
        MainRecord := GroupRecord.ChildrenOf;
        if Assigned(MainRecord) then begin
          SiblingNode := Node.PrevSibling;
          while not FoundGroup and Assigned(SiblingNode) do begin
            SiblingNodeData := Sender.GetNodeData(SiblingNode);
            if MainRecord.Equals(SiblingNodeData.Element) then
              FoundGroup := True;
            SiblingNode := SiblingNode.PrevSibling;
          end;
          if not FoundGroup then begin
            SiblingNode := Node.NextSibling;
            while not FoundGroup and Assigned(SiblingNode) do begin
              SiblingNodeData := Sender.GetNodeData(SiblingNode);
              if MainRecord.Equals(SiblingNodeData.Element) then
                FoundGroup := True;
              SiblingNode := SiblingNode.NextSibling;
            end;
          end;
        end;
      end;
      if not FoundGroup then begin
        if Assigned(MainRecord) and Assigned(ParentNodeData) then begin
          for i := High(ParentNodeData.MissingElements) downto Low(ParentNodeData.MissingElements) do
            if MainRecord.Equals(ParentNodeData.MissingElements[i]) then
              FoundGroup := True;
        end;
      end;
    end;
    if FoundGroup then begin
      Include(InitialStates, ivsHidden);
      Exclude(InitialStates, ivsHasChildren);
      NodeData.Container := nil;
      NodeData.Element := nil;
      NodeData.MissingElements := nil;
    end;
  end;

  if (Node.Parent = Sender.RootNode) and (edFileNameFilter.Text <> '') then
    try
      if not IsNameShown(vstNav.Text[Node, 0, False]) then
        Include(InitialStates, ivsHidden);
    except
      on ERegularExpressionError do;
    end;

  with NodeData^ do begin
    if Assigned(Element) then
      ElementGen := Element.ElementGeneration;
    if Assigned(Container) then
      ContainerGen := Container.ElementGeneration;

    if xeContext.LoaderDone and
      xeContext.Settings.TranslationMode and
      Assigned(Element) and
      (InitialStates * [ivsHidden, ivsHasChildren] = []) and
      (Element.ElementType = etMainRecord) then begin

      if ConflictThis = ctUnknown then begin
        MainRecord := Element as IwbMainRecord;
        ConflictLevelForMainRecord(MainRecord, ConflictAll, ConflictThis);
        OrgConflictAll  := ConflictAll;
        OrgConflictThis := ConflictThis;
        if MainRecord.IsInjected then
          Include(NodeData.Flags, nnfInjected)
        else
          Exclude(NodeData.Flags, nnfInjected);
        if MainRecord.IsNotReachable then
          Include(NodeData.Flags, nnfNotReachable)
        else
          Exclude(NodeData.Flags, nnfNotReachable);
        if MainRecord.ReferencesInjected then
          Include(NodeData.Flags, nnfReferencesInjected)
        else
          Exclude(NodeData.Flags, nnfReferencesInjected);
      end;

      if ConflictThis < ctIdenticalToMaster then
        Include(InitialStates, ivsHidden);
    end;
  end;
end;

procedure TxeNavFrame.vstNavKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  i          : Integer;
  s, t       : string;
  Nodes      : TNodeArray;
  NodeData   : PNavNodeData;
  MainRecord : IwbMainRecord;
  Chapter    : IwbChapter;
  _File      : IwbFile;
begin
  if xeContext.LoaderDone then
    case Key of
      VK_DELETE: Host.RunNavCommand(Self, ncRemove);
      VK_INSERT: Host.RunNavCommand(Self, ncAdd);
      VK_F2: Host.RunNavCommand(Self, ncChangeIdentity);
      VK_F4: if Shift * [ssCtrl, ssAlt] = [] then GoToChanged(not (ssShift in Shift));
      Ord('M'): if Shift = [ssCtrl] then Host.RunNavCommand(Self, ncCreateModGroup);
    end;

  if ssCtrl in Shift then begin
    case Key of
      Ord('C'): begin
        Key := 0;
        s := '';
        Nodes := SelectedInSight;
        for i := Low(Nodes) to High(Nodes) do begin
          NodeData := vstNav.GetNodeData(Nodes[i]);
          t := '';
          if Assigned(NodeData.Element) then
            with NodeData^ do
              case Element.ElementType of
                etMainRecord: begin
                  MainRecord := Element as IwbMainRecord;
                  if Shift * [ssShift, ssAlt] = [ssAlt] then
                    t := MainRecord.Name
                  else
                    vstNavGetText(vstNav, Nodes[i], 0, ttNormal, t);
                end;
                etStructChapter: begin
                  Chapter := Element as IwbChapter;
                  if Shift * [ssShift, ssAlt] = [ssAlt] then
                    t := Chapter.ChapterName
                  else
                    vstNavGetText(vstNav, Nodes[i], 0, ttNormal, t);
                end;
                etFile: begin
                  _File := Element as IwbFile;
                  if Shift * [ssShift, ssAlt] = [ssAlt] then
                    t := _File.CRC32.ToString
                  else
                    t := _File.FileName;
                end;
              else
                vstNavGetText(vstNav, Nodes[i], 0, ttNormal, t);
              end;
          if t <> '' then begin
            if s <> '' then
              s := s + CRLF;
            s := s + t;
          end;


        end;

        if s <> '' then
          Clipboard.AsText := s;
        Exit;
      end;
    else
      Exit;
    end;
  end;
end;

procedure TxeNavFrame.vstNavKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = '?' then begin
    Key := #0;
    edFileNameFilter.SetFocus;
  end;
end;

procedure TxeNavFrame.vstNavPaintText(Sender: TBaseVirtualTree;
  const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex;
  TextType: TVSTTextType);
var
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  TargetCanvas.Font.Color := clWindowText;
  NodeData := Sender.GetNodeData(Node);
  MainRecord := nil;
  if Assigned(NodeData) and Assigned(NodeData.Element) then begin
    if NodeData.Element.ElementType = etMainRecord then begin
      MainRecord := NodeData.Element as IwbMainRecord;

      if xeContext.LoaderDone then
        if (NodeData.ConflictThis = ctUnknown) or (MainRecord.ElementGeneration <> NodeData.ElementGen) or
          (NodeData.ViewEpoch <> ConflictView.Epoch) then begin
          ConflictLevelForMainRecord(MainRecord, NodeData.ConflictAll, NodeData.ConflictThis);
          with NodeData^ do begin
            OrgConflictAll  := ConflictAll;
            OrgConflictThis := ConflictThis;
          end;
          NodeData.ElementGen := MainRecord.ElementGeneration;
          NodeData.ViewEpoch := ConflictView.Epoch;
          if MainRecord.IsInjected then
            Include(NodeData.Flags, nnfInjected)
          else
            Exclude(NodeData.Flags, nnfInjected);
          if MainRecord.IsNotReachable then
            Include(NodeData.Flags, nnfNotReachable)
          else
            Exclude(NodeData.Flags, nnfNotReachable);
          if MainRecord.ReferencesInjected then
            Include(NodeData.Flags, nnfReferencesInjected)
          else
            Exclude(NodeData.Flags, nnfReferencesInjected);
        end;

      if Column = 0 then
        if MainRecord.Signature <> xeContext.GameDefObj.HeaderSignature then
          if Host.MonospaceFontName <> '' then
            TargetCanvas.Font.Name := Host.MonospaceFontName;
    end else if NodeData.Element.ElementType = etFile then begin
      if Column = 2 then
        if Host.MonospaceFontName <> '' then
          TargetCanvas.Font.Name := Host.MonospaceFontName;
    end;

    if xeContext.LoaderDone then begin
      if NodeData.Element.Modified then
        TargetCanvas.Font.Style := [fsBold];
      if nnfInjected in NodeData.Flags then
        TargetCanvas.Font.Style := TargetCanvas.Font.Style + [fsItalic]
      else
        TargetCanvas.Font.Style := TargetCanvas.Font.Style - [fsItalic];
      if nnfNotReachable in NodeData.Flags then
        TargetCanvas.Font.Style := TargetCanvas.Font.Style + [fsStrikeOut]
      else
        TargetCanvas.Font.Style := TargetCanvas.Font.Style - [fsStrikeOut];
      if nnfReferencesInjected in NodeData.Flags then
        TargetCanvas.Font.Style := TargetCanvas.Font.Style + [fsUnderline]
      else
        TargetCanvas.Font.Style := TargetCanvas.Font.Style - [fsUnderline];
    end;
  end;

  if xeContext.LoaderDone then
    TargetCanvas.Font.Color := wbDarker(ConflictThisToColor(NodeData.ConflictThis));
end;

procedure TxeNavFrame.edFormIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  s                           : string;
  FormID                      : TwbFormID;
  FileID                      : TwbFileID;
  _File                       : IwbFile;
  MainRecord                  : IwbMainRecord;
  Node                        : PVirtualNode;
  i, j, tmp                   : Integer;

begin
  if (Key = VK_RETURN) and (Shift = []) then begin
    Key := 0;

    s := Trim(edFormIDSearch.Text);

    if xeContext.Settings.ConvertIntFormID then
      if not StartsText('0', s) and not StartsText('0x', s) then
        if TryStrToInt(s, tmp) then
        begin
          s := IntToHex(tmp, 8);
          edFormIDSearch.Text := s;
        end else
          s := '00000000';

    if StartsText('0x', s) then
      s := ReplaceText(s, '0x', '');

    FormID := TwbFormID.FromStrDef(s, 0);
    FileID := FormID.FileID[xeContext.SlotLayout];
    if not FormID.IsNull then begin
      _File := nil;
      j := Low(Host.Files);
      while (j <= High(Host.Files)) and not Assigned(_File) do begin
        if Host.Files[j].HasLoadOrderFileID and (Host.Files[j].LoadOrderFileID = FileID) then
          _File := Host.Files[j];
        Inc(j);
      end;
      while Assigned(_File) do begin
        FormID.FileID[xeContext.SlotLayout] := TwbFileID.CreateFull(_File.MasterCount[True]);
        MainRecord := _File.RecordByFormID[FormID, True, True];
        if Assigned(MainRecord) then begin
          Node := FindNodeForElement(MainRecord);
          if not Assigned(Node) then
            for i := 0 to Pred(MainRecord.OverrideCount) do begin
              // don't search in hidden elements
              if ConflictView.Hidden.IsHidden(MainRecord.Overrides[i]) then
                Continue;
              Node := FindNodeForElement(MainRecord.Overrides[i]);
              if Assigned(Node) then begin
                MainRecord := MainRecord.Overrides[i];
                Break;
              end;
            end;
          if Assigned(Node) then begin
            edFormIDSearch.Color := wbLighter(clLime, 0.85);
            FollowingView.JumpTo(MainRecord, False);
  //          vstNav.ClearSelection;
  //          vstNav.FocusedNode := FindNodeForElement(MainRecord);
  //          vstNav.Selected[vstNav.FocusedNode] := True;
  //          SetActiveRecord(MainRecord);
          end
          else begin
            edFormIDSearch.Color := wbLighter(clYellow, 0.85);
            FollowingView.JumpTo(MainRecord, False);
  //          SetActiveRecord(MainRecord);
          end;
          edFormIDSearch.SelectAll;
          Exit;
        end;
        _File := nil;
        while (j <= High(Host.Files)) and not Assigned(_File) do begin
          if Host.Files[j].HasLoadOrderFileID and (Host.Files[j].LoadOrderFileID = FileID) then
            _File := Host.Files[j];
          Inc(j);
        end;
      end;
    end;
    edFormIDSearch.Color := wbLighter(clRed, 0.85);
    edFormIDSearch.SelectAll;
  end;
end;

procedure TxeNavFrame.edFormIDSearchChange(Sender: TObject);
begin
  edFormIDSearch.Color := clWindow;
end;

procedure TxeNavFrame.edFormIDSearchEnter(Sender: TObject);
begin
  edFormIDSearch.SelectAll;
end;

procedure TxeNavFrame.edEditorIDSearchChange(Sender: TObject);
begin
  edEditorIDSearch.Color := clWindow;
end;

procedure TxeNavFrame.GoToChanged(aForward: Boolean);

  function HoldsChange(aNode: PVirtualNode): Boolean;
  begin
    var lData: PNavNodeData := vstNav.GetNodeData(aNode);
    Result := not vstNav.IsFiltered[aNode] and vstNav.IsVisible[aNode] and
      (Assigned(lData.Element) and (esUnsaved in lData.Element.ElementStates) or
       Assigned(lData.Container) and (esUnsaved in lData.Container.ElementStates));
  end;

  function IsChanged(aNode: PVirtualNode): Boolean;
  begin
    var lData: PNavNodeData := vstNav.GetNodeData(aNode);
    Result := HoldsChange(aNode) and Assigned(lData.Element) and (lData.Element.ElementType = etMainRecord) and (esUnsaved in lData.Element.ElementStates);
  end;

  // in the order of the tree, without going into what holds no change
  function Next(aNode: PVirtualNode): PVirtualNode;
  begin
    if not Assigned(aNode) then
      Exit(vstNav.GetFirstChild(nil));
    if HoldsChange(aNode) then begin
      Result := vstNav.GetFirstChild(aNode);
      if Assigned(Result) then
        Exit;
    end;
    Result := vstNav.GetNextSibling(aNode);
    while not Assigned(Result) do begin
      aNode := vstNav.NodeParent[aNode];
      if not Assigned(aNode) then
        Exit;
      Result := vstNav.GetNextSibling(aNode);
    end;
  end;

  function LastWithin(aNode: PVirtualNode): PVirtualNode;
  begin
    Result := aNode;
    while Assigned(Result) and HoldsChange(Result) do begin
      var lChild := vstNav.GetLastChild(Result);
      if not Assigned(lChild) then
        Exit;
      Result := lChild;
    end;
  end;

  function Previous(aNode: PVirtualNode): PVirtualNode;
  begin
    if not Assigned(aNode) then
      Exit(LastWithin(vstNav.GetLastChild(nil)));
    Result := vstNav.GetPreviousSibling(aNode);
    if Assigned(Result) then
      Result := LastWithin(Result)
    else
      Result := vstNav.NodeParent[aNode];
  end;

begin
  var lStart := FocusedInSight;
  var lNode := lStart;
  var lTurns := 0;
  repeat
    if aForward then
      lNode := Next(lNode)
    else
      lNode := Previous(lNode);
    if not Assigned(lNode) then
      Inc(lTurns);
  until (lTurns > 1) or Assigned(lNode) and ((lNode = lStart) or IsChanged(lNode));
  if not Assigned(lNode) or not IsChanged(lNode) then
    Exit;
  vstNav.ClearSelection;
  vstNav.FullyVisible[lNode] := True;
  vstNav.FocusedNode := lNode;
  vstNav.Selected[lNode] := True;
end;

procedure TxeNavFrame.edEditorIDSearchEnter(Sender: TObject);
begin
  edEditorIDSearch.SelectAll;
end;

procedure TxeNavFrame.edEditorIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  EditorID : string;
  Node     : PVirtualNode;
  Found    : Boolean;
begin
  if (Key = VK_RETURN) and (Shift = []) then
  begin
    Key := 0;
    EditorID := Trim(edEditorIDSearch.Text);

    if EditorID = '' then
    begin
      edEditorIDSearch.Color := wbLighter(clRed, 0.85);
      edEditorIDSearch.SelectAll;
      Exit;
    end;

    Node := vstNav.FocusedNode;
    if Assigned(Node) then
      if not StartsWith(vstNav.Text[Node, 1, False], EditorID) then
        Node := nil;

    Node :=
    if Assigned(Node) then
      vstNav.GetNext(Node)
    else
      vstNav.GetFirst;

    Found :=
    if xeContext.LoaderDone then
      FindNextNodeByEditorID(Node, EditorID, GetTickCount64 + 500)
    else
      FindNextNodeByEditorID(Node, EditorID);

    if not Found and Assigned(Node) then
    begin
      NavSearchRunning := True;

      try
        try
          Host.PerformSearch('Searching for Editor ID "' + EditorID + '"', procedure
          begin
            Found := FindNextNodeByEditorID(Node, EditorID);
          end);
        except
          on E: EAbort do begin
            edEditorIDSearch.Color := clWindow;
            Exit;
          end;
        end;
      finally
        NavSearchRunning := False;

        if edEditorIDSearch.CanFocus then
          GetParentForm(Self).ActiveControl := edEditorIDSearch;
      end;
    end;

    if Found then
    begin
      edEditorIDSearch.Color := wbLighter(clLime, 0.85);
      vstNav.ClearSelection;
      vstNav.FocusedNode := Node;
      vstNav.Selected[vstNav.FocusedNode] := True;
    end else if edEditorIDSearch.Color = wbLighter(clLime, 0.85) then
      edEditorIDSearch.Color := wbLighter(clYellow, 0.85)
    else
      edEditorIDSearch.Color := wbLighter(clRed, 0.85);

    edEditorIDSearch.SelectAll;
  end;
end;

function TxeNavFrame.IsNameShown(const aName: string): Boolean;
begin
  if edFileNameFilter.Text = '' then
    Exit(True);
  if not cbRegExFilter.Checked then
    Exit(ContainsText(aName, edFileNameFilter.Text));

  var lRegEx := TPerlRegEx.Create;
  try
    lRegEx.Options := [preCaseLess];
    lRegEx.RegEx := edFileNameFilter.Text;
    lRegEx.Subject := aName;
    Result := lRegEx.Match;
  finally
    lRegEx.Free;
  end;
end;

procedure TxeNavFrame.edFileNameFilterChange(Sender: TObject);
begin
  edFileNameFilter.Color := clWindow;
  vstNav.BeginUpdate;
  try
    try
      var lNode := vstNav.GetFirst;
      while Assigned(lNode) do begin
        vstNav.IsVisible[lNode] := IsNameShown(vstNav.Text[lNode, 0, False]);
        lNode := vstNav.GetNextSibling(lNode);
      end;
    except
      on E: ERegularExpressionError do
        edFileNameFilter.Color := wbLighter(clRed, 0.85);
    end;
  finally
    vstNav.EndUpdate;
  end;
end;

procedure TxeNavFrame.edFileNameFilterKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  FocusedNode: PVirtualNode;
  Node : PVirtualNode;
begin
  case Key of
    VK_RETURN, VK_UP: begin
      vstNav.SetFocus;
      FocusedNode := vstNav.FocusedNode;
      if Assigned(FocusedNode) then
        for Node in vstNav.VisibleNodes(nil) do begin
          if Node = FocusedNode then
            Exit;
        end;
      vstNav.ClearSelection;
      vstNav.FocusedNode := vstNav.GetFirstVisible;
      if Assigned(vstNav.FocusedNode) then
        vstNav.Selected[vstNav.FocusedNode] := True;
    end;
  end;
end;

procedure TxeNavFrame.cbRegExFilterClick(Sender: TObject);
begin
  if edFileNameFilter.Text <> '' then
    edFileNameFilterChange(Sender);
end;

procedure TxeNavFrame.FrameResize(Sender: TObject);
begin
  if lblFilterHint.Visible then begin
    LockWindowUpdate(Handle);
    try
      lblFilterHint.AutoSize := False;
      vstNav.Align := alNone;
      lblFilterHint.AutoSize := True;
      vstNav.Align := alClient;
    finally
      LockWindowUpdate(0);
    end;
  end;
end;

procedure TxeNavFrame.ClearConflict(Sender: TBaseVirtualTree; Node: PVirtualNode; Data: Pointer; var Abort: Boolean);
var
  NodeData                    : PNavNodeData;
begin
  NodeData := vstNav.GetNodeData(Node);
  if Assigned(NodeData) then begin
    with NodeData^ do begin
      ConflictAll := caUnknown;
      ConflictThis := ctUnknown;
      if Assigned(Element) then
        Element.ResetConflict;
    end;
    Sender.InvalidateNode(Node);
  end;
end;

function TxeNavFrame.NavCheckForChanges: Boolean;
var
  Node            : PVirtualNode;
  NodeData        : PNavNodeData;
  FocusedElements : TDynElements;
  i               : Integer;
  _File           : IwbFile;
begin
  Result := False;
  if not (toAutoFreeOnCollapse in vstNav.TreeOptions.AutoOptions) then
    Exit;
  vstNav.BeginUpdate;
  try
    FocusedElements := nil;
    if Assigned(NavFocusedElement) then begin
      FocusedElements.Add(NavFocusedElement);
      NavFocusedElement := nil;
    end;
    Node := vstNav.FocusedNode;
    while Assigned(Node) do begin
      NodeData := vstNav.GetNodeData(Node);
      if Assigned(NodeData) then
        if Assigned(NodeData.Element) then
          FocusedElements.Add(NodeData.Element);
      Node := Node.NextSibling;
    end;
    Node := vstNav.FocusedNode;
    if Assigned(Node) then
      Node := Node.PrevSibling;
    while Assigned(Node) do begin
      NodeData := vstNav.GetNodeData(Node);
      if Assigned(NodeData) then
        if Assigned(NodeData.Element) then
          FocusedElements.Add(NodeData.Element);
      Node := Node.PrevSibling;
    end;
    Node := vstNav.FocusedNode;
    if Assigned(Node) then
      Node := vstNav.NodeParent[Node];
    while Assigned(Node) do begin
      NodeData := vstNav.GetNodeData(Node);
      if Assigned(NodeData) then
        if Assigned(NodeData.Element) then
          FocusedElements.Add(NodeData.Element);
      Node := vstNav.NodeParent[Node];
    end;

    Node := vstNav.GetFirstInitialized;
    while Assigned(Node) do begin
      NodeData := vstNav.GetNodeData(Node);
      with NodeData^ do begin
        if Assigned(Element) and (Element.ElementGeneration <> ElementGen) or
           Assigned(Container) and (Container.ElementGeneration <> ContainerGen) then begin

          ConflictAll := caUnknown;
          ConflictThis := ctUnknown;
          OrgConflictAll := caUnknown;
          OrgConflictThis := ctUnknown;

           _File := nil;

          if Assigned(Element) then
            _File := Element._File
          else
            _File := Container._File;

          if Assigned(_File) then
            if _File.FileStates * [fsIsGameMaster, fsIsHardcoded] = [] then
              vstNav.ReinitNode(Node, True);

          vstNav.InvalidateNode(Node);
        end;
      end;

      Node := vstNav.GetNextInitialized(Node);
    end;

    NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
    for i := Low(FocusedElements) to High(FocusedElements) do begin
      if Assigned(NodeData) then
        if FocusedElements[i].Equals(NodeData.Element) then
          Exit;
      Node := FindNodeForElement(FocusedElements[i]);
      if Assigned(Node) then begin
        vstNav.ClearSelection;
        vstNav.FullyVisible[Node] := True;
        vstNav.FocusedNode := Node;
        vstNav.Selected[Node] := True;
        Result := True;
        Exit;
      end;
    end;

  finally
    vstNav.EndUpdate;
    NavCleanupCollapsedNodeChildren;
    vstNavLastCollapsedChildrenCleanup := vstNavInitChildrenGeneration;
  end;
end;

procedure TxeNavFrame.NavCleanupCollapsedNodeChildren;
var
  Node     : PVirtualNode;
  //NodeData : PNavNodeData;
begin
  if not (toAutoFreeOnCollapse in vstNav.TreeOptions.AutoOptions) then
    Exit;
  vstNav.BeginUpdate;
  try
    Node := vstNav.GetFirstInitialized;
    while Assigned(Node) do begin
      if (Node.ChildCount > 0) and not vstNav.Expanded[Node] then begin
        //NodeData := vstNav.GetNodeData(Node);
        vstNav.DeleteChildren(Node);
      end;
      Node := vstNav.GetNextInitialized(Node);
    end;
  finally
    vstNav.EndUpdate;
  end;
end;

procedure TxeNavFrame.NavUpdate(aForce: Boolean);
var
  CheckFocusedNode: Boolean;
begin
  if IsFiltered then begin
    if SweepDue and not aForce then
      DropGoneNodes;
    Exit;
  end;
  CheckFocusedNode := False;
  if (xeToolMode in [tmEdit, tmTranslate]) or aForce then begin
    if Assigned(vstNav) and
       (toAutoFreeOnCollapse in vstNav.TreeOptions.AutoOptions) then begin

      if aForce or (xeContext.LoaderDone and ((vstNavLastCollapsedChildrenCleanup <> vstNavInitChildrenGeneration) or (vstNavLastCheckedForChanges <> wbGlobalModifedGeneration))) then begin
        vstNav.BeginUpdate;
        try
          if aForce or (vstNavLastCollapsedChildrenCleanup <> vstNavInitChildrenGeneration) or (vstNavLastCheckedForChanges <> wbGlobalModifedGeneration) then begin
            NavCleanupCollapsedNodeChildren;
            vstNavLastCollapsedChildrenCleanup := vstNavInitChildrenGeneration;
          end;
          if aForce or (vstNavLastCheckedForChanges <> wbGlobalModifedGeneration) then begin
            CheckFocusedNode := NavCheckForChanges;
            vstNavLastCheckedForChanges := wbGlobalModifedGeneration;
          end;
        finally
          vstNav.EndUpdate;
        end;
      end;
      if CheckFocusedNode then
        if Assigned(vstNav.FocusedNode) then
          vstNav.ScrollIntoView(vstNav.FocusedNode, False);
    end;
  end;
end;

procedure TxeNavFrame.PaintWhenDue;
begin
  if not xeContext.LoaderDone then begin
    nfPaintedEpoch := 0;
    Exit;
  end;
  if (nfPaintedAt = xeContext.GlobalGeneration) and (nfPaintedEpoch = ConflictView.Epoch) then
    Exit;
  vstNav.Invalidate;
  vstNav.Update;
  nfPaintedAt := xeContext.GlobalGeneration;
  nfPaintedEpoch := ConflictView.Epoch;
end;

function TxeNavFrame.NavPathText(aNode: PVirtualNode): string;
var
  NodeData : PNavNodeData;
  t, u     : string;
begin
  Result := '';
  while Assigned(aNode) do begin
    if Result <> '' then
      Result := ' \ ' + Result;
    t := vstNav.Text[aNode, 0, False];
    NodeData := vstNav.GetNodeData(aNode);
    if Assigned(NodeData.Element) and (NodeData.Element.ElementType = etFile) then begin
      u := vstNav.Text[aNode, 2, False];
      if u <> '' then
        u := ' (' + u + ')';
    end else begin
      u := vstNav.Text[aNode, 1, False];
      if u <> '' then
        u := ' <' + u + '>';
    end;
    Result := t + u + Result;
    aNode := vstNav.NodeParent[aNode];
  end;
  Result := ' ' + Result;
end;

function TxeNavFrame.FindNodeForElement(const aElement: IwbElement): PVirtualNode;
var
  Node                        : PVirtualNode;
  NodeData                    : PNavNodeData;

  REFR                        : IwbMainRecord;
  Position                    : TwbVector;
  CellGRUP                    : IwbGroupRecord;
  CELL                        : IwbMainRecord;
  WorldGRUP                   : IwbGroupRecord;
  WRLD                        : IwbMainRecord;
  GridCell                    : TwbGridCell;
begin
  if not Assigned(aElement) then
    Exit(nil);

  Node := FindNodeOrAncestorForElement(aElement);
  NodeData := vstNav.GetNodeData(Node);
  if Assigned(NodeData) then
    if aElement.Equals(NodeData.Element) or aElement.Equals(NodeData.Container) then
      Exit(Node);

  if FilterApplied and (foAssignPersWrldChild in ShownOptions) then
    //may be a persistent reference that has been assigned to a
    //temporary world CELL by the filter
    if Supports(aElement, IwbMainRecord, REFR) then
      if REFR.GetPosition(Position) then
        if Supports(REFR.Container, IwbGroupRecord, CellGRUP) then
          if Supports(CellGRUP.ChildrenOf, IwbMainRecord, CELL) then
            if CELL.Signature = 'CELL' then
              if CELL.IsPersistent then
                if Supports(CELL.Container, IwbGroupRecord, WorldGRUP) then
                  if Supports(WorldGRUP.ChildrenOf, IwbMainRecord, WRLD) then
                    if WRLD.Signature = 'WRLD' then begin
                      GridCell := WRLD.GameDefObj.PositionToGridCell(Position);
                      CELL := WRLD.ChildByGridCell[GridCell];
                      if Assigned(CELL) then begin
                        Node := FindNodeForElement(CELL);
                        if Assigned(Node) then
                          Exit(FindNodeForElementIn(Node, aElement));
                      end;
                    end;

  Result := nil;
end;

function TxeNavFrame.FindNodeOrAncestorForElement(const aElement: IwbElement): PVirtualNode;
var
  Container                   : IwbContainer;
  Node                        : PVirtualNode;
begin
  if not Assigned(aElement) then
    Exit(nil);

  Container := aElement.Container;
  if Assigned(Container) then
    Node := FindNodeOrAncestorForElement(Container)
  else
    Node := vstNav.RootNode;

  if Assigned(Node) then begin
    Result := FindNodeForElementIn(Node, aElement);
    if not Assigned(Result) then
      Result := Node;
  end else
    Result := nil;
end;

function TxeNavFrame.FindNodeForElementIn(aParent: PVirtualNode; const aElement: IwbElement): PVirtualNode;
var
  NodeData                    : PNavNodeData;
begin
  if not Assigned(aElement) then
    Exit(nil);
  Result := vstNav.GetFirstChild(aParent);
  while Assigned(Result) do begin
    NodeData := vstNav.GetNodeData(Result);
    if Assigned(NodeData) then
      if aElement.Equals(NodeData.Element) or aElement.Equals(NodeData.Container) then
        Exit;
    Result := vstNav.GetNextSibling(Result);
  end;
end;

function TxeNavFrame.FindNextNodeByEditorID(var aNode: PVirtualNode; const aEditorID: string; aStopAt: UInt64): Boolean;
var
  NodeData : PNavNodeData;
begin
  Result := False;

  while Assigned(aNode) do
  begin
    var lTick := wbCurrentTick;

    wbCurrentTick := 0;
    wbLockProcessMessages;

    try
      NodeData := vstNav.GetNodeData(aNode);

      if Assigned(NodeData) and
         Assigned(NodeData.Element) and
         not ConflictView.Hidden.IsHidden(NodeData.Element)
      then
        if StartsWith(vstNav.Text[aNode, 1, False], aEditorID) then
        begin
          if vstNav.FullyVisible[aNode] then
            Exit(True);

          vstNav.FullyVisible[aNode] := True;
          aNode := vstNav.NodeParent[aNode];
        end;

      aNode := vstNav.GetNext(aNode);
    finally
      wbUnLockProcessMessages;
      wbCurrentTick := lTick;
    end;

    wbTick;

    if (aStopAt > 0) and (GetTickCount64 >= aStopAt) then
      Exit;
  end;
end;

procedure TxeNavFrame.InheritStateFromChildren(Node: PVirtualNode; NodeData: PNavNodeData);
var
  ChildNode                   : PVirtualNode;
  ChildData                   : PNavNodeData;
begin
  ChildNode := vstNav.GetFirstChild(Node);
  while Assigned(ChildNode) do begin
    ChildData := vstNav.GetNodeData(ChildNode);

    if ChildData.ConflictAll > NodeData.ConflictAll then
      NodeData.ConflictAll := ChildData.ConflictAll;

    if ChildData.ConflictThis > NodeData.ConflictThis then
      NodeData.ConflictThis := ChildData.ConflictThis;

    if (nnfInjected in ChildData.Flags) then
      Include(NodeData.Flags, nnfInjected);
    if (nnfNotReachable in ChildData.Flags) then
      Include(NodeData.Flags, nnfNotReachable);
    if (nnfReferencesInjected in ChildData.Flags) then
      Include(NodeData.Flags, nnfReferencesInjected);

    ChildNode := vstNav.GetNextSibling(ChildNode);
  end;
end;

procedure TxeNavFrame.ReInitTree(aNoGameMaster: Boolean; aFiles: TwbFiles);
var
  i                           : Integer;
  _File                       : IwbFile;
begin
  if xeQuickClean then begin
    aFiles := nil;
    xeContext.ModuleList.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode).FilteredBy(function(aModule: PwbModuleInfo): Boolean
    begin
      Result := False;
      if Assigned(aModule.miFile) then
        aFiles.Add(aModule._File);
    end);
  end else
    if Length(aFiles) < 1 then
      aFiles := Host.Files;

  FilterApplied := False;
  lblFilterHint.Visible := False;
  Host.NameTree(Self);
  vstNav.BeginUpdate;
  try
    vstNav.Clear;
    for i := Low(aFiles) to High(aFiles) do begin
      _File := aFiles[i];
      if aNoGameMaster and (_File.FileStates * [fsIsGameMaster, fsIsHardcoded] <> []) then
        Continue;
      vstNav.AddChild(nil, Pointer(_File));
      _File._AddRef;
    end;
  finally
    vstNav.EndUpdate;
  end;
end;

procedure TxeNavFrame.FilterDone;
begin
  FilterApplied := True;
  FilterCriteria := FilterRun.Criteria;
  nfShownName := nfFilterName;
  ShownOptions := [];
  if FlattenBlocks then
    Include(ShownOptions, foFlattenBlocks);
  if FlattenCellChilds then
    Include(ShownOptions, foFlattenCellChilds);
  if AssignPersWrldChild then
    Include(ShownOptions, foAssignPersWrldChild);
  if InheritConflictByParent then
    Include(ShownOptions, foInheritConflictByParent);
  nfForCleaning := (ShownOptions = [foInheritConflictByParent]) and (FilterCriteria = []) and not ConflictView.Hidden.InUse;
  nfHiddenChanges := ConflictView.Hidden.Changes;
  nfEpoch := ConflictView.Epoch;
  lblFilterHint.Visible := True;
  Host.NameTree(Self);
end;

procedure TxeNavFrame.RequireNoFilterRunning;
begin
  if Assigned(FilterRun) then
    raise Exception.Create('The filter can not be changed while one is being applied.');
end;

procedure TxeNavFrame.ApplyFilterPreset(aSelectedFiles, aFlat: Boolean; const aName: string);
begin
  FlattenBlocks := aFlat;
  FlattenCellChilds := aFlat;
  AssignPersWrldChild := aFlat;
  InheritConflictByParent := True;

  FilterPreset := True;
  try
    ApplyFilter(aSelectedFiles, aName);
  finally
    FilterPreset := False;
  end;
end;

function TxeNavFrame.LastBelow(aNode: PVirtualNode): PVirtualNode;
begin
  Result := nil;
  if Assigned(aNode) then
    Result := vstNav.GetLast(aNode);
  if not Assigned(Result) then
    Result := aNode;
end;

function TxeNavFrame.PreviousBelow(aStart, aNode: PVirtualNode): PVirtualNode;
begin
  Result := nil;
  if aNode <> aStart then
    Result := vstNav.GetPrevious(aNode);
end;

function TxeNavFrame.IsInSight(aNode: PVirtualNode): Boolean;
begin
  var lData: PNavNodeData := vstNav.GetNodeData(aNode);
  if Assigned(lData) and Assigned(lData.Element) and not Assigned(lData.Element._File) then
    Exit(False);
  while Assigned(vstNav.NodeParent[aNode]) do
    aNode := vstNav.NodeParent[aNode];
  Result := vstNav.IsVisible[aNode];
end;

function TxeNavFrame.SelectedInSight: TNodeArray;
begin
  Result := vstNav.GetSortedSelection(True);
  var lCount := 0;
  for var i := Low(Result) to High(Result) do
    if IsInSight(Result[i]) then begin
      Result[lCount] := Result[i];
      Inc(lCount);
    end;
  SetLength(Result, lCount);
end;

function TxeNavFrame.FocusedInSight: PVirtualNode;
begin
  Result := vstNav.FocusedNode;
  if Assigned(Result) and not IsInSight(Result) then begin
    Result := nil;
    var lNodes := SelectedInSight;
    if Length(lNodes) > 0 then
      Result := lNodes[0];
  end;
end;

function TxeNavFrame.RemovableSelection(ContainsChilds: PBoolean): TNodeArray;
var
  NodeData                    : PNavNodeData;
  Element                     : IwbElement;
  i, j                        : Integer;
begin
  SetLength(Result, 0);
  if Assigned(ContainsChilds) then
    ContainsChilds^ := False;

  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  Result := SelectedInSight;
  j := Low(Result);
  for i := Low(Result) to High(Result) do begin
    NodeData := vstNav.GetNodeData(Result[i]);
    if not Assigned(NodeData) then
      Continue;
    Element := NodeData.Element;
    if not Assigned(Element) then
      Continue;
    if not Element.IsRemovable then
      Continue;

    if Assigned(ContainsChilds) then
      ContainsChilds^ := ContainsChilds^ or
        (Assigned(NodeData.Container) and (NodeData.Container.ElementCount > 0));

    if i <> j then
      Result[j] := Result[i];
    Inc(j);
  end;
  SetLength(Result, j);
end;

function TxeNavFrame.EditableSelection(ContainsChilds: PBoolean): TNodeArray;
var
  NodeData                    : PNavNodeData;
  Element                     : IwbElement;
  i, j                        : Integer;
begin
  SetLength(Result, 0);
  if Assigned(ContainsChilds) then
    ContainsChilds^ := False;

  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  Result := SelectedInSight;
  j := Low(Result);
  for i := Low(Result) to High(Result) do begin
    NodeData := vstNav.GetNodeData(Result[i]);
    if not Assigned(NodeData) then
      Continue;
    Element := NodeData.Element;
    if not Assigned(Element) then
      Continue;
    if not Element.IsEditable then
      Continue;

    if Assigned(ContainsChilds) then
      ContainsChilds^ := ContainsChilds^ or
        (Assigned(NodeData.Container) and (NodeData.Container.ElementCount > 0));

    if i <> j then
      Result[j] := Result[i];
    Inc(j);
  end;
  SetLength(Result, j);
end;

function TxeNavFrame.SelectionIncludesNonCopyNewRecords: Boolean;
var
  Selection                   : TNodeArray;
  i                           : Integer;
  NodeData                    : PNavNodeData;
  GroupRecord                 : IwbGroupRecord;
  MainRecord                  : IwbMainRecord;
  Signature                   : TwbSignature;
begin
  Result := True;
  Selection := SelectedInSight;
  if Length(Selection) < 1 then
    Exit;
  for i := Low(Selection) to High(Selection) do begin
    NodeData := vstNav.GetNodeData(Selection[i]);
    if Assigned(NodeData) then begin
      if Supports(NodeData.Element, IwbMainRecord, MainRecord) then begin
        Signature := MainRecord.Signature;
        if (Signature = 'CELL') or (Signature = 'WRLD') or (Signature = 'ROAD') or (Signature = 'LAND') or (Signature = 'PGRD') or (Signature = 'NAVM') or (Signature = 'NAVI') then
          Exit;
      end;

      if Supports(NodeData.Element, IwbGroupRecord, GroupRecord) then
        case GroupRecord.GroupType of
        0: begin
          Signature := TwbSignature(GroupRecord.GroupLabel);
          if (Signature = 'CELL') or (Signature = 'WRLD') then
            Exit;
        end;
        1..6, 9:
          Exit;
        end;

    end;
  end;
  Result := False;
end;

function TxeNavFrame.SelectionIncludesAnyDeepCopyRecords: Boolean;
var
  Selection                   : TNodeArray;
  i                           : Integer;
  NodeData                    : PNavNodeData;
  GroupRecord                 : IwbGroupRecord;
  MainRecord                  : IwbMainRecord;
begin
  Result := True;
  Selection := SelectedInSight;
  if Length(Selection) < 1 then
    Exit;
  for i := Low(Selection) to High(Selection) do begin
    NodeData := vstNav.GetNodeData(Selection[i]);
    if Assigned(NodeData) then begin
      if Supports(NodeData.Element, IwbGroupRecord, GroupRecord) then
        Exit;
      if Supports(NodeData.Element, IwbMainRecord, MainRecord) then
        if Assigned(MainRecord.ChildGroup) then
          Exit;
    end;
  end;
  Result := False;
end;

function TxeNavFrame.SelectionIncludesOnlyDeepCopyRecords: Boolean;
var
  Selection                   : TNodeArray;
  i                           : Integer;
  NodeData                    : PNavNodeData;
  GroupRecord                 : IwbGroupRecord;
begin
  Result := False;
  Selection := SelectedInSight;
  if Length(Selection) < 1 then
    Exit;
  for i := Low(Selection) to High(Selection) do begin
    NodeData := vstNav.GetNodeData(Selection[i]);
    if Assigned(NodeData) then begin
      if Supports(NodeData.Element, IwbGroupRecord, GroupRecord) then
        Continue;
      Exit;
    end;
  end;
  Result := True;
end;

function TxeNavFrame.SelectionCopyRefused(aAsNew, aDeep: Boolean): Boolean;
begin
  Result := False;
  for var lNode in SelectedInSight do begin
    var lNodeData: PNavNodeData := vstNav.GetNodeData(lNode);
    if Assigned(lNodeData) and Assigned(lNodeData.Element) and (lNodeData.Element.ElementType in [etMainRecord, etGroupRecord]) then
      if xeContext.CopyOfferRefusal(lNodeData.Element, aAsNew, aDeep) <> '' then
        Exit(True);
  end;
end;

function TxeNavFrame.SelectionIncludesOnlyREFR(Selection: TNodeArray): Boolean;
var
  i                           : Integer;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  Signature                   : TwbSignature;
begin
  Result := False;
  if Length(Selection) = 0 then
    Selection := SelectedInSight;
  if Length(Selection) < 1 then
    Exit;
  for i := Low(Selection) to High(Selection) do begin
    NodeData := vstNav.GetNodeData(Selection[i]);
    if Assigned(NodeData) then begin
      if not Supports(NodeData.Element, IwbMainRecord, MainRecord) then
        Exit;
      Signature := MainRecord.Signature;
      if (Signature <> 'REFR') then
          Exit;
    end;
  end;
  Result := True;
end;

function TxeNavFrame.SelectionIncludesAnyNotVWD(Selection: TNodeArray): Boolean;
var
  i                           : Integer;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  Result := False;
  if Length(Selection) = 0 then
    Selection := SelectedInSight;
  if Length(Selection) < 1 then
    Exit;
  for i := Low(Selection) to High(Selection) do begin
    NodeData := vstNav.GetNodeData(Selection[i]);
    if Assigned(NodeData) then begin
      if Supports(NodeData.Element, IwbMainRecord, MainRecord) then begin
        if not MainRecord.IsVisibleWhenDistant then begin
          Result := True;
          Exit;
        end;
      end;
    end;
  end;
end;

function TxeNavFrame.SelectionIncludesAnyVWD(Selection: TNodeArray): Boolean;
var
  i                           : Integer;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  Result := False;
  if Length(Selection) = 0 then
    Selection := SelectedInSight;
  if Length(Selection) < 1 then
    Exit;
  for i := Low(Selection) to High(Selection) do begin
    NodeData := vstNav.GetNodeData(Selection[i]);
    if Assigned(NodeData) then begin
      if Supports(NodeData.Element, IwbMainRecord, MainRecord) then begin
        if MainRecord.IsVisibleWhenDistant then begin
          Result := True;
          Exit;
        end;
      end;
    end;
  end;
end;

function TxeNavFrame.GetFocusedNavElementSafely: IwbElement;
begin
  Result := nil;

  var NodeData: PNavNodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if not Assigned(NodeData) then
    Exit;

  Result := NodeData.Element;
end;

procedure TxeNavFrame.TryViewOrCompareSelectedRecords(aElement: IwbElement);
var
  _File                       : IwbFile;
  MainRecord                  : IwbMainRecord;
begin
  var MainRecords: TDynMainRecords := nil;

  var SelectedNodes: TNodeArray := SelectedInSight;
  var SelectedNodesCount: Integer := Length(SelectedNodes);

  var Ctrl: Boolean := GetAsyncKeyState(VK_CONTROL) < 0;

  if InRange(SelectedNodesCount, 2, wbAutoCompareSelectedLimit) or (Ctrl and FollowingView.ComparingSiblings) then
  begin
    SetLength(MainRecords, SelectedNodesCount);

    var FirstNode: PVirtualNode := nil;
    var j: Integer := 0;

    for var i := Low(SelectedNodes) to High(SelectedNodes) do
    begin
      var NodeData: PNavNodeData := vstNav.GetNodeData(SelectedNodes[i]);

      if not Assigned(NodeData.Element) or not (NodeData.Element.ElementType = etMainRecord) then
        Continue;

      MainRecords[j] := NodeData.Element as IwbMainRecord;

      if not Assigned(FirstNode) then
      begin
        FirstNode := SelectedNodes[i];
        Inc(j);
      end
      else if FirstNode.Parent = SelectedNodes[i].Parent then
        Inc(j);
    end;

    SetLength(MainRecords, j);
  end;

  if Length(MainRecords) > 1 then
    FollowingView.SetActiveRecord(MainRecords)
  else if Supports(aElement, IwbMainRecord, MainRecord) then
    FollowingView.SetActiveRecord(MainRecord)
  else if Supports(aElement, IwbFile, _File) and (_File.ElementCount > 0) and Supports(_File.Elements[0], IwbMainRecord, MainRecord) then
    FollowingView.SetActiveRecord(MainRecord)
  else if Supports(aElement, IwbDataContainer) then
    FollowingView.SetActiveContainer(aElement as IwbDataContainer)
  else if not Host.ViewIsChanging then
    FollowingView.SetActiveContainer(nil);
end;

procedure TxeNavFrame.ConflictLevelForMainRecord(const aMainRecord: IwbMainRecord; out aConflictAll: TConflictAll; out aConflictThis: TConflictThis);
begin
  ConflictView.LevelForMainRecord(aMainRecord, Host.Files,
    procedure(const aMessage: string) begin Host.PostAddMessage(aMessage); end,
    aConflictAll, aConflictThis);
end;

function TxeNavFrame.NodeDatasForMainRecord(const aMainRecord: IwbMainRecord): TwbDynConflictNodeDatas;
begin
  Assert(xeContext.LoaderDone);
  Result := ConflictView.NodeDatasForMainRecord(aMainRecord, Host.Files);
end;

procedure TxeNavFrame.ResetAllConflict;
begin
  xeContext.ConflictRulesChanged;
  vstNav.Invalidate;
end;

procedure TxeNavFrame.DisableConflictViewModes;
begin
  if ConflictView.ModGroupsEnabled or ConflictView.OnlyMasterAndLeafs or ConflictView.QuickShowConflicts then begin
    if ConflictView.ModGroupsEnabled then
      wbProgress('Disabling ModGroups');
    if ConflictView.OnlyMasterAndLeafs then
      wbProgress('Disabling "Only Show Master and Leafs"');
    if ConflictView.QuickShowConflicts then
      wbProgress('Disabling "Quick Show Conflict" mode');
    ConflictView.ModGroupsEnabled := False;
    ConflictView.OnlyMasterAndLeafs := False;
    ConflictView.QuickShowConflicts := False;
    xeQuickShowConflicts := False;
    ResetAllConflict;
  end;
end;

procedure TxeNavFrame.SelectRecords(const aRecords: TDynMainRecords);
begin
  vstNav.ClearSelection;
  var lLast: PVirtualNode := nil;
  for var lRecord in aRecords do begin
    var lNode := FindNodeForElement(lRecord);
    if Assigned(lNode) then begin
      vstNav.FullyVisible[lNode] := True;
      vstNav.FocusedNode := lNode;
      vstNav.Selected[lNode] := True;
      lLast := lNode;
    end else if Length(aRecords) = 1 then
      vstNav.FocusedNode := nil;
  end;
  if Assigned(lLast) then
    vstNav.ScrollIntoView(lLast, True);
end;

procedure TxeNavFrame.ShowSelection;
begin
  vstNavChange(vstNav, vstNav.FocusedNode);
end;

function TxeNavFrame.DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean;
begin
  aElement := nil;
  if aSource = vstNav then begin
    var lElements: IwbElements := nil;
    for var lNode in vstNav.DragSelection do begin
      var lData: PNavNodeData := vstNav.GetNodeData(lNode);
      if Assigned(lData) and Assigned(lData.Element) and IsInSight(lNode) then
        lElements := lElements + [lData.Element];
    end;
    if Length(lElements) = 1 then
      aElement := lElements[0]
    else if Length(lElements) > 1 then
      aElement := wbMultipleElements(lElements);
  end;
  Result := Assigned(aElement);
end;

procedure TxeNavFrame.ApplyFilter(aSelectedFiles: Boolean; const aName: string);
type
  TCheckFilterNode = reference to function(aCheckConflict: Boolean): Boolean;
var
  Node, NextNode              : PVirtualNode;
  FileNode, NextFileNode      : PVirtualNode;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  _File                       : IwbFile;
  MainRecordCount             : Cardinal;
  GroupRecord                 : IwbGroupRecord;
  i                           : Integer;

  PersCellChecked             : Boolean;
  PersCellNode                : PVirtualNode;

  Node2, NextNode2            : PVirtualNode;
  NodeData2                   : PNavNodeData;
  MainRecord2                 : IwbMainRecord;
  FoundAny                    : Boolean;
  GridCell                    : TwbGridCell;
  Position                    : TwbVector;

  Cells                       : TArray<TArray<TArray<PVirtualNode>>>;
  FileFiltered                : TArray<Integer>;

  CheckFilterNode             : TCheckFilterNode;

  FilterFiles : TwbFiles;
begin
  RequireNoFilterRunning;

  nfFilterName := aName;
  FilterFiles := nil;

  PersCellNode := nil;
  PersCellChecked := False;

  if not FilterPreset then
    with TfrmFilterOptions.Create(nil) do try
      SetSettings(Host.Settings);

      cbByNotReachableStatus.Enabled := Host.ReachableIsBuilt;

      if ShowModal <> mrOk then
        Exit;

      GetFilter(RecordFilter);

      FlattenBlocks := cbFlattenBlocks.Checked;
      FlattenCellChilds := cbFlattenCellChilds.Checked;
      AssignPersWrldChild := cbAssignPersWrldChild.Checked;
      InheritConflictByParent := cbInherit.Checked;
    finally
      Free;
    end;

  SetLength(FileFiltered, Length(Host.Files));

  try
    FilterRun := TwbRecordFilterRun.Create(RecordFilter, ConflictView, Host.ReachableIsBuilt, function(const aMainRecord: IwbMainRecord): Boolean
    begin
      Result := Host.ScriptAccepts(aMainRecord);
    end);

    if FilterRun.NeedsReferencedBy then
      Host.BuildAllRef;
    if not FilterRun.KeepsReferences then
      AssignPersWrldChild := False;

    CheckFilterNode := function(aCheckConflict: Boolean): Boolean
    begin
      Result := False;
      if (Node.ChildCount > 0) or (nnfFilterChecked in NodeData.Flags) then
        Exit;
      Include(NodeData.Flags, nnfFilterChecked);
      if (aCheckConflict and not FilterRun.AcceptsVerdict(NodeData.ConflictAll, NodeData.ConflictThis)) or
         not FilterRun.Accepts(NodeData.Element) then begin
        vstNav.DeleteNode(Node);
        Result := True;
      end;
    end;

    vstNav.Visible := False;
    if FilterRun.AcceptsNothing then begin
      vstNav.Clear;
      vstNav.TreeOptions.AutoOptions := vstNav.TreeOptions.AutoOptions - [toAutoFreeOnCollapse];
      FilterDone;
    end else begin
      if aSelectedFiles then begin

        with TfrmFileSelect.Create(Self) do try
          for i := Low(Host.Files) to High(Host.Files) do begin
            _File := Host.Files[i];
            CheckListBox1.Items.AddObject(_File.Name, Pointer(_File));
            _File.ResetTags;
          end;

          wbCodeBlock(procedure
          var
            SelectedNodes : TNodeArray;
            NodeData      : PNavNodeData;
            i             : Integer;
          begin
            SelectedNodes := SelectedInSight;
            for i := Low(SelectedNodes) to High(SelectedNodes) do begin
              NodeData := vstNav.GetNodeData(SelectedNodes[i]);
              if Assigned(NodeData.Element) then
                NodeData.Element._File.Tag;
            end;
          end);

          for i := 0 to Pred(CheckListBox1.Items.Count) do
            CheckListBox1.Checked[i] := IwbFile(Pointer(CheckListBox1.Items.Objects[i])).IsTagged;

          Caption := 'What files should be added to the navigation treeview before applying the filter?';

          if ShowModal <> mrOk then
            Exit;

          for i := 0 to Pred(CheckListBox1.Items.Count) do
            if CheckListBox1.Checked[i] then
              FilterFiles.Add(IwbFile(Pointer(CheckListBox1.Items.Objects[i])));
        finally
          Free;
        end;

      end;
      if FilterWithoutViewModes then
        DisableConflictViewModes;
      Host.PerformLongAction('Applying Filter', '[Pass 1] Processed Records: 0', procedure
      var
        i      : Integer;
        Count  : Cardinal;
        Count2 : Cardinal;
        CountUnfiltered : Cardinal;
      begin
        vstNav.BeginUpdate;
        try
          ReInitTree(FilterNoGameMaster or xeContext.Settings.TranslationMode, FilterFiles);

          Count := 0;
          vstNav.TreeOptions.AutoOptions := vstNav.TreeOptions.AutoOptions - [toAutoFreeOnCollapse];

          if FilterRun.LimitsTopGroups then begin
            FileNode := vstNav.GetLastChild(nil);
            while Assigned(FileNode) do begin
              NextFileNode := vstNav.GetPreviousSibling(FileNode);
              NodeData := vstNav.GetNodeData(FileNode);
              if Assigned(NodeData) and Assigned(NodeData.Element) and (NodeData.Element.ElementType = etFile) then begin
                Node := vstNav.GetLastChild(FileNode);
                while Assigned(Node) do begin
                  NextNode := vstNav.GetPreviousSibling(Node);
                  NodeData := vstNav.GetNodeData(Node);
                  if Assigned(NodeData) and Assigned(NodeData.Element) and (NodeData.Element.ElementType = etGroupRecord) then begin
                    GroupRecord := NodeData.Element as IwbGroupRecord;
                    if GroupRecord.GroupType = 0 then begin
                      if not FilterRun.AcceptsTopGroup(TwbSignature(GroupRecord.GroupLabel)) then
                        vstNav.DeleteNode(Node);
                    end;
                  end;
                  Node := NextNode;
                end;
              end;
              FileNode := NextFileNode;
            end;
          end;

          Node := vstNav.GetLast(nil);
          while Assigned(Node) do begin
            wbCurrentProgress := '[Pass 1] Processed Records: ' + Count.ToString;
            Inc(Count);
            wbTick;

            NextNode := vstNav.GetPrevious(Node);
            NodeData := vstNav.GetNodeData(Node);
            FoundAny := False;

            if Assigned(NodeData.Element) then begin

              if NodeData.Element.ElementType = etMainRecord then begin
                MainRecord := NodeData.Element as IwbMainRecord;

                if (Node.ChildCount = 0) and not FilterRun.AcceptsChain(MainRecord) then begin
                  //filter early, can't possibly have a conflict
                  vstNav.DeleteNode(Node);
                  Node := NextNode;
                  Continue;
                end;

                if MainRecord.IsInjected then
                  Include(NodeData.Flags, nnfInjected);
                if MainRecord.IsNotReachable then
                  Include(NodeData.Flags, nnfNotReachable);
                if MainRecord.ReferencesInjected then
                  Include(NodeData.Flags, nnfReferencesInjected);

                Exclude(NodeData.Flags, nnfFilterChecked);

                if not (FlattenCellChilds and AssignPersWrldChild and (MainRecord.Signature = 'CELL')) then
                  if CheckFilterNode(False) then begin
                    //filter early
                    Node := NextNode;
                    Continue;
                  end;

                if InheritConflictByParent or (FilterRun.Criteria * [rcConflictAll, rcConflictThis] <> []) then begin
                  ConflictLevelForMainRecord(MainRecord, NodeData.ConflictAll, NodeData.ConflictThis);
                  with NodeData^ do begin
                    OrgConflictAll  := ConflictAll;
                    OrgConflictThis := ConflictThis;
                    ViewEpoch       := ConflictView.Epoch;
                  end;
                  if not (FlattenCellChilds and AssignPersWrldChild and (MainRecord.Signature = 'CELL')) then
                    if (Node.ChildCount = 0) and not FilterRun.AcceptsVerdict(NodeData.ConflictAll, NodeData.ConflictThis) then begin
                      //filter early
                      vstNav.DeleteNode(Node);
                      Node := NextNode;
                      Continue;
                    end;
                end;

                if FlattenCellChilds and AssignPersWrldChild then
                  if (MainRecord.Signature = 'WRLD') then begin
                    Cells := nil;
                    PersCellChecked := False;
                    PersCellNode := nil;
                  end else if (MainRecord.Signature = 'CELL') and
                    Supports(MainRecord.Container, IwbGroupRecord, GroupRecord) then
                    case GroupRecord.GroupType of
                      5: begin {exterior cell}
                        if not PersCellChecked then begin
                          PersCellChecked := True;
                          PersCellNode := nil;
                          Cells := nil;

                          Node2 := Node.Parent;
                          if Assigned(Node2) then begin
                            NodeData2 := vstNav.GetNodeData(Node2);
                            if Assigned(NodeData2) and
                              Supports(NodeData2.Element, IwbGroupRecord, GroupRecord) and
                              (GroupRecord.GroupType = 5) then begin

                              Node2 := Node2.Parent;
                              if Assigned(Node2) then begin
                                NodeData2 := vstNav.GetNodeData(Node2);
                                if Assigned(NodeData2) and
                                  Supports(NodeData2.Element, IwbGroupRecord, GroupRecord) and
                                  (GroupRecord.GroupType = 4) then begin

                                  Node2 := Node2.Parent;
                                  if Assigned(Node2) then begin
                                    NodeData2 := vstNav.GetNodeData(Node2);
                                    if Assigned(NodeData2) and
                                      Supports(NodeData2.Element, IwbMainRecord, MainRecord2) and
                                      (MainRecord2.Signature = 'WRLD') then begin

                                      Node2 := vstNav.GetFirstChild(Node2);

                                      while Assigned(Node2) and not Assigned(PersCellNode) do begin
                                        NodeData2 := vstNav.GetNodeData(Node2);
                                        if Assigned(NodeData2) and
                                          Supports(NodeData2.Element, IwbMainRecord, MainRecord2) and
                                          (MainRecord2.Signature = 'CELL') then
                                          PersCellNode := Node2;

                                        Node2 := vstNav.GetNextSibling(Node2);
                                      end;

                                      if Assigned(PersCellNode) then begin
                                        Node2 := vstNav.GetFirstChild(PersCellNode);
                                        PersCellNode := nil;

                                        while Assigned(Node2) and not Assigned(PersCellNode) do begin
                                          NodeData2 := vstNav.GetNodeData(Node2);
                                          if Assigned(NodeData2) and
                                            Supports(NodeData2.Element, IwbGroupRecord, GroupRecord) and
                                            (GroupRecord.GroupType = 8) then begin
                                            PersCellNode := Node2;
                                            end;

                                          Node2 := vstNav.GetNextSibling(Node2);
                                        end;

                                        SetLength(Cells, 1000, 1000);

                                        Node2 := vstNav.GetLastChild(PersCellNode);
                                        while Assigned(Node2) do begin
                                          NextNode2 := vstNav.GetPreviousSibling(Node2);

                                          NodeData2 := vstNav.GetNodeData(Node2);
                                          if Assigned(NodeData2) and
                                            Supports(NodeData2.Element, IwbMainRecord, MainRecord2) and
                                            MainRecord2.GetPosition(Position) then begin

                                            GridCell := MainRecord2.GameDefObj.PositionToGridCell(Position);
                                            with GridCell do begin
                                              Inc(x, 500);
                                              Inc(y, 500);

                                              if (x >= Low(Cells)) and (x <= High(Cells)) and
                                                (y >= Low(Cells[x])) and (y <= High(Cells[x])) then begin

                                                SetLength(Cells[x,y], Succ(Length(Cells[x,y])));
                                                Cells[x,y, High(Cells[x,y])] := Node2;

                                              end;

                                            end;

                                          end;

                                          Node2 := NextNode2;
                                        end;
                                      end;
                                    end;
                                  end;
                                end;
                              end;
                            end;
                          end;
                        end;

                        if Assigned(PersCellNode) and MainRecord.GetGridCell(GridCell) then begin

                          with GridCell do begin
                            Inc(x, 500);
                            Inc(y, 500);

                            if (x >= Low(Cells)) and (x <= High(Cells)) and
                              (y >= Low(Cells[x])) and (y <= High(Cells[x])) then begin

                              for i := Low(Cells[x,y]) to High(Cells[x,y]) do begin

                                Node2 := Cells[x,y,i];
                                {NodeData2 :=} vstNav.GetNodeData(Node2);
                                vstNav.MoveTo(Node2, Node, amAddChildFirst, False);
                                if not FoundAny then begin
                                  FoundAny := True;
                                  NextNode := Node2;
                                end;
                              end;
                              Cells[x,y] := nil;

                            end;

                          end;
                        end;

                      end;
                  end;
              end else if NodeData.Element.ElementType = etGroupRecord then
                if Supports(NodeData.Element, IwbGroupRecord, GroupRecord) then
                  if GroupRecord.GroupType = 1 then begin
                    if Assigned(PersCellNode) then begin
                      PersCellChecked := False;
                      PersCellNode := nil;
                      Cells := nil;
                    end;
                  end;

              if FoundAny then begin
                Node := NextNode;
                Continue;
              end;

              if not (vsVisible in Node.States) and (Node.Parent <> vstNav.RootNode) then begin
                vstNav.DeleteNode(Node)
              end else if Node.ChildCount > 0 then begin
                if
                  (FlattenBlocks or FlattenCellChilds) and
                  Supports(NodeData.Element, IwbGroupRecord, GroupRecord) and
                  (
                    (FlattenBlocks and (GroupRecord.GroupType in [2..5])) or
                    (FlattenCellChilds and (GroupRecord.GroupType in [8..10]))
                  ) then begin

                  vstNav.MoveTo(Node, Node, amInsertBefore, True);
                  vstNav.DeleteNode(Node);

                end else
                  if InheritConflictByParent and (PersCellNode <> Node) then
                    InheritStateFromChildren(Node, NodeData);
              end else if NodeData.Element.Skipped then begin
                vstNav.DeleteNode(Node)
              end else if (FlattenBlocks or FlattenCellChilds) and
                      Supports(NodeData.Element, IwbGroupRecord, GroupRecord) and
                      (
                        (FlattenBlocks and (GroupRecord.GroupType in [2..5])) or
                        (FlattenCellChilds and (GroupRecord.GroupType in [8..10]))
                      ) then
                        vstNav.DeleteNode(Node);
            end else
              vstNav.DeleteNode(Node);

            Node := NextNode;
          end;


          Count2 := 0;
          CountUnfiltered := 0;
          MainRecordCount := 0;

          vstNav.TreeOptions.AutoOptions := vstNav.TreeOptions.AutoOptions - [toAutoFreeOnCollapse];
          Node := vstNav.GetLast(nil);
          while Assigned(Node) do begin
            NextNode := vstNav.GetPrevious(Node);
            NodeData := vstNav.GetNodeData(Node);
            if Assigned(NodeData) and Assigned(NodeData.Element) and (NodeData.Element.ElementType = etFile) then begin
              if MainRecordCount > 0 then begin
                _File := NodeData.Element._File;
                for i := Low(Host.Files) to High(Host.Files) do
                  if Host.Files[i].Equals(_File) then
                    Break;
                FileFiltered[i] := _File.RecordCount - Integer(MainRecordCount);
              end;
              MainRecordCount := 0;
            end;
            if not CheckFilterNode(True) then begin
              if Assigned(NodeData) and Assigned(NodeData.Element) and (NodeData.Element.ElementType = etMainRecord) then
                Inc(MainRecordCount);
              Inc(CountUnfiltered);
            end;
            Node := NextNode;
            Inc(Count2);
            wbCurrentProgress := '[Pass 2] Processed Records: ' + Count2.ToString;
            wbTick;
          end;

          wbCurrentProgress := '[Pass 1] Processed Records: ' + Count.ToString + ', [Pass 2] Processed Records: ' + Count2.ToString + ', Remaining unfiltered nodes: ' + CountUnfiltered.ToString;

          for i := Low(Host.Files) to High(Host.Files) do
            if (FileFiltered[i] > 0) and (FileFiltered[i] < Host.Files[i].RecordCount) then
              wbProgress(Format('[%s] Filtered %.0n of %.0n records',
                [Host.Files[i].FileName, Min(Host.Files[i].RecordCount, FileFiltered[i]) + 0.0, Host.Files[i].RecordCount + 0.0]));

          FilterDone;
        finally
          if not FilterApplied then
            ShowWholeTree;
          vstNav.EndUpdate;
        end;
      end, True);
    end;
  finally
    CheckFilterNode := nil;
    FreeAndNil(FilterRun);
    RecordFilter.Criteria := RecordFilter.Criteria - rcsOneRun;
    vstNav.Visible := True;
  end;
end;

procedure TxeNavFrame.RemoveFilter;
begin
  RequireNoFilterRunning;
  ShowWholeTree;
end;

procedure TxeNavFrame.ShowWholeTree;
begin
  vstNav.BeginUpdate;
  try
    ReInitTree(False, nil);
    vstNav.TreeOptions.AutoOptions := vstNav.TreeOptions.AutoOptions + [toAutoFreeOnCollapse];
  finally
    vstNav.EndUpdate;
  end;
end;

procedure TxeNavFrame.FilterConflicts(aSelectedFiles: Boolean);
begin
  RecordFilter.Clear;
  RecordFilter.Ask(rcConflictThis);
  RecordFilter.ConflictThis := [ctIdenticalToMasterWinsConflict, ctConflictWins, ctConflictLoses];
  RecordFilter.Ask(rcCanConflict, xeVeryQuickShowConflicts);

  FilterNoGameMaster := xeVeryQuickShowConflicts;
  try
    ApplyFilterPreset(aSelectedFiles, True, 'Conflicts');
  finally
    FilterNoGameMaster := False;
  end;
end;

procedure TxeNavFrame.FilterCleaning(aSelectedFiles: Boolean);
begin
  RecordFilter.Clear;

  FilterWithoutViewModes := True;
  try
    ApplyFilterPreset(aSelectedFiles, False, 'Cleaning');
  finally
    FilterWithoutViewModes := False;
  end;
end;

procedure TxeNavFrame.edFileNameFilterKeyPress(Sender: TObject; var Key: Char);
begin
  if CharInSet(Key, [#13, #27]) then
    Key := #0;
end;

end.
