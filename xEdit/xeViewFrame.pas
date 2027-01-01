{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeViewFrame;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.SysUtils,
  System.Types,

  Vcl.Buttons,
  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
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

  xeHost;

type
  TxeViewShows = (vsNothing, vsRecord, vsComparison, vsContainer, vsVersions);

  TxeVersions = record
    Elements : TDynElements;
    Captions : TArray<string>;
    Active   : Integer;
  end;

  IxeVersions = interface
    ['{7C3F6C0B-6D5B-4C0E-9E0B-2F6B8C3D51A4}']
    function GetName: string;
    function Read: TxeVersions;
    property Name: string read GetName;
  end;

  TxeViewPlace = record
    vpOffset   : TPoint;
    vpColumn   : TColumnIndex;
    vpFile     : IwbFile;
    vpHadFocus : Boolean;
    vpRect     : TRect;
  end;

  TxeKeptRows = record
    krWidths   : TArray<Integer>;
    krOffset   : TPoint;
    krColumn   : TColumnIndex;
    krHadFocus : Boolean;
    krRect     : TRect;
    krRecords  : TDynMainRecords;
  end;

  TxeViewFrame = class(TxeFrame)
    vstView: TVirtualEditTree;
    pnlViewTop: TPanel;
    fpnlViewFilter: TFlowPanel;
    bnPinned: TSpeedButton;
    lblViewFilterName: TLabel;
    edViewFilterName: TEdit;
    cobViewFilter: TComboBox;
    lblViewFilterValue: TLabel;
    edViewFilterValue: TEdit;
    fpnlViewFilterKeep: TFlowPanel;
    lblViewFilterKeep: TLabel;
    cbViewFilterKeepChildren: TCheckBox;
    cbViewFilterKeepSiblings: TCheckBox;
    cbViewFilterKeepParentsSiblings: TCheckBox;
    cbViewFilterKeepAll: TCheckBox;
    pnlViewTopLegend: TPanel;
    bnLegend: TSpeedButton;
    tmrUpdateColumnWidths: TTimer;
    tmrPendingSetActive: TTimer;
    tmrViewFilterApply: TTimer;
    procedure vstViewAdvancedHeaderDraw(Sender: TVTHeader; var PaintInfo: THeaderPaintInfo; const Elements: THeaderPaintElements);
    procedure vstViewBeforeCellPaint(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; CellPaintMode: TVTCellPaintMode; const CellRect: TRect; var ContentRect: TRect);
    procedure vstViewBeforeItemErase(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; ItemRect: TRect; var ItemColor: TColor; var EraseAction: TItemEraseAction);
    procedure vstViewCheckHotTrack(Sender: TBaseVirtualTree; HotNode: PVirtualNode; HotColumn: TColumnIndex; var Allow: Boolean);
    procedure vstViewClick(Sender: TObject);
    procedure vstViewCollapsed(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstViewCreateEditor(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; out EditLink: IVTEditLink);
    procedure vstViewDblClick(Sender: TObject);
    procedure vstViewDragAllowed(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure vstViewDragDrop(Sender: TBaseVirtualTree; Source: TObject; DataObject: TVTDragDataObject; Formats: TFormatArray; Shift: TShiftState; Pt: TPoint; var Effect: Integer; Mode: TDropMode);
    procedure vstViewDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
    procedure vstViewDrawText(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var CellRect: TRect; var DefaultDraw: Boolean);
    procedure vstViewEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure vstViewExpanded(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstViewExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode;
      var Allowed: Boolean);
    procedure vstViewFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
    procedure vstViewFocusChanging(Sender: TBaseVirtualTree; OldNode, NewNode: PVirtualNode; OldColumn, NewColumn: TColumnIndex; var Allowed: Boolean);
    procedure vstViewGetEditText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var CellText: string);
    procedure vstViewGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure vstViewHeaderClick(Sender: TVTHeader; const HitInfo: TVTHeaderHitInfo);
    procedure vstViewHeaderDropped(Sender: TVTHeader; SourceColumn, TargetColumn: TColumnIndex; var Handled: Boolean);
    procedure vstViewHeaderMouseDown(Sender: TVTHeader; Button: TMouseButton; Shift: TShiftState; X, Y: TDimension);
    procedure vstViewHeaderMouseMove(Sender: TVTHeader; Shift: TShiftState; X, Y: TDimension);
    procedure vstViewHeaderDrawQueryElements(Sender: TVTHeader; var PaintInfo: THeaderPaintInfo; var Elements: THeaderPaintElements);
    procedure vstViewInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
    procedure vstViewInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure vstViewKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure vstViewKeyPress(Sender: TObject; var Key: Char);
    procedure vstViewMeasureTextWidth(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var Extent: Integer);
    procedure vstViewNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; const NewText: string);
    procedure vstViewPaintText(Sender: TBaseVirtualTree; const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType);
    procedure vstViewResize(Sender: TObject);
    procedure vstViewScroll(Sender: TBaseVirtualTree; DeltaX, DeltaY: TDimension);
    procedure vstViewShortenString(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode;  Column: TColumnIndex; const S: string; TextSpace: Integer; var Result: string; var Done: Boolean);
    procedure edViewFilterChange(Sender: TObject);
    procedure edViewFilterNameKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure fpnlViewFilterResize(Sender: TObject);
    procedure tmrUpdateColumnWidthsTimer(Sender: TObject);
    procedure tmrViewFilterApplyTimer(Sender: TObject);
    procedure tmrPendingSetActiveTimer(Sender: TObject);
    procedure bnLegendClick(Sender: TObject);
    procedure bnPinnedClick(Sender: TObject);
    procedure edViewFilterKeyPress(Sender: TObject; var Key: Char);
{$IFDEF XE_TEST_CONTROL_POINTS}
  public
{$ELSE}
  private
{$ENDIF}
    NodeForViewFocusedElement: PVirtualNode;
    ColumnForViewFocusedElement: Integer;
    ViewHeaderConflictAll: TConflictAll;
    EditFocusedViewElement: Boolean;
    BackHistory: IInterfaceList;
    ForwardHistory: IInterfaceList;
    PendingContainer: IwbDataContainer;
    PendingMainRecords: TDynMainRecords;
    PendingVersions: IxeVersions;
    PendingResetActiveTree: Boolean;
    DelayedExpandView: Boolean;
    RebuildingViewTree: Boolean;
    OverrideViewFocusedNode: PVirtualNode;
  private
    vfNavigation : IxeNavigation;
    ActiveIndex: TColumnIndex;
    ViewRootDatas: TwbDynConflictNodeDatas;
    ViewHeaderDark: Boolean;
    ViewHeaderDarkKnown: Boolean;
    ViewRebuilding: Boolean;
    EditAddedElement: Boolean;
    FocusedColumnOverride: TColumnIndex;
    LastViewColumn: TColumnIndex;
    FoundViewLabelNode: PVirtualNode;
    LockOutPinnedCount: Integer;
    HeaderMenu: TPopupMenu;
    vfFollows: Boolean;
    KeptRows: TxeKeptRows;
    ShownVersions: TxeVersions;
    function KeepRows: TxeKeptRows;
    procedure PostAddMessage(const s: string);
    function ViewOptions: TxeViewOptions;
    function GetHintMode: TVTHintMode;
    procedure SetHintMode(aHintMode: TVTHintMode);
    function DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean;
    procedure ShowAfterDelay;
    function CollectViewContainers: TwbContainerElementRefs;
    function IsViewNodeFiltered(aNode: PVirtualNode): Boolean;
    procedure ApplyViewFilter;
    procedure GoToFound(aForward: Boolean);
    procedure ShowFound(aFound: Boolean);
    procedure LockOutPinned;
    procedure UnLockOutPinned;
    function ViewRow(aNode: PVirtualNode): TwbConflictTreeNode;
    procedure SetViewTree;
    procedure DropPendingView;
    function ViewColumnWidth: Integer;
    function ViewColumnText(aIndex: Integer): string;
    function TextIsHidden(const aElement: IwbElement): Boolean;
    procedure BuildViewColumns;
    procedure BuildView(aShows: TxeViewShows; const aRecord: IwbMainRecord; const aRecords: TDynMainRecords; const aContainer: IwbDataContainer);
    procedure ClearViewTree;
    procedure BuildViewTree;
    procedure ApplyViewVisibility(aNode: PVirtualNode);
    procedure FindViewFocusedNode;
    procedure DoSetActiveContainer(const aContainer: IwbDataContainer);
    function FindColors(const aText: string; out aColors: TArray<TColor>): Boolean;
    function ViewShowsRecords(const aMainRecords: TDynMainRecords): Boolean;
    procedure SetViewFocusedNode(aNode: PVirtualNode);
    function GetViewFocusedNode: PVirtualNode;
    procedure SetViewNodePositionLabel(const aViewLabel: string);
    function ViewCellLink(aNode: PVirtualNode; aColumn: TColumnIndex): IwbElement;
    function GetUniqueLinksTo(const aNodeDatas: PwbConflictNodeDatas; aNodeCount: Integer): TDynMainRecords;
  public
    ActiveRecord: IwbMainRecord;
    ActiveMaster: IwbMainRecord;
    ActiveContainer: IwbDataContainer;
    ActiveVersions: IxeVersions;
    CompareRecords: TDynMainRecords;
    ComparingSiblings: Boolean;
    ViewShows: TxeViewShows;
    ViewTree: TwbConflictTree;
    ViewTreeGeneration: Cardinal;
    ViewFocusedElement: IwbElement;
    RowsDropped: Boolean;

    constructor CreateFor(aOwner: TComponent; const aHost: IxeHost; const aNavigation: IxeNavigation; aFollows: Boolean); reintroduce;
    destructor Destroy; override;
    procedure CloseDown;
    procedure DropRows;
    function ShortCaption: string;

    procedure TakeLook(aOther: TxeViewFrame);
    procedure TakeHeight(aHeight: Integer; aScaleNodes: Boolean);
    procedure TakeColors(aTreeLines: TColor);
    procedure TakeFont(aFont: TFont);
    procedure StyleChanged;
    procedure ShiftChanged(aDown: Boolean);
    procedure TakeMenus(aRowMenu, aHeaderMenu: TPopupMenu);
    procedure RepaintNow;
    procedure ScrollToFocus;
    procedure ShowInLegend;
    procedure ExpandWhenDue;
    procedure TakeTurn;
    procedure ShowPendingNow;

    function KeepPlace: TxeViewPlace;
    procedure GoToPlace(const aPlace: TxeViewPlace);
    function IsEditing: Boolean;
    function EndEdit: Boolean;

    function CanGoBack: Boolean;
    function CanGoForward: Boolean;
    procedure GoBack;
    procedure GoForward;
    procedure DropForward;
    procedure CompareInHistory(const aRecords: TDynMainRecords);

    function PopupRecord: IwbMainRecord;
    function PlanRowCopy: TwbRowCopyPlan;
    function RowLinks: TDynMainRecords;
    procedure CheckViewForChange;
    function ViewRefreshDue: Boolean;
    procedure ExpandView;
    function GetAddElement(out TargetNode: PVirtualNode; out TargetIndex: Integer; out TargetElement: IwbElement; out aAlignedMemoryIndex: Integer): Boolean;
    function GetTargetElement(Target: TBaseVirtualTree; var TargetNode: PVirtualNode; TargetColumn: Integer; out TargetIndex: Integer; out TargetElement: IwbElement; out aAlignedMemoryIndex: Integer): Boolean;
    function IsPinned: Boolean;
    procedure JumpTo(aInterface: IInterface; aBackward: Boolean);
    procedure Follow(const aElement: IwbElement);
    function GetFocusedViewElementSafely(aOfValue: Boolean = False): IwbElement;
    function PerformDrop(TargetTree: TBaseVirtualTree; TargetNode: PVirtualNode; TargetColumn: Integer; const SourceElement: IwbElement): Boolean; overload;
    function PerformDrop(const TargetElement: IwbElement; TargetIndex, AlignedMemoryIndex: Integer; TargetCell: TwbConflictNodeData; const SourceElement: IwbElement): Boolean; overload;
    procedure PostResetActiveTree;
    function ViewCells(aNode: PVirtualNode): PwbConflictNodeDatas;
    procedure ApplyViewHeaderColor;
    function ViewHeaderIsDark: Boolean;
    function ViewHeaderCaptionColor(aConflictThis: TConflictThis): TColor;
    procedure ResetActiveTree;
    procedure DoSetActiveRecord(const aMainRecord: IwbMainRecord; aForce: Boolean = False); overload;
    procedure DoSetActiveRecord(const aMainRecords: TDynMainRecords); overload;
    procedure SetActiveContainer(const aContainer: IwbDataContainer);
    procedure DoSetActiveVersions(const aVersions: IxeVersions);
    procedure SetActiveVersions(const aVersions: IxeVersions);
    procedure SetActiveRecord(const aMainRecord: IwbMainRecord); overload;
    procedure SetActiveRecord(const aMainRecords: TDynMainRecords); overload;
    function GetViewNodePositionLabel(aNode: PVirtualNode = nil): string;
    procedure UpdateColumnWidths;
    procedure AddAtFocus(aTemplate: Integer);
    procedure CompareReferencedRow;
    procedure CopyToSelectedRecords;
    procedure MoveElementDown;
    procedure MoveElementUp;
    procedure EditElement;
    procedure SetElementToDefault;
    procedure NextMember;
    procedure PreviousMember;
    procedure RemoveElement;
    procedure ClearElement;
    procedure RemoveFromSelectedRecords;
    procedure SortRecords;
{$IFDEF XE_TEST_CONTROL_POINTS}
    procedure TestRemember(const aMainRecord: IwbMainRecord);
    class function TestCanShow(const aList: IInterfaceList): Integer; static;
{$ENDIF}
    property ActiveRecords: TwbDynConflictNodeDatas read ViewRootDatas;
    property HintMode: TVTHintMode read GetHintMode write SetHintMode;
    property vstViewFocusedNode: PVirtualNode read GetViewFocusedNode write SetViewFocusedNode;
  end;

implementation

{$R *.dfm}

uses
  System.Diagnostics,
  System.Math,
  System.StrUtils,
  System.UITypes,

  Vcl.ClipBrd,
  Vcl.Dialogs,
  Vcl.Themes,

  wbHelpers,

  xeFileSelectForm,
  xeInit,
  xeLegendForm,
  xeLocalizationForm,
  xeViewElementsForm;

type
  IHistoryEntry = interface
    ['{C15C6B99-F25D-4CF3-8E60-ED26A42D6BFB}']
    function CanShow: Boolean;
    procedure Show;
  end;

  THistoryPlace = record
    hpOffset   : TPoint;
    hpHadFocus : Boolean;
    hpRect     : TRect;
    hpColumn   : TColumnIndex;
    hpWidths   : TArray<Integer>;
    procedure Keep(aView: TxeViewFrame);
    procedure Restore(aView: TxeViewFrame);
  end;

  THistoryEntry = class(TInterfacedObject, IHistoryEntry)
  protected
    heView: TxeViewFrame;
    procedure DoShow; virtual; abstract;
    {--- IHistoryEntry ---}
    function CanShow: Boolean; virtual;
    procedure Show;
  public
    constructor Create(aView: TxeViewFrame);
  end;

  TTabHistoryEntry = class(THistoryEntry)
  private
    tiPage: TObject;
  protected
    procedure DoShow; override; final;
  public
    constructor Create(aView: TxeViewFrame; aPage: TObject);
  end;

  TCompareRecordsHistoryEntry = class(THistoryEntry)
  private
    crRecords: TDynMainRecords;
  protected
    function CanShow: Boolean; override; final;
    procedure DoShow; override;
  public
    constructor Create(aView: TxeViewFrame; const aCompareRecords: TDynMainRecords);
  end;

  TCompareRecordsPosHistoryEntry = class(TCompareRecordsHistoryEntry)
  private
    crpPlace: THistoryPlace;
  protected
    procedure DoShow; override; final;
  public
    constructor Create(aView: TxeViewFrame; const aCompareRecords: TDynMainRecords);
  end;

  TMainRecordHistoryEntry = class(THistoryEntry)
  private
    mrRecord: IwbMainRecord;
  protected
    function Page: TxePage; virtual;
    function CanShow: Boolean; override; final;
    procedure DoShow; override;
  public
    constructor Create(aView: TxeViewFrame; const aMainRecord: IwbMainRecord);
  end;

  TMainRecordElementHistoryEntry = class(TMainRecordHistoryEntry)
  private
    mreElement: IwbElement;
  protected
    procedure DoShow; override; final;
  public
    constructor Create(aView: TxeViewFrame; const aMainRecord: IwbMainRecord; const aElement: IwbElement);
  end;

  TMainRecordRefByHistoryEntry = class(TMainRecordHistoryEntry)
  protected
    function Page: TxePage; override; final;
  end;

  TMainRecordPosHistoryEntry = class(TMainRecordHistoryEntry)
  private
    mrpPlace: THistoryPlace;
  protected
    procedure DoShow; override; final;
  public
    constructor Create(aView: TxeViewFrame; const aMainRecord: IwbMainRecord);
  end;

function RecordsInFiles(const aRecords: TDynMainRecords): TDynMainRecords;
begin
  Result := nil;
  for var lRecord in aRecords do
    if Assigned(lRecord) and Assigned(lRecord._File) then
      Result := Result + [lRecord];
end;

{ TxeViewFrame }

constructor TxeViewFrame.CreateFor(aOwner: TComponent; const aHost: IxeHost; const aNavigation: IxeNavigation; aFollows: Boolean);
begin
  vfNavigation := aNavigation;
  vfFollows := aFollows;
  FocusedColumnOverride := -1;
  inherited CreateFor(aOwner, aHost);
  bnPinned.Visible := aFollows;
  vstView.DragImageKind := diDragColumnOnly;
  vstView.LineMode := lmSeparateTopNodes;
  vstView.TreeOptions.PaintOptions := vstView.TreeOptions.PaintOptions + [toAdvHotTrack];
  vstView.OnGetEditText := vstViewGetEditText;
  vstView.OnCheckHotTrack := vstViewCheckHotTrack;
  vstView.OnHeaderDropped := vstViewHeaderDropped;
  vstView.OnDrawText := vstViewDrawText;
  vstView.OnMeasureTextWidth := vstViewMeasureTextWidth;
  vstView.OnShortenString := vstViewShortenString;
end;

destructor TxeViewFrame.Destroy;
begin
  inherited;
  ClearViewTree;
end;

procedure TxeViewFrame.CloseDown;
begin
  BackHistory := nil;
  ForwardHistory := nil;
  tmrPendingSetActive.OnTimer := nil;
  tmrUpdateColumnWidths.OnTimer := nil;
  tmrViewFilterApply.OnTimer := nil;
  DoSetActiveRecord(nil);
end;

function TxeViewFrame.ShortCaption: string;
const
  cLongest = 32;
begin
  Result := 'View';
  var lRecord := ActiveRecord;
  if ViewShows = vsComparison then
    lRecord := CompareRecords[0]
  else if ViewShows <> vsRecord then
    Exit;
  Result := lRecord.EditorID;
  if Result = '' then
    Result := lRecord.ShortName;
  Result := ShortenText(Result, cLongest);
  if ViewShows = vsComparison then
    Result := Format('%s +%d', [Result, Pred(Length(CompareRecords))]);
end;

procedure TxeViewFrame.TakeLook(aOther: TxeViewFrame);
begin
  TakeScale(aOther);
  var lTree := aOther.vstView;
  vstView.Font := lTree.Font;
  vstView.Indent := lTree.Indent;
  vstView.Margin := lTree.Margin;
  vstView.TextMargin := lTree.TextMargin;
  vstView.Colors.TreeLineColor := lTree.Colors.TreeLineColor;
  vstView.HintMode := lTree.HintMode;
  TakeHeight(lTree.DefaultNodeHeight, False);
  vstView.Header.Height := lTree.Header.Height;
  vstView.Header.Options := lTree.Header.Options;
  bnLegend.Down := aOther.bnLegend.Down;
end;

procedure TxeViewFrame.TakeHeight(aHeight: Integer; aScaleNodes: Boolean);
begin
  TakeTreeHeight(vstView, aHeight, aScaleNodes);
end;

procedure TxeViewFrame.TakeColors(aTreeLines: TColor);
begin
  vstView.Colors.TreeLineColor := aTreeLines;
end;

procedure TxeViewFrame.TakeFont(aFont: TFont);
begin
  vstView.Font := aFont;
end;

procedure TxeViewFrame.StyleChanged;
begin
  ViewHeaderDarkKnown := False;
end;

procedure TxeViewFrame.ShiftChanged(aDown: Boolean);
begin
  if aDown then
    vstView.Header.Options := vstView.Header.Options + [hoAutoSpring]
  else
    vstView.Header.Options := vstView.Header.Options - [hoAutoSpring];
end;

procedure TxeViewFrame.TakeTurn;
begin
  if PendingResetActiveTree and (not RowsDropped or (xeContext.LoaderDone and Host.IsInFront(Self))) then
    ResetActiveTree;
  ExpandWhenDue;
end;

function TxeViewFrame.KeepRows: TxeKeptRows;
begin
  var lColumns := vstView.Header.Columns;
  SetLength(Result.krWidths, lColumns.Count);
  for var i := Low(Result.krWidths) to High(Result.krWidths) do
    Result.krWidths[i] := lColumns[i].Width;
  Result.krOffset := vstView.OffsetXY;
  Result.krColumn := vstView.FocusedColumn;
  Result.krHadFocus := Assigned(vstViewFocusedNode);
  if Result.krHadFocus then
    Result.krRect := vstView.GetDisplayRect(vstViewFocusedNode, Result.krColumn, False);
  if ViewShows = vsComparison then begin
    Result.krRecords := Copy(CompareRecords);
    Exit;
  end;
  Result.krRecords := nil;
  for var lData in ActiveRecords do begin
    var lRecord: IwbMainRecord;
    if Supports(lData.Element, IwbMainRecord, lRecord) then
      Result.krRecords := Result.krRecords + [lRecord];
  end;
end;

procedure TxeViewFrame.DropRows;
begin
  if RowsDropped or not Assigned(ViewTree) or (ViewShows = vsVersions) then
    Exit;
  KeptRows := KeepRows;
  RowsDropped := True;
  OverrideViewFocusedNode := nil;
  FoundViewLabelNode := nil;
  vstView.BeginUpdate;
  try
    vstView.Clear;
    ClearViewTree;
  finally
    vstView.EndUpdate;
  end;
  PostResetActiveTree;
end;

procedure TxeViewFrame.ShowPendingNow;
begin
  if tmrPendingSetActive.Enabled then
    tmrPendingSetActiveTimer(tmrPendingSetActive);
end;

procedure TxeViewFrame.PostAddMessage(const s: string);
begin
  Host.PostAddMessage(s);
end;

function TxeViewFrame.ViewOptions: TxeViewOptions;
begin
  Result := Host.ViewOptions;
end;

function TxeViewFrame.GetHintMode: TVTHintMode;
begin
  Result := vstView.HintMode;
end;

procedure TxeViewFrame.SetHintMode(aHintMode: TVTHintMode);
begin
  vstView.HintMode := aHintMode;
end;

function TxeViewFrame.IsEditing: Boolean;
begin
  Result := vstView.IsEditing;
end;

function TxeViewFrame.EndEdit: Boolean;
begin
  Result := not vstView.IsEditing or vstView.EndEditNode;
end;

procedure TxeViewFrame.bnLegendClick(Sender: TObject);
begin
  Host.ShowLegend(bnLegend.Down);
end;

procedure TxeViewFrame.bnPinnedClick(Sender: TObject);
begin
  if IsPinned then
    DropPendingView
  else
    vfNavigation.ShowSelection;
end;

procedure TxeViewFrame.edViewFilterKeyPress(Sender: TObject; var Key: Char);
begin
  if CharInSet(Key, [#13, #27]) then
    Key := #0;
end;

procedure TxeViewFrame.ShowAfterDelay;
begin
  tmrPendingSetActive.Enabled := False;
  tmrPendingSetActive.Interval := ViewOptions.ShowDelay;
  tmrPendingSetActive.Enabled := True;
end;

function TxeViewFrame.DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean;
begin
  if aSource <> vstView then
    Exit(vfNavigation.DraggedElement(aSource, aElement));

  aElement := nil;
  if (Length(vstView.DragSelection) = 1) and (vstView.DragColumn > 0) and (Pred(vstView.DragColumn) <= High(ActiveRecords)) then begin
    var lCells := ViewCells(vstView.DragSelection[0]);
    if Assigned(lCells) then
      aElement := lCells[Pred(vstView.DragColumn)].Element;
  end;
  Result := Assigned(aElement);
end;

function TxeViewFrame.KeepPlace: TxeViewPlace;
begin
  FoundViewLabelNode := nil;
  Result.vpOffset := vstView.OffsetXY;
  Result.vpColumn := vstView.FocusedColumn;
  Result.vpFile := nil;
  if InRange(Pred(Result.vpColumn), Low(ActiveRecords), High(ActiveRecords)) and Assigned(ActiveRecords[Pred(Result.vpColumn)].Element) then
    Result.vpFile := ActiveRecords[Pred(Result.vpColumn)].Element._File;
  var lNode := vstViewFocusedNode;
  Result.vpHadFocus := Assigned(lNode);
  if Result.vpHadFocus then
    Result.vpRect := vstView.GetDisplayRect(lNode, Result.vpColumn, False);
end;

procedure TxeViewFrame.GoToPlace(const aPlace: TxeViewPlace);

  function ColumnOf(const aFile: IwbFile): Integer;
  begin
    for var i := Low(ActiveRecords) to High(ActiveRecords) do
      if Assigned(ActiveRecords[i].Element) and aFile.Equals(ActiveRecords[i].Element._File) then
        Exit(Succ(i));
    if aFile.LoadOrder >= 0 then
      for var i := Low(ActiveRecords) to High(ActiveRecords) do
        if Assigned(ActiveRecords[i].Element) then begin
          var lFile := ActiveRecords[i].Element._File;
          if Assigned(lFile) and (lFile.LoadOrder >= aFile.LoadOrder) then
            Exit(Succ(i));
        end;
    for var i := High(ActiveRecords) downto Low(ActiveRecords) do
      if Assigned(ActiveRecords[i].Element) then
        Exit(Succ(i));
    Result := NoColumn;
  end;

begin
  ShowPendingNow;
  vstView.UpdateScrollBars(False);
  if (ViewOptions.StickTo = '*') or not Assigned(FoundViewLabelNode) then begin
    if ViewOptions.StickTo = '' then
      vstView.OffsetXY := aPlace.vpOffset;
    if aPlace.vpHadFocus then begin
      var lNode := vstView.GetNodeAt(aPlace.vpRect.Left + 2, aPlace.vpRect.Top + 2);
      if Assigned(lNode) then
        vstViewFocusedNode := lNode;
    end;
  end else
    vstViewFocusedNode := FoundViewLabelNode;

  var lColumn: Integer := Min(Max(1, aPlace.vpColumn), Pred(vstView.Header.Columns.Count));
  if (ViewShows = vsVersions) and not IsPinned then
    lColumn := Succ(ActiveIndex)
  else if Assigned(aPlace.vpFile) then begin
    var lFound := ColumnOf(aPlace.vpFile);
    if lFound > NoColumn then
      lColumn := lFound;
  end;
  vstView.FocusedColumn := lColumn;

  if (ViewOptions.StickTo = '') and not Assigned(FoundViewLabelNode) then
    vstView.OffsetXY := aPlace.vpOffset;
end;

function CanShowAny(const aList: IInterfaceList): Boolean;
begin
  if Assigned(aList) then
    for var i := Pred(aList.Count) downto 0 do
      if (aList[i] as IHistoryEntry).CanShow then
        Exit(True);
  Result := False;
end;

function TakeLast(const aList: IInterfaceList): IInterface;
begin
  if Assigned(aList) then
    while aList.Count > 0 do begin
      Result := aList.Last;
      aList.Delete(Pred(aList.Count));
      if (Result as IHistoryEntry).CanShow then
        Exit;
    end;
  Result := nil;
end;

function TxeViewFrame.CanGoBack: Boolean;
begin
  Result := CanShowAny(BackHistory);
end;

function TxeViewFrame.CanGoForward: Boolean;
begin
  Result := CanShowAny(ForwardHistory);
end;

procedure TxeViewFrame.GoBack;
begin
  var lEntry := TakeLast(BackHistory);
  if Assigned(lEntry) then
    JumpTo(lEntry, True);
end;

procedure TxeViewFrame.GoForward;
begin
  var lEntry := TakeLast(ForwardHistory);
  if Assigned(lEntry) then
    JumpTo(lEntry, False);
end;

procedure TxeViewFrame.DropForward;
begin
  ForwardHistory := nil;
end;

procedure TxeViewFrame.CompareInHistory(const aRecords: TDynMainRecords);
begin
  JumpTo(TCompareRecordsHistoryEntry.Create(Self, aRecords), False);
end;

function TxeViewFrame.PopupRecord: IwbMainRecord;
begin
  var lColumn := Pred(vstView.Header.Columns.PopupIndex);
  if not InRange(lColumn, Low(ActiveRecords), High(ActiveRecords)) or not Supports(ActiveRecords[lColumn].Element, IwbMainRecord, Result) then
    Result := nil;
end;

procedure TxeViewFrame.TakeMenus(aRowMenu, aHeaderMenu: TPopupMenu);
begin
  vstView.PopupMenu := aRowMenu;
  vstView.Header.PopupMenu := aHeaderMenu;
  HeaderMenu := aHeaderMenu;
end;

procedure TxeViewFrame.RepaintNow;
begin
  vstView.Repaint;
end;

procedure TxeViewFrame.ScrollToFocus;
begin
  if vstView.FocusedColumn > NoColumn then
    vstView.ScrollIntoView(vstView.FocusedColumn, False);
end;

procedure TxeViewFrame.ExpandWhenDue;
begin
  if DelayedExpandView then
    ExpandView;
end;

function TxeViewFrame.PlanRowCopy: TwbRowCopyPlan;
begin
  Result := Default(TwbRowCopyPlan);
  if Assigned(ViewTree) and InRange(Pred(vstView.FocusedColumn), Low(ActiveRecords), High(ActiveRecords)) then
    Result := ViewTree.PlanRowCopy(Pred(vstView.FocusedColumn));
end;

function TxeViewFrame.RowLinks: TDynMainRecords;
begin
  var lCells := ViewCells(vstViewFocusedNode);
  if Assigned(lCells) then
    Result := GetUniqueLinksTo(lCells, Length(ActiveRecords))
  else
    Result := nil;
end;

{$IFDEF XE_TEST_CONTROL_POINTS}
procedure TxeViewFrame.TestRemember(const aMainRecord: IwbMainRecord);
begin
  if not Assigned(BackHistory) then
    BackHistory := TInterfaceList.Create;
  BackHistory.Add(TMainRecordPosHistoryEntry.Create(Self, aMainRecord));
end;

class function TxeViewFrame.TestCanShow(const aList: IInterfaceList): Integer;
begin
  Result := 0;
  if Assigned(aList) then
    for var i := 0 to Pred(aList.Count) do
      if (aList[i] as IHistoryEntry).CanShow then
        Inc(Result);
end;
{$ENDIF}

function Displayable(const aSignature: TwbSignature): String;
var
  Sig : TwbSignature;
  i   : Integer;
begin
  Sig := aSignature;
  for i := Low(Sig) to High(Sig) do
    if Ord(Sig[i]) < 32 then
      Sig[i] := AnsiChar( Ord('a') + Ord(Sig[i]) );

  Result := Sig;
end;

function CompareViewRow(List: TStringList; Index1, Index2: Integer): Integer;
var
  SortKey1, SortKey2          : string;
  Order1, Order2              : Integer;
begin
  SortKey1 := List[Index1];
  SortKey2 := List[Index2];

  if SortKey1 = '' then begin
    if SortKey2 = '' then begin
      Result := 0;
    end
    else begin
      Result := 1;
    end;
  end
  else begin
    if SortKey2 = '' then begin
      Result := -1;
    end
    else begin
      Result := CompareStr(SortKey1, SortKey2);
    end;
  end;

  if Result = 0 then begin
    Order1 := Integer(List.Objects[Index1]);
    Order2 := Integer(List.Objects[Index2]);
    Result := CmpI32(Order1, Order2);
  end;
end;

procedure TxeViewFrame.vstViewAdvancedHeaderDraw(Sender: TVTHeader; var PaintInfo: THeaderPaintInfo; const Elements: THeaderPaintElements);
var
  lCanvas : TCanvas;
begin
  if (hpeText in Elements) and Assigned(PaintInfo.Column) and (PaintInfo.Column.Index > 0) and
    (PaintInfo.Column.Index <= Length(ActiveRecords)) then begin
    lCanvas := PaintInfo.TargetCanvas;
    lCanvas.Refresh;
    var lRect := PaintInfo.TextRectangle;
    var lText := PaintInfo.Column.Text;
    lCanvas.Font.Color := ViewHeaderCaptionColor(ActiveRecords[Pred(PaintInfo.Column.Index)].ConflictThis);
    lCanvas.Brush.Style := bsClear;
    lCanvas.TextRect(lRect, lText, [tfLeft, tfTop, tfNoPrefix, tfEndEllipsis, tfSingleLine]);
  end;
end;

procedure TxeViewFrame.vstViewBeforeCellPaint(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; CellPaintMode: TVTCellPaintMode; const CellRect: TRect; var ContentRect: TRect);
var
  NodeDatas                   : PwbConflictNodeDatas;
  Factor                      : Double;
begin
  NodeDatas := ViewCells(Node);
  Dec(Column);
  if Column > High(ActiveRecords) then
    Column := High(ActiveRecords);
  if Column >= 0 then begin
    if not Assigned(NodeDatas[Column].Element) or (Column = ActiveIndex) then begin

      Factor := 0.85;

      if not Assigned(NodeDatas[Column].Element) then
        Factor := Factor + 0.08;

      if Column = ActiveIndex then begin
        Factor := Factor - 0.04;
        if not Assigned(NodeDatas[Column].Element) then
          Factor := Factor + 0.015;
      end;

      if NodeDatas[Column].ConflictAll >= caNoConflict then
        TargetCanvas.Brush.Color := wbLighter(ConflictAllToColor(NodeDatas[Column].ConflictAll), Factor)
      else
        Exit;

      TargetCanvas.FillRect(CellRect);

    end;
  end;
end;

procedure TxeViewFrame.vstViewBeforeItemErase(Sender: TBaseVirtualTree;
  TargetCanvas: TCanvas; Node: PVirtualNode; ItemRect: TRect;
  var ItemColor: TColor; var EraseAction: TItemEraseAction);
var
  NodeDatas                   : PwbConflictNodeDatas;
begin
  NodeDatas := ViewCells(Node);
  if NodeDatas[0].ConflictAll >= caNoConflict then
    ItemColor := wbLighter(ConflictAllToColor(NodeDatas[0].ConflictAll), 0.85)
  else
    Exit;

  EraseAction := eaColor;
end;

procedure TxeViewFrame.vstViewCheckHotTrack(Sender: TBaseVirtualTree;
  HotNode: PVirtualNode; HotColumn: TColumnIndex; var Allow: Boolean);
begin
  Allow := (GetKeyState(VK_CONTROL) < 0) and Assigned(ViewCellLink(HotNode, HotColumn));
end;

procedure TxeViewFrame.vstViewClick(Sender: TObject);
begin
  if (GetKeyState(VK_CONTROL) >= 0) or not vstView.HotTrack then
    Exit;

  var lLinksTo := ViewCellLink(vstView.HotNode, vstView.HotColumn);
  if Assigned(lLinksTo) then
    Follow(lLinksTo);
end;

procedure TxeViewFrame.vstViewCollapsed(Sender: TBaseVirtualTree; Node: PVirtualNode);
var
  NodeDatas                   : PwbConflictNodeDatas;
  i                           : Integer;
  Shift                       : Boolean;
begin
  if RebuildingViewTree then
    Exit;

  Shift := GetKeyState(VK_CONTROL) < 0;

  NodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;
  for i := Low(ActiveRecords) to High(ActiveRecords) do
    if Assigned(NodeDatas[i].Container) then begin
      if Shift and Assigned(NodeDatas[i].Container.Def) then begin
        NodeDatas[i].Container.Def.Collapsed := True;
        NodeDatas[i].Container.Collapsed := tbUnknown;
        DelayedExpandView := True;
        Host.AskForTurn;
      end else begin
        NodeDatas[i].Container.Collapsed := tbTrue;
        UpdateColumnWidths;
      end;
    end;
end;

procedure TxeViewFrame.vstViewCreateEditor(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; out EditLink: IVTEditLink);
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  if Column < 1 then
    Exit;
  if GetKeyState(VK_SHIFT) < 0 then
    Exit;

  Dec(Column);

  if (Column < Low(ActiveRecords)) or (Column > High(ActiveRecords)) then
    Exit;

  NodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;

  Element := wbConflictEditElement(NodeDatas[Column]);
  if not Assigned(Element) then
    Exit;

  Host.Cells.CreateEditor(Element, EditLink);
end;

procedure TxeViewFrame.vstViewDblClick(Sender: TObject);
begin
  Host.UserActed;

  if (vstView.FocusedColumn = 0) then begin
    if ComparingSiblings then
      SortRecords
    else begin
      vstView.ToggleNode(vstViewFocusedNode);
      ExpandWhenDue;
    end;
    Exit;
  end;

  var NodeDatas : PwbConflictNodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin

    var ViewFocusedElement: IwbElement;
    if vstView.FocusedColumn > 0 then
      ViewFocusedElement := wbConflictEditElement(NodeDatas[Pred(vstView.FocusedColumn)])
    else
      ViewFocusedElement := nil;

    EditFocusedViewElement := False;
    var Element := ViewFocusedElement;
    if not Assigned(Element) then
      for var I := Low(ActiveRecords) to High(ActiveRecords) do begin
        Element := NodeDatas[i].Element;
        if Assigned(Element) then
          Break;
      end;

    if Assigned(Element) then begin
      var Def := Element.ResolvedValueDef;

      if Assigned(ViewFocusedElement) and Assigned(Def) and ViewFocusedElement.IsEditable then
        if Def.DefType in [dtInteger, dtFlag, dtFloat, dtGuid] then begin
          vstView.EditNode(vstViewFocusedNode, vstView.FocusedColumn);
          Exit;
        end;
    end;

    with TfrmViewElements.Create(Self) do begin
      Caption := vstView.Path(vstViewFocusedNode, 0,{ ttNormal,} '\');
      Settings := Host.Settings;

      if Assigned(ActiveMaster) then
        Caption := ActiveMaster.Name + '\' + Caption
      else if Assigned(ActiveVersions) then
        Caption := ActiveVersions.Name + '\' + Caption;

      for var I := Low(ActiveRecords) to High(ActiveRecords) do begin
        var lNodeElement := wbConflictEditElement(NodeDatas[i]);
        if Assigned(lNodeElement) then
          AddElement(lNodeElement, vstView.FocusedColumn = Succ(i), lNodeElement.IsEditable and Host.TranslationAllows(lNodeElement), ViewColumnText(i));
      end;

      ShowModal;
    end;
  end;
end;

procedure TxeViewFrame.vstViewDragAllowed(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
var
  NodeDatas                   : PwbConflictNodeDatas;
begin
  Allowed := False;
  if not xeContext.Settings.EditAllowed or (ViewShows = vsVersions) then
    Exit;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  NodeDatas := ViewCells(Node);
  Allowed := Assigned(NodeDatas[Column].Element);
end;

procedure TxeViewFrame.vstViewDragDrop(Sender: TBaseVirtualTree; Source: TObject;
  DataObject: TVTDragDataObject; Formats: TFormatArray; Shift: TShiftState;
  Pt: TPoint; var Effect: Integer; Mode: TDropMode);
var
  SourceElement               : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  Host.UserActed;

  if DraggedElement(Source, SourceElement) and PerformDrop(Sender, Sender.DropTargetNode, Sender.DropTargetColumn, SourceElement) then begin
    PostResetActiveTree;
  end;
end;

procedure TxeViewFrame.vstViewDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
var
  TargetNode                  : PVirtualNode;
  TargetColumn                : Integer;
  TargetIndex                 : Integer;
  TargetElement               : IwbElement;
  AlignedMemoryIndex          : Integer;
  SourceElement               : IwbElement;
begin
  Accept := False;

  if not xeContext.Settings.EditAllowed then
    Exit;

  TargetNode := Sender.DropTargetNode;
  TargetColumn := Sender.DropTargetColumn;

  if not DraggedElement(Source, SourceElement) or not GetTargetElement(Sender, TargetNode, TargetColumn, TargetIndex, TargetElement, AlignedMemoryIndex) then
    Exit;
  wbConflictSettleAssign(TargetIndex, TargetElement, SourceElement);

  Accept := (TargetElement <> SourceElement) and
    TargetElement.CanAssign(TargetIndex, SourceElement, True) and
    Host.TranslationAllowsDrop(TargetElement, TargetIndex, SourceElement);
end;

function TxeViewFrame.FindColors(const aText: string; out aColors: TArray<TColor>): Boolean;
begin
  Result := (ViewShows <> vsVersions) and Host.Cells.FindColors(aText, aColors);
end;

procedure TxeViewFrame.vstViewDrawText(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var CellRect: TRect; var DefaultDraw: Boolean);
var
  Colors : TArray<TColor>;
begin
  Dec(Column);
  if InRange(Column, Low(ActiveRecords), High(ActiveRecords)) then begin
    if FindColors(Text, Colors) then begin
      if wbDontDrawColorText then
        DefaultDraw := False;

      var OldBrushColor := TargetCanvas.Brush.Color;
      try
        var r := CellRect;
        var Width := Min(CellRect.Width div Length(Colors), Node.NodeHeight);
        r.Width := Width;
        InflateRect(r, 0, -vstView.TextMargin);
        for var i := Low(Colors) to High(Colors) do begin
          if r.Right > CellRect.Right then
            r.Right := CellRect.Right;
          TargetCanvas.Brush.Color := Colors[i];
          TargetCanvas.FillRect(r);
          Inc(CellRect.Left, Width);
          OffsetRect(r, Width, 0);
          if r.Left >= CellRect.Right then begin
            DefaultDraw := False;
            Break;
          end;
        end;
      finally
        TargetCanvas.Brush.Color := OldBrushColor;
      end;
      Inc(CellRect.Left, vstView.TextMargin);

      if TargetCanvas.TextFlags and ETO_OPAQUE = 0 then
        SetBkMode(TargetCanvas.Handle, TRANSPARENT)
      else
        SetBkMode(TargetCanvas.Handle, OPAQUE);
    end;

    if DefaultDraw then begin
      var NodeDatas : PwbConflictNodeDatas := ViewCells(Node);
      with NodeDatas[Column] do
        if Assigned(Element) and TextIsHidden(Element) then
          DefaultDraw := False;
    end;
  end;
end;

procedure TxeViewFrame.vstViewEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
begin
  Allowed := False;

  if not xeContext.Settings.EditAllowed then
    Exit;
  if ViewShows = vsVersions then
    Exit;

  if Column < 1 then
    Exit;
  var lColumn := Pred(Column);

  if lColumn > High(ActiveRecords) then
    Exit;

  var NodeDatas: PwbConflictNodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;

  var Element := wbConflictEditElement(NodeDatas[lColumn]);

  if not Assigned(Element) then begin
    if not EditFocusedViewElement then begin
      OverrideViewFocusedNode := Node;
      EditAddedElement := True;
      try
        Host.RunViewCommand(Self, vcAdd, False);
      finally
        EditAddedElement := False;
        OverrideViewFocusedNode := nil;
      end;
    end;
    Exit;
  end;

  var lGeneration := ViewTreeGeneration;
  if Element.IsEditable and Host.TranslationAllows(Element) then begin
    Allowed := Host.EditWarn and (ViewTreeGeneration = lGeneration);
  end else begin
    for var lChildNode in vstView.ChildNodes(Node) do begin
      var lAllowed := False;
      vstViewEditing(Sender, lChildNode, Column, lAllowed);
      if ViewTreeGeneration <> lGeneration then
        Exit;
      if EditFocusedViewElement then
        Exit;
      if lAllowed then begin
        NodeDatas := ViewCells(lChildNode);
        if not Assigned(NodeDatas) then
          Exit;

        Element := wbConflictEditElement(NodeDatas[lColumn]);
        if not Assigned(Element) then
          Continue;

        var lDef := Element.Def;
        if not Assigned(lDef) then
          Continue;

        if dfSkipImplicitEdit in lDef.DefFlags then
          Continue;

        ViewFocusedElement := Element;
        EditFocusedViewElement := True;
        PostResetActiveTree;

        Exit;
      end;
    end;

    if not EditFocusedViewElement then begin
      OverrideViewFocusedNode := Node;
      EditAddedElement := True;
      try
        Host.RunViewCommand(Self, vcAdd, False);
      finally
        EditAddedElement := False;
        OverrideViewFocusedNode := nil;
      end;
    end;
  end;
end;

procedure TxeViewFrame.vstViewExpanded(Sender: TBaseVirtualTree; Node: PVirtualNode);
var
  NodeDatas                   : PwbConflictNodeDatas;
  i                           : Integer;
  Shift                       : Boolean;
begin
  if RebuildingViewTree then
    Exit;

  Shift := GetKeyState(VK_CONTROL) < 0;

  NodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;
  for i := Low(ActiveRecords) to High(ActiveRecords) do
    if Assigned(NodeDatas[i].Container) then begin
      if Shift and Assigned(NodeDatas[i].Container.Def) then begin
        NodeDatas[i].Container.Def.Collapsed := False;
        NodeDatas[i].Container.Collapsed := tbUnknown;
        DelayedExpandView := True;
        Host.AskForTurn;
      end else begin
        NodeDatas[i].Container.Collapsed := tbFalse;
        UpdateColumnWidths;
      end;
    end;
end;

procedure TxeViewFrame.vstViewExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode; var Allowed: Boolean);
begin
   if (GetKeyState(VK_MENU) < 0) then
    Sender.FullExpand(Node);
end;

procedure TxeViewFrame.vstViewFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
begin
  if Column <> LastViewColumn then begin
    if ComparingSiblings then
      vstView.Invalidate
    else
      vstView.InvalidateColumn(0);

    LastViewColumn := Column;
  end;

  ShowInLegend;
end;

procedure TxeViewFrame.ShowInLegend;
begin
  var lColumn := Pred(vstView.FocusedColumn);
  if not Assigned(frmLegend) or not InRange(lColumn, Low(ActiveRecords), High(ActiveRecords)) then
    Exit;

  var lCells := ViewCells(vstView.FocusedNode);
  if not Assigned(lCells) then
    Exit;

  with lCells[lColumn] do begin
    if Ord(ConflictAll) > 0 then
      frmLegend.dgLegend.Row := Ord(ConflictAll);
    if Ord(ConflictThis) > 0 then
      frmLegend.dgLegend.Col := Ord(ConflictThis)
    else if lColumn = 0 then
      frmLegend.dgLegend.Col := Ord(ctMaster);
  end;
end;

procedure TxeViewFrame.vstViewFocusChanging(Sender: TBaseVirtualTree; OldNode, NewNode: PVirtualNode; OldColumn, NewColumn: TColumnIndex; var Allowed: Boolean);
begin
  Allowed := False;
  //  if NewColumn < 1 then
  //    Exit;
  if (NewColumn = Pred(TVirtualEditTree(Sender).Header.Columns.Count)) and (Length(ActiveRecords) > 1) then
    Exit;
  Allowed := True;
end;

procedure TxeViewFrame.vstViewGetEditText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; var CellText: string);
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  CellText := '';
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;

  NodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;

  Element := wbConflictEditElement(NodeDatas[Column]);
  if Assigned(Element) and Element.IsEditable then
    CellText := Host.Cells.Value(Element, Element.EditValue);
end;

procedure TxeViewFrame.vstViewGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: string);
var
  NodeDatas    : PwbConflictNodeDatas;
  Element      : IwbElement;
  i            : Integer;
  UseSuffix    : Boolean;
  FocusedColumn: TColumnIndex;
begin
  CellText := '';
  NodeDatas := ViewCells(Node);

  if Pred(Column) > High(ActiveRecords) then
    Exit;

  UseSuffix := False;
  Element := nil;

  if Column < 1 then begin

    FocusedColumn := FocusedColumnOverride;
    if FocusedColumn < 0 then
      FocusedColumn := vstView.FocusedColumn;
    if Length(ActiveRecords) = 1 then
      FocusedColumn := 1;

    if (FocusedColumn > 0) and (Pred(FocusedColumn) <= High(ActiveRecords)) then
      Element := NodeDatas[Pred(FocusedColumn)].Element;

    UseSuffix := Assigned(Element);

    if not UseSuffix then
      for i := Low(ActiveRecords) to High(ActiveRecords) do begin
        Element := NodeDatas[i].Element;
        if Assigned(Element) then
          Break;
      end;

  end else
    Element := wbConflictEditElement(NodeDatas[Pred(Column)]);

  if Assigned(Element) then begin
    if TextType = ttNormal then begin
      if Column < 1 then begin
        CellText := Host.Cells.Name(Element, Element.DisplayName[UseSuffix]);
        if vnfIsSorted in NodeDatas[0].ViewNodeFlags then
          CellText := CellText + ' (sorted)'
        else if vnfIsAligned in NodeDatas[0].ViewNodeFlags then
          CellText := CellText + ' (aligned)';
      end else begin
        CellText := '';
        if wbShowRawData then
          CellText := NodeDatas[Pred(Column)].Element.RawDataAsString;
        if CellText = '' then
          if (Element.ConflictPriority <> cpIgnore) or not xeContext.Settings.HideIgnored then begin
            CellText := Host.Cells.Value(Element, Element.Value);
            if (CellText = '') and not (vsExpanded in Node.States) then
              CellText := Element.Summary;
          end;
      end;
    end
  end else if TextType = ttNormal then
    if Column < 1 then begin
      NodeDatas := ViewCells(Node.Parent);
      if not Assigned(NodeDatas) then
        NodeDatas := @ActiveRecords[0];
      for i := Low(ActiveRecords) to High(ActiveRecords) do begin
        Element := NodeDatas[i].Container;
        if Assigned(Element) then
          Break;
      end;
      if Assigned(Element) and (Element.ElementType in [etMainRecord, etSubRecordStruct]) then begin
        var lMember := wbConflictRowMemberDef(NodeDatas, Length(ActiveRecords), Integer(Node.Index));
        if Assigned(lMember) then
          with lMember do begin
            if DefType = dtSubRecord then
              CellText := Displayable(DefaultSignature) + ' - ' + GetName
            else
              CellText := GetName;
          end
        else
          CellText := Element.Name;
      end;
    end;
end;

procedure TxeViewFrame.vstViewHeaderClick(Sender: TVTHeader; const HitInfo: TVTHeaderHitInfo);
var
  i        : Integer;
  ColWidth : Integer;
begin
  with HitInfo do begin
    if vstView.Header.Columns.Count < 3 then
      Exit;
    if Column = 0 then
      if Shift = [ssShift] then begin
        ColWidth := ViewColumnWidth;
        for i := 0 to Pred(vstView.Header.Columns.Count) do
          vstView.Header.Columns[i].Width := ColWidth;
      end else case Button of
        mbLeft: begin
          ColWidth := (vstView.ClientWidth - vstView.Header.Columns[0].Width) div (vstView.Header.Columns.Count - 2);
          for i := 1 to (vstView.Header.Columns.Count - 2) do
            vstView.Header.Columns[i].Width := ColWidth;
        end;
        mbRight:
          vstView.Header.AutoFitColumns(False);
      end;
  end;
end;

procedure TxeViewFrame.vstViewHeaderDropped(Sender: TVTHeader; SourceColumn, TargetColumn: TColumnIndex; var Handled: Boolean);
var
  TargetElement               : IwbElement;
  SourceElement               : IwbElement;
begin
  Handled := True;

  if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode then
    Exit;

  Host.UserActed;

  if SourceColumn < 1 then
    Exit;
  if TargetColumn < 1 then
    Exit;

  if SourceColumn > Length(ActiveRecords) then
    Exit;
  if TargetColumn > Length(ActiveRecords)then
    Exit;

  SourceElement := ActiveRecords[Pred(SourceColumn)].Element;
  TargetElement := ActiveRecords[Pred(TargetColumn)].Element;

  if not Assigned(SourceElement) then
    Exit;
  if not Assigned(TargetElement) then
    Exit;

  var lTargetRecord: IwbMainRecord;
  if Supports(TargetElement, IwbMainRecord, lTargetRecord) and Assigned(lTargetRecord._File) and
     lTargetRecord.Equals(lTargetRecord._File.Header) then
    Exit;

  if TargetElement.CanAssign(Low(Integer), SourceElement, False) then begin
    var lTargetCell := ActiveRecords[Pred(TargetColumn)];

    if not Host.EditWarn then
      Exit;

    if not Host.AddRequiredMasters(TargetElement, Low(Integer), SourceElement) then
      Exit;

    vstView.BeginUpdate;
    try
      TargetElement.Assign(Low(Integer), SourceElement, False);
      lTargetCell.UpdateRefs;
      TargetElement := nil;
      SourceElement := nil;
      PostResetActiveTree;
    finally
      vstView.EndUpdate;
    end;
  end;
end;

procedure TxeViewFrame.vstViewHeaderMouseDown(Sender: TVTHeader; Button: TMouseButton; Shift: TShiftState; X, Y: TDimension);
var
  Column     : Integer;
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
begin
  if (Shift = [ssCtrl]) and (Button = mbLeft) then begin
    Column := vstView.Header.Columns.ColumnFromPosition(Point(X, Y));
    Dec(Column);
    if (Column >= Low(ActiveRecords)) and (Column <= High(ActiveRecords)) then begin
      Element := ActiveRecords[Column].Element;
      if not Supports(Element, IwbMainRecord, MainRecord) then
        Exit;
      Follow(MainRecord);
    end;
  end;
end;

procedure TxeViewFrame.vstViewHeaderMouseMove(Sender: TVTHeader; Shift: TShiftState; X, Y: TDimension);
var
  Column     : Integer;
begin
  Column := vstView.Header.Columns.ColumnFromPosition(Point(X, Y));
  Dec(Column);
  if (Column >= Low(ActiveRecords)) and (Column <= High(ActiveRecords)) and (ViewShows <> vsVersions) then
    vstView.Header.PopupMenu := HeaderMenu
  else
    vstView.Header.PopupMenu := nil;
end;

procedure TxeViewFrame.vstViewHeaderDrawQueryElements(Sender: TVTHeader;
  var PaintInfo: THeaderPaintInfo; var Elements: THeaderPaintElements);
begin
  if Assigned(PaintInfo.Column) and
    (PaintInfo.Column.Index > 0) and
    (PaintInfo.Column.Index <= Length(ActiveRecords)) then begin

    var lConflictThis := ActiveRecords[Pred(PaintInfo.Column.Index)].ConflictThis;
    if not (TStyleManager.IsCustomStyleActive and (seFont in vstView.StyleElements)) or
      ((ViewHeaderConflictAll >= caNoConflict) and (ConflictThisToColor(lConflictThis) <> clWindowText)) then
      Include(Elements, hpeText);

    with PaintInfo.TargetCanvas.Font do begin
      if ActiveRecords[Pred(PaintInfo.Column.Index)].Element.Modified then
        Style := [fsBold]
      else
        Style := [];

      if ActiveRecords[Pred(PaintInfo.Column.Index)].Element.IsInjected then
        Style := Style + [fsItalic]
      else
        Style := Style - [fsItalic];

      if ActiveRecords[Pred(PaintInfo.Column.Index)].Element.IsNotReachable then
        Style := Style + [fsStrikeOut]
      else
        Style := Style - [fsStrikeOut];

      if ActiveRecords[Pred(PaintInfo.Column.Index)].Element.ReferencesInjected then
        Style := Style + [fsUnderline]
      else
        Style := Style - [fsUnderline];
    end;

    PaintInfo.TargetCanvas.Brush.Color := Sender.Background;
  end;
end;

procedure TxeViewFrame.vstViewInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
begin
  ChildCount := ViewRow(Node).ChildCount;
end;

procedure TxeViewFrame.vstViewInitNode(Sender: TBaseVirtualTree; ParentNode,
  Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
var
  Row                         : TwbConflictTreeNode;
begin
  if Assigned(ParentNode) then
    Row := ViewRow(ParentNode).Children[Node.Index]
  else
    Row := ViewTree.Root.Children[Node.Index];
  PPointer(Sender.GetNodeData(Node))^ := Row;
  InitialStates := [];
  if cnsDisabled in Row.States then
    Include(InitialStates, ivsDisabled);
  if cnsHasChildren in Row.States then
    Include(InitialStates, ivsHasChildren);
end;

procedure TxeViewFrame.vstViewKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
  Column                      : TColumnIndex;
begin
  Host.UserActed;

  if (Key = VK_F3) and (Shift * [ssCtrl, ssAlt] = []) then begin
    Key := 0;
    GoToFound(not (ssShift in Shift));
    Exit;
  end;

  if (ViewShows = vsVersions) and ((Shift <> [ssCtrl]) or (Key <> Ord('C'))) then
    Exit;

  Column := Pred(vstView.FocusedColumn);

  if Column > High(ActiveRecords) then
    Exit;
  if Column < Low(ActiveRecords) then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then
    Element := NodeDatas[Column].Element;

  if Shift = [ssCtrl] then begin
    case Key of
      Ord('M'): begin
        Host.RunViewCommand(Self, vcCreateModGroup, True);
        Exit;
      end;
    end;

    if not Assigned(Element) then
      Exit;

    case Key of
      Ord('C'), Ord('V'), Ord('X'):
        Element := wbConflictEditElement(NodeDatas[Column]);
    end;

    case Key of
      VK_INSERT: begin
        if not xeContext.Settings.EditAllowed then
          Exit;

        Key := 0;
        if Host.RunViewCommand(Self, vcAdd, True) then
          PostResetActiveTree;
      end;
      VK_UP: begin
        if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode then
          Exit;

        Host.HoldMessages;
        try
          if not Element.CanMoveUp or not Host.EditWarn then
            Exit;
          Key := 0;
          Element.MoveUp;
          ViewFocusedElement := Element;
          EditFocusedViewElement := False;
          ResetActiveTree;
          Exit;
        finally
          Host.ReleaseMessages;
        end;
      end;
      VK_DOWN: begin
        if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode then
          Exit;

        Host.HoldMessages;
        try
          if not Element.CanMoveDown or not Host.EditWarn then
            Exit;
          Key := 0;
          Element.MoveDown;
          ViewFocusedElement := Element;
          EditFocusedViewElement := False;
          ResetActiveTree;
          Exit;
        finally
          Host.ReleaseMessages;
        end;
      end;
      // Ctrl+C = Copy
      Ord('C'): begin
        if Element.EditValue = '' then
          Clipboard.AsText := Element.Summary
        else
          Clipboard.AsText := Element.EditValue;
        Exit;
      end;
    end;

    if not Element.IsEditable or not Host.TranslationAllows(Element) then
      Exit;

    if not xeContext.Settings.EditAllowed then
      Exit;

    case Key of
      // Ctrl+X = Cut
      Ord('X'): begin
        Host.HoldMessages;
        try
          if not (Element.EditValue = '') and Host.EditWarn then
          begin
            Clipboard.AsText := Element.EditValue;
            Element.EditValue := '';
            ResetActiveTree;
            Exit;
          end;
        finally
          Host.ReleaseMessages;
        end;
      end;
      // Ctrl+V = Paste
      Ord('V'): begin
        Host.HoldMessages;
        try
          var lText := Clipboard.AsText;
          if (lText <> '') and Host.EditWarn then
          begin
            Element.EditValue := lText;
            ResetActiveTree;
            Exit;
          end;
        finally
          Host.ReleaseMessages;
        end;
      end;
    else
      Exit;
    end;

  end else if Shift = [] then begin

    case Key of
      VK_INSERT: begin
        Key := 0;
        Host.RunViewCommand(Self, vcAdd, True);
      end;
      VK_DELETE: begin
        Key := 0;
        Host.RunViewCommand(Self, vcRemoveOrClear, True);
      end;
    else
      Exit;
    end;

    PostResetActiveTree;

  end;

end;

procedure TxeViewFrame.vstViewKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = '?' then begin
    Key := #0;
    edViewFilterName.SetFocus;
  end;
end;

procedure TxeViewFrame.vstViewMeasureTextWidth(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var Extent: Integer);
begin
  Dec(Column);
  if InRange(Column, Low(ActiveRecords), High(ActiveRecords)) then begin
    var NodeDatas : PwbConflictNodeDatas := ViewCells(Node);
    with NodeDatas[Column] do
      if Assigned(Element) and TextIsHidden(Element) then
        Extent := 0;
    var Colors : TArray<TColor>;
    if FindColors(Text, Colors) then
      Inc(Extent, (Length(Colors) * Node.NodeHeight) + vstView.TextMargin );
  end;
end;

procedure TxeViewFrame.vstViewNewText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; const NewText: string);
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  Host.UserActed;

  if Pred(Column) > High(ActiveRecords) then
    Exit;

  NodeDatas := ViewCells(Node);
  if Assigned(NodeDatas) then begin
    Element := wbConflictEditElement(NodeDatas[Pred(Column)]);
    if Assigned(Element) and Element.IsEditable then begin

      if not Host.EditWarn then
        Exit;

      //      vstView.BeginUpdate;
      Host.HoldMessages;
      try
        Host.Cells.Commit(Element, NewText);
        ActiveRecords[Pred(vstView.FocusedColumn)].UpdateRefs;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        Element := nil;
        PostResetActiveTree;
      finally
        Host.ReleaseMessages;
        //        vstView.EndUpdate;
      end;


    end;
  end;
end;

procedure TxeViewFrame.vstViewPaintText(Sender: TBaseVirtualTree;
  const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex;
  TextType: TVSTTextType);
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
  i                           : Integer;
  ConflictThis                : TConflictThis;
  Modified                    : Boolean;
  ReferencesInjected          : Boolean;
  SortKeyFocus                : string;
  SortKeyThis                 : string;
  FocusedColumn               : TColumnIndex;
begin
  NodeDatas := ViewCells(Node);
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;

  Modified := False;
  ReferencesInjected := False;
  if Column >= 0 then begin
    Element := NodeDatas[Column].Element;
    if Assigned(Element) then begin
      Modified := Element.Modified;
      ReferencesInjected := Element.ReferencesInjected;
    end;
    ConflictThis := NodeDatas[Column].ConflictThis
  end
  else begin
    ConflictThis := ctUnknown;
    for i := Low(ActiveRecords) to High(ActiveRecords) do begin
      if NodeDatas[i].ConflictThis > ConflictThis then
        ConflictThis := NodeDatas[i].ConflictThis;
      if not Modified then begin
        Element := NodeDatas[i].Element;
        if Assigned(Element) then
          Modified := Element.Modified;
      end;
      if not ReferencesInjected then begin
        Element := NodeDatas[i].Element;
        if Assigned(Element) then
          ReferencesInjected := Element.ReferencesInjected;
      end;
    end;
  end;

  FocusedColumn := Pred(vstView.FocusedColumn);

  if ComparingSiblings and (Column >= 0) and (FocusedColumn >= 0) and (Column <= High(ActiveRecords)) and (FocusedColumn <= High(ActiveRecords)) then
    if Column = FocusedColumn then
      ConflictThis := ctMaster
    else begin

      Element := NodeDatas[FocusedColumn].Element;
      if Assigned(Element) then
        SortKeyFocus := Element.DisplaySortKey[True]
      else
        SortKeyFocus := '';

      Element := NodeDatas[Column].Element;
      if Assigned(Element) then
        SortKeyThis := Element.DisplaySortKey[True]
      else
        SortKeyThis := '';

      if SameStr(SortKeyFocus, SortKeyThis) then
        ConflictThis := ctOverride
      else
        ConflictThis := ctConflictLoses;

    end;

  TargetCanvas.Font.Color := wbDarker(ConflictThisToColor(ConflictThis));

  if Modified then
    TargetCanvas.Font.Style := [fsBold];
  if ReferencesInjected then
    TargetCanvas.Font.Style := TargetCanvas.Font.Style + [fsItalic];
end;

procedure TxeViewFrame.vstViewResize(Sender: TObject);
begin
  if ViewOptions.ColumnFit in [cfAll, cfSmart]  then
    UpdateColumnWidths;
end;

procedure TxeViewFrame.vstViewScroll(Sender: TBaseVirtualTree; DeltaX, DeltaY: TDimension);
begin
  if DeltaY <> 0 then
    if ViewOptions.ColumnFit in [cfText, cfSmart] then begin
      tmrUpdateColumnWidths.Enabled := False;
      tmrUpdateColumnWidths.Enabled := True;
    end;
end;

procedure TxeViewFrame.vstViewShortenString(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const S: string; TextSpace: Integer; var Result: string; var Done: Boolean);
begin
  Result := s;
  Dec(Column);
  if InRange(Column, Low(ActiveRecords), High(ActiveRecords)) then begin
    var NodeDatas : PwbConflictNodeDatas := ViewCells(Node);
    with NodeDatas[Column] do
      if Assigned(Element) and TextIsHidden(Element) then
        Done := True;
    if not Done then begin
      var Colors: TArray<TColor>;
      Done := FindColors(s, Colors);
    end;
  end;
end;

procedure TxeViewFrame.edViewFilterChange(Sender: TObject);
begin
  ShowFound(True);
  tmrViewFilterApply.Enabled := False;
  tmrViewFilterApply.Enabled := True;
end;

procedure TxeViewFrame.edViewFilterNameKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

  procedure FocusTreeView;
  var
    FocusedNode: PVirtualNode;
    Node : PVirtualNode;
  begin
    vstView.SetFocus;
    FocusedNode := vstViewFocusedNode;
    if Assigned(FocusedNode) then
      for Node in vstView.VisibleNodes(nil) do begin
        if Node = FocusedNode then
          Exit;
      end;
    vstViewFocusedNode := vstView.GetFirstVisible;
  end;

begin
  case Key of
    VK_F3:
      if Shift * [ssCtrl, ssAlt] = [] then begin
        Key := 0;
        GoToFound(not (ssShift in Shift));
      end;
    VK_RETURN:
      if cbViewFilterKeepAll.Checked and (Sender <> cobViewFilter) and (Shift * [ssCtrl, ssAlt] = []) then
        GoToFound(not (ssShift in Shift))
      else if (ssCtrl in Shift) or (Sender = edViewFilterValue) then
        FocusTreeView
      else if Sender = edViewFilterName then
        cobViewFilter.SetFocus
      else if Sender = cobViewFilter then
        edViewFilterValue.SetFocus;
    VK_DOWN:
      FocusTreeView;
  end;
end;

procedure TxeViewFrame.fpnlViewFilterResize(Sender: TObject);
begin
  pnlViewTop.Height := fpnlViewFilterKeep.Top + fpnlViewFilterKeep.Height + 8;
  bnPinned.Height := fpnlViewFilterKeep.Height;
  bnPinned.Width := fpnlViewFilterKeep.Height;
end;

procedure TxeViewFrame.tmrUpdateColumnWidthsTimer(Sender: TObject);
begin
  if Host.InNestedLoop then
    Exit;
  tmrUpdateColumnWidths.Enabled := False;
  UpdateColumnWidths;
end;

procedure TxeViewFrame.tmrViewFilterApplyTimer(Sender: TObject);
begin
  if Host.InNestedLoop then
    Exit;
  tmrViewFilterApply.Enabled := False;
  with vstView do begin
    BeginUpdate;
    try
      ApplyViewFilter;
      UpdateColumnWidths;
    finally
      EndUpdate;
    end;
  end;
end;

procedure TxeViewFrame.tmrPendingSetActiveTimer(Sender: TObject);
begin
  if Host.InNestedLoop then
    Exit;
  tmrPendingSetActive.Enabled := False;
  var lRecords := RecordsInFiles(PendingMainRecords);
  var lVersions := PendingVersions;
  if Assigned(lVersions) then
    DoSetActiveVersions(lVersions)
  else if Assigned(PendingContainer) and Assigned(PendingContainer._File) then
    DoSetActiveContainer(PendingContainer)
  else if Length(lRecords) > 0 then
    DoSetActiveRecord(lRecords)
  else
    DropPendingView;
  if PendingResetActiveTree then
    TakeTurn
  else begin
    ViewFocusedElement := nil;
    EditFocusedViewElement := False;
  end;
end;

procedure TxeViewFrame.CheckViewForChange;
begin
  if Assigned(ViewTree) and ViewTree.IsStale then
    PostResetActiveTree;
end;

function TxeViewFrame.ViewRefreshDue: Boolean;
begin
  var lOther: TObject;
  Result := Assigned(ViewTree) and xeContext.LoaderDone and Host.IsFree and
    (Host.PageInFront(Self, lOther) = xpView) and not PendingResetActiveTree and not ViewRebuilding and not RebuildingViewTree and
    not tmrPendingSetActive.Enabled and
    ([tsEditing, tsEditPending, tsOLEDragging, tsOLEDragPending, tsVCLDragging, tsVCLDragPending, tsLeftButtonDown,
      tsMiddleButtonDown, tsRightButtonDown] * vstView.TreeStates = []) and
    not vfNavigation.IsDragging and
    (vstView.Header.States * [hsDragging, hsDragPending, hsColumnWidthTracking, hsColumnWidthTrackPending, hsHeightTracking,
      hsHeightTrackPending, hsResizing] = []) and
    ViewTree.IsStale;
end;

function TxeViewFrame.CollectViewContainers: TwbContainerElementRefs;
var
  Node      : PVirtualNode;
  NodeDatas : PwbConflictNodeDatas;
  i, j      : Integer;
begin
  SetLength(Result, NativeInt(vstView.TotalCount) * Length(ActiveRecords));

  j := 0;
  Node := vstView.GetLastChild(nil);
  while Assigned(Node) do begin
    NodeDatas := ViewCells(Node);
    if Assigned(NodeDatas) then
      for i := Low(ActiveRecords) to High(ActiveRecords) do
        if Assigned(NodeDatas[i].Container) then begin
          Result[j] := NodeDatas[i].Container;
          Inc(j);
        end;
    Node := vstView.GetPrevious(Node);
  end;
  SetLength(Result, j);
end;

procedure TxeViewFrame.ExpandView;
var
  Node      : PVirtualNode;
  NodeDatas : PwbConflictNodeDatas;
  i         : Integer;
begin
  DelayedExpandView := False;
  RebuildingViewTree := True;
  vstView.BeginUpdate;
  try
    vstView.FullExpand;
    Node := vstView.GetLast(nil);
    while Assigned(Node) do begin
      NodeDatas := ViewCells(Node);
      if Assigned(NodeDatas) then
        for i := Low(ActiveRecords) to High(ActiveRecords) do
          with NodeDatas[i] do
            if Assigned(Container) and (Container.Collapsed = tbTrue) then begin
              vstView.Expanded[Node] := False;
              Break;
            end;
      Node := vstView.GetPrevious(Node);
    end;
    ApplyViewFilter;
    UpdateColumnWidths;
  finally
    vstView.EndUpdate;
    if vstView.FocusedColumn > NoColumn then
      vstView.ScrollIntoView(vstView.FocusedColumn, False);
    RebuildingViewTree := False;
  end;
end;

function TxeViewFrame.GetAddElement(out TargetNode: PVirtualNode; out TargetIndex: Integer;
  out TargetElement: IwbElement; out aAlignedMemoryIndex: Integer): Boolean;
var
  Container                   : IwbContainerElementRef;
  Row                         : TwbConflictTreeNode;
  Found                       : TwbConflictTreeNode;
  ChildRow                    : Integer;
begin
  TargetIndex := High(Integer);
  aAlignedMemoryIndex := -1;
  Result := False;

  if Pred(vstView.FocusedColumn) > High(ActiveRecords) then
    Exit;

  TargetNode := vstViewFocusedNode;
  Row := ViewRow(TargetNode);
  if not Assigned(Row) then
    Exit;
  Found := Row.AddTarget(Pred(vstView.FocusedColumn), ChildRow);
  if not Assigned(Found) then
    Exit;
  while Row <> Found do begin
    Row := Row.Parent;
    TargetNode := TargetNode.Parent;
  end;

  TargetElement := Found.Datas[Pred(vstView.FocusedColumn)].Element;
  if ChildRow >= 0 then
    TargetIndex := ChildRow;
  if TargetIndex < High(Integer) then
    wbConflictAlignedGap(Found.Datas[Pred(vstView.FocusedColumn)], TargetIndex, aAlignedMemoryIndex);
  if (TargetIndex < High(Integer)) and Supports(TargetElement, IwbContainerElementRef, Container) then
    Dec(TargetIndex, Container.AdditionalElementCount);

  Result := True;
end;

function TxeViewFrame.GetTargetElement(Target: TBaseVirtualTree;
  var TargetNode: PVirtualNode; TargetColumn: Integer; out TargetIndex: Integer; out TargetElement: IwbElement;
  out aAlignedMemoryIndex: Integer): Boolean;
var
  Container                   : IwbContainerElementRef;
  Row                         : TwbConflictTreeNode;
  Found                       : TwbConflictTreeNode;
  ChildRow                    : Integer;
begin
  TargetIndex := Low(Integer);
  TargetElement := nil;
  aAlignedMemoryIndex := -1;
  Result := False;

  if Target <> vstView then
    Exit;
  if TargetColumn < 1 then
    Exit;
  if Pred(TargetColumn) > High(ActiveRecords) then
    Exit;

  Row := ViewRow(TargetNode);
  if not Assigned(Row) then
    Exit;
  Found := Row.AddTarget(Pred(TargetColumn), ChildRow);
  if not Assigned(Found) then
    Exit;
  while Row <> Found do begin
    Row := Row.Parent;
    TargetNode := TargetNode.Parent;
  end;

  TargetElement := Found.Datas[Pred(TargetColumn)].Element;
  if ChildRow >= 0 then
    TargetIndex := ChildRow;
  if TargetIndex >= 0 then
    wbConflictAlignedGap(Found.Datas[Pred(TargetColumn)], TargetIndex, aAlignedMemoryIndex);
  if (TargetIndex >= 0) and Supports(TargetElement, IwbContainerElementRef, Container) then
    Dec(TargetIndex, Container.AdditionalElementCount);

  Result := True;
end;

function TxeViewFrame.IsPinned: Boolean;
begin
  Result := bnPinned.Down and (LockOutPinnedCount < 1);
end;

function TxeViewFrame.IsViewNodeFiltered(aNode: PVirtualNode): Boolean;
var
  NameFilter  : string;
  ValueFilter : string;

  function FoundName: Boolean;
  var
    CellText    : string;
    i           : Integer;
  begin
    if NameFilter = '' then
      Exit(True);

    Result := False;
    try
      for i := 1 to Pred(vstView.Header.Columns.Count) do begin
        CellText := '';
        FocusedColumnOverride := i;
        vstViewGetText(vstView, aNode, 0, ttNormal, CellText);
        Result := CellText.ToLowerInvariant.Contains(NameFilter);
        if Result then
          Break;
      end;
    finally
      FocusedColumnOverride := -1;
    end;
  end;

  function FoundValue: Boolean;
  var
    CellText    : string;
    i           : Integer;
  begin
    if ValueFilter = '' then
      Exit(True);

    Result := False;
    for i := 1 to Pred(vstView.Header.Columns.Count) do begin
      CellText := '';
      vstViewGetText(vstView, aNode, i, ttNormal, CellText);
      Result := CellText.ToLowerInvariant.Contains(ValueFilter);
      if Result then
        Break;
    end;
  end;

begin
  NameFilter := edViewFilterName.Text;
  NameFilter := NameFilter.ToLowerInvariant;
  ValueFilter := edViewFilterValue.Text;
  ValueFilter := ValueFilter.ToLowerInvariant;

  if NameFilter <> '' then
    if ValueFilter <> '' then
      if cobViewFilter.ItemIndex = 0 then
        Exit(not (FoundName and FoundValue))
      else
        Exit(not (FoundName or FoundValue))
    else
      Exit(not FoundName)
  else
    if ValueFilter <> '' then
      Exit(not FoundValue)
    else
      Exit(False);
end;

procedure TxeViewFrame.Follow(const aElement: IwbElement);
begin
  ForwardHistory := nil;
  JumpTo(aElement, False);
end;

procedure TxeViewFrame.JumpTo(aInterface: IInterface; aBackward: Boolean);
var
  Current                     : IInterface;
  MainRecord                  : IwbMainRecord;
  Element                     : IwbElement;
  HistoryEntry                : IHistoryEntry;
begin
  Host.UserActed;

  var lOther: TObject;
  var lPage := Host.PageInFront(Self, lOther);
  if lPage = xpOther then
    Current := TTabHistoryEntry.Create(Self, lOther)
  else if Assigned(ActiveRecord) then begin
    if lPage = xpView then
      Current := TMainRecordPosHistoryEntry.Create(Self, ActiveRecord)
    else
      Current := TMainRecordRefByHistoryEntry.Create(Self, ActiveRecord);
  end else if Length(CompareRecords) > 0 then
    Current := TCompareRecordsPosHistoryEntry.Create(Self, CompareRecords);

  if Assigned(Current) then begin
    if aBackward then begin
      if not Assigned(ForwardHistory) then
        ForwardHistory := TInterfaceList.Create;
      ForwardHistory.Add(Current);
    end
    else begin
      if not Assigned(BackHistory) then
        BackHistory := TInterfaceList.Create;
      BackHistory.Add(Current);
    end;
  end;

  MainRecord := nil;
  Element := nil;
  if not Supports(aInterface, IwbMainRecord, MainRecord) then
    if Supports(aInterface, IwbElement, Element) then
      MainRecord := Element.ContainingMainRecord;

  if Assigned(MainRecord) then
    if Assigned(Element) then
      aInterface := TMainRecordElementHistoryEntry.Create(Self, MainRecord, Element)
    else
      aInterface := TMainRecordHistoryEntry.Create(Self, MainRecord);

  if Supports(aInterface, IHistoryEntry, HistoryEntry) then
    HistoryEntry.Show;
end;

procedure TxeViewFrame.ShowFound(aFound: Boolean);
begin
  for var lBox in TArray<TEdit>.Create(edViewFilterName, edViewFilterValue) do
    if aFound or (lBox.Text = '') then
      lBox.Color := clWindow
    else
      lBox.Color := wbLighter(clRed, 0.85);
end;

procedure TxeViewFrame.GoToFound(aForward: Boolean);

  // not a row that "Hide no conflict and empty rows" has taken away, itself or with the one it is in
  function IsFound(aNode: PVirtualNode): Boolean;
  begin
    Result := not vstView.IsFiltered[aNode];
    var lNode := aNode;
    while Result and Assigned(lNode) do begin
      Result := vstView.IsVisible[lNode];
      lNode := vstView.NodeParent[lNode];
    end;
    Result := Result and not IsViewNodeFiltered(aNode);
  end;

  function Next(aNode: PVirtualNode): PVirtualNode;
  begin
    if aForward then
      if Assigned(aNode) then
        Result := vstView.GetNext(aNode)
      else
        Result := vstView.GetFirst
    else
      if Assigned(aNode) then
        Result := vstView.GetPrevious(aNode)
      else
        Result := vstView.GetLast;
  end;

begin
  if (edViewFilterName.Text = '') and (edViewFilterValue.Text = '') then
    Exit;
  if tmrViewFilterApply.Enabled then
    tmrViewFilterApplyTimer(nil);

  var lStart := vstViewFocusedNode;
  var lNode := lStart;
  var lTurns := 0;
  repeat
    lNode := Next(lNode);
    if not Assigned(lNode) then
      Inc(lTurns);
  until (lTurns > 1) or Assigned(lNode) and ((lNode = lStart) or IsFound(lNode));
  var lFound := Assigned(lNode) and IsFound(lNode);
  ShowFound(lFound);
  if not lFound then
    Exit;
  vstView.FullyVisible[lNode] := True;
  vstView.ClearSelection;
  vstViewFocusedNode := lNode;
  vstView.Selected[lNode] := True;
  vstView.ScrollIntoView(lNode, False);
end;

procedure TxeViewFrame.ApplyViewFilter;
var
  Node         : PVirtualNode;
  Unfiltered   : TArray<PVirtualNode>;
  i            : Integer;
begin
  with vstView do begin
    Unfiltered := nil;
    Node := GetFirst;
    if cbViewFilterKeepAll.Checked then begin
      while Assigned(Node) do begin
        IsFiltered[Node] := False;
        Node := GetNext(Node);
      end;
      Exit;
    end;
    while Assigned(Node) do begin
      IsFiltered[Node] := IsViewNodeFiltered(Node);
      if not IsFiltered[Node] then begin
        SetLength(Unfiltered, Succ(Length(Unfiltered)));
        Unfiltered[High(Unfiltered)] := Node;
      end;
      Node := GetNext(Node);
    end;
    for i := Low(Unfiltered) to High(Unfiltered) do begin
      Node := NodeParent[Unfiltered[i]];
      while Assigned(Node) do begin
        IsFiltered[Node] := False;
        Node := NodeParent[Node];
      end;

      if cbViewFilterKeepChildren.Checked then begin
        Node := GetLast(Unfiltered[i]);
        while Assigned(Node) and (Node <> Unfiltered[i]) do begin
          IsFiltered[Node] := False;
          Node := GetPrevious(Node);
        end;
      end;

      if cbViewFilterKeepSiblings.Checked then begin
        Node := Unfiltered[i];
        if Assigned(Node.Parent) then begin
          Node := Node.Parent.FirstChild;
          while Assigned(Node) do begin
            IsFiltered[Node] := False;
            Node := GetNextSibling(Node);
          end;
        end;
      end;

      if cbViewFilterKeepParentsSiblings.Checked then begin
        Node := NodeParent[Unfiltered[i]];
        if Assigned(Node) and Assigned(Node.Parent) then begin
          Node := Node.Parent.FirstChild;
          while Assigned(Node) do begin
            IsFiltered[Node] := False;
            Node := GetNextSibling(Node);
          end;
        end;
      end;
    end;
  end;
end;

procedure TxeViewFrame.LockOutPinned;
begin
  Inc(LockOutPinnedCount);
end;

procedure TxeViewFrame.UnLockOutPinned;
begin
  Dec(LockOutPinnedCount);
end;

function TxeViewFrame.GetFocusedViewElementSafely(aOfValue: Boolean): IwbElement;

  function Cell(const aData: TwbConflictNodeData): IwbElement;
  begin
    if aOfValue then
      Result := wbConflictEditElement(aData)
    else
      Result := aData.Element;
  end;

begin
  Result := nil;

  var NodeDatas: PwbConflictNodeDatas := ViewCells(vstViewFocusedNode);
  if not Assigned(NodeDatas) then
    Exit;

  var FocusedColumn := FocusedColumnOverride;
  if FocusedColumn < 0 then
    FocusedColumn := vstView.FocusedColumn;
  if Length(ActiveRecords) = 1 then
    FocusedColumn := 1;

  Result := nil;
  if (FocusedColumn > 0) and (Pred(FocusedColumn) <= High(ActiveRecords)) then
    Result := Cell(NodeDatas[Pred(FocusedColumn)]);

  if not Assigned(Result) then
    for var i := Low(ActiveRecords) to High(ActiveRecords) do
    begin
      Result := Cell(NodeDatas[i]);
      if Assigned(Result) then
        Break;
    end;
end;

function TxeViewFrame.PerformDrop(TargetTree    : TBaseVirtualTree;
                              TargetNode    : PVirtualNode;
                              TargetColumn  : Integer;
                        const SourceElement : IwbElement)
                                            : Boolean;
var
  TargetIndex        : Integer;
  TargetElement      : IwbElement;
  AlignedMemoryIndex : Integer;
begin
  Result :=
    GetTargetElement(TargetTree, TargetNode, TargetColumn, TargetIndex, TargetElement, AlignedMemoryIndex) and
    PerformDrop(TargetElement, TargetIndex, AlignedMemoryIndex, ActiveRecords[Pred(TargetColumn)], SourceElement);
end;

function TxeViewFrame.PerformDrop(const TargetElement      : IwbElement;
                                    TargetIndex        : Integer;
                                    AlignedMemoryIndex : Integer;
                                    TargetCell         : TwbConflictNodeData;
                              const SourceElement      : IwbElement)
                                                       : Boolean;
var
  NewElement         : IwbElement;
begin
  Result := False;

  var lTarget := TargetElement;
  var lSource := SourceElement;
  wbConflictSettleAssign(TargetIndex, lTarget, lSource);

  if lSource.Equals(lTarget) then
    Exit;

  if not Host.TranslationAllowsDrop(lTarget, TargetIndex, lSource) then
    Exit;

  if not Host.EditWarn then
    Exit;

  if not Host.AddRequiredMasters(lTarget, TargetIndex, lSource) then
    Exit;

  vstView.BeginUpdate;
  try
    if AlignedMemoryIndex >= 0 then
      NewElement := wbConflictAssignAligned(lTarget as IwbContainerElementRef, TargetIndex, AlignedMemoryIndex, lSource, False)
    else
      NewElement := lTarget.Assign(TargetIndex, lSource, False);

    TargetCell.UpdateRefs;
    ViewFocusedElement := NewElement;
    EditFocusedViewElement := False;
    NewElement := nil;
    Result := True;
  finally
    vstView.EndUpdate;
  end;
end;

procedure TxeViewFrame.PostResetActiveTree;
begin
  PendingResetActiveTree := True;
  Host.AskForTurn;
end;

function TxeViewFrame.ViewRow(aNode: PVirtualNode): TwbConflictTreeNode;
begin
  if not Assigned(aNode) or not Assigned(ViewTree) then
    Exit(nil);
  if aNode = vstView.RootNode then
    Exit(ViewTree.Root);
  Result := TwbConflictTreeNode(PPointer(TBaseVirtualTree(vstView).GetNodeData(aNode))^);
end;

function TxeViewFrame.ViewCells(aNode: PVirtualNode): PwbConflictNodeDatas;
begin
  if not Assigned(aNode) or (aNode = vstView.RootNode) then
    Exit(nil);
  var lRow := ViewRow(aNode);
  if not Assigned(lRow) then
    Exit(nil);
  Result := @lRow.Datas[0];
end;

procedure TxeViewFrame.SetViewTree;
begin
  Inc(ViewTreeGeneration);
  PendingResetActiveTree := False;
  FreeAndNil(ViewTree);
  ViewRootDatas := nil;
  case ViewShows of
    vsComparison:
      ViewTree := TwbConflictTree.CreateForRecords(vfNavigation.ConflictView, CompareRecords, PostAddMessage);
    vsContainer:
      if xeContext.LoaderDone then
        ViewTree := TwbConflictTree.CreateForContainer(vfNavigation.ConflictView, ActiveContainer, Host.Files, PostAddMessage)
      else
        ViewTree := TwbConflictTree.CreateForElement(vfNavigation.ConflictView, ActiveContainer, PostAddMessage);
    vsVersions:
      ViewTree := TwbConflictTree.CreateForVersions(vfNavigation.ConflictView, ShownVersions.Elements, PostAddMessage);
    vsRecord:
      if xeContext.LoaderDone then
        ViewTree := TwbConflictTree.CreateForMainRecord(vfNavigation.ConflictView, ActiveRecord, Host.Files, PostAddMessage)
      else
        ViewTree := TwbConflictTree.CreateForElement(vfNavigation.ConflictView, ActiveRecord, PostAddMessage);
  end;
  ViewRootDatas := ViewTree.Root.Datas;
end;

procedure TxeViewFrame.DropPendingView;
begin
  tmrPendingSetActive.Enabled := False;
  PendingContainer := nil;
  PendingMainRecords := nil;
  PendingVersions := nil;
  if PendingResetActiveTree then
    Host.AskForTurn;
end;

function TxeViewFrame.ViewColumnWidth: Integer;
begin
  Result := Host.ScaleSize(ViewOptions.ColumnWidth);
end;

function TxeViewFrame.ViewColumnText(aIndex: Integer): string;
var
  lRecord: IwbMainRecord;
begin
  if ViewShows = vsVersions then
    Exit(ShownVersions.Captions[aIndex]);

  Result := '';
  var lElement := ActiveRecords[aIndex].Element;
  if not Assigned(lElement) or not Assigned(lElement._File) then
    Exit;
  if (ViewShows = vsComparison) and Supports(lElement, IwbMainRecord, lRecord) then
    Result := lRecord.EditorID + ' [' + lRecord._File.FileName + ']'
  else
    Result := lElement._File.Name;
end;

function TxeViewFrame.TextIsHidden(const aElement: IwbElement): Boolean;
begin
  var lDef := aElement.Def;
  Result := Assigned(lDef) and (dfHideText in lDef.DefFlags);
end;

procedure TxeViewFrame.BuildViewColumns;
begin
  var lColumns := vstView.Header.Columns;
  lColumns.BeginUpdate;
  try
    lColumns.Clear;
    var lColumn := lColumns.Add;
    lColumn.Text := '';
    lColumn.Width := ViewColumnWidth;
    if ViewShows = vsNothing then begin
      lColumn.Options := lColumn.Options + [coFiller];
      Exit;
    end;
    lColumn.Options := lColumn.Options - [coDraggable, coShowDropMark] + [coFixed];

    for var i := Low(ActiveRecords) to High(ActiveRecords) do begin
      var lElement := ActiveRecords[i].Element;
      lColumn := lColumns.Add;
      lColumn.Text := ViewColumnText(i);
      lColumn.Hint := lColumn.Text;
      lColumn.Style := vsOwnerDraw;
      lColumn.Width := ViewColumnWidth;
      lColumn.MinWidth := lColumn.Width div 2;
      lColumn.MaxWidth := Screen.DesktopWidth;
      lColumn.Options := lColumn.Options - [coAllowclick, coShowDropMark] + [coAutoSpring, coDraggable];
      if ((ViewShows = vsRecord) and ActiveRecord.Equals(lElement)) or ((ViewShows = vsContainer) and ActiveContainer.Equals(lElement)) or
         ((ViewShows = vsVersions) and (ShownVersions.Active = i)) then
        ActiveIndex := i;
    end;

    if Length(ActiveRecords) > 1 then begin
      lColumn := lColumns.Add;
      lColumn.Text := '';
      lColumn.Width := 0;
      lColumn.MinWidth := 0;
      lColumn.MaxWidth := Screen.DesktopWidth;
      lColumn.Options := lColumn.Options - [coAllowclick, coDraggable, coShowDropMark] + [coFiller];
      if ViewShows = vsContainer then
        lColumn.Options := lColumn.Options - [coAllowFocus];
    end;
  finally
    lColumns.EndUpdate;
  end;
end;

procedure TxeViewFrame.BuildView(aShows: TxeViewShows; const aRecord: IwbMainRecord; const aRecords: TDynMainRecords; const aContainer: IwbDataContainer);
begin
  vstView.BeginUpdate;
  try
    var lLabel := '';
    if aShows in [vsRecord, vsComparison] then
      if ViewOptions.StickTo = '*' then
        lLabel := GetViewNodePositionLabel
      else
        lLabel := ViewOptions.StickTo;

    vstView.Clear;
    ClearViewTree;
    if aShows = vsVersions then begin
      if not Assigned(ShownVersions.Elements) then
        ShownVersions := ActiveVersions.Read;
      if not Assigned(ShownVersions.Elements) then
        aShows := vsNothing;
    end;
    if aShows <> vsVersions then begin
      ActiveVersions := nil;
      ShownVersions := Default(TxeVersions);
    end;
    ActiveMaster := nil;
    ActiveIndex := NoColumn;
    RowsDropped := False;
    KeptRows := Default(TxeKeptRows);
    ViewShows := aShows;
    ComparingSiblings := aShows = vsComparison;
    CompareRecords := aRecords;
    ActiveContainer := aContainer;
    if ViewShows <> vsNothing then
      ActiveRecord := aRecord;
    Host.NameView(Self, ShortCaption);

    if ViewShows = vsNothing then begin
      if not bnPinned.Down then
        bnPinned.Enabled := False;
      BuildViewColumns;
      Exit;
    end;

    bnPinned.Enabled := True;
    if ViewShows = vsRecord then
      if xeContext.LoaderDone then
        ActiveMaster := ActiveRecord.MasterOrSelf
      else
        ActiveMaster := ActiveRecord;

    SetViewTree;
    vstView.ShowHint := True;
    vstView.Header.Options := vstView.Header.Options + [hoShowHint];
    BuildViewColumns;
    if (ViewShows <> vsRecord) or Assigned(ActiveMaster.Def) or xeContext.LoaderDone then begin
      BuildViewTree;
      ExpandView;
    end;
    if ViewShows in [vsRecord, vsComparison] then
      SetViewNodePositionLabel(lLabel);
    if (ViewShows in [vsRecord, vsVersions]) and (vstView.FocusedColumn < 1) and (ColumnForViewFocusedElement < 1) and (ActiveIndex > NoColumn) then
      vstView.FocusedColumn := ActiveIndex + 1;
    UpdateColumnWidths;
  finally
    vstView.EndUpdate;
    if vstView.FocusedColumn > NoColumn then
      vstView.ScrollIntoView(vstView.FocusedColumn, False);
  end;
end;

procedure TxeViewFrame.ClearViewTree;
begin
  Inc(ViewTreeGeneration);
  PendingResetActiveTree := False;
  FreeAndNil(ViewTree);
  ViewRootDatas := nil;
  ViewHeaderConflictAll := caUnknown;
  if not (csDestroying in ComponentState) then
    vstView.Header.Background := clBtnFace;
end;

procedure TxeViewFrame.BuildViewTree;
begin
  vstView.RootNodeCount := ViewTree.Root.ChildCount;
  ViewTree.Resolve(ViewOptions.HideNoConflict);
  ViewHeaderConflictAll := caUnknown;
  if (Length(ActiveRecords) > 0) and (ActiveRecords[0].ConflictAll >= caNoConflict) then
    ViewHeaderConflictAll := ActiveRecords[0].ConflictAll;
  ApplyViewHeaderColor;
  ApplyViewVisibility(vstView.RootNode);
  FindViewFocusedNode;
end;

procedure TxeViewFrame.ApplyViewHeaderColor;
begin
  if ViewHeaderConflictAll >= caNoConflict then
    vstView.Header.Background := wbLighter(ConflictAllToColor(ViewHeaderConflictAll), 0.85)
  else
    vstView.Header.Background := clBtnFace;
end;

function TxeViewFrame.ViewHeaderIsDark: Boolean;

  function IsDark(aColor: TColor): Boolean;
  begin
    aColor := ColorToRGB(aColor);
    var lMax := Max(GetRValue(aColor), Max(GetGValue(aColor), GetBValue(aColor)));
    var lMin := Min(GetRValue(aColor), Min(GetGValue(aColor), GetBValue(aColor)));
    Result := lMax + lMin <= 255;
  end;

begin
  if not ((tsUseThemes in vstView.TreeStates) or (TStyleManager.IsCustomStyleActive and (seClient in vstView.StyleElements))) then
    Exit(IsDark(vstView.Header.Background));

  if not ViewHeaderDarkKnown then begin
    var lBitmap := Vcl.Graphics.TBitmap.Create;
    try
      lBitmap.SetSize(32, 16);
      StyleServices.DrawElement(lBitmap.Canvas.Handle, StyleServices.GetElementDetails(thHeaderItemNormal), Rect(0, 0, 32, 16));
      ViewHeaderDark := IsDark(lBitmap.Canvas.Pixels[16, 8]);
    finally
      lBitmap.Free;
    end;
    ViewHeaderDarkKnown := True;
  end;
  Result := ViewHeaderDark;
end;

function TxeViewFrame.ViewHeaderCaptionColor(aConflictThis: TConflictThis): TColor;
begin
  Result := ConflictThisToColor(aConflictThis);
  if ViewHeaderIsDark then
    Result := Lighter(Result, 0.25);
end;

procedure TxeViewFrame.ApplyViewVisibility(aNode: PVirtualNode);
begin
  var lNode := vstView.GetFirstChild(aNode);
  while Assigned(lNode) do begin
    vstView.IsVisible[lNode] := ViewRow(lNode).Visible;
    ApplyViewVisibility(lNode);
    lNode := vstView.GetNextSibling(lNode);
  end;
end;

procedure TxeViewFrame.FindViewFocusedNode;
var
  lColumn : Integer;
  lPath   : TArray<Integer>;
begin
  if not Assigned(ViewFocusedElement) or Assigned(NodeForViewFocusedElement) then
    Exit;
  var lRow := ViewTree.NodeFor(ViewFocusedElement, lColumn);
  if not Assigned(lRow) or not Assigned(lRow.Parent) then
    Exit;
  while Assigned(lRow.Parent) do begin
    lPath := [lRow.Index] + lPath;
    lRow := lRow.Parent;
  end;
  var lNode := vstView.RootNode;
  for var lIndex in lPath do begin
    lNode := vstView.GetFirstChild(lNode);
    while Assigned(lNode) and (Integer(lNode.Index) <> lIndex) do
      lNode := vstView.GetNextSibling(lNode);
    if not Assigned(lNode) then
      Exit;
  end;
  NodeForViewFocusedElement := lNode;
  ColumnForViewFocusedElement := Succ(lColumn);
end;

procedure TxeViewFrame.ResetActiveTree;
var
  MainRecord                  : IwbMainRecord;
  Column                      : TColumnIndex;
  Node                        : PVirtualNode;
  NodeDatas                   : PwbConflictNodeDatas;
  i                           : Integer;
  sw                          : TStopwatch;
  Containers                  : TwbContainerElementRefs;
  KeptRecords                 : TDynMainRecords;
  ShownRemoved                : Boolean;
begin
  PendingResetActiveTree := True;
  if tmrPendingSetActive.Enabled then
    Exit;

  sw := TStopwatch.StartNew;
  LockWindowUpdate(vstView.Handle);
  vstView.BeginUpdate;
  ViewRebuilding := True;
  try
    repeat
      PendingResetActiveTree := False;
      var lDropped := RowsDropped;
      var lKept := KeptRows;
      if not lDropped then
        lKept := KeepRows;
      RowsDropped := False;
      KeptRows := Default(TxeKeptRows);
      Column := lKept.krColumn;
      Node := vstViewFocusedNode;
      if Assigned(Node) and not Assigned(ViewFocusedElement) then
        if (Column > 0) and (Pred(Column) <= High(ActiveRecords)) then begin
          NodeDatas := ViewCells(Node);
          ViewFocusedElement := NodeDatas[Pred(Column)].Element;
          EditFocusedViewElement := False;
        end;
      NodeForViewFocusedElement := nil;

      Containers := CollectViewContainers;
      KeptRecords := RecordsInFiles(lKept.krRecords);
      ShownRemoved := Length(KeptRecords) < Length(lKept.krRecords);
      lKept.krRecords := nil;
      if Assigned(ActiveRecord) then begin
        MainRecord := ActiveRecord;
        DoSetActiveRecord(nil);
        if Assigned(MainRecord._File) then
          DoSetActiveRecord(MainRecord)
        else if Length(KeptRecords) > 0 then
          DoSetActiveRecord(KeptRecords[0]);
      end
      else if ShownRemoved then
        DoSetActiveRecord(KeptRecords)
      else if lDropped and Assigned(ActiveContainer) and not Assigned(ActiveContainer._File) then
        DoSetActiveContainer(nil)
      else if lDropped or (Length(ActiveRecords) > 0) then
        BuildView(ViewShows, nil, Copy(CompareRecords), ActiveContainer);
      Containers := nil;
      KeptRecords := nil;

      if ViewOptions.ColumnFit in [cfText, cfSmart] then
        UpdateColumnWidths
      else
        with vstView.Header, Columns do begin
          if Length(lKept.krWidths) = Count then
            for i := 0 to Pred(Count) do
              Columns[i].Width := lKept.krWidths[i];
        end;
      vstView.UpdateScrollBars(False);
      vstView.OffsetXY := lKept.krOffset;
      if lKept.krHadFocus then begin
        if Assigned(NodeForViewFocusedElement) then begin
          Node := NodeForViewFocusedElement;
          Column := ColumnForViewFocusedElement;
        end else
          Node := vstView.GetNodeAt(lKept.krRect.Left + 2, lKept.krRect.Top + 2);
        if Assigned(Node) then
          vstViewFocusedNode := Node;
      end;
      vstView.FocusedColumn := Column;
      if EditFocusedViewElement then begin
        EditFocusedViewElement := False;
        ViewFocusedElement := nil;
        NodeForViewFocusedElement := nil;
        vstView.EditNode(vstViewFocusedNode, vstView.FocusedColumn);
      end;
    until not PendingResetActiveTree or tmrPendingSetActive.Enabled;
  finally
    ViewRebuilding := False;
    ViewFocusedElement := nil;
    EditFocusedViewElement := False;
    NodeForViewFocusedElement := nil;
    vstView.EndUpdate;
    if vstView.FocusedColumn > NoColumn then
      vstView.ScrollIntoView(vstView.FocusedColumn, False);
    LockWindowUpdate(0);
  end;
  sw.Stop;
  if sw.ElapsedMilliseconds > 1000 then
    wbProgress('ResetActiveTree took %d msec', [sw.ElapsedMilliseconds]);
end;

procedure TxeViewFrame.DoSetActiveContainer(const aContainer: IwbDataContainer);
begin
  DropPendingView;
  Host.UserActed;

  if Assigned(aContainer) then begin
    if (ViewShows = vsContainer) and (Length(ActiveRecords) > 0) and (ActiveContainer = aContainer) then begin
      Host.ViewWanted(Self);
      Exit;
    end;
  end else
    if ViewShows = vsNothing then
      Exit;

  try
    Host.ViewChanging(Self, Assigned(aContainer));
    if Assigned(aContainer) then
      BuildView(vsContainer, nil, nil, aContainer)
    else
      BuildView(vsNothing, nil, nil, nil);
    Host.ViewShown(Self, False);
  finally
    Host.ViewChanged(Self);
  end;
end;

procedure TxeViewFrame.DoSetActiveVersions(const aVersions: IxeVersions);
begin
  DropPendingView;
  Host.UserActed;

  if (ViewShows = vsVersions) and (Length(ActiveRecords) > 0) and (ActiveVersions = aVersions) then begin
    Host.ViewWanted(Self);
    Exit;
  end;

  try
    Host.ViewChanging(Self, True);
    NodeForViewFocusedElement := nil;
    ColumnForViewFocusedElement := NoColumn;
    ActiveVersions := aVersions;
    ShownVersions := Default(TxeVersions);
    BuildView(vsVersions, nil, nil, nil);
    Host.ViewShown(Self, False);
  finally
    Host.ViewChanged(Self);
  end;
end;

procedure TxeViewFrame.DoSetActiveRecord(const aMainRecords: TDynMainRecords);
begin
  DropPendingView;
  Host.UserActed;

  if Length(aMainRecords) < 2 then begin
    if Length(aMainRecords) = 1 then
      DoSetActiveRecord(aMainRecords[0])
    else
      DoSetActiveRecord(IwbMainRecord(nil));
    Exit;
  end;

  bnPinned.Enabled := True;
  if (ViewShows = vsComparison) and ViewShowsRecords(aMainRecords) then begin
    Host.ViewWanted(Self);
    Exit;
  end;

  try
    Host.ViewChanging(Self, True);
    BuildView(vsComparison, nil, aMainRecords, nil);
    Host.ViewShown(Self, False);
  finally
    Host.ViewChanged(Self);
  end;
end;

procedure TxeViewFrame.DoSetActiveRecord(const aMainRecord: IwbMainRecord; aForce: Boolean);
begin
  DropPendingView;
  Host.UserActed;

  if not aForce then
    if Assigned(aMainRecord) then begin
      if (ViewShows = vsRecord) and (Length(ActiveRecords) > 0) and (ActiveRecord = aMainRecord) then begin
        Host.ViewWanted(Self);
        Exit;
      end;
    end else
      if (ViewShows = vsNothing) and not Assigned(ActiveRecord) then
        Exit;

  try
    Host.ViewChanging(Self, Assigned(aMainRecord));
    NodeForViewFocusedElement := nil;
    ColumnForViewFocusedElement := NoColumn;
    if Assigned(aMainRecord) then
      BuildView(vsRecord, aMainRecord, nil, nil)
    else begin
      ActiveRecord := nil;
      BuildView(vsNothing, nil, nil, nil);
    end;
    Host.ViewShown(Self, True);
  finally
    Host.ViewChanged(Self);
  end;
end;

function TxeViewFrame.ViewShowsRecords(const aMainRecords: TDynMainRecords): Boolean;
begin
  Result := Length(aMainRecords) = Length(ActiveRecords);
  for var i := Low(ActiveRecords) to High(ActiveRecords) do
    if Result then
      if Assigned(ActiveRecords[i].Element) and Assigned(aMainRecords[i]) then
        Result := ActiveRecords[i].Element.Equals(aMainRecords[i])
      else
        Result := not Assigned(ActiveRecords[i].Element) and not Assigned(aMainRecords[i]);
end;

procedure TxeViewFrame.SetActiveContainer(const aContainer: IwbDataContainer);
begin
  Host.UserActed;
  if Assigned(aContainer) and (ViewOptions.ShowDelay > 0) then begin
    PendingContainer := aContainer;
    PendingMainRecords := nil;
    PendingVersions := nil;
    ShowAfterDelay;
  end else
    DoSetActiveContainer(aContainer);
end;

procedure TxeViewFrame.SetActiveVersions(const aVersions: IxeVersions);
begin
  Host.UserActed;
  if not Assigned(aVersions) then
    DoSetActiveContainer(nil)
  else if ViewOptions.ShowDelay > 0 then begin
    PendingContainer := nil;
    PendingMainRecords := nil;
    PendingVersions := aVersions;
    ShowAfterDelay;
  end else
    DoSetActiveVersions(aVersions);
end;

procedure TxeViewFrame.SetActiveRecord(const aMainRecord: IwbMainRecord);
begin
  Host.UserActed;
  if Assigned(aMainRecord) and (ViewOptions.ShowDelay > 0) then begin
    PendingContainer := nil;
    PendingMainRecords := [aMainRecord];
    PendingVersions := nil;
    ShowAfterDelay;
  end else
    DoSetActiveRecord(aMainRecord);
end;

procedure TxeViewFrame.SetActiveRecord(const aMainRecords: TDynMainRecords);
begin
  Host.UserActed;
  if (Length(aMainRecords) > 0) and (ViewOptions.ShowDelay > 0) then begin
    PendingContainer := nil;
    PendingMainRecords := aMainRecords;
    PendingVersions := nil;
    ShowAfterDelay;
  end else
    DoSetActiveRecord(aMainRecords);
end;

function TxeViewFrame.GetViewNodePositionLabel(aNode: PVirtualNode = nil): string;
var
  Node: PVirtualNode;
begin
  if Assigned(aNode) then
    Node := aNode
  else
    Node := vstView.TopNode;

  while Assigned(Node) and (Node <> vstView.RootNode) do begin
    Result := '\' + vstView.Text[Node, 0, False] + Result;
    Node := Node.Parent;
  end;

  if Length(Result) <> 0 then
    Delete(Result, 1, 1);
end;

procedure TxeViewFrame.SetViewFocusedNode(aNode: PVirtualNode);
begin
  OverrideViewFocusedNode := nil;
  vstView.FocusedNode := aNode;
end;

function TxeViewFrame.GetViewFocusedNode: PVirtualNode;
begin
  if Assigned(OverrideViewFocusedNode) then
    Exit(OverrideViewFocusedNode);
  Result := vstView.FocusedNode;
end;

procedure TxeViewFrame.SetViewNodePositionLabel(const aViewLabel: string);
var
  Node, LabelNode: PVirtualNode;
  s, DefName: string;
  i: integer;
  bFound: Boolean;
begin
  if aViewLabel = '' then
    Exit;

  Node := vstView.GetFirst;

  if not Assigned(Node) then
    Exit;

  LabelNode := nil;

  with TStringList.Create do try
    Delimiter := '\';
    StrictDelimiter := True;
    DelimitedText := aViewLabel;

    for i := 0 to Pred(Count) do begin
      DefName := Strings[i];
      bFound := False;
      while Assigned(Node) do begin
        s := vstView.Text[Node, 0, False];
        if s = DefName then begin
          LabelNode := Node;
          Node := Node.FirstChild;
          bFound := True;
          Break;
        end;
        Node := vstView.GetNextSibling(Node);
      end;

      if not Assigned(Node) or not bFound then
        Break;
    end;
  finally
    Free;
  end;

  if Assigned(LabelNode) then begin
    vstView.TopNode := LabelNode;
    if ViewOptions.StickTo <> '*' then
      vstViewFocusedNode := LabelNode;
    FoundViewLabelNode := LabelNode;
  end;
end;

procedure TxeViewFrame.UpdateColumnWidths;
var
  i              : Integer;
  ColWidth       : Integer;
  AvailableWidth : Integer;
  NewWidth       : Integer;
  MinWidth       : Integer;
  ClientWidth    : Integer;
begin
  if vstView.Header.Columns.Header.States * [
    hsAutoSizing,              // auto size chain is in progess, do not trigger again on WM_SIZE
    hsDragging,                // header dragging is in progress (only if enabled)
    hsColumnWidthTracking,     // column resizing is in progress
    hsColumnWidthTrackPending, // left button is down, user might want to start resize a column
    hsResizing                 // multi column resizing in progress
  ] <> [] then
    Exit;

  vstView.BeginUpdate(True);
  vstView.Header.Columns.BeginUpdate;
  try
    with vstView.Header, Columns do begin
      if Count < 1 then
        Exit;

      if ViewOptions.ColumnFit in [cfText, cfSmart] then
        AutoFitColumns(False, smaAllColumns, 0, 0)
      else
        Columns[0].Width := ViewColumnWidth;

      if Count > 2 then begin

        repeat
          ClientWidth := vstView.ClientWidth;

          if ViewOptions.ColumnFit in [cfAll, cfSmart] then begin
            MinWidth := 0;
            for i := 1 to (Count - 2) do
              Inc(MinWidth, Columns[i].MinWidth);
            AvailableWidth := ClientWidth - Columns[0].Width;
            if MinWidth >= AvailableWidth then begin
              for i := 1 to (Count - 2) do
                Columns[i].Width := Columns[i].MinWidth;
              Break;
            end;
          end;

          if ViewOptions.ColumnFit in [cfText, cfSmart] then begin
            AutoFitColumns(False, smaAllColumns, 1);
            if ViewOptions.ColumnFit = cfSmart then
              for i := 1 to (Count - 2) do
                Columns[i].Width := Max(Columns[i].MinWidth, Min(Columns[i].Width, ClientWidth));
          end;

          ColWidth := 0;
          MinWidth := 0;
          if ViewOptions.ColumnFit = cfSmart then begin
            for i := 0 to (Count - 2) do begin
              Inc(ColWidth, Columns[i].Width);
              Inc(MinWidth, Columns[i].MinWidth);
            end;
            if MinWidth  > ClientWidth then
              ClientWidth := MinWidth;
            if ColWidth > ClientWidth then begin
              Dec(ColWidth, Columns[0].Width);
              AvailableWidth := ClientWidth - Columns[0].Width;
              if AvailableWidth > 0 then begin
                NewWidth := 0;
                for i := 1 to (Count - 3) do
                  with Columns[i] do begin
                    Width := Max(MulDiv(Width, AvailableWidth, ColWidth), MinWidth);
                    Inc(NewWidth, Width);
                  end;
                Columns[Count-2].Width := Pred(AvailableWidth - NewWidth);
              end;
            end;
            Break;
          end else if ViewOptions.ColumnFit = cfText then
            Break;

          if ViewOptions.ColumnFit = cfAll then begin
            ColWidth := (vstView.ClientWidth - Columns[0].Width) div (Count - 2);
            for i := 1 to (Count - 2) do
              Columns[i].Width := ColWidth;
          end else begin
            ColWidth := ViewColumnWidth;
            for i := 1 to Pred(Count) do
              Columns[i].Width := ColWidth;
          end;

        until True;

      end;

      if Count = 2 then begin
        if ViewOptions.ColumnFit in [cfText, cfSmart] then begin
          AutoFitColumns(False, smaAllColumns, 1);
          ColWidth := (vstView.ClientWidth - Columns[0].Width);
          with Columns[1] do
            Width := Min(Width, ColWidth);
        end else
          with Columns[1] do
            Width := Pred(vstView.ClientWidth - Columns[0].Width);
      end;
    end;
  finally
    vstView.Header.Columns.EndUpdate;
    vstView.EndUpdate;
  end;
end;

function TxeViewFrame.ViewCellLink(aNode: PVirtualNode; aColumn: TColumnIndex): IwbElement;
begin
  Result := nil;
  Dec(aColumn);
  if (aColumn < Low(ActiveRecords)) or (aColumn > High(ActiveRecords)) then
    Exit;

  var lCells := ViewCells(aNode);
  if not Assigned(lCells) or not Assigned(lCells[aColumn].Element) then
    Exit;

  Result := wbConflictEditElement(lCells[aColumn]).LinksTo;
  if not Assigned(Result) and (not (vsExpanded in aNode.States) or (lCells[aColumn].Element.Value <> '')) then
    Result := lCells[aColumn].Element.SummaryLinksTo;
  if Assigned(Result) and Result.Equals(ActiveRecord) then
    Result := nil;
end;

function TxeViewFrame.GetUniqueLinksTo(const aNodeDatas: PwbConflictNodeDatas; aNodeCount: Integer): TDynMainRecords;
var
  lRecord: IwbMainRecord;

  function IsKnown(const aRecords: TDynMainRecords): Boolean;
  begin
    for var lOther in aRecords do
      if lOther.Equals(lRecord) then
        Exit(True);
    Result := False;
  end;

begin
  Result := nil;
  for var i := 0 to Pred(aNodeCount) do begin
    var lElement := wbConflictEditElement(aNodeDatas[i]);
    if not Assigned(lElement) or not Supports(lElement.LinksTo, IwbMainRecord, lRecord) then
      Continue;
    lRecord := lRecord.MasterOrSelf;
    if lRecord.OverrideCount > 0 then
      lRecord := lRecord.Overrides[Pred(lRecord.OverrideCount)];
    if not IsKnown(Result) then
      Result := Result + [lRecord];
  end;
end;

procedure TxeViewFrame.AddAtFocus(aTemplate: Integer);
var
  TargetNode                  : PVirtualNode;
  TargetIndex                 : Integer;
  TargetElement               : IwbElement;
  AlignedMemoryIndex          : Integer;
  NewElement                  : IwbElement;
  Control                     : Boolean;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if GetAddElement(TargetNode, TargetIndex, TargetElement, AlignedMemoryIndex) then begin
    if not Host.EditWarn then
      Exit;

    Host.HoldMessages;
    try
      //    vstView.BeginUpdate;
      try
        var lTemplate: IwbElement := nil;
        if aTemplate >= 0 then begin
          var lTemplates := TargetElement.GetAssignTemplates(TargetIndex);
          if aTemplate <= High(lTemplates) then
            lTemplate := lTemplates[aTemplate];
        end;

        if AlignedMemoryIndex >= 0 then
          NewElement := (TargetElement as IwbContainerElementRef).AssignAligned(TargetIndex, AlignedMemoryIndex, lTemplate, False)
        else
          NewElement := TargetElement.Assign(TargetIndex, lTemplate, False);
        if Assigned(NewElement) then
          NewElement.SetToDefaultIfAsCreatedEmpty;

        ActiveRecords[Pred(vstView.FocusedColumn)].UpdateRefs;
        TargetElement := nil;
        Control := GetKeyState(VK_CONTROL) < 0;
        if EditAddedElement or (wbFocusAddedElement xor Control) then begin
          ViewFocusedElement := NewElement;
          EditFocusedViewElement := EditAddedElement;
        end;
        PostResetActiveTree;
      finally
        //      vstView.EndUpdate;
      end;

    finally
      Host.ReleaseMessages;
    end;
  end;
end;

procedure TxeViewFrame.CompareReferencedRow;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Records                     : TDynMainRecords;
begin
  NodeDatas := ViewCells(vstViewFocusedNode);
  if not Assigned(NodeDatas) then
    Exit;
  Records := GetUniqueLinksTo(NodeDatas, Length(ActiveRecords));
  CompareInHistory(Records);
end;

procedure TxeViewFrame.CopyToSelectedRecords;
type
  TDropTarget = record
    Found              : Boolean;
    Index              : Integer;
    Element            : IwbElement;
    AlignedMemoryIndex : Integer;
    Cell               : TwbConflictNodeData;
  end;
var
  Node             : PVirtualNode;
  NodeDatas        : PwbConflictNodeDatas;
  SourceColumn     : Integer;
  SourceElement    : IwbElement;
  i, j             : Integer;
  TargetColumns    : TArray<Integer>;
  Targets          : TArray<TDropTarget>;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  Node := vstViewFocusedNode;
  if not Assigned(Node) then
    Exit;

  SourceColumn := vstView.FocusedColumn;
  if (SourceColumn < 1) or (Pred(SourceColumn) > High(ActiveRecords)) then
    Exit;

  NodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;

  SourceElement := NodeDatas[Pred(SourceColumn)].Element;

  if not Assigned(SourceElement) then
    Exit;

  SetLength(Targets, Length(ActiveRecords));
  for i := Low(Targets) to High(Targets) do
    if (i <> Pred(SourceColumn)) and Assigned(ActiveRecords[i].Element) then begin
      var lNode := Node;
      Targets[i].Found := GetTargetElement(vstView, lNode, Succ(i), Targets[i].Index, Targets[i].Element,
        Targets[i].AlignedMemoryIndex);
      Targets[i].Cell := ActiveRecords[i];
    end;

  with TfrmFileSelect.Create(Self) do try

    Caption := 'Which records should this value be copied to?';

    for i := Low(ActiveRecords) to High(ActiveRecords) do
      if i <> Pred(SourceColumn) then
        if Assigned(ActiveRecords[i].Element) and Targets[i].Found and (Targets[i].Element <> SourceElement) then begin
          var lTarget := Targets[i].Element;
          var lSource := SourceElement;
          wbConflictSettleAssign(Targets[i].Index, lTarget, lSource);
          if lTarget.CanAssign(Targets[i].Index, lSource, True) then
            CheckListBox1.AddItem(ActiveRecords[i].Element.Name, Pointer(i));
        end;
    if CheckListBox1.Count < 1 then begin
      ShowMessage('None of the compared records can receive this copy.');
      Exit;
    end;
    CheckListBox1.CheckAll(cbChecked);

    if ShowModal <> mrOk then
      Exit;

    j := 0;
    SetLength(TargetColumns, CheckListBox1.Count);
    for i := 0 to Pred(CheckListBox1.Count) do
      if CheckListBox1.Checked[i] then begin
        TargetColumns[j] := Integer(CheckListBox1.Items.Objects[i]) + 1;
        Inc(j);
      end;

  finally
    Free;
  end;

  SetLength(TargetColumns, j);
  if j < 1 then
    Exit;
  if not Host.EditWarn then
    Exit;

  for i := Low(TargetColumns) to High(TargetColumns) do begin
    var lTarget := Targets[Pred(TargetColumns[i])];
    if lTarget.Found then
      PerformDrop(lTarget.Element, lTarget.Index, lTarget.AlignedMemoryIndex, lTarget.Cell, SourceElement);
  end;

  ViewFocusedElement := SourceElement;
  EditFocusedViewElement := False;
  PostResetActiveTree;
end;

procedure TxeViewFrame.MoveElementDown;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not Host.EditWarn then
        Exit;

      Host.HoldMessages;
      try
        Element.MoveDown;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        ResetActiveTree;
      finally
        Host.ReleaseMessages;
      end;
    end;
  end;
end;

procedure TxeViewFrame.MoveElementUp;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not Host.EditWarn then
        Exit;

      Host.HoldMessages;
      try
        Element.MoveUp;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        ResetActiveTree;
      finally
        Host.ReleaseMessages;
      end;
    end;
  end;
end;

procedure TxeViewFrame.EditElement;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
  EditValue                   : string;
  lString                     : string;
  NamedDef                    : IwbNamedDef;
  IntegerDef                  : IwbIntegerDef;
  Flags                       : IwbFlagsDef;
  i                           : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  var lColumn := Pred(vstView.FocusedColumn);
  if Assigned(NodeDatas) and (lColumn >= 0) and (lColumn <= High(ActiveRecords)) then begin
    var lColumnCell := ActiveRecords[lColumn];
    var lRow: TArray<IwbElement>;
    SetLength(lRow, Length(ActiveRecords));
    for var c := Low(lRow) to High(lRow) do
      lRow[c] := wbConflictEditElement(NodeDatas[c]);
    var lPath := vstView.Path(vstViewFocusedNode, 0, '\');
    var lMaster := ActiveMaster;
    Element := lRow[lColumn];
    if Assigned(Element) then begin
      if not Host.EditWarn then
        Exit;

      EditValue := Element.EditValue;

      // for Flags, try to get the enclosed value
      if Supports(Element.Def, IwbSubRecordDef) then
        NamedDef := (Element.Def as IwbSubrecordDef).Value
      else
        NamedDef := Element.Def;

      // flags editor
      if Supports(NamedDef, IwbIntegerDef, IntegerDef) and
        Supports(IntegerDef.Formater[Element], IwbFlagsDef, Flags) then begin

        with TfrmFileSelect.Create(Self) do try
          Caption := 'Edit Value';

          for i := 0 to Pred(Flags.FlagCount) do begin
            if Flags.FlagDontShow[Element, i] then
              CheckListBox1.AddItem('', nil)
            else
              CheckListBox1.AddItem(Flags.Flags[i, False], nil);
            CheckListBox1.Checked[i] := (i < Length(EditValue)) and (EditValue[i+1] = '1');
          end;

          if ShowModal = mrOK then begin
            if Length(EditValue) < CheckListBox1.Items.Count then
              EditValue := EditValue + StringOfChar('0', CheckListBox1.Items.Count - Length(EditValue));
            for i := 0 to Pred(CheckListBox1.Items.Count) do
              if CheckListBox1.Checked[i] then
                EditValue[i+1] := '1'
              else
                EditValue[i+1] := '0';
          end;
        finally
          Free;
        end;

      end

      // localization editor
      else if Element._File.IsLocalized and Assigned(Element.ValueDef) and (Element.ValueDef.DefType = dtLString) and
        (Element.StringID <> 0) and xeContext.LocalizationHandler.GetValue(Element.StringID, Element, lString) then begin
        with TfrmLocalization.Create(Self) do try
          EditValue(ExtractFileName(xeContext.LocalizationHandler.GetLocalizationFileNameByElement(Element)), Element.StringID);
          ShowModal;
        finally
          Free;
        end;
        vstView.Invalidate;
        Exit;
      end

      else if Assigned(Element.ResolvedValueDef) and Element.IsEditable and
        (Element.ResolvedValueDef.DefType in [dtInteger, dtFlag, dtFloat, dtGuid]) then begin
        if not InputQuery('Edit Value', 'Please change the value:', EditValue) then
          Exit;
      end

      // element editor
      else begin
        with TfrmViewElements.Create(Self) do
        try
          Caption := lPath;
          Settings := Host.Settings;

          if Assigned(lMaster) then
            Caption := lMaster.Name + '\' + Caption;

          for var lIndex := Low(lRow) to High(lRow) do begin
            var lNodeElement := lRow[lIndex];
            if Assigned(lNodeElement) then
              AddElement(lNodeElement, lColumn = lIndex, lNodeElement.IsEditable and Host.TranslationAllows(lNodeElement));
          end;

          ShowModal;
        finally
          Free;
        end;

        lColumnCell.UpdateRefs;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        PostResetActiveTree;
        Exit;
      end;

      if xeContext.Settings.ConvertIntFormID and wbHoldsFormIDText(Element) then
      begin
        var tmp: Integer;
        if not StartsText('0', EditValue) and not StartsText('0x', EditValue) then
          if TryStrToInt(EditValue, tmp) then
            EditValue := IntToHex(tmp, 8);

        if StartsText('0x', EditValue) then
          EditValue := ReplaceText(EditValue, '0x', '');
      end;

      Element.EditValue := EditValue;
      lColumnCell.UpdateRefs;
      ViewFocusedElement := Element;
      EditFocusedViewElement := False;
      Element := nil;
      PostResetActiveTree;
    end;
  end;
end;

procedure TxeViewFrame.SetElementToDefault;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not Host.EditWarn then
        Exit;

      Element.SetToDefault;
      ActiveRecords[Pred(vstView.FocusedColumn)].UpdateRefs;
      ViewFocusedElement := Element;
      EditFocusedViewElement := False;
      Element := nil;
      PostResetActiveTree;
    end;
  end;
end;

procedure TxeViewFrame.NextMember;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not Host.EditWarn then
        Exit;

      ViewFocusedElement := Element.NextMember;
      EditFocusedViewElement := False;
      PostResetActiveTree;
    end;
  end;
end;

procedure TxeViewFrame.PreviousMember;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not Host.EditWarn then
        Exit;

      ViewFocusedElement := Element.PreviousMember;
      EditFocusedViewElement := False;
      PostResetActiveTree;
    end;
  end;
end;

procedure TxeViewFrame.RemoveElement;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
  NextNode                    : PVirtualNode;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
    if not Host.EditWarn then
      Exit;

  Host.HoldMessages;
  try
    NodeDatas := ViewCells(vstViewFocusedNode);
    NextNode := vstView.GetNextVisibleSibling(vstViewFocusedNode);
    if not Assigned(NextNode) then
      NextNode := vstView.GetPreviousVisibleSibling(vstViewFocusedNode);
    if not Assigned(NextNode) then begin
      NextNode := vstViewFocusedNode.Parent;
      if vstView.RootNode = NextNode then
        NextNode := nil;
    end;

    if Assigned(NodeDatas) then begin
      Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
      if Assigned(Element) then begin

        if Assigned(NextNode) then begin
          NodeDatas := ViewCells(NextNode);
          ViewFocusedElement := NodeDatas[Pred(vstView.FocusedColumn)].Element;
          EditFocusedViewElement := False;
        end;

        Element.Remove;
        ActiveRecords[Pred(vstView.FocusedColumn)].UpdateRefs;
        Element := nil;
        PostResetActiveTree;
      end;
    end;
  finally
    Host.ReleaseMessages;
  end;
end;

procedure TxeViewFrame.ClearElement;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
  NextNode                    : PVirtualNode;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
    if not Host.EditWarn then
      Exit;

  Host.HoldMessages;
  try
    NodeDatas := ViewCells(vstViewFocusedNode);
    NextNode := vstView.GetNextVisibleSibling(vstViewFocusedNode);
    if not Assigned(NextNode) then
      NextNode := vstView.GetPreviousVisibleSibling(vstViewFocusedNode);
    if not Assigned(NextNode) then begin
      NextNode := vstViewFocusedNode.Parent;
      if vstView.RootNode = NextNode then
        NextNode := nil;
    end;

    if Assigned(NodeDatas) then begin
      Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
      if Assigned(Element) then begin

        if Assigned(NextNode) then begin
          NodeDatas := ViewCells(NextNode);
          ViewFocusedElement := NodeDatas[Pred(vstView.FocusedColumn)].Element;
          EditFocusedViewElement := False;
        end;

        Element.Clear;
        ActiveRecords[Pred(vstView.FocusedColumn)].UpdateRefs;
        Element := nil;
        PostResetActiveTree;
      end;
    end;
  finally
    Host.ReleaseMessages;
  end;
end;

procedure TxeViewFrame.RemoveFromSelectedRecords;
var
  NodeDatas                   : PwbConflictNodeDatas;
  Element                     : IwbElement;
  i                           : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    var lRow: TArray<IwbElement>;
    var lRecords: TArray<IwbElement>;
    SetLength(lRow, Length(ActiveRecords));
    SetLength(lRecords, Length(ActiveRecords));
    for i := Low(lRow) to High(lRow) do begin
      lRow[i] := NodeDatas[i].Element;
      lRecords[i] := ActiveRecords[i].Element;
    end;
    for i := Low(lRow) to High(lRow) do begin
      Element := lRow[i];
      if Assigned(Element) and Element.IsRemovable then begin
        if not Host.EditWarn then
          Exit;
        Element.Remove;
        (lRecords[i] as IwbMainRecord).UpdateRefs;
        Element := nil;
        lRow[i] := nil;
      end;
    end;
  end;
  PostResetActiveTree;
end;

procedure TxeViewFrame.SortRecords;
var
  NodeDatas                   : PwbConflictNodeDatas;
  sl                          : TStringList;
  i                           : integer;
  Element                     : IwbElement;
  Recs                        : TDynMainRecords;
  OffsetXY                    : TPoint;
begin
  NodeDatas := ViewCells(vstViewFocusedNode);
  if not Assigned(NodeDatas) then
    Exit;

  sl := TStringList.Create;
  try
    Assert(Length(ActiveRecords) = Length(CompareRecords));

    for i := Low(ActiveRecords) to High(ActiveRecords) do begin
      Element := NodeDatas[i].Element;
      if Assigned(Element) then
        sl.AddObject(Element.DisplaySortKey[True], Pointer(i))
      else
        sl.AddObject('', Pointer(i));
    end;

    Assert(Length(ActiveRecords) = sl.Count);

    sl.CustomSort(CompareViewRow);
    SetLength(Recs, Length(CompareRecords));
    for i := 0 to Pred(sl.Count) do
      Recs[i] := CompareRecords[Integer(sl.Objects[i])];
  finally
    sl.Free;
  end;

  vstView.BeginUpdate;
  try
    OffsetXY := vstView.OffsetXY;
    DoSetActiveRecord(Recs);
    vstView.OffsetXY := OffsetXY;
  finally
    vstView.EndUpdate;
  end;
end;

{ THistoryPlace }

procedure THistoryPlace.Keep(aView: TxeViewFrame);
begin
  var lTree := aView.vstView;
  hpOffset := lTree.OffsetXY;
  hpHadFocus := Assigned(lTree.FocusedNode);
  hpColumn := lTree.FocusedColumn;
  if hpHadFocus then
    hpRect := lTree.GetDisplayRect(lTree.FocusedNode, hpColumn, False);
  SetLength(hpWidths, lTree.Header.Columns.Count);
  for var i := Low(hpWidths) to High(hpWidths) do
    hpWidths[i] := lTree.Header.Columns[i].Width;
end;

procedure THistoryPlace.Restore(aView: TxeViewFrame);
begin
  var lTree := aView.vstView;
  if lTree.Header.Columns.Count <> Length(hpWidths) then
    Exit;
  for var i := Low(hpWidths) to High(hpWidths) do
    lTree.Header.Columns[i].Width := hpWidths[i];
  lTree.UpdateScrollBars(False);
  lTree.OffsetXY := hpOffset;
  if hpHadFocus then begin
    var lNode := lTree.GetNodeAt(hpRect.Left + 2, hpRect.Top + 2);
    if Assigned(lNode) then
      lTree.FocusedNode := lNode;
  end;
  lTree.FocusedColumn := hpColumn;
  lTree.OffsetXY := hpOffset;
end;

{ THistoryEntry }

constructor THistoryEntry.Create(aView: TxeViewFrame);
begin
  heView := aView;
  inherited Create;
end;

function THistoryEntry.CanShow: Boolean;
begin
  Result := True;
end;

procedure THistoryEntry.Show;
begin
  heView.LockOutPinned;
  try
    DoShow;
  finally
    heView.UnLockOutPinned;
  end;
end;

{ TTabHistoryEntry }

constructor TTabHistoryEntry.Create(aView: TxeViewFrame; aPage: TObject);
begin
  tiPage := aPage;
  inherited Create(aView);
end;

procedure TTabHistoryEntry.DoShow;
begin
  heView.DropPendingView;
  heView.Host.ShowPage(heView, xpOther, tiPage);
end;

{ TCompareRecordsHistoryEntry }

constructor TCompareRecordsHistoryEntry.Create(aView: TxeViewFrame; const aCompareRecords: TDynMainRecords);
begin
  crRecords := Copy(aCompareRecords);
  inherited Create(aView);
end;

function TCompareRecordsHistoryEntry.CanShow: Boolean;
begin
  Result := Length(RecordsInFiles(crRecords)) > 1;
end;

procedure TCompareRecordsHistoryEntry.DoShow;
begin
  var lRecords := RecordsInFiles(crRecords);
  if heView.vfFollows then
    heView.vfNavigation.SelectRecords(lRecords);
  heView.DoSetActiveRecord(lRecords);
  heView.Host.ShowPage(heView, xpView);
end;

constructor TCompareRecordsPosHistoryEntry.Create(aView: TxeViewFrame; const aCompareRecords: TDynMainRecords);
begin
  crpPlace.Keep(aView);
  inherited Create(aView, aCompareRecords);
end;

procedure TCompareRecordsPosHistoryEntry.DoShow;
begin
  inherited;
  if Length(RecordsInFiles(crRecords)) = Length(crRecords) then
    crpPlace.Restore(heView);
end;

{ TMainRecordHistoryEntry }

constructor TMainRecordHistoryEntry.Create(aView: TxeViewFrame; const aMainRecord: IwbMainRecord);
begin
  mrRecord := aMainRecord;
  inherited Create(aView);
end;

function TMainRecordHistoryEntry.CanShow: Boolean;
begin
  Result := Assigned(mrRecord._File);
end;

function TMainRecordHistoryEntry.Page: TxePage;
begin
  Result := xpView;
end;

procedure TMainRecordHistoryEntry.DoShow;
begin
  if heView.vfFollows then
    heView.vfNavigation.SelectRecords([mrRecord]);
  heView.DoSetActiveRecord(mrRecord);
  heView.Host.ShowPage(heView, Page);
end;

{ TMainRecordRefByHistoryEntry }

function TMainRecordRefByHistoryEntry.Page: TxePage;
begin
  Result := xpReferencedBy;
end;

{ TMainRecordPosHistoryEntry }

constructor TMainRecordPosHistoryEntry.Create(aView: TxeViewFrame; const aMainRecord: IwbMainRecord);
begin
  mrpPlace.Keep(aView);
  inherited Create(aView, aMainRecord);
end;

procedure TMainRecordPosHistoryEntry.DoShow;
begin
  inherited;
  mrpPlace.Restore(heView);
end;

{ TMainRecordElementHistoryEntry }

constructor TMainRecordElementHistoryEntry.Create(aView: TxeViewFrame; const aMainRecord: IwbMainRecord; const aElement: IwbElement);
begin
  mreElement := aElement;
  inherited Create(aView, aMainRecord);
end;

procedure TMainRecordElementHistoryEntry.DoShow;
begin
  heView.ViewFocusedElement := mreElement;
  heView.EditFocusedViewElement := False;
  heView.NodeForViewFocusedElement := nil;
  heView.ColumnForViewFocusedElement := NoColumn;

  try
    inherited;
    if not Assigned(heView.NodeForViewFocusedElement) and Assigned(heView.ViewFocusedElement) and heView.ViewFocusedElement.Equals(mreElement) then
      heView.ResetActiveTree;
  finally
    heView.ViewFocusedElement := nil;
  end;

  if Assigned(heView.NodeForViewFocusedElement) then begin
    heView.vstViewFocusedNode := heView.NodeForViewFocusedElement;
    if heView.ColumnForViewFocusedElement <> NoColumn then
      heView.vstView.FocusedColumn := heView.ColumnForViewFocusedElement;
    heView.vstView.TopNode := heView.vstViewFocusedNode;
    heView.vstView.ScrollIntoView(heView.vstView.FocusedColumn, True, heView.vstViewFocusedNode);
  end;
end;

end.
