{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeMainForm;

{$I xeDefines.inc}

interface

uses
  System.Actions,
  System.Generics.Collections,
  System.Generics.Defaults,
  System.IniFiles,
  System.SysUtils,
  System.Classes,

  Vcl.ActnList,
  Vcl.Buttons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,

  Winapi.ActiveX,
  Winapi.Messages,
  Winapi.Windows,

  FileContainer,

  JvBalloonHint,
  JvComponentBase,

  SynMemo,

  VirtualTrees,
  VirtualTrees.AncestorVCL,
  VirtualTrees.BaseAncestorVCL,
  VirtualTrees.BaseTree,
  VirtualTrees.Types,
  VirtualEditTree,

  wbDataFormat,
  wbHash,
  wbInterface,
  wbConflict,
  wbLoadOrder,
  wbModGroups,

{$IFDEF XE_TEST_CONTROL_POINTS}
  xeTestHost,
{$ENDIF}
  xeScriptHost;

const
  DefaultInterval             = 1 / 24 / 6; // 10 minutes
  MaxSaveListCount            = 5;
  ScriptSelfTerminated        = 'Script terminated itself, Result=';

type
  TDynBooleans = array of Boolean;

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

  TViewNodeFlag = TwbConflictNodeFlag;
  TViewNodeFlags = TwbConflictNodeFlags;

  PViewNodeData = PwbConflictNodeData;
  TViewNodeData = TwbConflictNodeData;

  PSpreadSheetNodeData = ^TSpreadSheetNodeData;
  TSpreadSheetNodeData = record
    Element: IwbElement;
  end;

  TViewNodeDatas = TwbConflictNodeDatas;
  PViewNodeDatas = PwbConflictNodeDatas;

  TDynViewNodeDatas = TwbDynConflictNodeDatas;

  TFieldConflictProc = TwbFieldConflictProc;

  TSpreadSheetNodeDatas = array[Word] of TSpreadSheetNodeData;
  PSpreadSheetNodeDatas = ^TSpreadSheetNodeDatas;

  TDynSpreadSheetNodeDatas = array of TSpreadSheetNodeData;

  TwbPluggyLinkState = (
    plsNone,
    plsReference,
    plsBase,
    plsInventory,
    plsEnchantment,
    plsSpell
  );

  TPluggyLinkThread = class;

  TwbThread = class(TThread);

  TwbCheckGitHubReleaseThread = class(TwbThread)
    procedure Execute; override; final;
  end;

  TwbCheckNexusModsReleaseThread = class(TwbThread)
    procedure Execute; override; final;
  end;

  TxeSettingsFile = class(TMemIniFile)
  private
    sfReport      : TwbSaveMessageProc;
    sfWriteFailed : Boolean;
  public
    constructor Create(const aFileName: string; const aReport: TwbSaveMessageProc); overload;
    procedure UpdateFile; override; final;
  end;

  TwbSaveResult = (srAllDone, srNothingToDo, srAbort, srError);

  TwbSeqFileResult = (sfrFailed, sfrSkipped, sfrCreated);

  TRefByListItem = class
  public
    Name: string;
    Signature: string;
    FileName: string;
    LoadOrderFormID: string;
    RawFileName: string;
    Data: Pointer;
  end;

  TfrmMain = class(TForm)
    vstNav: TVirtualEditTree;
    splElements: TSplitter;
    pgMain: TPageControl;
    tbsView: TTabSheet;
    tbsMessages: TTabSheet;
    tmrStartup: TTimer;
    tmrMessages: TTimer;
    vstView: TVirtualEditTree;
    stbMain: TStatusBar;
    pnlClient: TPanel;
    pnlRight: TPanel;
    pmuNav: TPopupMenu;
    mniNavFilterRemove: TMenuItem;
    mniNavFilterApply: TMenuItem;
    mniNavFilterApplySelected: TMenuItem;
    tbsInfo: TTabSheet;
    mniNavCheckForErrors: TMenuItem;
    tbsReferencedBy: TTabSheet;
    vstReferencedBy: TVirtualEditTree;
    N1: TMenuItem;
    mniNavChangeFormID: TMenuItem;
    mniNavChangeName: TMenuItem;
    pmuView: TPopupMenu;
    mniViewEdit: TMenuItem;
    mniNavChangeReferencingRecords: TMenuItem;
    mniViewRemove: TMenuItem;
    mniViewClear: TMenuItem;
    N2: TMenuItem;
    mniNavBuildRef: TMenuItem;
    mniViewAdd: TMenuItem;
    mniNavRemove: TMenuItem;
    pnlTop: TPanel;
    bnBack: TSpeedButton;
    bnForward: TSpeedButton;
    lblPath: TEdit;
    ActionList1: TActionList;
    acBack: TAction;
    acForward: TAction;
    N3: TMenuItem;
    mniNavCompareTo: TMenuItem;
    mniNavCreateDeltaPatch: TMenuItem;
    odModule: TOpenDialog;
    tbsWEAPSpreadsheet: TTabSheet;
    vstSpreadSheetWeapon: TVirtualEditTree;
    tbsARMOSpreadsheet: TTabSheet;
    tbsAMMOSpreadsheet: TTabSheet;
    vstSpreadsheetArmor: TVirtualEditTree;
    vstSpreadSheetAmmo: TVirtualEditTree;
    pmuSpreadsheet: TPopupMenu;
    mniSpreadsheetRebuild: TMenuItem;
    mniNavAdd: TMenuItem;
    mniNavAddMasters: TMenuItem;
    pmuViewHeader: TPopupMenu;
    mniViewHeaderCopyAsOverride: TMenuItem;
    mniViewHeaderCopyAsOverrideWithOverwriting: TMenuItem;
    mniViewHeaderDeepCopyAsOverride: TMenuItem;
    mniViewHeaderDeepCopyAsOverrideWithOverwriting: TMenuItem;
    mniViewHeaderCopyAsNewRecord: TMenuItem;
    mniNavCopyAsOverride: TMenuItem;
    mniNavCopyAsOverrideWithOverwrite: TMenuItem;
    mniNavDeepCopyAsOverrideWithOverwriting: TMenuItem;
    mniNavCopyAsNewRecord: TMenuItem;
    mniViewHeaderRemove: TMenuItem;
    mniViewHeaderCopyAsWrapper: TMenuItem;
    mniViewHeaderUnhideAll: TMenuItem;
    mniNavCopyAsWrapper: TMenuItem;
    mniViewCopyToSelectedRecords: TMenuItem;
    mniViewCopyMultipleToSelectedRecords: TMenuItem;
    N4: TMenuItem;
    N6: TMenuItem;
    mniNavCompareSelected: TMenuItem;
    mniViewSort: TMenuItem;
    tmrCheckUnsaved: TTimer;
    mniViewRemoveFromSelected: TMenuItem;
    pnlNav: TPanel;
    pnlNavContent: TPanel;
    pnlSearch: TPanel;
    pnlNavTopFormID: TPanel;
    edFormIDSearch: TLabeledEdit;
    pnlNavTopEditorID: TPanel;
    edEditorIDSearch: TLabeledEdit;
    mniSpreadsheetCompareSelected: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    mniViewHideNoConflict: TMenuItem;
    mniNavSortMasters: TMenuItem;
    mniNavCleanMasters: TMenuItem;
    ColumnWidths1: TMenuItem;
    mniViewColumnWidthStandard: TMenuItem;
    mniViewColumnWidthFitAll: TMenuItem;
    mniViewColumnWidthFitText: TMenuItem;
    mniViewColumnWidthFitSmart: TMenuItem;
    N10: TMenuItem;
    mniNavHidden: TMenuItem;
    N11: TMenuItem;
    mniViewHeaderHidden: TMenuItem;
    mniViewCompareReferencedRow: TMenuItem;
    mniNavBuildReachable: TMenuItem;
    mniNavCleanupInjected: TMenuItem;
    pmuNavHeaderPopup: TPopupMenu;
    mniNavHeaderFiles: TMenuItem;
    mniNavHeaderFilesDefault: TMenuItem;
    mniNavHeaderFilesLoadOrder: TMenuItem;
    mniNavHeaderFilesFileName: TMenuItem;
    N12: TMenuItem;
    mniViewMoveUp: TMenuItem;
    mniViewMoveDown: TMenuItem;
    mniNavBatchChangeReferencingRecords: TMenuItem;
    odCSV: TOpenDialog;
    mniNavDeepCopyAsOverride: TMenuItem;
    TabSheet2: TTabSheet;
    DisplayPanel: TPanel;
    N5: TMenuItem;
    mniNavCellChildPers: TMenuItem;
    mniNavCellChildTemp: TMenuItem;
    mniNavCellChildNotVWD: TMenuItem;
    mniNavCellChildVWD: TMenuItem;
    pmuRefBy: TPopupMenu;
    mniRefByNotVWD: TMenuItem;
    mniRefByVWD: TMenuItem;
    mniNavRemoveIdenticalToMaster: TMenuItem;
    mniNavRemoveIdenticalToMasterObsolete: TMenuItem;
    N14: TMenuItem;
    mniRefByCopyOverrideInto: TMenuItem;
    mniRefByCopyOverrideIntoWithOverwriting: TMenuItem;
    mniRefByDeepCopyOverrideInto: TMenuItem;
    mniRefByDeepCopyOverrideIntoWithOverwriting: TMenuItem;
    mniRefByCopyAsNewInto: TMenuItem;
    mniNavSetVWDAuto: TMenuItem;
    mniNavSetVWDAutoInto: TMenuItem;
    N15: TMenuItem;
    mniNavGenerateLOD: TMenuItem;
    N16: TMenuItem;
    mniNavTest: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    mniNavCheckForCircularLeveledLists: TMenuItem;
    mniMainPluggyLink: TMenuItem;
    mniMainPluggyLinkDisabled: TMenuItem;
    mniMainPluggyLinkReference: TMenuItem;
    mniMainPluggyLinkBaseObject: TMenuItem;
    mniMainPluggyLinkInventory: TMenuItem;
    mniMainPluggyLinkSpell: TMenuItem;
    mniMainPluggyLinkEnchantment: TMenuItem;
    mniNavBanditFix: TMenuItem;
    N20: TMenuItem;
    mniRefByRemove: TMenuItem;
    mniNavRaceLVLIs: TMenuItem;
    mniRefByCopyDisabledOverrideInto: TMenuItem;
    mniNavCopyAsSpawnRateOverride: TMenuItem;
    pmuNavAdd: TPopupMenu;
    mniNavUndeleteAndDisableReferences: TMenuItem;
    mniNavUndeleteAndDisableReferencesObsolete: TMenuItem;
    mniNavMarkModified: TMenuItem;
    mniNavApplyFixups: TMenuItem;
    mniNavCreateMergedPatch: TMenuItem;
    mniNavCopyIdle: TMenuItem;
    mniNavRenumberFormIDsFrom: TMenuItem;
    mniNavCompactFormIDs: TMenuItem;
    mniNavCompactFormIDsMedium: TMenuItem;
    mniNavRenumberFormIDsInject: TMenuItem;
    mniNavMergeIntoMaster: TMenuItem;
    tmrGenerator: TTimer;
    mniNavLocalizationSwitch: TMenuItem;
    mniNavLocalization: TMenuItem;
    mniMainLocalizationEditor: TMenuItem;
    mniMainLocalization: TMenuItem;
    mniMainLocalizationLanguage: TMenuItem;
    mniNavFilterForCleaning: TMenuItem;
    mniNavFilterForCleaningSelected: TMenuItem;
    mniNavFilterForCleaningObsolete: TMenuItem;
    mniNavFilterForCleaningSelectedObsolete: TMenuItem;
    mniNavCreateSEQFile: TMenuItem;
    mniNavApplyScript: TMenuItem;
    mniNavOptions: TMenuItem;
    mniNavLogAnalyzer: TMenuItem;
    mniNavOther: TMenuItem;
    N13: TMenuItem;
    mniRefByMarkModified: TMenuItem;
    mniViewNextMember: TMenuItem;
    mniViewPreviousMember: TMenuItem;
    mniViewHeaderJumpTo: TMenuItem;
    acScript: TAction;
    mniNavFilterConflicts: TMenuItem;
    mniNavFilterConflictsSelected: TMenuItem;
    mniModGroups: TMenuItem;
    mniModGroupsEnabled: TMenuItem;
    mniModGroupsDisabled: TMenuItem;
    mniMasterAndLeafs: TMenuItem;
    mniMasterAndLeafsEnabled: TMenuItem;
    mniMasterAndLeafsDisabled: TMenuItem;
    mniNavOtherCodeSiteLogging: TMenuItem;
    mniNavLOManagersDirtyInfo: TMenuItem;
    N19: TMenuItem;
    mniViewStick: TMenuItem;
    mniViewStickAuto: TMenuItem;
    mniViewStickSelected: TMenuItem;
    mniViewSetToDefault: TMenuItem;
    mniRefByCompareSelected: TMenuItem;
    N33: TMenuItem;
    mniRefByApplyScript: TMenuItem;
    pmuMessages: TPopupMenu;
    mniMessagesAutoscroll: TMenuItem;
    mniMessagesClear: TMenuItem;
    N21: TMenuItem;
    mniMessagesSaveSelected: TMenuItem;
    pnlNavBottom: TPanel;
    edFileNameFilter: TLabeledEdit;
    pnlViewTop: TPanel;
    lblFilterHint: TLabel;
    N22: TMenuItem;
    mniViewModGroupsReload: TMenuItem;
    N23: TMenuItem;
    mniNavCreateModGroup: TMenuItem;
    mniNavUpdateCRCModGroups: TMenuItem;
    N24: TMenuItem;
    mniViewCreateModGroup: TMenuItem;
    mniNavEditModGroup: TMenuItem;
    mniNavDeleteModGroups: TMenuItem;
    tmrUpdateColumnWidths: TTimer;
    tmrPendingSetActive: TTimer;
    fpnlViewFilter: TFlowPanel;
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
    pnlViewTopLegend: TPanel;
    bnLegend: TSpeedButton;
    bnMainMenu: TSpeedButton;
    bnHelp: TSpeedButton;
    bnVideos: TSpeedButton;
    bnNexusMods: TSpeedButton;
    bnGitHub: TSpeedButton;
    bnDiscord: TSpeedButton;
    bnPatreon: TSpeedButton;
    bnKoFi: TSpeedButton;
    bnPayPal: TSpeedButton;
    jbhPatreon: TJvBalloonHint;
    jbhGitHub: TJvBalloonHint;
    jbhNexusMods: TJvBalloonHint;
    N25: TMenuItem;
    N26: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N29: TMenuItem;
    tbsWhatsNew: TTabSheet;
    pmuMain: TPopupMenu;
    mniMainOptions: TMenuItem;
    N30: TMenuItem;
    fcWhatsNew: TFileContainer;
    N31: TMenuItem;
    mniMainSave: TMenuItem;
    jbhSave: TJvBalloonHint;
    tmrShutdown: TTimer;
    mniMarkallfileswithoutONAMasmodified: TMenuItem;
    mniNavHeaderINFO: TMenuItem;
    mniNavHeaderINFObyFormID: TMenuItem;
    mniNavHeaderINFObyPreviousINFO: TMenuItem;
    pnlBtn: TPanel;
    pmuBtnMenu: TPopupMenu;
    mniBtnShrinkButtons: TMenuItem;
    mniViewClipboard: TMenuItem;
    mniViewClipboardSeparator: TMenuItem;
    mniCopyPathToClipboard: TMenuItem;
    mniCopyFullPathToClipboard: TMenuItem;
    mniCopyIndexedPathToClipboard: TMenuItem;
    mniClipboardSeparator: TMenuItem;
    mniCopyNameToClipboard: TMenuItem;
    mniCopyDisplayNameToClipboard: TMenuItem;
    mniCopyShortNameToClipboard: TMenuItem;
    mniCopySignatureToClipboard: TMenuItem;
    mniCopyPathNameToClipboard: TMenuItem;
    N32: TMenuItem;
    mniCreateNewFile: TMenuItem;
    pnlCancel: TPanel;
    btnCancel: TButton;
    bnPinned: TSpeedButton;
    cbRegExFilter: TCheckBox;
    pnlReferencedByTop: TPanel;
    fpnlReferencedByFilter: TFlowPanel;
    lblReferencedByFilterName: TLabel;
    edReferencedByFilterName: TEdit;
    cobReferencedByFilter: TComboBox;
    lblReferencedByFilterSignature: TLabel;
    edReferencedByFilterSignature: TEdit;
    lblReferencedByFilterFileName: TLabel;
    edReferencedByFilterFileName: TEdit;
    tmrReferencedByFilterApply: TTimer;
    tmrViewFilterApply: TTimer;
    N34: TMenuItem;
    mniViewHeaderCopyModuleName: TMenuItem;
    mniViewHeaderCopyLoadOrderFormID: TMenuItem;
    mniViewHeaderClipboard: TMenuItem;
    mniViewHeaderCopyName: TMenuItem;

    {--- Form ---}
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);

    procedure splElementsMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

    {--- pgMain ---}
    procedure tbsMessagesShow(Sender: TObject);
    procedure tbsViewShow(Sender: TObject);
    procedure tbsSpreadsheetShow(Sender: TObject);

    {--- Timer ---}
    procedure tmrStartupTimer(Sender: TObject);
    procedure tmrMessagesTimer(Sender: TObject);
    procedure tmrCheckUnsavedTimer(Sender: TObject);

    {--- vstReferencedBy ---}
    procedure vstReferencedByDblClick(Sender: TObject);
    procedure vstReferencedByKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

    {--- edFormIDSearch ---}
    procedure edFormIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edFormIDSearchChange(Sender: TObject);
    procedure edFormIDSearchEnter(Sender: TObject);

    {--- edEditorIDSearch ---}
    procedure edEditorIDSearchChange(Sender: TObject);
    procedure edEditorIDSearchEnter(Sender: TObject);
    procedure edEditorIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

    {--- vstNav ---}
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
    procedure vstNavPaintText(Sender: TBaseVirtualTree; const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType);

    {--- pmuNavPopup ---}
    procedure pmuNavPopup(Sender: TObject);
    procedure mniNavAddClick(Sender: TObject);
    procedure mniNavAddMastersClick(Sender: TObject);
    procedure mniNavCleanMastersClick(Sender: TObject);
    procedure mniNavSortMastersClick(Sender: TObject);
    procedure mniNavBatchChangeReferencingRecordsClick(Sender: TObject);
    procedure mniNavBuildReachableClick(Sender: TObject);
    procedure mniNavBuildRefClick(Sender: TObject);
    procedure mniNavChangeFormIDClick(Sender: TObject);
    procedure mniNavChangeNameClick(Sender: TObject);
    procedure mniNavChangeReferencingRecordsClick(Sender: TObject);
    procedure mniNavCheckForErrorsClick(Sender: TObject);
    procedure mniNavCleanupInjectedClick(Sender: TObject);
    procedure mniNavCellChild(Sender: TObject);
    procedure mniNavCompareSelectedClick(Sender: TObject);
    procedure mniNavCompareToClick(Sender: TObject);
    procedure mniNavCreateDeltaPatchClick(Sender: TObject);
    procedure mniNavCopyIntoClick(Sender: TObject);
    procedure mniNavFilterApplyClick(Sender: TObject);
    procedure mniNavFilterRemoveClick(Sender: TObject);
    procedure mniNavGenerateLODClick(Sender: TObject);
    procedure mniNavHiddenClick(Sender: TObject);
    procedure mniNavRemoveClick(Sender: TObject);
    procedure mniNavRemoveIdenticalToMasterClick(Sender: TObject);
    procedure mniNavSetVWDAutoClick(Sender: TObject);
    procedure mniNavSetVWDAutoIntoClick(Sender: TObject);

    {--- pmuNavHeaderPopup ---}
    procedure mniNavHeaderFilesClick(Sender: TObject);

    {--- vstView ---}
    procedure vstViewAdvancedHeaderDraw(Sender: TVTHeader; var PaintInfo: THeaderPaintInfo; const Elements: THeaderPaintElements);
    procedure vstViewBeforeCellPaint(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; CellPaintMode: TVTCellPaintMode; const CellRect: TRect; var ContentRect: TRect);
    procedure vstViewBeforeItemErase(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; ItemRect: TRect; var ItemColor: TColor; var EraseAction: TItemEraseAction);
    procedure vstViewCheckHotTrack(Sender: TBaseVirtualTree; HotNode: PVirtualNode; HotColumn: TColumnIndex; var Allow: Boolean);
    procedure vstViewClick(Sender: TObject);
    procedure vstViewCollapsing(Sender: TBaseVirtualTree; Node: PVirtualNode; var Allowed: Boolean);
    procedure vstViewDblClick(Sender: TObject);
    procedure vstViewDragAllowed(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure vstViewDragDrop(Sender: TBaseVirtualTree; Source: TObject; DataObject: TVTDragDataObject; Formats: TFormatArray; Shift: TShiftState; Pt: TPoint; var Effect: Integer; Mode: TDropMode);
    procedure vstViewDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
    procedure vstViewEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure vstViewFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
    procedure vstViewFocusChanging(Sender: TBaseVirtualTree; OldNode, NewNode: PVirtualNode; OldColumn, NewColumn: TColumnIndex; var Allowed: Boolean);
    procedure vstViewGetEditText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var CellText: string);
    procedure vstViewGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure vstViewHeaderClick(Sender: TVTHeader; const HitInfo: TVTHeaderHitInfo);
    procedure vstViewHeaderDropped(Sender: TVTHeader; SourceColumn, TargetColumn: TColumnIndex; var Handled: Boolean);
    procedure vstViewHeaderDrawQueryElements(Sender: TVTHeader; var PaintInfo: THeaderPaintInfo; var Elements: THeaderPaintElements);
    procedure vstViewHeaderMouseDown(Sender: TVTHeader; Button: TMouseButton; Shift: TShiftState; X, Y: TDimension);
    procedure vstViewHeaderMouseMove(Sender: TVTHeader; Shift: TShiftState; X, Y: TDimension);
    procedure vstViewInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
    procedure vstViewInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure vstViewKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure vstViewNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; const NewText: string);
    procedure vstViewPaintText(Sender: TBaseVirtualTree; const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType);
    procedure vstViewResize(Sender: TObject);
    procedure vstViewCreateEditor(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; out EditLink: IVTEditLink);
    procedure vstViewKeyPress(Sender: TObject; var Key: Char);
    procedure vstViewDrawText(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var CellRect: TRect; var DefaultDraw: Boolean);
    procedure vstViewMeasureTextWidth(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var Extent: Integer);
    procedure vstViewShortenString(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode;  Column: TColumnIndex; const S: string; TextSpace: Integer; var Result: string; var Done: Boolean);

    {--- pmuViewPopup ---}
    procedure pmuViewPopup(Sender: TObject);
    procedure mniViewAddClick(Sender: TObject);
    procedure mniViewColumnWidthClick(Sender: TObject);
    procedure mniViewCompareReferencedRowClick(Sender: TObject);
    procedure mniViewCopyToSelectedRecordsClick(Sender: TObject);
    procedure mniViewCopyMultipleToSelectedRecordsClick(Sender: TObject);
    procedure mniViewEditClick(Sender: TObject);
    procedure mniViewHideNoConflictClick(Sender: TObject);
    procedure mniViewMoveUpClick(Sender: TObject);
    procedure mniViewMoveDownClick(Sender: TObject);
    procedure mniViewRemoveClick(Sender: TObject);
    procedure mniViewClearClick(Sender: TObject);
    procedure mniViewRemoveFromSelectedClick(Sender: TObject);
    procedure mniViewSortClick(Sender: TObject);

    {--- pmuViewHeaderPopup ---}
    procedure pmuViewHeaderPopup(Sender: TObject);
    procedure mniViewHeaderJumpToClick(Sender: TObject);
    procedure mniViewHeaderCopyIntoClick(Sender: TObject);
    procedure mniViewHeaderRemoveClick(Sender: TObject);
    procedure mniViewHeaderHiddenClick(Sender: TObject);
    procedure mniViewHeaderUnhideAllClick(Sender: TObject);

    {--- pmuRefByPopup ---}
    procedure pmuRefByPopup(Sender: TObject);
    procedure mniRefByVWDClick(Sender: TObject);
    procedure mniRefByCopyIntoClick(Sender: TObject);
    procedure mniRefByRemoveClick(Sender: TObject);

    {--- vstSpreadSheet ---}
    procedure vstSpreadSheetWeaponInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure vstSpreadsheetArmorInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure vstSpreadSheetAmmoInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);

    procedure vstSpreadSheetCheckHotTrack(Sender: TBaseVirtualTree; HotNode: PVirtualNode; HotColumn: TColumnIndex; var Allow: Boolean);
    procedure vstSpreadSheetClick(Sender: TObject);
    procedure vstSpreadSheetCompareNodes(Sender: TBaseVirtualTree; Node1, Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
    procedure vstSpreadSheetDragAllowed(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure vstSpreadSheetDragDrop(Sender: TBaseVirtualTree; Source: TObject; DataObject: TVTDragDataObject; Formats: TFormatArray; Shift: TShiftState; Pt: TPoint; var Effect: Integer; Mode: TDropMode);
    procedure vstSpreadSheetDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
    procedure vstSpreadSheetEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
    procedure vstSpreadSheetFreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstSpreadSheetGetEditText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var CellText: string);
    procedure vstSpreadSheetGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure vstSpreadSheetIncrementalSearch(Sender: TBaseVirtualTree; Node: PVirtualNode; const SearchText: string; var Result: Integer);
    procedure vstSpreadSheetNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; const NewText: string);
    procedure vstSpreadSheetPaintText(Sender: TBaseVirtualTree; const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType);

    {--- pmuSpreadSheet ---}
    procedure pmuSpreadsheetPopup(Sender: TObject);
    procedure mniSpreadsheetCompareSelectedClick(Sender: TObject);
    procedure mniSpreadsheetRebuildClick(Sender: TObject);

    {--- actions ---}
    function GetFocusedViewElementSafely: IwbElement;
    function GetFocusedNavElementSafely: IwbElement;

    procedure TryViewOrCompareSelectedRecords(aElement: IwbElement);

    procedure acBackUpdate(Sender: TObject);
    procedure acBackExecute(Sender: TObject);

    procedure acForwardUpdate(Sender: TObject);
    procedure acForwardExecute(Sender: TObject);
    procedure mniNavCheckForCircularLeveledListsClick(Sender: TObject);
    procedure mniMainPluggyLinkClick(Sender: TObject);
    procedure mniNavBanditFixClick(Sender: TObject);
    procedure mniNavRaceLVLIsClick(Sender: TObject);
    procedure mniRefByCopyDisabledOverrideIntoClick(Sender: TObject);
    procedure vstReferencedByHeaderClick(Sender: TVTHeader; HitInfo: TVTHeaderHitInfo);
    procedure mniNavUndeleteAndDisableReferencesClick(Sender: TObject);
    procedure mniNavMarkModifiedClick(Sender: TObject);
    procedure mniNavApplyFixupsClick(Sender: TObject);
    procedure mniNavCreateMergedPatchClick(Sender: TObject);
    procedure mniNavTestClick(Sender: TObject);
    procedure mniNavCopyIdleClick(Sender: TObject);
    procedure mniNavRenumberFormIDsFromClick(Sender: TObject);
    procedure mniNavMergeIntoMasterClick(Sender: TObject);
    procedure tmrGeneratorTimer(Sender: TObject);
    procedure mmoMessagesDblClick(Sender: TObject);
    procedure mniMainLocalizationEditorClick(Sender: TObject);
    procedure mniNavLocalizationSwitchClick(Sender: TObject);
    procedure mniMainLocalizationLanguageClick(Sender: TObject);
    procedure mniNavFilterForCleaningClick(Sender: TObject);
    procedure mniNavCleaningObsoleteClick(Sender: TObject);
    procedure mniNavFilterForOnlyOneClick(Sender: TObject);
    procedure mniNavCreateSEQFileClick(Sender: TObject);
    procedure mniNavApplyScriptClick(Sender: TObject);
    procedure mniNavOptionsClick(Sender: TObject);
    procedure mniNavLogAnalyzerClick(Sender: TObject);
    procedure mniRefByMarkModifiedClick(Sender: TObject);
    procedure mniViewNextMemberClick(Sender: TObject);
    procedure mniViewPreviousMemberClick(Sender: TObject);
    procedure acScriptExecute(Sender: TObject);
    procedure mniNavFilterConflictsClick(Sender: TObject);
    procedure mniModGroupsAbleClick(Sender: TObject);
    procedure mniMasterAndLeafsClick(Sender: TObject);
    procedure vstSpreadSheetCreateEditor(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; out EditLink: IVTEditLink);
    procedure mniNavOtherCodeSiteLoggingClick(Sender: TObject);
    procedure mniNavLOManagersDirtyInfoClick(Sender: TObject);
    procedure mniViewStickAutoClick(Sender: TObject);
    procedure mniViewStickSelectedClick(Sender: TObject);
    procedure mniViewSetToDefaultClick(Sender: TObject);
    procedure mniRefByCompareSelectedClick(Sender: TObject);
    procedure mniMessagesClearClick(Sender: TObject);
    procedure mniMessagesSaveSelectedClick(Sender: TObject);
    procedure pgMainChange(Sender: TObject);
    procedure edFileNameFilterChange(Sender: TObject);
    procedure edFileNameFilterKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure vstNavKeyPress(Sender: TObject; var Key: Char);
    procedure edViewFilterChange(Sender: TObject);
    procedure edViewFilterNameKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pnlNavResize(Sender: TObject);
    procedure mniViewModGroupsReloadClick(Sender: TObject);
    procedure mniModGroupsClick(Sender: TObject);
    procedure mniNavCreateModGroupClick(Sender: TObject);
    procedure mniNavUpdateCRCModGroupsClick(Sender: TObject);
    procedure mniNavEditModGroupClick(Sender: TObject);
    procedure mniNavDeleteModGroupsClick(Sender: TObject);
    procedure edFilterNoBeepOnEnterKeyPress(Sender: TObject; var Key: Char);
    procedure tmrUpdateColumnWidthsTimer(Sender: TObject);
    procedure vstViewScroll(Sender: TBaseVirtualTree; DeltaX, DeltaY: TDimension);
    procedure bnHelpClick(Sender: TObject);
    procedure bnVideosClick(Sender: TObject);
    procedure bnNexusModsClick(Sender: TObject);
    procedure bnGitHubClick(Sender: TObject);
    procedure bnDiscordClick(Sender: TObject);
    procedure bnPatreonClick(Sender: TObject);
    procedure bnKoFiClick(Sender: TObject);
    procedure bnPayPalClick(Sender: TObject);
    procedure tmrPendingSetActiveTimer(Sender: TObject);
    procedure bnLegendClick(Sender: TObject);
    procedure vstViewCollapsed(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstViewExpanded(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure fpnlViewFilterResize(Sender: TObject);
    procedure jbhPatreonBalloonClick(Sender: TObject);
    procedure jbhGitHubBalloonClick(Sender: TObject);
    procedure jbhNexusModsBalloonClick(Sender: TObject);
    procedure jbhPatreonCloseBtnClick(Sender: TObject; var CanClose: Boolean);
    procedure jbhGitHubCloseBtnClick(Sender: TObject; var CanClose: Boolean);
    procedure jbhNexusModsCloseBtnClick(Sender: TObject; var CanClose: Boolean);
    procedure pmuMainPopup(Sender: TObject);
    procedure bnMainMenuMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure bnPinnedClick(Sender: TObject);
    procedure mniMainSaveClick(Sender: TObject);
    procedure jbhSaveBalloonClick(Sender: TObject);
    procedure jbhSaveCloseBtnClick(Sender: TObject; var CanClose: Boolean);
    procedure tmrShutdownTimer(Sender: TObject);
    procedure mniMarkallfileswithoutONAMasmodifiedClick(Sender: TObject);
    procedure mniNavHeaderINFOClick(Sender: TObject);
    procedure pmuNavHeaderPopupPopup(Sender: TObject);
    procedure pmuBtnMenuPopup(Sender: TObject);
    procedure mniBtnShrinkButtonsClick(Sender: TObject);
    procedure mniViewClipboardClick(Sender: TObject);
    procedure mniCopyPathToClipboardClick(Sender: TObject);
    procedure mniCopyFullPathToClipboardClick(Sender: TObject);
    procedure mniCopyIndexedPathToClipboardClick(Sender: TObject);
    procedure mniCopyNameToClipboardClick(Sender: TObject);
    procedure mniCopyDisplayNameToClipboardClick(Sender: TObject);
    procedure mniCopyShortNameToClipboardClick(Sender: TObject);
    procedure mniCopySignatureToClipboardClick(Sender: TObject);
    procedure mniCopyPathNameToClipboardClick(Sender: TObject);
    procedure mniCreateNewFileClick(Sender: TObject);

    procedure btnCancelClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure cbRegExFilterClick(Sender: TObject);
    procedure vstViewExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode;
      var Allowed: Boolean);
    procedure vstReferencedByChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure vstReferencedByGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure edReferencedByFilterNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edReferencedByFilterChange(Sender: TObject);
    procedure tmrReferencedByFilterApplyTimer(Sender: TObject);
    procedure tmrViewFilterApplyTimer(Sender: TObject);
    procedure mniViewHeaderCopyModuleNameClick(Sender: TObject);
    procedure mniViewHeaderCopyLoadOrderFormIDClick(Sender: TObject);
    procedure mniViewHeaderClipboardClick(Sender: TObject);
    procedure mniViewHeaderCopyNameClick(Sender: TObject);
  protected
{$IFDEF XE_TEST_CONTROL_POINTS}
    TestHost: TxeTestHost;
{$ENDIF}
    ActiveRecord: IwbMainRecord;
    ViewTree: TwbConflictTree;
    ViewTreeFactory: TFunc<TwbConflictTree>;
    ViewTreeGeneration: Cardinal;
    ViewHeaderConflictAll: TConflictAll;
    ViewFocusedElement : IwbElement;
    EditFocusedViewElement: Boolean;
    NodeForViewFocusedElement: PVirtualNode;
    ColumnForViewFocusedElement: Integer;
    LoaderStarted: Boolean;
    LoadersRunning: Integer;
    ShowFlagEnumValue: Boolean;
    ScriptRunning: Boolean;
    RebuildingViewTree: Boolean;
    GeneratorStarted: Boolean;
    GeneratorDone: Boolean;
    UnattendedSaveFailed: Boolean;
    ScriptHotkeys: TStringList;
    CheckResult : Byte;
    LOOTPluginInfos: TwbDirtyInfos;
    PendingContainer: IwbDataContainer;
    PendingMainRecords: TDynMainRecords;
  protected
    OverrideViewFocusedNode: PVirtualNode;
    function MergeIntoMasterSource(out aMasters: TArray<IwbFile>): IwbFile;
    function GetViewFocusedNode: PVirtualNode;
    procedure SetViewFocusedNode(aNode: PVirtualNode);
    property vstViewFocusedNode: PVirtualNode
      read GetViewFocusedNode
      write SetViewFocusedNode;
  protected
    function IsViewNodeFiltered(aNode: PVirtualNode): Boolean;
    procedure ApplyViewFilter;
    procedure SetSaveInterval;
    procedure ApplySpreadsheetColor;

    procedure ExpandButtons;
    procedure ShrinkButtons;
    procedure CreateMemos;
  public
    BackHistory: IInterfaceList;
    ForwardHistory: IInterfaceList;
    mmoMessages: TSynMemo;
    Memo1: TSynMemo;
  protected
    EditWarnOk: Boolean;
    SaveInterval: TDateTime;
    LastViewColumn: TColumnIndex;
    HideNoConflict: Boolean;
    UserWasActive: Boolean;
    TotalUsageTime: TDateTime;
    RateNoticeGiven: Integer;
    ReachableBuild: Boolean;
    ReferencedBySortColumn: Byte;
    ReferencedBySortDirectionReversed: Boolean;
    ReferencedByOriginalColumnCaption: string;
    ReferencedByOriginalColumnIndex: Byte;

    FocusedColumnOverride : Integer;

    vstNavInitChildrenGeneration: UInt64;
    vstNavLastCollapsedChildrenCleanup: UInt64;
    vstNavLastChangeNode: Pointer;

    vstNavLastCheckedForChanges : UInt64;
    NavFocusedElement : IwbElement;

    GitHubVersion  : TwbVersion;
    ShowGitHubHint : TDateTime;

    NexusModsVersion  : TwbVersion;
    ShowNexusModsHint : TDateTime;









    CloseDeferred            : Boolean;
    ChangeNameActive         : Boolean;
    CloseByUser              : Boolean;
    CloseConfirming          : Boolean;
    LongActionDepth          : Integer;
    CancelableLongActionDepth : Integer;
    ResetActiveTreeDeferred  : Boolean;
    PluggyChangeDeferred     : Boolean;









    function GetRefBySelectionAsMainRecords: TDynMainRecords;
    function GetRefBySelectionAsElements: TDynElements;

    procedure DoGenerateLOD;
    procedure DoRunScript;

    function CopyInto(AsNew, AsWrapper, AsSpawnRate, DeepCopy, AllowOverwrite: Boolean; const aElements: TDynElements; aAfterCopyCallback: TwbAfterCopyCallback = nil): TDynElements;
    procedure AddNewFileWithDialog;

    procedure BuildAllRef;
  public
    lblReferencedByNote : TLabel;
  protected
    procedure ResetAllTags;

    procedure UpdatePnlCancelPosition;
    procedure UpdatePnlCancelVisible;
  public
    procedure ConflictLevelForMainRecord(const aMainRecord: IwbMainRecord; out aConflictAll: TConflictAll; out aConflictThis: TConflictThis);
    function IsPositionChanged(const aMainRecord: IwbMainRecord): Boolean;
    function ConflictLevelForChildNodeDatas(const aNodeDatas: TDynViewNodeDatas; aSiblingCompare, aInjected: Boolean; aView: TwbConflictView; const aOnMessage: TwbConflictMessageProc; const aOnField: TFieldConflictProc = nil): TConflictAll;
    function ConflictLevelForNodeDatas(const aNodeDatas: PViewNodeDatas; aNodeCount: Integer; aSiblingCompare, aInjected: Boolean): TConflictAll;


    function ViewName(const aElement: IwbElement; const aName: string): string;
    function ViewValue(const aElement: IwbElement; const aValue: string): string;
    function ViewEditInfo(const aElement: IwbElement): TArray<string>;
    function ViewCommitText(const aElement: IwbElement; const aText: string): string;
    procedure DoCompareTo(const aFile: IwbFile; const aSelected: string);
  protected

    function GetUniqueLinksTo(const aNodeDatas: PViewNodeDatas; aNodeCount: Integer): TDynMainRecords;

    procedure InheritStateFromChildren(Node: PVirtualNode; NodeData: PNavNodeData);

    function NodeDatasForMainRecord(const aMainRecord: IwbMainRecord): TDynViewNodeDatas;

    procedure ShowChangeReferencedBy(const OldFormID, NewFormID: TwbFormID; const aUpdate: TwbReferenceUpdate; aSilent: Boolean);
    function GetTargetElement(Target: TBaseVirtualTree; var TargetNode: PVirtualNode; TargetColumn: Integer; out TargetIndex: Integer; out TargetElement: IwbElement; out aAlignedMemoryIndex: Integer): Boolean;
    function PerformDrop(TargetTree: TBaseVirtualTree; TargetNode: PVirtualNode; TargetColumn: Integer; const SourceElement: IwbElement): Boolean; overload;
    function PerformDrop(const TargetElement: IwbElement; TargetIndex, AlignedMemoryIndex: Integer; TargetCell: TViewNodeData; const SourceElement: IwbElement): Boolean; overload;
    function GetSourceElement(Source: TObject; out SourceElement: IwbElement): Boolean;
    procedure SpreadSheetDrop(const aTarget, aSource: IwbElement);

    function GetAddElement(out TargetNode: PVirtualNode; out TargetIndex: Integer; out TargetElement: IwbElement; out aAlignedMemoryIndex: Integer): Boolean;

    procedure ClearConflict(Sender: TBaseVirtualTree; Node: PVirtualNode; Data: Pointer; var Abort: Boolean);

    procedure InvalidateElementsTreeView(aNodes: TNodeArray); overload;
    procedure InvalidateElementsTreeView; overload;
    procedure ResetAllConflict;
    procedure DisableConflictViewModes;
    procedure ResetConflictOfAllFiles;
    procedure ResetActiveTree;
    procedure ExpandView;
    function CollectViewContainers: TwbContainerElementRefs;
    procedure NavCleanupCollapsedNodeChildren;
    function NavCheckForChanges: Boolean;

    procedure NavUpdate(aForce: Boolean);

  public
    function AddRequiredMaster(const aMasterFile: IwbFile; const aTargetFile: IwbFile): Boolean;
    function AddRequiredMasters(const aSourceElement: IwbElement; const aTargetFile: IwbFile; aAsNew: Boolean; aSilent: Boolean = False): Boolean; overload;
    function AddRequiredMasters(aMasters: TStrings; const aTargetFile: IwbFile; aSilent: Boolean = False): Boolean; overload;
    function AddRequiredMasters(const aTarget: IwbElement; aIndex: Integer; const aSource: IwbElement): Boolean; overload;
    function AskAddMasters(const aPlanned: TwbFiles; const aTargetFile: IwbFile; aSilent: Boolean = False): Boolean;
  protected

    function NewFileLoadOrder: Integer;
    function CheckForErrorsLinear(const aElement: IwbElement; LastRecord: IwbMainRecord; aRun: TwbCheckRun): IwbMainRecord;
    function CheckForErrors(const aIndent: Integer; const aElement: IwbElement): Boolean;

  public
    function AddNewFileName(const aFileName: string; aIsLight, aIsMedium: Boolean): IwbFile; overload;
    function AddNewFileName(const aFileName: string; aTemplate: PwbModuleInfo): IwbFile; overload;
    function AddNewFile(out aFile: IwbFile; aIsLight, aIsMedium: Boolean): Boolean; overload;
    function AddNewFile(out aFile: IwbFile; aTemplate: PwbModuleInfo): Boolean; overload;

    function SaveChanged(aSilent: Boolean = False; aShowMessageIfNothing: Boolean = False): TwbSaveResult;
    procedure EndQuickCleanAfterFailedSave;
    procedure JumpTo(aInterface: IInterface; aBackward: Boolean);
    function FindNodeForElement(const aElement: IwbElement): PVirtualNode;
    function FindNodeOrAncestorForElement(const aElement: IwbElement): PVirtualNode;
    function FindNodeForElementIn(aParent: PVirtualNode; const aElement: IwbElement): PVirtualNode;
    function EditWarn: Boolean;
    function TranslationAllows(const aElement: IwbElement): Boolean;
    function TranslationAllowsDrop(const aTarget: IwbElement; aTargetIndex: Integer; const aSource: IwbElement): Boolean;
    function RemovableSelection(ContainsChilds: PBoolean): TNodeArray;
    function EditableSelection(ContainsChilds: PBoolean): TNodeArray;

    function SelectionIncludesNonCopyNewRecords: Boolean;
    function SelectionIncludesAnyDeepCopyRecords: Boolean;
    function SelectionIncludesOnlyDeepCopyRecords: Boolean;
    function SelectionCopyRefused(aAsNew, aDeep: Boolean): Boolean;

    function ByRefSelectionIncludesNonCopyNewRecords(aSelection: TDynMainRecords): Boolean;
    function ByRefSelectionIncludesAnyDeepCopyRecords(aSelection: TDynMainRecords): Boolean;
    function ByRefSelectionIncludesOnlyDeepCopyRecords(aSelection: TDynMainRecords): Boolean;
    function ByRefSelectionCopyRefused(const aSelection: TDynMainRecords; aAsNew, aDeep: Boolean): Boolean;

    function SelectionIncludesOnlyREFR(Selection: TNodeArray): Boolean;
    function SelectionIncludesAnyNotVWD(Selection: TNodeArray): Boolean;
    function SelectionIncludesAnyVWD(Selection: TNodeArray): Boolean;
    procedure CheckHistoryRemove(const aList: IInterfaceList; const aMainRecord: IwbMainRecord);
  protected
    procedure UpdateColumnWidths;
    procedure SetDefaultNodeHeight(aHeight: Integer; aScaleNodes: Boolean = False);

    function CallScriptForElement(const aName: string; const aElement: IwbElement): Variant;
    function ScriptProcessSingleElement(const aElement: IwbElement; var aCount: Cardinal; const abShowMessages: boolean): Variant;
    function ScriptCanProcessElement(const aElement: IwbElement): Boolean;
    procedure ApplyScriptToSelection(const aSelection: TNodeArray; aCount: Cardinal; const abShowMessages: boolean); overload;
    procedure ApplyScriptToSelection(const aSelection: TDynElements; aCount: Cardinal; const abShowMessages: boolean); overload;
    procedure ApplyScript(const aScriptFile: string; const aScript: string; aRefByMode: Boolean = False);
    procedure CreateActionsForScripts;

    procedure PerformLongAction(const aDesc, aProgress: string; const aAction: TProc; aCancelable: Boolean = False);
    procedure PerformActionOnSelectedFiles(const aDesc: string; const aAction: TProc<IwbFile>);

    procedure LoadModGroupsSelection(const aModGroups: TwbModGroupPtrs);
    procedure SaveModGroupsSelection(const aModGroups: TwbModGroupPtrs);

    function FindColors(const s: string; out aColors: TArray<TColor>): Boolean;
    procedure WndProc(var Message: TMessage); override; final;
{$IFDEF XE_TEST_CONTROL_POINTS}
    procedure TestCloseRouteArm(const aRoute: string);
{$ENDIF}
  private
    procedure WMClose(var Message: TWMClose); message WM_CLOSE;
    procedure WMQueryEndSession(var Message: TWMQueryEndSession); message WM_QUERYENDSESSION;
    procedure WMEndSession(var Message: TWMEndSession); message WM_ENDSESSION;
    function AppWindowHook(var Message: TMessage): Boolean;
    procedure StopBackgroundWork;
    procedure CloseDown;
    procedure TearDown;
    procedure WMUser(var Message: TMessage); message WM_USER;
    procedure WMUser1(var Message: TMessage); message WM_USER + 1;
    procedure WMUserLoaderDone(var Message: TMessage); message WM_USER + 2;
    procedure WMUser3(var Message: TMessage); message WM_USER + 3;
    procedure WMUser4(var Message: TMessage); message WM_USER + 4;
    procedure WMUser5(var Message: TMessage); message WM_USER + 5;
    procedure WMUserRefPhase(var Message: TMessage); message WM_USER + 6;
    procedure UpdateTreeLineColor;
  public
    Files: TwbFiles;
  private
    NewMessages: TStringList;
    SessionEnding: Boolean;
    ClosedDown: Boolean;
    CloseInProgress: Boolean;
    SessionEndPending: Boolean;
    MainLoadTerminated: Boolean;
    ActiveIndex: TColumnIndex;
    ActiveRecordLock: Integer;
    ActiveMaster: IwbMainRecord;
    ViewRootDatas: TDynViewNodeDatas;
    ViewHeaderDark: Boolean;
    ViewHeaderDarkKnown: Boolean;
    RefPhasePins: TArray<IInterface>;
    MessageScopeMarks: TArray<Int64>;
    MessageScopeDepths: TArray<Integer>;
    MessageScopeRetrievals: Cardinal;
    MessageScopeHooks: TArray<TObject>;
    ActiveContainer: IwbDataContainer;
    EditAddedElement: Boolean;
    ModGroupsExist : Boolean;
    NewModGroupName: string;
    ShowUnsavedHint: Boolean;
    ParentedGroupRecordType: set of Byte;
    ViewRebuilding: Boolean;
    DelayedExpandView: Boolean;
    function ViewRow(aNode: PVirtualNode): TwbConflictTreeNode;
    procedure SetViewTree(const aFactory: TFunc<TwbConflictTree>);
    procedure ClearViewTree;
    procedure BuildViewTree;
    procedure ApplyViewHeaderColor;
    procedure ApplyPathColor;
    procedure ApplyViewVisibility(aNode: PVirtualNode);
    procedure FindViewFocusedNode;

  public
    FilterPreset: Boolean; // new: flag to skip filter window
    FilterScripted: Boolean; // new: flag to use scripted filtering function
    FilterApplied: Boolean;
    FilterNoGameMaster: Boolean;
    FilterConflictOnly: Boolean;
    FilterOnlyOne: Boolean;

    FilterConflictAll: Boolean;
    FilterConflictAllSet: TConflictAllSet;

    FilterConflictThis: Boolean;
    FilterConflictThisSet: TConflictThisSet;

    FilterByInjectStatus: Boolean;
    FilterInjectStatus: Boolean;

    FilterByNotReachableStatus: Boolean;
    FilterNotReachableStatus: Boolean;

    FilterByReferencesInjectedStatus: Boolean;
    FilterReferencesInjectedStatus: Boolean;

    FilterByEditorID: Boolean;
    FilterEditorID: string;

    FilterByElementValue: Boolean;
    FilterElementValue: string;

    FilterByRegexComparison: Boolean;

    FilterByName: Boolean;
    FilterName: string;

    FilterByBaseEditorID: Boolean;
    FilterBaseEditorID: string;

    FilterByBaseName: Boolean;
    FilterBaseName: string;

    FilterScaledActors: Boolean;

    FilterBySignature: Boolean;
    FilterSignatures: string;

    FilterByBaseSignature: Boolean;
    FilterBaseSignatures: string;

    FilterByPersistent: Boolean;
    FilterPersistent: Boolean;
    FilterUnnecessaryPersistent: Boolean;
    FilterMasterIsTemporary: Boolean;
    FilterIsMaster: Boolean;
    FilterPersistentPosChanged: Boolean;
    FilterDeleted: Boolean;

    FilterByVWD: Boolean;
    FilterVWD: Boolean;

    FilterByHasVWDMesh: Boolean;
    FilterHasVWDMesh: Boolean;

    FilterByHasPrecombinedMesh: Boolean;
    FilterHasPrecombinedMesh: Boolean;

    FlattenBlocks: Boolean;
    FlattenCellChilds: Boolean;
    AssignPersWrldChild: Boolean;
    InheritConflictByParent: Boolean;
  private
    InitStarted: Boolean;

    ComparingSiblings: Boolean;
    CompareRecords: TDynMainRecords;

    Script: IxeScript;
  public
    ScriptPath: string;
    ScriptProcessElements: TwbElementTypes;
    ScriptProcessSignatures: string;
    MonospaceFontName: string;
  private

//    STATsWithWindows: TStringList;

    PluggyLinkState: TwbPluggyLinkState;
    PluggyFormID: TwbFormID;
    PluggyBaseFormID: TwbFormID;
    PluggyInventoryFormID: TwbFormID;
    PluggyEnchantmentFormID: TwbFormID;
    PluggySpellFormID: TwbFormID;
    PluggyLinkThread: TwbThread;

    CheckGitHubReleaseThread: TwbCheckGitHubReleaseThread;
    CheckNexusModsReleaseThread: TwbCheckNexusModsReleaseThread;

    FileCRCs: TwbFastStringListIC;

    CheckedCount: Cardinal;
    ErrorsCount : Cardinal;
    AutoDone    : Boolean;
    ColumnWidth : Integer;
    RowHeight   : Integer;

    StickViewNodeLabel: string;
    FoundViewLabelNode: PVirtualNode;


    PendingResetActiveTree: Boolean;

    btnNexusModsNewVersion: boolean;
    btnGithubNewVersion: boolean;

    LockOutPinnedCount : Integer;

    procedure DoInit;
    procedure SetDoubleBuffered(aWinControl: TWinControl);
    procedure CleanupRefCache;
    procedure ShowDeveloperMessage(aForce: Boolean = False);

  public
    procedure SetActiveRecord(const aMainRecord: IwbMainRecord); overload;
    procedure SetActiveRecord(const aMainRecords: TDynMainRecords); overload;
    procedure SetActiveContainer(const aContainer: IwbDataContainer); overload;

    procedure DoSetActiveRecord(const aMainRecord: IwbMainRecord; aForce: Boolean = False); overload;
    procedure DoSetActiveRecord(const aMainRecords: TDynMainRecords); overload;
    procedure DoSetActiveContainer(const aContainer: IwbDataContainer); overload;
  protected

    procedure ClearActiveContainer; overload;
    function GetViewNodePositionLabel(aNode: PVirtualNode = nil): string;
    procedure SetViewNodePositionLabel(const aViewLabel: string);

    function ValidateCRC(const aFileName  : string;
                         const aValidCRCs : TDynCardinalArray;
                           out aFileCRC   : Cardinal)
                                          : Boolean;
    function GenerateSEQFileForFile(aFile: IwbFile): TwbSeqFileResult;

    procedure UpdateActions; override; final;

    function InNestedLoop: Boolean;
    function IsInputForNestedPump(const aMsg: TMsg): Boolean;

    procedure ApplicationMessage(var Msg: TMsg; var Handled: Boolean);
    procedure ApplicationIdle(Sender: TObject; var Done: Boolean);
    function MessageScopeOpen: Integer;
    procedure MessageScopeCarry(const aElement: IwbElement);
    procedure MessageScopeClose(aDownTo: Integer);
    procedure ScopedDispatch(const aProc: TWndMethod; var Message: TMessage);
    procedure vstCreateEditor(const aElement: IwbElement; out EditLink: IVTEditLink);

    procedure SaveLogs(aAllowReplace: Boolean);
    procedure FlushPostedMessages;
    procedure UpdateActiveFromPluggyLink;
  public
    Settings: TMemIniFile;
    ConflictView: TwbConflictView;
    procedure AfterConstruction; override; final;
    destructor Destroy; override; final;
    function CloseQuery: Boolean; override; final;
    function IsShortCut(var Message: TWMKey): Boolean; override; final;

    procedure PostResetActiveTree;
    procedure CheckViewForChange;
    function ViewRefreshDue: Boolean;

    procedure LockOutPinned;
    procedure UnLockOutPinned;
    function IsPinned: Boolean;

    procedure AddMessage(const s: string);
    procedure RefuseStart(const aMessage: string);
    procedure RefuseMissingPlugin(const aName: string);
    procedure FailUnattendedStart;
    procedure ScrollToTheLastMessage;
    procedure AddFile(const aFile: IwbFile);
    procedure AddFileInternal(const aFile: IwbFile);

    procedure ReInitTree(aNoGameMaster: Boolean; aFiles: TwbFiles);

    procedure PostAddMessage(const s: string);
    procedure SendAddFile(const aFile: IwbFile);
    procedure SendLoaderDone(const aStartTime: TDateTime; aLoadOrder: Integer);
    function SendRefPhase(aBegin: Boolean): Boolean;

    procedure PostPluggyChange(const aFormID, aBaseFormID, aInventoryFormID, aEnchantmentFormID, aSpellFormID: TwbFormID);
  private
    ReferencedByAllItems : TObjectList<TRefByListItem>;
    ReferencedByFilteredItems: TList<TRefByListItem>;
    procedure ApplyReferencedByFilter;
    procedure ApplyReferencedByAlphaSort;
    procedure PopulateReferencedByListData(aMaster: IwbMainRecord);
    function ReferencedByNote: string;
    function ShowReferencedByNote: Boolean;
    procedure BuildHardcodedReferences;
    procedure ClearReferencedByListData;
    function ChangeNameGates(out aRecord: IwbMainRecord): Boolean;
    function ChangeNameMoved(const aRecord: IwbMainRecord; const aFile: IwbFile; const aIdentity: string): string;
    procedure ChangeNameRefresh(const aPlan: TwbNameChangePlan; aPage: TTabSheet);
    function NavPathText(aNode: PVirtualNode): string;
    procedure UpdateReferencedByTabCaption;
  protected
    function ViewCells(aNode: PVirtualNode): PViewNodeDatas;
    function ViewHeaderIsDark: Boolean;
    function ViewHeaderCaptionColor(aConflictThis: TConflictThis): TColor;
    property ActiveRecords: TDynViewNodeDatas read ViewRootDatas;
    property ReferencedByItems: TList<TRefByListItem> read ReferencedByFilteredItems;
  end;

  TLoaderThread = class(TThread)
  protected
    ltLoadOrderOffset: Integer;
    ltLoadList: TStringList;
    ltDataPath: string;
    ltMaster: string;
    ltMasterFile: IwbFile;
    ltFiles: array of IwbFile;
    ltStates: TwbFileStates;

    procedure Execute; override; final;
  public
    constructor Create(var aList: TStringList; aFileStates: TwbFileStates = []); overload;
    constructor Create(const aFileName: string; const aMaster: IwbFile; aFileStates: TwbFileStates = []); overload;
    destructor Destroy; override; final;
  end;

  TPluggyLinkThread = class(TwbThread)
  private
    plFolder                : string;
    plLastFormID            : TwbFormID;
    plLastBaseFormID        : TwbFormID;
    plLastInventoryFormID   : TwbFormID;
    plLastEnchantmentFormID : TwbFormID;
    plLastSpellFormID       : TwbFormID;
    plReadPending           : Boolean;
  protected
    procedure Execute; override; final;
    procedure ChangeDetected;
  end;

  TGameLinkThread = class(TwbThread)
  private
    glFolder         : string;
    glLastFormID     : TwbFormID;
    glLastBaseFormID : TwbFormID;
    glReadPending    : Boolean;
  protected
    procedure Execute; override; final;
    procedure ChangeDetected;
  end;

  IHistoryEntry = interface
    ['{C15C6B99-F25D-4CF3-8E60-ED26A42D6BFB}']
    function Remove(const aMainRecord: IwbMainRecord): Boolean;
    procedure Show;
  end;

  THistoryEntry = class(TInterfacedObject, IHistoryEntry)
  protected
    {--- IHistoryEntry ---}
    function Remove(const aMainRecord: IwbMainRecord): Boolean; virtual;
    procedure Show; virtual; abstract;
  end;

  TTabHistoryEntry = class(THistoryEntry)
  private
    tiTabSheet: TTabSheet;
  protected
    {--- IHistoryEntry ---}
    procedure Show; override; final;
  public
    constructor Create(aTabSheet: TTabSheet);
  end;

  TCompareRecordsHistoryEntry = class(THistoryEntry)
  private
    crRecords: TDynMainRecords;
    crRecordsChanged: Boolean;
  protected
    {--- IHistoryEntry ---}
    function Remove(const aMainRecord: IwbMainRecord): Boolean; override; final;
    procedure Show; override;
  public
    constructor Create(const aCompareRecords: TDynMainRecords);
  end;

  TCompareRecordsPosHistoryEntry = class(TCompareRecordsHistoryEntry)
  private
    crpOffsetXY: TPoint;
    crpFocusNode: PVirtualNode;                             {only use for if Assigned check!}
    crpFocusRect: TRect;
    crpFocusColumn: TColumnIndex;
    crpColumnWidths: array of Integer;
  protected
    {--- IHistoryEntry ---}
    procedure Show; override; final;
  public
    constructor Create(const aCompareRecords: TDynMainRecords);
  end;

  TMainRecordHistoryEntry = class(THistoryEntry)
  private
    mrRecord: IwbMainRecord;
  protected
    function GetTabSheet: TTabSheet; virtual;

    {--- IHistoryEntry ---}
    function Remove(const aMainRecord: IwbMainRecord): Boolean; override; final;
    procedure Show; override;
  public
    constructor Create(const aMainRecord: IwbMainRecord);
  end;

  TMainRecordElementHistoryEntry = class(TMainRecordHistoryEntry)
  private
    mreElement: IwbElement;
  protected
    {--- IHistoryEntry ---}
    procedure Show; override; final;
  public
    constructor Create(const aMainRecord: IwbMainRecord; const aElement: IwbElement);
  end;


  TMainRecordRefByHistoryEntry = class(TMainRecordHistoryEntry)
  protected
    function GetTabSheet: TTabSheet; override; final;
  end;

  TMainRecordPosHistoryEntry = class(TMainRecordHistoryEntry)
  private
    mrpOffsetXY: TPoint;
    mrpFocusNode: PVirtualNode;                             {only use for if Assigned check!}
    mrpFocusRect: TRect;
    mrpFocusColumn: TColumnIndex;
    mrpColumnWidths: array of Integer;
  protected
    {--- IHistoryEntry ---}
    procedure Show; override; final;
  public
    constructor Create(const aMainRecord: IwbMainRecord);
  end;

var
  frmMain                     : TfrmMain;
  _PreviousCopyIntoSelectedModules: TwbModuleInfos;
  _PreviousChangeFormIDTarget: PwbModuleInfo;

procedure DoRename(aSessionEnd: Boolean = False);

function LockProcessMessages: Integer;
function UnLockProcessMessages: Integer;
procedure DoProcessMessages;
procedure GeneralProgress(const s: string);

threadvar
  ProcessMessagesLockCount : Integer;
  NestedPumpDepth          : Integer;

procedure xeApplyFontAndScale(aForm: TForm);

implementation

{$R *.dfm}
{$R 'xEdit\xeInfoText.res'}

uses
  System.Diagnostics,
  System.Hash,
  System.IOUtils,
  System.Math,
  System.RegularExpressionsCore,
  System.Rtti,
  System.StrUtils,
{$IFDEF USE_PARALLEL_BUILD_REFS}
  System.SyncObjs,
  System.Threading,
{$ENDIF}
  System.TypInfo,
  System.Types,
{$IFNDEF VER220}
  System.UITypes,
{$ENDIF VER220}

  Vcl.ClipBrd,
  Vcl.Styles,
  Vcl.Styles.Utils.SystemMenu,
  Vcl.Themes,

  Winapi.CommCtrl,
  Winapi.ShellAPI,
  Winapi.WinInet,

{$IFNDEF LiteVersion}
  cxVTEditors,
{$ENDIF}

  DDetours,

  ImagingTypes,

  JsonDataObjects,

  VTEditors,

  wbBetterStringList,
  wbBSA,
  wbDataFormatWwise,
  wbHardcoded,
  wbHelpers,
  wbImplementation,
  wbLOD,
  wbSort,

  xeDeveloperMessageForm,
  xeEditWarningForm,
  xeFilterOptionsForm,
  xeFileSelectForm,
  xeInit,
  xeLegendForm,
  xeLocalizePluginForm,
  xeLocalizationForm,
  xeLODGenForm,
  xeLogAnalyzerForm,
  xeModGroupEditForm,
  xeModGroupSelectForm,
  xeModuleSelectForm,
  xeOptionsForm,
  xeRichEditForm,
  xeScriptForm,
  xeChangeNameForm,
{$IFDEF XE_TEST_CONTROL_POINTS}
  xeTestControlPoints,
{$ENDIF}
  xeTipForm,
  xeViewElementsForm,
  xeWorldspaceCellDetailsForm;

type
  TScopedWindowProc = class
  private
    swpOld: TWndMethod;
    procedure WndProc(var Message: TMessage);
  public
    constructor Create(aControl: TControl);
  end;

function GetUrlContent(const Url: string): UTF8String;
var
  NetHandle: HINTERNET;
  UrlHandle: HINTERNET;
  Buffer: array[0..1023] of byte;
  BytesRead: dWord;
  StrBuffer: UTF8String;
begin
  Result := '';
  NetHandle := InternetOpen('xEdit', INTERNET_OPEN_TYPE_PRECONFIG, nil, nil, 0);
  if Assigned(NetHandle) then try
    UrlHandle := InternetOpenUrl(NetHandle, PChar(Url), nil, 0, INTERNET_FLAG_RELOAD, 0);
    if Assigned(UrlHandle) then try
      repeat
        InternetReadFile(UrlHandle, @Buffer, SizeOf(Buffer), BytesRead);
        SetString(StrBuffer, PAnsiChar(@Buffer[0]), BytesRead);
        Result := Result + StrBuffer;
      until BytesRead = 0;
    finally
      InternetCloseHandle(UrlHandle);
    end else
      raise Exception.CreateFmt('Cannot open URL %s', [Url]);
  finally
    InternetCloseHandle(NetHandle);
  end else
    raise Exception.Create('Unable to initialize Wininet');
end;

threadvar
  LastUpdate               : UInt64;

function LockProcessMessages: Integer;
begin
  Result := ProcessMessagesLockCount;
  Inc(ProcessMessagesLockCount);
end;

function UnLockProcessMessages: Integer;
begin
  Result := ProcessMessagesLockCount;
  Dec(ProcessMessagesLockCount);
end;

procedure DoProcessMessages;
begin
  if ProcessMessagesLockCount < 1 then begin
    var lRetrievals: Cardinal := 0;
    if Assigned(frmMain) then
      lRetrievals := frmMain.MessageScopeRetrievals;
    LockProcessMessages;
    Inc(NestedPumpDepth);
    try
      Application.ProcessMessages;
    finally
      Dec(NestedPumpDepth);
      UnLockProcessMessages;
      if Assigned(frmMain) and (frmMain.MessageScopeRetrievals <> lRetrievals) then
        frmMain.MessageScopeClose(0);
    end;
  end;
end;

procedure UpdateCaption;
var
  t: string;
  lStartTime: TDateTime;

begin
  if wbShowCaption > 0 then
    if (wbCurrentAction <> '') or (wbCurrentProgress <> '') or (wbShowStartTime > 0) then begin
      t := wbCurrentProgress;
      if wbShowStartTime > 0 then begin
        if t <> '' then
          t := t + ', ';
        lStartTime := wbLocalStartTime;
        if lStartTime = 0 then
          lStartTime := wbStartTime;
        t := t + 'Elapsed Time: ' + wbFormatElapsedTime( Now - lStartTime);
        if wbLocalStartTime <> wbStartTime then
          t := t + ', Total Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime);
      end;

      if wbCurrentAction <> '' then begin
        if t <> '' then
          t := ' ' + t;
        t := '['+wbCurrentAction+']' + t;
      end;

      if t <> '' then
        frmMain.Caption := t;
    end;
end;

procedure GeneralProgressNoAbortCheck(const s: string);
var
  CurrentTick        : UInt64;
  MaxMessageInterval : UInt64;
  CurrentAction      : string;
begin
  if s <> '' then begin
    if (wbShowStartTime > 0) and (wbHideStartTime < 1) then
      frmMain.PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] ' + s)
    else
      frmMain.PostAddMessage(s);
    if wbLastMessageAt <> 0 then
      wbLastMessageAt := GetTickCount64;
  end;

  CurrentTick := GetTickCount64;
  if LastUpdate + 500 < CurrentTick then begin
    if s = '' then
      if wbLastMessageAt <> 0 then
        if wbCurrentAction <> '' then begin

          MaxMessageInterval := wbMaxMessageInterval;
          if MaxMessageInterval < 1 then
            MaxMessageInterval := 10000;

          if wbLastMessageAt + MaxMessageInterval < CurrentTick then begin

            CurrentAction := wbCurrentAction;
            if CharInSet(CurrentAction[1], ['A'..'Z']) then
              CurrentAction[1] := Char(Word(CurrentAction[1]) or $0020);

            GeneralProgressNoAbortCheck('still ' + CurrentAction);
            Exit;

          end;

        end;
    UpdateCaption;
    DoProcessMessages;
    LastUpdate := GetTickCount64;
  end;
end;

procedure GeneralProgress(const s: string);
begin
  GeneralProgressNoAbortCheck(s);
  if wbForceTerminate and not wbCancelLocked and (ProcessMessagesLockCount < 1) then
    Abort;
end;


var
  NoNodes                     : TNodeArray;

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

function GetFormIDCallback(const aElement: IwbElement): TwbFormID;
var
  s        : string;
  ObjectID : Cardinal;
begin
  Result := TwbFormID.Null;
  ObjectID := 0;

  if Assigned(aElement) then begin
    ObjectID := aElement._File.NextObjectID; // remember ID
    s := aElement._File.FileFormIDtoLoadOrderFormID(aElement._File.NewFormID, True).ToString;
  end;

  try
    if InputQuery('New FormID', 'Please enter the new FormID in hex. e.g. 0404CC43. The FormID needs to be a load order corrected form ID.', s) then try
      Result := TwbFormID.FromStr(s);
    except
      on E: Exception do
        Application.HandleException(E);
    end;
  finally
    // restore Next Object ID if failed
    if (Result.IsNull) and (ObjectID <> 0) then
      aElement._File.NextObjectID := ObjectID;
  end;
end;

var
  _SaveProgress: Boolean;

procedure SaveProgress(const s: string);
begin
  _SaveProgress := True;
  if Assigned(frmMain) then
    GeneralProgress(s);
end;

function RenameErrorOwner: HWND;
begin
  Result := 0;
  if Assigned(frmMain) and frmMain.HandleAllocated then
    Result := frmMain.Handle;
end;

procedure DoRename(aSessionEnd: Boolean = False);
var
  AnyError : Boolean;
begin
  wbForceTerminate := False;
  _wbProgressCallback := SaveProgress;
  wbShowStartTime := 1;
  wbStartTime := Now;
  wbCurrentTick := GetTickCount64;
  wbCurrentAction := 'Closing files';
  if Assigned(frmMain) then
    frmMain.mmoMessages.Clear;
  wbProgress(wbCurrentAction);

  xeContext.ForceClosedFiles;

{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.SaveContexts then
    TestSaveContextsReport('AFTER-FORCECLOSEDFILES');
  if Assigned(frmMain) then begin
    frmMain.TestEndSessionStage('forceclosedfiles');
    frmMain.TestCloseRouteModal(RenameErrorOwner);
  end;
{$ENDIF}

  if xeContext.Settings.DontSave then
    Exit;

  if not xeContext.HasRenameQueue then
    Exit;

  xeContext.EnsureBackupPath;

  wbCurrentAction := 'Renaming previously saved files';
  wbProgress(wbCurrentAction);

  _SaveProgress := False;
  var lUnattended := xeUnattended or aSessionEnd;
  AnyError := not xeContext.RenamePendingSaves(
    procedure(const aText: string)
    begin
      if lUnattended then
        xeSaveLogs('Error: ' + aText, False)
      else
        MessageBox(RenameErrorOwner, PChar(aText), 'Error', 0);
    end);
{$IFDEF XE_TEST_CONTROL_POINTS}
  TestSaveAfterRename(AnyError);
{$ENDIF}

  if AnyError then
    if lUnattended then begin
      xeSaveLogs('Error: One or more errors occured during renaming of saved modules. Please check the files in your data path: ' +
        xeContext.Settings.DataPath, False);
      if ExitCode = 0 then
        ExitCode := xeFailureExitCode;
    end else begin
      MessageBox(RenameErrorOwner, PChar('One or more errors occured during renaming of saved modules.'+#13#13+
      'Please check the files in your data path: ' + xeContext.Settings.DataPath), 'Error', 0);
      if _SaveProgress and Assigned(frmMain) then begin
        frmMain.FlushPostedMessages;
        frmMain.SaveLogs(False);
      end;
    end;

  wbCurrentAction := '';
end;

procedure TfrmMain.acBackExecute(Sender: TObject);
var
  Intf                        : IInterface;
begin
  if Assigned(BackHistory) and (BackHistory.Count > 0) then begin
    Intf := BackHistory.Last;
    BackHistory.Remove(Intf);
    JumpTo(Intf, True);
  end;
end;

procedure TfrmMain.acBackUpdate(Sender: TObject);
begin
  acBack.Enabled := Assigned(BackHistory) and (BackHistory.Count > 0);
end;

procedure TfrmMain.acForwardExecute(Sender: TObject);
var
  Intf                        : IInterface;
begin
  if Assigned(ForwardHistory) and (ForwardHistory.Count > 0) then begin
    Intf := ForwardHistory.Last;
    ForwardHistory.Remove(Intf);
    JumpTo(Intf, False);
  end;
end;

procedure TfrmMain.acForwardUpdate(Sender: TObject);
begin
  acForward.Enabled := Assigned(ForwardHistory) and (ForwardHistory.Count > 0);
end;

procedure TfrmMain.acScriptExecute(Sender: TObject);
var
  i: integer;
  s, t: string;
begin
  if not Assigned(Sender) then
    Exit;

  i := Pred((Sender as TAction).Tag);
  if i >= ScriptHotkeys.Count then
    Exit;

  t := ScriptHotkeys[i];
  with TStringList.Create do try
    LoadFromFile(t);
    s := Text;
  finally
    Free;
  end;

  ApplyScript(t, s);
end;

procedure TfrmMain.AddFile(const aFile: IwbFile);
var
  i, j, k: Integer;
  Present : Boolean;
begin
  if not xeContext.Settings.RequireLoadOrder then begin
    k := aFile.LoadOrder;
    if k >= 0 then
      for i := 0 to Pred(aFile.MasterCount[True]) do begin
        Present := False;
        for j := Low(Files) to high(Files) do
          if sameText(Files[j].FileName, aFile.Masters[i, True].FileName) then begin
            Present := True;
            Break;
          end;
        if not Present then
          begin
            if aFile.Masters[i, True].LoadOrder = -1 then begin
              aFile.Masters[i, True].ForceLoadOrder(k);
              Inc(k);
            end;

            AddFileInternal(aFile.Masters[i, True]);
          end;
      end;
    if k <> aFile.LoadOrder then
      aFile.ForceLoadOrder(k);
  end;

  AddFileInternal(aFile);
end;

procedure TfrmMain.AddFileInternal(const aFile: IwbFile);
begin
  SetLength(Files, Succ(Length(Files)));
  Files[High(Files)] := aFile;

  vstNav.AddChild(nil, Pointer(aFile));
  aFile._AddRef;
end;

procedure TfrmMain.ScrollToTheLastMessage;
begin
  if mniMessagesAutoscroll.Checked then
    mmoMessages.CaretY := mmoMessages.Lines.Count;
end;

procedure TfrmMain.AddMessage(const s: string);
begin
  var Strs := s.Split(CRLF);
  if Length(Strs) < 1 then
    SetLength(Strs, 1);
  for var t in Strs do begin
    mmoMessages.Lines.Add(t);
    stbMain.Panels[0].Text := t;
  end;

  ScrollToTheLastMessage;

  if pgMain.ActivePage <> tbsMessages then
    tbsMessages.Highlighted := True;
end;

procedure TfrmMain.RefuseStart(const aMessage: string);
begin
  if xeUnattended then begin
    AddMessage('Error: ' + aMessage);
    CheckResult := xeFailureExitCode;
  end else
    ShowMessage(aMessage);
  Close;
end;

procedure TfrmMain.FailUnattendedStart;
begin
  if xeUnattended then begin
    CheckResult := xeFailureExitCode;
    Close;
  end;
end;

procedure TfrmMain.RefuseMissingPlugin(const aName: string);
begin
  RefuseStart('Selected plugin "' + aName + '" does not exist');
end;

const
  InvalidFileNameChars = '\/*?:"<>|';

function IsValidWindowsFileName(const aFileName: string): Boolean;
var
  C: Char;
begin
  Result := aFileName <> '';

  if not Result then
    Exit;

  for C in aFileName do
  begin
    if Pos(C, InvalidFileNameChars) > 0 then
      Exit(False);
  end;
end;

function TfrmMain.NewFileLoadOrder: Integer;
begin
  Result := 0;
  if Length(Files) > 0 then begin
    for var lFile in Files do
      if lFile.LoadOrder > Result then
        Result := lFile.LoadOrder;
    Result := Succ(Result);
  end;
end;

function TfrmMain.AddNewFileName(const aFileName: string; aIsLight, aIsMedium: Boolean): IwbFile;
var
  LoadOrder : Integer;
begin
  Result := nil;

  if not IsValidWindowsFileName(aFileName) then
    raise Exception.CreateFmt('The specified filename:'#13#10#13#10'%s'#13#10#13#10'Contains one or more invalid characters:'#13#10#13#10'%s', [aFilename, InvalidFileNameChars]);

  if FileExists(xeContext.Settings.DataPath + aFileName) then begin
    if xeUnattended then
      AddMessage('Error: A file of that name exists already: ' + aFileName)
    else
      ShowMessage('A file of that name exists already.');
    Exit;
  end;

  LoadOrder := NewFileLoadOrder;
{
  if LoadOrder > 254 then begin
    ShowMessage('Maximum plugins count already reached. Adding 1 more would exceed the maximum index of 254');
    Exit;
  end;
}
  Result := xeContext.NewFile(xeContext.Settings.DataPath + aFileName, LoadOrder, aIsLight, aIsMedium);
  SetLength(Files, Succ(Length(Files)));
  Files[High(Files)] := Result;
  vstNav.AddChild(nil, Pointer(Result));
  Result._AddRef;
end;

function TfrmMain.AddNewFileName(const aFileName: string; aTemplate: PwbModuleInfo): IwbFile;
var
  LoadOrder : Integer;
begin
  Result := nil;

  if not IsValidWindowsFileName(aFileName) then
    raise Exception.CreateFmt('The specified filename:'#13#10#13#10'%s'#13#10#13#10'Contains one or more invalid characters:'#13#10#13#10'%s', [aFilename, InvalidFileNameChars]);

  if FileExists(xeContext.Settings.DataPath + aFileName) then begin
    if xeUnattended then
      AddMessage('Error: A file of that name exists already: ' + aFileName)
    else
      ShowMessage('A file of that name exists already.');
    Exit;
  end;

  LoadOrder := NewFileLoadOrder;

  Result := (xeContext as TwbLoadingGameContext).NewFile(xeContext.Settings.DataPath + aFileName, LoadOrder, aTemplate);
  SetLength(Files, Succ(Length(Files)));
  Files[High(Files)] := Result;
  vstNav.AddChild(nil, Pointer(Result));
  Result._AddRef;
end;

function GetSanitizedFilename(const aFilename: string): string;
var
  s: string;
begin
  Result := '';
  s := Trim(aFilename);
  if s = '' then
    Exit;

  if SameText(ExtractFileExt(s), '.esp') or
     SameText(ExtractFileExt(s), '.esm') or
     SameText(ExtractFileExt(s), '.esl') then
    s := ChangeFileExt(s, '');

  Result := s;
end;

function TfrmMain.AddNewFile(out aFile: IwbFile; aIsLight, aIsMedium: Boolean): Boolean;
var
  s: string;
begin
  aFile := nil;
  Result := False;
  s := '';
  if InputQuery('New Module File', 'Filename without extension:', s) then begin
    s := GetSanitizedFilename(s);
    if s = '' then
      Exit;

    if aIsLight then
      s := s + xeContext.GameDefObj.NewLightFileExtension
    else
      s := s + '.esp';

    aFile := AddNewFileName(s, aIsLight, aIsMedium);
    if Assigned(aFile) and xeContext.Settings.AlwaysLoadGameMaster then
      aFile.AddMasterIfMissing(xeContext.GameDefObj.GameMasterEsm);
    Result := Assigned(aFile);
  end;
end;

function TfrmMain.AddNewFile(out aFile: IwbFile; aTemplate: PwbModuleInfo): Boolean;
var
  s: string;
begin
  aFile := nil;
  Result := False;
  s := '';
  if InputQuery('New Module File', 'Filename without extension:', s) then begin
    s := GetSanitizedFilename(s);
    if s = '' then
      Exit;

    s := s + aTemplate.miExtension.ToString;

    aFile := AddNewFileName(s, aTemplate);
    if Assigned(aFile) and xeContext.Settings.AlwaysLoadGameMaster then
      aFile.AddMasterIfMissing(xeContext.GameDefObj.GameMasterEsm);
    Result := Assigned(aFile);
  end;
end;


function TfrmMain.AddRequiredMaster(const aMasterFile: IwbFile; const aTargetFile: IwbFile): Boolean;
var
  sl: TStringList;
begin
  if Assigned(aMasterFile) then begin
    sl := TStringList.Create;
    try
      sl.AddObject(aMasterFile.FileName, Pointer(aMasterFile));
      Result := AddRequiredMasters(sl, aTargetFile);
    finally
      sl.Free;
    end;
  end else
    Result := True;
end;

function TfrmMain.AddRequiredMasters(aMasters: TStrings; const aTargetFile: IwbFile; aSilent: Boolean = False): Boolean;
var
  sl                          : TStringList;
  i                           : Integer;
  WasEnabled                  : Boolean;
  PrevAction                  : string;
  lMasters                    : TwbFilesSet;
  lPlanned                    : TwbFiles;
begin
  lMasters := TwbFilesSet.Create;
  try
    for i := 0 to Pred(aMasters.Count) do begin
      if not Assigned(aMasters.Objects[i]) then
        raise Exception.Create('The required master "' + aMasters[i] + '" is not a loaded file');
      lMasters.Add(IwbFile(Pointer(aMasters.Objects[i])));
    end;
    lPlanned := aTargetFile.RequiredMastersFor(lMasters);
  finally
    lMasters.Free;
  end;

  if Length(lPlanned) = 0 then
    Exit(True);

  sl := TStringList.Create;
  sl.Sorted := True;
  sl.Duplicates := dupIgnore;
  try
    for var lFile in lPlanned do
      sl.AddObject(lFile.FileName, Pointer(lFile));

    Result := aSilent;
    if not Result then
      Result := MessageDlg('To continue the following files need to be added to "' +
        aTargetFile.FileName + '" as masters:'#13#13 + sl.Text +
        #13'Do you want to continue?', mtConfirmation, [mbYes, mbNo], 0) = mrYes;

    if Result then begin
      WasEnabled := pnlClient.Enabled;
      pnlClient.Enabled := False;
      UpdatePnlCancelVisible;
      try
        if WasEnabled then
          wbStartTime := Now;
        PrevAction := wbCurrentAction;
        if sl.Count = 1 then
          wbCurrentAction := 'Adding '+lPlanned[0].Name+' as new master to ' + aTargetFile.Name
        else
          wbCurrentAction := 'Adding '+sl.Count.ToString+' new masters to ' + aTargetFile.Name;
        AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] ' + wbCurrentAction);
        DoProcessMessages;
        aTargetFile.AddMastersIfMissing(sl);
        wbCurrentAction := 'Sorting masters for ' + aTargetFile.Name;
        DoProcessMessages;
        aTargetFile.SortMasters;
        AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Done adding and sorting masters.');
      finally
        wbCurrentAction := PrevAction;
        if WasEnabled then
          Caption := Application.Title;
        pnlClient.Enabled := WasEnabled;
        UpdatePnlCancelVisible;
      end;
    end;
  finally
    sl.Free;
  end;
end;

function TfrmMain.AddRequiredMasters(const aTarget: IwbElement; aIndex: Integer; const aSource: IwbElement): Boolean;
var
  lNeeded : TwbFiles;
begin
  try
    lNeeded := wbRequiredMastersForAssign(aTarget, aIndex, aSource);
  except
    on E: Exception do begin
      AddMessage(E.Message);
      Exit(False);
    end;
  end;
  Result := AskAddMasters(lNeeded, aTarget._File);
end;

function TfrmMain.AddRequiredMasters(const aSourceElement: IwbElement; const aTargetFile: IwbFile; aAsNew: Boolean; aSilent: Boolean = False): Boolean;
var
  lPlanned : TwbFiles;
begin
  var lMasters := TwbFilesSet.Create;
  try
    aSourceElement.ReportRequiredMasters(lMasters, aAsNew);
    lPlanned := aTargetFile.RequiredMastersFor(lMasters);
  finally
    lMasters.Free;
  end;

  Result := AskAddMasters(lPlanned, aTargetFile, aSilent);
end;

function TfrmMain.AskAddMasters(const aPlanned: TwbFiles; const aTargetFile: IwbFile; aSilent: Boolean): Boolean;
begin
  if Length(aPlanned) = 0 then
    Exit(True);

  var lRequiredMasters := TStringList.Create;
  try
    lRequiredMasters.Sorted := True;
    lRequiredMasters.Duplicates := dupIgnore;
    for var lFile in aPlanned do
      lRequiredMasters.AddObject(lFile.FileName, Pointer(lFile));

    Result := aSilent or (MessageDlg('To continue the following files need to be added to "' +
      aTargetFile.FileName + '" as masters:'#13#13 + lRequiredMasters.Text +
      #13'Do you want to continue?', mtConfirmation, [mbYes, mbNo], 0) = mrYes);

    if Result then
      aTargetFile.AddMastersIfMissing(lRequiredMasters);
  finally
    lRequiredMasters.Free;
  end;
end;

function TfrmMain.InNestedLoop: Boolean;
begin
  Result := (NestedPumpDepth > 0) or (HandleAllocated and not IsWindowEnabled(Handle));
end;

function TfrmMain.IsInputForNestedPump(const aMsg: TMsg): Boolean;
begin
  Result := False;
  if NestedPumpDepth < 1 then
    Exit;
  case aMsg.message of
    WM_KEYDOWN:
      if (aMsg.wParam = VK_TAB) and not pnlClient.Enabled and (GetKeyState(VK_CONTROL) >= 0) then
        Exit;
    WM_CHAR, WM_DEADCHAR, WM_SYSCHAR, WM_SYSDEADCHAR:
      ;
    WM_SYSKEYDOWN:
      if aMsg.wParam = VK_F4 then
        Exit;
    WM_MOUSEFIRST..WM_MOUSELAST:
      if (aMsg.message = WM_LBUTTONUP) or (aMsg.message = WM_MBUTTONUP) then
        Exit;
  else
    Exit;
  end;
  if (aMsg.hwnd <> Handle) and not IsChild(Handle, aMsg.hwnd) then
    Exit;
  if pnlCancel.HandleAllocated and ((aMsg.hwnd = pnlCancel.Handle) or IsChild(pnlCancel.Handle, aMsg.hwnd)) then
    Exit;
  Result := True;
end;

function TfrmMain.CloseQuery: Boolean;
begin
  if CloseConfirming then
    Exit(False);
  if not InNestedLoop then
    Exit(inherited CloseQuery);
  Result := False;
  if CloseDeferred then
    Exit;
  if CloseByUser and (LongActionDepth > 0) and (CancelableLongActionDepth = LongActionDepth) then begin
    CloseConfirming := True;
    try
      if MessageDlg('Cancel the current operation and close?', mtConfirmation, mbYesNo, 0, mbNo) <> mrYes then
        Exit;
    finally
      CloseConfirming := False;
    end;
    wbForceTerminate := True;
    PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] Close requested: canceling the current operation.');
  end else
    PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] Close requested: waiting for the current operation to end.');
  CloseDeferred := True;
end;

procedure TfrmMain.WMClose(var Message: TWMClose);
begin
  CloseByUser := True;
  try
    inherited;
  finally
    CloseByUser := False;
  end;
end;

procedure TfrmMain.WMQueryEndSession(var Message: TWMQueryEndSession);
begin
  Message.Result := 0;
  if InNestedLoop or (LongActionDepth > 0) or not pnlClient.Enabled then
    PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] Windows session end refused: an operation is running.')
  else if LoadersRunning > 0 then begin
    if Length(Files) > 0 then
      PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] Windows session end refused: modules are being loaded.')
    else
      Message.Result := LRESULT(inherited CloseQuery);
  end else begin
    CloseInProgress := True;
    try
      if inherited CloseQuery then begin
{$IFDEF XE_TEST_CONTROL_POINTS}
        TestSaveCaller('endsession');
{$ENDIF}
        if not UnattendedSaveFailed then
          case SaveChanged of
            srAbort:
              Exit;
            srError:
              if xeUnattended then begin
                if CheckResult = 0 then
                  CheckResult := xeFailureExitCode;
              end else
                Exit;
          end;
        Message.Result := 1;
      end;
    finally
      CloseInProgress := False;
    end;
  end;
  if Message.Result <> 0 then
    SessionEndPending := True;
end;

procedure TfrmMain.WMEndSession(var Message: TWMEndSession);
begin
  if not Message.EndSession then
    SessionEndPending := False;
  inherited;
end;

function TfrmMain.AppWindowHook(var Message: TMessage): Boolean;
begin
  Result := False;
  if Message.Msg = WM_QUERYENDSESSION then begin
    SessionEndPending := True;
    Exit;
  end;
  if Message.Msg <> WM_ENDSESSION then
    Exit;
  if not TWMEndSession(Message).EndSession then begin
    SessionEndPending := False;
    Exit;
  end;
  Result := SessionEnding or ClosedDown;
  if Result or InNestedLoop or (LongActionDepth > 0) or not pnlClient.Enabled then
    Exit;
  SessionEnding := True;
  try
    StopBackgroundWork;
    CloseDown;
    DoRename(True);
  except
    on E: Exception do begin
      xeSaveLogs('Error: ' + E.ClassName + ': ' + E.Message, False);
      if ExitCode = 0 then
        ExitCode := xeFailureExitCode;
    end;
  end;
end;

function TfrmMain.IsShortCut(var Message: TWMKey): Boolean;
begin
  if NestedPumpDepth > 0 then
    Exit(False);
  Result := inherited IsShortCut(Message);
end;

procedure TfrmMain.ApplicationIdle(Sender: TObject; var Done: Boolean);
begin
  MessageScopeClose(0);
end;

function TfrmMain.MessageScopeOpen: Integer;
begin
  Result := Length(MessageScopeMarks);
  if wbParallelRefBuilds = 0 then
    Exit;
  MessageScopeCarry(nil);
  for var lData in ViewRootDatas do
    MessageScopeCarry(lData.Element);
end;

procedure TfrmMain.MessageScopeCarry(const aElement: IwbElement);
var
  lMark  : Int64;
  lCount : Integer;
begin
  lCount := Length(MessageScopeMarks);
  try
    SetLength(MessageScopeMarks, Succ(lCount));
    SetLength(MessageScopeDepths, Succ(lCount));
    if wbOperationScopeEnter(aElement, lMark) then begin
      MessageScopeMarks[lCount] := lMark;
      MessageScopeDepths[lCount] := wbOperationScopeDepth;
      Exit;
    end;
  except
    SetLength(MessageScopeMarks, lCount);
    SetLength(MessageScopeDepths, lCount);
    raise;
  end;
  SetLength(MessageScopeMarks, lCount);
  SetLength(MessageScopeDepths, lCount);
end;

procedure TfrmMain.ScopedDispatch(const aProc: TWndMethod; var Message: TMessage);
begin
  if (wbParallelRefBuilds = 0) or (Length(MessageScopeMarks) > 0) then begin
    aProc(Message);
    Exit;
  end;
  var lScopes := Length(MessageScopeMarks);
  try
    MessageScopeOpen;
    aProc(Message);
  finally
    MessageScopeClose(lScopes);
  end;
end;

procedure TfrmMain.MessageScopeClose(aDownTo: Integer);
begin
  while Length(MessageScopeMarks) > aDownTo do begin
    var lTop := High(MessageScopeMarks);
    if MessageScopeDepths[lTop] < wbOperationScopeDepth then
      Break;
    if MessageScopeDepths[lTop] = wbOperationScopeDepth then
      wbOperationScopeLeave(MessageScopeMarks[lTop]);
    SetLength(MessageScopeMarks, lTop);
    SetLength(MessageScopeDepths, lTop);
  end;
end;

procedure TfrmMain.ApplicationMessage(var Msg: TMsg; var Handled: Boolean);
begin
  Inc(MessageScopeRetrievals);
  MessageScopeClose(0);
  MessageScopeOpen;
  if IsInputForNestedPump(Msg) then begin
    Handled := True;
    Exit;
  end;
  if (Msg.message = 524 {WM_XBUTTONUP}) and not InNestedLoop then
    {$IFDEF WIN32}
    case LongRec(Msg.wParam).Hi of
    {$ENDIF WIN32}
    {$IFDEF WIN64}
    case LongRec(Int64Rec(Msg.wParam).Lo).Hi of
    {$ENDIF WIN64}
      1: Handled := acBack.Execute;
      2: Handled := acForward.Execute;
    end;
end;

procedure TfrmMain.mniMainPluggyLinkClick(Sender: TObject);
begin
  (Sender as TMenuItem).Checked := True;

  if mniMainPluggyLinkReference.Checked then
    PluggyLinkState := plsReference
  else if mniMainPluggyLinkBaseObject.Checked then
    PluggyLinkState := plsBase
  else if mniMainPluggyLinkInventory.Checked then
    PluggyLinkState := plsInventory
  else if mniMainPluggyLinkEnchantment.Checked then
    PluggyLinkState := plsEnchantment
  else if mniMainPluggyLinkSpell.Checked then
    PluggyLinkState := plsSpell
  else
    PluggyLinkState := plsNone;

  if (PluggyLinkState = plsNone) or Assigned(PluggyLinkThread) and (PluggyLinkThread.Terminated or PluggyLinkThread.Finished) then
    FreeAndNil(PluggyLinkThread);

  if (PluggyLinkState <> plsNone) then
    if not Assigned(PluggyLinkThread) then begin
      if xeContext.GameDefObj.GameMode = gmTES4 then
        PluggyLinkThread := TPluggyLinkThread.Create(False)
      else
        PluggyLinkThread := TGameLinkThread.Create(False);
    end else
      UpdateActiveFromPluggyLink;
end;

procedure TfrmMain.BuildAllRef;
var
  i     : Integer;
  _File : IwbFile;
begin
  wbStartTime := Now;
  pgMain.ActivePage := tbsMessages;

  pnlClient.Enabled := False;
  UpdatePnlCancelVisible;
  try
    for i := Low(Files) to High(Files) do begin
      _File := Files[i];
      if not (csRefsBuild in _File.ContainerStates) then begin
        pgMain.ActivePage := tbsMessages;
        wbCurrentAction := 'Building reference information for ' + _File.Name;
        AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] ' + wbCurrentAction);
        DoProcessMessages;
        _File.BuildRef;
      end;
    end;
    AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] All done!');
  finally
    wbCurrentAction := '';
    Caption := Application.Title;
    pnlClient.Enabled := True;
    UpdatePnlCancelVisible;
  end;
end;

procedure TfrmMain.mniNavHeaderINFOClick(Sender: TObject);
var
  i: Integer;
begin
  UserWasActive := True;

  if mniNavHeaderINFObyFormID.Checked then
    i := 1
  else
    i := 0;
  Settings.WriteInteger('Nav','INFOSort', i);
  Settings.UpdateFile;
  vstNav.Header.SortTree;
  vstNav.ScrollIntoView(vstNav.FocusedNode, True);
end;

function TfrmMain.ByRefSelectionIncludesAnyDeepCopyRecords(aSelection: TDynMainRecords): Boolean;
var
  i                           : Integer;
  MainRecord                  : IwbMainRecord;
begin
  Result := True;
  if Length(aSelection) < 1 then
    aSelection := GetRefBySelectionAsMainRecords;
  if Length(aSelection) < 1 then
    Exit;
  for i := Low(aSelection) to High(aSelection) do begin
    MainRecord := aSelection[i];
    if Assigned(MainRecord.ChildGroup) then
      Exit;
  end;
  Result := False;
end;

function TfrmMain.ByRefSelectionIncludesNonCopyNewRecords(aSelection: TDynMainRecords): Boolean;
var
  i                           : Integer;
  MainRecord                  : IwbMainRecord;
  Signature                   : TwbSignature;
begin
  Result := True;
  if Length(aSelection) < 1 then
    aSelection := GetRefBySelectionAsMainRecords;
  if Length(aSelection) < 1 then
    Exit;
  for i := Low(aSelection) to High(aSelection) do begin
    MainRecord := aSelection[i];
    Signature := MainRecord.Signature;
    if (Signature = 'CELL') or (Signature = 'WRLD') or (Signature = 'ROAD') or (Signature = 'LAND') or (Signature = 'PGRD') or (Signature = 'NAVM') or (Signature = 'NAVI') then
      Exit;
  end;
  Result := False;
end;

function TfrmMain.ByRefSelectionCopyRefused(const aSelection: TDynMainRecords; aAsNew, aDeep: Boolean): Boolean;
begin
  Result := False;
  for var lRecord in aSelection do
    if xeContext.CopyOfferRefusal(lRecord, aAsNew, aDeep) <> '' then
      Exit(True);
end;

function TfrmMain.ByRefSelectionIncludesOnlyDeepCopyRecords(aSelection: TDynMainRecords): Boolean;
begin
  Result := False;
end;

procedure TfrmMain.cbRegExFilterClick(Sender: TObject);
begin
  if edFileNameFilter.Text <> '' then
    edFileNameFilterChange(Sender);
end;

procedure TfrmMain.ConflictLevelForMainRecord(const aMainRecord: IwbMainRecord; out aConflictAll: TConflictAll; out aConflictThis: TConflictThis);
begin
  ConflictView.LevelForMainRecord(aMainRecord, Files,
    procedure(const aMessage: string) begin PostAddMessage(aMessage); end,
    aConflictAll, aConflictThis);
end;

function TfrmMain.ConflictLevelForNodeDatas(const aNodeDatas: PViewNodeDatas; aNodeCount: Integer; aSiblingCompare, aInjected: Boolean): TConflictAll;
begin
  Result := wbConflictLevelForNodeDatas(aNodeDatas, aNodeCount, aSiblingCompare, aInjected);
end;

procedure AfterCopyAdjustSpawnRate(const aElement: IwbElement);
var
  MainRecord         : IwbMainRecord;
  LeveledListEntries : IwbContainerElementRef;
  LeveledListEntry   : IwbContainerElementRef;
  EntryData          : IwbContainerElementRef;
  ListDef            : IwbSubRecordArrayDef;
  Entries            : array of IwbContainerElementRef;
  i, j               : Integer;
const
  Counts : array [0..8] of Integer = (1,1,2,2,2,2,2,3,3);
begin
  if Supports(aElement, IwbMainRecord, MainRecord) then begin

    LeveledListEntries := MainRecord.ElementByName['Leveled List Entries'] as IwbContainerElementRef;
    if not Assigned(LeveledListEntries) then
      Exit;

    for i := 0 to Pred(LeveledListEntries.ElementCount) do
      if Supports(LeveledListEntries.Elements[i], IwbContainerElementRef, LeveledListEntry) then begin
        SetLength(Entries, Succ(Length(Entries)));
        Entries[High(Entries)] := LeveledListEntry;
      end;

    var lAdjustedCount := Length(Entries) * Succ(Length(Counts));
    if Supports(LeveledListEntries.Def, IwbSubRecordArrayDef, ListDef) and (ListDef.MaxCount > 0) and
       (UInt64(lAdjustedCount) > ListDef.MaxCount) then begin
      wbProgress('Not adjusted: %s would hold %d entries, the maximum is %s', [MainRecord.Name, lAdjustedCount, UIntToStr(ListDef.MaxCount)]);
      Exit;
    end;

    for i := Low(Entries) to High(Entries) do
      for j := Low(Counts) to High(Counts) do begin
        LeveledListEntry := LeveledListEntries.Assign(Low(Integer), Entries[i], False) as IwbContainerElementRef;
        if Supports(LeveledListEntry.ElementBySignature['LVLO'], IwbContainerElementRef, EntryData) then
          LeveledListEntry := EntryData;
        var lCount := LeveledListEntry.ElementByName['Count'];
        if Assigned(lCount) and (lCount.Def.DefType = dtEmpty) then begin
          var lLevel := LeveledListEntry.Elements[0].NativeValue;
          var lObject := LeveledListEntry.Elements[2].NativeValue;
          LeveledListEntry.SetToDefault;
          LeveledListEntry.Elements[0].NativeValue := lLevel;
          LeveledListEntry.Elements[2].NativeValue := lObject;
          lCount := LeveledListEntry.ElementByName['Count'];
        end;
        lCount.NativeValue := Counts[j];
      end;
  end;
end;

function TfrmMain.CopyInto(AsNew, AsWrapper, AsSpawnRate, DeepCopy, AllowOverwrite: Boolean; const aElements: TDynElements; aAfterCopyCallback: TwbAfterCopyCallback): TDynElements;
var
  Elements             : TDynElements;
  MainRecord           : IwbMainRecord;
  Master               : IwbMainRecord;
  TargetFile           : IwbFile;
  sl                   : TStringList;
  i, j                 : Integer;
  EditorID             : string;
  EditorIDPrefixRemove : string;
  EditorIDSuffixRemove : string;
  EditorIDPrefix       : string;
  EditorIDSuffix       : string;
  Multiple             : Boolean;
  PrevOverwriteResult  : TModalResult;
  PrevDeleteResult     : TModalResult;
  lResult              : TDynElements;
  Operation            : string;
  lOptions             : TwbCopyOptions;
  lConfirmOverwrite    : TwbCopyDecision;
  lConfirmRemove       : TwbCopyDecision;
begin
  Result := nil;
  lResult := nil;
  Elements := aElements;

  if Assigned(aAfterCopyCallback) then begin
    Assert(not AsNew);
    Assert(not AsWrapper);
    Assert(not AsSpawnRate);
    Assert(not DeepCopy);
  end;

  if AsSpawnRate then begin
    Assert(not AsNew);
    Assert(not AsWrapper);
    Assert(not DeepCopy);
    aAfterCopyCallback := AfterCopyAdjustSpawnRate;
  end;

  sl := TStringList.Create;
  sl.Sorted := True;
  sl.Duplicates := dupIgnore;
  try
    j := -1;

    begin
      var lMasters := TwbFilesSet.Create;
      try
        for i := Low(Elements) to High(Elements) do begin
          if not Elements[i].CanCopy then begin
            if j < 0 then begin
              Elements := Copy(Elements);
              j := i;
            end;
          end else begin
            Elements[i].ReportRequiredMastersForCopy(lMasters, AsNew, DeepCopy);
            if j >= 0 then begin
              Elements[j] := Elements[i];
              Inc(j);
            end;
          end;
        end;
        for var lFile in lMasters do
          sl.AddObject(lFile.FileName, Pointer(lFile));
      finally
        FreeAndNil(lMasters);
      end;
    end;

    if j >= 0 then
      SetLength(Elements, j);

    if Length(Elements) < 1 then
      Exit;

    j := 0;
    for i := 0 to Pred(sl.Count) do
      with IwbFile(Pointer(sl.Objects[i])) do
        if LoadOrder > j then
          j := LoadOrder;

    AllowOverwrite := AllowOverwrite and (not (AsNew or AsWrapper or AsSpawnRate));

    PrevOverwriteResult := mrNone;
    PrevDeleteResult := mrNone;

    lOptions := Default(TwbCopyOptions);
    if AllowOverwrite then begin
      lConfirmOverwrite := function(const aTarget, aSource: IwbElement): Boolean
      begin
        case PrevOverwriteResult of
          mrYesToAll: Result := True;
          mrNoToAll: Result := False;
        else
          PrevOverwriteResult := MessageDlg('Do you want to overwrite:' + CRLF + CRLF +
            aTarget.FullPath + CRLF + CRLF +
            'with' + CRLF + CRLF +
            aSource.FullPath + '?',
            mtConfirmation, mbYesNo + mbYesAllNoAllCancel, 0, mbNo);
          Result := PrevOverwriteResult in [mrYes, mrYesToAll];
          if PrevOverwriteResult = mrCancel then begin
            wbProgress('Aborting...');
            Abort;
          end;
        end;
      end;
      lConfirmRemove := function(const aTarget, aSource: IwbElement): Boolean
      var
        s: string;
      begin
        case PrevDeleteResult of
          mrYesToAll: Result := True;
          mrNoToAll: Result := False;
        else
          if Assigned(aTarget) then
            s := 'The source' + CRLF + CRLF +
              aSource.FullPath + CRLF + CRLF +
             'is flagged as deleted. Do you want to remove the target ' + CRLF + CRLF +
              aTarget.FullPath + CRLF + CRLF +
              'instead of copying the deleted record?'
          else
            s := 'The source' + CRLF + CRLF +
              aSource.FullPath + CRLF + CRLF +
             'is flagged as deleted, and the target doesn''t exist.' + CRLF + CRLF +
             'Do you want to skip copying this record?';
          PrevDeleteResult := MessageDlg(s,
            mtConfirmation, mbYesNo + mbYesAllNoAllCancel, 0, mbNo);
          Result := PrevDeleteResult in [mrYes, mrYesToAll];
          if PrevDeleteResult = mrCancel then begin
            wbProgress('Aborting...');
            Abort;
          end;
        end;
      end;
      lOptions.Rules.CanOverwrite := function (const aTarget, aSource: IwbElement): TwbCanOverwriteAction
      begin
        Result := TwbCopyOptions.OverwriteAction(aTarget, aSource, lConfirmOverwrite, lConfirmRemove);

        case Result of
          coCopy:
            if Assigned(aTarget) then
              wbProgress('Overwriting "%s" with "%s"', [aTarget.FullPath, aSource.FullPath]);
          coDelete:
            if Assigned(aTarget) then
              wbProgress('Removing "%s"', [aTarget.FullPath]);
          coSkip:
            wbProgress('Skipping "%s"', [aSource.FullPath]);
        end;

      end;
    end;
    try
      with TfrmModuleSelect.Create(Self) do try

        AllModules := xeContext.ModuleList.ModulesByLoadOrder(True).FilteredByFlag(mfValid).FilteredBy(function(a: PwbModuleInfo): Boolean
          begin
            Result := mfTemplate in a.miFlags;
            if not Result then
              Result := Assigned(a.miFile) and a._File.AcceptsCopiesOf(Elements, AsNew, AsWrapper, j);
            if Result and AsNew then begin
              if mfHasUpdateFlag in a.miFlags then
                Exit(False);
              if Assigned(a.miFile) and a._File.IsUpdate then
                Exit(False);
            end;
          end);

        Multiple := TwbCopyOptions.IsMultiple(Elements);
        var lNoIdentity := AsNew and xeContext.GameDefObj.IsMorrowind;
        for var lElement in Elements do begin
          var lRecord: IwbMainRecord;
          if lNoIdentity and (not Supports(lElement, IwbMainRecord, lRecord) or lRecord.Def.IsKeyedByIdentity) then
            lNoIdentity := False;
        end;
        EditorID := '';
        EditorIDPrefixRemove := '';
        EditorIDSuffixRemove := '';
        EditorIDPrefix := '';
        EditorIDSuffix := '';

        if not Multiple then begin
          MainRecord := (Elements[0] as IwbMainRecord);
          Master := MainRecord.MasterOrSelf;
          if not (AsNew or AsWrapper) then begin
            if not AllowOverwrite then
              AllModules := AllModules.FilteredBy(function(a: PwbModuleInfo): Boolean
                var
                  i: Integer;
                begin
                  Result := mfTemplate in a.miFlags;
                  if not Result then begin
                    Result := not a._File.Equals(Master._File);
                    if Result then
                      for i := 0 to Pred(Master.OverrideCount) do begin
                        Result := not a._File.Equals(Master.Overrides[i]._File);
                        if not Result then
                          Exit;
                      end;
                  end;
                end);
          end else if not lNoIdentity then begin
            EditorID := MainRecord.EditorID;
            repeat
              if AsWrapper then begin
                if not InputQuery('EditorID', 'Please enter the EditorID for the wrapped copy', EditorID) then
                  Exit;
              end
              else begin
                // skip asking for changes if holding shift
                if AsNew and (GetKeyState(VK_SHIFT) < 0) then
                  Break;
                if not InputQuery('EditorID', 'Please change the EditorID', EditorID) then
                  Exit;
              end;
              if EditorID = '' then
                Break;
              if not SameText(EditorID, MainRecord.EditorID) then
                Break;
              if AsWrapper then
                ShowMessage('You need to specify a different EditorID for the wrapped copy.')
              else if MessageDlg('Are you sure you don''t want to change the EditorID?' +
                ' EditorID conflicts will cause error messages in CS when loading.',
                mtWarning, [mbYes, mbNo], 0, mbNo) = mrYes then
                Break;
            until False;
          end;
        end
        else begin
          if AsWrapper then
            if Elements[0].ElementType <> etMainRecord then
              raise Exception.Create('Can not wrap complete groups');

          if (AsNew or AsWrapper) and not lNoIdentity then
            repeat
              // skip asking for changes if holding shift
              if AsNew and (GetKeyState(VK_SHIFT) < 0) then
                Break;
              if not InputQuery('EditorID Prefix', 'Please enter the prefix that should be removed from the EditorIDs if present', EditorIDPrefixRemove) then
                Exit;
              if not InputQuery('EditorID Suffix', 'Please enter the suffix that should be removed from the EditorIDs if present', EditorIDSuffixRemove) then
                Exit;
              if not InputQuery('EditorID Prefix', 'Please enter the prefix that should be added to EditorIDs', EditorIDPrefix) then
                Exit;
              if not InputQuery('EditorID Suffix', 'Please enter the suffix that should be added to EditorIDs', EditorIDSuffix) then
                Exit;
              if (EditorIDPrefix <> '') or (EditorIDSuffix <> '') then
                Break;
              if AsWrapper then
                ShowMessage('You need to specify a prefix or suffix.')
              else if MessageDlg('Are you sure you don''t want to change the EditorID?' +
                ' EditorID conflicts will cause error messages in CS when loading.',
                mtWarning, [mbYes, mbNo], 0, mbNo) = mrYes then
                Break;
            until False;
        end;


        if Multiple then
          Caption := 'Which files do you want to add these records to?'
        else
          Caption := 'Which files do you want to add this record to?';

        FilterFlag := mfValid;
        SelectFlag := mfTagged;
        AllModules.ExcludeAll(mfTagged);
        _PreviousCopyIntoSelectedModules.IncludeAll(mfTagged);
        MinSelect := 1;
        AllowCancel;

        if ShowModal <> mrOK then
          Exit;

        if Length(SelectedModules) < 1 then
          Exit;

        _PreviousCopyIntoSelectedModules := Copy(SelectedModules);

        Operation := 'Copying ';
        if AsNew then
          Operation := Operation + 'as new record'
        else if AsWrapper then
          Operation := Operation + 'as wrapper'
        else if AsSpawnRate then
          Operation := Operation + 'as spawn rate adjuster'
        else begin
          Operation := Operation + 'as override';
          if AllowOverwrite then
            Operation := Operation + ' (with overwrite)';
        end;

        SetLength(lResult, Length(Elements));

        if AsWrapper then
          lOptions.Mode := cmWrapper
        else if AsNew then
          lOptions.Mode := cmNew;
        lOptions.DeepCopy := DeepCopy;
        lOptions.AllowOverwrite := AllowOverwrite;
        lOptions.EditorID := EditorID;
        lOptions.Rules.PrefixRemove := EditorIDPrefixRemove;
        lOptions.Rules.SuffixRemove := EditorIDSuffixRemove;
        lOptions.Rules.Prefix := EditorIDPrefix;
        lOptions.Rules.Suffix := EditorIDSuffix;
        lOptions.Operation := Operation;
        lOptions.AfterCopy := aAfterCopyCallback;

        PerformLongAction(Operation, '', procedure
        var
          i, j: Integer;
        begin
          for i := Low(SelectedModules) to High(SelectedModules) do
            begin
              if mfTemplate in SelectedModules[i].miFlags then begin
                TargetFile := nil;
                while not Assigned(TargetFile) do
                  if not AddNewFile(TargetFile, SelectedModules[i]) then
                    Break;
                if Assigned(TargetFile) then
                  _PreviousCopyIntoSelectedModules[i] := TargetFile.ModuleInfo;
              end else
                TargetFile := SelectedModules[i]._File;

              if Assigned(TargetFile) then begin
                sl.Clear;
                var lMasters2 := TwbFilesSet.Create;
                try
                  var lReportRules := lOptions.Rules;
                  lReportRules.EditorID := lOptions.EditorID;
                  for j := Low(Elements) to High(Elements) do
                    Elements[j].ReportRequiredMastersForCopy(lMasters2, AsNew, DeepCopy, TargetFile, lReportRules);
                  for var lFile in lMasters2 do
                    sl.AddObject(lFile.FileName, Pointer(lFile));
                finally
                  FreeAndNil(lMasters2);
                end;
              end;

              if Assigned(TargetFile) and AddRequiredMasters(sl, TargetFile,
                mfTemplate in SelectedModules[i].miFlags) then
                TargetFile.AddCopies(Elements, lResult, lOptions);
            end;
          wbCurrentProgress := '';
        end);
        Result := lResult;
      finally
        Free;
      end;
    finally
      lOptions.Rules.CanOverwrite := nil;
      lConfirmOverwrite := nil;
      lConfirmRemove := nil;
    end;
  finally
    sl.Free;
  end;
end;

procedure TfrmMain.AddNewFileWithDialog;
begin
  with TfrmModuleSelect.Create(Self) do try
    AllModules := xeContext.ModuleList.ModulesByLoadOrder(True).FilteredByFlag(mfValid).FilteredByFlag(mfTemplate);
    Caption := 'What type of module do you want to create?';

    FilterFlag := mfValid;
    SelectFlag := mfTagged;
    AllModules.ExcludeAll(mfTagged);
    MinSelect := 1;
    AllowCancel;

    if ShowModal <> mrOK then
      Exit;

    if Length(SelectedModules) <> 1 then
      Exit;

    if not (mfTemplate in SelectedModules[0].miFlags) then
      Exit;

    var NewFile: IwbFile := nil;
    AddNewFile(NewFile, SelectedModules[0]);

  finally
    Free;
  end;
end;

procedure TfrmMain.mniNavChangeReferencingRecordsClick(Sender: TObject);
var
  s                           : string;
  NewFormID                   : TwbFormID;
  OldFormID                   : TwbFormID;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not xeContext.LoaderDone then
    Exit;

  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  MainRecord := NodeData.Element as IwbMainRecord;

  var lStop := xeContext.NameReferencesStop;
  if lStop <> '' then begin
    ShowMessage('Change Referencing Records can not run: ' + lStop);
    Exit;
  end;
  var lOutside := xeContext.NameReferencesOutside;
  if lOutside <> '' then
    AddMessage('Change Referencing Records: NAME references build no entries in ' + lOutside + ', so records there are not listed');

  if not EditWarn then
    Exit;

  var lUpdate: TwbReferenceUpdate;
  try
    lUpdate := MainRecord.MasterOrSelf.PlanReferenceUpdate;
  except
    on E: Exception do begin
      ShowMessage('Error: ' + E.Message);
      Exit;
    end;
  end;

  if InputQuery('New FormID', 'Please enter the new FormID in hex. e.g. 0404CC43. The FormID needs to be a load order corrected form ID.', s) then try
    NewFormID := TwbFormID.FromStr(s);
    NewFormID.CheckAssignable(xeContext.SlotLayout);

    OldFormID := MainRecord.LoadOrderFormID;
    if NewFormID = OldFormID then begin
      ShowMessage('Old and new FormID are identical');
      Exit;
    end;

    if xeContext.GameDefObj.IsMorrowind then begin
      var lTarget := xeContext.RecordByLoadOrderFormID(NewFormID, nil);
      if not Assigned(lTarget) then begin
        ShowMessage('Change Referencing Records: no record has the key ' + NewFormID.ToDisplayString(xeContext.SlotLayout));
        Exit;
      end;
      lUpdate := MainRecord.MasterOrSelf.PlanReferenceUpdate;
      lUpdate.Pin(MainRecord, lTarget);
    end;

    if Length(lUpdate.Items) > 0 then
      ShowChangeReferencedBy(OldFormID, NewFormID, lUpdate, False)
    else
      raise Exception.Create('No other records reference this record');
  except
    on E: Exception do
      ShowMessage('Error: ' + E.Message);
  end;
end;

function TfrmMain.CheckForErrorsLinear(const aElement: IwbElement; LastRecord: IwbMainRecord; aRun: TwbCheckRun): IwbMainRecord;
var
  KeepAlive                   : IwbKeepAliveRoot;
  Error                       : string;
  Container                   : IwbContainerElementRef;
  i                           : Integer;
begin
  KeepAlive := wbCreateMainRecordKeepAliveRoot(aElement);
  Error := aElement.CheckIn(aRun);
  var lNotice := aRun.NoticeFor(aElement);
  if lNotice <> '' then
    wbProgress(lNotice);
  if Error <> '' then begin
    Result := aElement.ContainingMainRecord;
    // first error in this record - show record's name
    if Assigned(Result) and (Result <> LastRecord) then begin
      Inc(ErrorsCount);
      wbCurrentProgress := Format('Processed Records: %d, Errors found: %d', [CheckedCount, ErrorsCount]);
      wbProgress(Result.Name);
    end;
    wbProgress('    ' + aElement.Path + ' -> ' + Error);
  end else begin
    // passing through last record with error
    Result := LastRecord;
    wbTick;
  end;

  if Supports(aElement, IwbContainerElementRef, Container) then
    for i := 0 to Pred(Container.ElementCount) do
      Result := CheckForErrorsLinear(Container.Elements[i], Result, aRun);

  if aElement.ElementType = etMainRecord then begin
    Inc(CheckedCount);
    wbCurrentProgress := Format('Processed Records: %d, Errors found: %d', [CheckedCount, ErrorsCount]);
  end;
end;

function TfrmMain.CheckForErrors(const aIndent: Integer; const aElement: IwbElement): Boolean;
var
  Error                       : string;
  Container                   : IwbContainerElementRef;
  i                           : Integer;
begin
  Error := aElement.Check;
  Result := Error <> '';
  if Result then begin
    Error := aElement.Check;
    wbProgress(StringOfChar(' ', aIndent * 2) + aElement.Name + ' -> ' + Error);
  end else
    wbProgress('');
//!!!!
  if Supports(aElement, IwbContainerElementRef, Container) then
    for i := Pred(Container.ElementCount) downto 0 do
      Result := CheckForErrors(aIndent + 1, Container.Elements[i]) or Result;

  if Result and (Error = '') then begin
    wbProgress(StringOfChar(' ', aIndent * 2) + 'Above errors were found in :' + aElement.Name);
  end;
end;

procedure TfrmMain.CheckHistoryRemove(const aList: IInterfaceList; const aMainRecord: IwbMainRecord);
var
  i                           : Integer;
  Intf                        : IInterface;
  HistoryEntry                : IHistoryEntry;
begin
  if not Assigned(aList) then
    Exit;
  if not Assigned(aMainRecord) then
    Exit;
  for i := Pred(aList.Count) downto 0 do begin
    Intf := aList[i];
    if Supports(Intf, IHistoryEntry, HistoryEntry) then
      if HistoryEntry.Remove(aMainRecord) then
        aList.Remove(Intf);
  end;
end;

procedure TfrmMain.CheckViewForChange;
begin
  if Assigned(ViewTree) and ViewTree.IsStale then
    PostResetActiveTree;
end;

function TfrmMain.ViewRefreshDue: Boolean;
begin
  Result := Assigned(ViewTree) and xeContext.LoaderDone and Enabled and pnlClient.Enabled and
    (pgMain.ActivePage = tbsView) and not PendingResetActiveTree and not ViewRebuilding and not RebuildingViewTree and
    not ScriptRunning and not tmrPendingSetActive.Enabled and
    ([tsEditing, tsEditPending, tsOLEDragging, tsOLEDragPending, tsVCLDragging, tsVCLDragPending, tsLeftButtonDown,
      tsMiddleButtonDown, tsRightButtonDown] * vstView.TreeStates = []) and
    ([tsOLEDragging, tsOLEDragPending, tsVCLDragging, tsVCLDragPending] * vstNav.TreeStates = []) and
    (vstView.Header.States * [hsDragging, hsDragPending, hsColumnWidthTracking, hsColumnWidthTrackPending, hsHeightTracking,
      hsHeightTrackPending, hsResizing] = []) and
    ViewTree.IsStale;
end;

procedure TfrmMain.mniNavCheckForCircularLeveledListsClick(Sender: TObject);

  procedure CheckGroup(const aGroup: IwbGroupRecord);
  var
    i          : Integer;
    MainRecord : IwbMainRecord;
  begin
    if not Assigned(aGroup) then
      Exit;
    for i := 0 to Pred(aGroup.ElementCount) do
      if Supports(aGroup.Elements[i], IwbMainRecord, MainRecord) then try
        wbLeveledListCheckCircular(MainRecord.WinningOverride, nil);
      except
        on e: Exception do
          PostAddMessage(E.Message);
      end;
  end;

var
  i     : Integer;
  _File : IwbFile;
begin
  if xeContext.GameDefObj.IsMorrowind then begin
    if not xeContext.LoaderDone then begin
      PostAddMessage('Circular leveled lists cannot be checked while the background loader is running');
      Exit;
    end;
    PerformLongAction('Checking for Circular Leveled Lists', '', procedure
    begin
      xeContext.CheckLeveledCycles(procedure(aLine: string) begin PostAddMessage(aLine); end);
    end, True);
    Exit;
  end;
  ResetAllTags;
  for i := Low(Files) to High(Files) do begin
    _File := Files[i];
    CheckGroup(_File.GroupBySignature['LVLI']);
    CheckGroup(_File.GroupBySignature['LVLC']);
    CheckGroup(_File.GroupBySignature['LVLN']);
    CheckGroup(_File.GroupBySignature['LVSP']);
  end;
end;

procedure TfrmMain.mniNavCheckForErrorsClick(Sender: TObject);
begin
  UserWasActive := True;

  PerformLongAction('Checking for Errors', '', procedure
  var
    Nodes                       : TNodeArray;
    NodeData                    : PNavNodeData;
    i                           : Integer;
  begin
    ErrorsCount := 0;
    CheckedCount := 0;

    var lRun := TwbCheckRun.Create;
    try
      Nodes := vstNav.GetSortedSelection(True);
      for i := Low(Nodes) to High(Nodes) do begin
        NodeData := vstNav.GetNodeData(Nodes[i]);
        if Assigned(NodeData) then begin
          if Assigned(NodeData.Element) then begin
            wbCurrentAction := 'Checking for Errors in ' + NodeData.Element.Name;
            wbProgress(wbCurrentAction);
            CheckForErrorsLinear(NodeData.Element, nil, lRun)
          end;
          if Assigned(NodeData.Container) and
             not NodeData.Container.Equals(NodeData.Element)
          then begin
            wbCurrentAction := 'Checking for Errors in ' + NodeData.Container.Name;
            wbProgress(wbCurrentAction);
            CheckForErrorsLinear(NodeData.Container, nil, lRun)
          end;
        end;
      end;
    finally
      lRun.Free;
    end;
  end, True);
end;

procedure TfrmMain.mniNavCleaningObsoleteClick(Sender: TObject);
begin
  ShowMessage('This function has been made obsolete by the introduction of Quick Auto Clean mode.' + CRLF + CRLF +
    'If you have used this function because you were following a guide, please be aware that the guide is outdated and no longer applies.' + CRLF + CRLF +
    'For more information about Quick Auto Clean mode, please check the What''s New document or the online help (press the help button in the top right corner of the main form).' + CRLF + CRLF +
    'You can hide this function by checking the "Hide Manual Cleaning functions" Option.');
end;

procedure TfrmMain.mniNavCleanMastersClick(Sender: TObject);
begin
  DoSetActiveRecord(nil);
  PerformActionOnSelectedFiles('cleaning masters', procedure(aFile: IwbFile)
  begin
    aFile.CleanMasters;
  end);
end;

procedure TfrmMain.mniNavCompareSelectedClick(Sender: TObject);
var
  SelectedNodes               : TNodeArray;
  NodeData                    : PNavNodeData;
  MainRecords                 : TDynMainRecords;
  i                           : Integer;
begin
  SelectedNodes := vstNav.GetSortedSelection(True);
  if Length(SelectedNodes) < 2 then
    Exit;

  SetLength(MainRecords, Length(SelectedNodes));
  for i := Low(SelectedNodes) to High(SelectedNodes) do begin
    NodeData := vstNav.GetNodeData(SelectedNodes[i]);
    MainRecords[i] := NodeData.Element as IwbMainRecord;
  end;

  DoSetActiveRecord(MainRecords);
end;

procedure TfrmMain.mniNavCompareToClick(Sender: TObject);
var
  _File        : IwbFile;
  NodeData     : PNavNodeData;
begin
  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if not Assigned(NodeData) then
    Exit;
  if not Supports(NodeData.Element, IwbFile, _File) then
    Exit;

  with odModule do begin
    Title := 'Please select the file you want to compare to "'+_File.FileName+'"...';
    FileName := '';
    InitialDir := Settings.ReadString('CompareTo', 'InitialDir', xeContext.Settings.DataPath);
    if not Execute then
      Exit;

    Settings.WriteString('CompareTo', 'InitialDir', ExtractFilePath(FileName));
    Settings.UpdateFile;
    DoCompareTo(_File, FileName);
  end;
end;

procedure TfrmMain.DoCompareTo(const aFile: IwbFile; const aSelected: string);
var
  CompareFile  : string;
  fPath        : string;
  s            : String;
  i            : Integer;
  States       : TwbFileStates;

  function IsLoaded(const aFileName: string): Boolean;
  begin
    Result := (mfHasFile in xeContext.ModuleList.ModuleByName(ExtractFileName(aFileName)).miFlags) or
      Assigned(xeContext.FileByName(fPath + ExtractFileName(aFileName)));
  end;

begin
  States := [];
  CompareFile := aSelected;
  if xeContext.GameDefObj.HasRecordStreamSaves then begin
    var lNames: TArray<string> := [aFile.FileName, aSelected];
    for var lName in lNames do
      if not wbIsModule(lName, xeContext.GameDefObj.GameExeName) then begin
        wbProgress('Compare To takes modules only in ' + xeContext.GameDefObj.GameName + ': ' + lName);
        Exit;
      end;
  end;
  if wbIsModule(CompareFile, xeContext.GameDefObj.GameExeName) then
    fPath := xeContext.Settings.DataPath
  else
    fPath := xeContext.Settings.SavePath;

  // copy selected file to Data directory without overwriting an existing file
  if not SameText(ExtractFilePath(CompareFile), fPath) or IsLoaded(CompareFile) then begin
    s := fPath + ExtractFileName(CompareFile);
    if FileExists(s) or IsLoaded(s) then // Finds a unique name
      for i := 0 to 255 do begin
        s := fPath + ChangeFileExt(ChangeFileExt(ExtractFileName(CompareFile),'') + IntToHex(i, 3), ExtractFileExt(CompareFile));
        if not (FileExists(s) or IsLoaded(s)) then
          break;
      end;
    if FileExists(s) or IsLoaded(s) then begin
      wbProgress('Could not copy '+aSelected+' into '+fPath);
      Exit;
    end;
    CompareFile := s;
    CopyFile(PChar(aSelected), PChar(CompareFile), false);
    // We need to propagate a flag to mark the copy temporary, so it can be deleted on close
    Include(States, fsIsTemporary);
  end;

  vstNav.PopupMenu := nil;
  bnMainMenu.Enabled := False;
  xeContext.LoaderDone := False;
  xeContext.LoaderError := False;
  DoSetActiveRecord(nil);
  mniNavFilterRemoveClick(Self);
  wbStartTime := Now;
  TLoaderThread.Create(CompareFile, aFile, States);
end;

procedure TfrmMain.mniNavCreateDeltaPatchClick(Sender: TObject);
var
  _File        : IwbFile;
  NodeData     : PNavNodeData;
  CompareFile  : string;
  s            : String;
begin
  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if not Assigned(NodeData) then
    Exit;
  if not Supports(NodeData.Element, IwbFile, _File) then
    Exit;
  if _File.IsNotPlugin then begin
    ShowMessage('Delta patch can only be created for modules');
    Exit;
  end;
  if fsHasDeletionList in _File.FileStates then begin
    ShowMessage('"' + _File.FileName + '" is a delta patch itself. A delta patch can not be created for a delta patch.');
    Exit;
  end;
  if xeContext.GameDefObj.IsMorrowind and (fsIsCompareLoad in _File.FileStates) then begin
    ShowMessage('"' + _File.FileName + '" is loaded for comparison. On Morrowind a delta patch can not be created for a file loaded for comparison.');
    Exit;
  end;

  with odModule do begin
    Title := 'Please select a newer version of "'+_File.FileName+'" to create a delta patch...';
    FileName := '';
    InitialDir := Settings.ReadString('CreateDeltaPatch', 'InitialDir', xeContext.Settings.DataPath);
    if not Execute then
      Exit;

    CompareFile := FileName;
    Settings.WriteString('CreateDeltaPatch', 'InitialDir', ExtractFilePath(CompareFile));
    Settings.UpdateFile;

    if not wbIsModule(CompareFile, xeContext.GameDefObj.GameExeName) then begin
      ShowMessage('Delta patch can only be created for modules');
      Exit;
    end;

    s := ChangeFileExt(ExtractFileName(CompareFile), '');

    repeat
      if not InputQuery('Delta Patch Filename', 'Please specify the name of the delta patch (without extension)', s) then
        Exit;
      CompareFile := xeContext.Settings.DataPath + s + '.esu';
      if FileExists(CompareFile) then
        ShowMessage('A module called "' + s + '.esu" already exists.')
      else
        Break;
    until False;

    CopyFile(PChar(FileName), PChar(CompareFile), false);
  end;

  vstNav.PopupMenu := nil;
  bnMainMenu.Enabled := False;
  xeContext.LoaderDone := False;
  xeContext.LoaderError := False;
  DoSetActiveRecord(nil);
  mniNavFilterRemoveClick(Sender);
  wbStartTime := Now;
  DoSetActiveRecord(nil);
  pgMain.ActivePage := tbsMessages;
  TLoaderThread.Create(CompareFile, _File, [fsIsDeltaPatch]);
end;

procedure TfrmMain.mniNavCopyIdleClick(Sender: TObject);
var
  lGroups        : TwbIdleModelGroups;
  NewModelPrefix : string;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not EditWarn then
    Exit;

  lGroups := xeContext.IdleModelGroups;

  with TfrmFileSelect.Create(nil) do try

    for var lGroup in lGroups do
      CheckListBox1.Items.Add(lGroup.Prefix);
    Caption := 'Which Idles do you want to copy?';

    if ShowModal <> mrOK then
      Exit;

    for var i := 0 to Pred(CheckListBox1.Items.Count) do
      if CheckListBox1.Selected[i] then begin
        NewModelPrefix := lGroups[i].Prefix;

        repeat
          if not InputQuery('Model Prefix', 'Please change the model prefix', NewModelPrefix) then
            Exit;
        until not SameText(lGroups[i].Prefix, NewModelPrefix);

        if not lGroups[i].RetargetCopies(CopyInto(True, False, False, True, False, lGroups[i].Records), NewModelPrefix) then
          Exit;
      end;
  finally
    Free;
  end;
end;

procedure TfrmMain.mniNavCopyIntoClick(Sender: TObject);
var
  SelectedNodes               : TNodeArray;
  NodeData                    : PNavNodeData;
  Elements                    : TDynElements;
  i, j                        : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not EditWarn then
    Exit;

  SelectedNodes := vstNav.GetSortedSelection(True);
  if Length(SelectedNodes) < 1 then
    Exit;

  SetLength(Elements, Length(SelectedNodes));
  j := 0;
  for i := Low(SelectedNodes) to High(SelectedNodes) do begin
    NodeData := vstNav.GetNodeData(SelectedNodes[i]);
    if NodeData.Element.CanCopy then begin
      Elements[j] := NodeData.Element;
      Inc(j);
    end;
  end;
  SetLength(Elements, j);
  if j < 1 then
    Exit;

  CopyInto(
    Sender = mniNavCopyAsNewRecord,
    Sender = mniNavCopyAsWrapper,
    Sender = mniNavCopyAsSpawnRateOverride,
    (Sender = mniNavDeepCopyAsOverride) or (Sender = mniNavDeepCopyAsOverrideWithOverwriting),
    (Sender = mniNavCopyAsOverrideWithOverwrite) or (Sender = mniNavDeepCopyAsOverrideWithOverwriting),
    Elements);

  for i := Low(SelectedNodes) to High(SelectedNodes) do
    vstNav.IterateSubtree(SelectedNodes[i], ClearConflict, nil);
  InvalidateElementsTreeView(SelectedNodes);
  PostResetActiveTree;
  if (Length(Elements) > 1) or (Elements[0].ElementType <> etMainRecord) then
    vstNav.Invalidate;
end;

function TfrmMain.MergeIntoMasterSource(out aMasters: TArray<IwbFile>): IwbFile;
var
  lNodes : TNodeArray;
  lData  : PNavNodeData;
  lFile  : IwbFile;
begin
  Result := nil;
  aMasters := nil;
  if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode or not xeContext.GameDefObj.IsMorrowind then
    Exit;
  if vstNav.SelectedCount <> 1 then
    Exit;
  lNodes := vstNav.GetSortedSelection(True);
  if Length(lNodes) <> 1 then
    Exit;
  lData := vstNav.GetNodeData(lNodes[0]);
  if not Assigned(lData) or not Supports(lData.Element, IwbFile, lFile) or not lFile.IsEditable then
    Exit;
  for var i := 0 to Pred(lFile.MasterCount[True]) do begin
    var lMaster := lFile.Masters[i, True];
    if lMaster.IsEditable then
      aMasters := aMasters + [lMaster];
  end;
  if Length(aMasters) > 0 then
    Result := lFile;
end;

procedure TfrmMain.mniNavMergeIntoMasterClick(Sender: TObject);
var
  lSource  : IwbFile;
  lTarget  : IwbFile;
  lMasters : TArray<IwbFile>;
  lModules : TwbModuleInfos;
begin
  lSource := MergeIntoMasterSource(lMasters);
  if not Assigned(lSource) then
    Exit;

  var lWhat: string;
  if not lSource.CanBeSaved(lWhat) then begin
    ShowMessage('"' + lSource.FileName + '" is ' + lWhat + ', so it can not be merged into a master.');
    Exit;
  end;

  if lblFilterHint.Visible then begin
    ShowMessage('Please ensure the treeview is not fossilized (remove the filter) before using this function.');
    Exit;
  end;

  lModules := nil;
  for var lInfo in xeContext.ModuleList.ModulesByLoadOrder(False).FilteredByFlag(mfValid).FilteredByFlag(mfHasFile) do
    for var lMaster in lMasters do
      if lInfo = PwbModuleInfo(lMaster.ModuleInfo) then
        lModules := lModules + [lInfo];
  lModules.ExcludeAll(mfTagged);
  if Length(lModules) = 0 then begin
    ShowMessage('None of the masters of "' + lSource.FileName + '" can be edited, so it can not be merged into one.');
    Exit;
  end;

  if not EditWarn then
    Exit;

  with TfrmModuleSelect.Create(Self) do try
    AllModules := lModules;
    SelectFlag := mfTagged;
    FilterFlag := mfHasFile;
    MinSelect := 1;
    MaxSelect := 1;
    AllowCancel;
    Caption := 'Please select the master you want to merge "' + lSource.FileName + '" into...';
    if ShowModal <> mrOk then
      Exit;
    lTarget := SelectedModules[0]._File;
  finally
    Free;
  end;

  try
    try
      var lResult := lSource.MergeIntoMaster(lTarget);
      AddMessage(Format('Merged %d records of "%s" into "%s"', [Length(lResult.Copied), lSource.FileName, lTarget.FileName]));
    except
      on E: EAbort do
        raise Exception.Create(E.Message);
    end;
  finally
    var lSourceNode := FindNodeForElement(lSource);
    if Assigned(lSourceNode) then
      vstNav.IterateSubtree(lSourceNode, ClearConflict, nil);
    var lTargetNode := FindNodeForElement(lTarget);
    if Assigned(lTargetNode) then
      vstNav.IterateSubtree(lTargetNode, ClearConflict, nil);
    PostResetActiveTree;
    vstNav.Invalidate;
  end;
end;

procedure TfrmMain.mniNavCreateMergedPatchClick(Sender: TObject);
var
  TargetFile : IwbFile;
begin
  var lGameDef := xeContext.GameDefObj;
  if not lGameDef.MergedPatchSupported then begin
    if MessageDlg('Merged patch is unsupported for ' + lGameDef.Identity.GameName2 +
      '. Create it only if you know what you are doing and can troubleshoot possible issues yourself. ' +
      'Do you want to continue?',
      mtWarning, mbYesNo, 0) <> mrYes
    then
      Exit;
  end;

  if not AddNewFile(TargetFile, False, False) then
    Exit;

  wbStartTime := Now;
  TargetFile.BuildMergedPatch(Copy(Files, 0, High(Files)),
    procedure(aMessage: string)
    begin
      PostAddMessage(aMessage);
    end);
end;

procedure TfrmMain.mniNavCreateModGroupClick(Sender: TObject);
var
  SelectedNodes  : TNodeArray;
  NodeData       : PNavNodeData;
  lModGroup      : TwbModGroup;
  i, j           : Integer;
  _File          : IwbFile;
  Modules        : TwbModuleInfos;
  FileName       : string;
  AddCRCs        : Boolean;
  CRC32          : TwbCRC32;
begin
  FillChar(lModGroup, SizeOf(TwbModGroup), 0);

  Modules := nil;
  if Sender = mniViewCreateModGroup then begin
    if Length(ActiveRecords) < 3 then
      Exit;
    with TfrmModuleSelect.Create(Self) do try
      AllModules := nil;
      SetLength(AllModules, Length(ActiveRecords));
      j := 0;
      for i := 1 {Ignore Master} to High(ActiveRecords) do
        if Assigned(ActiveRecords[i].Element) then begin
          _File := ActiveRecords[i].Element._File;
          if Assigned(_File) then
            if Assigned(_File.ModuleInfo) then begin
              AllModules[j] := _File.ModuleInfo;
              Inc(j);
            end;
        end;
      SetLength(AllModules, j);
      if j < 2 then
        Exit;
      AllModules.IncludeAll(mfTagged);

      SelectFlag := mfTagged;
      FilterFlag := mfHasFile;
      AllowCancel;
      MinSelect := 2;
      Caption := 'What modules should be included in the ModGroup?';

      if ShowModal <> mrOk then
        Exit;

      Modules := SelectedModules;
    finally
      Free;
    end;
  end else begin
    SelectedNodes := vstNav.GetSortedSelection(True);
    if Length(SelectedNodes) < 2 then
      Exit;
    SetLength(Modules, Length(SelectedNodes));
    j := 0;
    for i := Low(SelectedNodes) to High(SelectedNodes) do begin
      NodeData := vstNav.GetNodeData(SelectedNodes[i]);
      if Supports(NodeData.Element, IwbFile, _File) then
        if Assigned(_File.ModuleInfo) then begin
          Modules[j] := _File.ModuleInfo;
          Inc(j);
        end;
    end;
    SetLength(Modules, j);
  end;

  j := Length(Modules);
  if j < 2 then
    Exit;

  AddCRCs := MessageDlg('Do you want to include the current CRC32s?', mtConfirmation, [mbYes, mbNo], 0) = mrYes;
  SetLength(lModGroup.mgItems, j);
  for i := Low(Modules) to High(Modules) do
    with lModGroup.mgItems[i] do begin
      mgiModule := Modules[i];
      mgiFileName := mgiModule.miName;
      mgiFlags := [];
      if i > Low(Modules) then
        Include(mgiFlags, mgifIsSource);
      if i < High(Modules) then
        Include(mgiFlags, mgifIsTarget);
      if AddCRCs and mgiModule.GetCRC32(CRC32) then
        mgiCRC32s := [CRC32];
    end;

  with TfrmModGroupEdit.Create(Self) do try
    ModGroup := @lModGroup;
    AllowCancel;
    Caption := 'Create ModGroup...';
    if ShowModal <> mrOk then
      Exit;
  finally
    Free;
  end;

  with TfrmModuleSelect.Create(Self) do try
    AllModules := Modules;
    SelectFlag := mfTagged;
    FilterFlag := mfHasFile;
    AllowCancel;
    Caption := 'In which module''s .modgroups file should the new ModGroup be stored?';
    MaxSelect := 1;
    MinSelect := 1;
    repeat
      AllModules.ExcludeAll(mfTagged);

      if ShowModal <> mrOK then
        Exit;

      if Length(SelectedModules) = 1 then
        Break;

      ShowMessage('Please select exactly 1 module');
    until False;

    FileName := xeContext.Settings.DataPath + ChangeFileExt(SelectedModules[0].miName, '.modgroups');
    with TStringList.Create do try
      if FileExists(FileName) then
        LoadFromFile(FileName);

      if (Count > 0) and (Strings[Pred(Count)] <> '') then
        Add('');

      AddStrings(lModGroup.ToStrings);

      SaveToFile(FileName);
    finally
      Free;
    end;

  finally
    Free;
  end;
  NewModGroupName := lModGroup.mgName;
  try
    mniViewModGroupsReloadClick(Self);
  finally
    NewModGroupName := '';
  end;
end;

function TfrmMain.GenerateSEQFileForFile(aFile: IwbFile): TwbSeqFileResult;
var
  Group          : IwbGroupRecord;
  QustFlags      : IwbElement;
  FormIDs        : TwbFormIDs;
  FileStream     : TFileStream;
  MainRecord     : IwbMainRecord;
  p, s           : string;
  n              : Integer;
begin
      Result := sfrFailed;

      if aFile.LoadOrder = 0 then
        Exit;

      SetLength(FormIDs, 0);

      Group := aFile.GroupBySignature['QUST'];

      if Assigned(Group) then begin
        for n := 0 to Pred(Group.ElementCount) do
          if Supports(Group.Elements[n], IwbMainRecord, MainRecord) then begin
            QustFlags := MainRecord.ElementByPath['DNAM - General\Flags'];
            // include SGE (start game enabled) quests which are new or set SGE flag on master quest
            if Assigned(QustFlags) and (QustFlags.NativeValue and 1 > 0) then
              if not Assigned(MainRecord.Master) or (MainRecord.Master.ElementNativeValues['DNAM\Flags'] and 1 = 0) then begin
                SetLength(FormIDs, Succ(Length(FormIDs)));
                FormIDs[High(FormIDs)] := MainRecord.FixedFormID;
              end;
          end;
      end;

      if Length(FormIDs) = 0 then begin
        s := xeContext.Settings.DataPath + 'Seq\' + ChangeFileExt(aFile.FileName, '.seq');
        if not FileExists(s) then
          PostAddMessage('Skipped: ' + aFile.FileName + ' doesn''t need sequence file')
        else if System.SysUtils.DeleteFile(s) then
          PostAddMessage('Removed: ' + s + ', ' + aFile.FileName + ' doesn''t need sequence file')
        else begin
          PostAddMessage('Error: Can''t remove ' + s + ', ' + SysErrorMessage(GetLastError));
          Exit;
        end;
        Exit(sfrSkipped);
      end;

      try
        FileStream := nil;
        try
          p := xeContext.Settings.DataPath + 'Seq\';
          if not DirectoryExists(p) then
            if not ForceDirectories(p) then
              raise Exception.Create('Unable to create SEQ directory in game''s Data');
          s := p + ChangeFileExt(aFile.FileName, '.seq');
          FileStream := TFileStream.Create(s, fmCreate);
          FileStream.WriteBuffer(FormIDs[0], Length(FormIDs)*SizeOf(Cardinal));
          PostAddMessage('Created: ' + s);
        finally
          if Assigned(FileStream) then
            FreeAndNil(FileStream);
        end;
      except
        on e: Exception do begin
          PostAddMessage('Error: Can''t create ' + s + ', ' + E.Message);
          Exit;
        end;
      end;

      Result := sfrCreated;
end;

procedure TfrmMain.mniNavCreateSEQFileClick(Sender: TObject);
var
  SelectedNodes  : TNodeArray;
  NodeData       : PNavNodeData;
  _File          : IwbFile;
  i, Count       : Integer;
  Created        : Integer;
begin
  SelectedNodes := vstNav.GetSortedSelection(True);
  if Length(SelectedNodes) < 1 then
    Exit;

  Count := 0;
  Created := 0;

  for i := Low(SelectedNodes) to High(SelectedNodes) do begin
    NodeData := vstNav.GetNodeData(SelectedNodes[i]);

    if Assigned(NodeData.Element) and (NodeData.Element.ElementType = etFile) then begin

      if not Supports(NodeData.Element, IwbFile, _File) then
        Continue;

      if _File.LoadOrder = 0 then
        Continue;

      case GenerateSEQFileForFile(_File) of
        sfrFailed:
          Continue;
        sfrCreated:
          Inc(Created);
      end;

      Inc(Count);
    end;
  end;
  PostAddMessage('[Create SEQ file done] Processed Plugins: ' + IntToStr(Count) + ', SEQ Files Created: ' + IntToStr(Created));
end;

procedure TfrmMain.mniNavDeleteModGroupsClick(Sender: TObject);
var
  i            : Integer;
begin
  var lModGroups := xeContext.ModGroupList;
  lModGroups.Reload;

  with TfrmModGroupSelect.Create(Self) do try
    AllModGroups := lModGroups.ByName(False);
    AllModGroups.ExcludeAll(mgfTagged);
    SelectFlag := mgfTagged;
    FilterFlag := mgfNone;
    MinSelect := 1;
    AllowCancel;
    Caption := 'Which ModGroups do you want to delete?';
    if ShowModal <> mrOk then
      Exit;

    if MessageDlg('Are you sure you want to delete the following ModGroups?' + CRLF + CRLF +
    SelectedModGroups.ToString + CRLF + CRLF +
    'This can not be undone!' , mtConfirmation, mbYesNo, 0, mbNo) <> mrYes then
      Exit;

    for i := Low(SelectedModGroups) to High(SelectedModGroups) do
      with SelectedModGroups[i]^ do
        with TMemIniFile.Create(mgModGroupsFile.mgfFileName) do try
          EraseSection(mgName);
          UpdateFile;
        finally
          Free;
        end;
  finally
    Free;
  end;

  mniViewModGroupsReloadClick(Self);
end;

procedure TfrmMain.mniNavEditModGroupClick(Sender: TObject);
var
  pModGroup    : PwbModGroup;
  lModGroup    : TwbModGroup;
  sl           : TStringList;
begin
  var lModGroups := xeContext.ModGroupList;
  lModGroups.Reload;

  with TfrmModGroupSelect.Create(Self) do try
    AllModGroups := lModGroups.ByName(False);
    AllModGroups.ExcludeAll(mgfTagged);
    SelectFlag := mgfTagged;
    FilterFlag := mgfNone;
    MinSelect := 1;
    MaxSelect := 1;
    AllowCancel;
    Caption := 'Which ModGroup do you want to edit?';
    if ShowModal <> mrOk then
      Exit;
    pModGroup := SelectedModGroups[0];
  finally
    Free;
  end;

  lModGroup := pModGroup^;
  with TfrmModGroupEdit.Create(Self) do try
    ModGroup := @lModGroup;
    AllowCancel;
    Caption := 'Editing ModGroup "'+ModGroup.mgName+'" from "'+ModGroup.mgModGroupsFile.mgfFileName+'"...';
    if ShowModal <> mrOk then
      Exit;
  finally
    Free;
  end;

  sl := TStringList.Create;
  try
    with TMemIniFile.Create(pModGroup.mgModGroupsFile.mgfFileName) do try
      EraseSection(pModGroup.mgName);
      GetStrings(sl);
    finally
      Free;
    end;
    sl.AddStrings(lModGroup.ToStrings);
    sl.SaveToFile(pModGroup.mgModGroupsFile.mgfFileName);
  finally
    sl.Free;
  end;

  mniViewModGroupsReloadClick(Self);
end;

procedure TfrmMain.mniNavCleanupInjectedClick(Sender: TObject);
var
  SelectedNodes : TNodeArray;
  NodeData      : PNavNodeData;
  Elements      : TDynElements;
  lPlan         : TwbCleanupInjectedPlan;
  sl            : TStringList;
  i             : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
  if not (gcFormIDInRecordHeader in xeContext.GameDefObj.Capabilities) then begin
    ShowMessage('Cleanup Injected works on FormIDs other files inject, and Morrowind records have none.');
    Exit;
  end;

  if not xeContext.LoaderDone then
    Exit;

  SelectedNodes := vstNav.GetSortedSelection(True);
  SetLength(Elements, Length(SelectedNodes));
  for i := Low(SelectedNodes) to High(SelectedNodes) do begin
    NodeData := vstNav.GetNodeData(SelectedNodes[i]);
    Elements[i] := NodeData.Element;
  end;
  lPlan := TwbCleanupInjectedPlan.Plan(Elements);
  Elements := nil;
  if Length(lPlan.Records) < 1 then
    Exit;

  for var lRecord in lPlan.Records do
    if not lRecord.IsEditable then begin
      ShowMessage(lRecord.Name + ' in "' + lRecord._File.FileName + '" is not editable.');
      Exit;
    end;

  if not EditWarn then
    Exit;

  sl := TStringList.Create;
  sl.Sorted := True;
  sl.Duplicates := dupIgnore;
  try
    for var lFile in lPlan.NewMasters do
      sl.AddObject(lFile.FileName, Pointer(lFile));

    if AddRequiredMasters(sl, lPlan.Target) then
      lPlan.Apply(
        procedure(aMessage: string)
        begin
          pgMain.ActivePage := tbsMessages;
          AddMessage(aMessage);
        end);
  finally
    sl.Free;
  end;

  for i := Low(SelectedNodes) to High(SelectedNodes) do
    vstNav.IterateSubtree(SelectedNodes[i], ClearConflict, nil);
  InvalidateElementsTreeView(SelectedNodes);
  PostResetActiveTree;
  vstNav.Invalidate;
end;

function TfrmMain.NavCheckForChanges: Boolean;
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

procedure TfrmMain.NavCleanupCollapsedNodeChildren;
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

procedure TfrmMain.NavUpdate(aForce: Boolean);
var
  CheckFocusedNode: Boolean;
begin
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

procedure TfrmMain.CleanupRefCache;
var
  Files : TStringDynArray
  ;
  i     : Integer;
begin
  if not xeContext.Settings.BuildRefs then
    Exit;
{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.Any or (xeTestSwitches.ViewTreeFile <> '') then
    Exit;
{$ENDIF}
  if xeContext.Settings.DontCache then
    Exit;
  if xeContext.Settings.DontCacheSave then
    Exit;
  if not (xeToolMode in [tmView, tmEdit, tmTranslate]) then
    Exit;

  if not TDirectory.Exists(xeContext.Settings.CachePath) then
    Exit;

  if Length(TDirectory.GetFiles(xeContext.Settings.CachePath, IntToHex64(wbCRC32App, 8) + '_*' + wbRefCacheExt)) > 0 then
    Exit;

  Files := TDirectory.GetFiles(xeContext.Settings.CachePath, '*' + wbRefCacheExt);

  i := Length(Files);
  if i < 1 then
    Exit;

  if MessageDlg('The Reference Cache contains ' + i.ToString +
    ' files from a different version of ' + xeContext.GameDefObj.AppName + xeToolName +
    '. Do you want to remove them?', mtConfirmation, mbYesNo, 0) = mrYes then
    for i := Low(Files) to High(Files) do try
      TFile.Delete(Files[i]);
    except end;
end;

procedure TfrmMain.ClearActiveContainer;
begin
  UserWasActive := True;
  SetActiveContainer(IwbDataContainer(nil));
end;

procedure TfrmMain.ClearConflict(Sender: TBaseVirtualTree; Node: PVirtualNode; Data: Pointer; var Abort: Boolean);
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

function TfrmMain.CollectViewContainers: TwbContainerElementRefs;
var
  Node      : PVirtualNode;
  NodeDatas : PViewNodeDatas;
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

function TfrmMain.ConflictLevelForChildNodeDatas(const aNodeDatas: TDynViewNodeDatas; aSiblingCompare, aInjected: Boolean; aView: TwbConflictView; const aOnMessage: TwbConflictMessageProc; const aOnField: TFieldConflictProc = nil): TConflictAll;
begin
  Result := wbConflictLevelForChildNodeDatas(aNodeDatas, aSiblingCompare, aInjected, aView, aOnMessage, aOnField);
end;

procedure TfrmMain.AfterConstruction;
begin
  ConflictView := TwbConflictView.Create(xeContext);
  ConflictView.QuickShowConflicts := xeQuickShowConflicts;
  inherited;
end;

destructor TfrmMain.Destroy;
begin
  Application.UnhookMainWindow(AppWindowHook);
  inherited;
  for var lHook in MessageScopeHooks do
    lHook.Free;
  MessageScopeHooks := nil;
  ClearViewTree;
  FreeAndNil(ConflictView);
  FreeAndNil(ReferencedByAllItems);
  FreeAndNil(ReferencedByFilteredItems);
  FreeAndNil(NewMessages);
  FreeAndNil(ScriptHotkeys);
  FreeAndNil(Settings);
  FreeAndNil(FileCRCs);
end;

procedure TfrmMain.DoGenerateLOD;
var
  i, j        : Integer;
  _File       : IwbFile;
  Group       : IwbContainerElementRef;
  MainRecord  : IwbMainRecord;
  Worldspaces : TDynMainRecords;
begin
  var lGameDef := xeContext.GameDefObj;
  // xLODGen: selective lodgenning, no need to regenerate lod for all worldspaces like in Oblivion
  if lGameDef.IsSkyrim or lGameDef.IsFallout3 or lGameDef.IsFallout4 or lGameDef.IsStarfield then begin
    try
      mniNavGenerateLODClick(nil);
    finally
      frmMain.PostAddMessage('LOD Generator: finished (you can close this application now)');
      GeneratorDone := True;
    end;
    Exit;
  end;

  // TES4LODGen, rebuild for all worldspaces
  if lGameDef.GameMode = gmTES4 then try
    frmMain.PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] LOD Generator: starting');

    Worldspaces := nil;
    for i := Low(Files) to High(Files) do begin
      _File := Files[i];
      if Supports(_File.GroupBySignature['WRLD'], IwbContainerElementRef, Group) then begin
        for j := 0 to Pred(Group.ElementCount) do
          if Supports(Group.Elements[j], IwbMainRecord, MainRecord) then begin
            if Mainrecord.Signature = 'WRLD' then begin
              SetLength(Worldspaces, Succ(Length(Worldspaces)));
              Worldspaces[High(Worldspaces)] := MainRecord;
            end;
          end;
      end;
    end;

    if Length(WorldSpaces) > 1 then begin
      wbMergeSortPtr(@WorldSpaces[0], Length(WorldSpaces), CompareElementsFormIDAndLoadOrder);

      j := 0;
      for i := Succ(Low(WorldSpaces)) to High(WorldSpaces) do begin
        if WorldSpaces[j].LoadOrderFormID <> WorldSpaces[i].LoadOrderFormID then
          Inc(j);
        if j <> i then
          WorldSpaces[j] := WorldSpaces[i];
      end;
      SetLength(WorldSpaces, Succ(j));
    end;

    if Length(Worldspaces) = 0 then
      Exit;

    try
      try
        for i := Low(WorldSpaces) to High(WorldSpaces) do begin
          wbGenerateLODTES4(WorldSpaces[i], Settings);
          if wbForceTerminate then
            Abort;
        end;
      except
        on E: Exception do begin
          frmMain.PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] LOD Generator: <Error: '+E.Message+'>');
          raise;
        end;
      end;
      frmMain.PostAddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] LOD Generator: finished (you can close this application now)');
    finally
      Self.Caption := Application.Title;
    end;
  finally
    GeneratorDone := True;
  end;
end;

procedure TfrmMain.DoRunScript;

  procedure SelectRootNodes(AVirtualTree: TBaseVirtualTree);
  var
    Node: PVirtualNode;
  begin
    AVirtualTree.BeginUpdate;
    try
      Node := AVirtualTree.GetFirst;
      while Assigned(Node) do begin
        AVirtualTree.Selected[Node] := True;
        Node := AVirtualTree.GetNextSibling(Node);
      end;
    finally
      AVirtualTree.EndUpdate;
    end;
  end;

begin
  if xeScriptToRun = '' then
    xeScriptToRun := wbProgramPath + xeContext.GameDefObj.AppName + 'Script.pas'
  else if not TPath.IsPathRooted(ExtractFilePath(xeScriptToRun)) then
    xeScriptToRun := xeContext.Settings.ScriptsPath + xeScriptToRun;

  if not FileExists(xeScriptToRun) and not xeUnattended then
    with TOpenDialog.Create(Self) do try
      Title := 'Select a script to execute';
      Filter := 'Script files (*.pas)|*.pas';
      InitialDir := wbProgramPath;
      if Execute then
        xeScriptToRun := FileName;
    finally
      Free;
    end;

  var lScript := '';
  var lReadError := '';
  var lRead := False;
  if FileExists(xeScriptToRun) then
    with TStringList.Create do try
      try
        LoadFromFile(xeScriptToRun);
        lScript := Text;
        lRead := True;
      except
        on E: Exception do begin
          if not xeUnattended then
            raise;
          lReadError := ' (' + E.Message + ')';
        end;
      end;
    finally
      Free;
    end;

  if lRead then begin
    SelectRootNodes(vstNav);
    ApplyScript(xeScriptToRun, lScript);
  end else begin
    PostAddMessage('Could not open script: ' + xeScriptToRun + lReadError);
    if xeUnattended then
      CheckResult := 1;
  end;

  PostAddMessage('You can close this application now.');
end;

function dfResourceOpenData(const aContainerName, aFileName: string): TBytes;
begin
  Result := xeContext.ContainerHandler.OpenResourceData(aContainerName, aFileName);
end;

procedure TfrmMain.DoInit;
var
  i             : Integer;
  s             : string;
  sl            : TStringList;
  ConflictAll   : TConflictAll;
  ConflictThis  : TConflictThis;

  saveExt       : string;
  coSaveExt     : string;
  R             : TSearchRec;
  frmFileSelect : TfrmFileSelect;
  Modules       : TwbModuleInfos;
  AgeDateTime   : TDateTime;

  Stream        : TStream;
begin
  var lModules := xeContext.ModuleList;
  var lGameDef := xeContext.GameDefObj;
  {$IFDEF USE_PARALLEL_BUILD_REFS}
  TThread.CreateAnonymousThread(procedure begin
    var ThreadCount := TThread.ProcessorCount;
    ThreadCount := (ThreadCount * 7) div 8;
    if ThreadCount < 3 then
      ThreadCount := 3;
    if ThreadCount > 16 then
      ThreadCount := 16;
    with TThreadPool.Default do begin
      SetMaxWorkerThreads(ThreadCount);
      SetMinWorkerThreads(ThreadCount);
    end;

    TTask.Run(procedure begin
      Sleep(1);
    end).Wait;
  end).Start;
  {$ENDIF}

  AutoDone := False;
  ErrorsCount := 0;

  SetDoubleBuffered(Self);
  SaveInterval := DefaultInterval;
  TfrmMain(splElements).OnMouseDown := splElementsMouseDown;

  xeContext.Settings.FormIDCallback := GetFormIDCallback;
  xeContext.Settings.CellDetailsForWorldspaceCallback := xeGetCellDetailsForWorldspaceImplementation;

  tbsView.TabVisible := False;
  tbsWEAPSpreadsheet.TabVisible := False;
  tbsARMOSpreadsheet.TabVisible := False;
  tbsAMMOSpreadsheet.TabVisible := False;

  pgMain.ActivePage := tbsMessages;
  Application.OnMessage := ApplicationMessage;
  Application.OnIdle := ApplicationIdle;
  MessageScopeHooks := [TScopedWindowProc.Create(vstNav), TScopedWindowProc.Create(vstView),
    TScopedWindowProc.Create(vstSpreadSheetWeapon), TScopedWindowProc.Create(vstSpreadsheetArmor),
    TScopedWindowProc.Create(vstSpreadSheetAmmo), TScopedWindowProc.Create(vstReferencedBy),
    TScopedWindowProc.Create(edEditorIDSearch), TScopedWindowProc.Create(edFormIDSearch)];
  lblPath.DoubleBuffered := True;

  wbDisplayLoadOrderFormID := True;
  xeContext.Settings.SortSubRecords := True;
  wbDisplayShorterNames := True;
  wbHideUnused := True;
  xeContext.Settings.FlagsAsArray := True;
  xeContext.Settings.RequireLoadOrder := not xeContext.Settings.UseFalsePlugins;
  ShowUnsavedHint := True;
  ParentedGroupRecordType := [1, 6, 7];
  if gcVWDAsQuestChildren in xeContext.GameDefObj.Capabilities then
    Include(ParentedGroupRecordType, 10);

  vstNav.NodeDataSize := SizeOf(TNavNodeData);
  vstView.DragImageKind := diDragColumnOnly;
  vstView.LineMode := lmSeparateTopNodes;
  vstView.TreeOptions.PaintOptions := vstView.TreeOptions.PaintOptions + [toAdvHotTrack];
  vstView.OnGetEditText := vstViewGetEditText;
  vstView.OnCheckHotTrack := vstViewCheckHotTrack;
  vstView.OnHeaderDropped := vstViewHeaderDropped;
  vstView.OnDrawText := vstViewDrawText;
  vstView.OnMeasureTextWidth := vstViewMeasureTextWidth;
  vstView.OnShortenString := vstViewShortenString;

  vstSpreadSheetWeapon.OnGetEditText := vstSpreadSheetGetEditText;
  vstSpreadSheetWeapon.OnCheckHotTrack := vstSpreadSheetCheckHotTrack;
  vstSpreadSheetWeapon.TreeOptions.PaintOptions := vstSpreadSheetWeapon.TreeOptions.PaintOptions + [toZebra, toAdvHotTrack];

  vstSpreadSheetArmor.OnGetEditText := vstSpreadSheetGetEditText;
  vstSpreadSheetArmor.OnCheckHotTrack := vstSpreadSheetCheckHotTrack;
  vstSpreadSheetArmor.TreeOptions.PaintOptions := vstSpreadSheetArmor.TreeOptions.PaintOptions + [toZebra, toAdvHotTrack];

  vstSpreadSheetAmmo.OnGetEditText := vstSpreadSheetGetEditText;
  vstSpreadSheetAmmo.OnCheckHotTrack := vstSpreadSheetCheckHotTrack;
  vstSpreadSheetAmmo.TreeOptions.PaintOptions := vstSpreadSheetAmmo.TreeOptions.PaintOptions + [toZebra, toAdvHotTrack];

  AddMessage(xeApplicationTitle + ' ('+IntToHex64(wbCRC32App, 8)+') starting session ' + FormatDateTime('yyyy-mm-dd hh:nn:ss', Now));
  AddMessage('');
  AddMessage('The Source Code Form of this program is subject to the terms of the Mozilla Public License, v. 2.0');
  AddMessage('If a copy of the MPL was not distributed with this file, You can obtain one at https://mozilla.org/MPL/2.0/.');
  AddMessage('');
  AddMessage('The Source Code Form is available at https://github.com/TES5Edit/TES5Edit');
  AddMessage('');

  if xeContext.Settings.ShouldLoadMOHookFile then begin
    AddMessage('Using Mod Organizer Profile: ' + xeContext.Settings.MOProfile);
    if not xeLoadMOHookFile then begin
      AddMessage('Error: Failed to load Mod Organizer Profile');
      FailUnattendedStart;
      Exit;
    end;
  end;

  AddMessage('Using '+xeContext.GameDefObj.Identity.GameName2+' Data Path: ' + xeContext.Settings.DataPath);

  if not xeContext.Settings.DontSave then
    xeContext.NormalizeBackupPath;
  if not (xeContext.Settings.DontSave or xeContext.Settings.DontBackup) then
    AddMessage('Using Backup Path: ' + xeContext.Settings.BackupPath);

  AddMessage('Using Scripts Path: ' + xeContext.Settings.ScriptsPath);

  if not xeContext.Settings.DontCache then
    AddMessage('Using Cache Path: ' + xeContext.Settings.CachePath);

  AddMessage('Using ini: ' + xeContext.Settings.TheGameIniFileName);
  if not FileExists(xeContext.Settings.TheGameIniFileName) then begin
    AddMessage('Fatal: Could not find ini');
    FailUnattendedStart;
    Exit;
  end;

  if FileExists(xeContext.Settings.CustomIniFileName) then begin
    AddMessage('Using custom ini: ' + xeContext.Settings.CustomIniFileName);
  end;

  if xeContext.Settings.SavePath <> '' then begin
    AddMessage('Using save path: ' + xeContext.Settings.SavePath);
    if not DirectoryExists(xeContext.Settings.SavePath) then begin
      if xeSavesMode then begin
        AddMessage('Fatal: Could not find save path');
        FailUnattendedStart;
        Exit;
      end else
        AddMessage('Warning: Could not find save path');
    end;
  end else
    if xeSavesMode then begin
      AddMessage('Fatal: No save path specified');
      FailUnattendedStart;
      Exit;
    end;

  if xeContext.GameDefObj.CreationClubContentFileName <> '' then begin
    var lCreationClubContentFileName := ExtractFilePath(ExcludeTrailingPathDelimiter(xeContext.Settings.DataPath)) + xeContext.GameDefObj.CreationClubContentFileName;
    if FileExists(lCreationClubContentFileName) then begin
      with TStringList.Create do try
        LoadFromFile(lCreationClubContentFileName);
        var lCreationClubContent: TArray<string>;
        SetLength(lCreationClubContent, Count);
        for i := 0 to Pred(Count) do
          lCreationClubContent[i] := Strings[i];
        xeContext.Settings.CreationClubContent := lCreationClubContent;
      finally
        Free;
      end;
      AddMessage('Using Creation Club Content list: ' + lCreationClubContentFileName);
    end;
  end;

  AddMessage('Using plugin list: ' + xeContext.PluginListName);
  if not xeContext.UsesGameIniPluginList and not FileExists(xeContext.Settings.PluginsFileName) then begin
    // plugins file could be missing in Fallout 4 and SSE since DLCs are loaded automatically
{    if (wbToolSource in [tsPlugins]) and not (wbGameMode in [gmFO4, gmFO4VR, gmTES5VR, gmSSE]) then begin
      AddMessage('Fatal: Could not find plugin list');
      Exit;
    end else}
      AddMessage('Warning: Could not find plugin list');
  end;

  AddMessage('Using settings file: ' + xeSettingsFileName);

  if not Assigned(Settings) and (xeSettingsFileName <> '') then try
    if ForceDirectories(ExtractFilePath(xeSettingsFileName)) then
      Settings := TxeSettingsFile.Create(xeSettingsFileName, AddMessage);
  except
    on E: Exception do
      AddMessage('Error: <' + E.ClassName + ': ' + E.Message + '>');
  end;

  if not Assigned(Settings) then begin
    if not xeUnattended then
      ShowMessage('Could not open or create the settings file.');
    AddMessage('Could not open or create the settings file.');
    FailUnattendedStart;
    Exit;
  end;

  AddMessage('Using language: ' + xeContext.Settings.Language);
  if gcOneCodePage in lGameDef.Capabilities then
    AddMessage('Using string encoding: ' + xeContext.Settings.EncodingTrans.EncodingName)
  else begin
    AddMessage('Using general string encoding: ' + xeContext.Settings.Encoding.EncodingName);
    AddMessage('Using translatable string encoding: ' + xeContext.Settings.EncodingTrans.EncodingName);
  end;
  if lGameDef.GameMode >= gmTES5 then
    AddMessage('Using VMAD string encoding: ' + wbEncodingVMAD.EncodingName);

  i := Settings.ReadInteger(Name, 'pnlNavWidth', pnlNav.Width);
  if i < 50 then i := 50;
  if i >= ClientWidth then i := ClientWidth - 50;
  pnlNav.Width := i;

  for i := 0 to Pred(vstNav.Header.Columns.Count) do
    vstNav.Header.Columns[i].Width := Settings.ReadInteger(Name, 'vstNavColumnWidth' + IntToStr(i), vstNav.Header.Columns[i].Width);

  if xeSavesMode then
    AddMessage('Loading saves list from : ' + xeContext.Settings.SavePath)
  else
    AddMessage('Loading active plugin list: ' + xeContext.PluginListName);

  if xeToolMode in [tmEdit, tmView, tmTranslate] then begin
    i := Settings.ReadInteger('WhatsNew', 'Version', 0);
    with TfrmRichEdit.Create(Self) do begin
      Caption := 'What''s New?';
      try
        Stream := fcWhatsNew.CreateReadStream;
        try
          LoadRichText(Stream);
        finally
          Stream.Free;
        end;
        if (i < wbWhatsNewVersion) and not xeAutoLoad then begin
          ShowModal;
          if cbDontShowAgain.Checked then begin
            Settings.WriteInteger('WhatsNew', 'Version', wbWhatsNewVersion);
            Settings.UpdateFile;
          end;
        end;
        Parent := tbsWhatsNew;
        Align := alClient;
        Visible := True;
        BorderStyle := bsNone;
        btnOk.Visible := False;
        cbDontShowAgain.Visible := False;
        pnlMain.Margins.Top := edSearch.Top + edSearch.Height + reMain.Margins.Left;
        pnlMain.Align := alClient;
        tbsWhatsNew.TabVisible := True;
      except end;
    end;

    wbPatron := Settings.ReadBool('Options', 'Patron', wbPatron);
    if (not wbPatron or not xeAutoLoad)
{$IFDEF XE_TEST_CONTROL_POINTS}
      and not (xeTestSwitches.Conflicts or xeTestSwitches.NavCopy or xeTestSwitches.ViewText or xeTestSwitches.WhatsNew or xeTestSwitches.Memos or xeTestSwitches.ViewTree or xeTestSwitches.Options or xeTestSwitches.CopyIntoGap or xeTestSwitches.NewFile or xeTestSwitches.GameLink or xeTestSwitches.CheckMenus or xeTestSwitches.FormIDSearch or xeTestSwitches.SplitTreeLOD or xeTestSwitches.DropMaster or xeTestSwitches.DeltaPatch or xeTestSwitches.Merge or xeTestSwitches.MergedPatch or xeTestSwitches.CopyInto or xeTestSwitches.Renumber or xeTestSwitches.ChangeFormID or xeTestSwitches.Hide or xeTestSwitches.Filter or xeTestSwitches.SaveContexts or xeTestSwitches.EndSession or xeTestSwitches.Save or (xeTestSwitches.PumpDuringLoad <> ''))
{$ENDIF}
    then
      ShowDeveloperMessage;
  end;

  try
    sl := TStringList.Create;
    try
      frmFileSelect := TfrmFileSelect.Create(nil);
      with frmFileSelect do try
        if xeSavesMode then begin
          if Assigned(lGameDef.SaveDef) then
            saveExt := lGameDef.SaveDef.FileExtension;
          if Assigned(lGameDef.CoSaveDef) then
            coSaveExt := lGameDef.CoSaveDef.FileExtension;

          if FindFirst(ExpandFileName(xeContext.Settings.SavePath+'\*'+saveExt), faAnyfile, R)=0 then try
            repeat
              if R.Attr and faDirectory <> faDirectory then begin
                CheckListBox1.Items.Add(R.Name);
                s := ChangeFileExt(R.Name, coSaveExt);
                if (coSaveExt<>'') and FileExists(ExpandFileName(xeContext.Settings.SavePath+'\'+s)) then
                  CheckListBox1.Items.Add(s);
              end;
            until 0 <> FindNext(R);
          finally
            System.SysUtils.FindClose(R);
          end;
          if (coSaveExt<>'') then
            if FindFirst(ExpandFileName(xeContext.Settings.SavePath+'\*'+coSaveExt), faAnyfile, R)=0 then try
              repeat
                if R.Attr and faDirectory <> faDirectory then
                  if CheckListBox1.Items.IndexOf(R.Name) = -1 then
                    CheckListBox1.Items.Add(R.Name);
              until 0 <> FindNext(R);
            finally
              System.SysUtils.FindClose(R);
            end;
        end else begin
          Modules := lModules.ModulesByLoadOrder(False);
          CheckListBox1.Items.BeginUpdate;
          try
            CheckListBox1.Items.Clear;
            CheckListBox1.Items.AddStrings(Modules.ToStrings(True));
          finally
            CheckListBox1.Items.EndUpdate;
          end;

          if (xeToolMode in [tmMasterUpdate, tmMasterRestore]) and (Length(Modules)>1) and lGameDef.IsFallout3 then begin
            AgeDateTime := Modules[0].miDateTime;
            for i := 1 to High(Modules) do
              if not (mfIsHardcoded in Modules[i].miFlags) then begin
                AgeDateTime := AgeDateTime + (1/24/60);
                TFile.SetLastWriteTime(xeContext.Settings.DataPath + Modules[i].miOriginalName, AgeDateTime);
              end;
          end;
        end;

        if (xeToolMode in wbPluginModes) or xeQuickClean or xeQuickEdit or xeQuickSEQ then begin
          Modules.DeactivateAll;

          if SameText(ExtractFilePath(ExpandFileName(xePluginToUse)), ExpandFileName(xeContext.Settings.DataPath)) then
            xePluginToUse := ExtractFileName(ExpandFileName(xePluginToUse));
          if (xePluginToUse <> '') or not xeQuickClean then
            with lModules.ModuleByName(xePluginToUse)^ do
              if IsValid and not (mfIsHardcoded in miFlags) then begin
                xePluginToUse := miName;
                Activate;
                Include(miFlags, mfTaggedForPluginMode);
              end else begin
                RefuseMissingPlugin(xePluginToUse);
                Exit;
              end;

          // More plugins requested ?
          while xeFindNextValidCmdLineModule(xeParamIndex, s, xeContext.Settings.DataPath) do begin
            with lModules.ModuleByName(s)^ do
              if IsValid then begin
                Activate;
                Include(miFlags, mfTaggedForPluginMode);
              end else begin
                RefuseMissingPlugin(s);
                Exit;
              end;
          end;
          if s <> '' then begin
            RefuseMissingPlugin(s);
            Exit;
          end;
        end;

        sl.Clear;
        if not xeSavesMode then begin
          if (xeToolMode in wbPluginModes) or (xeAutoLoad and ({$IFDEF XE_TEST_CONTROL_POINTS}xeTestSwitches.Conflicts or {$ENDIF}(GetAsyncKeyState(VK_CONTROL) >= 0))) then try
            if xeQuickClean then
              if Length(lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)) <> 1 then begin
                RefuseStart('Exactly one module must be selected for Quick Clean mode.');
                Exit;
              end;

            sl.AddStrings(lModules.SimulateLoad(lModules.ModulesByLoadOrder(False)).ToStrings(False));
          except
            on E: Exception do
              if xeUnattended then begin
                RefuseStart(E.Message);
                Exit;
              end;
          end;

          if sl.Count < 1 then
            with TfrmModuleSelect.Create(Self) do try
              if xeQuickClean then begin
                MinSelect := 1;
                MaxSelect := 1;
                HideFlag := mfIsGameMaster;
                AllModules := lModules.ModulesByLoadOrder(False).FilteredByFlag(mfValid);
                Caption := 'Please check or double click the module that you want to ' + xeSubMode;
              end else
                PresetCategory := 'ActiveModules';

              if ShowModal = mrOk then begin
                FilteredModules.IncludeAll(mfTaggedForPluginMode);
                sl.AddStrings(SelectedModules.ToStrings(False));
              end;
              if sl.Count < 1 then begin
                if Length(AllModules) < 1 then
                  ShowMessage('There are no modules in the data folder.');
                frmMain.Close;
                Exit;
              end;
            finally
              Free;
            end;
        end else begin
{$IFDEF XE_TEST_CONTROL_POINTS}
          if xeTestSwitches.SaveContexts then
            sl.Add(xeTestSwitches.SaveContextsSave)
          else
{$ENDIF}
          if not (xeToolMode in wbAutoModes) then
            if ShowModal = mrOk then
              for i := 0 to Pred(CheckListBox1.Count) do
                if CheckListBox1.Checked[i] then
                  sl.Add(CheckListBox1.Items[i]);
        end;
      finally
        Free;
      end;

      if sl.Count < 1 then begin
        frmMain.Close;
        Exit;
      end;

      if xeQuickClean then begin
        if Length(lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)) <> 1 then begin
          MessageDlg('Exactly one plugin must be selected in QuickClean mode', mtError, [mbAbort], 0);
          frmMain.Close;
          Exit;
        end;
      end else if xeSavesMode then
        if sl.Count <> 1 then begin
          MessageDlg('Exactly one plugin must be selected with this source', mtError, [mbAbort], 0);
          frmMain.Close;
          Exit;
        end;

      if xeSavesMode then begin
        s := sl[0];
        case lGameDef.GameMode of
          gmFNV,
          gmFO4,
          gmTES5,
          gmTES5VR,
          gmEnderal,
          gmEnderalSE,
          gmSSE,
          gmTES3: ;
          gmFO3,
          gmTES4:
            if lGameDef.SaveDefFor(s) = lGameDef.SaveDef then begin
              MessageDlg('Save are not supported yet "'+s+'". Please check the selection.', mtError, [mbAbort], 0);
              frmMain.Close;
              Exit;
            end;
        else
          MessageDlg('CoSave are not supported yet "'+s+'". Please check the the selection.', mtError, [mbAbort], 0);
          frmMain.Close;
          Exit;
        end;
        sl.Clear;
        //assumption: for a savegame, we should load exactly the listed masters in the listed order, followed by the savegame
        xeContext.MastersForFile(xeContext.Settings.SavePath + s, sl);
        sl.Add(xeContext.Settings.SavePath + s);
      end else begin
        Modules.ActivateMasters;         //Activate all required masters in their current load order position first
        Modules := lModules.SimulateLoad(Modules); //Simulate a load, which might re-order masters
        sl.Clear;
        sl.AddStrings(Modules.ToStrings(False));
      end;

      {make sure messages for the memo have been processed}
      DoProcessMessages;
      tmrMessagesTimer(nil);

      if not (xeToolMode in wbAutoModes) and not xeSavesMode then
        with TfrmFileSelect.Create(nil) do try
          {
          if (not wbEditAllowed) or wbTranslationMode then begin
            Caption := 'Skip these records:';

            sl2 := TStringList.Create;
            try
              sl2.Sorted := True;
              sl2.Duplicates := dupIgnore;
              sl2.CommaText := Settings.ReadString('RecordsToSkip', 'Selection', 'LAND,ROAD,PGRD,REGN,NAVI,NAVM,IMAD');

              for i := Low(wbRecordDefs) to High(wbRecordDefs) do
                with wbRecordDefs[i].rdeDef do begin
                  j := CheckListBox1.Items.Add(DefaultSignature + ' - ' + GetName);
                  if sl2.IndexOf(DefaultSignature) >= 0 then
                    CheckListBox1.Checked[j] := True;
                end;
              CheckListBox1.Sorted := True;

              ShowModal;

              sl2.Clear;
              for i := 0 to Pred(CheckListBox1.Count) do
                if CheckListBox1.Checked[i] then begin
                  RecordToSkip.Add(Copy(CheckListBox1.Items[i], 1, 4));
                  sl2.Add(Copy(CheckListBox1.Items[i], 1, 4));
                end;
              Settings.WriteString('RecordsToSkip', 'Selection', sl2.CommaText);
              Settings.UpdateFile;
            finally
              FreeAndNil(sl2);
            end;
          end;
          }
        finally
          Free;
        end;

      mniMasterAndLeafs.Visible := True;
      mniMasterAndLeafsEnabled.Checked := ConflictView.OnlyMasterAndLeafs;
      mniMasterAndLeafsDisabled.Checked := not ConflictView.OnlyMasterAndLeafs;

      // hold shift to skip building references
      if {$IFDEF XE_TEST_CONTROL_POINTS}not xeTestSwitches.Conflicts and {$ENDIF}(GetKeyState(VK_SHIFT) < 0) then begin
        xeContext.Settings.BuildRefs := False;
        AddMessage('The SHIFT key is pressed, skip building references for all plugins!');
      end;

      if xeQuickClean or xeQuickShowConflicts or xeQuickSEQ then
        xeContext.Settings.BuildRefs := False;

      CleanupRefCache;

      wbShowTip := Settings.ReadBool('Options', 'ShowTip', wbShowTip);
      if wbShowTip and (xeToolMode in [tmEdit]) then
        ShowTip;

      wbStartTime := Now;

      wbPatron := Settings.ReadBool('Options', 'Patron', wbPatron);
      wbNoGitHubCheck := Settings.ReadBool('Options', 'NoGitHubCheck', wbNoGitHubCheck);
      wbNoNexusModsCheck := Settings.ReadBool('Options', 'NoNexusModsCheck', wbNoNexusModsCheck);

{$IFDEF XE_TEST_CONTROL_POINTS}
      if (xeTestSwitches.Pump <> '') and (xeTestSwitches.PumpDuringLoad <> '') then
        TestPumpStart;
{$ENDIF}
      TLoaderThread.Create(sl);
{$IFDEF XE_TEST_CONTROL_POINTS}
      if xeTestSwitches.EndSession and xeTestSwitches.EndSessionDuringLoad then
        TestEndSessionDuringLoad;
      if xeTestSwitches.Save then
        TestSaveStart;
{$ENDIF}
    finally
      FreeAndNil(sl);
    end;
  except
    on E: Exception do begin
      AddMessage('Fatal: Error loading plugin list: <' + E.ClassName + ': ' + E.Message + '>');
      FailUnattendedStart;
      Exit;
    end;
  end;

  TotalUsageTime := Settings.ReadFloat('Usage', 'TotalTime', 0);
  RateNoticeGiven := Settings.ReadInteger('Usage', 'RateNoticeGiven', 0);
  ShowUnsavedHint := Settings.ReadBool('Options', 'ShowUnsavedHint', ShowUnsavedHint);
  ShowFlagEnumValue := Settings.ReadBool('Options', 'ShowFlagEnumValue', ShowFlagEnumValue);
  if not xeContext.Settings.TranslationMode then begin
    wbHideUnused := Settings.ReadBool('Options', 'HideUnused', wbHideUnused);
    xeContext.Settings.HideIgnored := Settings.ReadBool('Options', 'HideIgnored', xeContext.Settings.HideIgnored);
    xeContext.Settings.HideNeverShow := Settings.ReadBool('Options', 'HideNeverShow', xeContext.Settings.HideNeverShow);
  end;
  wbActorTemplateHide := Settings.ReadBool('Options', 'ActorTemplateHide', wbActorTemplateHide);
  ColumnWidth := Settings.ReadInteger('Options', 'ColumnWidth', ColumnWidth);
  RowHeight := Settings.ReadInteger('Options', 'RowHeight', RowHeight);
  SetDefaultNodeHeight(Trunc(RowHeight * (GetCurrentPPIScreen / PixelsPerInch)));
  wbSortFLST := Settings.ReadBool('Options', 'SortFLST2', wbSortFLST);
  //wbSortINFO := Settings.ReadBool('Options', 'SortINFO', wbSortINFO); read in wbInit
  //wbFillPNAM := Settings.ReadBool('Options', 'FillPNAM', wbFillPNAM); read in wbInit
  wbFocusAddedElement := Settings.ReadBool('Options', 'FocusAddedElement', wbFocusAddedElement);
  wbRequireCtrlForDblClick := Settings.ReadBool('Options', 'RequireCtrlForDblClick', wbRequireCtrlForDblClick);
  wbShowGroupRecordCount := Settings.ReadBool('Options', 'ShowGroupRecordCount', wbShowGroupRecordCount);
  wbShowFileFlags := Settings.ReadBool('Options', 'ShowFileFlags', wbShowFileFlags);
  wbAutoCompareSelectedLimit := Settings.ReadInteger('Options', 'AutoCompareSelectedLimit', wbAutoCompareSelectedLimit);
  tmrPendingSetActive.Interval := Settings.ReadInteger('Options', 'NavChangeDelay', tmrPendingSetActive.Interval);
  xeContext.Settings.ClampFormID := Settings.ReadBool('Options', 'ClampFormID', xeContext.Settings.ClampFormID);
  xeContext.Settings.ResetModifiedOnSave := Settings.ReadBool('Options', 'ResetModifiedOnSave', xeContext.Settings.ResetModifiedOnSave);
  xeContext.Settings.AlwaysSaveOnam := Settings.ReadBool('Options', 'AlwaysSaveOnam', xeContext.Settings.AlwaysSaveOnam) or xeContext.Settings.AlwaysSaveOnamForce;
  ConflictView.AlignArrayElements := Settings.ReadBool('Options', 'AlignArrayElements', ConflictView.AlignArrayElements);
  wbManualCleaningHide := Settings.ReadBool('Options', 'ManualCleaningHide', wbManualCleaningHide);
  wbManualCleaningAllow := Settings.ReadBool('Options', 'ManualCleaningAllow', wbManualCleaningAllow);
  xeContext.Settings.ConvertIntFormID := Settings.ReadBool('Options', 'ConvertIntFormID', xeContext.Settings.ConvertIntFormID);
  for var lCollapse in TwbGameDefineOptions.CheckableCollapse do
    xeContext.GameDefObj.DefineOptions.SetCollapse(lCollapse, Settings.ReadBool('Options', TwbGameDefineOptions.CollapseSettingsKey(lCollapse), lCollapse in xeContext.GameDefObj.DefineOptions.Collapse));
  wbCollapseBenignArray := Settings.ReadBool('Options', 'CollapseBenignArray', wbCollapseBenignArray);
  wbShrinkButtons := Settings.ReadBool('Options', 'ShrinkButtons', wbShrinkButtons);
  //wbIKnowWhatImDoing := Settings.ReadBool('Options', 'IKnowWhatImDoing', wbIKnowWhatImDoing);
  xeContext.Settings.UDRSetXESP := Settings.ReadBool('Options', 'UDRSetXESP', xeContext.Settings.UDRSetXESP);
  xeContext.Settings.UDRSetScale := Settings.ReadBool('Options', 'UDRSetScale', xeContext.Settings.UDRSetScale);
  xeContext.Settings.UDRSetScaleValue := Settings.ReadFloat('Options', 'UDRSetScaleValue', xeContext.Settings.UDRSetScaleValue);
  xeContext.Settings.UDRSetZ := Settings.ReadBool('Options', 'UDRSetZ', xeContext.Settings.UDRSetZ);
  xeContext.Settings.UDRSetZValue := Settings.ReadFloat('Options', 'UDRSetZValue', xeContext.Settings.UDRSetZValue);
  xeContext.Settings.UDRSetMSTT := Settings.ReadBool('Options', 'UDRSetMSTT', xeContext.Settings.UDRSetMSTT);
  xeContext.Settings.UDRSetMSTTValue := Settings.ReadInteger('Options', 'UDRSetMSTTValue', xeContext.Settings.UDRSetMSTTValue);
  for ConflictThis := Low(TConflictThis) to High(TConflictThis) do
    wbColorConflictThis[ConflictThis] := Settings.ReadInteger('ColorConflictThis', GetEnumName(TypeInfo(TConflictThis), Integer(ConflictThis)), Integer(wbColorConflictThis[ConflictThis]));
  for ConflictAll := Low(TConflictAll) to High(TConflictAll) do
    wbColorConflictAll[ConflictAll] := Settings.ReadInteger('ColorConflictAll', GetEnumName(TypeInfo(TConflictAll), Integer(ConflictAll)), Integer(wbColorConflictAll[ConflictAll]));

  HideNoConflict := Settings.ReadBool('View', 'HodeNoConflict', False);
  mniViewHideNoConflict.Checked := HideNoConflict;

  StickViewNodeLabel := Settings.ReadString('View', 'StickViewNodeLabel', '');

  case Settings.ReadInteger('View', 'ColumnWidth', 0) of
    1: mniViewColumnWidthFitAll.Checked := True;
    2: mniViewColumnWidthFitText.Checked := True;
    3: mniViewColumnWidthFitSmart.Checked := True;
  else
    mniViewColumnWidthStandard.Checked := True;
  end;

  case Settings.ReadInteger('Nav', 'FilesSort', 0) of
    1: mniNavHeaderFilesLoadOrder.Checked := True;
    2: mniNavHeaderFilesFileName.Checked := True;
  else
    mniNavHeaderFilesDefault.Checked := True;
  end;

  case Settings.ReadInteger('Nav', 'INFOSort', 0) of
    1: mniNavHeaderINFObyFormID.Checked := True;
  else
    mniNavHeaderINFObyPreviousINFO.Checked := True;
  end;

  CreateActionsForScripts;
  dfResourceGetDataCallback := @dfResourceOpenData;

  if xeToolMode in [tmEdit, tmView, tmTranslate] then begin
    i := Settings.ReadInteger('Patreon', 'SnoozeCounter', 0);
    if i > 0 then begin
      Settings.WriteInteger('Patreon', 'SnoozeCounter', Pred(i));
      Settings.UpdateFile;
    end else
      if Settings.ReadInteger('Patreon', 'SnoozeDate', 0) <> Trunc(Now) then
        if wbPatron then begin
          jbhPatreon.ActivateHint(bnPatreon, 'Thanks!', '', 3000);
          Settings.WriteInteger('Patreon', 'SnoozeCounter', 15);
          Settings.WriteInteger('Patreon', 'SnoozeDate', Trunc(Now));
          Settings.UpdateFile;
        end else
          jbhPatreon.ActivateHint(bnPatreon, 'Please consider supporting further xEdit development.', 'Patreon', 15000);

    if not wbNoNexusModsCheck then
      CheckNexusModsReleaseThread := TwbCheckNexusModsReleaseThread.Create;
    if not wbNoGitHubCheck then
      CheckGitHubReleaseThread := TwbCheckGitHubReleaseThread.Create;
  end;
end;

procedure TfrmMain.edEditorIDSearchChange(Sender: TObject);
begin
  edEditorIDSearch.Color := clWindow;
end;

procedure TfrmMain.edEditorIDSearchEnter(Sender: TObject);
begin
  edEditorIDSearch.SelectAll;
end;

procedure TfrmMain.edEditorIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  EditorID                    : string;
  Node                        : PVirtualNode;
  NodeData                    : PNavNodeData;
begin
  if (Key = VK_RETURN) and (Shift = []) then begin
    Key := 0;
    EditorID := Trim(edEditorIDSearch.Text);
    if EditorID = '' then begin
      edEditorIDSearch.Color := wbLighter(clRed, 0.85);
      edEditorIDSearch.SelectAll;
      Exit;
    end;

    Node := vstNav.FocusedNode;
    if Assigned(Node) then
      if not StartsWith(vstNav.Text[Node, 1, False], EditorID) then
        Node := nil;

    if Assigned(Node) then
      Node := vstNav.GetNext(Node)
    else
      Node := vstNav.GetFirst;

    while Assigned(Node) do begin
      // don't search in hidden elements
      NodeData := vstNav.GetNodeData(Node);
      if Assigned(NodeData) and Assigned(NodeData.Element) and not ConflictView.Hidden.IsHidden(NodeData.Element) then
        if StartsWith(vstNav.Text[Node, 1, False], EditorID) then begin
          if not vstNav.FullyVisible[Node] then begin
            vstNav.FullyVisible[Node] := True;
            Node := vstNav.NodeParent[Node];
          end
          else begin
            edEditorIDSearch.Color := wbLighter(clLime, 0.85);
            vstNav.ClearSelection;
            vstNav.FocusedNode := Node;
            vstNav.Selected[vstNav.FocusedNode] := True;
            edEditorIDSearch.SelectAll;
            Exit;
          end;
        end;
      Node := vstNav.GetNext(Node)
    end;

    if edEditorIDSearch.Color = wbLighter(clLime, 0.85) then
      edEditorIDSearch.Color := wbLighter(clYellow, 0.85)
    else
      edEditorIDSearch.Color := wbLighter(clRed, 0.85);
    edEditorIDSearch.SelectAll;
    Exit;
  end;
end;

procedure TfrmMain.edFileNameFilterChange(Sender: TObject);
var
  SearchText : string;
  Node       : PVirtualNode;
  FilterRegex: TPerlRegEx;
begin
  edFileNameFilter.Color := clWindow;
  SearchText := edFileNameFilter.Text;
  if not cbRegExFilter.Checked then
    SearchText := SearchText.ToLowerInvariant;
  with vstNav do begin
    BeginUpdate;
    FilterRegex := TPerlRegEx.Create;
    try
      try
        FilterRegex.RegEx := SearchText;
        FilterRegex.Options := [preCaseLess];
        Node := GetFirst;
        while Assigned(Node) do begin
          if (SearchText <> '') and cbRegExFilter.Checked then
          begin
            FilterRegex.Subject := Text[Node, 0, False];
            IsVisible[Node] := FilterRegex.Match;
          end
          else
            IsVisible[Node] := not ((SearchText <> '') and
              not Text[Node, 0, False].ToLowerInvariant.Contains(SearchText));
          Node := GetNextSibling(Node);
        end;
      except
        on E: ERegularExpressionError do
        begin
          edFileNameFilter.Color := wbLighter(clRed, 0.85);
          // Ignore regex errors that can occur while typing
        end;
      end;
    finally
      EndUpdate;
      FilterRegex.Free;
    end;
  end;
end;

procedure TfrmMain.edFileNameFilterKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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
      vstNav.FocusedNode := vstNav.GetFirstVisible;
    end;
  end;
end;

procedure TfrmMain.edFilterNoBeepOnEnterKeyPress(Sender: TObject; var Key: Char);
begin
  if CharInSet(Key, [#13, #27]) then
    Key := #0;
end;

procedure TfrmMain.edFormIDSearchChange(Sender: TObject);
begin
  edFormIDSearch.Color := clWindow;
end;

procedure TfrmMain.edFormIDSearchEnter(Sender: TObject);
begin
  edFormIDSearch.SelectAll;
end;

procedure TfrmMain.edFormIDSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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
      j := Low(Files);
      while (j <= High(Files)) and not Assigned(_File) do begin
        if Files[j].HasLoadOrderFileID and (Files[j].LoadOrderFileID = FileID) then
          _File := Files[j];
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
              if Assigned(Node) then
                Break;
            end;
          if Assigned(Node) then begin
            edFormIDSearch.Color := wbLighter(clLime, 0.85);
            JumpTo(MainRecord, False);
  //          vstNav.ClearSelection;
  //          vstNav.FocusedNode := FindNodeForElement(MainRecord);
  //          vstNav.Selected[vstNav.FocusedNode] := True;
  //          SetActiveRecord(MainRecord);
          end
          else begin
            edFormIDSearch.Color := wbLighter(clYellow, 0.85);
            JumpTo(MainRecord, False);
  //          SetActiveRecord(MainRecord);
          end;
          edFormIDSearch.SelectAll;
          Exit;
        end;
        _File := nil;
        while (j <= High(Files)) and not Assigned(_File) do begin
          if Files[j].HasLoadOrderFileID and (Files[j].LoadOrderFileID = FileID) then
            _File := Files[j];
          Inc(j);
        end;
      end;
    end;
    edFormIDSearch.Color := wbLighter(clRed, 0.85);
    edFormIDSearch.SelectAll;
  end;
end;

function TfrmMain.EditableSelection(ContainsChilds: PBoolean): TNodeArray;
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

  Result := vstNav.GetSortedSelection(True);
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

function TfrmMain.EditWarn: Boolean;
var
  EditWarnCount: Integer;
begin
  if not xeContext.LoaderDone then
    Exit(False);

  Result :=
    EditWarnOk or
    (DebugHook <> 0) or
    wbIKnowWhatImDoing;

  if not Result then
    with TfrmEditWarning.Create(Self) do try
      EditWarnCount := Settings.ReadInteger('Usage', 'EditWarnCount', 0);

      TimerCount := TimerCount - (EditWarnCount div 10);

      Result := ShowModal = mrOk;
      if Result then begin
        Inc(EditWarnCount);
        Settings.WriteInteger('Usage', 'EditWarnCount', EditWarnCount);
        Settings.UpdateFile;
      end;

    finally
      Free;
    end;

  if Result then
    EditWarnOk := True;
end;

function TfrmMain.TranslationAllows(const aElement: IwbElement): Boolean;
begin
  Result := not xeContext.Settings.TranslationMode or (Assigned(aElement) and (aElement.ConflictPriority <> cpIgnore));
end;

function TfrmMain.TranslationAllowsDrop(const aTarget: IwbElement; aTargetIndex: Integer; const aSource: IwbElement): Boolean;
begin
  Result := not xeContext.Settings.TranslationMode or
    ((aTargetIndex = Low(Integer)) and TranslationAllows(aTarget) and TranslationAllows(aSource));
end;

procedure TfrmMain.edReferencedByFilterNameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
    case Key of
    VK_RETURN:
      if (ssCtrl in Shift) or (Sender = edReferencedByFilterFileName) then
        vstReferencedBy.SetFocus
      else if Sender = edReferencedByFilterName then
        cobReferencedByFilter.SetFocus
      else if Sender = cobReferencedByFilter then
        edReferencedByFilterSignature.SetFocus
      else if Sender = edReferencedByFilterSignature then
        edReferencedByFilterFileName.SetFocus;
    VK_DOWN:
      if not (Sender = cobReferencedByFilter) then
        vstReferencedBy.SetFocus;
  end;
end;

procedure TfrmMain.edReferencedByFilterChange(Sender: TObject);
begin
  tmrReferencedByFilterApply.Enabled := false;
  tmrReferencedByFilterApply.Enabled := true;
end;

procedure TfrmMain.edViewFilterChange(Sender: TObject);
begin
  tmrViewFilterApply.Enabled := False;
  tmrViewFilterApply.Enabled := True;
end;

procedure TfrmMain.edViewFilterNameKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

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
    VK_RETURN:
      if (ssCtrl in Shift) or (Sender = edViewFilterValue) then
        FocusTreeView
      else if Sender = edViewFilterName then
        cobViewFilter.SetFocus
      else if Sender = cobViewFilter then
        edViewFilterValue.SetFocus;
    VK_DOWN:
      FocusTreeView;
  end;
end;

procedure TfrmMain.ExpandButtons;
var
  i: Integer;
begin
  with pnlBtn do
    for i := Pred(ControlCount) downto 0 do
      if Controls[i] is TSpeedButton then
        with TSpeedButton(Controls[i]) do
          if Tag = 0 then begin
            Caption := Hint;
            Hint := HelpKeyword;
            Width := Constraints.MaxWidth;
            ShowHint := not Hint.IsEmpty;
            Flat := True;
          end;
end;

procedure TfrmMain.ExpandView;
var
  Node      : PVirtualNode;
  NodeDatas : PViewNodeDatas;
  i         : Integer;
begin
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

function NormalizeRotation(const aRot: TwbVector): TwbVector;

  function NormalizeAxis(const aValue: Single): Single;
  begin
    Result := aValue;
    while Result < (-Pi) do
      Result := Result + (2*Pi);
    while Result > Pi do
      Result := Result - (2*Pi);
  end;

begin
  Result.x := NormalizeAxis(aRot.x);
  Result.y := NormalizeAxis(aRot.y);
  Result.z := NormalizeAxis(aRot.z);
end;

{function MainRecordToRefInfo(const aMainRecord: IwbMainRecord; out aRefInfo: TRefInfo): Boolean;
var
  MainRecord : IwbMainRecord;
  NameRec    : IwbContainerElementRef;
  DataRec    : IwbContainerElementRef;
begin
  Result := False;
  if Supports(aMainRecord.RecordBySignature['NAME'], IwbContainerElementRef, NameRec) and
     Supports(NameRec.LinksTo, IwbMainRecord, MainRecord) and
     Supports(aMainRecord.RecordBySignature['DATA'], IwbContainerElementRef, DataRec) and
     (DataRec.ElementCount = 2) then begin
    try
      with aRefInfo do begin
        FormID := MainRecord.LoadOrderFormID;

        with Pos, (DataRec.Elements[0] as IwbContainerElementRef) do begin
          if ElementCount >= 1 then
            X := StrToFloatDef(Elements[0].Value, 0);
          if ElementCount >= 2 then
            Y := StrToFloatDef(Elements[1].Value, 0);
          if ElementCount >= 3 then
            Z := StrToFloatDef(Elements[2].Value, 0);
        end;
        with Rot, (DataRec.Elements[1] as IwbContainerElementRef) do begin
          if ElementCount >= 1 then
            X := StrToFloatDef(Elements[0].Value, 0);
          if ElementCount >= 2 then
            Y := StrToFloatDef(Elements[1].Value, 0);
          if ElementCount >= 3 then
            Z := StrToFloatDef(Elements[2].Value, 0);
        end;
        Rot := NormalizeRotation(Rot);
        if Supports(aMainRecord.RecordBySignature['XSCL'], IwbContainerElementRef, DataRec) then
          Scale := StrToFloatDef(DataRec.Value, 1)
        else
          Scale := 1;
      end;
      Result := True;
    except
      on E: Exception do
//        AddMessage('Error while processing ' + aMainRecord.Name+': '+E.Message);
    end;
  end;
end;}

{function RotDistance(a, b: TCoords): Single;
begin
  a := NormalizeRotation(a);
  b := NormalizeRotation(b);
  if a.x < 0 then
    a.x := a.x + (2*Pi);
  if a.y < 0 then
    a.y := a.y + (2*Pi);
  if a.z < 0 then
    a.z := a.z + (2*Pi);
  if b.x < 0 then
    b.x := b.x + (2*Pi);
  if b.y < 0 then
    b.y := b.y + (2*Pi);
  if b.z < 0 then
    b.z := b.z + (2*Pi);
  Result := wbDistance(a, b);
end;}

function StrRight(const s: String; Len: Integer): string;
begin
  Result := s;
  while Length(Result)<Len do
    Result := ' ' + Result;
end;

function SnapRot(s: Single): Single;
begin
  if (s > -2) and (s < 2) then
    Result := 0
  else if (s > 88) and (s < 92) then
    Result := 90
  else if (s > 178) or (s < -178) then
    Result := 180
  else if (s > -92) and (s < -88) then
    Result := -90
  else
    Result := s;
end;

var
  _ColorsCache : record
    ccString  : String;
    ccColors : TArray<TColor>;
  end;

function TfrmMain.FindColors(const s: string; out aColors: TArray<TColor>): Boolean;
type
  TColorBytes = array[0..2] of Integer;
begin
  with _ColorsCache do
  if ccString = s then
    aColors := ccColors
  else begin
    aColors := nil;
    var i := Pos('RGB', s);
    while i > 0 do begin
      Inc(i, 3);
      var j := Pos('(', s, i);
      if j > 0 then begin
        if (j = i) or ((j = Succ(i)) and (s[i] = 'A')) then begin
          i := Pos(')', s, j);
          if i > 0 then begin
            var Elements := Copy(s, Succ(j), Pred(i - j)).Split([',']).ForEach(Trim);
            if Length(Elements) in [3, 4] then begin
              var Valid: Boolean;
              var ColorBytes: TColorBytes;
              for var k := 0 to 2 do begin
                Valid := TryStrToInt(Elements[k], ColorBytes[k]) and InRange(ColorBytes[k], 0, 255);
                if not Valid then
                  Break;
              end;
              if Valid then begin
                SetLength(aColors, Succ(Length(aColors)));
                aColors[High(aColors)] := RGB(ColorBytes[0], ColorBytes[1], ColorBytes[2]);
              end;
            end;
          end;
        end;
        i := Pos('RGB', s, i);
      end else
        i := 0;
    end;
    ccString := s;
    ccColors := aColors;
  end;
  Result := Length(aColors) > 0;
end;

function TfrmMain.FindNodeForElement(const aElement: IwbElement): PVirtualNode;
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

  if FilterApplied and AssignPersWrldChild then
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

function TfrmMain.FindNodeForElementIn(aParent: PVirtualNode; const aElement: IwbElement): PVirtualNode;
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

function TfrmMain.FindNodeOrAncestorForElement(const aElement: IwbElement): PVirtualNode;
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

procedure TfrmMain.SaveLogs(aAllowReplace: Boolean);
begin
  xeSaveLogs(mmoMessages.Lines.Text, aAllowReplace);
end;

procedure TfrmMain.FlushPostedMessages;
var
  lMsg: TMsg;
begin
  while PeekMessage(lMsg, Handle, WM_USER, WM_USER, PM_REMOVE) do begin
    if lMsg.message = WM_QUIT then begin
      PostQuitMessage(Integer(lMsg.wParam));
      Break;
    end;
    DispatchMessage(lMsg);
  end;
  if Assigned(NewMessages) and (NewMessages.Count > 0) then begin
    mmoMessages.Lines.AddStrings(NewMessages);
    NewMessages.Clear;
  end;
end;

procedure TfrmMain.SaveModGroupsSelection(const aModGroups: TwbModGroupPtrs);
var
  i  : Integer;
begin
  with TStringList.Create do try
    for i := Low(aModGroups) to High(aModGroups) do
      with aModGroups[i]^ do
        if mgfTagged in mgFlags then
          Add(mgName);

    Settings.WriteString('ModGroups', 'Selection', CommaText);
    Settings.UpdateFile;
  finally
    Free;
  end;
end;

procedure TfrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.Pump <> '' then begin
    TestHost.TestPumpCloseEntered := True;
    var lShown := '';
    if Assigned(ActiveRecord) then
      lShown := ', the View tab shows ' + ActiveRecord.Name;
    TestPumpNote('FormClose entered: inside ' + IfThen(xeTestSwitches.PumpModal, 'a modal loop ',
      IfThen(xeTestSwitches.PumpBeforeGenerator, 'the generator wait ', 'a nested pump ')) + BoolToStr(TestPumpInside, True) +
      ', client panel enabled ' + BoolToStr(pnlClient.Enabled, True) + ', action "' + wbCurrentAction + '"' + lShown);
  end;
  if Assigned(TestHost) and Assigned(TestHost.TestChangeFormIDLines) then begin
    FlushPostedMessages;
    TestChangeFormIDOnClose;
  end;
  if xeTestSwitches.CheckMenusClosePage <> '' then
    TestCheckMenusCloseEntered;
{$ENDIF}
  Action := caFree;
  CloseInProgress := True;
  try
{$IFDEF XE_TEST_CONTROL_POINTS}
    TestSaveArrival('close');
{$ENDIF}
    StopBackgroundWork;

{$IFDEF XE_TEST_CONTROL_POINTS}
    TestSaveCaller('close');
{$ENDIF}
    if not UnattendedSaveFailed and (SaveChanged >= srAbort) then
      if xeUnattended then begin
        if CheckResult = 0 then
          CheckResult := xeFailureExitCode;
      end else begin
        Action := caNone;
        Exit;
      end;

    CloseDown;
  finally
    CloseInProgress := False;
  end;
end;

procedure TfrmMain.StopBackgroundWork;
begin
  if LoadersRunning > 0 then begin
    wbForceTerminate := True;
    Caption := 'Waiting for Background Loader to terminate...';
    pnlClient.Enabled := False;
    MessageScopeClose(0);
    try
      while LoadersRunning > 0 do begin
        DoProcessMessages;
        Sleep(100);
      end;
    finally
      wbForceTerminate := False;
      Caption := Application.Title;
      pnlClient.Enabled := True;
      UpdatePnlCancelVisible;
    end;
  end;
end;

procedure TfrmMain.CloseDown;
begin
  if ClosedDown then
    Exit;
  ClosedDown := True;
  try
    TearDown;
  except
    on E: Exception do begin
      xeSaveLogs('Error: ' + E.ClassName + ': ' + E.Message, False);
      if CheckResult = 0 then
        CheckResult := xeFailureExitCode;
      ExitCode := CheckResult;
    end;
  end;
end;

procedure TfrmMain.TearDown;
var
  i: Integer;
begin
  if Assigned(PluggyLinkThread) then
    PluggyLinkThread.Terminate;
  FreeAndNil(PluggyLinkThread);

  if Assigned(CheckGitHubReleaseThread) then begin
    if CheckGitHubReleaseThread.Finished then
      FreeAndNil(CheckGitHubReleaseThread)
    else begin
      CheckGitHubReleaseThread.FreeOnTerminate := True;
      CheckGitHubReleaseThread.Terminate;
      CheckGitHubReleaseThread := nil;
    end;
  end;

  if Assigned(CheckNexusModsReleaseThread) then begin
    if CheckNexusModsReleaseThread.Finished then
      FreeAndNil(CheckNexusModsReleaseThread)
    else begin
      CheckNexusModsReleaseThread.FreeOnTerminate := True;
      CheckNexusModsReleaseThread.Terminate;
      CheckNexusModsReleaseThread := nil;
    end;
  end;

  if Assigned(Settings) then begin
    if Assigned(pnlNav) then
      Settings.WriteInteger(Name, 'pnlNavWidth', pnlNav.Width);
    if Assigned(vstNav) then
      for i := 0 to Pred(vstNav.Header.Columns.Count) do
        Settings.WriteInteger(Name, 'vstNavColumnWidth' + IntToStr(i), vstNav.Header.Columns[i].Width);

      Settings.WriteInteger(Name, 'WindowState', Integer(WindowState));
      Settings.WriteInteger(Name, 'Left', Left);
      Settings.WriteInteger(Name, 'Top', Top);
      Settings.WriteInteger(Name, 'Width', Width);
      Settings.WriteInteger(Name, 'Height', Height);
    Settings.UpdateFile;
  end;

  if tmrGenerator.Enabled then begin
    tmrGenerator.Enabled := False;
    if xeUnattended then begin
      PostAddMessage('Error: Closed before the ' + IfThen(xeToolMode = tmLODGen, 'LOD generation', 'script') + ' started.');
      if CheckResult = 0 then
        CheckResult := xeFailureExitCode;
    end;
  end;

{$IFDEF XE_TEST_CONTROL_POINTS}
  TestCloseRouteReenter;
{$ENDIF}
  FlushPostedMessages;
  SaveLogs(True);
{$IFDEF XE_TEST_CONTROL_POINTS}
  TestLoaderHoldRelease;
{$ENDIF}

  if DirectoryExists(xeContext.Settings.TempPath) and xeRemoveTempPath then
    DeleteDirectory(xeContext.Settings.TempPath); // remove temp folder unless it existed

  tmrCheckUnsaved.Enabled := False;

{$IFDEF XE_TEST_CONTROL_POINTS}
  TestCloseRouteFault('raiseearly');
{$ENDIF}
  LockWindowUpdate(Handle);
  try
    BackHistory := nil;
    ForwardHistory := nil;
    tmrPendingSetActive.Enabled := False;
    DoSetActiveRecord(nil);
    vstNav.Free;
    vstView.Free;
    vstSpreadSheetWeapon.Free;
    vstSpreadSheetArmor.Free;
    vstSpreadSheetAmmo.Free;
    pnlNav.Free;
{$IFDEF XE_TEST_CONTROL_POINTS}
    TestCloseRouteFault('raisemid');
    TestCloseRouteFault('raisesession');
    TestCloseRouteFault('raisesecond');
{$ENDIF}
    pnlTop.Visible := False;
    pgMain.ActivePage := tbsMessages;
    for i := 0 to Pred(pgMain.PageCount) do
      pgMain.Pages[i].TabVisible := tbsMessages = pgMain.Pages[i];
  finally
    LockWindowUpdate(0);
  end;

  Files := nil;
  _wbProgressCallback := nil;
  ExitCode := CheckResult;
end;

procedure xeApplyFontAndScale(aForm: TForm);
var
  OldSize : Integer;
  Font    : TFont;
begin
{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.ScalePPI > 0 then
    aForm.ScaleForPPI(xeTestSwitches.ScalePPI);
{$ENDIF}
  OldSize := aForm.Font.Size;
  if Screen.IconFont.Size <> OldSize then begin
    Font := TFont.Create;
    try
      Font.Assign(Screen.IconFont);
      Font.Size := OldSize;
      aForm.Font := Font;
    finally
      Font.Free;
    end;
    aForm.ScaleBy(Abs(Screen.IconFont.Size), Abs(OldSize));
  end else
    aForm.Font := Screen.IconFont;

  if aForm.BorderStyle <> bsSizeable then begin
    if aForm.Height > Screen.WorkAreaHeight then
      aForm.ScaleBy(Screen.WorkAreaHeight, aForm.Height);
    if aForm.Width > Screen.WorkAreaWidth then
      aForm.ScaleBy(Screen.WorkAreaWidth, aForm.Width);
  end;
end;

type
  TWinControlHacker=class(TWinControl);

procedure xeSetDoubleBuffered(aControl: TWinControl);
var
  i: Integer;
begin
  TWinControlHacker(aControl).DoubleBuffered := True;
  for i := 0 to Pred(aControl.ControlCount) do
    if aControl.Controls[i] is TWinControl then
      xeSetDoubleBuffered(TWinControl(aControl.Controls[i]));
end;

procedure xeLoadAndApplyFontAndScale(aIni: TMemIniFile; const aSection, aName: string; aWinControl: TWinControl);
var
  OldSize : Integer;
  NewSize : Integer;
  lFont   : TFont;
  cFont   : TFont;
begin
  cFont := TWinControlHacker(aWinControl).Font;
  OldSize := cFont.Size;
  lFont := TFont.Create;
  try
    lFont.Assign(cFont);
    LoadFont(aIni, aSection, aName, lFont);
    if
      (lFont.Name <> cFont.Name) or
      (lFont.CharSet <> cFont.CharSet) or
      (lFont.Color <> cFont.Color) or
      (lFont.Size <> cFont.Size) or
      (lFont.Style <> cFont.Style) then begin
      NewSize := lFont.Size;
      lFont.Size := OldSize;
      cFont.Assign(lFont);
      TWinControlHacker(aWinControl).ScaleBy(NewSize, OldSize);
    end;
  finally
    lFont.Free;
  end;
end;

procedure TfrmMain.CreateMemos;
begin
  mmoMessages := TSynMemo.Create(Self);
  mmoMessages.AlignWithMargins := True;
  mmoMessages.SetBounds(0, 0, 894, 570);
  mmoMessages.Margins.Left := 0;
  mmoMessages.Margins.Top := 0;
  mmoMessages.Margins.Right := 0;
  mmoMessages.Align := alClient;
  mmoMessages.HideSelection := False;
  mmoMessages.PopupMenu := pmuMessages;
  mmoMessages.ScrollBars := ssBoth;
  mmoMessages.WordWrap := False;
  mmoMessages.OnDblClick := mmoMessagesDblClick;
  mmoMessages.Parent := tbsMessages;

  Memo1 := TSynMemo.Create(Self);
  Memo1.AlignWithMargins := True;
  Memo1.SetBounds(3, 3, 888, 567);
  Memo1.Align := alClient;
  Memo1.BorderStyle := bsNone;
  Memo1.Font.Charset := ANSI_CHARSET;
  Memo1.Font.Color := clWindowText;
  Memo1.Font.Height := -11;
  Memo1.Font.Name := 'Courier New';
  Memo1.Font.Style := [];
  var lText := TResourceStream.Create(HInstance, 'XEINFOTEXT', RT_RCDATA);
  try
    Memo1.Lines.LoadFromStream(lText, TEncoding.UTF8);
  finally
    lText.Free;
  end;
  Memo1.ParentColor := True;
  Memo1.ParentFont := False;
  Memo1.ReadOnly := True;
  Memo1.ScrollBars := ssVertical;
  Memo1.WordWrap := False;
  Memo1.Parent := tbsInfo;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
var
  i, j, k, l: Integer;
  Rect: TRect;
begin
  CreateMemos;
{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.Any then
    TestHost := TxeTestHost.Create(Self);
{$ENDIF}
  Application.HookMainWindow(AppWindowHook);
  ReferencedByAllItems := TObjectList<TRefByListItem>.Create(True);
  ReferencedByFilteredItems := TList<TRefByListItem>.Create;

  FocusedColumnOverride := -1;

  if wbThemesSupported then try
    if not Assigned(Settings) and (xeSettingsFileName <> '')  then
      if ForceDirectories(ExtractFilePath(xeSettingsFileName)) then
        Settings := TxeSettingsFile.Create(xeSettingsFileName, AddMessage);
    if Assigned(Settings) then begin
      TStyleManager.TrySetStyle(Settings.ReadString('UI', 'Theme', TStyleManager.ActiveStyle.Name), False);
      Vcl.Graphics.PaletteChanged;
      ApplySpreadsheetColor;
    end;
  except end;

  xeApplyFontAndScale(Self);
  bnMainMenu.StyleElements := bnMainMenu.StyleElements - [seFont];
  bnMainMenu.Font.Style := bnMainMenu.Font.Style + [fsBold];
  bnMainMenu.Font.Size := Trunc(bnMainMenu.Font.Size * 1.5);
  if Screen.Fonts.IndexOf('Segoe MDL2 Assets') >= 0 then begin
    bnMainMenu.Font.Name := 'Segoe MDL2 Assets';
    bnMainMenu.Caption := Chr($E700);

    bnBack.StyleElements := bnBack.StyleElements - [seFont];
    bnBack.Glyph := nil;
    bnBack.Font.Style := bnBack.Font.Style + [fsBold];
    //bnBack.Font.Size := Trunc(bnBack.Font.Size * 1.5);
    bnBack.Font.Name := 'Segoe MDL2 Assets';
    bnBack.Caption := Chr($E00E);

    bnForward.StyleElements := bnForward.StyleElements - [seFont];
    bnForward.Glyph := nil;
    bnForward.Font.Style := bnForward.Font.Style + [fsBold];
//    bnForward.Font.Size := Trunc(bnForward.Font.Size * 1.5);
    bnForward.Font.Name := 'Segoe MDL2 Assets';
    bnForward.Caption := Chr($E00F);
  end;

  xeSetDoubleBuffered(Self);

  //try to set the style and window position as early as possible to reduce flicker
  try
    if not Assigned(Settings) and (xeSettingsFileName <> '')  then
      if ForceDirectories(ExtractFilePath(xeSettingsFileName)) then
        Settings := TxeSettingsFile.Create(xeSettingsFileName, AddMessage);
    if Assigned(Settings) then begin
      xeLoadAndApplyFontAndScale(Settings, 'UI', 'FontRecords', vstNav);
      xeLoadAndApplyFontAndScale(Settings, 'UI', 'FontRecords', vstView);
      xeLoadAndApplyFontAndScale(Settings, 'UI', 'FontRecords', pnlTop);
      xeLoadAndApplyFontAndScale(Settings, 'UI', 'FontMessages', mmoMessages);

      // skip reading main form position if Shift is pressed
      if GetKeyState(VK_SHIFT) >= 0 then begin
        i := Settings.ReadInteger(Name, 'Left', 0);
        j := Settings.ReadInteger(Name, 'Top', 0);
        k := Settings.ReadInteger(Name, 'Width', 0);
        l := Settings.ReadInteger(Name, 'Height', 0);
        if (k > 100) and (l > 100) then begin
          Rect := Screen.DesktopRect;
          if (i+16 >= Rect.Left) and
             (j+16 >= Rect.Top) and
             ((i + k)-16 <= Rect.Right) and
             ((j + l)-16 <= Rect.Bottom)
          then begin
            Left := i;
            Top := j;
            Width := k;
            Height := l;
            Position := poDesigned;
          end;
        end;
        WindowState := TWindowState(Settings.ReadInteger(Name, 'WindowState', Integer(WindowState)));
        if WindowState = wsMinimized then
          WindowState := wsNormal;
        if WindowState = wsMaximized then
          Position := poDesigned;
      end;
    end;
  except end;

  if wbThemesSupported then
    with TVclStylesSystemMenu.Create(Self) do begin
      ShowNativeStyle := True;
      MenuCaption := 'Theme';
    end;

  wbDarkMode := wbIsDarkMode;
  _wbProgressCallback := GeneralProgress;
  LastUpdate := GetTickCount64;
  UpdateTreeLineColor;

  Caption := Application.Title;
  ColumnWidth := 200;
  RowHeight := vstNav.DefaultNodeHeight;

  if Screen.Fonts.IndexOf('Consolas') >= 0 then
    MonospaceFontName := 'Consolas'
  else if Screen.Fonts.IndexOf('Courier New') >= 0 then
    MonospaceFontName := 'Courier New'
  else //give up
    MonospaceFontName := '';

  if MonospaceFontName <> '' then begin
    Memo1.Font.Name := MonospaceFontName;
    mmoMessages.Font.Name := MonospaceFontName;
  end;
  Memo1.WordWrap := True;

{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.NavCopy then begin
    UseLatestCommonDialogs := False;
    TestHost.TestNavCopyAnswer := TTimer.Create(Self);
    TestHost.TestNavCopyAnswer.Interval := 250;
    TestHost.TestNavCopyAnswer.OnTimer := TestNavCopyAnswerTimer;
    TestHost.TestNavCopyAnswer.Enabled := True;
  end;
  if xeTestSwitches.Merge or xeTestSwitches.MergedPatch or xeTestSwitches.CopyInto or xeTestSwitches.Renumber or
     xeTestSwitches.ChangeFormID or (xeTestSwitches.FilterRemove <> '') then
    UseLatestCommonDialogs := False;
{$ENDIF}

  try
    if not Assigned(Settings) and (xeSettingsFileName <> '')  then
      if ForceDirectories(ExtractFilePath(xeSettingsFileName)) then
        Settings := TxeSettingsFile.Create(xeSettingsFileName, AddMessage);
    if Assigned(Settings) then begin
      ColumnWidth := Settings.ReadInteger('Options', 'ColumnWidth', ColumnWidth);
      RowHeight := Settings.ReadInteger('Options', 'RowHeight', RowHeight);
      SetDefaultNodeHeight(Trunc(RowHeight * (GetCurrentPPIScreen / PixelsPerInch)));
      wbShrinkButtons := Settings.ReadBool('Options', 'ShrinkButtons', wbShrinkButtons);
    end;
  except end;

  if wbShrinkButtons then
    ShrinkButtons;

  if xeToolMode in wbAutoModes then begin
    mmoMessages.Parent := Self;
    pnlNav.Visible := False;
    pnlTop.Visible := False;
    tbsView.TabVisible := False;
    tbsInfo.TabVisible := False;
    stbMain.Visible := False;
    pgMain.Visible := False;
    splElements.Visible := False;
  end;
  CheckResult := 0;
end;

procedure TfrmMain.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  OffsetXY                    : TPoint;
  Column                      : TColumnIndex;
  FocusFile                   : IwbFile;
  _File                       : IwbFile;
  NavNode                     : PVirtualNode;
  ViewNode                    : PVirtualNode;
  r                           : TRect;
  i                           : Integer;
begin
{$IFDEF XE_TEST_CONTROL_POINTS}
  if (Key = Ord('S')) and (Shift = [ssCtrl]) then
    TestSaveArrival('ctrls');
{$ENDIF}
  if NestedPumpDepth > 0 then
    Exit;
  if xeContext.LoaderDone then begin
    if (Key = Ord('S')) and (Shift = [ssCtrl]) then begin
      jbhSave.CancelHint;
{$IFDEF XE_TEST_CONTROL_POINTS}
      TestSaveCaller('ctrls');
{$ENDIF}
      SaveChanged(False, True);
    end;
    if (Key = Ord('O')) and (Shift = [ssCtrl]) then
      mniMainOptions.Click;
  end;
  if Assigned(vstSpreadSheetWeapon) then vstSpreadSheetWeapon.UpdateHotTrack;
  if Assigned(vstSpreadsheetArmor) then vstSpreadsheetArmor.UpdateHotTrack;
  if Assigned(vstSpreadSheetAmmo) then vstSpreadSheetAmmo.UpdateHotTrack;

  if Assigned(vstView) then begin
    vstView.UpdateHotTrack;
    if Key = VK_SHIFT then
      vstView.Header.Options := vstView.Header.Options + [hoAutoSpring];
  end;

  if Assigned(vstNav) then begin
    vstNav.UpdateHotTrack;
    if Key = VK_SHIFT then
      vstNav.Header.Options := vstNav.Header.Options + [hoAutoSpring];
  end;

  if (
       (Shift = [ssAlt]) or
       ((GetKeyState(VK_RMENU) < 0) and (Shift = [ssAlt, ssCtrl]))
     ) and
     (Key in [VK_UP, VK_DOWN, VK_LEFT, VK_RIGHT])
  then begin
    if not Assigned(vstView) then
      Exit;
    if not Assigned(vstNav) then
      Exit;
    if not ((pgMain.ActivePage = tbsView) or (pgMain.ActivePage = tbsReferencedBy)) then
      Exit;
    if Assigned(vstView.EditLink) then
      Exit;

    vstView.BeginUpdate;
    try
      FoundViewLabelNode := nil;
      OffsetXY := vstView.OffsetXY;
      Column := vstView.FocusedColumn;
      FocusFile := nil;
      if (Pred(Column) >= Low(ActiveRecords)) and (Pred(Column) <= High(ActiveRecords)) then
        with ActiveRecords[Pred(Column)] do
          if Assigned(Element) then
            FocusFile := Element._File;

      ViewNode := vstViewFocusedNode;
      if Assigned(ViewNode) then
        r := vstView.GetDisplayRect(ViewNode, Column, False);
      case Key of
        VK_UP: begin
          NavNode := vstNav.FocusedNode;
          if not Assigned(NavNode) then
            NavNode := vstNav.GetLast
          else
            NavNode := vstNav.GetPreviousVisible(NavNode);
          if Assigned(NavNode) then begin
            vstNav.ClearSelection;
            vstNav.FocusedNode := NavNode;
            vstNav.Selected[vstNav.FocusedNode] := True;
          end;
        end;
        VK_DOWN: begin
          NavNode := vstNav.FocusedNode;
          if not Assigned(NavNode) then
            NavNode := vstNav.GetFirst
          else
            NavNode := vstNav.GetNextVisible(NavNode);
          if Assigned(NavNode) then begin
            vstNav.ClearSelection;
            vstNav.FocusedNode := NavNode;
            vstNav.Selected[vstNav.FocusedNode] := True;
          end;
        end;
        VK_LEFT: begin
          NavNode := vstNav.FocusedNode;
          if Assigned(NavNode) then
            NavNode := vstNav.NodeParent[NavNode];
          if Assigned(NavNode) then begin
            vstNav.ClearSelection;
            vstNav.FocusedNode := NavNode;
            vstNav.Selected[vstNav.FocusedNode] := True;
            vstNav.Expanded[vstNav.FocusedNode] := False;
          end;
        end;
        VK_RIGHT: begin
          NavNode := vstNav.FocusedNode;
          if Assigned(NavNode) then begin
            vstNav.Expanded[NavNode] := True;
            NavNode := vstNav.GetFirstVisibleChild(NavNode);
          end;
          if Assigned(NavNode) then begin
            vstNav.ClearSelection;
            vstNav.FocusedNode := NavNode;
            vstNav.Selected[vstNav.FocusedNode] := True;
          end;
        end;
      else
        Exit;
      end;
      if Assigned(NavNode) then begin
        if tmrPendingSetActive.Enabled then
          tmrPendingSetActiveTimer(tmrPendingSetActive);
        vstView.UpdateScrollBars(False);
        if (StickViewNodeLabel = '*') or not Assigned(FoundViewLabelNode) then begin
          if StickViewNodeLabel = '' then
            vstView.OffsetXY := OffsetXY;
          if Assigned(ViewNode) then begin
            ViewNode := vstView.GetNodeAt(r.Left + 2, r.Top + 2);
            if Assigned(ViewNode) then
              vstViewFocusedNode := ViewNode;
          end;
        end else
          vstViewFocusedNode := FoundViewLabelNode;

        Column := Min(Max(1, Column), Pred(vstView.Header.Columns.Count));

        { Try to find exact file }
        if Assigned(FocusFile) then
          for i := Low(ActiveRecords) to High(ActiveRecords) do
            with ActiveRecords[i] do
              if Assigned(Element) and FocusFile.Equals(Element._File) then begin
                Column := Succ(i);
                FocusFile := nil;
                Break;
              end;

        { Try to find the lowest one with same or higher load order }
        if Assigned(FocusFile) then
          if FocusFile.LoadOrder >= 0 then
            for i := Low(ActiveRecords) to High(ActiveRecords) do
              with ActiveRecords[i] do
                if Assigned(Element) then begin
                  _File := Element._File;
                  if Assigned(_File) and (_File.LoadOrder >= FocusFile.LoadOrder) then begin
                    Column := Succ(i);
                    FocusFile := nil;
                    Break;
                  end;
                end;

        { Go to the right most column }
        if Assigned(FocusFile) then
          for i := High(ActiveRecords) downto Low(ActiveRecords) do
            with ActiveRecords[i] do
              if Assigned(Element) then begin
                Column := Succ(i);
                FocusFile := nil;
                Break;
              end;

        vstView.FocusedColumn := Column;

        if StickViewNodeLabel = '' then
          if not Assigned(FoundViewLabelNode) then
            vstView.OffsetXY := OffsetXY;
      end;
    finally
      vstView.EndUpdate;
    end;
  end;
end;

procedure TfrmMain.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(vstSpreadSheetWeapon) then vstSpreadSheetWeapon.UpdateHotTrack;
  if Assigned(vstSpreadsheetArmor) then vstSpreadsheetArmor.UpdateHotTrack;
  if Assigned(vstSpreadSheetAmmo) then vstSpreadSheetAmmo.UpdateHotTrack;
  if Assigned(vstView) then begin
    vstView.UpdateHotTrack;
    if Key = VK_SHIFT then
      vstView.Header.Options := vstView.Header.Options - [hoAutoSpring];
  end;
  if Assigned(vstNav) then begin
    vstNav.UpdateHotTrack;
    if Key = VK_SHIFT then
      vstNav.Header.Options := vstNav.Header.Options - [hoAutoSpring];
  end;
end;

procedure TfrmMain.FormResize(Sender: TObject);
begin
  if pnlCancel.Visible then
    UpdatePnlCancelPosition;
end;

procedure TfrmMain.FormShow(Sender: TObject);
begin
  tmrStartup.Enabled := True;
{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.CheckMenusCloseRoute = 'prestart' then
    TestCloseRouteShow;
{$ENDIF}
end;

{$IFDEF XE_TEST_CONTROL_POINTS}
procedure TfrmMain.TestCloseRouteArm(const aRoute: string);
begin
  if aRoute = 'raisesession' then begin
    PostMessage(Application.Handle, WM_ENDSESSION, 1, 0);
    Exit;
  end;
  PostMessage(Handle, WM_CLOSE, 0, 0);
  if aRoute = 'style' then
    PostMessage(Handle, CM_CUSTOMSTYLECHANGED, 0, 0)
  else if aRoute.EndsWith('second') then
    PostMessage(Handle, WM_CLOSE, 0, 0)
  else if aRoute = 'resettree' then begin
    PendingResetActiveTree := True;
    PostMessage(Handle, WM_USER + 3, 0, 0);
  end else if aRoute = 'expandview' then begin
    DelayedExpandView := True;
    PostMessage(Handle, WM_USER + 5, 0, 0);
  end else if aRoute.EndsWith('widths') then begin
    tmrUpdateColumnWidths.Interval := 1;
    tmrUpdateColumnWidths.Enabled := True;
  end else if aRoute.EndsWith('viewfilter') then begin
    tmrViewFilterApply.Interval := 1;
    tmrViewFilterApply.Enabled := True;
  end else if aRoute.EndsWith('refbyfilter') then begin
    tmrReferencedByFilterApply.Interval := 1;
    tmrReferencedByFilterApply.Enabled := True;
  end else if aRoute = 'shutdown' then begin
    tmrShutdown.Interval := 1;
    tmrShutdown.Enabled := True;
  end else if aRoute = 'autodone' then
    AutoDone := True;
end;
{$ENDIF}

procedure TfrmMain.fpnlViewFilterResize(Sender: TObject);
begin
  pnlViewTop.Height := fpnlViewFilterKeep.Top + fpnlViewFilterKeep.Height + 8;
  bnPinned.Height := fpnlViewFilterKeep.Height;
  bnPinned.Width := fpnlViewFilterKeep.Height;
end;

function TfrmMain.GetAddElement(out TargetNode: PVirtualNode; out TargetIndex: Integer;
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

function TfrmMain.GetTargetElement(Target: TBaseVirtualTree;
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

function TfrmMain.GetRefBySelectionAsElements: TDynElements;
var
  MainRecords: TDynMainRecords;
  i: Integer;
begin
  MainRecords := GetRefBySelectionAsMainRecords;
  Result := nil;
  SetLength(Result, Length(MainRecords));
  for i := Low(MainRecords) to High(MainRecords) do
    Result[i] := MainRecords[i];
end;

function TfrmMain.GetRefBySelectionAsMainRecords: TDynMainRecords;
var
  j: Integer;
  Node: PVirtualNode;
  Item: TRefByListItem;
begin
  j := 0;
  Result := nil;
  SetLength(Result, vstReferencedBy.SelectedCount);
  Node := vstReferencedBy.GetFirst;
  while Assigned(Node) do begin
    if vstReferencedBy.Selected[Node] and (Integer(Node.Index) < ReferencedByFilteredItems.Count) then begin
      Item := ReferencedByFilteredItems[Node.Index];
      if Assigned(Item.Data) then begin
        Result[j] := IwbMainRecord(Item.Data);
        Inc(j);
      end;
    end;
    Node := vstReferencedBy.GetNext(Node);
  end;
  SetLength(Result, j);
end;

function TfrmMain.GetSourceElement(Source: TObject; out SourceElement: IwbElement): Boolean;
begin
  Result := False;
  SourceElement := nil;

  if not (Source is TVirtualEditTree) then
    Exit;
  var lSourceTree := TVirtualEditTree(Source);

  if lSourceTree = vstView then begin
    if Length(lSourceTree.DragSelection) <> 1 then
      Exit;

    if lSourceTree.DragColumn < 1 then
      Exit;
    if Pred(lSourceTree.DragColumn) > High(ActiveRecords) then
      Exit;

    var lSourceViewNodeDatas: PViewNodeDatas := ViewCells(lSourceTree.DragSelection[0]);
    if not Assigned(lSourceViewNodeDatas) then
      Exit;

    SourceElement := lSourceViewNodeDatas[Pred(lSourceTree.DragColumn)].Element as IwbElement;
    if not Assigned(SourceElement) then
      Exit;

    Result := True;
  end else if lSourceTree = vstNav then begin
    var lDragSelection := lSourceTree.DragSelection;
    var lDragSelectionLength := Length(lDragSelection);

    if lDragSelectionLength < 1 then
      Exit;

    var lElements: IwbElements;
    SetLength(lElements, lDragSelectionLength);
    var lElementCount := 0;
    for var lDragSelectionIdx := 0 to Pred(lDragSelectionLength) do begin
      var lSourceNavNodeData: PNavNodeData := lSourceTree.GetNodeData(lSourceTree.DragSelection[lDragSelectionIdx]);
      if not Assigned(lSourceNavNodeData) then
        Continue;
      lElements[lElementCount] := lSourceNavNodeData.Element as IwbElement;
      if Assigned(lElements[lElementCount]) then
        Inc(lElementCount);
    end;
    if lElementCount < 1 then
      Exit;

    if lElementCount = 1 then
      SourceElement := lElements[0]
    else begin
      SetLength(lElements, lElementCount);
      SourceElement := wbMultipleElements(lElements);
    end;

    Result := True;
  end;
end;

function CompareElementID(Item1, Item2: Pointer): Integer;
begin
  if Item1 = Item2 then begin
    Result := 0;
    Exit;
  end;

  Result := CmpPtr(
    IwbElement(Item1).ElementID,
    IwbElement(Item2).ElementID);
end;

function TfrmMain.GetUniqueLinksTo(const aNodeDatas: PViewNodeDatas; aNodeCount: Integer): TDynMainRecords;
var
  i, j, k : Integer;
  Element : IwbElement;
  LastID  : Pointer;
begin
  SetLength(Result, aNodeCount);
  j := 0;
  for i := 0 to Pred(aNodeCount) do begin
    Element := aNodeDatas[i].Element;
    if Assigned(Element) and Supports(Element.LinksTo, IwbMainRecord, Result[j]) then begin
      Result[j] := Result[j].MasterOrSelf;
      if Result[j].OverrideCount > 0 then
        Result[j] := Result[j].Overrides[Pred(Result[j].OverrideCount)];
      Inc(j);
    end;
  end;
  case j of
    0: Result := nil;
    1: SetLength(Result, 1);
  else
    wbMergeSortPtr(@Result[0], j, CompareElementID);
    k := 1;
    LastID := Result[0].ElementID;
    for i := 1 to Pred(j) do
      if Result[i].ElementID <> LastID then begin
        LastID := Result[i].ElementID;
        if i <> k then
          Result[k] := Result[i];
        Inc(k);
      end;
    SetLength(Result, k);
  end;
end;

procedure TfrmMain.InheritStateFromChildren(Node: PVirtualNode; NodeData: PNavNodeData);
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

procedure TfrmMain.InvalidateElementsTreeView;
var
  Node                        : PVirtualNode;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  Exit; //should be handled by NavUpdate

  Node := vstNav.GetLastInitialized;
  while Assigned(Node) do begin
    NodeData := vstNav.GetNodeData(Node);
    if Assigned(NodeData) then begin
      with NodeData^ do begin
        ConflictAll := caUnknown;
        ConflictThis := ctUnknown;
        Flags := [];
      end;

      if Assigned(NodeData.Element) and (NodeData.Element.ElementType = etMainRecord) then begin
        MainRecord := (NodeData.Element as IwbMainRecord);
        MainRecord.ResetConflict;
        ConflictLevelForMainRecord(MainRecord, NodeData.ConflictAll, NodeData.ConflictThis);
        with NodeData^ do begin
          OrgConflictAll  := ConflictAll;
          OrgConflictThis := ConflictThis;
        end;
        if MainRecord.IsInjected then
          Include(NodeData.Flags, nnfInjected);
        if MainRecord.IsNotReachable then
          Include(NodeData.Flags, nnfNotReachable);
        if MainRecord.ReferencesInjected then
          Include(NodeData.Flags, nnfReferencesInjected);
      end;

      if InheritConflictByParent and (Node.ChildCount > 0) then
        InheritStateFromChildren(Node, NodeData);

      vstNav.InvalidateNode(Node);
    end;
    Node := vstNav.GetPreviousInitialized(Node);
  end;
end;


function TfrmMain.IsPinned: Boolean;
begin
  Result := bnPinned.Down and (LockOutPinnedCount < 1);
end;

function TfrmMain.IsViewNodeFiltered(aNode: PVirtualNode): Boolean;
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

procedure TfrmMain.jbhGitHubBalloonClick(Sender: TObject);
begin
  bnGitHub.Click;
  jbhGitHub.CancelHint;
end;

procedure TfrmMain.jbhNexusModsBalloonClick(Sender: TObject);
begin
  bnNexusMods.Click;
  jbhNexusMods.CancelHint;
end;

procedure TfrmMain.jbhGitHubCloseBtnClick(Sender: TObject; var CanClose: Boolean);
begin
  if Assigned(Settings) and (GitHubVersion.Major > 0) then begin
    Settings.WriteString('GitHub', 'SnoozeVersion', GitHubVersion.ToString);
    Settings.WriteInteger('GitHub', 'SnoozeDate', Trunc(Now));
    Settings.UpdateFile;
  end;
end;

procedure TfrmMain.jbhNexusModsCloseBtnClick(Sender: TObject; var CanClose: Boolean);
begin
  if Assigned(Settings) and (NexusModsVersion.Major > 0) then begin
    Settings.WriteString('NexusMods', 'SnoozeVersion', NexusModsVersion.ToString);
    Settings.WriteInteger('NexusMods', 'SnoozeDate', Trunc(Now));
    Settings.UpdateFile;
  end;
end;

procedure TfrmMain.jbhPatreonBalloonClick(Sender: TObject);
begin
  bnPatreon.Click;
  jbhPatreon.CancelHint;
end;

procedure TfrmMain.jbhPatreonCloseBtnClick(Sender: TObject; var CanClose: Boolean);
begin
  if Assigned(Settings) then begin
    Settings.WriteInteger('Patreon', 'SnoozeCounter', 10);
    Settings.WriteInteger('Patreon', 'SnoozeDate', Trunc(Now));
    Settings.UpdateFile;
  end;
end;

procedure TfrmMain.jbhSaveBalloonClick(Sender: TObject);
begin
{$IFDEF XE_TEST_CONTROL_POINTS}
  TestSaveCaller('balloon');
{$ENDIF}
  SaveChanged(False, True);
end;

procedure TfrmMain.jbhSaveCloseBtnClick(Sender: TObject; var CanClose: Boolean);
begin
  SetSaveInterval;
end;

procedure TfrmMain.InvalidateElementsTreeView(aNodes: TNodeArray);
var
  Node                        : PVirtualNode;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  i                           : Integer;
begin
  Exit; //should be handled by NavUpdate

  if not Assigned(vstNav) then
    Exit;

  if Length(aNodes) = 0 then
    aNodes := vstNav.GetSortedSelection(True);
  for i := -1 to High(aNodes) do begin
    if i < 0 then
      Node := vstNav.FocusedNode
    else
      Node := aNodes[i];

    while Assigned(Node) and (Node <> vstNav.RootNode) do begin
      NodeData := vstNav.GetNodeData(Node);
      if Assigned(NodeData) then begin
        with NodeData^ do begin
          ConflictAll := caUnknown;
          ConflictThis := ctUnknown;
          Flags := [];
        end;

        if Assigned(NodeData.Element) and (NodeData.Element.ElementType = etMainRecord) then begin
          MainRecord := (NodeData.Element as IwbMainRecord);
          MainRecord.ResetConflict;
          ConflictLevelForMainRecord(MainRecord, NodeData.ConflictAll, NodeData.ConflictThis);
          with NodeData^ do begin
            OrgConflictAll  := ConflictAll;
            OrgConflictThis := ConflictThis;
          end;
          if MainRecord.IsInjected then
            Include(NodeData.Flags, nnfInjected);
          if MainRecord.IsNotReachable then
            Include(NodeData.Flags, nnfNotReachable);
          if MainRecord.ReferencesInjected then
            Include(NodeData.Flags, nnfReferencesInjected);
        end;

        if InheritConflictByParent and (Node.ChildCount > 0) then
          InheritStateFromChildren(Node, NodeData);

        vstNav.InvalidateNode(Node);
      end;
      Node := Node.Parent;
    end;
  end;
end;

procedure TfrmMain.JumpTo(aInterface: IInterface; aBackward: Boolean);
var
  Current                     : IInterface;
  MainRecord                  : IwbMainRecord;
  Element                     : IwbElement;
  HistoryEntry                : IHistoryEntry;
begin
  UserWasActive := True;

  if (pgMain.ActivePage = tbsView) or (pgMain.ActivePage = tbsReferencedBy) then begin
    if Assigned(ActiveRecord) then begin
      if pgMain.ActivePage = tbsView then
        Current := TMainRecordPosHistoryEntry.Create(ActiveRecord)
      else
        Current := TMainRecordRefByHistoryEntry.Create(ActiveRecord);
    end else if (Length(CompareRecords) > 0) then
      Current := TCompareRecordsPosHistoryEntry.Create(CompareRecords);
  end
  else
    Current := TTabHistoryEntry.Create(pgMain.ActivePage);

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
      aInterface := TMainRecordElementHistoryEntry.Create(MainRecord, Element)
    else
      aInterface := TMainRecordHistoryEntry.Create(MainRecord);

  if Supports(aInterface, IHistoryEntry, HistoryEntry) then
    HistoryEntry.Show;
end;

procedure TfrmMain.vstReferencedByHeaderClick(Sender: TVTHeader; HitInfo: TVTHeaderHitInfo);
begin
  if (HitInfo.Button <> mbLeft) or (HitInfo.Column < 0) then
    Exit;

  // Restore previous column caption
  if ReferencedByOriginalColumnCaption <> '' then
    vstReferencedBy.Header.Columns[ReferencedByOriginalColumnIndex].Text := ReferencedByOriginalColumnCaption;

  // Set sort direction (Ctrl = descending)
  if GetKeyState(VK_CONTROL) < 0 then
    ReferencedBySortDirectionReversed := True  // Descending
  else
    ReferencedBySortDirectionReversed := False; // Ascending

  // Determine sort column
  if ReferencedBySortColumn = HitInfo.Column then
  begin
    case HitInfo.Column of
      0: ReferencedBySortColumn := 3; // Record > FormID
      2: ReferencedBySortColumn := 4; // File > RawFileName
    else
      ReferencedBySortColumn := HitInfo.Column;
    end;
  end
  else
    ReferencedBySortColumn := HitInfo.Column;

  vstReferencedBy.ClearSelection;
  ApplyReferencedByAlphaSort;
end;

procedure TfrmMain.ApplyReferencedByAlphaSort;

  procedure RestoreOriginalCaption;
  begin
    if ReferencedByOriginalColumnCaption <> '' then
      vstReferencedBy.Header.Columns[ReferencedByOriginalColumnIndex].Text :=
        ReferencedByOriginalColumnCaption;
  end;

  procedure UpdateCaption;
  var
    CaptionSuffix: string;
    CaptionColumn: Byte;
  begin
    case ReferencedBySortColumn of
      0: begin CaptionSuffix := ' [Name]';     CaptionColumn := 0; end;
      1: begin CaptionSuffix := '';            CaptionColumn := 1; end;
      2: begin CaptionSuffix := ' [Prefixed]'; CaptionColumn := 2; end;
      3: begin CaptionSuffix := ' [FormID]';   CaptionColumn := 0; end;
      4: begin CaptionSuffix := ' [Raw]';      CaptionColumn := 2; end;
    else
      CaptionColumn := 0;
      CaptionSuffix := '';
    end;

    ReferencedByOriginalColumnIndex := CaptionColumn;
    ReferencedByOriginalColumnCaption :=
      vstReferencedBy.Header.Columns[CaptionColumn].Text;

    if ReferencedBySortDirectionReversed then
      CaptionSuffix := CaptionSuffix + ' ' + #$25BC
    else
      CaptionSuffix := CaptionSuffix + ' ' + #$25B2;

    vstReferencedBy.Header.Columns[CaptionColumn].Text :=
      ReferencedByOriginalColumnCaption + CaptionSuffix;
  end;

begin
  // Initialize original caption once
  if ReferencedByOriginalColumnCaption = '' then
  begin
    ReferencedBySortColumn := 0;
    ReferencedByOriginalColumnIndex := 0;
    ReferencedByOriginalColumnCaption :=
      vstReferencedBy.Header.Columns[0].Text;
  end;

  RestoreOriginalCaption;

  if ReferencedByFilteredItems.Count = 0 then
    Exit;

  Assert(ReferencedBySortColumn <= 4,
    'ApplyReferencedByAlphaSort: Sort column out of range');

  ReferencedByFilteredItems.Sort(
    TComparer<TRefByListItem>.Construct(
      function(const Item1, Item2: TRefByListItem): Integer
      var
        S1, S2: string;
      begin
        case ReferencedBySortColumn of
          0: begin S1 := Item1.Name;             S2 := Item2.Name; end;
          1: begin S1 := Item1.Signature;        S2 := Item2.Signature; end;
          2: begin S1 := Item1.FileName;         S2 := Item2.FileName; end;
          3: begin S1 := Item1.LoadOrderFormID;  S2 := Item2.LoadOrderFormID; end;
          4: begin S1 := Item1.RawFileName;      S2 := Item2.RawFileName; end;
        else
          S1 := Item1.Name;
          S2 := Item2.Name;
        end;

        Result := CompareText(S1, S2);

        if ReferencedBySortDirectionReversed then
          Result := -Result;
      end
    )
  );

  UpdateCaption;

  vstReferencedBy.ReinitChildren(nil, False);
  vstReferencedBy.Invalidate;
end;

procedure TfrmMain.vstReferencedByDblClick(Sender: TObject);
var
  Selected: TDynMainRecords;
begin
  Selected := GetRefBySelectionAsMainRecords;
  if Length(Selected) > 0 then
    JumpTo(Selected[0], False);
end;

procedure TfrmMain.vstReferencedByKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Nodes      : TDynMainRecords;
  MainRecord : IwbMainRecord;
  s, t       : string;
  i          : integer;
begin
  Nodes := GetRefBySelectionAsMainRecords;

  case Key of
    VK_DELETE: begin
      pmuRefByPopup(nil);
      if mniRefByRemove.Enabled and mniRefByRemove.Visible then
        mniRefByRemove.Click;
    end;
  end;

  if ssCtrl in Shift then begin
    case Key of
      Ord('A'): begin
        Key := 0;
        vstReferencedBy.SelectAll(False);
      end;
      Ord('C'): begin
        Key := 0;
        s := '';
        Nodes := GetRefBySelectionAsMainRecords;
        for i := Low(Nodes) to High(Nodes) do begin
          MainRecord := Nodes[i] as IwbMainRecord;
          t := '';
          if Assigned(MainRecord) then
            if Shift * [ssShift, ssAlt] = [ssAlt] then
              t := MainRecord.Name
            else
              t := MainRecord.LoadOrderFormID.ToString;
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

procedure TfrmMain.vstReferencedByGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
var
  Item: TRefByListItem;
begin
  CellText := '';
  if Integer(Node.Index) >= ReferencedByFilteredItems.Count then
    Exit;

  Item := ReferencedByFilteredItems[Node.Index];
  case Column of
    0: CellText := Item.Name;
    1: CellText := Item.Signature;
    2: CellText := Item.FileName;
    3: CellText := Item.LoadOrderFormID;
    4: CellText := Item.RawFileName;
  end;
end;

procedure TfrmMain.vstReferencedByChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
begin
  if not (csDestroying in ComponentState) then
    UpdateReferencedByTabCaption;
end;

procedure TfrmMain.mniViewAddClick(Sender: TObject);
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
    if not EditWarn then
      Exit;

    LockProcessMessages;
    try
      //    vstView.BeginUpdate;
      try
        var lTemplate: IwbElement := nil;
        if TMenuItem(Sender).Tag >= 0 then begin
          var lTemplates := TargetElement.GetAssignTemplates(TargetIndex);
          var lTemplateIdx := TMenuItem(Sender).Tag;
          if (lTemplateIdx >= Low(lTemplates)) and (lTemplateIdx <= High(lTemplates)) then
            lTemplate := lTemplates[lTemplateIdx];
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

      InvalidateElementsTreeView(NoNodes);
    finally
      UnLockProcessMessages;
    end;
  end;
end;

procedure TfrmMain.mniViewClipboardClick(Sender: TObject);

  procedure SetupCopyMni(aMni: TMenuItem; const aName, aValue: string);
  begin
    if not Assigned(aMni) then
      Exit;
    aMni.Visible := aValue <> '';
    if aMni.Visible then
      aMni.Caption := aName + ' <' + ShortenText(aValue) + '>';
  end;

var
  Element                     : IwbElement;
begin
  Element := GetFocusedViewElementSafely;
  if not Assigned(Element) then
    Exit;

  SetupCopyMni(mniCopyPathToClipboard, 'Copy path', Element.Path);
  SetupCopyMni(mniCopyPathNameToClipboard, 'Copy full path (short names)', Element.PathName);
  SetupCopyMni(mniCopyFullPathToClipboard, 'Copy full path', Element.FullPath);
  SetupCopyMni(mniCopyIndexedPathToClipboard, 'Copy indexed path', Element.IndexedPath[False]);

  var lHasSignature: IwbHasSignature;
  if Supports(Element, IwbHasSignature, lHasSignature) then
    SetupCopyMni(mniCopySignatureToClipboard, 'Copy signature', lHasSignature.Signature)
  else
    mniCopySignatureToClipboard.Visible := False;

  var lName := Element.Name;
  SetupCopyMni(mniCopyNameToClipboard, 'Copy name', lName);

  var lDisplayName := Element.DisplayName[True];
  if lName <> lDisplayName then
    SetupCopyMni(mniCopyDisplayNameToClipboard, 'Copy display name', lDisplayName)
  else
    mniCopyDisplayNameToClipboard.Visible := False;

  var lShortName := Element.ShortName;
  if lName <> lShortName then
    SetupCopyMni(mniCopyShortNameToClipboard, 'Copy short name', lShortName)
  else
    mniCopyShortNameToClipboard.Visible := False;
end;

procedure TfrmMain.mniViewColumnWidthClick(Sender: TObject);
var
  i: Integer;
begin
  UserWasActive := True;

  if mniViewColumnWidthFitAll.Checked then
    i := 1
  else if mniViewColumnWidthFitText.Checked then
    i := 2
  else if mniViewColumnWidthFitSmart.Checked then
    i := 3
  else
    i := 0;
  Settings.WriteInteger('View','ColumnWidth', i);
  Settings.UpdateFile;
  UpdateColumnWidths;
end;

procedure TfrmMain.mniViewCompareReferencedRowClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Records                     : TDynMainRecords;
begin
  NodeDatas := ViewCells(vstViewFocusedNode);
  if not Assigned(NodeDatas) then
    Exit;
  Records := GetUniqueLinksTo(NodeDatas, Length(ActiveRecords));
  JumpTo(TCompareRecordsHistoryEntry.Create(Records), False);
end;

procedure TfrmMain.mniViewCopyToSelectedRecordsClick(Sender: TObject);
type
  TDropTarget = record
    Found              : Boolean;
    Index              : Integer;
    Element            : IwbElement;
    AlignedMemoryIndex : Integer;
    Cell               : TViewNodeData;
  end;
var
  Node             : PVirtualNode;
  NodeDatas        : PViewNodeDatas;
  SourceColumn     : Integer;
  SourceElement    : IwbElement;
  i, j             : Integer;
  TargetColumns    : array of Integer;
  Targets          : array of TDropTarget;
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
        if Assigned(ActiveRecords[i].Element) and Targets[i].Found and (Targets[i].Element <> SourceElement) and
           Targets[i].Element.CanAssign(Targets[i].Index, SourceElement, True) then
          CheckListBox1.AddItem(ActiveRecords[i].Element.Name, Pointer(i));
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
  if not EditWarn then
    Exit;

  for i := Low(TargetColumns) to High(TargetColumns) do begin
    var lTarget := Targets[Pred(TargetColumns[i])];
    if lTarget.Found then
      PerformDrop(lTarget.Element, lTarget.Index, lTarget.AlignedMemoryIndex, lTarget.Cell, SourceElement);
  end;

  InvalidateElementsTreeView(NoNodes);
  ViewFocusedElement := SourceElement;
  EditFocusedViewElement := False;
  PostResetActiveTree;
  vstNav.Invalidate;
end;


procedure TfrmMain.mniViewCopyMultipleToSelectedRecordsClick(Sender: TObject);
var
  lPlan                       : TwbRowCopyPlan;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  MainRecords                 : TDynMainRecords;
  CheckedTargets              : TDynMainRecords;
  SelectedNodes               : TNodeArray;
  AnySelected                 : Boolean;
  i                           : Integer;
  Column                      : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  Column := Pred(vstView.FocusedColumn);
  if (Column < 0) or (Column > High(ActiveRecords)) then
    Exit;

  if not Assigned(ViewTree) then
    Exit;
  lPlan := ViewTree.PlanRowCopy(Column);
  if Length(lPlan.Rows) < 1 then
    Exit;

  SelectedNodes := vstNav.GetSortedSelection(True);
  if Length(SelectedNodes) < 2 then
    Exit;
  for i := Low(SelectedNodes) to High(SelectedNodes) do begin
    NodeData := vstNav.GetNodeData(SelectedNodes[i]);
    if Assigned(NodeData) and Supports(NodeData.Element, IwbMainRecord, MainRecord) then
      MainRecords := MainRecords + [MainRecord];
  end;
  MainRecords := lPlan.Targets(MainRecords);
  if Length(MainRecords) < 1 then begin
    ShowMessage('None of the selected records can receive this copy.');
    Exit;
  end;

  with TfrmFileSelect.Create(Self) do try

    Caption := 'What subrecords do you want to copy?';

    for i := Low(lPlan.Rows) to High(lPlan.Rows) do begin
      CheckListBox1.AddItem(lPlan.Rows[i].Name, nil);
      CheckListBox1.Checked[Pred(CheckListBox1.Items.Count)] := True;
    end;

    if ShowModal <> mrOk then
      Exit;

    AnySelected := False;
    for i := 0 to Pred(CheckListBox1.Items.Count) do begin
      lPlan.Rows[i].Selected := CheckListBox1.Checked[i];
      AnySelected := AnySelected or lPlan.Rows[i].Selected;
    end;
  finally
    Free;
  end;
  if not AnySelected then
    Exit;

  with TfrmFileSelect.Create(Self) do try

    Caption := 'Which records should this value be copied to?';

    for i := Low(MainRecords) to High(MainRecords) do begin
      CheckListBox1.AddItem(MainRecords[i].Name, nil);
      CheckListBox1.Checked[i] := True;
    end;

    if ShowModal <> mrOk then
      Exit;

    for i := Low(MainRecords) to High(MainRecords) do
      if CheckListBox1.Checked[i] then
        CheckedTargets := CheckedTargets + [MainRecords[i]];

    if Length(CheckedTargets) < 1 then
      Exit;
    if not EditWarn then
      Exit;
    CheckedTargets := lPlan.TargetsWithMasters(CheckedTargets,
      function(aFile: IwbFile; aNeeded: TwbFiles): Boolean
      begin
        Result := AskAddMasters(aNeeded, aFile);
      end,
      procedure(aText: string)
      begin
        AddMessage(aText);
      end);
    if Length(CheckedTargets) < 1 then
      Exit;

    LockProcessMessages;
    try
      lPlan.Apply(CheckedTargets,
        function: Boolean
        begin
          Result := EditWarn;
        end);
    finally
      for i := Low(SelectedNodes) to High(SelectedNodes) do
        vstNav.IterateSubtree(SelectedNodes[i], ClearConflict, nil);
      InvalidateElementsTreeView(SelectedNodes);
      PostResetActiveTree;
      vstNav.Invalidate;
      UnLockProcessMessages;
    end;
  finally
    Free;
  end;
end;

procedure TfrmMain.mniNavAddMastersClick(Sender: TObject);
var
  NodeData                    : PNavNodeData;
  _File                       : IwbFile;
  sl                          : TStringList;
  s                           : string;
begin
  UserWasActive := True;

  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if Assigned(NodeData) and Supports(NodeData.Element, IwbFile, _File) then begin
    sl := TStringList.Create;
    try
      if not _File.IsEditable then
        Exit;

      with TfrmModuleSelect.Create(Self) do try
        _File.GetMasters(sl);
        sl.Sorted := True;
        AllModules := xeContext.ModuleList.ModulesByLoadOrder(False).FilteredByFlag(mfValid).FilteredBy(function(a: PwbModuleInfo): Boolean
          begin
            Result := Assigned(a.miFile);
            if Result then begin
              Result := a._File.LoadOrder < _File.LoadOrder;
              if Result then
                Result := sl.IndexOf(a._File.FileName) < 0;
              if Result then
                Result := not ((not xeContext.Settings.AllowESPMasters) and SameText(ExtractFileExt(a._File.FileName), '.esp'));
              if Result then
                Result := not (xeContext.GameDefObj.IsStarfield and a._File.IsBlueprint);
            end;
          end);
        if Length(AllModules) < 1 then
          Exit;
        sl.Clear;
        sl.Sorted := False;
        FilterFlag := mfHasFile;
        SelectFlag := mfTagged;
        AllModules.ExcludeAll(mfTagged);
        AllowCancel;
        Caption := 'Which masters do you want to add?';
        if ShowModal = mrOk then
          sl.AddStrings(SelectedModules.ToStrings);
      finally
        Free;
      end;

      if sl.Count > 0 then begin
        if not EditWarn then
          Exit;

        DoSetActiveRecord(nil);

        if sl.Count = 1 then
          s := 'Add '+sl[0]+' as new master to ' + _File.Name
        else
          s := 'Add '+sl.Count.ToString+' new masters to ' + _File.Name;
        PerformLongAction(s, '', procedure begin
          _File.AddMastersIfMissing(sl);
        end);
      end;
    finally
      sl.Free;
    end;
  end;
end;

function TfrmMain.ScriptCanProcessElement(const aElement: IwbElement): Boolean;
var
  Signature: TwbSignature;
  CheckSignature: boolean;
begin
  Result := False;
  CheckSignature := ScriptProcessSignatures <> '';

  if not Assigned(aElement) then
    Exit;

  if not (aElement.ElementType in ScriptProcessElements) then
    Exit;

  if (aElement.ElementType = etMainRecord) and CheckSignature then
  begin
    Signature := (aElement as IwbMainRecord).Signature;
    if not ContainsStr(ScriptProcessSignatures, Signature) then
      Exit;
  end;

  Result := True;
end;

function TfrmMain.CallScriptForElement(const aName: string; const aElement: IwbElement): Variant;
var
  lKeepDecoded: IwbContainerElementRef;
begin
  if aElement.ElementType = etMainRecord then
    Supports(aElement, IwbContainerElementRef, lKeepDecoded);
  Result := Script.CallFunction(aName, [aElement]);
end;

function TfrmMain.ScriptProcessSingleElement(const aElement: IwbElement; var aCount: Cardinal; const abShowMessages: boolean): Variant;
begin
  if not (aElement.ElementType in ScriptProcessElements) then
    Exit;

  if not abShowMessages then
    wbProgressUnlock;

  try
    Inc(wbHideStartTime);
    try
      Result := CallScriptForElement('Process', aElement);
    finally
      Dec(wbHideStartTime);
    end;
  finally
    if not abShowMessages then
      wbProgressLock;
  end;

  if Result <> 0 then
  begin
    wbProgress(ScriptSelfTerminated + IntToStr(Result));
    Exit;
  end;

  Inc(aCount);
  wbCurrentProgress := 'Processed Records: ' + aCount.ToString;
end;

procedure TfrmMain.ApplyScriptToSelection(const aSelection: TNodeArray; aCount: Cardinal; const abShowMessages: boolean);
var
  Node: PVirtualNode;
begin
  for var i := Low(aSelection) to High(aSelection) do
  begin
    var StartNode := aSelection[i];
    if not Assigned(StartNode) then
      Continue;

    Node := vstNav.GetLast(StartNode);
    if not Assigned(Node) then
      Node := StartNode;

    while Assigned(Node) do
    begin
      var NextNode := vstNav.GetPrevious(Node);
      var NodeData: PNavNodeData := vstNav.GetNodeData(Node);

      if Assigned(NodeData) and Assigned(NodeData.Element) then
        if ScriptCanProcessElement(NodeData.Element) then
            if ScriptProcessSingleElement(NodeData.Element, aCount, abShowMessages) <> 0 then
              Exit;

      if Node = StartNode then
        Node := nil
      else
        Node := NextNode;

      wbTick;
    end;
  end;
end;

procedure TfrmMain.ApplyScriptToSelection(const aSelection: TDynElements; aCount: Cardinal; const abShowMessages: boolean);
begin
  for var i := Low(aSelection) to High(aSelection) do
  begin
    if Assigned(aSelection[i]) then
        if ScriptCanProcessElement(aSelection[i]) then
            if ScriptProcessSingleElement(aSelection[i], aCount, abShowMessages) <> 0 then
              Exit;

    wbTick;
  end;
end;

procedure TfrmMain.ApplyScript(const aScriptFile: string; const aScript: string; aRefByMode: Boolean);
const
  sJustWait                   = 'Applying script. Please wait...';
var
  SelectedNodes               : TNodeArray;
  SelectedElements            : TDynElements;
  Count                       : Cardinal;
  p                           : Integer;
  s                           : string;
  bShowMessages               : Boolean;
  PrevMaxMessageInterval      : UInt64;
begin
  // prevent execution of new scripts if already executing
  if Assigned(Script) then begin
    PostAddMessage('Script is already running');
    Exit;
  end;

  if not xeContext.LoaderDone then begin
    PostAddMessage('Script cannot be applied while the background loader is running');
    Exit;
  end;

  if Trim(aScript) = '' then
    Exit;

  // check for the Silent mode keyword
  bShowMessages := True;
  p := Pos('mode:', LowerCase(aScript));
  if p > 0 then begin
    var e := PosEx(#10, aScript, p);
    if e = 0 then
      e := Succ(Length(aScript));
    bShowMessages := not ContainsText(Copy(aScript, p, e - p), 'Silent');
  end;

  Count := 0;
  ScriptProcessElements := [etMainRecord];
  ScriptProcessSignatures := '';

  ScriptPath := ExtractFilePath(aScriptFile);
  if ScriptPath = '' then
    ScriptPath := xeContext.Settings.ScriptsPath;

  Script := TxeScriptHost.CreateScript(aScriptFile, aScript);
  try
    ScriptRunning := True;
    UserWasActive := True;

    if bShowMessages then
      pgMain.ActivePage := tbsMessages;

    if not aRefByMode then
      SelectedNodes := vstNav.GetSortedSelection(True)
    else
      SelectedElements := GetRefBySelectionAsElements;

    PrevMaxMessageInterval := wbMaxMessageInterval;
    wbMaxMessageInterval := High(Integer);
    if not bShowMessages then
      wbProgressLock;
    try
      s := ChangeFileExt(ExtractFileName(aScriptFile), '');
      if s <> '' then
        s := 'Applying script "'+s+'"'
      else
        s := 'Applying script';
      PerformLongAction(s, '', procedure
      begin
        vstNav.BeginUpdate;
        NavCleanupCollapsedNodeChildren;
        try
          try
            if Script.FunctionExists('Initialize') and not Script.FunctionIsEmpty('Initialize') then begin
              var Result: Variant;
              Inc(wbHideStartTime);
              try
                Result := Script.CallFunction('Initialize', []);
              finally
                Dec(wbHideStartTime);
              end;
              if Result <> 0 then begin
                wbProgress(ScriptSelfTerminated + IntToStr(Result));
                Exit;
              end;
            end;

            // skip selected records iteration if Process() function doesn't exist or is empty
            if Script.FunctionExists('Process') and not Script.FunctionIsEmpty('Process') then
              if not aRefByMode then
                ApplyScriptToSelection(SelectedNodes, Count, bShowMessages)
              else
                ApplyScriptToSelection(SelectedElements, Count, bShowMessages);

            if Script.FunctionExists('Finalize') and not Script.FunctionIsEmpty('Finalize') then begin
              var Result: Variant;
              Inc(wbHideStartTime);
              try
                Result := Script.CallFunction('Finalize', []);
              finally
                Dec(wbHideStartTime);
              end;
              if Result <> 0 then begin
                wbProgress(ScriptSelfTerminated + IntToStr(Result));
                Exit;
              end;
            end;

          except
            on E: Exception do begin
              var LastErrorLocation := Script.GetLastErrorLocation;
              if LastErrorLocation <> '' then
                LastErrorLocation := ' in ' + LastErrorLocation;
              wbProgress('Exception' + LastErrorLocation + ': [' + E.ClassName + '] ' + E.Message, True);
              //raise; crashes, with Access Violation in delphi exception handling code even though it shouldn't...
              Abort;
            end;
          end;

        finally
          NavCleanupCollapsedNodeChildren;
          vstNav.EndUpdate;
        end;
      end);
    finally
      wbMaxMessageInterval := PrevMaxMessageInterval;
      if not bShowMessages then
        wbProgressUnlock;
    end;

    InvalidateElementsTreeView(NoNodes);
    vstNav.Invalidate;
    if pgMain.ActivePage = tbsView then
      CheckViewForChange;
  finally
    Script := nil;
    ScriptPath := '';
    ScriptRunning := False;
  end;
end;

procedure TfrmMain.ApplyReferencedByFilter;
var
  Item: TRefByListItem;
  FilterName, FilterSig, FilterFile: string;
  UseName, UseSig, UseFile: Boolean;
  NameMatch, SigMatch, FileMatch: Boolean;
  UseOrBetweenNameAndSig: Boolean;
begin
  vstReferencedBy.BeginUpdate;
  try
    ReferencedByFilteredItems.Clear;

    FilterName := Trim(LowerCase(edReferencedByFilterName.Text));
    FilterSig  := Trim(LowerCase(edReferencedByFilterSignature.Text));
    FilterFile := Trim(LowerCase(edReferencedByFilterFileName.Text));

    UseName := FilterName <> '';
    UseSig  := FilterSig  <> '';
    UseFile := FilterFile <> '';

    // If no filters at all, show everything
    if not (UseName or UseSig or UseFile) then
    begin
      for Item in ReferencedByAllItems do
        ReferencedByFilteredItems.Add(Item);
    end
    else
    begin
      // Get the operator for Name <-> Signature (0 = AND, 1 = OR)
      UseOrBetweenNameAndSig := (cobReferencedByFilter.ItemIndex = 1);

      for Item in ReferencedByAllItems do
      begin
        NameMatch := not UseName or LowerCase(Item.Name).Contains(FilterName);
        SigMatch  := not UseSig  or LowerCase(Item.Signature).Contains(FilterSig);
        FileMatch := not UseFile or LowerCase(Item.FileName).Contains(FilterFile);

        // Logic: (Name [AND/OR] Signature) AND File
        if FileMatch then
        begin
          if UseOrBetweenNameAndSig then
          begin
            if NameMatch or SigMatch then
              ReferencedByFilteredItems.Add(Item);
          end
          else
          begin
            if NameMatch and SigMatch then
              ReferencedByFilteredItems.Add(Item);
          end;
        end;
      end;
    end;

    vstReferencedBy.RootNodeCount := ReferencedByFilteredItems.Count;
  finally
    vstReferencedBy.EndUpdate;
  end;
  vstReferencedBy.FocusedNode := nil;
  vstReferencedBy.ClearSelection;
  if vstReferencedBy.RootNodeCount > 0 then
    ApplyReferencedByAlphaSort;

  vstReferencedBy.Invalidate;

  UpdateReferencedByTabCaption;
end;

procedure TfrmMain.UpdateReferencedByTabCaption;
begin
    if tbsReferencedBy.TabVisible then
      if pgMain.ActivePage = tbsReferencedBy then
        tbsReferencedBy.Caption := Format('Referenced by (%d / F: %d / S: %d)', [ReferencedByAllItems.Count, vstReferencedBy.RootNodeCount, vstReferencedBy.SelectedCount])
      else
        tbsReferencedBy.Caption := Format('Referenced By (%d)', [vstReferencedBy.Tag]);
end;

procedure TfrmMain.ClearReferencedByListData;
begin
  vstReferencedBy.BeginUpdate;
  try
    ReferencedByFilteredItems.Clear;
    ReferencedByAllItems.Clear;
    vstReferencedBy.Clear;
  finally
    vstReferencedBy.EndUpdate;
  end;
end;

function TfrmMain.ReferencedByNote: string;
begin
  Result := xeContext.NameReferencesStop;
  var lOutside := xeContext.NameReferencesOutside;
  if lOutside <> '' then begin
    if Result <> '' then
      Result := Result + '; ';
    Result := Result + 'NAME references build no entries in ' + lOutside;
  end;
  if Result <> '' then
    Result := 'This list may be incomplete: ' + Result;
end;

function TfrmMain.ShowReferencedByNote: Boolean;
begin
  var lNote := ReferencedByNote;
  Result := lNote <> '';
  if Result and not Assigned(lblReferencedByNote) then begin
    lblReferencedByNote := TLabel.Create(Self);
    lblReferencedByNote.Parent := tbsReferencedBy;
    lblReferencedByNote.Align := alTop;
    lblReferencedByNote.WordWrap := True;
    lblReferencedByNote.ShowAccelChar := False;
  end;
  if Assigned(lblReferencedByNote) then begin
    lblReferencedByNote.Caption := lNote;
    lblReferencedByNote.Visible := Result;
  end;
end;

procedure TfrmMain.BuildHardcodedReferences;
begin
  if not xeContext.GameDefObj.IsMorrowind then
    Exit;
  for var lFile in xeContext.Files do
    if (fsIsHardcoded in lFile.FileStates) and lFile.ReferenceBuildOffered then
      lFile.BuildRef;
end;

procedure TfrmMain.PopulateReferencedByListData(aMaster: IwbMainRecord);
var
  i : Integer;
  Item : TRefByListItem;
begin
  ClearReferencedByListData;
  if not Assigned(aMaster) then
    Exit;
  for i := 0 to Pred(aMaster.ReferencedByCount) do begin
    Item := TRefByListItem.Create;
    Item.Name := aMaster.ReferencedBy[i].Name;
    Item.Signature := aMaster.ReferencedBy[i].Signature;
    Item.FileName := aMaster.ReferencedBy[i]._File.Name;
    Item.LoadOrderFormID := aMaster.ReferencedBy[i].LoadOrderFormID.ToDisplayString(xeContext.SlotLayout);
    Item.RawFileName := aMaster.ReferencedBy[i]._File.FileName;
    Item.Data := Pointer(aMaster.ReferencedBy[i]);
    ReferencedByAllItems.Add(Item);
  end;

end;

procedure TfrmMain.ApplyViewFilter;
var
  Node         : PVirtualNode;
  Unfiltered   : array of PVirtualNode;
  i            : Integer;
begin
  with vstView do begin
    Unfiltered := nil;
    Node := GetFirst;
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

var
  LastHelpClick: TDateTime;

procedure TfrmMain.bnHelpClick(Sender: TObject);
begin
  if Now - LastHelpClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(wbHelpUrl), '', '', SW_SHOWNORMAL);
    LastHelpClick := Now;
  end;
end;

var
  LastVideosClick: TDateTime;

procedure TfrmMain.bnVideosClick(Sender: TObject);
begin
  if Now - LastVideosClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(wbVideosUrl), '', '', SW_SHOWNORMAL);
    LastVideosClick := Now;
  end;
end;

procedure TfrmMain.bnLegendClick(Sender: TObject);
begin
  if Assigned(frmLegend) then
    frmLegend.Visible := bnLegend.Down
  else if bnLegend.Down then begin
    Application.CreateForm(TfrmLegend, frmLegend);
    frmLegend.Show;
  end;
end;

procedure TfrmMain.bnMainMenuMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  p: TPoint;
begin
  if Button = mbLeft then
    with Sender as TSpeedButton do begin
      p.X := 0;
      p.Y := Height;
      p := ClientToScreen(p);
      Down := True;
      pmuMain.Popup(p.X, p.Y);
      Abort;
    end;
end;

var
  LastNexusModsClick: TDateTime;

procedure TfrmMain.bnNexusModsClick(Sender: TObject);
var
  Dummy: Boolean;
begin
  if Now - LastNexusModsClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(xeNexusModsUrl), '', '', SW_SHOWNORMAL);
    LastNexusModsClick := Now;
  end;
  jbhNexusModsCloseBtnClick(Sender, Dummy);
end;

var
  LastGitHubClick: TDateTime;

procedure TfrmMain.bnGitHubClick(Sender: TObject);
var
  Dummy: Boolean;
begin
  if Now - LastGitHubClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(wbGitHubUrl), '', '', SW_SHOWNORMAL);
    LastGitHubClick := Now;
  end;
  jbhGitHubCloseBtnClick(Sender, Dummy);
end;

var
  LastDiscordClick: TDateTime;

procedure TfrmMain.bnDiscordClick(Sender: TObject);
begin
  if Now - LastDiscordClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(wbDiscordUrl), '', '', SW_SHOWNORMAL);
    LastDiscordClick := Now;
  end;
end;

var
  LastPatreonClick: TDateTime;

procedure TfrmMain.bnPatreonClick(Sender: TObject);
begin
  if Now - LastPatreonClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(wbPatreonUrl), '', '', SW_SHOWNORMAL);
    LastPatreonClick := Now;
  end;
  if Assigned(Settings) then begin
    Settings.WriteInteger('Patreon', 'SnoozeCounter', 30);
    Settings.WriteInteger('Patreon', 'SnoozeDate', Trunc(Now));
    Settings.UpdateFile;
  end;
end;

var
  LastKoFiClick: TDateTime;

procedure TfrmMain.bnKoFiClick(Sender: TObject);
begin
  if Now - LastKoFiClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(wbKoFiUrl), '', '', SW_SHOWNORMAL);
    LastKoFiClick := Now;
  end;
  if Assigned(Settings) then begin
    Settings.WriteInteger('KoFi', 'SnoozeCounter', 30);
    Settings.WriteInteger('KoFi', 'SnoozeDate', Trunc(Now));
    Settings.UpdateFile;
  end;
end;

var
  LastPayPalClick: TDateTime;

procedure TfrmMain.bnPayPalClick(Sender: TObject);
begin
  if Now - LastPayPalClick > 1/24/60/60 then begin
    ShellExecute(Handle, 'open', PChar(wbPayPalUrl), '', '', SW_SHOWNORMAL);
    LastPayPalClick := Now;
  end;
end;

procedure TfrmMain.mniNavApplyScriptClick(Sender: TObject);
var
  ScrFile: string;
  Scr: string;
begin
  with TfrmScript.Create(Self) do try
    Path := xeContext.Settings.ScriptsPath;
    LastUsedScript := Settings.ReadString('View', 'LastUsedScript', '');
    chkScriptsSubDir.Checked := Settings.ReadBool('View', 'IncludeScriptsFromSubDir', False);
    if ShowModal <> mrOK then
      Exit;
    Scr := Script;
    ScrFile := ScriptFile;
    Settings.WriteString('View', 'LastUsedScript', LastUsedScript);
    Settings.WriteBool('View', 'IncludeScriptsFromSubDir', chkScriptsSubDir.Checked);
    Settings.UpdateFile;
    CreateActionsForScripts;
  finally
    Free;
  end;
  ApplyScript(ScrFile, Scr, Sender = mniRefByApplyScript);
end;

procedure TfrmMain.CreateActionsForScripts;
const
  HotkeyToken = 'Hotkey: ';
var
  scr, s               : string;
  slScript             : TStringList;
  i                    : integer;
  ShortCut             : TShortCut;
  Action               : TAction;
begin
  if not Assigned(ScriptHotkeys) then
    ScriptHotkeys := TStringList.Create;

  ScriptHotkeys.Clear;
  for i := Pred(ActionList1.ActionCount) downto 0 do
    if ActionList1.Actions[i].Tag > 0 then
      ActionList1.Actions[i].Free;

  if not TDirectory.Exists(xeContext.Settings.ScriptsPath) then
    Exit;

  slScript := TStringList.Create;
  try
    for scr in TDirectory.GetFiles(xeContext.Settings.ScriptsPath, '*.pas', TSearchOption.soAllDirectories) do begin
      slScript.LoadFromFile(scr);
      for i := 0 to Pred(slScript.Count) do begin
        s := Trim(slScript[i]);
        if SameText(Copy(s, 1, Length(HotkeyToken)), HotkeyToken) then begin
          s := Copy(s, Succ(Length(HotkeyToken)), Length(s));
          ShortCut := TextToShortCut(s);
          if (ShortCut <> 0) and (ScriptHotkeys.IndexOfObject(TObject(ShortCut)) = -1) then begin
            Action := TAction.Create(Self);
            Action.ActionList := ActionList1;
            Action.OnExecute := acScriptExecute;
            Action.ShortCut := ShortCut;
            ScriptHotkeys.AddObject(scr, TObject(ShortCut));
            Action.Tag := ScriptHotkeys.Count;
          end;
          Break;
        end;
      end;
    end;
  finally
    FreeAndNil(slScript);
  end;
end;

procedure TfrmMain.mniViewHideNoConflictClick(Sender: TObject);
begin
  mniViewHideNoConflict.Checked := not mniViewHideNoConflict.Checked;
  HideNoConflict := mniViewHideNoConflict.Checked;
  ResetActiveTree;
  Settings.WriteBool('View', 'HodeNoConflict', HideNoConflict);
  Settings.UpdateFile;
end;

procedure TfrmMain.mniViewStickAutoClick(Sender: TObject);
begin
  if not mniViewStickAuto.Checked then
    StickViewNodeLabel := '*'
  else
    StickViewNodeLabel := '';

  Settings.WriteString('View', 'StickViewNodeLabel', StickViewNodeLabel);
  Settings.UpdateFile;
end;

procedure TfrmMain.mniViewStickSelectedClick(Sender: TObject);
begin
  if not mniViewStickSelected.Checked then
    StickViewNodeLabel := GetViewNodePositionLabel(vstViewFocusedNode)
  else
    StickViewNodeLabel := '';

  Settings.WriteString('View', 'StickViewNodeLabel', StickViewNodeLabel);
  Settings.UpdateFile;
end;

procedure TfrmMain.mniViewModGroupsReloadClick(Sender: TObject);
var
  WasModGroupsExist: Boolean;
begin
  var lModGroups := xeContext.ModGroupList;
  with TfrmModGroupSelect.Create(Self) do try
    lModGroups.Reload;
    lModGroups.ByName(False).ShowValidationMessages;
    AllModGroups := lModGroups.ByName(True);
    LoadModGroupsSelection(AllModGroups);
    Caption := 'Reloading ModGroups - Which ModGroups do you want to activate?';
    PresetCategory := 'ActiveModGroups';
    if (Length(AllModGroups) < 1) or (ShowModal = mrOk) then begin
      SaveModGroupsSelection(SelectedModGroups);
      WasModGroupsExist := ModGroupsExist;
      ModGroupsExist := SelectedModGroups.Activate(ConflictView);
      if WasModGroupsExist or ModGroupsExist then begin
        ConflictView.ModGroupsEnabled := ModGroupsExist;
        ResetAllConflict;
        PostResetActiveTree;
        InvalidateElementsTreeView(NoNodes);
      end;
    end;
  finally
    Free;
  end;
end;

procedure TfrmMain.mniViewMoveDownClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not EditWarn then
        Exit;

      LockProcessMessages;
      try
        Element.MoveDown;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        ResetActiveTree;
      finally
        UnLockProcessMessages;
      end;
    end;
  end;
end;

procedure TfrmMain.mniViewMoveUpClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not EditWarn then
        Exit;

      LockProcessMessages;
      try
        Element.MoveUp;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        ResetActiveTree;
      finally
        UnlockProcessMessages;
      end;
    end;
  end;
end;

procedure AfterCopyDisable(const aElement: IwbElement);
var
  MainRecord: IwbMainRecord;
begin
  if Supports(aElement, IwbMainRecord, MainRecord) then
    MainRecord.IsInitiallyDisabled := True;
end;

procedure TfrmMain.mniRefByCompareSelectedClick(Sender: TObject);
var
  MainRecords: TDynMainRecords;
begin
  MainRecords := GetRefBySelectionAsMainRecords;

  if Length(MainRecords) < 2 then
    Exit;

  pgMain.ActivePage := tbsView;
  DoProcessMessages;
  DoSetActiveRecord(MainRecords);
end;

procedure TfrmMain.mniRefByCopyDisabledOverrideIntoClick(Sender: TObject);
var
  Elements                    : TDynElements;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not EditWarn then
    Exit;

  Elements := GetRefBySelectionAsElements;

  CopyInto(
    False,
    False,
    False,
    False,
    False,
    Elements,
    AfterCopyDisable);

  vstNav.Invalidate;
end;

procedure TfrmMain.mniRefByCopyIntoClick(Sender: TObject);
var
  Elements                    : TDynElements;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not EditWarn then
    Exit;

  Elements := GetRefBySelectionAsElements;

  CopyInto(
    Sender = mniRefByCopyAsNewInto,
    False,
    False,
    (Sender = mniRefByDeepCopyOverrideInto) or (Sender = mniRefByDeepCopyOverrideIntoWithOverwriting),
    (Sender = mniRefByCopyOverrideIntoWithOverwriting) or (Sender = mniRefByDeepCopyOverrideIntoWithOverwriting),
    Elements);

  vstNav.Invalidate;
end;

procedure TfrmMain.mniRefByMarkModifiedClick(Sender: TObject);
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
  if not EditWarn then
    Exit;

  UserWasActive := True;

  PerformLongAction('Mark Modified', '', procedure
  var
    MainRecords                 : TDynMainRecords;
    i                           : Integer;
  begin
    MainRecords := GetRefBySelectionAsMainRecords;
    for i := Low(MainRecords) to High(MainRecords) do
      MainRecords[i].MarkModifiedRecursive(AllElementTypes);
    MainRecords := nil;
  end);

  vstNav.Invalidate;
end;

procedure TfrmMain.mniRefByRemoveClick(Sender: TObject);
var
  MainRecords                 : TDynMainRecords;
  MainRecord                  : IwbMainRecord;
  GroupRecord                 : IwbGroupRecord;
  i                           : Integer;
  lActiveRecord               : IwbMainRecord;
  Container                   : IwbContainerElementRef;
  Node                        : PVirtualNode;
  DialogResult                : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not xeContext.LoaderDone then
    Exit;

  MainRecords := GetRefBySelectionAsMainRecords;

  if Length(MainRecords) < 1 then
    Exit;

  for i := Low(MainRecords) to High(MainRecords) do
    if not MainRecords[i].IsRemovable then begin
      ShowMessage(MainRecords[i].Name + ' in "' + MainRecords[i]._File.FileName + '" can not be removed.');
      Exit;
    end;

  if not EditWarn then
    Exit;

  if Length(MainRecords) = 1 then
    DialogResult := MessageDlg('Are you sure you want to permanently remove ' + MainRecords[0].Name + ' from file "' + MainRecords[0]._File.FileName + '"?', mtConfirmation, [mbYes, mbNo], 0)
  else
    DialogResult := MessageDlg('Are you sure you want to permanently remove the '+Length(MainRecords).ToString+' selected records from their containing file(s)?', mtConfirmation, [mbYes, mbNo], 0);

  if DialogResult <> mrYes then
    Exit;

  lActiveRecord := ActiveRecord;

  vstNav.BeginUpdate;
  try
    for i := Low(MainRecords) to High(MainRecords) do begin
      MainRecord := MainRecords[i];
      if Assigned(MainRecord) then begin
        if not Supports(MainRecord.Container, IwbContainerElementRef, Container) then
          Container := nil;

        CheckHistoryRemove(BackHistory, MainRecord);
        CheckHistoryRemove(ForwardHistory, MainRecord);

        if MainRecord.Equals(lActiveRecord) then
          lActiveRecord := nil;

        GroupRecord := MainRecord.ChildGroup;

        if not (toAutoFreeOnCollapse in vstNav.TreeOptions.AutoOptions) then begin
          Node := FindNodeForElement(MainRecord);
          if Assigned(Node) then
            vstNav.DeleteNode(Node);
          if Assigned(GroupRecord) then begin
            Node := FindNodeForElement(GroupRecord);
            if Assigned(Node) then
              vstNav.DeleteNode(Node);
          end;
        end;

        MainRecord.Remove;
        if Assigned(GroupRecord) then
          GroupRecord.Remove;
        MainRecord := nil;
      end;
    end;

    NavUpdate(True);

  finally
    vstNav.EndUpdate;
  end;

  MainRecords := nil;

  ActiveRecord := nil;
  DoSetActiveRecord(lActiveRecord);

  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mmoMessagesDblClick(Sender: TObject);
var
  i: Integer;
  s: string;
  Key: Word;
begin
  s := Trim(mmoMessages.SelText);
  if Length(s) < 8 then
    Exit;

  i := Pos('[', s);
  if i > 1 then
    Delete(s, 1, Pred(i));

  i := Pos(']', s);
  if i > 0 then
    Delete(s, Succ(i), High(Integer));

  if (s[1] = '[') and (s[Length(s)] = ']') then
    s := Copy(s, 2, Length(s) - 2);
  if Length(s) < 8 then
    Exit;
  if s[5] = ':' then
    s := Copy(s, 6, High(Integer));
  if Length(s) <> 8 then
    Exit;
  if GetKeyState(VK_CONTROL) >= 0 then
    Exit;
  edFormIDSearch.Text := s;
  Key := VK_RETURN;
  edFormIDSearchKeyDown(edFormIDSearch, Key, []);
end;

procedure TfrmMain.mniMessagesClearClick(Sender: TObject);
begin
  mmoMessages.Clear;
end;

procedure TfrmMain.mniMessagesSaveSelectedClick(Sender: TObject);
var
  s: string;
begin
  s := Trim(mmoMessages.SelText);
  if s = '' then
    Exit;

  with TStringList.Create do try
    Text := s;
    with TSaveDialog.Create(nil) do try
      Title := 'Save selected text';
      Filter := 'Text files (*.txt)|*.txt';
      DefaultExt := 'txt';
      Options := Options + [ofOverwritePrompt];
      InitialDir := wbProgramPath;
      if Execute then
        SaveToFile(FileName);
    finally
      Free;
    end;
  finally
    Free;
  end;
end;

procedure TfrmMain.mniModGroupsAbleClick(Sender: TObject);
var
  WasModGroupsEnabled: Boolean;
begin
  (Sender as TMenuItem).Checked := True;
  WasModGroupsEnabled := ConflictView.ModGroupsEnabled;
  ConflictView.ModGroupsEnabled := ModGroupsExist and mniModGroupsEnabled.Checked;
  if WasModGroupsEnabled <> ConflictView.ModGroupsEnabled then begin
    ResetAllConflict;
    PostResetActiveTree;
    InvalidateElementsTreeView(NoNodes);
  end;
end;

procedure TfrmMain.mniModGroupsClick(Sender: TObject);
begin
  mniModGroupsEnabled.Visible := ModGroupsExist;
  mniModGroupsDisabled.Visible := ModGroupsExist;
  mniModGroupsEnabled.Checked := ConflictView.ModGroupsEnabled and ModGroupsExist;
  mniModGroupsDisabled.Checked := not mniModGroupsEnabled.Checked;
end;

procedure TfrmMain.mniMasterAndLeafsClick(Sender: TObject);
begin
  (Sender as TMenuItem).Checked := True;
  if ConflictView.OnlyMasterAndLeafs <> mniMasterAndLeafsEnabled.Checked then begin
    ConflictView.OnlyMasterAndLeafs := mniMasterAndLeafsEnabled.Checked;
    ResetAllConflict;
    PostResetActiveTree;
    InvalidateElementsTreeView(NoNodes);
  end;
end;

procedure TfrmMain.mniNavAddClick(Sender: TObject);
var
  FocusedNode                 : PVirtualNode;
  NodeData                    : PNavNodeData;
  Container                   : IwbContainerElementRef;
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
  CountToAdd                  : Integer;
  BeSilent                    : Boolean;
  s                           : string;
begin
  if Sender = mniNavAdd then Exit;

  FocusedNode := vstNav.FocusedNode;
  NodeData := vstNav.GetNodeData(FocusedNode);
  if Assigned(NodeData) and Supports(NodeData.Element, IwbContainerElementRef, Container) then begin
    BeSilent := False;
    CountToAdd := 1;

    if (Supports(NodeData.Element, IwbGroupRecord) and (GetKeyState(VK_SHIFT) < 0)) then
      if InputQuery('Add multiple', 'How many:', s) then try
        CountToAdd := StrToInt(s);
        BeSilent := True;
      except
        on E: Exception do
          Application.HandleException(E);
      end
      else
        Exit;

    for var i := 1 to CountToAdd do
      Element := Container.Add(StringReplace((Sender as TMenuItem).Caption, '&', '', [rfReplaceAll]), BeSilent);

    if Assigned(Element) then begin
      NavFocusedElement := Element;
      NavUpdate(True);
      if Supports(Element, IwbMainRecord, MainRecord) then
        DoSetActiveRecord(MainRecord)
      else
        DoSetActiveRecord(nil);
    end;
  end;
end;

function StrContaines(const aStr, aSubStr: string) : Boolean;
begin
  Result := (Pos(AnsiUpperCase(aSubStr), AnsiUpperCase(aStr)) > 0);
end;

procedure TfrmMain.mniNavBanditFixClick(Sender: TObject);
var
  i, j              : Integer;
  MMMESM            : Integer;
  CSNPC             : IwbMainRecord;
  CSNPCBoss         : IwbMainRecord;
  CSNPCBandit       : IwbMainRecord;
  CSNPCBanditBoss   : IwbMainRecord;
  CSNPCID           : string;
  CSNPCBossID       : string;
  CSNPCBanditID     : string;
  CSNPCBanditBossID : string;
  Group             : IwbContainerElementRef;
  MainRecord        : IwbMainRecord;
  MainRecordRef     : IwbContainerElementRef;
  s                 : string;
begin
  MMMESM := -1;
  for i := Low(Files) to High(Files) do
    if SameText(Files[i].FileName, 'Mart''s Monster Mod.esm') then begin
      MMMESM := i;
      Break
    end;
  if MMMESM < 1 then
    raise Exception.Create('Can''t find Mart''s Monster Mod.esm');

  if Supports(Files[MMMESM].GroupBySignature['SCPT'], IwbContainerElementRef, Group) then
    for j := 0 to Pred(Group.ElementCount) do
      if Supports(Group.Elements[j], IwbMainRecord, MainRecord) then
        if SameText(MainRecord.EditorID,'CSNPC') then
          CSNPC := MainRecord
        else if SameText(MainRecord.EditorID,'CSNPCBoss') then
          CSNPCBoss := MainRecord
        else if SameText(MainRecord.EditorID,'CSNPCBandit') then
          CSNPCBandit := MainRecord
        else if SameText(MainRecord.EditorID,'CSNPCBanditBoss') then
          CSNPCBanditBoss := MainRecord;

  if not Assigned(CSNPC) then
    raise Exception.Create('Can''t find CSNPC script');
  if not Assigned(CSNPC) then
    raise Exception.Create('Can''t find CSNPCBoss script');
  if not Assigned(CSNPC) then
    raise Exception.Create('Can''t find CSNPCBandit script');
  if not Assigned(CSNPC) then
    raise Exception.Create('Can''t find CSNPCBanditBoss script');

  CSNPCID           := CSNPC.LoadOrderFormID.ToString;
  CSNPCBossID       := CSNPCBoss.LoadOrderFormID.ToString;
  CSNPCBanditID     := CSNPCBandit.LoadOrderFormID.ToString;
  CSNPCBanditBossID := CSNPCBanditBoss.LoadOrderFormID.ToString;

  for i := MMMESM to High(Files) do
    if (i = MMMESM) or Files[i].HasMaster('Mart''s Monster Mod.esm') then
      if Supports(Files[i].GroupBySignature['NPC_'], IwbContainerElementRef, Group) then
        for j := 0 to Pred(Group.ElementCount) do
          if Supports(Group.Elements[j], IwbMainRecord, MainRecord) then
            if not StrContaines(MainRecord.EditorID, 'Adven') and
               (
                 StrContaines(MainRecord.EditorID, 'Bandit') or
                 StrContaines(MainRecord.EditorID, 'Maraud') or
                 StrContaines(MainRecord.EditorID, 'Raider')
               ) then begin
              MainRecordRef := MainRecord as IwbContainerElementRef;

              s := Trim(MainRecordRef.ElementEditValues['SCRI']);
              if s = '' then
                if StrContaines(MainRecord.EditorID, 'Boss') then
                  s := CSNPCBanditBossID
                else
                  s := CSNPCBanditID
              else if s = CSNPCID then
                s := CSNPCBanditID
              else if s = CSNPCBossID then
                s := CSNPCBanditBossID
              else
                Continue;

              MainRecordRef.ElementEditValues['SCRI'] := s;
            end;
end;

procedure TfrmMain.mniNavBatchChangeReferencingRecordsClick(Sender: TObject);
var
  _File      : IwbFile;
  NodeData   : PNavNodeData;
  CSV        : TStringList;
  lPlan      : TwbReferenceReplacementPlan;
  NewMasters : TStringList;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
  if not (gcFormIDInRecordHeader in xeContext.GameDefObj.Capabilities) then begin
    ShowMessage('Batch Change Referencing Records reads FormIDs from a file, and Morrowind records have none. To redirect links use Change Referencing Records; to rename a named record, use Change NAME.');
    Exit;
  end;

  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if not Assigned(NodeData) then
    Exit;
  if not Supports(NodeData.Element, IwbFile, _File) then
    Exit;
  if not _File.IsEditable then
    Exit;

  with odCSV do begin
    FileName := '';
    InitialDir := xeContext.Settings.DataPath;
    if not Execute then
      Exit;
  end;

  CSV := TStringList.Create;
  try
    CSV.LoadFromFile(odCSV.FileName);
    lPlan := _File.PlanReferenceReplacement(CSV,
      procedure(aMessage: string)
      begin
        AddMessage(aMessage);
      end);
  finally
    CSV.Free;
  end;

  if Length(lPlan.Entries) > 0 then
    if not EditWarn then
      Exit;

  NewMasters := TStringList.Create;
  try
    for var lMaster in lPlan.NewMasters do
      NewMasters.AddObject(lMaster.FileName, Pointer(lMaster));

    if AddRequiredMasters(NewMasters, _File) then
      for var lEntry in lPlan.Entries do begin
        ShowChangeReferencedBy(lEntry.OldRecord.LoadOrderFormID, lEntry.NewRecord.LoadOrderFormID, lEntry.Update, True);
        _File.SetOwnRecordFormID(lEntry.OldRecord.LoadOrderFormID, lEntry.NewRecord.LoadOrderFormID,
          procedure(aMessage: string)
          begin
            AddMessage(aMessage);
          end);
      end;
  finally
    NewMasters.Free;
  end;
end;

procedure TfrmMain.mniNavBuildReachableClick(Sender: TObject);
begin
  if xeContext.GameDefObj.IsMorrowind then begin
    PostAddMessage('Build Reachable Info does not work for Morrowind.');
    Exit;
  end;
  PerformLongAction('Building reachable information', '', procedure
  var
    i       : Integer;
    _File   : IwbFile;
    Modules : TwbModuleInfos;
  begin
    Modules := xeContext.ModuleList.ModulesByLoadOrder(False).FilteredByFlag(mfHasFile);
    for i := Low(Modules) to High(Modules) do begin
      _File := Modules[i]._File;
      if _File.ReferenceBuildOffered then begin
        wbCurrentAction := 'Building reference information for ' + _File.Name;
        wbProgress(wbCurrentAction);
        DoProcessMessages;
        _File.BuildRef;
      end;
    end;
    BuildHardcodedReferences;
    for i := Low(Modules) to High(Modules) do begin
      _File := Modules[i]._File;
      _File.ResetReachable;
    end;
    for i := Low(Modules) to High(Modules) do begin
      _File := Modules[i]._File;
      wbCurrentAction := 'Building reachable information for ' + _File.Name;
      wbProgress(wbCurrentAction);
      DoProcessMessages;
      _File.BuildReachable;
    end;
    ReachableBuild := True;
  end, True);
end;

procedure TfrmMain.mniNavBuildRefClick(Sender: TObject);
begin
  with TfrmModuleSelect.Create(nil) do try
    Caption := 'Build reference information for:';

    AllModules := xeContext.ModuleList.ModulesByLoadOrder(False).FilteredByFlag(mfValid).FilteredBy(function(a: PwbModuleInfo): Boolean
      begin
        Result := Assigned(a.miFile);
        if Result then
          Result := a._File.ReferenceBuildOffered;
      end);

    if Length(AllModules) < 1 then begin
      BuildHardcodedReferences;
      ShowMessage('There are no files without reference information');
      Exit;
    end;

    FilterFlag := mfHasFile;
    SelectFlag := mfTagged;
    AllModules.ExcludeAll(mfTagged);
    AllowCancel;

    if ShowModal <> mrOK then
      Exit;

    if Length(SelectedModules) < 1 then
      Exit;

    PerformLongAction('Building reference information', '', procedure
    var
      i: Integer;
      _File                       : IwbFile;
    begin
      for i := Low(SelectedModules) to High(SelectedModules) do begin
        _File := SelectedModules[i]._File;
        wbCurrentAction := 'Building reference information for ' + _File.Name;
        wbProgress(wbCurrentAction);
        DoProcessMessages;
        _File.BuildRef;
      end;
      BuildHardcodedReferences;
    end, True);

  finally
    Free;
  end;
end;

procedure TfrmMain.mniNavCellChild(Sender: TObject);
var
  SelectedNodes               : TNodeArray;
  CellNodes                   : TNodeArray;
  Node                        : PVirtualNode;
  NodeData                    : PNavNodeData;
  MainRecords                 : array of IwbMainRecord;
  MainRecord                  : IwbMainRecord;
  i, j ,k                     : Integer;
  FoundIt                     : Boolean;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not xeContext.LoaderDone then
    Exit;

  SelectedNodes := vstNav.GetSortedSelection(True);
  if Length(SelectedNodes) < 1 then
    Exit;

  CellNodes := nil;
  k := 0;
  SetLength(MainRecords, Length(SelectedNodes));
  for i := Low(SelectedNodes) to High(SelectedNodes) do begin
    Node := SelectedNodes[i];
    NodeData := vstNav.GetNodeData(Node);
    if not Assigned(NodeData) then
      Continue;
    if not Supports(NodeData.Element, IwbMainRecord, MainRecords[k]) then
      Continue;
    if (MainRecords[k].Signature <> 'REFR') then
      Continue;

    Inc(k);

    if Node = vstNav.RootNode then
      Continue;
    Node := Node.Parent;
    if Node = vstNav.RootNode then
      Continue;
    Node := Node.Parent;
    if Node = vstNav.RootNode then
      Continue;
    NodeData := vstNav.GetNodeData(Node);
    if not Assigned(NodeData) then
      Continue;
    if not Supports(NodeData.Element, IwbMainRecord, MainRecord) then
      Continue;
    if MainRecord.Signature <> 'CELL' then
      Continue;

    FoundIt := False;
    for j := Low(CellNodes) to High(CellNodes) do
      if CellNodes[j] = Node then begin
        FoundIt := True;
        Break;
      end;
    if FoundIt then
      Continue;
    SetLength(CellNodes, Succ(Length(CellNodes)));
    CellNodes[High(CellNodes)] := Node;
  end;
  SetLength(MainRecords, k);

  for i := Low(MainRecords) to High(MainRecords) do
    if not MainRecords[i].IsEditable then begin
      ShowMessage(MainRecords[i].Name + ' in "' + MainRecords[i]._File.FileName + '" is not editable.');
      Exit;
    end;

  if not EditWarn then
    Exit;

  for i := Low(MainRecords) to High(MainRecords) do begin
    MainRecord := MainRecords[i];
    if Sender = mniNavCellChildTemp then
      MainRecord.IsPersistent := False
    else if Sender = mniNavCellChildPers then
      MainRecord.IsPersistent := True
    else if Sender = mniNavCellChildNotVWD then
      MainRecord.IsVisibleWhenDistant := False
    else if Sender = mniNavCellChildVWD then
      MainRecord.IsVisibleWhenDistant := True;
  end;

  vstNav.ClearSelection;
  vstNav.BeginUpdate;
  try
    InvalidateElementsTreeView(SelectedNodes);
    SelectedNodes := nil;
    for i := Low(CellNodes) to High(CellNodes) do begin
      vstNav.Expanded[CellNodes[i]] := False;
      vstNav.FullExpand(CellNodes[i]);
    end;
    for i := Low(MainRecords) to High(MainRecords) do begin
      Node := FindNodeForElement(MainRecords[i]);
      if not Assigned(Node) then
        Continue;
      vstNav.FocusedNode := Node;
      vstNav.Selected[Node] := True;
    end;
    SelectedNodes := vstNav.GetSortedSelection(True);
    if Length(SelectedNodes) < 1 then
      Exit;
    vstNav.FocusedNode := SelectedNodes[0];
  finally
    vstNav.EndUpdate;
  end;
end;

function TfrmMain.ChangeNameGates(out aRecord: IwbMainRecord): Boolean;
var
  lNodeData : PNavNodeData;
begin
  aRecord := nil;
  Result := False;
  if CloseDeferred or not xeContext.GameDefObj.IsMorrowind or xeContext.Settings.TranslationMode or
     not xeContext.Settings.EditAllowed or not xeContext.LoaderDone then
    Exit;
  if vstNav.SelectedCount <> 1 then
    Exit;
  var lNodes := vstNav.GetSortedSelection(True);
  if Length(lNodes) <> 1 then
    Exit;
  lNodeData := vstNav.GetNodeData(lNodes[0]);
  if not Assigned(lNodeData) or not Supports(lNodeData.Element, IwbMainRecord, aRecord) or not aRecord.IsEditable then begin
    aRecord := nil;
    Exit;
  end;
  Result := True;
end;

function TfrmMain.ChangeNameMoved(const aRecord: IwbMainRecord; const aFile: IwbFile; const aIdentity: string): string;
var
  lIdentity : string;
  lText     : string;
begin
  Result := '';
  if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode then
    Exit('editing is no longer allowed');
  if not xeContext.LoaderDone then
    Exit('the editor is not ready');
  if CloseDeferred then
    Exit('the editor is closing');
  if not Assigned(aRecord.Container) or not Assigned(aRecord._File) or not aRecord._File.Equals(aFile) then
    Exit('the record has been removed');
  if not aRecord.IsEditable then
    Exit('the record can no longer be edited');
  if (aRecord.NameChangeRefusal(lIdentity, False, lText) <> ncrNone) or (lIdentity <> aIdentity) then
    Exit('the record''s identity has changed');
end;

procedure TfrmMain.ChangeNameRefresh(const aPlan: TwbNameChangePlan; aPage: TTabSheet);
var
  lAffected : TDynMainRecords;
  lCount    : Integer;
  lParents  : TList<PVirtualNode>;
  lNode     : PVirtualNode;
  lNodeData : PNavNodeData;
  lRecord   : IwbMainRecord;

  procedure Note(const aRecord: IwbMainRecord);
  begin
    if Assigned(aRecord) then begin
      lAffected[lCount] := aRecord;
      Inc(lCount);
    end;
  end;

  function IsAffected(const aRecord: IwbMainRecord): Boolean;
  begin
    Result := False;
    if not Assigned(aRecord) then
      Exit;
    var lLow := 0;
    var lHigh := High(lAffected);
    while lLow <= lHigh do begin
      var lMiddle := (lLow + lHigh) shr 1;
      var lOrder := CmpPtr(lAffected[lMiddle].ElementID, aRecord.ElementID);
      if lOrder < 0 then
        lLow := Succ(lMiddle)
      else if lOrder > 0 then
        lHigh := Pred(lMiddle)
      else
        Exit(True);
    end;
  end;

begin
  var lPage := aPage;
  SetLength(lAffected, 1 + Length(aPlan.Renames) + Length(aPlan.Left) + Length(aPlan.Fields) + Length(aPlan.Values));
  lCount := 0;
  Note(aPlan.Rec);
  for var lRename in aPlan.Renames do
    Note(lRename.Rec);
  for var lLeft in aPlan.Left do
    Note(lLeft.Rec);
  for var lField in aPlan.Fields do
    Note(lField.Rec);
  for var lValue in aPlan.Values do
    Note(lValue.Rec);
  SetLength(lAffected, lCount);
  TArray.Sort<IwbMainRecord>(lAffected, TComparer<IwbMainRecord>.Construct(
    function(const aLeft, aRight: IwbMainRecord): Integer
    begin
      Result := CmpPtr(aLeft.ElementID, aRight.ElementID);
    end));

  NavUpdate(True);
  lParents := TList<PVirtualNode>.Create;
  vstNav.BeginUpdate;
  try
    lNode := vstNav.GetFirstInitialized;
    while Assigned(lNode) do begin
      lNodeData := vstNav.GetNodeData(lNode);
      if Assigned(lNodeData) and Supports(lNodeData.Element, IwbMainRecord, lRecord) and IsAffected(lRecord) then begin
        lNodeData.ConflictAll := caUnknown;
        lNodeData.ConflictThis := ctUnknown;
        vstNav.InvalidateNode(lNode);
        if not lParents.Contains(vstNav.NodeParent[lNode]) then
          lParents.Add(vstNav.NodeParent[lNode]);
      end;
      lNode := vstNav.GetNextInitialized(lNode);
    end;
    for var lParent in lParents do
      vstNav.Sort(lParent, vstNav.Header.SortColumn, vstNav.Header.SortDirection, False);
  finally
    vstNav.EndUpdate;
    lParents.Free;
  end;
  if Assigned(vstNav.FocusedNode) and not IsPinned then begin
    ApplyPathColor;
    lblPath.Text := NavPathText(vstNav.FocusedNode);
    lblPath.Visible := True;
  end;

  var lLastChange := vstNavLastChangeNode;
  vstNavLastChangeNode := vstNav.FocusedNode;
  try
    var lShown := Assigned(ActiveRecord) and IsAffected(ActiveRecord);
    for var lOne in ActiveRecords do
      if Supports(lOne.Element, IwbMainRecord, lRecord) and IsAffected(lRecord) then
        lShown := True;
    if lShown then begin
      ResetActiveTree;
      if ComparingSiblings then
        for var i := Low(ActiveRecords) to High(ActiveRecords) do
          if (Succ(i) < vstView.Header.Columns.Count) and Supports(ActiveRecords[i].Element, IwbMainRecord, lRecord) and
             Assigned(lRecord._File) then begin
            vstView.Header.Columns[Succ(i)].Text := lRecord.EditorID + ' [' + lRecord._File.FileName + ']';
            vstView.Header.Columns[Succ(i)].Hint := vstView.Header.Columns[Succ(i)].Text;
          end;
    end;
    if Assigned(ActiveRecord) and xeContext.LoaderDone then begin
      ActiveMaster := ActiveRecord.MasterOrSelf;
      vstReferencedBy.BeginUpdate;
      try
        vstReferencedBy.Tag := ActiveMaster.ReferencedByCount;
        PopulateReferencedByListData(ActiveMaster);
        ApplyReferencedByFilter;
        var lNoted := ShowReferencedByNote;
        tbsReferencedBy.TabVisible := (vstReferencedBy.Tag > 0) or lNoted;
      finally
        vstReferencedBy.EndUpdate;
      end;
    end;
    if Assigned(lPage) and lPage.TabVisible then
      pgMain.ActivePage := lPage
    else
      pgMain.ActivePage := tbsView;
  finally
    vstNavLastChangeNode := lLastChange;
  end;
  UpdateReferencedByTabCaption;
end;

procedure TfrmMain.mniNavChangeNameClick(Sender: TObject);
var
  lRecord   : IwbMainRecord;
  lFile     : IwbFile;
  lIdentity : string;
  lText     : string;
  lNew      : string;
  lPlan     : TwbNameChangePlan;
  lAffected : Boolean;
  lPage     : TTabSheet;

  function Moved: Boolean;
  begin
    if CloseDeferred then
      Exit(True);
    var lWhy := ChangeNameMoved(lRecord, lFile, lIdentity);
    Result := lWhy <> '';
    if Result then
      ShowMessage('Change NAME ends: ' + lWhy + '. This command has written no record.');
  end;

  function Plan: Boolean;
  begin
    Result := False;
    var lFailed := '';
    LockProcessMessages;
    try
      try
{$IFDEF XE_TEST_CONTROL_POINTS}
        if Assigned(TestHost) and Assigned(TestHost.TestChangeNamePlanHook) then begin
          var lHook := TestHost.TestChangeNamePlanHook;
          TestHost.TestChangeNamePlanHook := nil;
          lHook();
        end;
{$ENDIF}
        lFile.PlanNameChange(lRecord, lNew, True, lPlan);
        Result := True;
      except
        on E: Exception do begin
          lFailed := E.Message;
          if lFailed = '' then
            lFailed := E.ClassName;
        end;
      end;
    finally
      UnLockProcessMessages;
    end;
    DoProcessMessages;
    if CloseDeferred then
      Exit(False);
    if not Result then
      ShowMessage('Change NAME could not be planned: ' + lFailed);
  end;

  procedure ShowRefusal;
  begin
    var lWhat := lPlan.RefusalText;
    if Assigned(lPlan.RefusedRecord) then
      lWhat := lWhat + #13#10#13#10'Record: ' + lPlan.RefusedRecord.Name;
    if Assigned(lPlan.RefusedFile) then
      lWhat := lWhat + #13#10'File: ' + lPlan.RefusedFile.FileName;
    ShowMessage('Change NAME is refused: ' + lWhat);
  end;

  function BuildAndReplan: Boolean;
  begin
    Result := False;
    var lFiles := xeContext.NameReferencesIncomplete;
    if Length(lFiles) = 0 then begin
      ShowRefusal;
      Exit;
    end;
    if MessageDlg(lPlan.RefusalText + #13#10#13#10'Build reference information for these files and plan again?',
         mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;
    if Moved then
      Exit;
    lAffected := True;
    var lStopped := '';
    try
      PerformLongAction('Building reference information', '', procedure
      begin
        for var lOne in lFiles do begin
          DoProcessMessages;
          if CloseDeferred then
            Break;
          if not lOne.ReferenceBuildOffered then
            Continue;
          wbCurrentAction := 'Building reference information for ' + lOne.Name;
          wbProgress(wbCurrentAction);
          if CloseDeferred then
            Break;
          lOne.BuildRef;
        end;
      end, True);
    except
      on E: EAbort do
        lStopped := 'it was canceled';
      on E: Exception do begin
        lStopped := E.Message;
        if lStopped = '' then
          lStopped := E.ClassName;
      end;
    end;
    for var lOne in lFiles do
      if lOne.ReferencesComplete then
        AddMessage('Change NAME: reference information for ' + lOne.FileName + ' is complete')
      else
        AddMessage('Change NAME: reference information for ' + lOne.FileName + ' is not complete');
    DoProcessMessages;
    if CloseDeferred then
      Exit;
    if lStopped <> '' then begin
      ShowMessage('Building reference information stopped: ' + lStopped + '. Reference information may have changed; ' +
        'this command has written no record.');
      Exit;
    end;
    if Moved then
      Exit;
    if not Plan then
      Exit;
    if Moved then
      Exit;
    if lPlan.Refusal <> ncrNone then begin
      ShowRefusal;
      Exit;
    end;
    Result := True;
  end;

begin
  if ChangeNameActive then
    Exit;
  ChangeNameActive := True;
  lAffected := False;
  lPage := nil;
  try
    if tmrPendingSetActive.Enabled then
      tmrPendingSetActiveTimer(tmrPendingSetActive);
    lPage := pgMain.ActivePage;
    if not ChangeNameGates(lRecord) then
      Exit;
    lFile := lRecord._File;
    if lRecord.NameChangeRefusal(lIdentity, True, lText) <> ncrNone then begin
      ShowMessage(lText);
      Exit;
    end;
    if not EditWarn then
      Exit;
    if Moved then
      Exit;
    lNew := lIdentity;
    if not InputQuery('Change NAME', 'New NAME for ' + lIdentity.Replace('&', '&&') + ':', lNew) then
      Exit;
    if lNew = lIdentity then
      Exit;
    if Moved then
      Exit;
    if not Plan then
      Exit;
    if Moved then
      Exit;
    if lPlan.Refusal = ncrReferencesNotBuilt then begin
      if not BuildAndReplan then
        Exit;
    end else if lPlan.Refusal <> ncrNone then begin
      ShowRefusal;
      Exit;
    end;

    var lLabels := TxeChangeNameLabels.Capture(lPlan);
    var lRaised, lEnded: string;
    var lOutcome := TfrmChangeName.Execute(Self, @lPlan, lLabels,
      function: string
      begin
        Result := ChangeNameMoved(lRecord, lFile, lIdentity);
      end,
      function: Boolean
      begin
        LockProcessMessages;
        try
{$IFDEF XE_TEST_CONTROL_POINTS}
          if Assigned(TestHost) and Assigned(TestHost.TestChangeNameApplyHook) then
            TestHost.TestChangeNameApplyHook();
{$ENDIF}
          lAffected := True;
          Result := lFile.ApplyNameChange(lPlan);
        finally
          UnLockProcessMessages;
        end;
      end, lRaised, lEnded);
    if lEnded <> '' then begin
      if not CloseDeferred then
        ShowMessage('Change NAME ends: ' + lEnded + '. This command has written no record.');
      Exit;
    end;
    if lOutcome = cnoNotApplied then
      Exit;
    lAffected := True;
    AddMessage(string.Join(CRLF, xeChangeNameOutcomeLines(lPlan, lLabels, lOutcome, lRaised)));
    if lOutcome = cnoFailed then
      AddMessage('!!! Errors have occured. It is highly recommended to exit without saving as partial changes might have occured !!!');
  finally
    try
      if lAffected then
        ChangeNameRefresh(lPlan, lPage);
    finally
      ChangeNameActive := False;
    end;
  end;
end;

const
  cNoFormIDToChange = 'Morrowind records have no FormID to change: they are keyed by their name, index, grid or reference number. To rename a named record, use Change NAME.';

procedure TfrmMain.mniNavChangeFormIDClick(Sender: TObject);
var
  s                           : string;
  j                           : Integer;
  NewFormID                   : TwbFormID;
  OldFormID                   : TwbFormID;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  lUpdate                     : TwbReferenceUpdate;
  Nodes                       : TNodeArray;
  OldFileID                   : TwbFileID;
  AnyErrors                   : Boolean;
  Master                      : IwbMainRecord;
  _File                       : IwbFile;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
  if not (gcFormIDInRecordHeader in xeContext.GameDefObj.Capabilities) then begin
    ShowMessage(cNoFormIDToChange);
    Exit;
  end;

  AnyErrors := False;
  _File := nil;
  NewFormID := TwbFormID.Null;
  Nodes := vstNav.GetSortedSelection(True);

  // renumber to destination file if several records were selected or Shift is pressed
  if (Length(Nodes) > 1) or (GetKeyState(VK_SHIFT) < 0) then begin
    NodeData := vstNav.GetNodeData(Nodes[0]);
    if not Assigned(NodeData) then
      Exit;
    if not Assigned(NodeData.Element) then
      Exit;

    if not EditWarn then
      Exit;

    with TfrmModuleSelect.Create(Self) do try
      Caption := 'Select a single target file';

      _File := NodeData.Element._File;

      AllModules := Copy(PwbModuleInfo(_File.ModuleInfo).miMasters);
      SetLength(AllModules, Succ(Length(AllModules)));
      AllModules[High(AllModules)] := _File.ModuleInfo;

      FilterFlag := mfHasFile;
      SelectFlag := mfTagged;
      AllModules.ExcludeAll(mfTagged);
      for var lModule in AllModules do
        if lModule = _PreviousChangeFormIDTarget then
          Include(lModule.miFlags, mfTagged);
      MaxSelect := 1;
      AllowCancel;

      if ShowModal <> mrOK then
        Exit;
      Assert(Length(SelectedModules)=1);
      _PreviousChangeFormIDTarget := SelectedModules[0];
      _File := SelectedModules[0]^._File;
    finally
      Free;
    end;

    if _File.IsUpdate then begin
      ShowMessage('"'+_File.Name+'" is an update module and can''t own any records.');
      Exit;
    end;
  end;

  var lYesToAll := False;
  for j := Low(Nodes) to High(Nodes) do begin
    NodeData := vstNav.GetNodeData(Nodes[j]);
    if not Assigned(NodeData) then
      Continue;
    if not Assigned(NodeData.Element) then
      Continue;
    if not Supports(NodeData.Element, IwbMainRecord, MainRecord) then
      Continue;
    if not MainRecord.IsEditable then
      Continue;

    OldFormID := MainRecord.LoadOrderFormID;
    if not Assigned(_File) then begin

      s := OldFormID.ToString;
      if InputQuery('New FormID', 'Please enter the new FormID in hex. e.g. 0404CC43. The FormID needs to be a load order corrected form ID.', s) then begin

        if s = '' then begin
          var lNextObjectID := MainRecord._File.NextObjectID;
          s := MainRecord._File.FileFormIDtoLoadOrderFormID(MainRecord._File.NewFormID, True).ToString;
          if not InputQuery('New FormID generated', 'Please verify the newly generated FormID. The FormID needs to be a load order corrected form ID.', s) then begin
            MainRecord._File.NextObjectID := lNextObjectID;
            Exit;
          end;
        end;
        NewFormID := TwbFormID.FromStr(s);
        NewFormID.CheckAssignable(xeContext.SlotLayout);
      end else
        Exit;

    end else begin

      OldFileID := OldFormID.FileID[xeContext.SlotLayout];
      if OldFileID = _File.LoadOrderFileID then
        Continue;
      NewFormID := _File.FileFormIDtoLoadOrderFormID(_File.NewFormID, True);

    end;

    if NewFormID = OldFormID then
      Continue;

    pgMain.ActivePage := tbsMessages;

    AddMessage('Changing FormID ['+OldFormID.ToDisplayString(xeContext.SlotLayout)+'] in file "'+MainRecord._File.FileName+'" to ['+NewFormID.ToDisplayString(xeContext.SlotLayout)+']');

    MainRecord._File.RequireMasterFor(NewFormID,
      function(aMaster: IwbFile): Boolean
      begin
        Result := AddRequiredMaster(aMaster, MainRecord._File);
      end);

    Master := MainRecord.MasterOrSelf;
    lUpdate := Master.PlanReferenceUpdate;

    AddMessage('Record is referenced by '+IntToStr(Length(lUpdate.Items))+' other record(s)');
    try
      if MainRecord.ChangeFormID(NewFormID,
        function: Boolean
        begin
          Result := lYesToAll;
          if not Result then
            case MessageDlg('Record '+MainRecord.Name+' has later overrides, update them too?', mtConfirmation, [mbYesToAll, mbYes, mbNo], 0) of
              mrYes:
                Result := True;
              mrYesToAll: begin
                Result := True;
                lYesToAll := True;
              end;
            end;
        end,
        procedure(aMessage: string)
        begin
          AddMessage(aMessage);
        end) > 0 then
        AnyErrors := True;

      NodeData.ConflictAll := caUnknown;
      NodeData.ConflictThis := ctUnknown;
      NodeData.Flags := [];
      vstNav.InvalidateNode(vstNav.FocusedNode);

      if Length(lUpdate.Items) > 0 then
        ShowChangeReferencedBy(OldFormID, NewFormID, lUpdate, Assigned(_File) );
    except
      on E: Exception do begin
        AddMessage('Error: ' + E.Message);
        AnyErrors := True;
      end;
    end;
  end;
  if AnyErrors then begin
    pgMain.ActivePage := tbsMessages;
    AddMessage('!!! Errors have occured. It is highly recommended to exit without saving as partial changes might have occured !!!');
  end;
end;

procedure TfrmMain.mniViewEditClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
  EditValue                   : string;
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
      lRow[c] := NodeDatas[c].Element;
    var lPath := vstView.Path(vstViewFocusedNode, 0, '\');
    var lMaster := ActiveMaster;
    Element := lRow[lColumn];
    if Assigned(Element) then begin
      if not EditWarn then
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
      else if Element._File.IsLocalized and Assigned(Element.ValueDef) and (Element.ValueDef.DefType = dtLString) then begin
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
          Settings := Self.Settings;

          if Assigned(lMaster) then
            Caption := lMaster.Name + '\' + Caption;

          for var lIndex := Low(lRow) to High(lRow) do begin
            var lNodeElement := lRow[lIndex];
            if Assigned(lNodeElement) then
              AddElement(lNodeElement, lColumn = lIndex, lNodeElement.IsEditable and TranslationAllows(lNodeElement));
          end;

          ShowModal;
        finally
          Free;
        end;

        lColumnCell.UpdateRefs;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        PostResetActiveTree;
        InvalidateElementsTreeView(NoNodes);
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
      InvalidateElementsTreeView(NoNodes);
    end;
  end;
end;

procedure TfrmMain.mniViewSetToDefaultClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not EditWarn then
        Exit;

      Element.SetToDefault;
      ActiveRecords[Pred(vstView.FocusedColumn)].UpdateRefs;
      ViewFocusedElement := Element;
      EditFocusedViewElement := False;
      Element := nil;
      PostResetActiveTree;
      InvalidateElementsTreeView(NoNodes);
    end;
  end;
end;

procedure TfrmMain.mniViewHeaderCopyLoadOrderFormIDClick(Sender: TObject);
var
  Column                      : TColumnIndex;
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
begin
  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  Element := ActiveRecords[Column].Element;
  if not Supports(Element, IwbMainRecord, MainRecord) then
    Exit;
  Clipboard.AsText := IntToHex64(Cardinal(MainRecord.LoadOrderFormID), 8);
end;

procedure TfrmMain.mniViewHeaderClipboardClick(Sender: TObject);
  procedure SetupCopyMni(aMni: TMenuItem; const aName, aValue: string);
  begin
    if not Assigned(aMni) then
      Exit;
    aMni.Visible := aValue <> '';
    if aMni.Visible then
      aMni.Caption := aName + ' <' + ShortenText(aValue) + '>';
  end;

var
  Column     : TColumnIndex;
  MainRecord : IwbMainRecord;
begin
  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  if not Supports(ActiveRecords[Column].Element, IwbMainRecord, MainRecord) then
    Exit;

  SetupCopyMni(mniViewHeaderCopyModuleName, 'Copy &module name', MainRecord._File.FileName);
  SetupCopyMni(mniViewHeaderCopyLoadOrderFormID, 'Copy LoadOrder Form&ID', IntToHex64(Cardinal(MainRecord.LoadOrderFormID), 8));
  SetupCopyMni(mniViewHeaderCopyName, 'Copy &name', MainRecord.Name);

end;

procedure TfrmMain.mniViewHeaderCopyIntoClick(Sender: TObject);
var
  Column                      : TColumnIndex;
  MainRecord                  : IwbMainRecord;
  Master                      : IwbMainRecord;
  AsNew                       : Boolean;
  AsWrapper                   : Boolean;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not EditWarn then
    Exit;

  AsNew := Sender = mniViewHeaderCopyAsNewRecord;
  AsWrapper := Sender = mniViewHeaderCopyAsWrapper;

  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  if not Supports(ActiveRecords[Column].Element, IwbMainRecord, MainRecord) then
    Exit;
  if not MainRecord.CanCopy then
    Exit;

  Master := MainRecord.MasterOrSelf;

  CopyInto(
    AsNew,
    AsWrapper,
    False,
    (Sender = mniViewHeaderDeepCopyAsOverride) or (Sender = mniViewHeaderDeepCopyAsOverrideWithOverwriting),
    (Sender = mniViewHeaderCopyAsOverrideWithOverwriting) or (Sender = mniViewHeaderDeepCopyAsOverrideWithOverwriting),
    [MainRecord]
  );

  Master.ResetConflict;
  PostResetActiveTree;
  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mniViewHeaderCopyModuleNameClick(Sender: TObject);
var
  Column                      : TColumnIndex;
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
begin
  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  Element := ActiveRecords[Column].Element;
  if not Supports(Element, IwbMainRecord, MainRecord) then
    Exit;
  Clipboard.AsText := MainRecord._File.FileName;
end;

procedure TfrmMain.mniViewHeaderCopyNameClick(Sender: TObject);
var
  Column                      : TColumnIndex;
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
begin
  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  Element := ActiveRecords[Column].Element;
  if not Supports(Element, IwbMainRecord, MainRecord) then
    Exit;
  Clipboard.AsText := MainRecord.Name;
end;

procedure TfrmMain.mniViewHeaderHiddenClick(Sender: TObject);
var
  Column                      : TColumnIndex;
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
begin
  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  Element := ActiveRecords[Column].Element;
  if not Supports(Element, IwbMainRecord, MainRecord) then
    Exit;
  if mniViewHeaderHidden.Checked then
    ConflictView.Hidden.Hide(MainRecord)
  else
    ConflictView.Hidden.Show(MainRecord);
  PostResetActiveTree;
  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mniViewHeaderJumpToClick(Sender: TObject);
var
  Column                      : TColumnIndex;
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
begin
  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  Element := ActiveRecords[Column].Element;
  if not Supports(Element, IwbMainRecord, MainRecord) then
    Exit;
  JumpTo(MainRecord, True);
end;

procedure TfrmMain.mniViewHeaderRemoveClick(Sender: TObject);
var
  Column                      : TColumnIndex;
  Node                        : PVirtualNode;
  Element                     : IwbElement;
  DialogResult                : Integer;
  MainRecord                  : IwbMainRecord;
  GroupRecord                 : IwbGroupRecord;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  Element := ActiveRecords[Column].Element;
  if not Supports(Element, IwbMainRecord, MainRecord) then
    Exit;
  if not MainRecord.IsRemovable then
    Exit;

  if not EditWarn then
    Exit;

  DialogResult := MessageDlg('Are you sure you want to permanently remove ' + Element.Name + ' from file "' + Element._File.FileName + '"?', mtConfirmation, [mbYes, mbNo], 0);

  if DialogResult <> mrYes then
    Exit;

  var lNewMainRecord := ActiveRecord;
  if Element.Equals(lNewMainRecord) then
    for var lActiveIdx := Low(ActiveRecords) to High(ActiveRecords) do
      if     Supports(ActiveRecords[lActiveIdx].Element, IwbMainRecord, lNewMainRecord)
         and not Element.Equals(lNewMainRecord)
      then
        Break;
  if Element.Equals(lNewMainRecord) then
    lNewMainRecord := nil;

  vstNav.BeginUpdate;
  try
    CheckHistoryRemove(BackHistory, MainRecord);
    CheckHistoryRemove(ForwardHistory, MainRecord);

    GroupRecord := MainRecord.ChildGroup;

    if not (toAutoFreeOnCollapse in vstNav.TreeOptions.AutoOptions) then begin
      Node := FindNodeForElement(MainRecord);
      if Assigned(Node) then
        vstNav.DeleteNode(Node);
      if Assigned(GroupRecord) then begin
        Node := FindNodeForElement(GroupRecord);
        if Assigned(Node) then
          vstNav.DeleteNode(Node);
      end;
    end;

    Element.Remove;
    if Assigned(GroupRecord) then
      GroupRecord.Remove;

    NavUpdate(True);
  finally
    vstNav.EndUpdate;
  end;

  MainRecord := nil;
  DoSetActiveRecord(nil);
  Element := nil;
  InvalidateElementsTreeView(NoNodes);

  if Assigned(lNewMainRecord) then
    JumpTo(lNewMainRecord, True)
  else begin
    DoSetActiveRecord(nil, True);
    vstView.Refresh;
  end;
end;

procedure TfrmMain.mniNavGenerateLODClick(Sender: TObject);

  function IndexOf(Items: TStrings; const Item: string): integer;
  begin
    Result := Max(Items.IndexOf(item), 0);
  end;

  function ImageFormatToStr(aFormat: TImageFormat): string;
  begin
    case aFormat of
      ifR8G8B8: Result := '888';
      ifA8R8G8B8: Result := '8888';
      ifR5G6B5: Result := '565';
      ifDXT1: Result := 'DXT1';
      ifDXT3: Result := 'DXT3';
      ifDXT5: Result := 'DXT5';
      ifATI1n: Result := 'BC4';
      ifATI2n: Result := 'BC5';
    else
      Result := 'DXT5';
    end;
  end;

  function StrToImageFormat(const aName: string): TImageFormat;
  begin
    if aName = '888' then Result := ifR8G8B8 else
    if aName = '8888' then Result := ifA8R8G8B8 else
    if aName = '565' then Result := ifR5G6B5 else
    if aName = 'DXT1' then Result := ifDXT1 else
    if aName = 'DXT3' then Result := ifDXT3 else
    if aName = 'DXT5' then Result := ifDXT5 else
    if aName = 'BC4' then Result := ifATI1n else
    if aName = 'BC5' then Result := ifATI2n else
    Result := ifDXT5;
  end;

var
  Selection   : TNodeArray;
  i, j        : Integer;
  NodeData    : PNavNodeData;
  _File       : IwbFile;
  Group       : IwbContainerElementRef;
  MainRecord  : IwbMainRecord;
  Worldspaces : TDynMainRecords;
  lodTypes    : TLODTypes;
  Section     : string;
begin
  var lGameDef := xeContext.GameDefObj;
  if lGameDef.IsFallout76 or lGameDef.IsStarfield then begin
    Application.MessageBox('LOD generation not supported.', 'Warning', MB_ICONINFORMATION + MB_OK);
    Exit;
  end;
  
  // called from menu, xEdit mode, worldspaces from selection
  if Assigned(Sender) then begin
    Selection := vstNav.GetSortedSelection(True);
    if Length(Selection) < 1 then
      Exit;

    Worldspaces := nil;
    for i := Low(Selection) to High(Selection) do begin
      NodeData := vstNav.GetNodeData(Selection[i]);
      if Supports(NodeData.Element, IwbFile, _File) then begin
        if Supports(_File.GroupBySignature['WRLD'], IwbContainerElementRef, Group) then begin
          for j := 0 to Pred(Group.ElementCount) do
            if Supports(Group.Elements[j], IwbMainRecord, MainRecord) then begin
              // TES5LODGen works only for worldspaces with lodsettings file
              if (lGameDef.IsSkyrim or lGameDef.IsFallout3 or lGameDef.IsFallout4 or lGameDef.IsStarfield) and not xeContext.ContainerHandler.ResourceExists(wbLODSettingsFileName(lGameDef, MainRecord.EditorID)) then
                Continue;
              if Mainrecord.Signature = 'WRLD' then begin
                // do not list worldspace if Use LOD Data flag of parent world is set - FO4 has a orphaned LOD data for Diamond City
                if Mainrecord.ElementExists['Parent\WNAM'] and (Mainrecord.ElementNativeValues['Parent\PNAM\Flags'] and $2 = $2) then
                  Continue;
                SetLength(Worldspaces, Succ(Length(Worldspaces)));
                Worldspaces[High(Worldspaces)] := MainRecord;
              end;
            end;
        end;
      end;
    end;
  end

  // called manually, LODGen mode, worldspaces from all loaded plugins
  else begin
    Worldspaces := nil;
    for i := Low(Files) to High(Files) do begin
      _File := Files[i];
      if Supports(_File.GroupBySignature['WRLD'], IwbContainerElementRef, Group) then begin
        for j := 0 to Pred(Group.ElementCount) do
          if Supports(Group.Elements[j], IwbMainRecord, MainRecord) then begin
            if Mainrecord.Signature = 'WRLD' then begin
              // TES5LODGen works only for worldspaces with lodsettings file
              if (lGameDef.IsSkyrim or lGameDef.IsFallout3 or lGameDef.IsFallout4 or lGameDef.IsStarfield) and not xeContext.ContainerHandler.ResourceExists(wbLODSettingsFileName(lGameDef, MainRecord.EditorID)) then
                Continue;
              // do not list worldspace if Use LOD Data flag of parent world is set - FO4 has a orphaned LOD data for Diamond City
              if Mainrecord.ElementExists['Parent\WNAM'] and (Mainrecord.ElementNativeValues['Parent\PNAM\Flags'] and $2 = $2) then
                Continue;
              SetLength(Worldspaces, Succ(Length(Worldspaces)));
              Worldspaces[High(Worldspaces)] := MainRecord;
            end;
          end;
      end;
    end;
  end;

  if Length(WorldSpaces) > 1 then begin
    wbMergeSortPtr(@WorldSpaces[0], Length(WorldSpaces), CompareElementsFormIDAndLoadOrder);

    j := 0;
    for i := Succ(Low(WorldSpaces)) to High(WorldSpaces) do begin
      if WorldSpaces[j].LoadOrderFormID <> WorldSpaces[i].LoadOrderFormID then
        Inc(j);
      if j <> i then
        WorldSpaces[j] := WorldSpaces[i];
    end;
    SetLength(WorldSpaces, Succ(j));
  end;

  if Length(Worldspaces) = 0 then
    Exit;

  // TES4LODGen
  if lGameDef.GameMode = gmTES4 then begin
    with TfrmFileSelect.Create(Self) do try
      Width := 450;
      for i := Low(WorldSpaces) to High(WorldSpaces) do
        CheckListBox1.AddItem(WorldSpaces[i].Name, TObject(Pointer(WorldSpaces[i])));
      CheckListBox1.Sorted := True;
      Caption := 'Select Worldspaces';
      if ShowModal <> mrOK then
        Exit;

      wbStartTime := Now;
      pnlClient.Enabled := False;
      UpdatePnlCancelVisible;
      try
        for i := 0 to Pred(CheckListBox1.Count) do
          if CheckListBox1.Checked[i] then
            wbGenerateLODTES4(IwbMainRecord(Pointer(CheckListBox1.Items.Objects[i])), Settings)
      finally
        pnlClient.Enabled := True;
        UpdatePnlCancelVisible;
        Self.Caption := Application.Title
      end;
    finally
      Free;
    end;
  end;

  // xLODGen
  if lGameDef.IsSkyrim or lGameDef.IsFallout3 or lGameDef.IsFallout4 or lGameDef.IsStarfield then begin
    with TfrmLODGen.Create(Self) do try
      j := -1;
      for i := Low(WorldSpaces) to High(WorldSpaces) do begin
        clbWorldspace.AddItem(WorldSpaces[i].Name, TObject(Pointer(WorldSpaces[i])));
        // default selected worldspace at the top
        if (WorldSpaces[i].LoadOrderFormID.ToCardinal = $0000003C) or ((lGameDef.GameMode = gmFNV) and (WorldSpaces[i].LoadOrderFormID.ToCardinal = $000DA726)) then
          j := i;
      end;

      if j >= 0 then begin
        clbWorldspace.Items.Move(j, 0);
        clbWorldspace.Checked[0] := True;
      end;

      // if only a single worldspace available - check it
      if clbWorldspace.Items.Count = 1 then
        clbWorldspace.Checked[0] := True;

      Section := xeContext.GameDefObj.AppName + ' LOD Options';

      // FO4 settings
      if lGameDef.IsFallout4 or lGameDef.IsStarfield then begin
        iDefaultAtlasWidth := 4096;
        iDefaultAtlasHeight := 4096;
        fDefaultUVRange := 1.1;
        iDefaultAtlasDiffuseFormat := ifDXT5; //DXT5 generally seems better with tree LOD
        iDefaultAtlasNormalFormat := ifATI2n;
      end;

      if Assigned(Sender) and (lGameDef.GameMode in [gmSSE, gmTES5VR, gmEnderalSE]) then begin
        cbObjectsLOD.Checked := False;
        cbObjectsLOD.Enabled := False;
        Application.MessageBox(
          PChar('Objects LOD generation for ' + lGameDef.Identity.GameName2 + ' is possible only in xLODGen mode either ' +
          'by renaming executable to ' + lGameDef.AppName + 'LODGen.exe or running with -lodgen command line parameter.'),
          'Warning',
          MB_ICONINFORMATION + MB_OK
        );
      end else
        cbObjectsLOD.Checked := Settings.ReadBool(Section, 'ObjectsLOD', True);

      cbBuildAtlas.Checked := Settings.ReadBool(Section, 'BuildAtlas', True);
      cmbAtlasWidth.ItemIndex := IndexOf(cmbAtlasWidth.Items, Settings.ReadString(Section, 'AtlasWidth', IntToStr(iDefaultAtlasWidth)));
      cmbAtlasHeight.ItemIndex := IndexOf(cmbAtlasHeight.Items, Settings.ReadString(Section, 'AtlasHeight', IntToStr(iDefaultAtlasHeight)));
      cmbAtlasTextureSize.ItemIndex := IndexOf(cmbAtlasTextureSize.Items, Settings.ReadString(Section, 'AtlasTextureSize', '512'));
      cmbAtlasTextureUVRange.ItemIndex := IndexOf(cmbAtlasTextureUVRange.Items, Settings.ReadString(Section, 'AtlasTextureUVRange', FloatToStrF(fDefaultUVRange, ffFixed, 99, 1)));
      cmbCompDiffuse.ItemIndex := IndexOf(cmbCompDiffuse.Items, ImageFormatToStr(TImageFormat(Settings.ReadInteger(Section, 'AtlasDiffuseFormat', Integer(iDefaultAtlasDiffuseFormat)))));
      cmbCompDiffuseChange(nil);
      cmbCompNormal.ItemIndex := IndexOf(cmbCompNormal.Items, ImageFormatToStr(TImageFormat(Settings.ReadInteger(Section, 'AtlasNormalFormat', Integer(iDefaultAtlasNormalFormat)))));
      cmbCompSpecular.ItemIndex := IndexOf(cmbCompSpecular.Items, ImageFormatToStr(TImageFormat(Settings.ReadInteger(Section, 'AtlasSpecularFormat', Integer(iDefaultAtlasSpecularFormat)))));
      cmbDefaultAlphaThreshold.ItemIndex := IndexOf(cmbDefaultAlphaThreshold.Items, Settings.ReadString(Section, 'DefaultAlphaThreshold', IntToStr(iDefaultAlphaThreshold)));
      cbNoTangents.Checked := Settings.ReadBool(Section, 'ObjectsNoTangents', False);
      cbNoVertexColors.Checked := Settings.ReadBool(Section, 'ObjectsNoVertexColors', False);
      cbUseAlphaThreshold.Checked := Settings.ReadBool(Section, 'ObjectsUseAlphaThreshold', False);
      cbUseBacklightPower.Checked := Settings.ReadBool(Section, 'ObjectsUseBacklightPower', False);
      cbChunk.Checked := Settings.ReadBool(Section, 'Chunk', False);
      cmbLODLevel.ItemIndex := IndexOf(cmbLODLevel.Items, Settings.ReadString(Section, 'LODLevel', ''));
      edLODX.Text := Settings.ReadString(Section, 'LODX', '');
      edLODY.Text := Settings.ReadString(Section, 'LODY', '');
      edLODX2.Text := Settings.ReadString(Section, 'LODX2', '');
      edLODY2.Text := Settings.ReadString(Section, 'LODY2', '');
      cbTreesLOD.Checked := Settings.ReadBool(Section, 'TreesLOD', True);
      cbTrees3D.Checked := Settings.ReadBool(Section, 'Trees3D', False {wbGameMode in [gmSSE]});
      cmbTreesLODBrightness.ItemIndex := IndexOf(cmbTreesLODBrightness.Items, Settings.ReadString(Section, 'TreesBrightness', '0'));
      if lGameDef.IsFallout4 or lGameDef.IsStarfield then begin
        cbTreesLOD.Checked := False;
        cbTreesLOD.Enabled := False;
        cbUseAlphaThreshold.Visible := True;
        cbUseBacklightPower.Visible := True;
      end else
      // hidden option to split trees lod atlases when Shift is pressed
      if GetKeyState(VK_SHIFT) < 0 then begin
        _Files := @Files;
        btnSplitTreesLOD.Visible := True;
      end;

      if ShowModal <> mrOk then
        Exit;

      Settings.WriteBool(Section, 'ObjectsLOD', cbObjectsLOD.Checked);
      Settings.WriteBool(Section, 'BuildAtlas', cbBuildAtlas.Checked);
      Settings.WriteString(Section, 'AtlasWidth', cmbAtlasWidth.Text);
      Settings.WriteString(Section, 'AtlasHeight', cmbAtlasHeight.Text);
      Settings.WriteString(Section, 'AtlasTextureSize', cmbAtlasTextureSize.Text);
      Settings.WriteString(Section, 'AtlasTextureUVRange', cmbAtlasTextureUVRange.Text);
      Settings.WriteInteger(Section, 'AtlasDiffuseFormat', Integer(StrToImageFormat(cmbCompDiffuse.Text)));
      Settings.WriteInteger(Section, 'AtlasNormalFormat', Integer(StrToImageFormat(cmbCompNormal.Text)));
      Settings.WriteInteger(Section, 'AtlasSpecularFormat', Integer(StrToImageFormat(cmbCompSpecular.Text)));
      Settings.WriteString(Section, 'DefaultAlphaThreshold', cmbDefaultAlphaThreshold.Text);
      Settings.WriteBool(Section, 'ObjectsNoTangents', cbNoTangents.Checked);
      Settings.WriteBool(Section, 'ObjectsNoVertexColors', cbNoVertexColors.Checked);
      Settings.WriteBool(Section, 'ObjectsUseAlphaThreshold', cbUseAlphaThreshold.Checked);
      Settings.WriteBool(Section, 'ObjectsUseBacklightPower', cbUseBacklightPower.Checked);
      Settings.WriteBool(Section, 'Chunk', cbChunk.Checked);
      Settings.WriteString(Section, 'LODLevel', cmbLODLevel.Text);
      Settings.WriteString(Section, 'LODX', edLODX.Text);
      Settings.WriteString(Section, 'LODY', edLODY.Text);
      // Fallouts can have only a single atlas, so no options here
      if lGameDef.IsFallout3 then begin
        Settings.WriteBool(Section, 'BuildAtlas', True);
        Settings.WriteString(Section, 'AtlasTextureSize', '1024');
        Settings.WriteString(Section, 'AtlasTextureUVRange', '10000');
        Settings.WriteBool(Section, 'ObjectsNoTangents', False);
        Settings.WriteBool(Section, 'ObjectsNoVertexColors', True);
        // area settings are for FO3/FNV only
        Settings.WriteString(Section, 'LODX2', edLODX2.Text);
        Settings.WriteString(Section, 'LODY2', edLODY2.Text);
      end;
      Settings.WriteBool(Section, 'TreesLOD', cbTreesLOD.Checked);
      Settings.WriteBool(Section, 'Trees3D', cbTreesLOD.Checked and cbTrees3D.Checked);
      Settings.WriteString(Section, 'TreesBrightness', cmbTreesLODBrightness.Text);
      Settings.UpdateFile;

      lodTypes := [];
      if cbObjectsLOD.Checked then lodTypes := lodTypes + [lodObjects];
      if cbTreesLOD.Checked then lodTypes := lodTypes + [lodTrees];

      pgMain.ActivePage := tbsMessages;
      wbStartTime := Now;
      pnlClient.Enabled := False;
      UpdatePnlCancelVisible;
      try
        for i := 0 to Pred(clbWorldspace.Count) do
          if clbWorldspace.Checked[i] then
            if lGameDef.IsSkyrim or lGameDef.IsFallout3 then
              wbGenerateLODTES5(IwbMainRecord(Pointer(clbWorldspace.Items.Objects[i])), lodTypes, Files, Settings)
            else if lGameDef.IsFallout4 or lGameDef.IsStarfield then
              wbGenerateLODFO4(IwbMainRecord(Pointer(clbWorldspace.Items.Objects[i])), Files, Settings);
      finally
        pnlClient.Enabled := True;
        UpdatePnlCancelVisible;
        Self.Caption := Application.Title
      end;
    finally
      Free;
    end;
  end;

end;

procedure TfrmMain.mniNavRaceLVLIsClick(Sender: TObject);
var
  LVLIs       : TStringList;
  i, j, k, l  : Integer;
  Group       : IwbContainerElementRef;
  MainRecord  : IwbMainRecord;
  MainRecord2 : IwbMainRecord;
  Container   : IwbContainerElementRef;
  Container2  : IwbContainerElementRef;
  Race        : string;
  FormIDs     : array of record
                           FormID    : TwbFormID;
                           LoadOrder : Integer;
                         end;
begin
  LVLIs := TStringList.Create;
  LVLIs.Sorted := True;
  LVLIs.Duplicates := dupIgnore;

  FormIDs := nil;
  for i := Low(Files) to High(Files) do
    if Supports(Files[i].GroupBySignature['LVLI'], IwbContainerElementRef, Group) then
      for j := 0 to Pred(Group.ElementCount) do
        if Supports(Group.Elements[j], IwbMainRecord, MainRecord) then
          if MainRecord.IsMaster and (MainRecord.EditorID <> '') then begin
            SetLength(FormIDs, Succ(Length(FormIDs)));
            with FormIDs[High(FormIDs)] do begin
              FormID := MainRecord.LoadOrderFormID;
              LoadOrder := MainRecord._File.LoadOrder;
            end;
            LVLIs.AddObject(MainRecord.EditorID, Pointer(High(FormIDs)));
          end;

  for i := Low(Files) to High(Files) do
    if Supports(Files[i].GroupBySignature['NPC_'], IwbContainerElementRef, Group) then
      for j := 0 to Pred(Group.ElementCount) do
        if Supports(Group.Elements[j], IwbMainRecord, MainRecord) then begin

          Race := '';
          if Supports(MainRecord.RecordBySignature['RNAM'], IwbContainerElementRef, Container) then
            if Supports(Container.LinksTo, IwbMainRecord, MainRecord2) then
              Race := MainRecord2.EditorID;

          if Race = '' then
            Continue;

          if Supports(MainRecord.ElementByName['Items'], IwbContainerElementRef, Container) then
            for k := 0 to Pred(Container.ElementCount) do
              if Supports(Container.Elements[k], IwbContainerElementRef, Container2) then
                if Container2.ElementCount = 2 then begin
                  if Supports(Container2.Elements[0].LinksTo, IwbMainRecord, MainRecord2) then begin
                    if MainRecord2.Signature = 'LVLI' then
                      if LVLIs.Find(MainRecord2.EditorID+Race, l) then begin
                        with FormIDs[Cardinal(LVLIs.Objects[l])] do
                          if LoadOrder <= Files[i].LoadOrder then try
                            Container2.Elements[0].EditValue := FormID.ToString
                          except
                            on E: Exception do
                              PostAddMessage('Error updating Item '+MainRecord2.Name+' for '+MainRecord.Name+': '+ E.Message);
                        end;
                      end;
                  end;
                end;
        end;
end;

procedure TfrmMain.mniNavRemoveClick(Sender: TObject);
var
  NodeData                    : PNavNodeData;
  Element                     : IwbElement;
  DialogResult                : Integer;
  MainRecord                  : IwbMainRecord;
  GroupRecord                 : IwbGroupRecord;
  Selection                   : TNodeArray;
  i                           : Integer;
  ContainsChilds              : Boolean;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

  Selection := RemovableSelection(@ContainsChilds);

  if Length(Selection) < 1 then
    Exit;

  if not EditWarn then
    Exit;

  if Length(Selection) = 1 then begin
    NodeData := vstNav.GetNodeData(Selection[0]);
    Element := NodeData.Element;
    if ContainsChilds then
      DialogResult := MessageDlg('Are you sure you want to permanently remove ' + Element.Name + ' and all other records it contains?', mtWarning, [mbYes, mbNo], 0)
    else
      DialogResult := MessageDlg('Are you sure you want to permanently remove ' + Element.Name + '?', mtConfirmation, [mbYes, mbNo], 0);
  end
  else begin
    if ContainsChilds then
      DialogResult := MessageDlg('Are you sure you want to permanently remove the ' + IntToStr(Length(Selection)) + ' removable selected records and all other records they contain?', mtWarning, [mbYes, mbNo], 0)
    else
      DialogResult := MessageDlg('Are you sure you want to permanently remove the ' + IntToStr(Length(Selection)) + ' removable selected records?', mtConfirmation, [mbYes, mbNo], 0);
  end;

  if DialogResult <> mrYes then
    Exit;

  vstNav.BeginUpdate;
  try
    for i := Low(Selection) to High(Selection) do begin
      NodeData := vstNav.GetNodeData(Selection[i]);
      Element := NodeData.Element;

      GroupRecord := nil;
      if Supports(Element, IwbMainRecord, MainRecord) then begin
        CheckHistoryRemove(BackHistory, MainRecord);
        CheckHistoryRemove(ForwardHistory, MainRecord);
        GroupRecord := MainRecord.ChildGroup;
      end;

      DoSetActiveRecord(nil);
      Element.Remove;
      if Assigned(GroupRecord) then
        GroupRecord.Remove;
      if not (toAutoFreeOnCollapse in vstNav.TreeOptions.AutoOptions) then
        vstNav.DeleteNode(Selection[i]);
    end;
    NavUpdate(True);
  finally
    vstNav.EndUpdate;
  end;

  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mniNavSetVWDAutoClick(Sender: TObject);
const
  sJustWait                   = 'Setting VWD for all REFR with VWD Mesh. Please wait...';
var
  Selection                   : TNodeArray;
  StartNode, Node, NextNode   : PVirtualNode;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  Count                       : Cardinal;
  ChangeCount                 : Cardinal;
  StartTick                   : UInt64;
  i                           : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

  Selection := vstNav.GetSortedSelection(True);

  if Length(Selection) < 1 then
    Exit;

  if not EditWarn then
    Exit;

  vstNav.BeginUpdate;
  try
    StartTick := GetTickCount64;
    wbStartTime := Now;

    pnlClient.Enabled := False;
    UpdatePnlCancelVisible;

    ChangeCount := 0;
    Count := 0;
    for i := Low(Selection) to High(Selection) do try
      StartNode := Selection[i];
      if Assigned(StartNode) then
        Node := vstNav.GetLast(StartNode)
      else
        Node := nil;

      while Assigned(Node) do begin
        NextNode := vstNav.GetPrevious(Node);
        NodeData := vstNav.GetNodeData(Node);

        if Supports(NodeData.Element, IwbMainRecord, MainRecord) and
          MainRecord.ApplyNeededVisibleWhenDistant(
            procedure(aMessage: string)
            begin
              AddMessage(aMessage);
            end) then begin
          Inc(ChangeCount);
          vstNav.DeleteNode(Node);
        end;

        Node := NextNode;
        Inc(Count);
        if StartTick + 500 < GetTickCount64 then begin
          Caption := sJustWait + ' Processed Records: ' + IntToStr(Count) +
            ' Change Records: ' + IntToStr(ChangeCount) +
            ' Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime);
          DoProcessMessages;
          StartTick := GetTickCount64;
        end;
        if Node = StartNode then
          Node := nil;
      end;

    finally
      pnlClient.Enabled := True;
      UpdatePnlCancelVisible;
    end;

    AddMessage('[Setting VWD for all REFR with VWD Mesh] ' + ' Processed Records: ' + IntToStr(Count) +
      ' Change Records: ' + IntToStr(ChangeCount) +
      ' Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime));
    vstNav.Invalidate;
  finally
    vstNav.EndUpdate;
    Caption := Application.Title;
  end;
end;

procedure TfrmMain.mniNavSetVWDAutoIntoClick(Sender: TObject);
const
  sJustWaitScan               = 'Scanning for REFR without VWD Flag but with VWD Mesh';
var
  Selection                   : TNodeArray;
  StartNode, Node, NextNode   : PVirtualNode;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  Records                     : TDynMainRecords;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

  Selection := vstNav.GetSortedSelection(True);

  if Length(Selection) < 1 then
    Exit;

  if not EditWarn then
    Exit;

  vstNav.BeginUpdate;
  try
    PerformLongAction(sJustWaitScan, '', procedure
    var
      i, j : Integer;
    begin
      j := 0;
      Records := nil;
      SetLength(Records, 1024);
      try
        for i := Low(Selection) to High(Selection) do begin
          StartNode := Selection[i];
          if Assigned(StartNode) then
            Node := vstNav.GetLast(StartNode)
          else
            Node := nil;

          while Assigned(Node) do begin
            NextNode := vstNav.GetPrevious(Node);
            NodeData := vstNav.GetNodeData(Node);

            if Supports(NodeData.Element, IwbMainRecord, MainRecord) then begin
              if j > High(Records) then
                SetLength(Records, Length(Records)*2);
              Records[j] := MainRecord;
              Inc(j);
            end;

            Node := NextNode;
            if Node = StartNode then
              Node := nil;
          end;
        end;
      finally
        pnlClient.Enabled := True;
        UpdatePnlCancelVisible;
      end;

      SetLength(Records, j);

      var lPlan := TwbVisibleWhenDistantCopyPlan.Plan(Records,
        procedure(aMessage: string)
        begin
          AddMessage('[Setting VWD for all REFR with VWD Mesh] ' + aMessage);
        end);
      if Length(lPlan.Records) > 0 then
        CopyInto(False, False, False, False, False, lPlan.Records, TwbVisibleWhenDistantCopyPlan.AfterCopy);
    end);

    vstNav.Invalidate;
  finally
    vstNav.EndUpdate;
    Caption := Application.Title;
  end;
end;

procedure TfrmMain.mniNavSortMastersClick(Sender: TObject);
begin
  DoSetActiveRecord(nil);
  PerformActionOnSelectedFiles('sorting masters', procedure(aFile: IwbFile)
  begin
    aFile.SortMasters;
  end);
end;
{
procedure TfrmMain.mniNavTestClick(Sender: TObject);
var
  MainRecord : IwbMainRecord;
  AddOnsList : TDynMainRecords;

  Kits       : TDynMainRecords;
  FromWeapon : TDynMainRecords;
  ToWeapon   : TDynMainRecords;
  KitConfigs : TDynMainRecords;

  i          : Integer;
begin
  MainRecord := xeContext.FindWinningMainRecordByEditorID('FLST', 'FO3EditAddOnsOrderedList');
  if not Assigned(MainRecord) then
    raise Exception.Create('Can''t find FO3EditAddOnsOrderedList');

  AddOnsList := wbFormListToArray(MainRecord, 'FLST');
  if Length(AddOnsList) <> 3 then
    raise Exception.Create('FO3EditAddOnsOrderedList must have exactly 3 entries of type FLST');

  Kits := wbFormListToArray(AddOnsList[0], 'MISC');
  FromWeapon := wbFormListToArray(AddOnsList[1], 'FLST');
  ToWeapon := wbFormListToArray(AddOnsList[2], 'FLST');

  if (Length(Kits) <> Length(FromWeapon)) or (Length(Kits) <> Length(ToWeapon)) then
    raise Exception.Create('The 3 FormLists from FO3EditAddOnsOrderedList must have the same number of entries');

  SetLength(KitConfigs, Length(Kits));
  for i := Low(Kits) to High(Kits) do begin
    KitConfigs[i] := xeContext.FindWinningMainRecordByEditorID('BOOK', 'FO3EditAddOns' + Kits[i].EditorID + 'Config');
    if not Assigned(KitConfigs[i]) then
      raise Exception.Create('Could not find the Config record for ' + Kits[i].EditorID);
  end;

  //!!!
end;
}
{
procedure TfrmMain.mniNavTestClick(Sender: TObject);
var
  Group: IwbGroupRecord;
  GroupSP: IwbGroupRecord;
  i: Integer;
  MainRecord: IwbMainRecord;
  MainRecordSP: IwbMainRecord;
  sl : TStringList;
begin
  sl := TStringList.Create;
  Group := Files[0].GroupBySignature['STAT'];
  GroupSP := Files[2].GroupBySignature['MSTT'];
  for i := 0 to Pred(GroupSP.ElementCount) do
    if Supports(GroupSP.Elements[i], IwbMainRecord, MainRecordSP) then begin
      MainRecord := Group.MainRecordByEditorID[Copy(MainRecordSP.EditorID, 3, High(Integer))];
      if Assigned(MainRecord) then begin
        sl.Add('# ' + MainRecord.EditorID + ' -> ' + MainRecordSP.EditorID);
        sl.Add('MATCH REFR WHERE NAME = Fallout3.esm:' + IntToHex64(MainRecord.FormID and $FFFFFF, 6) );
        sl.Add('  SET NAME TO "SP_Destruction_MASTER.esm:'+IntToHex64(MainRecordSP.FormID and $FFFFFF, 6)+'"');
        sl.Add('END MATCH');
      end else
        sl.Add('# !!!' + MainRecordSP.EditorID + ' -> ' + MainRecord.EditorID + ' !!!');
      sl.Add('');
    end;
  sl.SaveToFile('D:\Program Files (x86)\Bethesda Softworks\Fallout 3\Data\SP_Destruction_MASTER.fo3editscript');
  sl.Free;

  sl := TStringList.Create;
  Group := Files[0].GroupBySignature['STAT'];
  GroupSP := Files[2].GroupBySignature['ACTI'];
  for i := 0 to Pred(GroupSP.ElementCount) do
    if Supports(GroupSP.Elements[i], IwbMainRecord, MainRecordSP) then begin
      MainRecord := Group.MainRecordByEditorID[Copy(MainRecordSP.EditorID, 3, High(Integer))];
      if Assigned(MainRecord) then begin
        sl.Add('# ' + MainRecord.EditorID + ' -> ' + MainRecordSP.EditorID);
        sl.Add('MATCH REFR WHERE NAME = Fallout3.esm:' + IntToHex64(MainRecord.FormID and $FFFFFF, 6) );
        sl.Add('  SET NAME TO "SP_Destruction_MASTER.esm:'+IntToHex64(MainRecordSP.FormID and $FFFFFF, 6)+'"');
        sl.Add('END MATCH');
      end else
        sl.Add('# !!! ' + MainRecordSP.EditorID+ ' !!!');
      sl.Add('');
    end;
  sl.SaveToFile('D:\Program Files (x86)\Bethesda Softworks\Fallout 3\Data\SP_Destruction - last - Lights.fo3editscript');
  sl.Free;
end;
}

procedure TfrmMain.mniNavTestClick(Sender: TObject);
var
  _File   : IwbFile;
  Records : array of IwbMainRecord;
  i {, j} : Integer;
  s       : string;
  Allowed : TStringList;
  Silent  : TStringList;
//  BaseRecord: IwbMainRecord;
//  FormID, FileID: Cardinal;
//  ContainerRef : IwbContainerElementRef;
begin
  _File := Files[2];
  SetLength(Records, _File.RecordCount);
  for i := low(Records) to high(Records) do
    Records[i] := _File.Records[i];

  {
  for i := low(Records) to high(Records) do begin
    FormID := Records[i].LoadOrderFormID;
    FileID := FormID shr 24;
    FormID := FormID and $00FFFFFF;
    if (FileID = 0) and (FormID <> 0) then begin
      FileID := 1;
      FileID := FileID shl 24;
      FormID := FormID or FileID;
      Records[i].LoadOrderFormID := FormID;
    end;
  end;
  }

  {
  for i := low(Records) to high(Records) do begin
    s := Records[i].Signature;
    if s = 'WRLD' then
      Continue;
    if s = 'CELL' then
      Continue;
    if s = 'LAND' then
      Continue;
    if s = 'REFR' then
      Continue;
    if s = 'TES4' then
      Continue;
    Records[i].Remove;
  end;
  }

  for i := low(Records) to high(Records) do begin
    s := Records[i].EditorID;
    if s <> '' then begin
      s := 'Hummer' + s;
      Records[i].EditorID := s;
    end;
  end;

  {
  for i := low(Records) to high(Records) do begin
    BaseRecord := Records[i].BaseRecord;
    if Assigned(BaseRecord) then begin
      s := BaseRecord.Signature;
      if s = 'IDLM' then begin
        PostAddMessage('Removing: ' + Records[i].Name);
        Records[i].Remove
      end else if BaseRecord.FixedFormID < $800 then begin
        PostAddMessage('Removing: ' + Records[i].Name);
        Records[i].Remove;
      end else if not BaseRecord.HasMesh then begin
        PostAddMessage('Removing: ' + Records[i].Name);
        Records[i].Remove;
      end;
    end;
  end;
  }

  Allowed := TStringList.Create;
  Allowed.Sorted := True;
  Allowed.Add('DATA - Position/Rotation');
  Allowed.Add('NAME - Base');
  Allowed.Add('Record Header');
  Allowed.Add('Cell');
  Allowed.Add('XSCL - Scale');
  Allowed.Add('XRGD - Ragdoll Data');
  Allowed.Add('XEMI - Emittance');
  Allowed.Add('XSED - SpeedTree Seed');
  Allowed.Add('EDID - Editor ID');
  Allowed.Add('XESP - Enable Parent');

  Silent := TStringList.Create;
  Silent.Sorted := True;
  Silent.Add('Reflected/Refracted By');
  Silent.Add('XLOD - Distant LOD Data');
  Silent.Add('Ownership');
  Silent.Add('XNDP - Navigation Door Link');
  Silent.Add('XTEL - Teleport Destination');
  Silent.Add('XLOC - Lock Data');
  Silent.Add('XLKR - Linked Reference');
  Silent.Add('Patrol Data');
  Silent.Add('Activate Parents');
  Silent.Add('ONAM - Open by Default');
  Silent.Add('XACT - Action Flag');
  {
  for i := low(Records) to high(Records) do begin
    BaseRecord := Records[i].BaseRecord;
    if Assigned(BaseRecord) then begin
      s := BaseRecord.Signature;
      if s = 'WEAP' then begin
        PostAddMessage('Removing: ' + Records[i].Name);
        Records[i].Remove;
      end else if s = 'ARMO' then begin
        PostAddMessage('Removing: ' + Records[i].Name);
        Records[i].Remove;
      end else if s = 'AMMO' then begin
        PostAddMessage('Removing: ' + Records[i].Name);
        Records[i].Remove;
      end else if s = 'TACT' then begin
        PostAddMessage('Removing: ' + Records[i].Name);
        Records[i].Remove;
      end
    end;
  end;}

  {
  for i := low(Records) to high(Records) do begin
    s := Records[i].Signature;
    if s = 'REFR' then
      if Supports(Records[i], IwbContainerElementRef, ContainerRef) then begin
        if Assigned(Records[i].RecordBySignature['XMBO']) then begin
          PostAddMessage('Removing: ' + Records[i].Name);
          Records[i].Remove;
        end else if Assigned(Records[i].RecordBySignature['XPRM']) then begin
          PostAddMessage('Removing: ' + Records[i].Name);
          Records[i].Remove;
        end else
          for j := Pred(ContainerRef.ElementCount) downto 0 do begin
            s := ContainerRef.Elements[j].Name;
            if Allowed.IndexOf(s) < 0 then begin
              if Silent.IndexOf(s) < 0 then
                PostAddMessage('Removing: ' + s);
              ContainerRef.Elements[j].Remove;
            end;
          end;
      end;
  end;
  }                        {
  for i := low(Records) to high(Records) do begin
    s := Records[i].Signature;
    if s = 'REFR' then
      if Records[i].IsPersistent then try
        Records[i].IsPersistent := False;
      except end;
  end;

  }
  PostAddMessage('Done');
end;

procedure TfrmMain.mniRefByVWDClick(Sender: TObject);
var
  Selected   : TDynMainRecords;
  Cells      : TDynMainRecords;
  MainRecord : IwbMainRecord;
  GroupRecord: IwbGroupRecord;
  FoundIt    : Boolean;
  i, j, k    : Integer;
  Node       : PVirtualNode;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if not EditWarn then
    Exit;

  Cells := nil;
  Selected := GetRefBySelectionAsMainRecords;
  k := 0;
  SetLength(Cells, Length(Selected));
  for i := Low(Selected) to High(Selected) do
    if (Selected[i].Signature = 'REFR') and Selected[i].IsEditable then begin
      if Sender = mniRefByNotVWD then
        Selected[i].IsVisibleWhenDistant := False
      else
        Selected[i].IsVisibleWhenDistant := True;

      if not Assigned(Selected[i].Container) then
        Continue;
      if not Assigned(Selected[i].Container.Container) then
        Continue;
      if not Supports(Selected[i].Container.Container, IwbGroupRecord, GroupRecord) then
        Continue;
      if GroupRecord.GroupType <> 6 then
        Continue;
      MainRecord := GroupRecord.ChildrenOf;
      if not Assigned(MainRecord) then
        Continue;
      if MainRecord.Signature <> 'CELL' then
        Continue;

      FoundIt := False;
      for j := Low(Cells) to Pred(k) do
        if MainRecord.Equals(Cells[j]) then begin
          FoundIt := True;
          Break;
        end;
      if FoundIt then
        Continue;

      Cells[k] := MainRecord;
      Inc(k);
    end;
  SetLength(Cells, k);
  for i := Low(Cells) to High(Cells) do begin
    Node := FindNodeForElement(Cells[i]);
    if not Assigned(Node) then
      Continue;
    vstNav.Expanded[Node] := False;
    InvalidateElementsTreeView(TNodeArray.Create(Node));
  end;
end;

procedure TfrmMain.LoadModGroupsSelection(const aModGroups: TwbModGroupPtrs);
var
  i, j : Integer;
begin
  with TStringList.Create do try
    CommaText := Settings.ReadString('ModGroups', 'Selection', '');
    Duplicates := dupIgnore;
    Sorted := True;
    if NewModGroupName <> '' then
      Add(NewModGroupName);
    for i := Low(aModGroups) to High(aModGroups) do
      with aModGroups[i]^ do
        if Find(mgName, j) then
          Include(mgFlags, mgfTagged)
        else
          Exclude(mgFlags, mgfTagged);
  finally
    Free;
  end;
end;

procedure TfrmMain.LockOutPinned;
begin
  Inc(LockOutPinnedCount);
end;

procedure TfrmMain.btnCancelClick(Sender: TObject);
begin
  if MessageDlg('Are you sure you want to request to force cancel the current operation?' + sLineBreak + sLineBreak +
    'Canceling the operation might leave xEdit in an inconsistent state.', mtConfirmation, mbYesNo, 0, mbNo) = mrYes then
    wbForceTerminate := True;
end;

procedure TfrmMain.mniNavUndeleteAndDisableReferencesClick(Sender: TObject);
const
  sJustWait                   = 'Undeleting and Disabling References. Please wait...';
var
  Selection                   : TNodeArray;
  StartNode, Node, NextNode   : PVirtualNode;
  NodeData                    : PNavNodeData;
  Count                       : Cardinal;
  UndeletedCount              : Cardinal;
  NotDeletedCount             : Cardinal;
  DeletedNAVM                 : Cardinal;
  StartTick                   : UInt64;
  i {, n}                     : Integer;
  MainRecord                  : IwbMainRecord;
  Plugin                      : String;
  PluginCRC32                 : Cardinal;
  DirtyInfo                   : PwbDirtyInfo;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

  Selection := vstNav.GetSortedSelection(True);

  if Length(Selection) < 1 then
    Exit;

  if not FilterApplied or
    FilterConflictAll or
    FilterConflictThis or
    FilterByInjectStatus or
    FilterByPersistent or
    FilterByVWD or
    (FilterByNotReachableStatus and ReachableBuild) or
    FilterByReferencesInjectedStatus or
    FilterByEditorID or
    FilterByName or
    FilterByElementValue or
    FilterBySignature or
    FilterByBaseEditorID or
    FilterByBaseName or
    FilterScaledActors or
    FilterByBaseSignature or
    FlattenBlocks or
    FlattenCellChilds or
    AssignPersWrldChild or
    ConflictView.ModGroupsEnabled or
    ConflictView.OnlyMasterAndLeafs or
    xeQuickShowConflicts or
    not InheritConflictByParent then begin

    MessageDlg('To use this function you need to apply a filter with *only* the option "Conflict status inherited by parent" active and ModGroups, "Show Master and Leafs", and "Quick Show Conflict" mode disabled.', mtError, [mbOk], 0);
    Exit;
  end;

  if not EditWarn then
    Exit;

  vstNav.BeginUpdate;
  try
    StartTick := GetTickCount64;
    wbStartTime := Now;

    pnlClient.Enabled := False;
    UpdatePnlCancelVisible;

    Plugin := '';
    PluginCRC32 := 0;
    UndeletedCount := 0;
    NotDeletedCount := 0;
    DeletedNAVM := 0;
    Count := 0;
    for i := Low(Selection) to High(Selection) do try
      StartNode := Selection[i];
      if Assigned(StartNode) then
        Node := vstNav.GetLast(StartNode)
      else
        Node := nil;
      while Assigned(Node) do begin
        NextNode := vstNav.GetPrevious(Node);
        NodeData := vstNav.GetNodeData(Node);

        if Supports(NodeData.Element, IwbMainRecord, MainRecord) then begin
          if Assigned(MainRecord._File) then
            with MainRecord._File do begin
              Plugin := FileName;
              PluginCRC32 := CRC32;
            end;
          case MainRecord.UndeleteDecision of
            uoSkipNavMesh: begin
              Inc(DeletedNAVM);
              PostAddMessage('Skipping: ' + MainRecord.Name);
            end;
            uoSkipOther: begin
              Inc(NotDeletedCount);
              PostAddMessage('Skipping: ' + MainRecord.Name);
            end;
            uoUndelete: begin
              PostAddMessage('Undeleting: ' + MainRecord.Name);
              MainRecord.UndeleteAndDisable;
              Inc(UndeletedCount);
            end;
          end;
        end;

        Node := NextNode;
        Inc(Count);
        if StartTick + 500 < GetTickCount64 then begin
          Caption := sJustWait + ' Processed Records: ' + IntToStr(Count) +
            ' Undeleted Records: ' + IntToStr(UndeletedCount) +
            ' Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime);
          DoProcessMessages;
          StartTick := GetTickCount64;
        end;
        if Node = StartNode then
          Node := nil;
      end;

    finally
      pnlClient.Enabled := True;
      UpdatePnlCancelVisible;
    end;

    PostAddMessage('[Undeleting and Disabling References done] ' + ' Processed Records: ' + IntToStr(Count) +
      ', Undeleted Records: ' + IntToStr(UndeletedCount) +
      ', Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime));
    if DeletedNAVM > 0 then
      PostAddMessage('<Warning: Plugin contains ' + IntToStr(DeletedNAVM) + ' deleted NavMeshes which can not be undeleted>');
    if NotDeletedCount > 0 then
      if gcReferencesEmbeddedInCell in xeContext.GameDefObj.Capabilities then
        PostAddMessage('<Note: Plugin contains ' + IntToStr(NotDeletedCount) + ' deleted references; cleaning does not undelete and disable ' +
          xeContext.GameDefObj.GameName + ' references>')
      else
        PostAddMessage('<Warning: Plugin contains ' + IntToStr(NotDeletedCount) + ' deleted references which can not be undeleted>');

    // store dirty information
    if Plugin <> '' then begin
      DirtyInfo := wbDirtyInfoFor(LOOTPluginInfos, Plugin, PluginCRC32);
      DirtyInfo.UDR := UndeletedCount;
      DirtyInfo.NAV := DeletedNAVM;
    end;
  finally
    vstNav.EndUpdate;
    Caption := Application.Title;
  end;
end;

procedure TfrmMain.mniNavUpdateCRCModGroupsClick(Sender: TObject);
var
  MissingAny       : TwbModuleInfos;
  MissingCurrent   : TwbModuleInfos;
  lSelectedModules : TwbModuleInfos;
  UpdatedCount     : Integer;
begin
  var lModGroups := xeContext.ModGroupList;
  with TfrmModuleSelect.Create(Self) do try
    AllModules := xeContext.ModuleList.ModulesByLoadOrder(False).FilteredByFlag(mfValid);
    AllModules.ExcludeAll(mfTagged);
    AllModules.ExcludeAll(mfModGroupMissingAnyCRC);
    AllModules.ExcludeAll(mfModGroupMissingCurrentCRC);
    lModGroups.ByName(False).FlagFilesMissingCRC;

    MissingAny := AllModules.FilteredByFlag(mfModGroupMissingAnyCRC);
    MissingCurrent := AllModules.FilteredByFlag(mfModGroupMissingCurrentCRC);

    if (Length(MissingAny) > 0) and (Length(MissingCurrent) > 0) then begin
      if MessageDlg('Do you wish to add CRCs to ModGroup Items which currently do not contain any CRCs?', mtConfirmation, mbYesNo, 0) <> mrYes then
        MissingAny := nil
      else if MessageDlg('Do you wish to update CRCs in ModGroup Items which already contain CRCs, but are missing the current one?', mtConfirmation, mbYesNo, 0) <> mrYes then
        MissingCurrent := nil;
    end;

    if Length(MissingAny) > 0 then begin
      if Length(MissingCurrent) > 0 then begin
        Caption := 'Please select the modules for which you want to add or update the current CRC to/in ModGroup Items...';
        AllModules := AllModules.FilteredBy(function(aModule: PwbModuleInfo): Boolean begin
          Result := aModule.miFlags * [mfModGroupMissingAnyCRC, mfModGroupMissingCurrentCRC] <> [];
        end);
      end else begin
        Caption := 'Please select the modules for which you want to add the current CRC to ModGroups';
        AllModules := MissingAny;
      end;
    end else begin
      if Length(MissingCurrent) > 0 then begin
        Caption := 'Please select the modules for which you want to update the current CRC in ModGroups...';
        AllModules := MissingCurrent;
      end else begin
        ShowMessage('No ModGroups need updating.');
        Exit;
      end;
    end;

    SelectFlag := mfTagged;
    MinSelect := 1;
    AllowCancel;

    if ShowModal <> mrOK then
      Exit;

    lSelectedModules := SelectedModules;
  finally
    Free;
  end;

  with TfrmModGroupSelect.Create(Self) do try
    AllModGroups := lModGroups.ByName(False);
    AllModGroups.ExcludeAll(mgfTagged);
    AllModGroups.FlagModGroupsNeedingCRCUpdateForTaggedFiles(Length(MissingAny) > 0, Length(MissingCurrent) > 0);
    AllModGroups := AllModGroups.FilteredByFlag(mgfNeedCRCUpdate);

    if Length(AllModGroups) < 1 then begin
      ShowMessage('Nothing to do.');
      Exit;
    end;

    Caption := 'Please select the ModGroups you wish to update...';
    SelectFlag := mgfTagged;
    FilterFlag := mgfNone;
    AllowCancel;

    MinSelect := 1;

    if ShowModal < mrOK then
      Exit;

    UpdatedCount := SelectedModGroups.UpdateCRC(Length(MissingAny) > 0, Length(MissingCurrent) > 0);
    case UpdatedCount of
      0: ShowMessage('No ModGroups have been updated.');
      1: ShowMessage('One ModGroup has been updated.');
    else
      ShowMessage(UpdatedCount.ToString + ' ModGroups have been updated.');
    end;
  finally
    Free;
  end;

  mniViewModGroupsReloadClick(Self);
end;

procedure TfrmMain.mniNavRemoveIdenticalToMasterClick(Sender: TObject);
const
  sJustWait                   = 'Removing "Identical to Master" records. Please wait...';
var
  Selection                   : TNodeArray;
  StartNode, Node, NextNode   : PVirtualNode;
  NodeData                    : PNavNodeData;
  Count                       : Cardinal;
  RemovedCount                : Cardinal;
  StartTick                   : UInt64;
  i                           : Integer;
  IsRecord                    : Boolean;
  Plugin                      : String;
  PluginCRC32                 : Cardinal;
  DirtyInfo                   : PwbDirtyInfo;

begin
  PluginCRC32 := 0;

  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

  Selection := vstNav.GetSortedSelection(True);

  if Length(Selection) < 1 then
    Exit;

  if not FilterApplied or
    FilterConflictAll or
    FilterConflictThis or
    FilterByInjectStatus or
    FilterByPersistent or
    FilterByVWD or
    (FilterByNotReachableStatus and ReachableBuild) or
    FilterByReferencesInjectedStatus or
    FilterByEditorID or
    FilterByName or
    FilterByElementValue or
    FilterBySignature or
    FilterByBaseEditorID or
    FilterByBaseName or
    FilterScaledActors or
    FilterByBaseSignature or
    FlattenBlocks or
    FlattenCellChilds or
    AssignPersWrldChild or
    ConflictView.ModGroupsEnabled or
    ConflictView.OnlyMasterAndLeafs or
    xeQuickShowConflicts or
    not InheritConflictByParent then begin

    MessageDlg('To use this function you need to apply a filter with *only* the option "Conflict status inherited by parent" active and ModGroups, "Show Master and Leafs", and "Quick Show Conflict" mode disabled.', mtError, [mbOk], 0);
    Exit;
  end;

  if not EditWarn then
    Exit;

  vstNav.BeginUpdate;
  try
    StartTick := GetTickCount64;
    wbStartTime := Now;

    pnlClient.Enabled := False;
    UpdatePnlCancelVisible;

    RemovedCount := 0;
    Count := 0;
    for i := Low(Selection) to High(Selection) do try
      StartNode := Selection[i];
      if Assigned(StartNode) then
        Node := vstNav.GetLast(StartNode)
      else
        Node := nil;
      while Assigned(Node) do begin
        NextNode := vstNav.GetPrevious(Node);
        NodeData := vstNav.GetNodeData(Node);

        if Assigned(NodeData.Element) then begin
          var lAction := wbCleanDecide(NodeData.Element, NodeData.ConflictThis, NodeData.OrgConflictThis, Node.ChildCount,
            xeContext.Settings.AllowMakePartial);
          if lAction <> qcKeep then begin
            IsRecord := Supports(NodeData.Element, IwbMainRecord);

            if Assigned(NodeData.Element._File) then
              with NodeData.Element._File do begin
                Plugin := FileName;
                PluginCRC32 := CRC32;
              end;

            if lAction = qcCantRemove then
              PostAddMessage('Can''t remove: ' + NodeData.Element.Name)
            else begin
              if lAction = qcMakePartial then begin
                PostAddMessage('Making Partial Form: ' + NodeData.Element.Name);
                wbCleanApply(lAction, NodeData.Element, NodeData.Container);
              end else begin
                PostAddMessage('Removing: ' + NodeData.Element.Name);
                wbCleanApply(lAction, NodeData.Element, NodeData.Container);
                NodeData.Container := nil;
                NodeData.Element := nil;
                vstNav.DeleteNode(Node);
              end;
              if IsRecord then
                Inc(RemovedCount);
            end;
          end;
        end;

        Node := NextNode;
        Inc(Count);
        if StartTick + 500 < GetTickCount64 then begin
          Caption := sJustWait + ' Processed Records: ' + IntToStr(Count) +
            ' Removed Records: ' + IntToStr(RemovedCount) +
            ' Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime);
          DoProcessMessages;
          StartTick := GetTickCount64;
        end;
        if Node = StartNode then
          Node := nil;
      end;

    finally
      pnlClient.Enabled := True;
      UpdatePnlCancelVisible;
    end;

    PostAddMessage('[Removing "Identical to Master" records done] ' + ' Processed Records: ' + IntToStr(Count) +
      ', Removed Records: ' + IntToStr(RemovedCount) +
      ', Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime)); // Does not show up if handling "a lot" of records !

    // store dirty information
    if Plugin <> '' then begin
      DirtyInfo := wbDirtyInfoFor(LOOTPluginInfos, Plugin, PluginCRC32);
      DirtyInfo.ITM := RemovedCount;
    end;

  finally
    vstNav.EndUpdate;
    Caption := Application.Title;
  end;
end;

procedure TfrmMain.mniNavLOManagersDirtyInfoClick(Sender: TObject);
begin
  if Length(LOOTPluginInfos) < 1 then
    Exit;

  pgMain.ActivePage := tbsMessages;
  wbReportDirtyInfos(LOOTPluginInfos, xeContext.GameDefObj, xeNexusModsUrl,
    procedure(const aMessage: string) begin PostAddMessage(aMessage); end);
end;

procedure TfrmMain.mniSpreadsheetCompareSelectedClick(Sender: TObject);
var
  vstSpreadsheet              : TVirtualEditTree;
  Nodes                       : TNodeArray;
  NodeDatas                   : PSpreadSheetNodeDatas;
  Records                     : TDynMainRecords;
  i                           : Integer;
begin
  vstSpreadsheet := pmuSpreadsheet.PopupComponent as TVirtualEditTree;
  Nodes := vstSpreadsheet.GetSortedSelection(True);
  SetLength(Records, Length(Nodes));
  for i := Low(Nodes) to High(Nodes) do begin
    NodeDatas := vstSpreadsheet.GetNodeData(Nodes[i]);
    Records[i] := NodeDatas[0].Element as IwbMainRecord;
  end;
  JumpTo(TCompareRecordsHistoryEntry.Create(Records), False);
end;

procedure TfrmMain.mniSpreadsheetRebuildClick(Sender: TObject);
var
  vstSpreadsheet              : TVirtualEditTree;
begin
  vstSpreadsheet := pmuSpreadsheet.PopupComponent as TVirtualEditTree;
  vstSpreadsheet.Clear;
  vstSpreadsheet.NodeDataSize := 0;
  tbsSpreadsheetShow(vstSpreadsheet.Parent);
end;

procedure TfrmMain.mniViewHeaderUnhideAllClick(Sender: TObject);
var
  i, j       : Integer;
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
begin
  for i := Low(ActiveRecords) to High(ActiveRecords) do begin
    Element := ActiveRecords[i].Element;
    if Supports(Element, IwbMainRecord, MainRecord) then begin
      MainRecord := MainRecord.MasterOrSelf;
      ConflictView.Hidden.Show(MainRecord);
      for j := 0 to Pred(MainRecord.OverrideCount) do
        ConflictView.Hidden.Show(MainRecord.Overrides[j]);
      Break;
    end;
  end;
  PostResetActiveTree;
  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mniViewRemoveClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
  NextNode                    : PVirtualNode;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
    if not EditWarn then
      Exit;

  LockProcessMessages;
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
        InvalidateElementsTreeView(NoNodes);
      end;
    end;
  finally
    UnLockProcessMessages;
  end;
end;

procedure TfrmMain.mniViewClearClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
  NextNode                    : PVirtualNode;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
    if not EditWarn then
      Exit;

  LockProcessMessages;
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
        InvalidateElementsTreeView(NoNodes);
      end;
    end;
  finally
    UnLockProcessMessages;
  end;
end;

procedure TfrmMain.mniViewRemoveFromSelectedClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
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
        if not EditWarn then
          Exit;
        Element.Remove;
        (lRecords[i] as IwbMainRecord).UpdateRefs;
        Element := nil;
        lRow[i] := nil;
      end;
    end;
  end;
  PostResetActiveTree;
  InvalidateElementsTreeView(NoNodes);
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

procedure TfrmMain.mniViewSortClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  sl                          : TStringList;
  i                           : integer;
  Element                     : IwbElement;
  Recs                        : TDynMainRecords;
  OffsetXY                    : TPoint;
begin
  NodeDatas := ViewCells(vstViewFocusedNode);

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

procedure TfrmMain.mniNavFilterRemoveClick(Sender: TObject);
begin
  vstNav.BeginUpdate;
  try
    ReInitTree(False, nil);
    vstNav.TreeOptions.AutoOptions := vstNav.TreeOptions.AutoOptions + [toAutoFreeOnCollapse];
  finally
    vstNav.EndUpdate;
  end;
end;

procedure TfrmMain.mniNavHeaderFilesClick(Sender: TObject);
var
  i: Integer;
begin
  UserWasActive := True;

  if mniNavHeaderFilesLoadOrder.Checked then
    i := 1
  else if mniNavHeaderFilesFileName.Checked then
    i := 2
  else
    i := 0;
  Settings.WriteInteger('Nav','FilesSort', i);
  Settings.UpdateFile;
  vstNav.Header.SortTree;
  vstNav.ScrollIntoView(vstNav.FocusedNode, True);
end;

procedure TfrmMain.mniNavHiddenClick(Sender: TObject);
var
  Nodes                       : TNodeArray;
  NodeData                    : PNavNodeData;
  i                           : Integer;
begin
  UserWasActive := True;

  Nodes := vstNav.GetSortedSelection(True);
  for i := Low(Nodes) to High(Nodes) do begin
    NodeData := vstNav.GetNodeData(Nodes[i]);
    if Assigned(NodeData) and Assigned(NodeData.Element) then begin
      if mniNavHidden.Checked then
        ConflictView.Hidden.Hide(NodeData.Element)
      else
        ConflictView.Hidden.Show(NodeData.Element);
      NodeData.ConflictAll := caUnknown;
      NodeData.ConflictThis := ctUnknown;
      vstNav.InvalidateNode(Nodes[i]);
    end;
  end;
  PostResetActiveTree;
  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mniBtnShrinkButtonsClick(Sender: TObject);
begin
  wbShrinkButtons := not wbShrinkButtons;

  if (Settings <> nil) then begin
    Settings.WriteBool('Options', 'ShrinkButtons', wbShrinkButtons);
    Settings.UpdateFile;
  end;

  if wbShrinkButtons then ShrinkButtons else ExpandButtons;
end;

function TfrmMain.GetFocusedNavElementSafely: IwbElement;
begin
  Result := nil;

  var NodeData: PNavNodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if not Assigned(NodeData) then
    Exit;

  Result := NodeData.Element;
end;

function TfrmMain.GetFocusedViewElementSafely: IwbElement;
begin
  Result := nil;

  var NodeDatas: PViewNodeDatas := ViewCells(vstViewFocusedNode);
  if not Assigned(NodeDatas) then
    Exit;

  var FocusedColumn := FocusedColumnOverride;
  if FocusedColumn < 0 then
    FocusedColumn := vstView.FocusedColumn;
  if Length(ActiveRecords) = 1 then
    FocusedColumn := 1;

  Result := nil;
  if (FocusedColumn > 0) and (Pred(FocusedColumn) <= High(ActiveRecords)) then
    Result := NodeDatas[Pred(FocusedColumn)].Element;

  if not Assigned(Result) then
    for var i := Low(ActiveRecords) to High(ActiveRecords) do
    begin
      Result := NodeDatas[i].Element;
      if Assigned(Result) then
        Break;
    end;
end;

procedure TfrmMain.mniCopyDisplayNameToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if Assigned(Element) then
    Clipboard.AsText := Element.DisplayName[True];
end;

procedure TfrmMain.mniCopyFullPathToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if Assigned(Element) then
    Clipboard.AsText := Element.FullPath;
end;

procedure TfrmMain.mniCopyIndexedPathToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if Assigned(Element) then
    Clipboard.AsText := Element.IndexedPath[False];
end;

procedure TfrmMain.mniCopyNameToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if Assigned(Element) then
    Clipboard.AsText := Element.Name;
end;

procedure TfrmMain.mniCopyPathNameToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if Assigned(Element) then
    Clipboard.AsText := Element.PathName;
end;

procedure TfrmMain.mniCopyPathToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if Assigned(Element) then
    Clipboard.AsText := Element.Path;
end;

procedure TfrmMain.mniCopyShortNameToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if Assigned(Element) then
    Clipboard.AsText := Element.ShortName;
end;

procedure TfrmMain.mniCopySignatureToClipboardClick(Sender: TObject);
begin
  var Element := GetFocusedViewElementSafely;
  if not Assigned(Element) then
    Exit;

  var SubRecord: IwbSubRecord := nil;
  if Supports(Element, IwbSubRecord, SubRecord) then
    Clipboard.AsText := string(SubRecord.Signature);
end;

procedure TfrmMain.mniCreateNewFileClick(Sender: TObject);
begin
  AddNewFileWithDialog;
end;

procedure TfrmMain.mniMainLocalizationEditorClick(Sender: TObject);
begin
  if xeContext.LocalizationHandler = nil then
    Exit;

  with TfrmLocalization.Create(Self) do try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TfrmMain.mniMainLocalizationLanguageClick(Sender: TObject);
var
  i: integer;
  s: string;
begin
  if xeContext.LocalizationHandler = nil then
    Exit;

  s := StringReplace(TMenuItem(Sender).Caption, '&', '', []);

  if xeContext.Settings.Language = s then
    Exit;

  xeContext.Settings.Language := s;

  xeContext.LocalizationHandler.Clear;
  for i := Low(Files) to High(Files) do
    if Files[i].IsLocalized then
      xeContext.LocalizationHandler.LoadForFile(Files[i].FileName);

  vstNav.Invalidate;
  vstView.Invalidate;
end;

procedure TfrmMain.mniNavLocalizationSwitchClick(Sender: TObject);
var
  NodeData            : PNavNodeData;
  _File               : IwbFile;
  i                   : integer;
  StartTick           : UInt64;
  fLocalize, ok       : boolean;
  fTranslate          : boolean;
  lFiles              : TStringList;
  lFromNames          : TArray<string>;
  lToNames            : TArray<string>;
  lVocabulary         : TwbLocalizationVocabulary;
  lPlan               : TwbLocalizationPlan;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);

  if not Assigned(NodeData) then
    Exit;

  if not Supports(NodeData.Element, IwbFile, _File) then
    Exit;

  if not _File.IsEditable then
    Exit;

  lFiles := TStringList.Create;
  try
    fLocalize := not _File.IsLocalized;
    fTranslate := false;
    lVocabulary := nil;
    lPlan := Default(TwbLocalizationPlan);

    if fLocalize then begin

      with TfrmLocalizePlugin.Create(Self) do try

        xeContext.LocalizationHandler.AvailableLocalizationFiles(lFiles);
        clbFrom.Items.AddStrings(lFiles);
        clbTo.Items.AddStrings(lFiles);

        if ShowModal <> mrOk then
          Exit;

        fTranslate := cbTranslation.Checked;

        if fTranslate then
          for i := 0 to Pred(lFiles.Count) do begin
            if clbFrom.Checked[i] then
              lFromNames := lFromNames + [lFiles[i]];
            if clbTo.Checked[i] then
              lToNames := lToNames + [lFiles[i]];
          end;

      finally
        Free;
      end;

    end;

    if not EditWarn then
      Exit;

    ok := false;

    try
      if fLocalize then
        Caption := 'Localizing Records. Please wait...'
      else
        Caption := 'Delocalizing Records. Please wait...';
      pgMain.ActivePage := tbsMessages;

      StartTick := GetTickCount64;
      wbStartTime := Now;
      pnlClient.Enabled := false;
      UpdatePnlCancelVisible;

      if fTranslate then begin
        PostAddMessage('[Processing] Building translation index...');

        lVocabulary := TwbLocalizationVocabulary.Create(xeContext.LocalizationHandler, lFromNames, lToNames);

        if not lVocabulary.CountsMatch then begin
          PostAddMessage('[Error] Number of strings in vocabulary does not match. Check parameters and run again.');
          Exit;
        end;
      end;

      PostAddMessage('[Processing] Collecting localizable values...');
      lPlan := _File.PlanLocalization;

      if Length(lPlan.Unresolved) > 0 then begin
        var lNames := '';
        for var lRecord in lPlan.Unresolved do begin
          if lNames <> '' then
            lNames := lNames + '; ';
          lNames := lNames + lRecord.Name;
        end;
        PostAddMessage('[Error] Localized strings that can not be resolved, nothing was changed: ' + lNames);
        Exit;
      end;

      PostAddMessage('[Processing] Performing operation...');
      lPlan.Apply(lVocabulary,
        procedure
        begin
          if StartTick + 500 < GetTickCount64 then begin
            DoProcessMessages;
            StartTick := GetTickCount64;
          end;
        end);

      vstNav.Invalidate;
      ok := true;

    finally
      FreeAndNil(lVocabulary);

      pnlClient.Enabled := true;
      UpdatePnlCancelVisible;
      PostAddMessage('[Processing done] ' +
        ' Localizable Strings: ' + IntToStr(Length(lPlan.Elements)) +
        ' Translated: ' + IntToStr(lPlan.TranslatedCount) +
        ' Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime));
      Caption := Application.Title;

      // that "(de)localization" is a very dirty hack which can probably lead
      // to problems if user continues to work with a plugin, so
      // immediately force a "save changes" window and quit.
      if ok then Close;
    end;
  finally
    lFiles.Free;
  end;
end;

procedure TfrmMain.mniNavLogAnalyzerClick(Sender: TObject);
begin
  with TfrmLogAnalyzer.Create(Self) do begin
    Caption := StringReplace((Sender as TMenuItem).Caption, '&', '', [rfReplaceAll]);
    lDataPath := xeContext.Settings.DataPath;
    lMyGamesTheGamePath := xeContext.Settings.MyGamesTheGamePath;
    PFiles := @Files;
    JumpTo := frmMain.JumpTo;
    ltLog := TLogType(TMenuItem(Sender).Tag);
    Show;
  end;
end;

procedure TfrmMain.mniNavApplyFixupsClick(Sender: TObject);
var
  NodeData                    : PNavNodeData;
  Selection                   : TNodeArray;
  Shown                       : IwbMainRecord;
  Compared                    : TDynMainRecords;
  Changed                     : Integer;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

  Selection := EditableSelection(nil);

  if Length(Selection) < 1 then
    Exit;

  if not EditWarn then
    Exit;

  Shown := ActiveRecord;
  Compared := CompareRecords;
  DoSetActiveRecord(nil);
  Changed := 0;
  try
    PerformLongAction('Apply Fixups', '', procedure
    var
      i                         : Integer;
    begin
      for i := Low(Selection) to High(Selection) do begin
        NodeData := vstNav.GetNodeData(Selection[i]);
        if Assigned(NodeData.Element) then
          Inc(Changed, NodeData.Element.ApplyFixups);
      end;
    end);
  finally
    if Length(Compared) > 0 then
      DoSetActiveRecord(Compared)
    else if Assigned(Shown) and Assigned(Shown._File) then
      DoSetActiveRecord(Shown);
  end;
  AddMessage('[' + wbFormatElapsedTime(Now - wbStartTime) + '] Apply Fixups: ' + Changed.ToString + ' records changed.');
  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mniNavMarkModifiedClick(Sender: TObject);
var
  NodeData                    : PNavNodeData;
  Element                     : IwbElement;
  Selection                   : TNodeArray;
  ContainsChilds              : Boolean;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

  Selection := EditableSelection(@ContainsChilds);

  if Length(Selection) < 1 then
    Exit;

  if not EditWarn then
    Exit;

  PerformLongAction('Mark Modified', '', procedure
  var
    i                           : Integer;
  begin
    for i := Low(Selection) to High(Selection) do begin
      NodeData := vstNav.GetNodeData(Selection[i]);
      Element := NodeData.Element;
      if Assigned(Element) then
        Element.MarkModifiedRecursive(AllElementTypes);
    end;
  end);
  InvalidateElementsTreeView(NoNodes);
end;

procedure TfrmMain.mniNavRenumberFormIDsFromClick(Sender: TObject);

var
  SourceFile : IwbFile;
  lPlan      : TwbFormIDChangePlan;
  lLayout    : TwbSlotLayout;

  function Prepare: Boolean;
  var
    s             : string;
    Nodes         : TNodeArray;
    NodeData      : PNavNodeData;
    i             : Integer;
    c             : Cardinal;
    TargetIsLight : Boolean;
    TargetIsMedium: Boolean;
    LowestFormID  : Cardinal;
  begin
    Result := False;

    if not xeContext.Settings.EditAllowed then
      Exit;
    if xeContext.Settings.TranslationMode then
      Exit;
    if not (gcFormIDInRecordHeader in xeContext.GameDefObj.Capabilities) then begin
      ShowMessage(cNoFormIDToChange);
      Exit;
    end;

    SourceFile := nil;

    Nodes := vstNav.GetSortedSelection(True);
    if (Length(Nodes) <> 1) then
      Exit;

    NodeData := vstNav.GetNodeData(Nodes[0]);
    if not Assigned(NodeData) then
      Exit;
    if not Assigned(NodeData.Element) then
      Exit;
    if not Supports(NodeData.Element, IwbFile, SourceFile) then
      Exit;

    if lblFilterHint.Visible then begin
      ShowMessage('Please ensure the treeview is not fossilized (remove the filter) before using this function.');
      Exit;
    end;

    if not EditWarn then
      Exit;

    lPlan := Default(TwbFormIDChangePlan);
    if Sender = mniNavRenumberFormIDsInject then
      lPlan.Kind := fckInject
    else if Sender = mniNavCompactFormIDs then begin
      lPlan.Kind := fckCompact;
      lPlan.Goal := mtLight;
    end else if Sender = mniNavCompactFormIDsMedium then begin
      lPlan.Kind := fckCompact;
      lPlan.Goal := mtMedium;
    end else
      lPlan.Kind := fckRenumber;

    if Sender = mniNavRenumberFormIDsInject then begin
      with TfrmModuleSelect.Create(Self) do try
        AllModules := xeContext.ModuleList.ModulesByLoadOrder(False).FilteredByFlag(mfValid);
        AllModules.ExcludeAll(mfTagged);
        for i := 0 to Pred(SourceFile.MasterCount[True]) do
          with SourceFile.Masters[i, True] do
            include(PwbModuleInfo(ModuleInfo).miFlags, mfTagged);
        AllModules := AllModules.FilteredByFlag(mfTagged);
        AllModules.ExcludeAll(mfTagged);
        SelectFlag := mfTagged;
        FilterFlag := mfHasFile;
        MinSelect := 1;
        MaxSelect := 1;
        AllowCancel;
        Caption := 'Please select the master you want to inject new records into...';
        if ShowModal <> mrOk then
          Exit;
        lPlan.Target := SelectedModules[0]._File;

        if MessageDlg('Do you want to try and preserve ObjectIDs?', mtConfirmation, mbYesNo, 0, mbNo) = mrYes then
          lPlan.Preserve := True;
        if lPlan.Preserve then
          if MessageDlg('Do you want to abort if not all ObjectIDs can be preserved?', mtConfirmation, mbYesNo, 0, mbYes) = mrYes then
            lPlan.AllOrNothing := True;
      finally
        Free;
      end;


    end else
      lPlan.Target := SourceFile;

    if lPlan.Target.IsUpdate then begin
      ShowMessage('"'+lPlan.Target.Name+'" is an update module and can''t own any records.');
      Exit;
    end;

    LowestFormID := lPlan.Target.ObjectIDFloor;

    if lPlan.AllOrNothing or (lPlan.Kind = fckCompact) then
      lPlan.Start := TwbFormID.FromCardinal(LowestFormID)
    else begin
      s := '';
      TargetIsLight := lPlan.Target.TakesLightObjectIDs;
      TargetIsMedium := not TargetIsLight and (lPlan.Target.IsMedium or lPlan.Target.LoadOrderFileID.IsMediumSlot);
      repeat
        if s <> '' then
          ShowMessage('"'+s+'" is not a valid start FormID.')
        else begin
          c := lPlan.Target.NextObjectID and $FFFFFF;
          if TargetIsLight then
            c := c and $FFF
          else if TargetIsMedium then
            c := c and $FFFF;
          if c < LowestFormID then
            c := LowestFormID;
          if TargetIsLight then
            s := IntToHex(c, 3)
          else if TargetIsMedium then
            s := IntToHex(c, 4)
          else
            s := IntToHex(c, 6);
        end;

        if TargetIsLight then begin
          if not InputQuery('Start from...', 'Please enter the new module specific start FormID in hex. e.g. 800. Specify only the last 3 digits. (Target is Light)', s) then
            Exit;
        end else if TargetIsMedium then begin
          if not InputQuery('Start from...', 'Please enter the new module specific start FormID in hex. e.g. 0800. Specify only the last 4 digits. (Target is Medium)', s) then
            Exit;
        end else begin
          if not InputQuery('Start from...', 'Please enter the new module specific start FormID in hex. e.g. 200000. Specify only the last 6 digits.', s) then
            Exit;
        end;

        lPlan.Start := TwbFormID.FromStrDef(s, 0);
      until (lPlan.Start.FileID[lLayout].FullSlot = 0) and not (lPlan.Start.ToCardinal < LowestFormID) and (not TargetIsLight or (lPlan.Start.ObjectID[lLayout] <= $FFF)) and
        (not TargetIsMedium or (lPlan.Start.ObjectID[lLayout] <= $FFFF));
    end;

    SourceFile.PlanFormIDChange(lPlan);
    var lInjected := '';
    var lInjectedInMemory := False;
    if Length(lPlan.InjectedOutside) > 0 then begin
      var lAllInjected := TStringBuilder.Create;
      try
        for i := 0 to High(lPlan.InjectedOutside) do begin
          var lLine := '    ' + lPlan.InjectedOutside[i].Name + ' in ' + lPlan.InjectedOutside[i]._File.FileName;
          for var lOverride := 0 to Pred(lPlan.InjectedOutside[i].OverrideCount) do begin
            var lOverrideFile := lPlan.InjectedOutside[i].Overrides[lOverride]._File;
            lLine := lLine + ', ' + lOverrideFile.FileName;
            if [fsIsCompareLoad, fsIsDeltaPatch] * lOverrideFile.FileStates = [fsIsCompareLoad] then
              lInjectedInMemory := True;
          end;
          lAllInjected.Append(CRLF).Append(lLine);
          if i < 20 then
            lInjected := lInjected + CRLF + lLine;
        end;
        if (Length(lPlan.InjectedOutside) > 20) and (lPlan.Refusal in [fcrNone, fcrCompactInjectedOutside, fcrCompactInjectorNotSaveable]) then begin
          lInjected := lInjected + CRLF + '    ... and ' + (Length(lPlan.InjectedOutside) - 20).ToString + ' more, listed in the Messages tab';
          AddMessage('Records other files inject into "' + SourceFile.FileName + '" past the FormID range of the compacted module:' +
            lAllInjected.ToString);
        end;
      finally
        lAllInjected.Free;
      end;
    end;
    case lPlan.Refusal of
      fcrNoOwnRecords, fcrNothingToChange: begin
        ShowMessage('Nothing to do.');
        Exit;
      end;
      fcrInUse: begin
        ShowMessage(Format('The FormID [%s] which should be assigned to: ' + CRLF + CRLF +
          '%s' + CRLF + CRLF +
          'is already in use by:' + CRLF + CRLF +
          '%s' + CRLF + CRLF +
          'Operation aborted.', [lPlan.InUseFormID.ToString, lPlan.RefusedRecord.Name, lPlan.InUseHolder.Name]));
        Exit;
      end;
      fcrNotPreservable: begin
        ShowMessage(Format('The ObjectID of:' + CRLF + CRLF +
          '%s' + CRLF + CRLF +
          'does not fit into "%s" and can not be preserved.' + CRLF + CRLF +
          'Operation aborted.', [lPlan.RefusedRecord.Name, lPlan.Target.Name]));
        Exit;
      end;
      fcrTooMany: begin
        var lInjectedCounted := False;
        if lPlan.Kind = fckCompact then
          for i := 0 to Pred(SourceFile.InjectedRecordCount) do
            if SourceFile.InjectedRecords[i].LoadOrderFormID.ObjectID[lLayout] >= LowestFormID then
              lInjectedCounted := True;
        if not lInjectedCounted then
          ShowMessage('The file contains too many new records for this operation.')
        else if (Length(lPlan.InjectedOutside) < 1) or (LowestFormID >= $800) then
          ShowMessage('The records to compact do not fit the FormID range of this operation: records other files inject into "' +
            SourceFile.FileName + '" count against it.')
        else
          ShowMessage('The records to compact do not fit the FormID range of this operation: records other files inject into "' +
            SourceFile.FileName + '" count against it. An injected record that is renumbered never takes an ObjectID below 800.');
        Exit;
      end;
      fcrCompactHasInjectdRecords: begin
        ShowMessage('One or more files are injecting records into this file. Please copy' +CRLF +
          'any injected records into the master and try again, or load only' + CRLF +
          'the file you wish to compact.');
        Exit;
      end;
      fcrCompactInjectedOutside: begin
        ShowMessage('Other files inject records into "' + SourceFile.FileName + '" past the FormID range the compacted module can ' +
          'hold; once it is a light or medium module, the game reads those FormIDs as other ones:' + lInjected + CRLF + CRLF +
          'Enable "Renumber injected records outside the compact range" in the Options to renumber them.' + CRLF + CRLF +
          'Operation aborted.');
        Exit;
      end;
      fcrCompactInjectorNotSaveable: begin
        var lHolderFile := lPlan.RefusedRecord._File;
        var lWhy: string;
        if [fsIsCompareLoad, fsIsDeltaPatch] * lHolderFile.FileStates = [fsIsCompareLoad] then
          lWhy := Format('renumbering %s would change "%s", the copy loaded through Compare To from "%s", which xEdit never ' +
            'saves; start again without comparing it', [lPlan.RefusedRecord.Name, lHolderFile.FileName, lHolderFile.FileNameOnDisk])
        else if fsIsDeltaPatch in lHolderFile.FileStates then
          lWhy := Format('%s is held by "%s", a delta patch, whose references xEdit does not renumber; start again without it',
            [lPlan.RefusedRecord.Name, lHolderFile.FileName])
        else if not lHolderFile.IsEditable then
          lWhy := Format('renumbering %s would change "%s", which can not be edited', [lPlan.RefusedRecord.Name, lHolderFile.FileName])
        else
          lWhy := Format('renumbering %s would change "%s", a Starfield blueprint module, which xEdit does not save',
            [lPlan.RefusedRecord.Name, lHolderFile.FileName]);
        var lThen := '';
        if not xeContext.Settings.AllowCompactRenumberInjected then
          lThen := 'If records past the range remain once that is dealt with, enable "Renumber injected records outside the ' +
            'compact range" in the Options to renumber them.' + CRLF + CRLF;
        ShowMessage(Format('Other files inject records into "%s" past the FormID range the compacted module can hold, and %s:%s' +
          CRLF + CRLF + '%sOperation aborted.', [SourceFile.FileName, lWhy, lInjected, lThen]));
        Exit;
      end;
      fcrCompactRecordNarrowed: begin
        ShowMessage(Format('%s in "%s" has an ObjectID that does not fit the light or medium slot its FormID maps to, so ' +
          'it reads in the load order as [%s], a FormID that can belong to another record. While such a record is loaded, ' +
          'Compact can not renumber this module, or the references to it, safely; correct "%s" first.' + CRLF + CRLF +
          'Operation aborted.', [lPlan.RefusedRecord.Name, lPlan.RefusedRecord._File.FileName,
          lPlan.RefusedRecord.LoadOrderFormID.ToString, lPlan.RefusedRecord._File.FileName]));
        Exit;
      end;
    end;

    s := '';
    if lPlan.Preserve and not lPlan.AllOrNothing then begin
      case lPlan.PreservedCount of
        0 : s := ' No ObjectIDs could be preserved.';
        1 : s := ' 1 ObjectID could be preserved.';
      else
        if lPlan.PreservedCount = Length(lPlan.Records) then
          s := ' All ObjectIDs could be preserved.'
        else
          s := ' ' + lPlan.PreservedCount.ToString + ' ObjectIDs could be preserved.';
      end;
    end;
    if Length(lPlan.InjectedOutside) > 0 then begin
      if (Length(lPlan.InjectedOutside) = 1) and (Length(lPlan.Records) = 1) then
        s := s + CRLF + CRLF + 'It is a record another file injects into "' + SourceFile.FileName + '" past the ' +
          'FormID range. The files that inject or override it, and the loaded files other than delta patches that reference it ' +
          'and can be edited, are changed too and need saving'
      else if Length(lPlan.InjectedOutside) = 1 then
        s := s + CRLF + CRLF + '1 of them is a record another file injects into "' + SourceFile.FileName + '" past the ' +
          'FormID range. The files that inject or override it, and the loaded files other than delta patches that reference it ' +
          'and can be edited, are changed too and need saving'
      else
        s := s + CRLF + CRLF + Length(lPlan.InjectedOutside).ToString + ' of them are records other files inject into "' +
          SourceFile.FileName + '" past the FormID range. The files that inject or override them, and the loaded files other ' +
          'than delta patches that reference them and can be edited, are changed too and need saving';
      if lInjectedInMemory then
        s := s + ' (an override held by a file loaded through Compare To is changed in memory only, and that file is never saved)';
      s := s + ':' + lInjected + CRLF;
    end;
    Result := MessageDlg('This operation will modify the FormID of '+Length(lPlan.Records).ToString+' record(s).' + s + CRLF +
      'Record(s) with the following signature(s) are affected: ' + lPlan.Signatures + CRLF + CRLF +
      'WARNING: This will break existing save games that contain these FormID(s) and any module which uses "'+ SourceFile.FileName +'" as master and references them.' + CRLF + CRLF +
      'Are you sure you wish to continue?', mtWarning, mbYesNo, 0, mbNo) = mrYes;

    if Result then
      vstNav.Expanded[Nodes[0]] := False;
  end;

begin
  lLayout := xeContext.SlotLayout;
  if Prepare then begin
    SourceFile.BuildOrLoadRef(False);
    SourceFile.BuildOrLoadRefOfDependents;
    PerformLongAction('Changing FormIDs', 'Processed Records: 0', procedure
    begin
      if SourceFile.ApplyFormIDChange(lPlan) then begin
        pgMain.ActivePage := tbsMessages;
        wbProgress('!!! Errors have occured. It is highly recommended to exit without saving as partial changes might have occured !!!');
      end;
    end);
    SourceFile.FinishFormIDChange(lPlan);
    vstNav.Invalidate;
  end;
end;

function IsMasterTemporary(MainRecord: IwbMainRecord): Boolean;
begin
  Result :=
    not MainRecord.IsMaster and
    not MainRecord.Master.IsPersistent;
end;

function TfrmMain.IsPositionChanged(const aMainRecord: IwbMainRecord): Boolean;
var
  Master       : IwbMainRecord;
  MasterPos    : IwbRecord;
  ThisPos      : IwbRecord;
  ConflictAll  : TConflictAll;
  ConflictThis : TConflictThis;
begin
  Result := False;
  ConflictView.Peek(aMainRecord, ConflictAll, ConflictThis);
  if ConflictThis in [ctMaster, ctIdenticalToMaster] then
    Exit;
  if aMainRecord.IsMaster then
    Exit;
  if aMainRecord.IsDeleted then
    Exit;
  Master := aMainRecord.Master;
  if not Assigned(Master) then
    Exit;
  MasterPos := Master.RecordBySignature['DATA'];
  ThisPos := aMainRecord.RecordBySignature['DATA'];

  if Assigned(MasterPos) <> Assigned(ThisPos) then begin
    Result := True;
    Exit;
  end;

  if not Assigned(MasterPos) then
    Exit;

  Result := MasterPos.DisplaySortKey[True] <> ThisPos.DisplaySortKey[True];
end;

function IsUnnecessaryPersistent(MainRecord: IwbMainRecord): Boolean;
begin
  var lGameDef := xeContext.GameDefObj;
  if MainRecord.IsDeleted then begin
    Result := IsMasterTemporary(MainRecord);
    Exit;
  end;

  Result := False;
  if (MainRecord.Signature <> 'ACHR') and (MainRecord.Signature <> 'REFR') then
    Exit;

  if gcReferencesEmbeddedInCell in lGameDef.Capabilities then begin
    var lBase := MainRecord.BaseRecord;
    var lTeleport : IwbContainerElementRef;
    Result := Assigned(lBase) and
      MainRecord.Def.IsValidBaseSignature(lBase.Signature) and
      (lBase.Flags._Flags and $400 = 0) and
      (lBase.Signature <> 'NPC_') and
      (lBase.Signature <> 'CREA') and
      not (Supports(MainRecord.ElementByName['Teleport Data'], IwbContainerElementRef, lTeleport) and
        Assigned(lTeleport.ElementBySignature['DODT']));
    Exit;
  end;

  if lGameDef.IsSkyrim or lGameDef.IsFallout4 or lGameDef.IsFallout76 or lGameDef.IsStarfield then
    if MainRecord.Flags._Flags and $10000 <> 0 then
      Exit;

  var lRefCount := MainRecord.ReferencedByCount;
  if (lRefCount > 0) and (lGameDef.IsSkyrim or lGameDef.IsFallout4 or lGameDef.IsFallout76 or lGameDef.IsStarfield) then
    for var i := 0 to Pred(lRefCount) do begin
      var lRefRecord : IwbMainRecord;
      if Supports(MainRecord.ReferencedBy[i].LinksTo, IwbMainRecord, lRefRecord) then
        if lRefRecord.Signature = 'LCTN' then
          lRefCount := lRefCount - 1;
    end;

  if lRefCount > 0 then
    Exit;

  if Assigned(MainRecord.RecordBySignature['XTEL']) then
    Exit;

  var lNAME := MainRecord.RecordBySignature['NAME'];
  if not Assigned(lNAME) then
    Exit;

  case lNAME.NativeValue of
    $4,$5,$6,$10,$12,$15,$1F,$34,$3B,$138C0,$3DF55: Exit;
  end;

  var lBaseRecord : IwbMainRecord;
  if not Supports(lNAME.LinksTo, IwbMainRecord, lBaseRecord) then
    Exit;

  if Assigned(lBaseRecord.RecordBySignature['SCRI']) then
    Exit;

  if not lGameDef.IsMorrowind or not lGameDef.IsOblivion then
    if lBaseRecord.Signature = 'ACTI' then
      if Assigned(lBaseRecord.RecordBySignature['WNAM']) then
        Exit;

  if lBaseRecord.Signature = 'SBSP' then
    Exit;

  if lBaseRecord.Signature = 'TXST' then
    Exit;

  Result := True;
end;

procedure TfrmMain.mniNavFilterApplyClick(Sender: TObject);
type
  TCheckFilterNode = reference to function(aCheckConflict: Boolean): Boolean;
var
  Node, NextNode              : PVirtualNode;
  FileNode, NextFileNode      : PVirtualNode;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  BaseRecord                  : IwbMainRecord;
  _File                       : IwbFile;
  MainRecordCount             : Cardinal;
  Signatures                  : TStringList;
  SignaturesCreated           : Boolean;
  BaseSignatures              : TStringList;
  ReferencesInCells           : Boolean;

  TopLevelGroups              : TStringList;

  FilterByBaseFormID          : Boolean;
  FilterBaseFormID            : TwbFormID;

  Dummy                       : Integer;
  Rec                         : IwbRecord;
  GroupRecord                 : IwbGroupRecord;
  i, j                        : Integer;

  PersCellChecked             : Boolean;
  PersCellNode                : PVirtualNode;

  Node2, NextNode2            : PVirtualNode;
  NodeData2                   : PNavNodeData;
  MainRecord2                 : IwbMainRecord;
  FoundAny                    : Boolean;
  GridCell                    : TwbGridCell;
  Position                    : TwbVector;

  Cells                       : array of array of array of PVirtualNode;
  FileFiltered                : array of Integer;

  PotentiallyUnfilteredRefs : Boolean;

  FilterRequiresMainRecord    : Boolean;
  FilterRequiresBaseRecord    : Boolean;
  FilterRequiresReference     : Boolean;
  FilterByStatus              : Boolean;
  FilterByAnythingNotConflict : Boolean;

  CheckFilterNode             : TCheckFilterNode;

  MainRecordDef: PwbMainRecordDef;
  HasACHR, HasACRE, HasREFR: Boolean;

  FilterFiles : TwbFiles;
begin
  Signatures := nil;
  BaseSignatures := nil;
  TopLevelGroups := nil;
  FilterFiles := nil;

  PersCellNode := nil;
  PersCellChecked := False;

  if not FilterPreset then begin

    with TfrmFilterOptions.Create(nil) do try
      SetSettings(Settings);

      cbByNotReachableStatus.Enabled := ReachableBuild;

      if ShowModal <> mrOk then
        Exit;

      FilterConflictAll := cbConflictAll.Checked;
      FilterConflictThis := cbConflictThis.Checked;

      FilterByInjectStatus := cbByInjectionStatus.Checked;
      FilterInjectStatus := cbInjected.Checked;

      FilterByNotReachableStatus := cbByNotReachableStatus.Checked;
      FilterNotReachableStatus := cbNotReachable.Checked;

      FilterByReferencesInjectedStatus := cbByReferencesInjectedStatus.Checked;
      FilterReferencesInjectedStatus := cbReferencesInjected.Checked;

      FilterByEditorID := cbByEditorID.Checked;
      FilterEditorID := edEditorID.Text;

      FilterByElementValue := cbByElementValue.Checked;
      FilterElementValue := edElementValue.Text;

      FilterByRegexComparison := cbRegexComparison.Checked;

      FilterByName := cbByName.Checked;
      FilterName := edName.Text;

      FilterByBaseEditorID := cbByBaseEditorID.Checked;
      FilterBaseEditorID := edBaseEditorID.Text;

      FilterByBaseName := cbByBaseName.Checked;
      FilterBaseName := edBaseName.Text;

      FilterScaledActors := cbScaledActors.Checked;

      FilterByPersistent := cbByPersistent.Checked;
      FilterPersistent := cbPersistent.Checked;
      FilterUnnecessaryPersistent := cbUnnecessaryPersistent.Checked;
      FilterMasterIsTemporary := cbMasterIsTemporary.Checked;
      FilterIsMaster := cbIsMaster.Checked;
      FilterPersistentPosChanged := cbPersistentPosChanged.Checked;

      FilterDeleted := cbDeleted.Checked;

      FilterByVWD := cbByVWD.Checked;
      FilterVWD := cbVWD.Checked;

      FilterByHasVWDMesh := cbByHasVWDMesh.Checked;
      FilterHasVWDMesh := cbHasVWDMesh.Checked;

      FilterByHasPrecombinedMesh := cbByHasPrecombinedMesh.Checked;
      FilterHasPrecombinedMesh := cbHasPrecombinedMesh.Checked;

      FilterBySignature := cbRecordSignature.Checked;
      FilterSignatures := RecordSignatures;

      FilterByBaseSignature := cbBaseRecordSignature.Checked;
      FilterBaseSignatures := BaseRecordSignatures;

      FilterConflictAllSet := [];
      for i := 0 to Pred(clbConflictAll.Items.Count) do
        if clbConflictAll.Checked[i] then
          Include(FilterConflictAllSet, TConflictAll(Succ(i)));

      FilterConflictThisSet := [];
      for i := 0 to Pred(clbConflictThis.Items.Count) do
        if clbConflictThis.Checked[i] then
          Include(FilterConflictThisSet, TConflictThis(i + 2));

      FlattenBlocks := cbFlattenBlocks.Checked;
      FlattenCellChilds := cbFlattenCellChilds.Checked;
      AssignPersWrldChild := cbAssignPersWrldChild.Checked;
      InheritConflictByParent := cbInherit.Checked;
    finally
      Free;
    end;

  end;

  if FilterConflictAll then
    if FilterConflictAllSet = [Low(TConflictAll)..High(TConflictAll)] then
      FilterConflictAll := False;

  if FilterConflictThis then
    if FilterConflictThisSet = [Low(TConflictThis)..High(TConflictThis)] then
      FilterConflictThis := False;

  SetLength(FileFiltered, Length(Files));

  ReferencesInCells := gcReferencesEmbeddedInCell in xeContext.GameDefObj.Capabilities;

  if FilterByPersistent and FilterPersistent and FilterUnnecessaryPersistent and not ReferencesInCells then
    BuildAllRef;

  if FilterBySignature then begin
    Signatures := TStringList.Create;
    Signatures.CommaText := FilterSignatures;
    Signatures.Sorted := True;
    Signatures.Duplicates := dupIgnore;
  end;

  if FilterByBaseSignature then begin
    BaseSignatures := TStringList.Create;
    BaseSignatures.CommaText := FilterBaseSignatures;
    BaseSignatures.Sorted := True;
    BaseSignatures.Duplicates := dupIgnore;
  end;

  FilterByBaseFormID := False;
  if FilterByBaseEditorID  then begin
    FilterBaseFormID := TwbFormID.Null;
    if Length(FilterBaseEditorID) in [8,9] then try
      FilterBaseFormID := TwbFormID.FromStr(FilterBaseEditorID);
      // passed conversion, filter by base FormID
      FilterByBaseFormID := True;
      FilterByBaseEditorID := False;
    except
      // suppress conversion error
    end;
  end;

  if FilterScaledActors then
    if ReferencesInCells then begin
      if Assigned(Signatures) then begin
        HasREFR := Signatures.Find('REFR', Dummy);
        Signatures.Clear;
        if HasREFR then
          Signatures.Add('REFR');
      end else begin
        Signatures := TStringList.Create;
        Signatures.Add('REFR');
        Signatures.Sorted := True;
        Signatures.Duplicates := dupIgnore;
      end;
    end else if Assigned(Signatures) then begin
      HasACHR := Signatures.Find('ACHR', Dummy);
      HasACRE := Signatures.Find('ACRE', Dummy);
      Signatures.Clear;
      if HasACHR then
        Signatures.Add('ACHR');
      if HasACRE then
        Signatures.Add('ACRE');
    end else begin
      Signatures := TStringList.Create;
      Signatures.Add('ACHR');
      Signatures.Add('ACRE');
      Signatures.Sorted := True;
      Signatures.Duplicates := dupIgnore;
    end;

  if FilterByHasVWDMesh then
    if Assigned(Signatures) then begin
      HasREFR := Signatures.Find('REFR', Dummy);
      Signatures.Clear;
      if HasREFR then
        Signatures.Add('REFR');
    end else begin
      Signatures := TStringList.Create;
      Signatures.Add('REFR');
      Signatures.Sorted := True;
      Signatures.Duplicates := dupIgnore;
    end;

  if Assigned(Signatures) or Assigned(BaseSignatures) then begin
    PotentiallyUnfilteredRefs := False;
    TopLevelGroups := TStringList.Create;
    TopLevelGroups.Sorted := True;
    TopLevelGroups.Duplicates := dupIgnore;

    if Assigned(BaseSignatures) then begin
      SignaturesCreated := not Assigned(Signatures);
      if SignaturesCreated then begin
        Signatures := TStringList.Create;
        Signatures.Sorted := True;
        Signatures.Duplicates := dupIgnore;
        for i := Pred(BaseSignatures.Count) downto 0 do
          {$WARN IMPLICIT_STRING_CAST_LOSS OFF}
          if xeContext.GameDefObj.FindRecordDef(BaseSignatures[i], MainRecordDef) then
          {$WARN IMPLICIT_STRING_CAST_LOSS ON}
            for j := 0 to Pred(MainRecordDef^.ReferenceSignatureCount) do
              Signatures.Add(MainRecordDef^.ReferenceSignatures[j]);
      end else
        for i := Pred(Signatures.Count) downto 0 do begin
          FoundAny := False;
          {$WARN IMPLICIT_STRING_CAST_LOSS OFF}
          if xeContext.GameDefObj.FindRecordDef(Signatures[i], MainRecordDef) then
          {$WARN IMPLICIT_STRING_CAST_LOSS ON}
            for j := 0 to Pred(MainRecordDef^.BaseSignatureCount) do
              if BaseSignatures.Find(MainRecordDef^.BaseSignatures[j], Dummy) then begin
                FoundAny := True;
                Break;
              end;
          if not FoundAny then
            Signatures.Delete(i);
        end;

      if Signatures.Count > 0 then begin
        PotentiallyUnfilteredRefs := True;
        TopLevelGroups.AddStrings(Signatures);
        TopLevelGroups.Add('CELL');
        TopLevelGroups.Add('WRLD');
      end;
    end else {Signatures must be assigned} begin
      TopLevelGroups.Assign(Signatures);

      //this could be done nicer if information about what groups contain which records is added to the definitions
      if not TopLevelGroups.Find('CELL', Dummy) then
        if TopLevelGroups.Find('LAND', Dummy) or
           TopLevelGroups.Find('PGRD', Dummy) or
           TopLevelGroups.Find('NAVM', Dummy) or
           TopLevelGroups.Find('REFR', Dummy) or
           TopLevelGroups.Find('PGRE', Dummy) or
           TopLevelGroups.Find('PMIS', Dummy) or
           TopLevelGroups.Find('ACRE', Dummy) or
           TopLevelGroups.Find('ACHR', Dummy) or
           TopLevelGroups.Find('PHZD', Dummy) or
           TopLevelGroups.Find('PARW', Dummy) or
           TopLevelGroups.Find('PBAR', Dummy) or
           TopLevelGroups.Find('PBEA', Dummy) or
           TopLevelGroups.Find('PCON', Dummy) or
           TopLevelGroups.Find('PFLA', Dummy) then
          TopLevelGroups.Add('CELL');

      if not TopLevelGroups.Find('WRLD', Dummy) then
        if TopLevelGroups.Find('ROAD', Dummy) or
           TopLevelGroups.Find('CELL', Dummy) then
          TopLevelGroups.Add('WRLD');

      if not TopLevelGroups.Find('DIAL', Dummy) then
        if TopLevelGroups.Find('INFO', Dummy) then
          TopLevelGroups.Add('DIAL');

      if (gcVWDAsQuestChildren in xeContext.GameDefObj.Capabilities) and not TopLevelGroups.Find('QUST', Dummy) then
        if TopLevelGroups.Find('DIAL', Dummy) or
           TopLevelGroups.Find('DLBR', Dummy) or
           TopLevelGroups.Find('SCEN', Dummy) then
          TopLevelGroups.Add('QUST');
    end;

    for i := Pred(TopLevelGroups.Count) downto 0 do
      {$WARN IMPLICIT_STRING_CAST_LOSS OFF}
      if xeContext.GameDefObj.FindRecordDef(TopLevelGroups[i], MainRecordDef) then begin
      {$WARN IMPLICIT_STRING_CAST_LOSS ON}
        if MainRecordDef^.IsReference then
          PotentiallyUnfilteredRefs := True;
        //remove entries here that don't occur in top level groups, will require definitions update to have that information
      end;
  end else
    PotentiallyUnfilteredRefs := True;

  if not PotentiallyUnfilteredRefs then
    AssignPersWrldChild := False;

  FilterRequiresBaseRecord :=
    FilterByBaseEditorID or
    FilterByBaseName or
    FilterByHasVWDMesh;

  FilterRequiresReference :=
    FilterByBaseFormID or
    FilterRequiresBaseRecord or
    FilterScaledActors or
    FilterByPersistent or
    FilterByVWD or
    FilterByHasPrecombinedMesh or
    Assigned(BaseSignatures);

  FilterRequiresMainRecord :=
    FilterRequiresReference or
    FilterByEditorID or
    FilterByName or
    FilterByElementValue or
    Assigned(Signatures) or
    FilterDeleted or
    FilterScripted;

  FilterByStatus :=
    FilterByInjectStatus or
    FilterByReferencesInjectedStatus or
    FilterByNotReachableStatus;

  FilterByAnythingNotConflict :=
    FilterByStatus or
    FilterRequiresMainRecord;

  CheckFilterNode := function(aCheckConflict: Boolean): Boolean

    function IsActorBase(const aMainRecord: IwbMainRecord): Boolean;
    var
      lSignature : TwbSignature;
    begin
      lSignature := aMainRecord.BaseRecordSignature;
      Result := (lSignature = 'NPC_') or (lSignature = 'CREA') or (lSignature = 'LEVC');
    end;

    function CustomScriptFilter(MainRecord: IwbMainRecord): Boolean;
    begin
      Result :=
        Assigned(Script) and
        Script.FunctionExists('Filter') and
        Boolean(CallScriptForElement('Filter', MainRecord));
    end;

    function CheckValueRegex(const aRegex: string; const aComparisonText: string): Boolean;
    begin
      with TPerlRegEx.Create do try
        Subject := aComparisonText;
        RegEx := aRegex;
        Options := [preCaseLess, preMultiLine];
        Result := MatchAgain;
      finally
        Free;
      end;
    end;

    function CheckContainerForElementValue(const aElement: IwbElement; const aValue: string; const abRegExCheck: boolean): Boolean;
    var
      Container: IwbContainerElementRef;
      i: integer;
    begin
      Result := False;
      if not Assigned(aElement) then Exit;

      if not Supports(aElement, IwbContainerElementRef, Container) then Exit;

      if Container.ElementCount = 0 then
      begin
        if abRegExCheck then
          Result := CheckValueRegex(aValue, aElement.Value)
        else if Pos(aValue, UpperCase(aElement.Value)) > 0 then
          Result := True;
      end
      else
        for i := 0 to Pred(Container.ElementCount) do
        begin
          Result := CheckContainerForElementValue(Container.Elements[i], aValue, abRegExCheck);
          if Result then Break;
        end;
    end;

  begin
    Result := False;
    if Node.ChildCount = 0 then begin
      if nnfFilterChecked in NodeData.Flags then
        Exit;
      Include(NodeData.Flags, nnfFilterChecked);
      if
        (aCheckConflict and
          (
            (FilterConflictAll and not (NodeData.ConflictAll in FilterConflictAllSet)) or
            (FilterConflictThis and not (NodeData.ConflictThis in FilterConflictThisSet))
          )
        ) or
        (FilterByAnythingNotConflict and
          (
            (FilterByStatus and
              (
                (FilterByInjectStatus and ((nnfInjected in NodeData.Flags) <> FilterInjectStatus)) or
                (FilterByReferencesInjectedStatus and ((nnfReferencesInjected in NodeData.Flags) <> FilterReferencesInjectedStatus)) or
                (FilterByNotReachableStatus and ReachableBuild and ((nnfNotReachable in NodeData.Flags) <> FilterNotReachableStatus))
              )
            ) or

            (FilterRequiresMainRecord and
              (
                not Supports(NodeData.Element, IwbMainRecord, MainRecord) or
                (FilterRequiresReference and not (Assigned(MainRecord.Def) and MainRecord.Def.IsReference)) or
                (FilterRequiresBaseRecord and not Supports(MainRecord.BaseRecord, IwbMainRecord, BaseRecord)) or

                (FilterDeleted and not MainRecord.IsDeleted) or
                (Assigned(Signatures) and not Signatures.Find(MainRecord.Signature, Dummy)) or
                (FilterByEditorID and
                  (
                  (FilterByRegexComparison and not CheckValueRegex(FilterEditorID, MainRecord.EditorID)) or
                  (not FilterByRegexComparison and (Pos(AnsiUpperCase(FilterEditorID), AnsiUpperCase(MainRecord.EditorID)) < 1))
                  )
                ) or
                (FilterByName and
                  (
                  (FilterByRegexComparison and not CheckValueRegex(FilterName, MainRecord.DisplayName[True])) or
                  (not FilterByRegexComparison and (Pos(AnsiUpperCase(FilterName), AnsiUpperCase(MainRecord.DisplayName[True])) < 1))
                  )
                ) or
                (FilterByElementValue and not CheckContainerForElementValue(MainRecord, UpperCase(FilterElementValue), FilterByRegexComparison)) or

                (FilterRequiresReference and
                  (
                    (FilterByVWD and (MainRecord.IsVisibleWhenDistant <> FilterVWD)) or
                    (FilterByBaseFormID and (MainRecord.BaseRecordID <> FilterBaseFormID)) or
                    (Assigned(BaseSignatures) and not BaseSignatures.Find(MainRecord.BaseRecordSignature, Dummy)) or
                    (FilterScaledActors and
                      (
                        not Supports(MainRecord.RecordBySignature['XSCL'], IwbRecord, Rec) or
                        SameValue(Rec.NativeValue, 1) or
                        (ReferencesInCells and not IsActorBase(MainRecord))
                      )
                    ) or

                    (FilterRequiresBaseRecord and
                      (
                        (FilterByBaseEditorID and
                          (
                          (FilterByRegexComparison and not CheckValueRegex(FilterBaseEditorID, BaseRecord.EditorID)) or
                          (not FilterByRegexComparison and (Pos(AnsiUpperCase(FilterBaseEditorID), AnsiUpperCase(BaseRecord.EditorID)) < 1))
                          )
                        ) or
                        (FilterByBaseName and
                          (
                          (FilterByRegexComparison and not CheckValueRegex(FilterBaseName, BaseRecord.DisplayName[True])) or
                          (not FilterByRegexComparison and (Pos(AnsiUpperCase(FilterBaseName), AnsiUpperCase(BaseRecord.DisplayName[True])) < 1))
                          )
                        ) or
                        (FilterByHasVWDMesh and (BaseRecord.HasVisibleWhenDistantMesh <> FilterHasVWDMesh))
                      )
                    ) or

                    (FilterByPersistent and
                      (
                        (MainRecord.IsPersistent <> FilterPersistent) or
                        (
                          FilterUnnecessaryPersistent and
                          (
                            not IsUnnecessaryPersistent(MainRecord) or
                            (
                              FilterMasterIsTemporary and
                              (
                                not IsMasterTemporary(MainRecord) and
                                not (FilterIsMaster and MainRecord.IsMaster)
                              )
                            )
                          )
                        ) or
                        (
                          FilterPersistentPosChanged and
                          not IsPositionChanged(MainRecord)
                        )
                      )
                    ) or
                    (FilterByHasPrecombinedMesh and (MainRecord.HasPrecombinedMesh <> FilterHasPrecombinedMesh))
                  )
                ) or
                (FilterScripted and not CustomScriptFilter(MainRecord))
              )
            )
          )
        )
        then begin
        vstNav.DeleteNode(Node);
        Result := True;
      end;
    end;
  end;

  vstNav.Visible:= False;
  try
    if (FilterConflictAll and (FilterConflictAllSet = [])) or
       (FilterConflictThis and (FilterConflictThisSet = [])) or
       (FilterRequiresBaseRecord and not PotentiallyUnfilteredRefs) or
       (Assigned(Signatures) and (Signatures.Count < 1)) or
       (Assigned(BaseSignatures) and (BaseSignatures.Count < 1)) or
       (Assigned(TopLevelGroups) and (TopLevelGroups.Count < 1)) then begin
      vstNav.Clear
    end else begin
      if (Sender = mniNavFilterApplySelected) or
         (Sender = mniNavFilterForCleaningSelected) or
         (Sender = mniNavFilterConflictsSelected) then begin

        with TfrmFileSelect.Create(Self) do try
          for i := Low(Files) to High(Files) do begin
            _File := Files[i];
            CheckListBox1.Items.AddObject(_File.Name, Pointer(_File));
            _File.ResetTags;
          end;

          wbCodeBlock(procedure
          var
            SelectedNodes : TNodeArray;
            NodeData      : PNavNodeData;
            i             : Integer;
          begin
            SelectedNodes := vstNav.GetSortedSelection(True);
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
      PerformLongAction('Applying Filter', '[Pass 1] Processed Records: 0', procedure
      var
        i, j   : Integer;
        Count  : Cardinal;
        Count2 : Cardinal;
        CountUnfiltered : Cardinal;
        Master : IwbMainRecord;
      begin
        vstNav.BeginUpdate;
        try
          ReInitTree(FilterNoGameMaster or xeContext.Settings.TranslationMode, FilterFiles);

          Count := 0;
          vstNav.TreeOptions.AutoOptions := vstNav.TreeOptions.AutoOptions - [toAutoFreeOnCollapse];

          if Assigned(TopLevelGroups) then begin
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
                      if not TopLevelGroups.Find(GroupRecord.GroupLabelSignature, Dummy) then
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

                if FilterConflictOnly then
                  if (MainRecord.MasterOrSelf.OverrideCount < 2) and (Node.ChildCount = 0) then begin
                    //filter early, can't possibly have a conflict
                    vstNav.DeleteNode(Node);
                    Node := NextNode;
                    Continue;
                  end;

                if FilterOnlyOne and (Node.ChildCount = 0) then begin
                  Master := MainRecord.MasterOrSelf;
                  if Master.OverrideCount > 0 then begin
                    j := 0;
                    if not ConflictView.Hidden.IsHidden(Master) then
                      Inc(j);
                    for i := 0 to Pred(Master.OverrideCount) do
                      if not ConflictView.Hidden.IsHidden(Master.Overrides[i]) then begin
                        Inc(j);
                        if j > 1 then
                          Break;
                      end;
                    if j > 1 then begin
                      //filter early, can't possibly have a conflict
                      vstNav.DeleteNode(Node);
                      Node := NextNode;
                      Continue;
                    end;
                  end;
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

                if FilterConflictAll or FilterConflictThis or InheritConflictByParent then begin
                  ConflictLevelForMainRecord(MainRecord, NodeData.ConflictAll, NodeData.ConflictThis);
                  with NodeData^ do begin
                    OrgConflictAll  := ConflictAll;
                    OrgConflictThis := ConflictThis;
                  end;
                  if not (FlattenCellChilds and AssignPersWrldChild and (MainRecord.Signature = 'CELL')) then
                    if Node.ChildCount = 0 then
                      if (FilterConflictAll and not (NodeData.ConflictAll in FilterConflictAllSet)) or
                         (FilterConflictThis and not (NodeData.ConflictThis in FilterConflictThisSet)) then begin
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

              if not (vsVisible in Node.States) then begin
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
                for i := Low(Files) to High(Files) do
                  if Files[i].Equals(_File) then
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

          for i := Low(Files) to High(Files) do
            if (FileFiltered[i] > 0) and (FileFiltered[i] < Files[i].RecordCount) then
              wbProgress(Format('[%s] Filtered %.0n of %.0n records',
                [Files[i].FileName, Min(Files[i].RecordCount, FileFiltered[i]) + 0.0, Files[i].RecordCount + 0.0]));

          FilterApplied := True;
          lblFilterHint.Visible := True;
        finally
          vstNav.EndUpdate;
        end;
      end, True);
    end;
  finally
    Signatures.Free;
    BaseSignatures.Free;
    TopLevelGroups.Free;
    vstNav.Visible:= True;
    FilterScripted := False;
  end;
end;

procedure TfrmMain.mniNavFilterConflictsClick(Sender: TObject);
begin
  FilterConflictAll := False;
  FilterConflictThis := True;

  FilterByInjectStatus := False;
  FilterInjectStatus := False;

  FilterByNotReachableStatus := False;
  FilterNotReachableStatus := False;

  FilterByReferencesInjectedStatus := False;
  FilterReferencesInjectedStatus := False;

  FilterByEditorID := False;
  FilterEditorID := '';

  FilterByName := False;
  FilterName := '';

  FilterByBaseEditorID := False;
  FilterBaseEditorID := '';

  FilterByBaseName := False;
  FilterBaseName := '';

  FilterByElementValue := False;
  FilterElementValue := '';

  FilterScaledActors := False;

  FilterByPersistent := False;
  FilterPersistent := False;
  FilterUnnecessaryPersistent := False;
  FilterMasterIsTemporary := False;
  FilterIsMaster := False;
  FilterPersistentPosChanged := False;

  FilterDeleted := False;

  FilterByVWD := False;
  FilterVWD := False;

  FilterByHasVWDMesh := False;
  FilterHasVWDMesh := False;

  FilterByHasPrecombinedMesh := False;
  FilterHasPrecombinedMesh := False;

  FilterBySignature := False;
  FilterSignatures := '';

  FilterByBaseSignature := False;
  FilterBaseSignatures := '';

  FilterConflictAllSet := [];
  FilterConflictThisSet := [ctIdenticalToMasterWinsConflict, ctConflictWins, ctConflictLoses];

  FlattenBlocks := True;
  FlattenCellChilds := True;
  AssignPersWrldChild := True;
  InheritConflictByParent := True;

  FilterPreset := True;
  FilterNoGameMaster := xeVeryQuickShowConflicts;
  FilterConflictOnly := xeVeryQuickShowConflicts;
  try
    mniNavFilterApplyClick(Sender);
  finally
    FilterNoGameMaster := False;
    FilterConflictOnly := False;
    FilterPreset := False;
  end;
end;

procedure TfrmMain.mniNavFilterForCleaningClick(Sender: TObject);
begin
  FilterConflictAll := False;
  FilterConflictThis := False;

  FilterByInjectStatus := False;
  FilterInjectStatus := False;

  FilterByNotReachableStatus := False;
  FilterNotReachableStatus := False;

  FilterByReferencesInjectedStatus := False;
  FilterReferencesInjectedStatus := False;

  FilterByEditorID := False;
  FilterEditorID := '';

  FilterByName := False;
  FilterName := '';

  FilterByBaseEditorID := False;
  FilterBaseEditorID := '';

  FilterByBaseName := False;
  FilterBaseName := '';

  FilterByElementValue := False;
  FilterElementValue := '';

  FilterScaledActors := False;

  FilterByPersistent := False;
  FilterPersistent := False;
  FilterUnnecessaryPersistent := False;
  FilterMasterIsTemporary := False;
  FilterIsMaster := False;
  FilterPersistentPosChanged := False;

  FilterDeleted := False;

  FilterByVWD := False;
  FilterVWD := False;

  FilterByHasVWDMesh := False;
  FilterHasVWDMesh := False;

  FilterByHasPrecombinedMesh := False;
  FilterHasPrecombinedMesh := False;

  FilterBySignature := False;
  FilterSignatures := '';

  FilterByBaseSignature := False;
  FilterBaseSignatures := '';

  FilterConflictAllSet := [];
  FilterConflictThisSet := [];

  FlattenBlocks := False;
  FlattenCellChilds := False;
  AssignPersWrldChild := False;
  InheritConflictByParent := True;

  DisableConflictViewModes;

  FilterPreset := True;
  try
    mniNavFilterApplyClick(Sender);
  finally
    FilterPreset := False;
  end;
end;

procedure TfrmMain.mniNavFilterForOnlyOneClick(Sender: TObject);
begin
  FilterConflictAll := False;
  FilterConflictThis := False;

  FilterByInjectStatus := False;
  FilterInjectStatus := False;

  FilterByNotReachableStatus := False;
  FilterNotReachableStatus := False;

  FilterByReferencesInjectedStatus := False;
  FilterReferencesInjectedStatus := False;

  FilterByEditorID := False;
  FilterEditorID := '';

  FilterByName := False;
  FilterName := '';

  FilterByBaseEditorID := False;
  FilterBaseEditorID := '';

  FilterByBaseName := False;
  FilterBaseName := '';

  FilterByElementValue := False;
  FilterElementValue := '';

  FilterScaledActors := False;

  FilterByPersistent := False;
  FilterPersistent := False;
  FilterUnnecessaryPersistent := False;
  FilterMasterIsTemporary := False;
  FilterIsMaster := False;
  FilterPersistentPosChanged := False;

  FilterDeleted := False;

  FilterByVWD := False;
  FilterVWD := False;

  FilterByHasVWDMesh := False;
  FilterHasVWDMesh := False;

  FilterByHasPrecombinedMesh := False;
  FilterHasPrecombinedMesh := False;

  FilterBySignature := False;
  FilterSignatures := '';

  FilterByBaseSignature := False;
  FilterBaseSignatures := '';

  FilterConflictAllSet := [];
  FilterConflictThisSet := [];

  FlattenBlocks := False;
  FlattenCellChilds := False;
  AssignPersWrldChild := False;
  InheritConflictByParent := True;

  DisableConflictViewModes;

  FilterPreset := True;
  FilterOnlyOne := True;
  try
    mniNavFilterApplyClick(Sender);
  finally
    FilterOnlyOne := False;
    FilterPreset := False;
  end;
end;

procedure TfrmMain.mniNavOptionsClick(Sender: TObject);

  function ConflictSettings: string;
  begin
    Result := Format('%d %d %d %d %d %d', [Ord(wbHideUnused), Ord(xeContext.Settings.HideIgnored),
      Ord(xeContext.Settings.HideNeverShow), Ord(wbActorTemplateHide), Ord(wbSortFLST), Ord(ConflictView.AlignArrayElements)]);
  end;

var
  ct: TConflictThis;
  ca: TConflictAll;
  PatronSet: Boolean;
  lConflictSettings: string;
  lActorTemplateHide: Boolean;
begin
  lConflictSettings := ConflictSettings;
  lActorTemplateHide := wbActorTemplateHide;
  with TfrmOptions.Create(Self) do try
    pnlFontRecords.Font := vstNav.Font;
    pnlFontMessages.Font := mmoMessages.Font;
    pnlFontViewer.Font := Self.Font; LoadFont(Settings, 'UI', 'FontViewer', pnlFontViewer.Font);
    if xeContext.Settings.TranslationMode then begin
      cbHideUnused.Visible := False;
      cbHideIgnored.Visible := False;
      cbHideNeverShow.Visible := False;
    end else begin
      cbHideUnused.Checked := wbHideUnused;
      cbHideIgnored.Checked := xeContext.Settings.HideIgnored;
      cbHideNeverShow.Checked := xeContext.Settings.HideNeverShow;
    end;
    cbActorTemplateHide.Checked := wbActorTemplateHide;
    cbLoadBSAs.Checked := xeContext.Settings.LoadBSAs;
    cbSortFLST.Checked := wbSortFLST;
    cbSortINFO.Checked := xeContext.Settings.SortINFO;
    cbFillPNAM.Checked := xeContext.Settings.FillPNAM;
    cbWriteOffsetData.Checked := xeContext.Settings.WriteOffsetData;
    cbAllowCompactHasInjected.Checked := xeContext.Settings.AllowCompactInjected;
    cbAllowCompactRenumberInjected.Checked := xeContext.Settings.AllowCompactRenumberInjected;
    cbFocusAddedElement.Checked := wbFocusAddedElement;
    cbRequireCtrlForDblClick.Checked := wbRequireCtrlForDblClick;
    cbShowFlagEnumValue.Checked := ShowFlagEnumValue;
    cbShowGroupRecordCount.Checked := wbShowGroupRecordCount;
    cbShowFileFlags.Checked := wbShowFileFlags;
    sedAutoCompareSelectedLimit.Value := wbAutoCompareSelectedLimit;
    sedNavChangeDelay.Value := tmrPendingSetActive.Interval;
    cbSimpleRecords.Checked := xeContext.GameDefObj.DefineOptions.SimpleRecords;
    cbDecodeTexture.Checked := xeContext.GameDefObj.DefineOptions.DecodeTextureHashes;
    cbClampFormID.Checked := xeContext.Settings.ClampFormID;
    cbResetModifiedOnSave.Checked := xeContext.Settings.ResetModifiedOnSave;
    cbAlwaysSaveOnam.Checked := xeContext.Settings.AlwaysSaveOnam or xeContext.Settings.AlwaysSaveOnamForce;
    if xeContext.Settings.AlwaysSaveOnamForce then
      cbAlwaysSaveOnam.Enabled := False;
    cbAlignArrayElements.Checked := ConflictView.AlignArrayElements;
    cbManualCleaningHide.Checked := wbManualCleaningHide;
    cbManualCleaningAllow.Checked := wbManualCleaningAllow;
    cbConvertIntFormID.Checked := xeContext.Settings.ConvertIntFormID;
    CollapseOptions := xeContext.GameDefObj.DefineOptions.Collapse;
    cbCollapseBenignArray.Checked := wbCollapseBenignArray;
    cbShrinkButtons.Checked := wbShrinkButtons;
    edColumnWidth.Text := IntToStr(ColumnWidth);
    edRowHeight.Text := IntToStr(RowHeight);
    cbShowUnsavedHint.Checked := ShowUnsavedHint;
    //cbIKnow.Checked := wbIKnowWhatImDoing;
    cbShowTip.Checked := wbShowTip;
    cbPatron.Checked := wbPatron;
    cbNoGitHubCheck.Checked := wbNoGitHubCheck;
    cbNoNexusModsCheck.Checked := wbNoNexusModsCheck;
    cbTrackAllEditorID.Checked := xeContext.Settings.TrackAllEditorID;
    cbUDRSetXESP.Checked := xeContext.Settings.UDRSetXESP;
    cbUDRSetScale.Checked := xeContext.Settings.UDRSetScale;
    edUDRSetScaleValue.Text := FloatToStrF(xeContext.Settings.UDRSetScaleValue, ffFixed, 99, wbFloatDigits);
    cbUDRSetZ.Checked := xeContext.Settings.UDRSetZ;
    edUDRSetZValue.Text := FloatToStrF(xeContext.Settings.UDRSetZValue, ffFixed, 99, wbFloatDigits);
    cbUDRSetMSTT.Checked := xeContext.Settings.UDRSetMSTT;
    edUDRSetMSTTValue.Text := IntToHex(xeContext.Settings.UDRSetMSTTValue, 8);
    _Files := @Files;

    if ShowModal <> mrOK then
      Exit;

    if wbThemesSupported then begin
      TStyleManager.TrySetStyle(GetSelectedTheme, False);
      ApplySpreadsheetColor;
    end;
    ApplyViewHeaderColor;

    vstNav.Font := pnlFontRecords.Font;
    vstView.Font := pnlFontRecords.Font;
    lblPath.Font := pnlFontRecords.Font;
    ApplyPathColor;
    //pnlTop.Height := Abs(lblPath.Font.Height) + Trunc(20 * (GetCurrentPPIScreen/PixelsPerInch));
    mmoMessages.Font := pnlFontMessages.Font;
    if not xeContext.Settings.TranslationMode then begin
      wbHideUnused := cbHideUnused.Checked;
      xeContext.Settings.HideIgnored := cbHideIgnored.Checked;
      xeContext.Settings.HideNeverShow := cbHideNeverShow.Checked;
    end;
    wbActorTemplateHide := cbActorTemplateHide.Checked;
    xeContext.Settings.LoadBSAs := cbLoadBSAs.Checked;
    wbSortFLST := cbSortFLST.Checked;
    xeContext.Settings.SortINFO := cbSortINFO.Checked;
    xeContext.Settings.FillPNAM := cbFillPNAM.Checked;
    xeContext.Settings.WriteOffsetData := cbWriteOffsetData.Checked;
    xeContext.Settings.AllowCompactInjected := cbAllowCompactHasInjected.Checked;
    xeContext.Settings.AllowCompactRenumberInjected := cbAllowCompactRenumberInjected.Checked;
    wbFocusAddedElement := cbFocusAddedElement.Checked;
    wbRequireCtrlForDblClick := cbRequireCtrlForDblClick.Checked;
    if ShowFlagEnumValue <> cbShowFlagEnumValue.Checked then begin
      ShowFlagEnumValue := cbShowFlagEnumValue.Checked;
      vstView.Invalidate;
      vstSpreadSheetWeapon.Invalidate;
      vstSpreadSheetArmor.Invalidate;
      vstSpreadSheetAmmo.Invalidate;
    end;
    wbShowGroupRecordCount := cbShowGroupRecordCount.Checked;
    wbShowFileFlags := cbShowFileFlags.Checked;
    wbAutoCompareSelectedLimit := sedAutoCompareSelectedLimit.Value;
    tmrPendingSetActive.Interval := sedNavChangeDelay.Value;
    xeContext.GameDefObj.DefineOptions.SimpleRecords := cbSimpleRecords.Checked;
    xeContext.GameDefObj.DefineOptions.DecodeTextureHashes := cbDecodeTexture.Checked;
    xeContext.Settings.ClampFormID := cbClampFormID.Checked;
    xeContext.Settings.ResetModifiedOnSave := cbResetModifiedOnSave.Checked;
    xeContext.Settings.AlwaysSaveOnam := cbAlwaysSaveOnam.Checked or xeContext.Settings.AlwaysSaveOnamForce;
    ConflictView.AlignArrayElements := cbAlignArrayElements.Checked;
    wbManualCleaningHide := cbManualCleaningHide.Checked;
    wbManualCleaningAllow := cbManualCleaningAllow.Checked;
    xeContext.Settings.ConvertIntFormID := cbConvertIntFormID.Checked;
    xeContext.GameDefObj.DefineOptions.Collapse := CollapseOptions;
    wbCollapseBenignArray := cbCollapseBenignArray.Checked;
    if ConflictSettings <> lConflictSettings then begin
      ResetAllConflict;
      if wbActorTemplateHide <> lActorTemplateHide then
        ResetConflictOfAllFiles;
    end;
    vstNav.Invalidate;
    if (wbShrinkButtons <> cbShrinkButtons.Checked) then
      if cbShrinkButtons.Checked then ShrinkButtons else ExpandButtons;
    wbShrinkButtons := cbShrinkButtons.Checked;
    ColumnWidth := StrToIntDef(edColumnWidth.Text, ColumnWidth);
    RowHeight := StrToIntDef(edRowHeight.Text, RowHeight);
    SetDefaultNodeHeight(Trunc(RowHeight * (GetCurrentPPIScreen / PixelsPerInch)));
    ShowUnsavedHint := cbShowUnsavedHint.Checked;
    //wbIKnowWhatImDoing := cbIKnow.Checked;
    wbShowTip := cbShowTip.Checked;
    PatronSet := cbPatron.Checked and not wbPatron;
    wbPatron := cbPatron.Checked;
    wbNoGitHubCheck := cbNoGitHubCheck.Checked;
    wbNoNexusModsCheck := cbNoNexusModsCheck.Checked;
    xeContext.Settings.TrackAllEditorID := cbTrackAllEditorID.Checked;
    xeContext.Settings.UDRSetXESP := cbUDRSetXESP.Checked;
    xeContext.Settings.UDRSetScale := cbUDRSetScale.Checked;
    xeContext.Settings.UDRSetScaleValue := StrToFloatDef(edUDRSetScaleValue.Text, xeContext.Settings.UDRSetScaleValue);
    xeContext.Settings.UDRSetZ := cbUDRSetZ.Checked;
    xeContext.Settings.UDRSetZValue := StrToFloatDef(edUDRSetZValue.Text, xeContext.Settings.UDRSetZValue);
    xeContext.Settings.UDRSetMSTT := cbUDRSetMSTT.Checked;
    xeContext.Settings.UDRSetMSTTValue := StrToInt64Def('$' + edUDRSetMSTTValue.Text, xeContext.Settings.UDRSetMSTTValue);

    if PatronSet then
      ShowDeveloperMessage(True);

    SaveFont(Settings, 'UI', 'FontRecords', vstNav.Font);
    SaveFont(Settings, 'UI', 'FontMessages', mmoMessages.Font);
    SaveFont(Settings, 'UI', 'FontViewer', pnlFontViewer.Font);
    Settings.WriteBool('Options', 'ShowUnsavedHint', ShowUnsavedHint);
    if not xeContext.Settings.TranslationMode then begin
      Settings.WriteBool('Options', 'HideUnused', wbHideUnused);
      Settings.WriteBool('Options', 'HideIgnored', xeContext.Settings.HideIgnored);
      Settings.WriteBool('Options', 'HideNeverShow', xeContext.Settings.HideNeverShow);
    end;
    Settings.WriteBool('Options', 'ActorTemplateHide', wbActorTemplateHide);
    Settings.WriteBool('Options', 'LoadBSAs', xeContext.Settings.LoadBSAs);
    Settings.WriteBool('Options', 'SortFLST2', wbSortFLST);
    Settings.WriteBool('Options', 'SortINFO', xeContext.Settings.SortINFO);
    Settings.WriteBool('Options', 'FillPNAM', xeContext.Settings.FillPNAM);
    Settings.WriteBool('Options', 'WriteOffsetData2', xeContext.Settings.WriteOffsetData);
    Settings.WriteBool('Options', 'AllowCompactInjected', xeContext.Settings.AllowCompactInjected);
    Settings.WriteBool('Options', 'AllowCompactRenumberInjected', xeContext.Settings.AllowCompactRenumberInjected);
    Settings.WriteBool('Options', 'FocusAddedElement', wbFocusAddedElement);
    Settings.WriteBool('Options', 'RequireCtrlForDblClick', wbRequireCtrlForDblClick);
    Settings.WriteBool('Options', 'ShowFlagEnumValue', ShowFlagEnumValue);
    Settings.WriteBool('Options', 'ShowGroupRecordCount', wbShowGroupRecordCount);
    Settings.WriteBool('Options', 'ShowFileFlags', wbShowFileFlags);
    Settings.WriteInteger('Options', 'AutoCompareSelectedLimit', wbAutoCompareSelectedLimit);
    Settings.WriteInteger('Options', 'NavChangeDelay', tmrPendingSetActive.Interval);
    Settings.WriteBool('Options', 'SimpleRecords', xeContext.GameDefObj.DefineOptions.SimpleRecords);
    Settings.WriteBool('Options', 'DecodeTextureHashes2', xeContext.GameDefObj.DefineOptions.DecodeTextureHashes);{changed name to enforce new default value}
    Settings.WriteBool('Options', 'ClampFormID', xeContext.Settings.ClampFormID);
    Settings.WriteBool('Options', 'ResetModifiedOnSave', xeContext.Settings.ResetModifiedOnSave);
    Settings.WriteBool('Options', 'AlwaysSaveOnam', xeContext.Settings.AlwaysSaveOnam or xeContext.Settings.AlwaysSaveOnamForce);
    Settings.WriteBool('Options', 'AlignArrayElements', ConflictView.AlignArrayElements);
    Settings.WriteBool('Options', 'ManualCleaningHide', wbManualCleaningHide);
    Settings.WriteBool('Options', 'ManualCleaningAllow', wbManualCleaningAllow);
    Settings.WriteBool('Options', 'ConvertIntFormID', xeContext.Settings.ConvertIntFormID);
    for var lCollapse in TwbGameDefineOptions.CheckableCollapse do
      Settings.WriteBool('Options', TwbGameDefineOptions.CollapseSettingsKey(lCollapse), lCollapse in xeContext.GameDefObj.DefineOptions.Collapse);
    Settings.WriteBool('Options', 'CollapseBenignArray', wbCollapseBenignArray);
    Settings.WriteBool('Options', 'ShrinkButtons', wbShrinkButtons);
    Settings.WriteInteger('Options', 'ColumnWidth', ColumnWidth);
    Settings.WriteInteger('Options', 'RowHeight', RowHeight);
    //Settings.WriteBool('Options', 'IKnowWhatImDoing', wbIKnowWhatImDoing);
    Settings.WriteBool('Options', 'TrackAllEditorID', xeContext.Settings.TrackAllEditorID);
    Settings.WriteBool('Options', 'ShowTip', wbShowTip);
    Settings.WriteBool('Options', 'Patron', wbPatron);
    Settings.WriteBool('Options', 'NoGitHubCheck', wbNoGitHubCheck);
    Settings.WriteBool('Options', 'NoNexusModsCheck', wbNoNexusModsCheck);
    Settings.WriteBool('Options', 'UDRSetXESP', xeContext.Settings.UDRSetXESP);
    Settings.WriteBool('Options', 'UDRSetScale', xeContext.Settings.UDRSetScale);
    Settings.WriteFloat('Options', 'UDRSetScaleValue', xeContext.Settings.UDRSetScaleValue);
    Settings.WriteBool('Options', 'UDRSetZ', xeContext.Settings.UDRSetZ);
    Settings.WriteFloat('Options', 'UDRSetZValue', xeContext.Settings.UDRSetZValue);
    Settings.WriteBool('Options', 'UDRSetMSTT', xeContext.Settings.UDRSetMSTT);
    Settings.WriteInteger('Options', 'UDRSetMSTTValue', xeContext.Settings.UDRSetMSTTValue);
    for ct := Low(TConflictThis) to High(TConflictThis) do
      Settings.WriteInteger('ColorConflictThis', GetEnumName(TypeInfo(TConflictThis), Integer(ct)), Integer(wbColorConflictThis[ct]));
    for ca := Low(TConflictAll) to High(TConflictAll) do
      Settings.WriteInteger('ColorConflictAll', GetEnumName(TypeInfo(TConflictAll), Integer(ca)), Integer(wbColorConflictAll[ca]));

    Settings.UpdateFile;
  finally
    Free;
  end;
end;

procedure TfrmMain.mniNavOtherCodeSiteLoggingClick(Sender: TObject);
begin
  {$IFDEF USE_CODESITE}
  mniNavOtherCodeSiteLogging.Checked := not mniNavOtherCodeSiteLogging.Checked;
  if mniNavOtherCodeSiteLogging.Checked then
    wbBeginCodeSiteLogging
  else
    wbEndCodeSiteLogging;
  {$ELSE}
  mniNavOtherCodeSiteLogging.Visible := False;
  mniNavOtherCodeSiteLogging.Enabled := False;
  {$ENDIF}
end;

procedure TfrmMain.mniViewNextMemberClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not EditWarn then
        Exit;

      ViewFocusedElement := Element.NextMember;
      EditFocusedViewElement := False;
      PostResetActiveTree;
    end;
  end;
end;

function TfrmMain.NodeDatasForMainRecord(const aMainRecord: IwbMainRecord): TDynViewNodeDatas;
begin
  Assert(xeContext.LoaderDone);
  Result := ConflictView.NodeDatasForMainRecord(aMainRecord, Files);
end;

procedure TfrmMain.PerformActionOnSelectedFiles(const aDesc: string; const aAction: TProc<IwbFile>);
var
  Nodes                       : TNodeArray;
  NodeData                    : PNavNodeData;
  _File                       : IwbFile;
  i, j                        : Integer;
  Files                       : TwbFiles;
begin
  UserWasActive := True;

  Nodes := vstNav.GetSortedSelection(True);
  SetLength(Files, Length(Nodes));
  j := 0;
  for i := Low(Nodes) to High(Nodes) do begin
    NodeData := vstNav.GetNodeData(Nodes[i]);
    if Assigned(NodeData) and Supports(NodeData.Element, IwbFile, _File) then
      if _File.IsEditable then begin
        Files[j] := _File;
        Inc(j);
      end;
  end;
  SetLength(Files, j);

  if Length(Files) > 0 then begin
    if not EditWarn then
      Exit;
    PerformLongAction(aDesc, '', procedure
    var
      i: Integer;
    begin
      for i := Low(Files) to High(Files) do
        aAction(Files[i]);
    end);
  end;
end;

function TfrmMain.PerformDrop(TargetTree    : TBaseVirtualTree;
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

function TfrmMain.PerformDrop(const TargetElement      : IwbElement;
                                    TargetIndex        : Integer;
                                    AlignedMemoryIndex : Integer;
                                    TargetCell         : TViewNodeData;
                              const SourceElement      : IwbElement)
                                                       : Boolean;
var
  NewElement         : IwbElement;
begin
  Result := False;

  if SourceElement.Equals(TargetElement) then
    Exit;

  if not TranslationAllowsDrop(TargetElement, TargetIndex, SourceElement) then
    Exit;

  if not EditWarn then
    Exit;

  if not AddRequiredMasters(TargetElement, TargetIndex, SourceElement) then
    Exit;

  vstView.BeginUpdate;
  try
    if AlignedMemoryIndex >= 0 then
      NewElement := wbConflictAssignAligned(TargetElement as IwbContainerElementRef, TargetIndex, AlignedMemoryIndex, SourceElement, False)
    else
      NewElement := TargetElement.Assign(TargetIndex, SourceElement, False);

    TargetCell.UpdateRefs;
    ViewFocusedElement := NewElement;
    EditFocusedViewElement := False;
    NewElement := nil;
    Result := True;
  finally
    vstView.EndUpdate;
  end;
end;

procedure TfrmMain.PerformLongAction(const aDesc, aProgress: string; const aAction: TProc; aCancelable: Boolean);
var
  HadTick      : Boolean;
  HadLastMsg   : Boolean;
  WasEnabled   : Boolean;
  PrevCaption  : string;
  PrevAction   : string;
  PrevProgress : string;
  PrevLocalStartTime   : TDateTime;
  s: string;
begin
  PrevLocalStartTime := wbLocalStartTime;
  wbLocalStartTime := Now;
  if wbShowStartTime < 1 then
    wbStartTime := wbLocalStartTime;
  WasEnabled := pnlClient.Enabled;
  HadTick := wbCurrentTick > 0;
  HadLastMsg := wbLastMessageAt > 0;

  wbCurrentTick := GetTickCount64;
  if not HadLastMsg then
    wbLastMessageAt := wbCurrentTick;
  Inc(wbShowStartTime);
  UpdateCaption;
  PrevCaption := Caption;
  Inc(wbShowCaption);
  PrevAction := wbCurrentAction;
  PrevProgress := wbCurrentProgress;
  pnlClient.Enabled := False;
  UpdatePnlCancelVisible;
  Inc(LongActionDepth);
  if aCancelable then
    Inc(CancelableLongActionDepth);
  try
    pgMain.ActivePage := tbsMessages;
    if aDesc <> '' then
      wbCurrentAction := aDesc;
    if aProgress <> '' then
      wbCurrentProgress := aProgress;
    if aDesc <> '' then
      wbProgress('Start: ' + aDesc);
    try
      aAction;
    except
      on E: EAbort do begin
        if aDesc <> '' then
          wbProgress('Aborted: ' + aDesc);
        raise;
      end;
      on E: Exception do begin
        if wbCurrentAction <> '' then
          wbProgress('Error during ' + wbCurrentAction + ': ' + E.Message)
        else if aDesc <> '' then
          wbProgress('Error during ' + aDesc + ': ' + E.Message)
        else
          wbProgress('Error: ' + E.Message);
        raise;
      end;
    end;
    if aDesc <> '' then begin
      s := 'Done: ' + aDesc;
      if wbCurrentProgress <> '' then
        s := s + ', ' + wbCurrentProgress;
      s := s + ', Elapsed Time: ' + wbFormatElapsedTime( Now - wbLocalStartTime);
      wbProgress(s);
    end;
  finally
    if aCancelable then
      Dec(CancelableLongActionDepth);
    Dec(LongActionDepth);
    pnlClient.Enabled := WasEnabled;
    UpdatePnlCancelVisible;
    wbCurrentAction := PrevAction;
    wbCurrentProgress := PrevProgress;
    Dec(wbShowStartTime);
    Dec(wbShowCaption);
    if HadTick then
      wbCurrentTick := GetTickCount64
    else
      wbCurrentTick := 0;
    if not HadLastMsg then
      wbLastMessageAt := 0;
    wbLocalStartTime := PrevLocalStartTime;
    if wbShowCaption = 0 then
      Caption := Application.Title
    else
      UpdateCaption;
      //Caption := PrevCaption;
  end;
end;

procedure TfrmMain.pgMainChange(Sender: TObject);
begin
  if not ((pgMain.ActivePage = tbsWEAPSpreadsheet) or
      (pgMain.ActivePage = tbsAMMOSpreadsheet) or
      (pgMain.ActivePage = tbsARMOSpreadsheet)) then
        pnlNav.Show;
  if pgMain.ActivePage = tbsReferencedBy then begin
    if vstReferencedBy.Tag <> ReferencedByAllItems.Count then begin
      vstReferencedBy.BeginUpdate;
      try
        if Assigned(ActiveMaster) then begin
          vstReferencedBy.Tag := ActiveMaster.ReferencedByCount;
          PopulateReferencedByListData(ActiveMaster);
          ApplyReferencedByFilter;
        end else
          vstReferencedBy.Tag := 0;
      finally
        vstReferencedBy.EndUpdate;
      end;
    end;
  end else if pgMain.ActivePage = tbsView then
    CheckViewForChange;
end;

procedure TfrmMain.pmuBtnMenuPopup(Sender: TObject);
begin
  mniBtnShrinkButtons.Checked := wbShrinkButtons;
end;

procedure TfrmMain.pmuMainPopup(Sender: TObject);
var
  sl       : TStringList;
  i        : Integer;
  MenuItem : TMenuItem;
begin
  var lGameDef := xeContext.GameDefObj;
  jbhSave.CancelHint;

  mniMainLocalization.Visible := (lGameDef.IsSkyrim or lGameDef.IsFallout4 or lGameDef.IsFallout76 or lGameDef.IsStarfield);

  if lGameDef.IsSkyrim or lGameDef.IsFallout4 or lGameDef.IsFallout76 or lGameDef.IsStarfield then begin
    mniMainLocalizationLanguage.Clear;
    sl := TStringList.Create;
    try
      xeContext.LocalizationHandler.AvailableLanguages(sl);
      for i := 0 to Pred(sl.Count) do begin
        MenuItem := TMenuItem.Create(mniMainLocalizationLanguage);
        MenuItem.Caption := sl[i];
        MenuItem.RadioItem := true;
        if SameText(sl[i], xeContext.Settings.Language) then
          MenuItem.Checked := true;
        MenuItem.OnClick := mniMainLocalizationLanguageClick;
        mniMainLocalizationLanguage.Add(MenuItem);
      end;
    finally
      sl.Free;
    end;
  end;

  mniMainPluggyLink.Visible := (lGameDef.GameMode = gmTES4) or FileExists(xeContext.Settings.DataPath + 'xEdit\xEditLink.ini');
  if lGameDef.GameMode <> gmTES4 then
    mniMainPluggyLink.Caption := 'GameLink';
  mniMainPluggyLink.Checked := PluggyLinkState <> plsNone;

  mniMainPluggyLinkDisabled.Visible := mniMainPluggyLink.Visible;
  mniMainPluggyLinkReference.Visible := mniMainPluggyLink.Visible;
  mniMainPluggyLinkBaseObject.Visible := mniMainPluggyLink.Visible;
  mniMainPluggyLinkInventory.Visible := mniMainPluggyLink.Visible and (lGameDef.GameMode = gmTES4);
  mniMainPluggyLinkSpell.Visible := mniMainPluggyLink.Visible and (lGameDef.GameMode = gmTES4);
  mniMainPluggyLinkEnchantment.Visible := mniMainPluggyLink.Visible and (lGameDef.GameMode = gmTES4);

  mniMainSave.Visible := xeContext.Settings.EditAllowed and not xeContext.Settings.DontSave;
end;

procedure TfrmMain.pmuNavHeaderPopupPopup(Sender: TObject);
begin
  mniNavHeaderINFO.Visible := xeContext.Settings.SortINFO;
end;

procedure TfrmMain.pmuNavPopup(Sender: TObject);
var
  NodeData                    : PNavNodeData;
  Element                     : IwbElement;
  Container                   : IwbContainerElementRef;
  AddList                     : TDynStrings;
  MenuItem                    : TMenuItem;
  MainRecord                  : IwbMainRecord;
  _File                       : IwbFile;
  i                           : Integer;
  Nodes                       : TNodeArray;
begin
  var lGameDef := xeContext.GameDefObj;
  mniNavTest.Visible := DebugHook <> 0;

  {$IFNDEF USE_CODESITE}
  mniNavOtherCodeSiteLogging.Visible := False;
  mniNavOtherCodeSiteLogging.Enabled := False;
  {$ENDIF}

  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if Assigned(NodeData) then
    Element := NodeData.Element;

  mniNavHidden.Visible := Assigned(Element);
  mniNavHidden.Checked := Assigned(Element) and ConflictView.Hidden.Contains(Element);

  mniNavChangeFormID.Visible :=
    not xeContext.Settings.TranslationMode and
    xeContext.Settings.EditAllowed and
    Assigned(Element) and
    (Element.ElementType = etMainRecord) and
    ((Element as IwbMainRecord).Signature <> 'TES4') and
    Element.IsEditable;
//  if mniNavChangeFormID.Visible then
//    with Element as IwbMainRecord do
//      mniNavChangeFormID.Visible :=
//        {(Signature <> 'CELL') and (Signature <> 'WRLD') {and (Signature <> 'DIAL')};

  var lChangeNameRecord: IwbMainRecord;
  var lChangeNameIdentity, lChangeNameText: string;
  mniNavChangeName.Visible := not ChangeNameActive and ChangeNameGates(lChangeNameRecord) and
    (lChangeNameRecord.NameChangeRefusal(lChangeNameIdentity, False, lChangeNameText) = ncrNone);

  mniNavRenumberFormIDsFrom.Visible :=
    not xeContext.Settings.TranslationMode and
    xeContext.Settings.EditAllowed and
    Assigned(Element) and
    (Element.ElementType = etFile) and
    Element.IsEditable;

  mniNavCompactFormIDs.Caption := 'Compact FormIDs for ' + lGameDef.Identity.LightName;
  mniNavCompactFormIDs.Visible :=
    mniNavRenumberFormIDsFrom.Visible and
    lGameDef.IsLightSupported and
    Supports(Element, IwbFile, _File) and
    not (_File.IsLight or _File.IsUpdate);

  mniNavCompactFormIDsMedium.Visible :=
    mniNavRenumberFormIDsFrom.Visible and
    lGameDef.IsMediumSupported and
    Supports(Element, IwbFile, _File) and
    _File.HasLoadOrderFileID and
    _File.LoadOrderFileID.IsFullSlot and
    not (_File.IsLight or _File.IsMedium or _File.IsUpdate);

  mniNavRenumberFormIDsInject.Visible :=
    mniNavRenumberFormIDsFrom.Visible and
    Supports(Element, IwbFile, _File) and
    (_File.MasterCount[True] > 0);

  var lMergeMasters: TArray<IwbFile>;
  mniNavMergeIntoMaster.Visible := Assigned(MergeIntoMasterSource(lMergeMasters));

  mniNavChangeReferencingRecords.Visible :=
    not xeContext.Settings.TranslationMode and
    xeContext.Settings.EditAllowed and
    Assigned(Element) and
    (Element.ElementType = etMainRecord) and
    ((Element as IwbMainRecord).MasterOrSelf.ReferencedByCount > 0);

  var lEditCommands :=
    not xeContext.Settings.TranslationMode and
    xeContext.Settings.EditAllowed and
    Assigned(Element);

  mniNavCheckForErrors.Visible :=
    not xeContext.Settings.TranslationMode and
    (xeContext.Settings.EditAllowed or lGameDef.IsMorrowind) and
    Assigned(Element);

  mniNavCheckForCircularLeveledLists.Visible :=
    mniNavCheckForErrors.Visible;

  mniNavSetVWDAuto.Visible := lEditCommands and lGameDef.IsOblivion;
  mniNavSetVWDAutoInto.Visible := lEditCommands and lGameDef.IsOblivion;
  mniNavLOManagersDirtyInfo.Visible := lEditCommands and (Length(LOOTPluginInfos) <> 0);

  if wbManualCleaningAllow then begin
    mniNavFilterForCleaning.Visible := True;
    mniNavFilterForCleaningSelected.Visible := True;
    mniNavRemoveIdenticalToMaster.Visible := lEditCommands;
    mniNavUndeleteAndDisableReferences.Visible := lEditCommands and not (gcReferencesEmbeddedInCell in lGameDef.Capabilities);

    mniNavFilterForCleaningObsolete.Visible := False;
    mniNavFilterForCleaningSelectedObsolete.Visible := False;
    mniNavRemoveIdenticalToMasterObsolete.Visible := False;
    mniNavUndeleteAndDisableReferencesObsolete.Visible := False;
  end else begin
    mniNavFilterForCleaning.Visible := False;
    mniNavFilterForCleaningSelected.Visible := False;
    mniNavRemoveIdenticalToMaster.Visible := False;
    mniNavUndeleteAndDisableReferences.Visible := False;

    mniNavFilterForCleaningObsolete.Visible := not wbManualCleaningHide;
    mniNavFilterForCleaningSelectedObsolete.Visible := not wbManualCleaningHide;
    mniNavRemoveIdenticalToMasterObsolete.Visible := (not wbManualCleaningHide) and lEditCommands;
    mniNavUndeleteAndDisableReferencesObsolete.Visible := (not wbManualCleaningHide) and lEditCommands and
      not (gcReferencesEmbeddedInCell in lGameDef.Capabilities);
  end;

  mniNavRemove.Visible :=
    not xeContext.Settings.TranslationMode and
    xeContext.Settings.EditAllowed and
    (Length(RemovableSelection(nil)) > 0);
  mniNavMarkModified.Visible :=
    not xeContext.Settings.TranslationMode and
    xeContext.Settings.EditAllowed and
    (Length(EditableSelection(nil)) > 0);
  mniNavApplyFixups.Visible := mniNavMarkModified.Visible and not wbSpeedOverMemory;

  mniNavCompareTo.Visible := Supports(Element, IwbFile);
  mniNavCreateDeltaPatch.Visible := not xeContext.Settings.TranslationMode and Supports(Element, IwbFile);
  mniNavAddMasters.Visible := lEditCommands and Supports(Element, IwbFile);
  mniNavSortMasters.Visible := mniNavAddMasters.Visible;
  mniNavCleanMasters.Visible := mniNavAddMasters.Visible and not lGameDef.IsMorrowind;
  mniNavBatchChangeReferencingRecords.Visible := mniNavAddMasters.Visible;
  mniNavApplyScript.Visible := lEditCommands;
  mniNavGenerateLOD.Visible := mniNavCompareTo.Visible and (lGameDef.GameMode in [gmTES4, gmFO3, gmFNV, gmTES5, gmEnderal, gmTES5VR, gmSSE, gmEnderalSE, gmFO4, gmFO4VR]);

  mniNavAdd.Clear;
  pmuNavAdd.Items.Clear;

  var lItemCount := 0;
  var lAddToMni := mniNavAdd;
  if not xeContext.Settings.TranslationMode and xeContext.Settings.EditAllowed then
    if Supports(Element, IwbContainerElementRef, Container) then
      if Container.IsElementEditable(nil) then begin
        AddList := Container.GetAddList;
        for i := Low(AddList) to High(AddList) do begin
          MenuItem := TMenuItem.Create(lAddToMni);
          MenuItem.Caption := AddList[i];
          MenuItem.OnClick := mniNavAddClick;
          lAddToMni.Add(MenuItem);
          Inc(lItemCount);
          if (lItemCount > 29) and ((High(AddList)-i) > 1) then begin
            MenuItem := TMenuItem.Create(lAddToMni);
            MenuItem.Caption := 'More...';
            lAddToMni.Insert(0, MenuItem);
            lAddToMni := MenuItem;
            lItemCount := 0;
          end;
        end;
      end;

  mniNavAdd.Visible := mniNavAdd.Count > 0;

  var IsMainRecord := Supports(Element, IwbMainRecord, MainRecord);

  mniNavCopyAsOverride.Visible := lEditCommands and not mniNavAddMasters.Visible;

  if IsMainRecord and MainRecord.ContainsReflection then
    mniNavCopyAsOverride.Visible := False;

  mniNavCopyAsOverrideWithOverwrite.Visible := mniNavCopyAsOverride.Visible;
  mniNavDeepCopyAsOverride.Visible := mniNavCopyAsOverride.Visible and SelectionIncludesAnyDeepCopyRecords;
  mniNavDeepCopyAsOverrideWithOverwriting.Visible := mniNavDeepCopyAsOverride.Visible;
  mniNavCopyAsNewRecord.Visible := mniNavCopyAsOverride.Visible and not SelectionIncludesNonCopyNewRecords;

  if lGameDef.IsMorrowind and mniNavCopyAsOverride.Visible then begin
    mniNavCopyAsOverride.Visible := not SelectionCopyRefused(False, False);
    mniNavCopyAsOverrideWithOverwrite.Visible := mniNavCopyAsOverride.Visible;
    mniNavDeepCopyAsOverride.Visible := mniNavDeepCopyAsOverride.Visible and not SelectionCopyRefused(False, True);
    mniNavDeepCopyAsOverrideWithOverwriting.Visible := mniNavDeepCopyAsOverride.Visible;
    mniNavCopyAsNewRecord.Visible := not SelectionCopyRefused(True, False);
  end;

  if mniNavDeepCopyAsOverride.Visible and SelectionIncludesOnlyDeepCopyRecords then begin
    mniNavCopyAsOverride.Visible := False;
    mniNavCopyAsOverrideWithOverwrite.Visible := False;
  end;

  mniNavCopyAsWrapper.Visible := False;
  if not (lGameDef.IsFallout76 or lGameDef.IsMorrowind) and mniNavCopyAsOverride.Visible and IsMainRecord then
    mniNavCopyAsWrapper.Visible :=
      (MainRecord.Signature = 'LVLB') or
      (MainRecord.Signature = 'LVLC') or
      (MainRecord.Signature = 'LVLI') or
      (MainRecord.Signature = 'LVLN') or
      (MainRecord.Signature = 'LVLP') or
      (MainRecord.Signature = 'LVSC') or
      (MainRecord.Signature = 'LVSP');
  mniNavCopyAsSpawnRateOverride.Visible :=
    mniNavCopyAsWrapper.Visible;

  mniNavCopyIdle.Visible := (lGameDef.GameMode in [gmTES4..gmFNV]) and lEditCommands and not mniNavAddMasters.Visible;

  mniNavCleanupInjected.Visible :=
    mniNavCopyAsOverride.Visible and
    (gcFormIDInRecordHeader in lGameDef.Capabilities) and
    IsMainRecord and
    MainRecord.ReferencesInjected;

  mniNavCompareSelected.Visible := False;
  if IsMainRecord then begin
    Nodes := vstNav.GetSortedSelection(True);
    for i := Low(Nodes) to High(Nodes) do begin
      NodeData := vstNav.GetNodeData(Nodes[i]);
      if not Assigned(NodeData) then begin
        Nodes := nil;
        Break;
      end;
      Element := NodeData.Element;
      if Element.ElementType <> etMainRecord then begin
        Nodes := nil;
        Break;
      end;
      if (Element as IwbMainRecord).Signature <> MainRecord.Signature then begin
        Nodes := nil;
        Break;
      end;
    end;
    mniNavCompareSelected.Visible := Length(Nodes) > 1;
    mniNavCompareSelected.Caption := 'Compare Selected ('+Length(Nodes).ToString+')';
  end;

  mniNavCreateModGroup.Visible := False;
  if Supports(Element, IwbFile, _File) then begin
    Nodes := vstNav.GetSortedSelection(True);
    for i := Low(Nodes) to High(Nodes) do begin
      NodeData := vstNav.GetNodeData(Nodes[i]);
      if not Assigned(NodeData) then begin
        Nodes := nil;
        Break;
      end;
      Element := NodeData.Element;
      if Element.ElementType <> etFile then begin
        Nodes := nil;
        Break;
      end;
    end;
    mniNavCreateModGroup.Visible := Length(Nodes) > 1;
  end;

  mniNavEditModGroup.Visible := Length(xeContext.ModGroupList.ByName(False)) > 0;
  mniNavDeleteModGroups.Visible := mniNavEditModGroup.Visible;
  mniNavUpdateCRCModGroups.Visible := mniNavEditModGroup.Visible;

  mniNavCellChildPers.Visible := False;
  mniNavCellChildTemp.Visible := False;
  mniNavCellChildNotVWD.Visible := lEditCommands and not lGameDef.IsMorrowind and SelectionIncludesOnlyREFR(NoNodes);
  mniNavCellChildVWD.Visible := mniNavCellChildNotVWD.Visible;
  if mniNavCellChildNotVWD.Visible then begin
    mniNavCellChildNotVWD.Checked := SelectionIncludesAnyNotVWD(NoNodes);
    mniNavCellChildVWD.Checked := SelectionIncludesAnyVWD(NoNodes);
  end;

  mniNavCreateSEQFile.Visible := lGameDef.IsSkyrim and
     Assigned(Element) and
    (Element.ElementType = etFile);

  mniNavLocalization.Visible := (lGameDef.IsSkyrim or lGameDef.IsFallout4 or lGameDef.IsFallout76 or lGameDef.IsStarfield);
  mniNavLocalizationSwitch.Visible :=
     Assigned(Element) and
    (Element.ElementType = etFile) and
    (Element._File.LoadOrder > 0) and
    Element.IsEditable;
  if mniNavLocalizationSwitch.Visible then
    if Element._File.IsLocalized then
      mniNavLocalizationSwitch.Caption := 'Delocalize plugin'
    else
      mniNavLocalizationSwitch.Caption := 'Localize plugin';

  mniNavLogAnalyzer.Visible := (lGameDef.GameMode in [gmTES4, gmFO3, gmFNV]) or lGameDef.IsSkyrim;
  mniNavLogAnalyzer.Clear;
  if lGameDef.IsSkyrim then begin
    MenuItem := TMenuItem.Create(mniNavLogAnalyzer);
    MenuItem.OnClick := mniNavLogAnalyzerClick;
    MenuItem.Caption := 'Papyrus Log';
    MenuItem.Tag := Integer(ltTES5Papyrus);
    mniNavLogAnalyzer.Add(MenuItem);
  end else
  if lGameDef.GameMode in [gmTES4, gmFO3, gmFNV] then begin
    MenuItem := TMenuItem.Create(mniNavLogAnalyzer);
    MenuItem.OnClick := mniNavLogAnalyzerClick;
    MenuItem.Caption := 'RuntimeScriptProfiler xSE Extension Log';
    MenuItem.Tag := Integer(ltTES4RuntimeScriptProfiler);
    mniNavLogAnalyzer.Add(MenuItem);
  end;

  mniNavCreateMergedPatch.Visible := not xeContext.Settings.TranslationMode and xeContext.Settings.EditAllowed;
  mniNavBuildReachable.Visible := not lGameDef.IsMorrowind;
  mniMarkallfileswithoutONAMasmodified.Visible := not xeContext.Settings.TranslationMode and lGameDef.FileHeaderHasONAM;
end;

procedure TfrmMain.pmuRefByPopup(Sender: TObject);
var
  Selected  : TDynMainRecords;
  AnyVWD    : Boolean;
  AnyNotVWD : Boolean;
  i         : Integer;
  Rec       : IwbMainRecord;
  sig       : TwbSignature;
begin
  Selected := GetRefBySelectionAsMainRecords;

  mniRefByCopyOverrideInto.Visible :=
    not xeContext.Settings.TranslationMode and
    xeContext.Settings.EditAllowed and
    (Length(Selected) > 0);
  mniRefByCopyOverrideIntoWithOverwriting.Visible := mniRefByCopyOverrideInto.Visible;
  mniRefByDeepCopyOverrideInto.Visible := mniRefByCopyOverrideInto.Visible and ByRefSelectionIncludesAnyDeepCopyRecords(Selected);
  mniRefByDeepCopyOverrideIntoWithOverwriting.Visible := mniRefByDeepCopyOverrideInto.Visible;

  mniRefByCopyAsNewInto.Visible := mniRefByCopyOverrideInto.Visible and not ByRefSelectionIncludesNonCopyNewRecords(Selected);
  mniRefByCopyDisabledOverrideInto.Visible := mniRefByCopyOverrideInto.Visible and not xeContext.GameDefObj.IsMorrowind;
  for var lRecord in Selected do
    if not (Assigned(lRecord.Def) and lRecord.Def.IsReference) then
      mniRefByCopyDisabledOverrideInto.Visible := False;
  mniRefByRemove.Visible := mniRefByCopyOverrideInto.Visible;
  mniRefByMarkModified.Visible := mniRefByCopyOverrideInto.Visible;

  if xeContext.GameDefObj.IsMorrowind and mniRefByCopyOverrideInto.Visible then begin
    mniRefByCopyOverrideInto.Visible := not ByRefSelectionCopyRefused(Selected, False, False);
    mniRefByCopyOverrideIntoWithOverwriting.Visible := mniRefByCopyOverrideInto.Visible;
    mniRefByDeepCopyOverrideInto.Visible := mniRefByDeepCopyOverrideInto.Visible and not ByRefSelectionCopyRefused(Selected, False, True);
    mniRefByDeepCopyOverrideIntoWithOverwriting.Visible := mniRefByDeepCopyOverrideInto.Visible;
    mniRefByCopyAsNewInto.Visible := not ByRefSelectionCopyRefused(Selected, True, False);
  end;

  if mniRefByDeepCopyOverrideInto.Visible and ByRefSelectionIncludesOnlyDeepCopyRecords(Selected) then
    mniRefByCopyOverrideInto.Visible := False;

  mniRefByVWD.Visible := False;
  mniRefByNotVWD.Visible := False;

  mniRefByCompareSelected.Visible := False;

  if Length(Selected) > 1 then begin
    mniRefByCompareSelected.Visible := True;
    mniRefByCompareSelected.Caption := 'Compare Selected ('+Length(Selected).ToString+')';
    sig := Selected[Low(Selected)].Signature;
    for i := Succ(Low(Selected)) to High(Selected) do begin
      Rec := Selected[i];
      if sig <> Rec.Signature then begin
        mniRefByCompareSelected.Visible := False;
        Break;
      end else
        sig := Rec.Signature;
    end;
  end;

  mniRefByApplyScript.Visible := Length(Selected) > 0;

  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;

  if Length(Selected) < 1 then
    Exit;

  if xeContext.GameDefObj.IsMorrowind then
    Exit;

  AnyVWD    := False;
  AnyNotVWD := False;

  for i := Low(Selected) to High(Selected) do begin
    Rec := Selected[i];
    if Rec.Signature <> 'REFR' then
      Exit;
    if not Rec.IsEditable then
      Exit;
    if Rec.IsVisibleWhenDistant then
      AnyVWD := True
    else
      AnyNotVWD := True;
  end;

  mniRefByVWD.Visible := AnyNotVWD;
  mniRefByNotVWD.Visible := AnyVWD;
end;

procedure TfrmMain.pmuSpreadsheetPopup(Sender: TObject);
begin
  mniSpreadsheetCompareSelected.Visible :=
    Length((pmuSpreadsheet.PopupComponent as TVirtualEditTree).
    GetSortedSelection(True)) > 1;
end;

procedure TfrmMain.pmuViewHeaderPopup(Sender: TObject);
var
  Column     : TColumnIndex;
  MainRecord : IwbMainRecord;
  AnyHidden  : Boolean;
  i          : Integer;
begin
  mniViewCreateModGroup.Visible := Length(ActiveRecords) > 2;

  mniViewHeaderCopyAsOverride.Visible := False;
  mniViewHeaderCopyAsOverrideWithOverwriting.Visible := False;
  mniViewHeaderDeepCopyAsOverride.Visible := False;
  mniViewHeaderDeepCopyAsOverrideWithOverwriting.Visible := False;
  mniViewHeaderCopyAsNewRecord.Visible := False;
  mniViewHeaderCopyAsWrapper.Visible := False;
  mniViewHeaderRemove.Visible := False;
  mniViewHeaderHidden.Visible := False;
  mniViewHeaderJumpTo.Visible := False;
  if not xeContext.Settings.EditAllowed then
    Exit;
  if xeContext.Settings.TranslationMode then
    Exit;
  Column := vstView.Header.Columns.PopupIndex;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  if not Supports(ActiveRecords[Column].Element, IwbMainRecord, MainRecord) then
    Exit;

  mniViewHeaderCopyAsOverride.Visible := True;
  mniViewHeaderCopyAsOverrideWithOverwriting.Visible := True;
  if Assigned(MainRecord.ChildGroup) then begin
    mniViewHeaderDeepCopyAsOverride.Visible := True;
    mniViewHeaderDeepCopyAsOverrideWithOverwriting.Visible := True;
  end;

  mniViewHeaderCopyAsNewRecord.Visible := not(
    (MainRecord.Signature = 'CELL') or
    (MainRecord.Signature = 'WRLD') or
    (MainRecord.Signature = 'PGRD') or
    (MainRecord.Signature = 'NAVM') or
    (MainRecord.Signature = 'NAVI') or
    (MainRecord.Signature = 'LAND') or
    (MainRecord.Signature = 'ROAD')
  );
  if xeContext.GameDefObj.IsMorrowind then begin
    mniViewHeaderCopyAsOverride.Visible := xeContext.CopyOfferRefusal(MainRecord, False, False) = '';
    mniViewHeaderCopyAsOverrideWithOverwriting.Visible := mniViewHeaderCopyAsOverride.Visible;
    mniViewHeaderDeepCopyAsOverride.Visible := mniViewHeaderDeepCopyAsOverride.Visible and (xeContext.CopyOfferRefusal(MainRecord, False, True) = '');
    mniViewHeaderDeepCopyAsOverrideWithOverwriting.Visible := mniViewHeaderDeepCopyAsOverride.Visible;
    mniViewHeaderCopyAsNewRecord.Visible := xeContext.CopyOfferRefusal(MainRecord, True, False) = '';
  end;
  mniViewHeaderCopyAsWrapper.Visible := (MainRecord.Signature = 'LVLC') or (MainRecord.Signature = 'LVLI') or (MainRecord.Signature = 'LVSP') or (MainRecord.Signature = 'LVLN');

  mniViewHeaderJumpTo.Visible := True;
  mniViewHeaderHidden.Visible := True;
  mniViewHeaderHidden.Checked := ConflictView.Hidden.Contains(MainRecord);

  MainRecord := MainRecord.MasterOrSelf;
  AnyHidden := ConflictView.Hidden.Contains(MainRecord);
  if not AnyHidden then
    for i := 0 to Pred(MainRecord.OverrideCount) do
      if ConflictView.Hidden.Contains(MainRecord.Overrides[i]) then begin
        AnyHidden := True;
        Break;
      end;
  mniViewHeaderUnhideAll.Visible := AnyHidden;

  mniViewHeaderRemove.Visible := ActiveRecords[Column].Element.IsRemovable;
end;

procedure TfrmMain.pmuViewPopup(Sender: TObject);
var
  NodeDatas     : PViewNodeDatas;
  Element       : IwbElement;
  StructDef     : IwbStructDef;
  TargetNode    : PVirtualNode;
  TargetIndex   : Integer;
  TargetElement : IwbElement;
  AlignedIndex  : Integer;
  NodeLabel     : String;
begin
  Element := GetFocusedViewElementSafely;
  mniViewClipboard.Visible := Assigned(Element);

  mniViewHideNoConflict.Visible := True;
  mniViewStick.Visible := False;
  mniViewEdit.Visible := False;
  mniViewSetToDefault.Visible := False;
  mniViewAdd.Visible := False;
  mniViewNextMember.Visible := False;
  mniViewPreviousMember.Visible := False;
  mniViewRemove.Visible := False;
  mniViewClear.Visible := False;
  mniViewMoveUp.Visible := False;
  mniViewMoveDown.Visible := False;
  mniViewRemoveFromSelected.Visible := False;
  mniViewSort.Visible := ComparingSiblings;
  mniViewCopyToSelectedRecords.Visible := False;
  mniViewCopyMultipleToSelectedRecords.Visible := False;
  mniViewCompareReferencedRow.Visible := False;

  if not xeContext.Settings.EditAllowed then
    Exit;

  if Length(ActiveRecords) < 1 then
    Exit;

  mniViewStick.Visible := True;
  NodeLabel := GetViewNodePositionLabel(vstViewFocusedNode);
  if StickViewNodeLabel = '*' then begin
    mniViewStickAuto.Checked := True;
    mniViewStickSelected.Checked := False;
    mniViewStickSelected.Visible := NodeLabel <> '';
    mniViewStickSelected.Caption := NodeLabel;
  end
  else if StickViewNodeLabel <> '' then begin
    mniViewStickAuto.Checked := False;
    mniViewStickSelected.Checked := True;
    mniViewStickSelected.Caption := StickViewNodeLabel;
  end
  else begin
    mniViewStickAuto.Checked := False;
    mniViewStickSelected.Checked := False;
    mniViewStickSelected.Visible := NodeLabel <> '';
    mniViewStickSelected.Caption := NodeLabel;
  end;

  if vstView.FocusedColumn > 0 then begin
    NodeDatas := ViewCells(vstViewFocusedNode);
    if Assigned(NodeDatas) then begin
      Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
      mniViewEdit.Visible := Assigned(Element) and Element.IsEditable and TranslationAllows(Element);
      mniViewSetToDefault.Visible := not xeContext.Settings.TranslationMode and Assigned(Element) and Element._File.IsEditable and
        (Supports(Element.ValueDef, IwbStructDef, StructDef) and (StructDef.OptionalFromElement <> -1));
      mniViewRemove.Visible := not xeContext.Settings.TranslationMode and Assigned(Element) and Element.IsRemovable;
      mniViewClear.Visible := not xeContext.Settings.TranslationMode and Assigned(Element) and Element.IsClearable;
      mniViewMoveUp.Enabled := not xeContext.Settings.TranslationMode and Assigned(Element) and Element.CanMoveUp;
      mniViewMoveDown.Enabled := not xeContext.Settings.TranslationMode and Assigned(Element) and Element.CanMoveDown;
      mniViewMoveUp.Visible := mniViewMoveUp.Enabled or mniViewMoveDown.Enabled;
      mniViewMoveDown.Visible := mniViewMoveUp.Visible;
      mniViewRemoveFromSelected.Visible := not xeContext.Settings.TranslationMode and mniViewRemove.Visible and ComparingSiblings;
      mniViewCopyMultipleToSelectedRecords.Visible := not xeContext.Settings.TranslationMode and ComparingSiblings;
      mniViewCopyToSelectedRecords.Visible := mniViewCopyMultipleToSelectedRecords.Visible and Assigned(Element);
      mniViewCompareReferencedRow.Visible := not xeContext.Settings.TranslationMode and (Length(GetUniqueLinksTo(NodeDatas, Length(ActiveRecords))) > 1);
      mniViewNextMember.Visible := not xeContext.Settings.TranslationMode and Assigned(Element) and Element.CanChangeMember;
      mniViewPreviousMember.Visible := not xeContext.Settings.TranslationMode and Assigned(Element) and Element.CanChangeMember;
    end;
    mniViewAdd.Visible := not xeContext.Settings.TranslationMode and GetAddElement(TargetNode, TargetIndex, TargetElement, AlignedIndex) and
      ( ((AlignedIndex >= 0) and (TargetElement as IwbContainerElementRef).CanAssignAligned(TargetIndex, True)) or
        ((AlignedIndex < 0) and TargetElement.CanAssign(TargetIndex, nil, True)) ) and
      not (esNotSuitableToAddTo in TargetElement.ElementStates);
  end;

  mniViewAdd.Tag := -1;
  mniViewAdd.Caption := 'Add';
  if mniViewAdd.Visible then begin
    while mniViewAdd.Count > 0 do
      mniViewAdd.Items[Pred(mniViewAdd.Count)].Free;
    mniViewAdd.OnClick := mniViewAddClick;

    var lTemplates := TargetElement.GetAssignTemplates(TargetIndex);
    if Length(lTemplates) > 1 then begin
      for var lTemplateIdx := Low(lTemplates) to High(lTemplates) do begin
        var lMenuItem := mniViewAdd.GetParentMenu.CreateMenuItem;
        lMenuItem.Caption := lTemplates[lTemplateIdx].Name;
        lMenuItem.Tag := lTemplateIdx;
        lMenuItem.OnClick := mniViewAddClick;
        mniViewAdd.Add(lMenuItem);
      end;
      mniViewAdd.OnClick := nil;
    end else if Length(lTemplates) = 1 then begin
      mniViewAdd.Tag := 0;
      mniViewAdd.Caption := 'Add "' + lTemplates[0].Name + '"';
    end;
  end;
end;

procedure TfrmMain.pnlNavResize(Sender: TObject);
begin
  if lblFilterHint.Visible then begin
    LockWindowUpdate(pnlNav.Handle);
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

procedure TfrmMain.PostAddMessage(const s: string);
var
  t                           : string;
  p                           : Pointer;
begin
  t := s;
  UniqueString(t);
  p := Pointer(t);
  Pointer(t) := nil;
  PostMessage(Handle, WM_USER, UInt64(p), 0);
end;

procedure TfrmMain.PostPluggyChange(const aFormID, aBaseFormID, aInventoryFormID, aEnchantmentFormID, aSpellFormID: TwbFormID);
begin
  PluggyFormID := aFormID;
  PluggyBaseFormID := aBaseFormID;
  PluggyInventoryFormID := aInventoryFormID;
  PluggyEnchantmentFormID := aEnchantmentFormID;
  PluggySpellFormID := aSpellFormID;
  PostMessage(Handle, WM_USER + 4, 0, 0);
end;

procedure TfrmMain.UpdateTreeLineColor;
begin
  if wbIsDarkMode then
  begin
    vstNav.Colors.TreeLineColor := Darker(clWindowText);
    vstView.Colors.TreeLineColor := Darker(clWindowText);
    vstNav.SelectionBlendFactor := 80;
  end
  else
  begin
    vstNav.Colors.TreeLineColor := clBtnShadow;
    vstView.Colors.TreeLineColor := clBtnShadow;
    vstNav.SelectionBlendFactor := 64;
  end;
end;

procedure TfrmMain.PostResetActiveTree;
begin
  if Length(PendingMainRecords) < 1 then begin
    PendingResetActiveTree := True;
    PostMessage(Handle, WM_USER + 3, 0, 0);
  end;
end;

procedure TfrmMain.mniViewPreviousMemberClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  NodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(vstView.FocusedColumn)].Element;
    if Assigned(Element) then begin
      if not EditWarn then
        Exit;

      ViewFocusedElement := Element.PreviousMember;
      EditFocusedViewElement := False;
      PostResetActiveTree;
    end;
  end;
end;

procedure TfrmMain.ReInitTree(aNoGameMaster: Boolean; aFiles: TwbFiles);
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
      aFiles := Files;

  FilterApplied := False;
  lblFilterHint.Visible := False;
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

function TfrmMain.RemovableSelection(ContainsChilds: PBoolean): TNodeArray;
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

  Result := vstNav.GetSortedSelection(True);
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

function TfrmMain.ViewRow(aNode: PVirtualNode): TwbConflictTreeNode;
begin
  if not Assigned(aNode) or not Assigned(ViewTree) then
    Exit(nil);
  if aNode = vstView.RootNode then
    Exit(ViewTree.Root);
  Result := TwbConflictTreeNode(PPointer(TBaseVirtualTree(vstView).GetNodeData(aNode))^);
end;

function TfrmMain.ViewCells(aNode: PVirtualNode): PViewNodeDatas;
begin
  if not Assigned(aNode) or (aNode = vstView.RootNode) then
    Exit(nil);
  var lRow := ViewRow(aNode);
  if not Assigned(lRow) then
    Exit(nil);
  Result := @lRow.Datas[0];
end;

procedure TfrmMain.SetViewTree(const aFactory: TFunc<TwbConflictTree>);
begin
  Inc(ViewTreeGeneration);
  FreeAndNil(ViewTree);
  ViewRootDatas := nil;
  ViewTreeFactory := aFactory;
  ViewTree := aFactory();
  ViewRootDatas := ViewTree.Root.Datas;
end;

procedure TfrmMain.ClearViewTree;
begin
  Inc(ViewTreeGeneration);
  FreeAndNil(ViewTree);
  ViewRootDatas := nil;
  ViewTreeFactory := nil;
  ViewHeaderConflictAll := caUnknown;
  if not (csDestroying in ComponentState) then
    vstView.Header.Background := clBtnFace;
end;

procedure TfrmMain.BuildViewTree;
begin
  vstView.RootNodeCount := ViewTree.Root.ChildCount;
  ViewTree.Resolve(HideNoConflict);
  ViewHeaderConflictAll := caUnknown;
  if (Length(ActiveRecords) > 0) and (ActiveRecords[0].ConflictAll >= caNoConflict) then
    ViewHeaderConflictAll := ActiveRecords[0].ConflictAll;
  ApplyViewHeaderColor;
  ApplyViewVisibility(vstView.RootNode);
  FindViewFocusedNode;
end;

procedure TfrmMain.ApplyPathColor;
var
  NodeData : PNavNodeData;
begin
  if IsPinned then
    Exit;
  NodeData := vstNav.GetNodeData(vstNav.FocusedNode);
  if not Assigned(NodeData) then
    Exit;
  if NodeData.ConflictAll >= caNoConflict then
    lblPath.Color := wbLighter(ConflictAllToColor(NodeData.ConflictAll), 0.85)
  else
    lblPath.Color := vstNav.Color;
  lblPath.Font.Color := wbDarker(ConflictThisToColor(NodeData.ConflictThis));
end;

procedure TfrmMain.ApplyViewHeaderColor;
begin
  if ViewHeaderConflictAll >= caNoConflict then
    vstView.Header.Background := wbLighter(ConflictAllToColor(ViewHeaderConflictAll), 0.85)
  else
    vstView.Header.Background := clBtnFace;
end;

function TfrmMain.ViewHeaderIsDark: Boolean;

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

function TfrmMain.ViewHeaderCaptionColor(aConflictThis: TConflictThis): TColor;
begin
  Result := ConflictThisToColor(aConflictThis);
  if ViewHeaderIsDark then
    Result := Lighter(Result, 0.25);
end;

procedure TfrmMain.ApplyViewVisibility(aNode: PVirtualNode);
begin
  var lNode := vstView.GetFirstChild(aNode);
  while Assigned(lNode) do begin
    vstView.IsVisible[lNode] := ViewRow(lNode).Visible;
    ApplyViewVisibility(lNode);
    lNode := vstView.GetNextSibling(lNode);
  end;
end;

procedure TfrmMain.FindViewFocusedNode;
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

procedure TfrmMain.ResetActiveTree;
var
  OffsetXY                    : TPoint;
  MainRecord                  : IwbMainRecord;
  Column                      : TColumnIndex;
  Node                        : PVirtualNode;
  NodeDatas                   : PViewNodeDatas;
  r                           : TRect;
  ColumnWidths                : array of Integer;
  i                           : Integer;
  sw                          : TStopwatch;
  Containers                  : TwbContainerElementRefs;
  ShownRecord                 : IwbMainRecord;
  KeptRecords                 : TDynMainRecords;
  ShownRemoved                : Boolean;
begin
  sw := TStopwatch.StartNew;
  LockWindowUpdate(vstView.Handle);
  vstView.BeginUpdate;
  ViewRebuilding := True;
  try
    repeat
      PendingResetActiveTree := False;
      with vstView.Header, Columns do begin
        SetLength(ColumnWidths, Count);
        for i := 0 to Pred(Count) do
          ColumnWidths[i] := Columns[i].Width;
      end;
      OffsetXY := vstView.OffsetXY;
      Column := vstView.FocusedColumn;
      Node := vstViewFocusedNode;
      if Assigned(Node) then begin
        r := vstView.GetDisplayRect(Node, Column, False);
        if not Assigned(ViewFocusedElement) then
          if (Column > 0) and (Pred(Column) <= High(ActiveRecords)) then begin
            NodeDatas := ViewCells(Node);
            ViewFocusedElement := NodeDatas[Pred(Column)].Element;
            EditFocusedViewElement := False;
          end;
      end;
      NodeForViewFocusedElement := nil;

      Containers := CollectViewContainers;
      KeptRecords := nil;
      ShownRemoved := False;
      for i := Low(ActiveRecords) to High(ActiveRecords) do
        if Supports(ActiveRecords[i].Element, IwbMainRecord, ShownRecord) then
          if Assigned(ShownRecord._File) then
            KeptRecords := KeptRecords + [ShownRecord]
          else
            ShownRemoved := True;
      ShownRecord := nil;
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
      else if Length(ActiveRecords) > 0 then begin
        vstView.Clear;
        SetViewTree(ViewTreeFactory);
        BuildViewTree;
        ExpandView;
      end;
      Containers := nil;
      KeptRecords := nil;

      vstView.UpdateScrollBars(False);
      vstView.OffsetXY := OffsetXY;
      if Assigned(Node) then begin
        if Assigned(NodeForViewFocusedElement) then begin
          Node := NodeForViewFocusedElement;
          Column := ColumnForViewFocusedElement;
        end else
          Node := vstView.GetNodeAt(r.Left + 2, r.Top + 2);
        if Assigned(Node) then
          vstViewFocusedNode := Node;
      end;
      vstView.FocusedColumn := Column;
  //    vstView.OffsetXY := OffsetXY;
      if mniViewColumnWidthFitText.Checked or mniViewColumnWidthFitSmart.Checked then
        UpdateColumnWidths
      else
        with vstView.Header, Columns do begin
          if Length(ColumnWidths) = Count then
            for i := 0 to Pred(Count) do
              Columns[i].Width := ColumnWidths[i];
        end;
      if EditFocusedViewElement then begin
        EditFocusedViewElement := False;
        ViewFocusedElement := nil;
        NodeForViewFocusedElement := nil;
        vstView.EditNode(vstViewFocusedNode, vstView.FocusedColumn);
      end;
    until not PendingResetActiveTree;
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

procedure TfrmMain.ResetAllConflict;
begin
  xeContext.ConflictRulesChanged;
  vstNav.Invalidate;
end;

procedure TfrmMain.DisableConflictViewModes;
begin
  if ConflictView.ModGroupsEnabled or ConflictView.OnlyMasterAndLeafs or xeQuickShowConflicts then begin
    if ConflictView.ModGroupsEnabled then
      wbProgress('Disabling ModGroups');
    if ConflictView.OnlyMasterAndLeafs then
      wbProgress('Disabling "Only Show Master and Leafs"');
    if xeQuickShowConflicts then
      wbProgress('Disabling "Quick Show Conflict" mode');
    ConflictView.ModGroupsEnabled := False;
    ConflictView.OnlyMasterAndLeafs := False;
    ConflictView.QuickShowConflicts := False;
    xeQuickShowConflicts := False;
    ResetAllConflict;
  end;
end;

procedure TfrmMain.ResetConflictOfAllFiles;
var
  i     : Integer;
  _File : IwbFile;
begin
  wbStartTime := Now;

  pnlClient.Enabled := False;
  UpdatePnlCancelVisible;
  try
    for i := Low(Files) to High(Files) do begin
      _File := Files[i];
      wbCurrentAction := 'Resetting conflict status for ' + _File.Name;
      DoProcessMessages;
      _File.ResetConflict;
    end;
  finally
    wbCurrentAction := '';
    Caption := Application.Title;
    pnlClient.Enabled := True;
    UpdatePnlCancelVisible;
  end;
  vstNav.Invalidate;
end;

procedure TfrmMain.ResetAllTags;
var
  i     : Integer;
  _File : IwbFile;
begin
  wbStartTime := Now;

  pnlClient.Enabled := False;
  UpdatePnlCancelVisible;
  try
    for i := Low(Files) to High(Files) do begin
      _File := Files[i];
      wbCurrentAction := 'Resetting tags for ' + _File.Name;
      DoProcessMessages;
      _File.ResetTags;
    end;
  finally
    wbCurrentAction := '';
    Caption := Application.Title;
    pnlClient.Enabled := True;
    UpdatePnlCancelVisible;
  end;
end;

procedure TfrmMain.mniMainSaveClick(Sender: TObject);
begin
  jbhSave.CancelHint;
{$IFDEF XE_TEST_CONTROL_POINTS}
  TestSaveCaller('menu');
{$ENDIF}
  SaveChanged(False, True);
end;

procedure TfrmMain.mniMarkallfileswithoutONAMasmodifiedClick(Sender: TObject);
var
  i: Integer;
begin
  var lGameDef := xeContext.GameDefObj;
  if not lGameDef.FileHeaderHasONAM then begin
    PostAddMessage(lGameDef.GameName + ' files have no ONAM; nothing was marked.');
    Exit;
  end;
  if not EditWarn then
    Exit;
  for i := Low(Files) to High(Files) do
    with Files[i] do
      if IsEditable then
        if not HasONAM then
          MarkHeaderModified;
  vstNav.Invalidate;
end;

function TfrmMain.SaveChanged(aSilent: Boolean = False; aShowMessageIfNothing: Boolean = False): TwbSaveResult;
var
  i                           : Integer;
  FileType                    : array of Byte;
  t                           : string;
  SavedAny                    : Boolean;
  AnyErrors                   : Boolean;
  FoundSomething              : Boolean;
  SaveWrite                   : TwbSaveWrite;
  Report                      : TwbSaveMessageProc;
  Alert                       : TwbSaveMessageProc;
  What                        : string;
begin
  Result := srNothingToDo;

{$IFDEF XE_TEST_CONTROL_POINTS}
  TestSaveEnter(aSilent, aShowMessageIfNothing);
  try
    try
{$ENDIF}
  if xeContext.Settings.DontSave then
    Exit;

  FoundSomething := False;
  SavedAny := False;
  Report := procedure(const aText: string)
    begin
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] ' + aText);
    end;
  if not aSilent then
    Alert := procedure(const aText: string)
      begin
        MessageBox(0, PChar(aText), 'Error', 0);
      end;

  pgMain.ActivePage := tbsMessages;

  with TfrmFileSelect.Create(nil) do try
    try
      for i := Low(Files) to High(Files) do
        if ((Files[i].IsEditable) and (esUnsaved in Files[i].ElementStates) or xeContext.Settings.TestWrite) and
          Files[i].CanBeSaved(What) then begin
          CheckListBox1.AddItem(Files[i].FileNameOnDisk, Pointer(Files[i]));
          CheckListBox1.Checked[Pred(CheckListBox1.Count)] := esUnsaved in Files[i].ElementStates;
          SetLength(FileType, Succ(Length(FileType))); FileType[High(FileType)] := 0;
        end;

      if xeContext.LocalizationHandler <> nil then try
        for i := 0 to Pred(xeContext.LocalizationHandler.Count) do try
          if xeContext.LocalizationHandler[i].Modified or xeContext.Settings.TestWrite then begin
            CheckListBox1.AddItem(xeContext.LocalizationHandler[i].Name, Pointer(xeContext.LocalizationHandler[i]));
            CheckListBox1.Checked[Pred(CheckListBox1.Count)] := xeContext.LocalizationHandler[i].Modified;
            SetLength(FileType, Succ(Length(FileType))); FileType[High(FileType)] := 1;
          end;
        except
          on E: Exception do
            wbProgress('Error while trying to access LocalizationHandler[%d]: [%s] %s', [i, E.ClassName, E.Message]);
        end;
      except
        on E: Exception do
          wbProgress('Error while trying to iterate over LocalizationHandler: [%s] %s', [E.ClassName, E.Message]);
      end;

      Caption := 'Save changed files:';
      cbBackup.Visible := True;
      if Assigned(Settings) then
        cbBackup.Checked := not Settings.ReadBool(frmMain.Name, 'DontBackup', not cbBackup.Checked);

      if (CheckListBox1.Count > 0) then begin
        FoundSomething := True;
        if (not (xeToolMode in wbAutoModes)) then begin
          if not aSilent then
            if ShowModal <> mrOk then
              Exit(srAbort);
          xeContext.Settings.DontBackup := not cbBackup.Checked;
          if Assigned(Settings) then begin
            Settings.WriteBool(frmMain.Name, 'DontBackup', xeContext.Settings.DontBackup);
            Settings.UpdateFile;
          end;
          wbStartTime := Now;
        end;
      end;

{$IFDEF XE_TEST_CONTROL_POINTS}
      TestSaveListed(CheckListBox1, cbBackup.Checked);
{$ENDIF}
      Inc(wbShowStartTime);
      try
        SavedAny := False;
        AnyErrors := False;
        t := '.save.' + FormatDateTime('yyyy_mm_dd_hh_nn_ss', Now);

        for i := 0 to Pred(CheckListBox1.Items.Count) do
          if CheckListBox1.Checked[i] then begin
            FoundSomething := True;

            if FileType[i] = 1 then
              SaveWrite := xeContext.WriteSave(TwbLocalizationFile(CheckListBox1.Items.Objects[i]), t, Report)
            else
              SaveWrite := xeContext.WriteSave(IwbFile(Pointer(CheckListBox1.Items.Objects[i])), t, Report);
{$IFDEF XE_TEST_CONTROL_POINTS}
            TestSaveWritten(CheckListBox1.Items[i], SaveWrite);
{$ENDIF}

            if SaveWrite.Saved then
              SavedAny := True;
            if SaveWrite.Failed then
              AnyErrors := True;
            if SaveWrite.Commit then
              if not xeContext.CommitSave(SaveWrite, Alert) then begin
                AnyErrors := True;
{$IFDEF XE_TEST_CONTROL_POINTS}
                TestSaveCommitFailed;
{$ENDIF}
              end;
{$IFDEF XE_TEST_CONTROL_POINTS}
            TestSaveCommitted(CheckListBox1.Items[i], SaveWrite);
{$ENDIF}

            DoProcessMessages;
            tmrMessagesTimer(nil);
          end;

      finally
        DoProcessMessages;
        tmrMessagesTimer(nil);
        Dec(wbShowStartTime);
      end;
    except
      on E: Exception do begin
        if not (E is EAbort) then
          AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Error "' + E.ClassName + '": "' + E.Message + '"');
        AnyErrors := True;
      end;
    end;

    if AnyErrors then
      AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Errors have occured. At least one file was not saved.');
    if SavedAny then begin
      AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Done saving.');
      Result := srAllDone;
    end;
    if AnyErrors then
      Exit(srError);
  finally
    Free;
    InvalidateElementsTreeView(NoNodes);
  end;

  if aShowMessageIfNothing and not FoundSomething then
    ShowMessage('No unsaved changes.');

  if SavedAny then
    SetSaveInterval;
{$IFDEF XE_TEST_CONTROL_POINTS}
    except
      on E: Exception do begin
        TestSaveRaised(E);
        raise;
      end;
    end;
  finally
    TestSaveLeave(Result);
  end;
{$ENDIF}
end;

function TfrmMain.SelectionIncludesAnyDeepCopyRecords: Boolean;
var
  Selection                   : TNodeArray;
  i                           : Integer;
  NodeData                    : PNavNodeData;
  GroupRecord                 : IwbGroupRecord;
  MainRecord                  : IwbMainRecord;
begin
  Result := True;
  Selection := vstNav.GetSortedSelection(True);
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

function TfrmMain.SelectionIncludesAnyNotVWD(Selection: TNodeArray): Boolean;
var
  i                           : Integer;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  Result := False;
  if Length(Selection) = 0 then
    Selection := vstNav.GetSortedSelection(True);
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

function TfrmMain.SelectionIncludesAnyVWD(Selection: TNodeArray): Boolean;
var
  i                           : Integer;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
begin
  Result := False;
  if Length(Selection) = 0 then
    Selection := vstNav.GetSortedSelection(True);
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

function TfrmMain.SelectionIncludesNonCopyNewRecords: Boolean;
var
  Selection                   : TNodeArray;
  i                           : Integer;
  NodeData                    : PNavNodeData;
  GroupRecord                 : IwbGroupRecord;
  MainRecord                  : IwbMainRecord;
  Signature                   : TwbSignature;
begin
  Result := True;
  Selection := vstNav.GetSortedSelection(True);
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

function TfrmMain.SelectionCopyRefused(aAsNew, aDeep: Boolean): Boolean;
begin
  Result := False;
  for var lNode in vstNav.GetSortedSelection(True) do begin
    var lNodeData: PNavNodeData := vstNav.GetNodeData(lNode);
    if Assigned(lNodeData) and Assigned(lNodeData.Element) and (lNodeData.Element.ElementType in [etMainRecord, etGroupRecord]) then
      if xeContext.CopyOfferRefusal(lNodeData.Element, aAsNew, aDeep) <> '' then
        Exit(True);
  end;
end;

function TfrmMain.SelectionIncludesOnlyDeepCopyRecords: Boolean;
var
  Selection                   : TNodeArray;
  i                           : Integer;
  NodeData                    : PNavNodeData;
  GroupRecord                 : IwbGroupRecord;
begin
  Result := False;
  Selection := vstNav.GetSortedSelection(True);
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

function TfrmMain.SelectionIncludesOnlyREFR(Selection: TNodeArray): Boolean;
var
  i                           : Integer;
  NodeData                    : PNavNodeData;
  MainRecord                  : IwbMainRecord;
  Signature                   : TwbSignature;
begin
  Result := False;
  if Length(Selection) = 0 then
    Selection := vstNav.GetSortedSelection(True);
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

procedure TfrmMain.SendAddFile(const aFile: IwbFile);
begin
  SendMessage(Handle, WM_USER + 1, UInt64(Pointer(aFile)), 0);
end;

procedure TfrmMain.SendLoaderDone(const aStartTime: TDateTime; aLoadOrder: Integer);
begin
  SendMessage(Handle, WM_USER + 2, NativeUInt(@aStartTime), aLoadOrder);
end;

function TfrmMain.SendRefPhase(aBegin: Boolean): Boolean;
begin
  Result := SendMessage(Handle, WM_USER + 6, Ord(aBegin), 0) <> 0;
end;

procedure TfrmMain.WMUserRefPhase(var Message: TMessage);
begin
  Message.Result := 0;
  if Message.WParam = 0 then begin
    wbRefPhaseEnd(RefPhasePins);
    Message.Result := 1;
    Exit;
  end;
  wbRefPhaseBegin(Files, RefPhasePins);
  var lScopes := Length(MessageScopeMarks);
  try
    MessageScopeOpen;
    for var lData in ViewRootDatas do begin
      var lContainer: IwbContainer;
      if Supports(lData.Element, IwbContainer, lContainer) then
        lContainer.ElementCount;
    end;
  finally
    MessageScopeClose(lScopes);
  end;
  Message.Result := 1;
end;

procedure TfrmMain.DoSetActiveContainer(const aContainer: IwbDataContainer);
var
  i                           : Integer;
begin
  PendingContainer := nil;
  PendingMainRecords := nil;
  PendingResetActiveTree := False;

  UserWasActive := True;

  ComparingSiblings := False;
  CompareRecords := nil;

  if (ActiveContainer = aContainer) and (Assigned(ActiveContainer) = (Length(ActiveRecords) > 0)) then
    Exit;

  vstReferencedBy.BeginUpdate;
  try
    vstView.BeginUpdate;
    try
      ClearReferencedByListData;
      vstView.Clear;
      ClearViewTree;
      ActiveMaster := nil;
      ActiveIndex := NoColumn;
      ActiveContainer := aContainer;

      if Assigned(ActiveContainer) then begin
        bnPinned.Enabled := True;
        ActiveMaster := nil;

        var lContainer := ActiveContainer;
        if xeContext.LoaderDone then
          SetViewTree(
            function: TwbConflictTree
            begin
              Result := TwbConflictTree.CreateForContainer(ConflictView, lContainer, Files,
                procedure(const aMessage: string)
                begin
                  PostAddMessage(aMessage);
                end);
            end)
        else
          SetViewTree(
            function: TwbConflictTree
            begin
              Result := TwbConflictTree.CreateForElement(ConflictView, lContainer,
                procedure(const aMessage: string)
                begin
                  PostAddMessage(aMessage);
                end);
            end);

        vstView.ShowHint := True;
        vstView.Header.Options := vstView.Header.Options + [hoShowHint];
        with vstView.Header.Columns do begin
          BeginUpdate;
          try
            Clear;

            with Add do begin
              Text := '';
              Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
              Options := Options - [coDraggable, coShowDropMark];
              Options := Options + [coFixed];
            end;
            for I := Low(ActiveRecords) to High(ActiveRecords) do
              with Add do begin
                Text := ActiveRecords[i].Element._File.Name;
                Hint := ActiveRecords[i].Element._File.Name;
                Style := vsOwnerDraw;
                Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
                MinWidth := Width div 2;
                MaxWidth := Screen.DesktopWidth;
                Options := Options - [coAllowclick, coShowDropMark];
                Options := Options + [coAutoSpring, coDraggable];
                if ActiveContainer.Equals(ActiveRecords[i].Element) then
                  ActiveIndex := i;
              end;
            if Length(ActiveRecords) > 1 then
              with Add do begin
                Text := '';
                Width := 0;
                MinWidth := 0;
                MaxWidth := Screen.DesktopWidth;
                Options := Options - [coAllowclick, coDraggable, coShowDropMark, coAllowFocus];
                Options := Options + [coFiller];
              end;
          finally
            EndUpdate;
          end;
        end;
        BuildViewTree;
        ExpandView;
        UpdateColumnWidths;
        if pgMain.ActivePage <> tbsReferencedBy then
          pgMain.ActivePage := tbsView;
      end
      else begin
        if not bnPinned.Down then
          bnPinned.Enabled := False;

        with vstView.Header.Columns do begin
          BeginUpdate;
          try
            Clear;
            with Add do begin
              Text := '';
              Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
              Options := Options + [coFiller];
            end;
          finally
            EndUpdate;
          end;
        end;
      end;
    finally
      vstView.EndUpdate;
      if vstView.FocusedColumn > NoColumn then
        vstView.ScrollIntoView(vstView.FocusedColumn, False);
    end;

    var lNoted := xeContext.LoaderDone and ShowReferencedByNote;
    tbsReferencedBy.TabVisible := xeContext.LoaderDone and ((vstReferencedBy.RootNodeCount > 0) or lNoted);
    UpdateReferencedByTabCaption;
  finally
    vstReferencedBy.EndUpdate;
  end;
end;

procedure TfrmMain.DoSetActiveRecord(const aMainRecords: TDynMainRecords);
begin
  PendingContainer := nil;
  PendingMainRecords := nil;
  PendingResetActiveTree := False;

  UserWasActive := True;

  if Length(aMainRecords) < 2 then begin
    if Length(aMainRecords) = 1 then
      DoSetActiveRecord(aMainRecords[0])
    else
      DoSetActiveRecord(IwbMainRecord(nil));
    Exit;
  end;

  bnPinned.Enabled := True;

  if Length(aMainRecords) = Length(ActiveRecords) then
  begin
    var FoundDifferent: Boolean := False;

    for var i := Low(ActiveRecords) to High(ActiveRecords) do
      with ActiveRecords[i] do
      begin
        FoundDifferent := (Assigned(Element) <> Assigned(aMainRecords[i])) or
                          (Assigned(Element) and not Element.Equals(aMainRecords[i]));
        if FoundDifferent then
          Break;
      end;

    if not FoundDifferent then
      Exit;
  end;

  ComparingSiblings := True;
  CompareRecords := aMainRecords;
  vstReferencedBy.BeginUpdate;
  try
    vstView.BeginUpdate;
    try
      vstReferencedBy.Clear;
      vstView.Clear;
      ClearViewTree;
      ActiveMaster := nil;
      ActiveRecord := nil;
      ActiveIndex := NoColumn;

      var lRecords := aMainRecords;
      SetViewTree(
        function: TwbConflictTree
        begin
          Result := TwbConflictTree.CreateForRecords(ConflictView, lRecords,
            procedure(const aMessage: string)
            begin
              PostAddMessage(aMessage);
            end);
        end);

      vstView.ShowHint := True;
      vstView.Header.Options := vstView.Header.Options + [hoShowHint];
      with vstView.Header.Columns do begin
        BeginUpdate;
        try
          Clear;
          with Add do begin
            Text := '';
            Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
            Options := Options - [coDraggable, coShowDropMark];
            Options := Options + [coFixed];
          end;
          for var i := Low(ActiveRecords) to High(ActiveRecords) do
            with Add do begin
              Text := (ActiveRecords[i].Element as IwbMainRecord).EditorID + ' [' + (ActiveRecords[i].Element as IwbMainRecord)._File.FileName + ']';
              Hint := (ActiveRecords[i].Element as IwbMainRecord).EditorID + ' [' + (ActiveRecords[i].Element as IwbMainRecord)._File.FileName + ']';
              Style := vsOwnerDraw;
              Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
              MinWidth := Width div 2;
              MaxWidth := Screen.DesktopWidth;
              Options := Options - [coAllowclick, coShowDropMark];
              Options := Options + [coAutoSpring, coDraggable];
            end;
          if Length(ActiveRecords) > 1 then
            with Add do begin
              Text := '';
              Width := 0;
              MinWidth := 0;
              MaxWidth := Screen.DesktopWidth;
              Options := Options - [coAllowclick, coDraggable, coShowDropMark];
              Options := Options + [coFiller];
            end;
        finally
          EndUpdate;
        end;
      end;

      BuildViewTree;
      ExpandView;
      UpdateColumnWidths;
    finally
      vstView.EndUpdate;
      if vstView.FocusedColumn > NoColumn then
        vstView.ScrollIntoView(vstView.FocusedColumn, False);
    end;
    pgMain.ActivePage := tbsView;
    tbsReferencedBy.TabVisible := False;
  finally
    vstReferencedBy.EndUpdate;
  end;
end;

procedure TfrmMain.SetActiveContainer(const aContainer: IwbDataContainer);
begin
  UserWasActive := True;
  if Assigned(aContainer) and (tmrPendingSetActive.Interval > 0) then begin
    PendingContainer := aContainer;
    PendingMainRecords := nil;
    tmrPendingSetActive.Enabled := False;
    tmrPendingSetActive.Enabled := True;
  end else
    DoSetActiveContainer(aContainer);
end;

procedure TfrmMain.SetActiveRecord(const aMainRecord: IwbMainRecord);
begin
  UserWasActive := True;
  if Assigned(aMainRecord) and (tmrPendingSetActive.Interval > 0) then begin
    PendingContainer := nil;
    PendingMainRecords := [aMainRecord];
    tmrPendingSetActive.Enabled := False;
    tmrPendingSetActive.Enabled := True;
  end else
    DoSetActiveRecord(aMainRecord);
end;

procedure TfrmMain.SetActiveRecord(const aMainRecords: TDynMainRecords);
begin
  UserWasActive := True;
  if (Length(aMainRecords) > 0) and (tmrPendingSetActive.Interval > 0) then begin
    PendingContainer := nil;
    PendingMainRecords := aMainRecords;
    tmrPendingSetActive.Enabled := False;
    tmrPendingSetActive.Enabled := True;
  end else
    DoSetActiveRecord(aMainRecords);
end;

procedure TfrmMain.SetDoubleBuffered(aWinControl: TWinControl);
var
  i                           : Integer;
begin
  aWinControl.DoubleBuffered := True;
  for i := Pred(aWinControl.ControlCount) downto 0 do
    if aWinControl.Controls[i] is TWinControl then
      SetDoubleBuffered(TWinControl(aWinControl.Controls[i]))
    else
      Exit;
end;

procedure TfrmMain.ApplySpreadsheetColor;
var
  lColor: TColor;
begin
  if TStyleManager.IsCustomStyleActive then
    lColor := clWindow
  else
    lColor := clInfoBk;
  vstSpreadSheetWeapon.Color := lColor;
  vstSpreadsheetArmor.Color := lColor;
  vstSpreadSheetAmmo.Color := lColor;
end;

procedure TfrmMain.SetSaveInterval;
var
  MinUnsavedSince : TDateTime;
  j               : Integer;
begin
  MinUnsavedSince := MaxDouble;

  for j := Low(Files) to High(Files) do
    if esUnsaved in Files[j].ElementStates then
      if Files[j].UnsavedSince < MinUnsavedSince then
        MinUnsavedSince := Files[j].UnsavedSince;

  if MinUnsavedSince < Now then
    SaveInterval := (Now - MinUnsavedSince) + DefaultInterval
  else
    SaveInterval := DefaultInterval;
end;

function TfrmMain.GetViewNodePositionLabel(aNode: PVirtualNode = nil): string;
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

procedure TfrmMain.SetViewFocusedNode(aNode: PVirtualNode);
begin
  OverrideViewFocusedNode := nil;
  vstView.FocusedNode := aNode;
end;

procedure TfrmMain.SetViewNodePositionLabel(const aViewLabel: string);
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
    if StickViewNodeLabel <> '*' then
      vstViewFocusedNode := LabelNode;
    FoundViewLabelNode := LabelNode;
  end;
end;

procedure TfrmMain.DoSetActiveRecord(const aMainRecord: IwbMainRecord; aForce: Boolean);
var
  i                           : Integer;
  ViewLabel: string;
begin
  PendingContainer := nil;
  PendingMainRecords := nil;
  PendingResetActiveTree := False;

  UserWasActive := True;

  ComparingSiblings := False;
  CompareRecords := nil;

  if not aForce then
    if (ActiveRecord = aMainRecord) and (Assigned(ActiveRecord) = (Length(ActiveRecords) > 0)) then
      Exit;

  Inc(ActiveRecordLock);
  vstReferencedBy.BeginUpdate;
  try
    vstView.BeginUpdate;
    try
      // automatic sticking to the current top visible node
      if StickViewNodeLabel = '*' then
        ViewLabel := GetViewNodePositionLabel
      // manual to the stored node label
      else if StickViewNodeLabel <> '' then
        ViewLabel := StickViewNodeLabel
      // no sticking
      else
        ViewLabel := '';

      ClearReferencedByListData;
      vstView.Clear;
      ClearViewTree;
      ActiveMaster := nil;
      ActiveIndex := NoColumn;
      ActiveRecord := aMainRecord;
      NodeForViewFocusedElement := nil;
      ColumnForViewFocusedElement := NoColumn;

      if Assigned(ActiveRecord) then begin
        bnPinned.Enabled := True;
        ActiveMaster := nil;
        if xeContext.LoaderDone then
          ActiveMaster := ActiveRecord.MasterOrSelf
        else
          ActiveMaster := ActiveRecord;

        var lRecord := ActiveRecord;
        if xeContext.LoaderDone then
          SetViewTree(
            function: TwbConflictTree
            begin
              Result := TwbConflictTree.CreateForMainRecord(ConflictView, lRecord, Files,
                procedure(const aMessage: string)
                begin
                  PostAddMessage(aMessage);
                end);
            end)
        else
          SetViewTree(
            function: TwbConflictTree
            begin
              Result := TwbConflictTree.CreateForElement(ConflictView, lRecord,
                procedure(const aMessage: string)
                begin
                  PostAddMessage(aMessage);
                end);
            end);

        vstView.ShowHint := True;
        vstView.Header.Options := vstView.Header.Options + [hoShowHint];
        with vstView.Header.Columns do begin
          BeginUpdate;
          try
            Clear;
            with Add do begin
              Text := '';
              Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
              Options := Options - [coDraggable, coShowDropMark];
              Options := Options + [coFixed];
            end;
            for I := Low(ActiveRecords) to High(ActiveRecords) do
              with Add do begin
                var lElement := ActiveRecords[i].Element;
                if Assigned(lElement) then begin
                  var lFile := lElement._File;
                  if Assigned(lFile) then begin
                    var lFileName := lFile.Name;
                    Text := lFileName;
                    Hint := lFileName;
                  end;
                end;
                Style := vsOwnerDraw;
                Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
                MinWidth := Width div 2;
                MaxWidth := Screen.DesktopWidth;
                Options := Options - [coAllowclick, coShowDropMark];
                Options := Options + [coAutoSpring, coDraggable];
                if ActiveRecord.Equals(ActiveRecords[i].Element) then
                  ActiveIndex := i;
              end;
            if Length(ActiveRecords) > 1 then
              with Add do begin
                Text := '';
                Width := 0;
                MinWidth := 0;
                MaxWidth := Screen.DesktopWidth;
                Options := Options - [coAllowclick, coDraggable, coShowDropMark];
                Options := Options + [coFiller];
              end;
          finally
            EndUpdate;
          end;
        end;
        if Assigned(ActiveMaster) and (Assigned(ActiveMaster.Def) or xeContext.LoaderDone) then begin
          BuildViewTree;
          ExpandView;
        end;

        SetViewNodePositionLabel(ViewLabel);
        if (vstView.FocusedColumn < 1) and (ColumnForViewFocusedElement < 1) and (ActiveIndex > NoColumn) then
          vstView.FocusedColumn := ActiveIndex + 1;
        UpdateColumnWidths;
        if vstView.FocusedColumn > NoColumn then
          vstView.ScrollIntoView(vstView.FocusedColumn, False);

        if pgMain.ActivePage <> tbsReferencedBy then
          pgMain.ActivePage := tbsView;
      end
      else begin
        if not bnPinned.Down then
          bnPinned.Enabled := False;
        with vstView.Header.Columns do begin
          BeginUpdate;
          try
            Clear;
            with Add do begin
              Text := '';
              Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
              Options := Options + [coFiller];
            end;
          finally
            EndUpdate;
          end;
        end;
      end;
    finally
      vstView.EndUpdate;
      if vstView.FocusedColumn > NoColumn then
        vstView.ScrollIntoView(vstView.FocusedColumn, False);
    end;

    if xeContext.LoaderDone and Assigned(ActiveMaster) {$IFDEF USE_PARALLEL_BUILD_REFS}and not xeContext.BuildingRefsParallel{$ENDIF} then begin
      vstReferencedBy.Tag := ActiveMaster.ReferencedByCount;
      if pgMain.ActivePage = tbsReferencedBy then begin
        PopulateReferencedByListData(ActiveMaster);
        ApplyReferencedByFilter;
      end;
    end else
      vstReferencedBy.Tag := 0;

    var lCurrentPage := pgMain.ActivePage;
    var lNoted := xeContext.LoaderDone and ShowReferencedByNote;
    tbsReferencedBy.TabVisible := xeContext.LoaderDone and ((vstReferencedBy.Tag > 0) or lNoted);
    if lCurrentPage = tbsReferencedBy then
      pgMain.ActivePage := tbsReferencedBy;
    UpdateReferencedByTabCaption;
  finally
    vstReferencedBy.EndUpdate;
    Dec(ActiveRecordLock);
  end;

  if Assigned(pgMain.ActivePage) then
    pgMain.ActivePage.Visible := True;
end;

procedure TfrmMain.ShowChangeReferencedBy(const OldFormID, NewFormID: TwbFormID; const aUpdate: TwbReferenceUpdate; aSilent: Boolean);
var
  Counter    : Integer;
  i          : Integer;
  s          : string;
  lUpdate    : TwbReferenceUpdate;
begin
  lUpdate := aUpdate;
  lUpdate.Items := Copy(aUpdate.Items);

  if aSilent then begin
    Counter := 0;
    for i := Low(lUpdate.Items) to High(lUpdate.Items) do
      if lUpdate.Items[i].Rec.IsEditable then
        Inc(Counter);
    if Counter <= 0 then
      Exit;

    if wbCurrentAction = '' then
      s := 'Updating referencing records'
    else
      s := '';

    PerformLongAction(s, '', procedure
    begin
      lUpdate.Apply(OldFormID, NewFormID);
    end);
    Exit;
  end;

  with TfrmFileSelect.Create(nil) do try
    Caption := 'Please select records to update';

    Counter := 0;
    for i := Low(lUpdate.Items) to High(lUpdate.Items) do begin
      CheckListBox1.AddItem(lUpdate.Items[i].Rec.Name + ' - ' + lUpdate.Items[i].Rec._File.Name, nil);
      if lUpdate.Items[i].Rec.IsEditable then begin
        CheckListBox1.ItemEnabled[i] := True;
        Inc(Counter)
      end else
        CheckListBox1.ItemEnabled[i] := False;
    end;

    if Counter <= 0 then begin
      ShowMessage('There are ' + IntToStr(Length(lUpdate.Items)) + ' records referencing FormID ' + OldFormID.ToDisplayString(xeContext.SlotLayout) + ' but none of them are in editable files.');
      Exit;
    end;

    if ShowModal <> mrOk then
      Exit;

    Counter := 0;
    for i := Low(lUpdate.Items) to High(lUpdate.Items) do begin
      lUpdate.Items[i].Selected := CheckListBox1.Checked[i];
      if lUpdate.Items[i].Selected then
        Inc(Counter);
    end;
    if Counter <= 0 then
      Exit;

    if wbCurrentAction = '' then
      s := 'Updating referencing records'
    else
      s := '';

    PerformLongAction(s, '', procedure
    begin
      lUpdate.Apply(OldFormID, NewFormID);
    end);

    if lUpdate.AnyFailed then
      ShowMessage('At least one record could not be updated. Check the message log for detailed error messages');

    for i := Pred(CheckListBox1.Count) downto 0 do
      if lUpdate.Items[i].Selected then
        CheckListBox1.Checked[i] := lUpdate.Items[i].Outcome = ruoUpdated
      else
        CheckListBox1.Items.Delete(i);

    Caption := 'These records have been successfully updated:';

    ShowModal;

  finally
    Free;
  end;
end;

procedure TfrmMain.ShowDeveloperMessage(aForce: Boolean);
var
  i           : Integer;
  LastShownOn : Int64;
begin
  i := Settings.ReadInteger('DeveloperMessage', 'Version', 0);

  if not aForce then
    if not wbPatron then begin
      LastShownOn := Settings.ReadInteger('DeveloperMessage', 'LastShownOn', 0);
      if LastShownOn + 14 <= Trunc(Date) then
        aForce := True;
    end;

  if aForce or (i < wbDeveloperMessageVersion) then
    with TfrmDeveloperMessage.Create(Self) do try

      if wbPatron then begin
        btnCancel.Cancel := True;
        btnCancel.Default := True;
        btnCancel.Enabled := True;
        btnCancel.Caption := 'Close';
        btnOK.Visible := False;
        btnOK.Default := False;
        btnOK.Enabled := False;
        btnKoFi.Visible := False;
        btnKoFi.Default := False;
        btnKoFi.Enabled := False;
        btnPayPal.Visible := False;
        btnKoFi.Default := False;
        btnKoFi.Enabled := False;
        ActiveControl := btnCancel;
        tmrEnableButton.Interval := 1;
      end;

      if i > 0 then
        cbDontShowAgain.Checked := True;

      if ShowModal = mrOk then
        if not wbPatron then
          case Choice of
            dmcKoFi:
              bnKoFi.Click;
            dmcPayPal:
              bnPayPal.Click;
          else
            bnPatreon.Click;
          end;

      Settings.WriteInteger('DeveloperMessage', 'LastShownOn', Trunc(Date));

      if cbDontShowAgain.Checked then
        Settings.WriteInteger('DeveloperMessage', 'Version', wbDeveloperMessageVersion)
      else
        Settings.WriteInteger('DeveloperMessage', 'Version', 0);

      Settings.UpdateFile;
    finally
      Free;
    end;

end;

procedure TfrmMain.ShrinkButtons;
var
  i: Integer;
begin
  with pnlBtn do
    for i := Pred(ControlCount) downto 0 do
      if Controls[i] is TSpeedButton then
        with TSpeedButton(Controls[i]) do
          if Tag = 0 then begin
            HelpKeyword := Hint;
            Hint := Caption;
            Caption := '';
            Constraints.MaxWidth := Width;
            Width := (Height - Glyph.Height) + Glyph.Width;
            ShowHint := not Hint.IsEmpty;
          end;

  bnNexusMods.Flat := not btnNexusModsNewVersion;
  bnGithub.Flat := not btnGithubNewVersion;
end;

procedure TfrmMain.splElementsMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbRight then
    pnlNav.Visible := not pnlNav.Visible;
end;

procedure TfrmMain.tbsMessagesShow(Sender: TObject);
begin
  ScrollToTheLastMessage;
  tbsMessages.Highlighted := False;
end;

procedure TfrmMain.tbsSpreadsheetShow(Sender: TObject);
var
  Signature                   : TwbSignature;

  procedure CollectKeywords(const aElement: IwbElement; slKeywords: TwbFastStringListCS; var arKeywords: TDynMainRecords);
  var
    MainRecord : IwbMainRecord;
    CER1       : IwbContainerElementRef;
    Keywords   : IwbContainerElementRef;
    Keyword    : IwbMainRecord;
    i          : Integer;
    s          : string;
  begin
    if not Supports(aElement, IwbMainRecord, MainRecord) then
      Exit;

    Supports(MainRecord, IwbContainerElementRef, CER1);

    if not Supports(MainRecord.ElementByPath['Keywords\KWDA'], IwbContainerElementRef, Keywords) then
      Exit;

    for i := 0 to Pred(Keywords.ElementCount) do
      if Supports(Keywords.Elements[i].LinksTo, IwbMainRecord, Keyword) then begin
        s := Keyword.LoadOrderFormID.ToString;
        if slKeywords.IndexOf(s) < 0 then begin
          SetLength(arKeywords, Succ(Length(arKeywords)));
          arKeywords[High(arKeywords)] := Keyword;
          slKeywords.AddObject(s, Pointer(Keyword)); //uncounted ref, kept alive via arKeywords reference
        end;
      end;
  end;

  function CheckHasKeywords(const aElement: IwbElement; aKeywords: TwbFastStringListCS): Boolean;
  var
    slItemKeywords : TwbFastStringListCS;
    arItemKeywords : TDynMainRecords;
    i, j           : Integer;
    FoundIt        : Boolean;
  begin
    Result := True;

    slItemKeywords := TwbFastStringListCS.CreateSorted;
    try
      CollectKeywords(aElement, slItemKeywords, arItemKeywords);
      if slItemKeywords.Count < aKeywords.Count then
        Exit(False); //no chance for slItemKeywords to include all of aKeywords;

      { Both slItemKeywords and aKeywords are sorted here. slItemKeywords must
        include all of aKeywords, but can contain more. }
      j := 0;
      for i := 0 to Pred(aKeywords.Count) do begin
        FoundIt := False;
        while j < slItemKeywords.Count do begin
          Inc(j);
          case CompareStr(aKeywords[i], slItemKeywords[Pred(j)]) of
            {aKeywords < slItemKeywords}
            Low(Integer)..-1: Exit(False); //a required keyword is missing, exit function
            {identical}
            0: begin
              FoundIt := True;
              Break;                      //exit the while loop
            end;
            {aKeywords > slItemKeywords}
            1..High(Integer): ;            //additional keyword in slItemKeywords, keep looping
          end;
        end;
        if not FoundIt then
          Exit(False);
      end;
    finally
      FreeAndNil(slItemKeywords);
    end;
  end;

  procedure ShowKeywordSelection(slKeywords: TwbFastStringListCS; var arKeywords: TDynMainRecords);
  var
    i           : Integer;
    NewKeywords : TDynMainRecords;
    sl2         : TwbFastStringListIC;
  begin
    sl2 := TwbFastStringListIC.CreateSorted(dupIgnore);
    try
      sl2.CommaText := Settings.ReadString(Signature + ' Spreadsheet', 'Keywords', '');

      with TfrmFileSelect.Create(nil) do try
        Caption := 'Select Keywords to filter on';

        for i := Low(arKeywords) to High(arKeywords) do begin
          CheckListBox1.AddItem(arKeywords[i].Name, Pointer(arKeywords[i]));
          if sl2.IndexOf(arKeywords[i].EditorID) >= 0 then
            CheckListBox1.Checked[Pred(CheckListBox1.Count)] := True;
        end;
        CheckListBox1.Sorted := True;

        slKeywords.Clear;
        slKeywords.Sorted := False;
        NewKeywords := nil;

        if ShowModal = mrOK then
          with CheckListBox1 do
            for i := 0 to Pred(Count) do
              if Checked[i] then
                slKeywords.AddObject(IwbMainRecord(Pointer(Items.Objects[i])).LoadOrderFormID.ToString, Items.Objects[i]);

        slKeywords.Sorted := True;

        sl2.Clear;
        with slKeywords do begin
          SetLength(NewKeywords, Count);
          for i := 0 to Pred(Count) do begin
            NewKeywords[i] := IwbMainRecord(Pointer(Objects[i]));
            sl2.Add(NewKeywords[i].EditorID);
          end;
        end;

        arKeywords := NewKeywords;
      finally
        Free;
      end;

      Settings.WriteString(Signature + ' Spreadsheet', 'Keywords', sl2.CommaText);
      Settings.UpdateFile;
    finally
      sl2.Free;
    end;
  end;

var
  i                           : Integer;
  j                           : Integer;
  _File                       : IwbFile;
  Group                       : IwbGroupRecord;
  Element                     : IwbElement;
  vstSpreadSheet              : TVirtualEditTree;
  sl2                         : TStringList;
  slKeywords                  : TwbFastStringListCS;
  arKeywords                  : TDynMainRecords;
begin
  if not xeContext.LoaderDone then
    Exit;

  arKeywords := nil;
  slKeywords := nil;
  try
    pnlNav.Hide;
    lblPath.Visible := False;

    vstSpreadSheet := ((Sender as TTabSheet).Controls[0] as TVirtualEditTree);
    if vstSpreadSheet.NodeDataSize > 0 then
      Exit;

    Signature := StrToSignature(Copy((Sender as TComponent).Name, 4, 4));
    //!!!
    with TfrmFileSelect.Create(nil) do try

      Caption := 'Select files to compare';

      sl2 := TStringList.Create;
      try
        sl2.Sorted := True;
        sl2.Duplicates := dupIgnore;
        sl2.CommaText := Settings.ReadString(Signature + ' Spreadsheet', 'Selection', '');

        for i := Low(Files) to High(Files) do
          if Files[i].HasGroup(Signature) then begin
            CheckListBox1.AddItem(Files[i].FileName, Pointer(Files[i]));
            if sl2.IndexOf(Files[i].FileName) >= 0 then
              CheckListBox1.Checked[Pred(CheckListBox1.Items.Count)] := True;
          end;
        CheckListBox1.Sorted := True;

        sl2.Clear;
        if ShowModal = mrOK then begin
          for i := 0 to Pred(CheckListBox1.Count) do
            if CheckListBox1.Checked[i] then
              sl2.Add(CheckListBox1.Items[i]);

          Settings.WriteString(Signature + ' Spreadsheet', 'Selection', sl2.CommaText);
          Settings.UpdateFile;
        end else
          for i := 0 to Pred(CheckListBox1.Count) do
            CheckListBox1.Checked[i] := False;
      finally
        FreeAndNil(sl2);
      end;

      if xeContext.GameDefObj.IsSkyrim then begin
        slKeywords := TwbFastStringListCS.CreateSorted;
        for i := 0 to Pred(CheckListBox1.Count) do
          if CheckListBox1.Checked[i] then begin
            _File := IwbFile(Pointer(CheckListBox1.Items.Objects[i]));
            Group := _File.GroupBySignature[Signature];
            for j := 0 to Pred(Group.ElementCount) do begin
              Element := Group.Elements[j];
              CollectKeywords(Element, slKeywords, arKeywords);
            end;
          end;
        if slKeywords.Count > 0 then
          ShowKeywordSelection(slKeywords, arKeywords);

        if slKeywords.Count < 1 then
          FreeAndNil(slKeywords);
      end;

      vstSpreadSheet.BeginUpdate;
      try
        vstSpreadSheet.Clear;
        vstSpreadSheet.NodeDataSize := vstSpreadSheet.Header.Columns.Count * SizeOf(TSpreadSheetNodeData);

        for i := 0 to Pred(CheckListBox1.Count) do
          if CheckListBox1.Checked[i] then begin
            _File := IwbFile(Pointer(CheckListBox1.Items.Objects[i]));
            Group := _File.GroupBySignature[Signature];
            for j := 0 to Pred(Group.ElementCount) do begin
              Element := Group.Elements[j];
              if not Assigned(slKeywords) or CheckHasKeywords(Element, slKeywords) then begin
                vstSpreadSheet.AddChild(nil, Pointer(Element));
                Element._AddRef;
              end;
            end;
          end;

        with vstSpreadSheet.Header.Columns do
          for i := 0 to Pred(Count) do
            with Items[i] do
              MaxWidth := 250;
        vstSpreadSheet.Header.AutoFitColumns(False);
        with vstSpreadSheet.Header.Columns do
          for i := 0 to Pred(Count) do
            with Items[i] do
              MaxWidth := 1000;
      finally
        vstSpreadSheet.EndUpdate;
      end;
    finally
      Free;
    end;
  finally
    FreeAndNil(slKeywords);
    arKeywords := nil;
  end;
end;

procedure TfrmMain.tbsViewShow(Sender: TObject);
begin
  tbsView.TabVisible := True;
  pnlNav.Show;
  var lNode := vstNav.FocusedNode;
  if vstNavLastChangeNode <> lNode then
    vstNavChange(vstNav, lNode);
end;

procedure TfrmMain.tmrShutdownTimer(Sender: TObject);
begin
  tmrShutdown.Enabled := False;
  Close;
end;

procedure TfrmMain.EndQuickCleanAfterFailedSave;
begin
  if not xeAutoExit then
    Exit;
  UnattendedSaveFailed := True;
  CheckResult := 1;
  tmrShutdown.Enabled := True;
end;

procedure TfrmMain.tmrStartupTimer(Sender: TObject);
begin
  tmrStartup.Enabled := False;
  if InitStarted or ClosedDown then
    Exit;
  InitStarted := True;

  DoInit;
end;

procedure TfrmMain.tmrUpdateColumnWidthsTimer(Sender: TObject);
begin
  if InNestedLoop then
    Exit;
  tmrUpdateColumnWidths.Enabled := False;
  UpdateColumnWidths;
end;

procedure TfrmMain.tmrViewFilterApplyTimer(Sender: TObject);
begin
  if InNestedLoop then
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

procedure TfrmMain.UpdateColumnWidths;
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

      if mniViewColumnWidthFitText.Checked or mniViewColumnWidthFitSmart.Checked then
        AutoFitColumns(False, smaAllColumns, 0, 0)
      else
        Columns[0].Width := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));

      if Count > 2 then begin

        repeat
          ClientWidth := vstView.ClientWidth;

          if mniViewColumnWidthFitAll.Checked or mniViewColumnWidthFitSmart.Checked then begin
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

          if mniViewColumnWidthFitText.Checked or mniViewColumnWidthFitSmart.Checked then begin
            AutoFitColumns(False, smaAllColumns, 1);
            if mniViewColumnWidthFitSmart.Checked then
              for i := 1 to (Count - 2) do
                Columns[i].Width := Max(Columns[i].MinWidth, Min(Columns[i].Width, ClientWidth));
          end;

          ColWidth := 0;
          MinWidth := 0;
          if mniViewColumnWidthFitSmart.Checked then begin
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
          end else if mniViewColumnWidthFitText.Checked then
            Break;

          if mniViewColumnWidthFitAll.Checked then begin
            ColWidth := (vstView.ClientWidth - Columns[0].Width) div (Count - 2);
            for i := 1 to (Count - 2) do
              Columns[i].Width := ColWidth;
          end else begin
            ColWidth := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
            for i := 1 to Pred(Count) do
              Columns[i].Width := ColWidth;
          end;

        until True;

      end;

      if Count = 2 then begin
        if mniViewColumnWidthFitText.Checked or mniViewColumnWidthFitSmart.Checked then begin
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

procedure TfrmMain.UpdatePnlCancelPosition;
begin
  pnlCancel.SetBounds(
    (ClientWidth - pnlCancel.Width) div 2,
    (ClientHeight - pnlCancel.Height) div 2,
    pnlCancel.Width,
    pnlCancel.Height
  );
end;

procedure TfrmMain.UpdatePnlCancelVisible;
var
  WasVisible : Boolean;
begin
  UpdatePnlCancelPosition;
  WasVisible := pnlCancel.Visible;
  pnlCancel.Visible := not pnlClient.Enabled;
  if pnlCancel.Visible <> WasVisible then
    wbForceTerminate := False;
  if pnlCancel.Visible then
    pnlCancel.BringToFront;
end;

procedure TfrmMain.SetDefaultNodeHeight(aHeight: Integer; aScaleNodes: Boolean);

  procedure SetTreeHeights(aTree: TVirtualEditTree);
  begin
    aTree.HandleNeeded;
    if aScaleNodes and (aHeight > 0) and (aTree.DefaultNodeHeight <> aHeight) then
      aTree.ScaleNodeHeights(aHeight, aTree.DefaultNodeHeight);
    aTree.DefaultNodeHeight := aHeight;
    aTree.Header.Height := aHeight + 3;
  end;

begin
  SetTreeHeights(vstNav);
  SetTreeHeights(vstView);
  SetTreeHeights(vstSpreadSheetWeapon);
  SetTreeHeights(vstSpreadSheetArmor);
  SetTreeHeights(vstSpreadSheetAmmo);
  SetTreeHeights(vstReferencedBy);
end;

function TfrmMain.ValidateCRC(const aFileName  : string;
                              const aValidCRCs : TDynCardinalArray;
                                out aFileCRC   : Cardinal)
                                               : Boolean;
var
  i: Integer;
begin
  aFileCRC := 0;
  Result := Length(aValidCRCs) < 1;
  if not Result then begin
    if Assigned(FileCRCs) and FileCRCs.Find(aFileName, i) then
      aFileCRC := Cardinal(FileCRCs.Objects[i])
    else begin
      try
        aFileCRC := TwbHash.CRC32(xeContext.Settings.DataPath + aFileName);
      except
        aFileCRC := 0;
      end;
      if not Assigned(FileCRCs) then
        FileCRCs := TwbFastStringListIC.CreateSorted;
      FileCRCs.AddObject(aFileName, TObject(aFileCRC));
    end;
    for i := Low(aValidCRCs) to High(aValidCRCs) do
      if aValidCRCs[i] = aFileCRC then
        Exit(True);
  end;
end;

procedure TfrmMain.tmrCheckUnsavedTimer(Sender: TObject);
var
  i, j                        : Integer;
  sl                          : TStringList;
  FoundExpired                : Boolean;
begin
  if not xeContext.LoaderDone then
    Exit;

  if UserWasActive then begin
    if not ScriptRunning then //count running script as user activity
      UserWasActive := False;
    TotalUsageTime := TotalUsageTime + 1 / 24 / 60 / 2;
    Settings.WriteFloat('Usage', 'TotalTime', TotalUsageTime);
    Settings.UpdateFile;
    {
    if (RateNoticeGiven < 2) and (TotalUsageTime > 1 / 8) then begin
      RateNoticeGiven := 2;
      Settings.WriteInteger('Usage', 'RateNoticeGiven', RateNoticeGiven);
      Settings.UpdateFile;
      ShowMessage('You''ve been actively using this program for a while now.'#13#13 +
        'If you should find this program useful I would greatly appreciate it if you ' +
        'would go to the download page at '+SiteName[xeGameMode]+' Nexus and give it an endorsement.'#13#13 +
        'If you have already endorsed this program I would like to thank you for your support and '+
        'if you have any suggestions how to improve this program please don''t hesitate to let me know about '+
        'them via the release topic on the Bethesda Game Studios Forums.');
    end;
    }
  end;

  if InNestedLoop then
    Exit;

  if not pnlClient.Enabled then
    Exit;

  if not xeContext.Settings.EditAllowed then
    Exit;

  if xeToolMode in wbAutoModes then
    Exit;

  if not ShowUnsavedHint then
    Exit;

  // skip if Left mouse button is pressed, could be indication of active drag&drop or other action in progress
  if GetAsyncKeyState(VK_LBUTTON) and $8000 <> 0 then
    Exit;

  if not Assigned(vstView) then
    Exit;
  if not Assigned(vstNav) then
    Exit;

  if vstView.IsEditing then
    Exit;

  if jbhSave.Active then
    Exit;

  if not Assigned(bnMainMenu) then
    Exit;

  FoundExpired := False;
  sl := TStringList.Create;
  try
    sl.TrailingLineBreak := False;
    j := 0;
    for i := Low(Files) to High(Files) do
      if esUnsaved in Files[i].ElementStates then begin
        if Files[i].UnsavedSince < Now - SaveInterval then
          FoundExpired := True;

        if Files[i].UnsavedSince < Now then begin
          if sl.Count >= MaxSaveListCount then
            Inc(j)
          else
            sl.Add(Files[i].Name + ' ('+FormatDateTime('hh:nn', Now - Files[i].UnsavedSince)+')');
        end;
      end;
    if j > 0 then
      sl.Add('(+'+j.ToString+' more)');

    if FoundExpired then begin
      jbhSave.ActivateHint(bnMainMenu, sl.Text, 'You have unsaved changes. Do you want to save now?', 30000);
      SetSaveInterval;
    end;
  finally
    sl.Free;
  end;
end;

procedure TfrmMain.tmrGeneratorTimer(Sender: TObject);
begin
{$IFDEF XE_TEST_CONTROL_POINTS}
  if xeTestSwitches.Pump <> '' then
    TestPumpNote('generator tick: closed down ' + BoolToStr(ClosedDown, True) + ', generator started ' + BoolToStr(GeneratorStarted, True) +
      ', close in progress ' + BoolToStr(CloseInProgress, True) + ', close deferred ' + BoolToStr(CloseDeferred, True) +
      ', session end pending ' + BoolToStr(SessionEndPending, True), True);
{$ENDIF}
  if CloseInProgress or CloseDeferred or SessionEndPending or ClosedDown then
    Exit;
  tmrGenerator.Enabled := False;
  if GeneratorStarted then
    Exit;
  GeneratorStarted := True;
  try
    if xeToolMode = tmLODGen then
      DoGenerateLOD
    else if xeToolMode = tmScript then
      try
        DoRunScript;
      except
        CheckResult := 1;
        raise;
      end;
  finally
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

const
  cLoadReportModes = [tmOnamUpdate, tmMasterUpdate, tmMasterRestore, tmESMify, tmESPify, tmSortAndCleanMasters, tmCheckForITM,
    tmCheckForDR, tmCheckForErrors];

procedure TfrmMain.tmrMessagesTimer(Sender: TObject);
var
  ChangesMade : Boolean;
begin
  if (ShowNexusModsHint <> 0) and (ShowNexusModsHint < Now) then
    if NexusModsVersion > VersionString then begin
      if not (jbhPatreon.Active or jbhGitHub.Active) then begin
        bnNexusMods.ShowHint := True;

        if wbShrinkButtons then begin
          bnNexusMods.HelpKeyword := 'A newer version is available on NexusMods: ' + NexusModsVersion;
          bnNexusMods.Flat := False;
        end else bnNexusMods.Hint := 'A newer version is available on NexusMods: ' + NexusModsVersion;

        if Settings.ReadInteger('NexusMods', 'SnoozeDate', 0) <> Trunc(Now) then
        //if NexusModsVersion > TwbVersion(Settings.ReadString('NexusMods', 'SnoozeVersion', '')) then
          if wbShrinkButtons then
            jbhNexusMods.ActivateHint(bnNexusMods, bnNexusMods.HelpKeyword, '', 20000)
          else jbhNexusMods.ActivateHint(bnNexusMods, bnNexusMods.Hint, '', 20000);
        ShowNexusModsHint := 0;
      end;

      bnNexusMods.Font.Style := bnNexusMods.Font.Style + [fsBold, fsUnderline];
      btnNexusModsNewVersion := true;

    end else begin
      bnNexusMods.ShowHint := True;
      if wbShrinkButtons then
        bnNexusMods.HelpKeyword := 'Current version on NexusMods: ' + NexusModsVersion
      else bnNexusMods.Hint := 'Current version on NexusMods: ' + NexusModsVersion;
      ShowNexusModsHint := 0;
    end;

  if (ShowGitHubHint <> 0) and (ShowGitHubHint < Now) then
    if GitHubVersion > VersionString then begin
      if not (jbhPatreon.Active or jbhNexusMods.Active) then begin
        bnGitHub.ShowHint := True;

        if wbShrinkButtons then begin
          bnGitHub.HelpKeyword := 'A newer version is available on GitHub: ' + GitHubVersion;
          bnGitHub.Flat := False;
        end else bnGitHub.Hint := 'A newer version is available on GitHub: ' + GitHubVersion;

        if Settings.ReadInteger('GitHub', 'SnoozeDate', 0) <> Trunc(Now) then
        //if GitHubVersion > TwbVersion(Settings.ReadString('GitHub', 'SnoozeVersion', '')) then
          if wbShrinkButtons then
            jbhGitHub.ActivateHint(bnGitHub, bnGitHub.HelpKeyword, '', 20000)
          else jbhGitHub.ActivateHint(bnGitHub, bnGitHub.Hint, '', 20000);
        ShowGitHubHint := 0;
      end;

      bnGitHub.Font.Style := bnGitHub.Font.Style + [fsBold, fsUnderline];
      btnGithubNewVersion := true;

    end else begin
      bnGitHub.ShowHint := True;
      if wbShrinkButtons then
        bnGitHub.HelpKeyword := 'Current version on GitHub: ' + GitHubVersion
      else bnGitHub.Hint := 'Current version on GitHub: ' + GitHubVersion;
      ShowGitHubHint := 0;
    end;

  if Assigned(NewMessages) and (NewMessages.Count > 0) then begin
    mmoMessages.Lines.AddStrings(NewMessages);
    NewMessages.Clear;
    ScrollToTheLastMessage;
    stbMain.Panels[0].Text := mmoMessages.Lines[Pred(mmoMessages.Lines.Count)];
    if pgMain.ActivePage <> tbsMessages then
      tbsMessages.Highlighted := True;
  end;

  if AutoDone then begin
    AutoDone := False;
    frmMain.Close;   // Wait until NewMessages are processed.
  end;

  if (xeToolMode in cLoadReportModes) and xeContext.LoaderDone and not MainLoadTerminated and not xeMasterUpdateDone and not InNestedLoop then begin
    xeMasterUpdateDone := True;
    ChangesMade := False;
    if xeContext.LoaderError then begin
      xeContext.Settings.DontSave := True;
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] --= Error =--');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] An error occured while loading your active modules.');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Please look at the log above to determine which of your modules caused that problem.');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] The most likely reason for this is a module file that contains structural errors.');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + ']');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] !!! No changes have been made to any of your active modules.');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] !!! You have to resolve the problem and run this program again.');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + ']');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Loading and saving the problematic module in CS/GECK/CK can sometimes produce');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] a working version. But it is recommended to contact the author of the module');
      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] to get the original fixed.');
      if xeUnattended then
        AutoDone := True;
    end else try
{$IFDEF XE_TEST_CONTROL_POINTS}
      if xeTestSwitches.FileLists <> '' then
        TestWriteFileLists;
      if xeTestSwitches.ToolModeFault then
        raise Exception.Create('Fault raised by -testtoolmodefault');
{$ENDIF}
      var lReport: TProc<string> := procedure(aText: string)
        begin
          AddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] ' + aText);
        end;
      if (xeToolMode = tmSortAndCleanMasters) then
        ChangesMade := xeContext.SortAndCleanMasters(xeModulesToUse)
      else if (xeToolMode in [tmMasterRestore, tmESPify]) then
        ChangesMade := xeContext.ClearEspESMFlags(lReport)
      else if (xeToolMode in [tmCheckForErrors, tmCheckForITM, tmCheckForDR]) then begin
{$IFDEF XE_TEST_CONTROL_POINTS}
        if (xeToolMode in [tmCheckForITM, tmCheckForDR]) and (xeTestSwitches.StateManifest <> '') then
          TestWriteStateManifest(Files[High(Files)]);
{$ENDIF}
        if xeToolMode = tmCheckForErrors then begin
          JumpTo(Files[High(Files)].Header, False);
          vstNav.ClearSelection;
          vstNav.FocusedNode := vstNav.FocusedNode.Parent;
          vstNav.Selected[vstNav.FocusedNode] := True;
        end;
        DoSetActiveRecord(nil);
        pgMain.ActivePage := tbsMessages;
        try
          if xeToolMode = tmCheckForErrors then begin
            mniNavCheckForErrorsClick(Nil);
            if ErrorsCount>126 then
              CheckResult := 127
            else
              CheckResult := ErrorsCount;
          end else begin
            UserWasActive := True;
            DisableConflictViewModes;
            var lClean := TwbQuickClean.Create(Files[High(Files)], ConflictView,
              procedure(const aText: string) begin PostAddMessage(aText); end,
              procedure(const aText: string) begin wbProgress(aText); end);
            try
              lClean.CountOnly := True;
              PerformLongAction('', '', procedure
              begin
                lClean.Filter;
                if xeToolMode = tmCheckForITM then
                  lClean.RemoveIdentical
                else
                  lClean.Undelete;
              end, True);
              var lCount := lClean.Counts.Undeleted;
              if xeToolMode = tmCheckForITM then
                lCount := lClean.Counts.Removed;
              if lCount>126 then
                CheckResult := 127
              else
                CheckResult := lCount;
            finally
              lClean.Free;
            end;
          end;
        finally
{$IFDEF XE_TEST_CONTROL_POINTS}
          if (xeToolMode in [tmCheckForITM, tmCheckForDR]) and (xeTestSwitches.StateManifest <> '') then
            TestWriteStateManifestEnd;
{$ENDIF}
          xeContext.Settings.DontSave := True;
        end;
      end else if xeToolMode in [tmMasterUpdate, tmESMify] then begin
        if xeContext.Settings.MasterUpdateFilterONAM then
          xeContext.MarkMasterOnamsForRebuild;
        ChangesMade := xeContext.FlagPluginsESM(lReport);
      end else if xeToolMode = tmOnamUpdate then begin
        ChangesMade := xeContext.MarkPluginOnamsForRebuild(lReport);
        if ChangesMade then begin
          Settings.WriteBool('Options', 'AlwaysSaveOnam', True);
          Settings.UpdateFile;
        end;
      end;

{$IFDEF XE_TEST_CONTROL_POINTS}
      TestSaveCaller('automode');
{$ENDIF}
      var lSaveResult := SaveChanged;
      if lSaveResult = srNothingToDo then
        ChangesMade := False;

      if (lSaveResult >= srAbort) and xeUnattended then begin
        UnattendedSaveFailed := True;
        CheckResult := xeFailureExitCode;
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] --= Error =--');
        AutoDone := True;
        Exit;
      end;

      PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] --= All Done =--');
      if ChangesMade then begin
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] You have to close this program to finalize renaming of the .save files.');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] It is still possible for the renaming to fail if any of your original module files is still open by another process.')
      end else begin
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] None of your active modules required changes.');
      end;
      if (xeToolMode in [tmOnamUpdate, tmMasterUpdate]) then begin
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + ']');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] !!! Remember to run this program again any time you make changes to your active mods. !!!.');
      end else
        if (xeToolMode in wbPluginModes) then
          AutoDone := true;
      if xeAutoExit then
        AutoDone := True;
{$IFDEF XE_TEST_CONTROL_POINTS}
      if xeTestSwitches.ToolModeAuto then
        AutoDone := True;
{$ENDIF}

    except
      on E: Exception do begin
        xeContext.Settings.DontSave := True;
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] --= Error =--');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Error: <' + E.ClassName + ': ' + E.Message + '>');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] An error occured while trying to modify the file or saving the modified files.');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Please look at the log above to determine which of your modules caused that problem.');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] The most likely reason for this is a module file that contains structural errors.');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + ']');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] !!! No changes have been made to any of your active modules.');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] !!! You have to resolve the problem and run this program again.');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + ']');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] Loading and saving the problematic module in CS/GECK/CK can sometimes produce');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] a working version. But it is recommended to contact the author of the module');
        PostAddMessage('[' + wbFormatElapsedTime( Now - wbStartTime) + '] to get the original fixed.');
        if xeUnattended then begin
          CheckResult := xeFailureExitCode;
          AutoDone := True;
        end;
      end;
    end;
  end;
end;

procedure TfrmMain.tmrPendingSetActiveTimer(Sender: TObject);
begin
  if InNestedLoop then
    Exit;
  tmrPendingSetActive.Enabled := False;
  if Assigned(PendingContainer) then
    DoSetActiveContainer(PendingContainer)
  else if Assigned(PendingMainRecords) then
    DoSetActiveRecord(Copy(PendingMainRecords));
end;

procedure TfrmMain.tmrReferencedByFilterApplyTimer(Sender: TObject);
begin
  if InNestedLoop then
    Exit;
  tmrReferencedByFilterApply.Enabled := false;
  ApplyReferencedByFilter;
end;

function SpreadSheetEnchantment(const aMainRecord: IwbMainRecord; const aSignature: TwbSignature): IwbElement;
var
  Enchantment                 : IwbContainer;
begin
  Result := nil;
  if Supports(aMainRecord.ElementByName['Enchantment'], IwbContainer, Enchantment) then
    Result := Enchantment.RecordBySignature[aSignature];
end;

procedure TfrmMain.vstSpreadSheetAmmoInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
var
  NodeDatas                   : PSpreadsheetNodeDatas;
  MainRecord                  : IwbMainRecord;
  Rec                         : IwbRecord;
begin
  NodeDatas := Sender.GetNodeData(Node);
  if not Assigned(NodeDatas) then
    Exit;

  if not Supports(NodeDatas[0].Element, IwbMainRecord, MainRecord) then
    Exit;

  NodeDatas[2].Element := MainRecord.RecordBySignature['EDID'];
  NodeDatas[3].Element := MainRecord.RecordBySignature['FULL'];

  if xeContext.GameDefObj.IsOblivion then begin
    NodeDatas[4].Element := SpreadSheetEnchantment(MainRecord, 'ENAM');

    Rec := MainRecord.RecordBySignature['DATA'];
    if Assigned(Rec) then begin
      NodeDatas[5].Element := Rec.ElementByName['Speed'];
      NodeDatas[6].Element := Rec.ElementByName['Value'];
      NodeDatas[7].Element := Rec.ElementByName['Weight'];
      NodeDatas[8].Element := Rec.ElementByName['Damage'];
    end;
  end else begin
    Rec := MainRecord.RecordBySignature['DATA'];
    if Assigned(Rec) then begin
      NodeDatas[4].Element := Rec.ElementByName['Projectile'];
      NodeDatas[6].Element := Rec.ElementByName['Value'];
      NodeDatas[8].Element := Rec.ElementByName['Damage'];
      NodeDatas[9].Element := Rec.ElementByName['Flags'];
    end;
  end;
end;

procedure TfrmMain.vstSpreadsheetArmorInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
var
  NodeDatas                   : PSpreadsheetNodeDatas;
  MainRecord                  : IwbMainRecord;
  Rec                         : IwbRecord;
begin
  NodeDatas := Sender.GetNodeData(Node);
  if not Assigned(NodeDatas) then
    Exit;

  if not Supports(NodeDatas[0].Element, IwbMainRecord, MainRecord) then
    Exit;

  NodeDatas[2].Element := MainRecord.RecordBySignature['EDID'];
  NodeDatas[3].Element := MainRecord.RecordBySignature['FULL'];

  if xeContext.GameDefObj.IsOblivion then begin
    NodeDatas[4].Element := SpreadSheetEnchantment(MainRecord, 'ENAM');

    Rec := MainRecord.RecordBySignature['BMDT'];
    if Assigned(Rec) then begin
      NodeDatas[5].Element := Rec.ElementByName['Biped Flags'];
      NodeDatas[6].Element := Rec.ElementByName['General Flags'];
    end;

    Rec := MainRecord.RecordBySignature['DATA'];
    if Assigned(Rec) then begin
      NodeDatas[7].Element := Rec.ElementByName['Armor'];
      NodeDatas[8].Element := Rec.ElementByName['Value'];
      NodeDatas[9].Element := Rec.ElementByName['Health'];
      NodeDatas[10].Element := Rec.ElementByName['Weight'];
    end;
  end else begin
    {Enchantment}
    NodeDatas[4].Element := MainRecord.RecordBySignature['EITM'];

    Rec := MainRecord.RecordBySignature['BODT'];
    if not Assigned(Rec) then
      Rec := MainRecord.RecordBySignature['BOD2'];

    if Assigned(Rec) then begin
      {Slots}
      NodeDatas[5].Element := Rec.ElementByName['First Person Flags'];
      {Type}
      NodeDatas[6].Element := Rec.ElementByName['Armor Type'];
    end;

    {Armor}
    NodeDatas[7].Element := MainRecord.RecordBySignature['DNAM'];

    Rec := MainRecord.RecordBySignature['DATA'];
    if Assigned(Rec) then begin
      {Value}
      NodeDatas[8].Element := Rec.ElementByName['Value'];
      {Weight}
      NodeDatas[10].Element := Rec.ElementByName['Weight'];
    end;

    NodeDatas[11].Element := MainRecord.RecordBySignature['ETYP'];
    NodeDatas[12].Element := MainRecord.RecordBySignature['TNAM'];
  end;
end;

procedure TfrmMain.vstViewAdvancedHeaderDraw(Sender: TVTHeader; var PaintInfo: THeaderPaintInfo; const Elements: THeaderPaintElements);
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

procedure TfrmMain.vstViewBeforeCellPaint(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; CellPaintMode: TVTCellPaintMode; const CellRect: TRect; var ContentRect: TRect);
var
  NodeDatas                   : PViewNodeDatas;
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

procedure TfrmMain.vstViewBeforeItemErase(Sender: TBaseVirtualTree;
  TargetCanvas: TCanvas; Node: PVirtualNode; ItemRect: TRect;
  var ItemColor: TColor; var EraseAction: TItemEraseAction);
var
  NodeDatas                   : PViewNodeDatas;
begin
  NodeDatas := ViewCells(Node);
  if NodeDatas[0].ConflictAll >= caNoConflict then
    ItemColor := wbLighter(ConflictAllToColor(NodeDatas[0].ConflictAll), 0.85)
  else
    Exit;

  EraseAction := eaColor;
end;

procedure TfrmMain.vstViewCheckHotTrack(Sender: TBaseVirtualTree;
  HotNode: PVirtualNode; HotColumn: TColumnIndex; var Allow: Boolean);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  Allow := False;

  if HotColumn < 1 then
    Exit;
  if GetKeyState(VK_CONTROL) >= 0 then
    Exit;

  Dec(HotColumn);

  if (HotColumn < Low(ActiveRecords)) or (HotColumn > High(ActiveRecords)) then
    Exit;

  NodeDatas := ViewCells(HotNode);
  if not Assigned(NodeDatas) then
    Exit;

  Element := NodeDatas[HotColumn].Element;
  if not Assigned(Element) then
    Exit;

  var lLinksTo := Element.LinksTo;
  if not Assigned(lLinksTo) then
    lLinksTo := Element.SummaryLinksTo;

  Allow := Assigned(lLinksTo) and not lLinksTo.Equals(ActiveRecord);
end;

procedure TfrmMain.vstViewClick(Sender: TObject);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  if vstView.HotColumn < 1 then
    Exit;
  if GetKeyState(VK_CONTROL) >= 0 then
    Exit;
  if not vstView.HotTrack then
    Exit;

  if (Pred(vstView.HotColumn) < Low(ActiveRecords)) or (Pred(vstView.HotColumn) > High(ActiveRecords)) then
    Exit;

  NodeDatas := ViewCells(vstView.HotNode);
  if not Assigned(NodeDatas) then
    Exit;

  Element := NodeDatas[Pred(vstView.HotColumn)].Element;
  if not Assigned(Element) then
    Exit;

  var lLinksTo := Element.LinksTo;
  if not Assigned(lLinksTo) then
    lLinksTo := Element.SummaryLinksTo;

  if Assigned(lLinksTo) and not lLinksTo.Equals(ActiveRecord) then begin
    ForwardHistory := nil;
    JumpTo(lLinksTo, False);
  end;
end;

procedure TfrmMain.vstViewCollapsed(Sender: TBaseVirtualTree; Node: PVirtualNode);
var
  NodeDatas                   : PViewNodeDatas;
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
        PostMessage(Handle, WM_USER + 5, 0, 0);
      end else begin
        NodeDatas[i].Container.Collapsed := tbTrue;
        UpdateColumnWidths;
      end;
    end;
end;

procedure TfrmMain.vstViewCollapsing(Sender: TBaseVirtualTree;
  Node: PVirtualNode; var Allowed: Boolean);
begin
  //Allowed := False;
end;

Type
  TwbComboEditLink = class(TComboEditLink)
  private
    FCachedIndex: Integer;
    FIndexMap: TDictionary<string, Integer>;
    procedure ComboEnter(Sender: TObject);
  protected
    procedure PrepareEditControl; override; final;
    procedure SetEditText(const Value: WideString); override; final;
  public
    constructor Create(AOwner: TPersistent); override; final;
    destructor Destroy; override; final;
    procedure SetBounds(R: TRect); override; final;
  end;

  TwbCheckComboEditLink = class(TcheckComboEditLink)
  end;

procedure TfrmMain.vstViewCreateEditor(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; out EditLink: IVTEditLink);
var
  NodeDatas                   : PViewNodeDatas;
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

  Element := NodeDatas[Column].Element;
  if not Assigned(Element) then
    Exit;

  vstCreateEditor(Element, EditLink);
end;

type
  {WARNING: This is correct for Delphi 10.2 Tokyo. Might need to be adjusted for other Delphi versions. Still valid like this up to Delphi 13}
  TStringListPrivateHacker = class(TStrings)
  protected
    FList: TStringItemList;
    FCount: Integer;
    FCapacity: Integer;
    FSorted: Boolean;
  end;

procedure TfrmMain.vstCreateEditor(const aElement: IwbElement; out EditLink: IVTEditLink);
var
  lEditInfo                   : TArray<string>;
  {$IFNDEF LiteVersion}
  i                           : Integer;
  TextLink                    : TcxTextEditLink;
  ComboLink                   : TcxComboEditLink;
  CheckComboLink              : TcxCheckComboEditLink;
  {$ELSE}
  ComboLink                   : TwbComboEditLink;
  CheckComboLink              : TwbCheckComboEditLink;
  {$ENDIF}
begin
  case aElement.EditType of
  {$IFNDEF LiteVersion}
    etDefault: begin
      TextLink := TcxTextEditLink.Create;
      EditLink := TextLink;
    end;
    etComboBox: begin
      ComboLink := TcxComboEditLink.Create;
      EditLink := ComboLink;
      lEditInfo := ViewEditInfo(aElement);
      with ComboLink.Properties do begin
        with Items do begin
          BeginUpdate;
          try
            Clear;
            AddStrings(lEditInfo);
          finally
            EndUpdate;
          end;
        end;
        if LookupItems.Count > 1000 then
          {FormID and NAME lists of this size arrive sorted}
          TStringListPrivateHacker(LookupItems).FSorted := True
        else
          Sorted := True;
        DropDownRows := 16;
      end;
    end;
    etCheckComboBox: begin
      CheckComboLink := TcxCheckComboEditLink.Create;
      EditLink := CheckComboLink;
      lEditInfo := ViewEditInfo(aElement);

      with CheckComboLink.Properties do begin
        with Items do begin
          Clear;
          for i := Low(lEditInfo) to High(lEditInfo) do
            AddCheckItem(lEditInfo[i]);
        end;
        DropDownRows := Length(lEditInfo);
        if DropDownRows > 32 then
          DropDownRows := 32;
        Delimiter := ', ';
        ShowEmptyText := False;
        DropDownAutoWidth := True;
      end;
    end;
    {$ELSE}
    etComboBox: begin
      ComboLink := TwbComboEditLink.Create;
      EditLink := ComboLink;
      lEditInfo := ViewEditInfo(aElement);
      with ComboLink.PickList do begin
        BeginUpdate;
        try
          Clear;
          AddStrings(lEditInfo);
        finally
          EndUpdate;
        end;
      end;
    end;
    etCheckComboBox: begin
      CheckComboLink := TwbCheckComboEditLink.Create;
      EditLink := CheckComboLink;
      lEditInfo := ViewEditInfo(aElement);
      with CheckComboLink.PickList do begin
        BeginUpdate;
        try
          Clear;
          AddStrings(lEditInfo);
        finally
          EndUpdate;
        end;
      end;
    end;
  {$ENDIF}
  end;
end;

procedure TfrmMain.vstViewDblClick(Sender: TObject);
begin
  UserWasActive := True;

  if (vstView.FocusedColumn = 0) then begin
    if ComparingSiblings then
      mniViewSort.Click
    else begin
      vstView.ToggleNode(vstViewFocusedNode);
      if DelayedExpandView then begin
        DelayedExpandView := False;
        ExpandView;
      end;
    end;
    Exit;
  end;

  var NodeDatas : PViewNodeDatas := ViewCells(vstViewFocusedNode);
  if Assigned(NodeDatas) then begin

    var ViewFocusedElement: IwbElement;
    if vstView.FocusedColumn > 0 then
      ViewFocusedElement := NodeDatas[Pred(vstView.FocusedColumn)].Element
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
      Settings := Self.Settings;

      if Assigned(ActiveMaster) then
        Caption := ActiveMaster.Name + '\' + Caption;

      for var I := Low(ActiveRecords) to High(ActiveRecords) do begin
        var lNodeElement := NodeDatas[i].Element;
        if Assigned(lNodeElement) then
          AddElement(lNodeElement, vstView.FocusedColumn = Succ(i), lNodeElement.IsEditable and TranslationAllows(lNodeElement));
      end;

      ShowModal;
    end;
  end;
end;

procedure TfrmMain.vstViewDragAllowed(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
var
  NodeDatas                   : PViewNodeDatas;
begin
  Allowed := False;
  if not xeContext.Settings.EditAllowed then
    Exit;
  if Column < 1 then
    Exit;
  Dec(Column);
  if Column > High(ActiveRecords) then
    Exit;
  NodeDatas := ViewCells(Node);
  Allowed := Assigned(NodeDatas[Column].Element);
end;

procedure TfrmMain.vstViewDragDrop(Sender: TBaseVirtualTree; Source: TObject;
  DataObject: TVTDragDataObject; Formats: TFormatArray; Shift: TShiftState;
  Pt: TPoint; var Effect: Integer; Mode: TDropMode);
var
  SourceElement               : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  UserWasActive := True;

  if GetSourceElement(Source, SourceElement) and PerformDrop(Sender, Sender.DropTargetNode, Sender.DropTargetColumn, SourceElement) then begin
    PostResetActiveTree;
    InvalidateElementsTreeView(NoNodes);
  end;
end;

procedure TfrmMain.vstViewDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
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

  Accept := GetSourceElement(Source, SourceElement) and GetTargetElement(Sender, TargetNode, TargetColumn, TargetIndex, TargetElement, AlignedMemoryIndex) and
    (TargetElement <> SourceElement) and
    TargetElement.CanAssign(TargetIndex, SourceElement, True) and
    TranslationAllowsDrop(TargetElement, TargetIndex, SourceElement);
end;

procedure TfrmMain.vstViewDrawText(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var CellRect: TRect; var DefaultDraw: Boolean);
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
      var NodeDatas : PViewNodeDatas := ViewCells(Node);
      with NodeDatas[Column] do
        if Assigned(Element) and (dfHideText in Element.Def.DefFlags) then
          DefaultDraw := False;
    end;
  end;
end;

procedure TfrmMain.vstViewEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
begin
  Allowed := False;

  if not xeContext.Settings.EditAllowed then
    Exit;

  if Column < 1 then
    Exit;
  var lColumn := Pred(Column);

  if lColumn > High(ActiveRecords) then
    Exit;

  var NodeDatas: PViewNodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;

  var Element := NodeDatas[lColumn].Element;

  if not Assigned(Element) then begin
    if not EditFocusedViewElement then begin
      OverrideViewFocusedNode := Node;
      try
        pmuViewPopup(Self);
        if mniViewAdd.Visible and mniViewAdd.Enabled then begin
          EditAddedElement := True;
          try
            if mniViewAdd.Count > 0 then begin
              //...
            end else begin
              mniViewAdd.Click;
            end;
          finally
            EditAddedElement := False;
          end;
        end;
      finally
        OverrideViewFocusedNode := nil;
      end;
    end;
    Exit;
  end;

  var lGeneration := ViewTreeGeneration;
  if Element.IsEditable and TranslationAllows(Element) then begin
    Allowed := EditWarn and (ViewTreeGeneration = lGeneration);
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

        Element := NodeDatas[lColumn].Element;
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
      try
        pmuViewPopup(Self);
        if mniViewAdd.Visible and mniViewAdd.Enabled then begin
          EditAddedElement := True;
          try
            if mniViewAdd.Count > 0 then begin
              //...
            end else begin
              mniViewAdd.Click;
            end;
          finally
            EditAddedElement := False;
          end;
        end;
      finally
        OverrideViewFocusedNode := nil;
      end;
    end;
  end;
end;

procedure TfrmMain.vstViewExpanded(Sender: TBaseVirtualTree; Node: PVirtualNode);
var
  NodeDatas                   : PViewNodeDatas;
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
        PostMessage(Handle, WM_USER + 5, 0, 0);
      end else begin
        NodeDatas[i].Container.Collapsed := tbFalse;
        UpdateColumnWidths;
      end;
    end;
end;

procedure TfrmMain.vstViewExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode; var Allowed: Boolean);
begin
   if (GetKeyState(VK_MENU) < 0) then
    Sender.FullExpand(Node);
end;

procedure TfrmMain.vstViewFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
var
  NodeDatas                   : PViewNodeDatas;
begin
  if Column <> LastViewColumn then begin
    if ComparingSiblings then
      vstView.Invalidate
    else
      vstView.InvalidateColumn(0);

    LastViewColumn := Column;
  end;

  Dec(Column);

  if not Assigned(frmLegend) then
    Exit;
  if (Column < Low(ActiveRecords)) or (Column > High(ActiveRecords)) then
    Exit;

  NodeDatas := ViewCells(Node);
  if not Assigned(NodeDatas) then
    Exit;

  with NodeDatas[Column] do begin
    if Ord(ConflictAll) > 0 then
      frmLegend.dgLegend.Row := Ord(ConflictAll);
    if Ord(ConflictThis) > 0 then
      frmLegend.dgLegend.Col := Ord(ConflictThis)
    else if Column = 0 then
      frmLegend.dgLegend.Col := Ord(ctMaster);
  end;
end;

procedure TfrmMain.vstViewFocusChanging(Sender: TBaseVirtualTree; OldNode, NewNode: PVirtualNode; OldColumn, NewColumn: TColumnIndex; var Allowed: Boolean);
begin
  Allowed := False;
  //  if NewColumn < 1 then
  //    Exit;
  if (NewColumn = Pred(TVirtualEditTree(Sender).Header.Columns.Count)) and (Length(ActiveRecords) > 1) then
    Exit;
  Allowed := True;
end;

function TfrmMain.GetViewFocusedNode: PVirtualNode;
begin
  if Assigned(OverrideViewFocusedNode) then
    Exit(OverrideViewFocusedNode);
  Result := vstView.FocusedNode;
end;

procedure TfrmMain.vstViewGetEditText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; var CellText: string);
var
  NodeDatas                   : PViewNodeDatas;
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

  Element := NodeDatas[Column].Element;
  if Assigned(Element) and Element.IsEditable then
    CellText := ViewValue(Element, Element.EditValue);
end;

function TfrmMain.ViewName(const aElement: IwbElement; const aName: string): string;
begin
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.Name(aElement, aName)
  else
    Result := aName;
end;

function TfrmMain.ViewValue(const aElement: IwbElement; const aValue: string): string;
begin
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.Value(aElement, aValue)
  else
    Result := aValue;
end;

function TfrmMain.ViewEditInfo(const aElement: IwbElement): TArray<string>;
begin
  Result := aElement.EditInfo;
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.EditInfo(aElement, Result);
end;

function TfrmMain.ViewCommitText(const aElement: IwbElement; const aText: string): string;
begin
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.Strip(aElement, aText)
  else
    Result := aText;
end;

procedure TfrmMain.vstViewGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: string);
var
  NodeDatas    : PViewNodeDatas;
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
    Element := NodeDatas[Pred(Column)].Element;

  if Assigned(Element) then begin
    if TextType = ttNormal then begin
      if Column < 1 then begin
        CellText := ViewName(Element, Element.DisplayName[UseSuffix]);
        if vnfIsSorted in NodeDatas[0].ViewNodeFlags then
          CellText := CellText + ' (sorted)'
        else if vnfIsAligned in NodeDatas[0].ViewNodeFlags then
          CellText := CellText + ' (aligned)';
      end else begin
        CellText := '';
        if wbShowRawData then
          CellText := Element.RawDataAsString;
        if CellText = '' then
          if (Element.ConflictPriority <> cpIgnore) or not xeContext.Settings.HideIgnored then begin
            CellText := ViewValue(Element, Element.Value);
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

procedure TfrmMain.vstViewHeaderClick(Sender: TVTHeader; const HitInfo: TVTHeaderHitInfo);
var
  i        : Integer;
  ColWidth : Integer;
begin
  with HitInfo do begin
    if vstView.Header.Columns.Count < 3 then
      Exit;
    if Column = 0 then
      if Shift = [ssShift] then begin
        ColWidth := Trunc(ColumnWidth * (GetCurrentPPIScreen / PixelsPerInch));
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

procedure TfrmMain.vstViewHeaderDropped(Sender: TVTHeader; SourceColumn, TargetColumn: TColumnIndex; var Handled: Boolean);
var
  TargetElement               : IwbElement;
  SourceElement               : IwbElement;
begin
  Handled := True;

  if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode then
    Exit;

  UserWasActive := True;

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

    if not EditWarn then
      Exit;

    if not AddRequiredMasters(TargetElement, Low(Integer), SourceElement) then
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
    InvalidateElementsTreeView(NoNodes);
  end;
end;

procedure TfrmMain.vstViewHeaderMouseDown(Sender: TVTHeader; Button: TMouseButton; Shift: TShiftState; X, Y: TDimension);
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
      JumpTo(MainRecord, True);
    end;
  end;
end;

procedure TfrmMain.vstViewHeaderMouseMove(Sender: TVTHeader; Shift: TShiftState; X, Y: TDimension);
var
  Column     : Integer;
begin
  Column := vstView.Header.Columns.ColumnFromPosition(Point(X, Y));
  Dec(Column);
  if (Column >= Low(ActiveRecords)) and (Column <= High(ActiveRecords)) then
    vstView.Header.PopupMenu := pmuViewHeader
  else
    vstView.Header.PopupMenu := nil;
end;

procedure TfrmMain.vstViewHeaderDrawQueryElements(Sender: TVTHeader;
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

procedure TfrmMain.vstViewInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
begin
  ChildCount := ViewRow(Node).ChildCount;
end;

procedure TfrmMain.vstViewInitNode(Sender: TBaseVirtualTree; ParentNode,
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

procedure TfrmMain.vstViewKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
  Column                      : TColumnIndex;
begin
  UserWasActive := True;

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
        pmuViewHeaderPopup(nil);
        if mniViewCreateModGroup.Visible then
          mniViewCreateModGroup.Click;
        Exit;
      end;
    end;

    if not Assigned(Element) then
      Exit;

    case Key of
      VK_INSERT: begin
        if not xeContext.Settings.EditAllowed then
          Exit;

        pmuViewPopup(nil);
        Key := 0;
        if mniViewAdd.Visible and mniViewAdd.Enabled then begin
          mniViewAdd.Click;
          PostResetActiveTree;
        end;
      end;
      VK_UP: begin
        if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode then
          Exit;

        LockProcessMessages;
        try
          if not Element.CanMoveUp then
            Exit;
          Key := 0;
          Element.MoveUp;
          ViewFocusedElement := Element;
          EditFocusedViewElement := False;
          ResetActiveTree;
          Exit;
        finally
          UnLockProcessMessages;
        end;
      end;
      VK_DOWN: begin
        if not xeContext.Settings.EditAllowed or xeContext.Settings.TranslationMode then
          Exit;

        LockProcessMessages;
        try
          if not Element.CanMoveDown then
            Exit;
          Key := 0;
          Element.MoveDown;
          ViewFocusedElement := Element;
          EditFocusedViewElement := False;
          ResetActiveTree;
          Exit;
        finally
          UnLockProcessMessages;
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

    if not Element.IsEditable or not TranslationAllows(Element) then
      Exit;

    if not xeContext.Settings.EditAllowed then
      Exit;

    case Key of
      // Ctrl+X = Cut
      Ord('X'): begin
        LockProcessMessages;
        try
          if not (Element.EditValue = '') then
          begin
            Clipboard.AsText := Element.EditValue;
            Element.EditValue := '';
            ResetActiveTree;
            Exit;
          end;
        finally
          UnLockProcessMessages;
        end;
      end;
      // Ctrl+V = Paste
      Ord('V'): begin
        LockProcessMessages;
        try
          if not (Clipboard.AsText = '') then
          begin
            Element.EditValue := Clipboard.AsText;
            ResetActiveTree;
            Exit;
          end;
        finally
          UnLockProcessMessages;
        end;
      end;
    else
      Exit;
    end;

  end else if Shift = [] then begin

    case Key of
      VK_INSERT: begin
        pmuViewPopup(nil);
        Key := 0;
        if mniViewAdd.Visible and mniViewAdd.Enabled then
          mniViewAdd.Click;
      end;
      VK_DELETE: begin
        pmuViewPopup(nil);
        Key := 0;
        if mniViewRemove.Visible and mniViewRemove.Enabled then
          mniViewRemove.Click
        else if mniViewClear.Visible and mniViewClear.Enabled then
          mniViewClear.Click;
      end;
    else
      Exit;
    end;

    PostResetActiveTree;

  end;

end;

procedure TfrmMain.vstViewKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = '?' then begin
    Key := #0;
    edViewFilterName.SetFocus;
  end;
end;

procedure TfrmMain.vstViewMeasureTextWidth(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const Text: string; var Extent: Integer);
begin
  Dec(Column);
  if InRange(Column, Low(ActiveRecords), High(ActiveRecords)) then begin
    var NodeDatas : PViewNodeDatas := ViewCells(Node);
    with NodeDatas[Column] do
      if Assigned(Element) and (dfHideText in Element.Def.DefFlags) then
        Extent := 0;
    var Colors : TArray<TColor>;
    if FindColors(Text, Colors) then
      Inc(Extent, (Length(Colors) * Node.NodeHeight) + vstView.TextMargin );
  end;
end;

procedure TfrmMain.vstViewNewText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; const NewText: string);
var
  NodeDatas                   : PViewNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  UserWasActive := True;

  if Pred(Column) > High(ActiveRecords) then
    Exit;

  NodeDatas := ViewCells(Node);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Pred(Column)].Element;
    if Assigned(Element) and Element.IsEditable then begin

      if not EditWarn then
        Exit;

      //      vstView.BeginUpdate;
      LockProcessMessages;
      try
        Element.EditValue := ViewCommitText(Element, NewText);
        ActiveRecords[Pred(vstView.FocusedColumn)].UpdateRefs;
        ViewFocusedElement := Element;
        EditFocusedViewElement := False;
        Element := nil;
        PostResetActiveTree;
      finally
        UnLockProcessMessages;
        //        vstView.EndUpdate;
      end;

      InvalidateElementsTreeView(NoNodes);

    end;
  end;
end;

procedure TfrmMain.vstViewPaintText(Sender: TBaseVirtualTree;
  const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex;
  TextType: TVSTTextType);
var
  NodeDatas                   : PViewNodeDatas;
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

procedure TfrmMain.vstViewResize(Sender: TObject);
begin
  if mniViewColumnWidthFitAll.Checked or mniViewColumnWidthFitSmart.Checked  then
    UpdateColumnWidths;
end;

procedure TfrmMain.vstViewScroll(Sender: TBaseVirtualTree; DeltaX, DeltaY: TDimension);
begin
  if DeltaY <> 0 then
    if mniViewColumnWidthFitText.Checked or mniViewColumnWidthFitSmart.Checked then begin
      tmrUpdateColumnWidths.Enabled := False;
      tmrUpdateColumnWidths.Enabled := True;
    end;
end;

procedure TfrmMain.vstViewShortenString(Sender: TBaseVirtualTree; TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex; const S: string; TextSpace: Integer; var Result: string; var Done: Boolean);
begin
  Result := s;
  Dec(Column);
  if InRange(Column, Low(ActiveRecords), High(ActiveRecords)) then begin
    var NodeDatas : PViewNodeDatas := ViewCells(Node);
    with NodeDatas[Column] do
      if Assigned(Element) and (dfHideText in Element.Def.DefFlags) then
        Done := True;
    if not Done then begin
      var Colors: TArray<TColor>;
      Done := FindColors(s, Colors);
    end;
  end;
end;

procedure TfrmMain.vstNavBeforeItemErase(Sender: TBaseVirtualTree;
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

function TfrmMain.NavPathText(aNode: PVirtualNode): string;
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

procedure TfrmMain.vstNavChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
var
  NodeData                    : PNavNodeData;
  Element                     : IwbElement;

  HeaderType                  : TwbElementType;
begin
  HeaderType := etValue;
  vstNavLastChangeNode := Node;
{$IFDEF XE_TEST_CONTROL_POINTS}
  if Assigned(TestHost) then
    Inc(TestHost.TestNavChangeCount);
{$ENDIF}
  NodeData := Sender.GetNodeData(Sender.FocusedNode);
  if Assigned(NodeData) then begin
    Element := NodeData.Element;
    if Assigned(Element) then begin
      HeaderType := Element.ElementType;
      if not (Element.ElementType in [etFile, etMainRecord, etStructChapter]) and not Element.TreeHead then
        Element := nil;
    end;

    if not IsPinned then begin
      ApplyPathColor;
      lblPath.Text := NavPathText(Node);
      lblPath.Visible := True;
    end;
  end
  else begin
    if not IsPinned then
      lblPath.Visible := False;
  end;

  if not IsPinned then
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

  if tmrPendingSetActive.Interval < 1 then begin
    vstNav.Repaint;
    vstView.Repaint;
    Sleep(10);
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

procedure TfrmMain.bnPinnedClick(Sender: TObject);
begin
  if not IsPinned then
    vstNavChange(vstNav, vstNav.FocusedNode);
end;

procedure TfrmMain.vstNavCompareNodes(Sender: TBaseVirtualTree; Node1,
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

          if mniNavHeaderFilesLoadOrder.Checked then
            Column := 0
          else if mniNavHeaderFilesFileName.Checked then
            Column := 1;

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
            if xeContext.Settings.SortINFO and mniNavHeaderINFObyPreviousINFO.Checked and (MainRecord1.Signature = 'INFO') and (MainRecord2.Signature = 'INFO') then begin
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

procedure TfrmMain.vstNavExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode;
  var Allowed: Boolean);
begin
  // Fullexpand when Alt is pressed
  // No fullexpand if script is running because it can be hotkeyed to Alt+...
  // and use JumpTo() command which expands the navigation tree
  if (GetKeyState(VK_MENU) < 0) and not Assigned(Script) then
    Sender.FullExpand(Node);
end;

procedure TfrmMain.vstNavFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex);
begin
  if vstNavLastChangeNode <> Node then
    vstNavChange(Sender, Node);
end;

procedure TfrmMain.vstNavFreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode);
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

procedure TfrmMain.vstNavGetText(Sender: TBaseVirtualTree;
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

procedure TfrmMain.vstNavHeaderClick(Sender: TVTHeader; const HitInfo: TVTHeaderHitInfo);
begin
  with HitInfo do begin
    UserWasActive := True;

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

procedure TfrmMain.vstNavIncrementalSearch(Sender: TBaseVirtualTree; Node: PVirtualNode; const SearchText: string; var Result: Integer);
var
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
  GroupRecord                 : IwbGroupRecord;
  _File                       : IwbFile;
  CompareText                 : string;
  s                           : string;
  i                           : Integer;
begin
  UserWasActive := True;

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

procedure TfrmMain.vstNavInitChildren(Sender: TBaseVirtualTree; Node: PVirtualNode; var ChildCount: Cardinal);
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

procedure TfrmMain.vstNavInitNode(Sender: TBaseVirtualTree; ParentNode,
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
                if (not (GroupRecord.GroupType in ParentedGroupRecordType)) or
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
          while not FoundGroup and Assigned(SiblingNode) do begin
            SiblingNodeData := Sender.GetNodeData(SiblingNode);
            if GroupRecord.Equals(SiblingNodeData.Element) then
              FoundGroup := True;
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

  if Supports(Element, IwbGroupRecord, GroupRecord) and (GroupRecord.GroupType in ParentedGroupRecordType) then begin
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

procedure TfrmMain.vstNavKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  r          : TRect;
  p          : TPoint;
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
      VK_DELETE: begin
        pmuNavPopup(nil);
        if mniNavRemove.Enabled and mniNavRemove.Visible then
          mniNavRemove.Click;
      end;
      VK_INSERT: begin
        pmuNavPopup(nil);
        if mniNavAdd.Enabled and mniNavAdd.Visible then begin
          if mniNavAdd.Count = 1 then
            mniNavAdd.Items[0].Click
          else begin
            r := vstNav.GetDisplayRect(vstNav.FocusedNode, 0, True);
            p := vstNav.ClientToScreen(Point(r.Left, r.Bottom));
            pmuNavAdd.Popup(p.X, p.Y);
          end;
        end;
      end;
      VK_F2: begin
        pmuNavPopup(nil);
        if xeContext.GameDefObj.IsMorrowind then begin
          if mniNavChangeName.Enabled and mniNavChangeName.Visible then
            mniNavChangeName.Click;
        end else if mniNavChangeFormID.Enabled and mniNavChangeFormID.Visible then
          mniNavChangeFormID.Click;
      end;
      Ord('M'): if Shift = [ssCtrl] then begin
        pmuNavPopup(nil);
        if mniNavCreateModGroup.Visible then
          mniNavCreateModGroupClick(nil);
      end;
    end;

  if ssCtrl in Shift then begin
    case Key of
      Ord('C'): begin
        Key := 0;
        s := '';
        Nodes := vstNav.GetSortedSelection(True);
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

procedure TfrmMain.vstNavKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = '?' then begin
    Key := #0;
    edFileNameFilter.SetFocus;
  end;
end;

procedure TfrmMain.TryViewOrCompareSelectedRecords(aElement: IwbElement);
var
  _File                       : IwbFile;
  MainRecord                  : IwbMainRecord;
begin
  var MainRecords: TDynMainRecords := nil;

  var SelectedNodes: TNodeArray := vstNav.GetSortedSelection(True);
  var SelectedNodesCount: Integer := Length(SelectedNodes);

  var Ctrl: Boolean := GetAsyncKeyState(VK_CONTROL) < 0;

  if InRange(SelectedNodesCount, 2, wbAutoCompareSelectedLimit) or (Ctrl and ComparingSiblings) then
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
    SetActiveRecord(MainRecords)
  else if Supports(aElement, IwbMainRecord, MainRecord) then
    SetActiveRecord(MainRecord)
  else if Supports(aElement, IwbFile, _File) and (_File.ElementCount > 0) and Supports(_File.Elements[0], IwbMainRecord, MainRecord) then
    SetActiveRecord(MainRecord)
  else if Supports(aElement, IwbDataContainer) then
    SetActiveContainer(aElement as IwbDataContainer)
  else if ActiveRecordLock < 1 then
    ClearActiveContainer;
end;

procedure TfrmMain.vstNavPaintText(Sender: TBaseVirtualTree;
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
          if MonospaceFontName <> '' then
            TargetCanvas.Font.Name := MonospaceFontName;
    end else if NodeData.Element.ElementType = etFile then begin
      if Column = 2 then
        if MonospaceFontName <> '' then
          TargetCanvas.Font.Name := MonospaceFontName;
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

procedure TfrmMain.vstSpreadSheetCheckHotTrack(Sender: TBaseVirtualTree; HotNode: PVirtualNode; HotColumn: TColumnIndex; var Allow: Boolean);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  Element                     : IwbElement;
begin
  Allow := False;

  if GetKeyState(VK_CONTROL) >= 0 then
    Exit;

  if (HotColumn < 1) or (HotColumn >= TVirtualEditTree(Sender).Header.Columns.Count) then
    Exit;

  NodeDatas := Sender.GetNodeData(HotNode);
  if not Assigned(NodeDatas) then
    Exit;

  if HotColumn = 1 then begin
    Element := NodeDatas[0].Element
  end
  else begin
    Element := NodeDatas[HotColumn].Element;

    if not Assigned(Element) then
      Exit;

    Element := Element.LinksTo;
    while Assigned(Element) and (Element.ElementType <> etMainRecord) do
      Element := Element.Container;
  end;

  Allow := Assigned(Element);
end;

procedure TfrmMain.vstSpreadSheetCompareNodes(Sender: TBaseVirtualTree; Node1, Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
var
  NodeDatas1                  : PSpreadSheetNodeDatas;
  NodeDatas2                  : PSpreadSheetNodeDatas;

  Element1                    : IwbElement;
  Element2                    : IwbElement;
begin
  NodeDatas1 := PSpreadSheetNodeDatas(Sender.GetNodeData(Node1));
  NodeDatas2 := PSpreadSheetNodeDatas(Sender.GetNodeData(Node2));

  if NodeDatas1 = NodeDatas2 then begin
    Result := 0;
    Exit;
  end;

  if Column < 2 then begin
    Element1 := NodeDatas1[0].Element;
    Element2 := NodeDatas2[0].Element;
  end
  else begin
    Element1 := NodeDatas1[Column].Element;
    Element2 := NodeDatas2[Column].Element;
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

  case Column of
    0: Result := CompareText(Element1._File.FileName, Element2._File.FileName);
    1: Result := TwbFormID.Compare((Element1 as IwbMainRecord).LoadOrderFormID, (Element2 as IwbMainRecord).LoadOrderFormID);
  else
    Result := CompareStr(Element1.DisplaySortKey[True], Element2.DisplaySortKey[True]);
  end;
end;

procedure TfrmMain.vstSpreadSheetDragAllowed(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
begin
  Allowed := False;
  if not xeContext.Settings.EditAllowed then
    Exit;
  if Column < Sender.Tag then
    Exit;
  NodeDatas := Sender.GetNodeData(Node);
  Allowed := Assigned(NodeDatas[Column].Element);
end;

procedure TfrmMain.vstSpreadSheetDragDrop(Sender: TBaseVirtualTree; Source: TObject; DataObject: TVTDragDataObject; Formats: TFormatArray; Shift: TShiftState; Pt: TPoint; var Effect: Integer; Mode: TDropMode);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  TargetElement               : IwbElement;
  SourceElement               : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;
  if Source <> Sender then
    Exit;

  UserWasActive := True;

  if Sender.DropTargetColumn < Sender.Tag then
    Exit;
  NodeDatas := Sender.GetNodeData(Sender.DropTargetNode);
  TargetElement := NodeDatas[Sender.DropTargetColumn].Element;
  if not Assigned(TargetElement) then
    Exit;

  if TVirtualEditTree(Sender).DragColumn < Sender.Tag then
    Exit;
  if Length(TVirtualEditTree(Sender).DragSelection) <> 1 then
    Exit;

  NodeDatas := Sender.GetNodeData(TVirtualEditTree(Sender).DragSelection[0]);
  SourceElement := NodeDatas[TVirtualEditTree(Sender).DragColumn].Element;
  if not Assigned(SourceElement) then
    Exit;

  SpreadSheetDrop(TargetElement, SourceElement);
end;

procedure TfrmMain.SpreadSheetDrop(const aTarget, aSource: IwbElement);
begin
  if aTarget.Equals(aSource) then
    Exit;

  if not TranslationAllows(aTarget) then
    Exit;

  if not aTarget.CanAssign(Low(Integer), aSource, True) then
    Exit;

  if not EditWarn then
    Exit;

  if not AddRequiredMasters(aTarget, Low(Integer), aSource) then
    Exit;

  aTarget.Assign(Low(Integer), aSource, False);
end;

procedure TfrmMain.vstSpreadSheetDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  TargetElement               : IwbElement;
  SourceElement               : IwbElement;
begin
  Accept := True;
  if not xeContext.Settings.EditAllowed then
    Exit;
  if Source <> Sender then
    Exit;

  if Sender.DropTargetColumn < Sender.Tag then
    Exit;
  NodeDatas := Sender.GetNodeData(Sender.DropTargetNode);
  TargetElement := NodeDatas[Sender.DropTargetColumn].Element;
  if not Assigned(TargetElement) then
    Exit;

  if TVirtualEditTree(Sender).DragColumn < Sender.Tag then
    Exit;
  if Length(TVirtualEditTree(Sender).DragSelection) <> 1 then
    Exit;

  NodeDatas := Sender.GetNodeData(TVirtualEditTree(Sender).DragSelection[0]);
  SourceElement := NodeDatas[TVirtualEditTree(Sender).DragColumn].Element;
  if not Assigned(SourceElement) then
    Exit;

  if TargetElement.Equals(SourceElement) then
    Exit;

  if not TargetElement.CanAssign(Low(Integer), SourceElement, True) then
    Exit;

  Accept := True;
end;

procedure TfrmMain.vstSpreadSheetEditing(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  Element                     : IwbElement;
begin
  Allowed := False;

  if not xeContext.Settings.EditAllowed then
    Exit;

  if Column < Sender.Tag then
    Exit;

  NodeDatas := Sender.GetNodeData(Node);
  if not Assigned(NodeDatas) then
    Exit;

  Element := NodeDatas[Column].Element;

  if not Assigned(Element) then
    Exit;

  Allowed := Element.IsEditable and TranslationAllows(Element) and EditWarn;
end;

procedure TfrmMain.vstSpreadSheetFreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode);
var
  NodeDatas                   : PSpreadsheetNodeDatas;
  i                           : integer;
begin
  NodeDatas := Sender.GetNodeData(Node);
  for i := 0 to Pred(TVirtualEditTree(Sender).Header.Columns.Count) do
    NodeDatas[i].Element := nil;
end;

procedure TfrmMain.vstSpreadSheetGetEditText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var CellText: string);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  Element                     : IwbElement;
begin
  CellText := '';
  if Column < Sender.Tag then
    Exit;

  NodeDatas := Sender.GetNodeData(Node);
  if not Assigned(NodeDatas) then
    Exit;

  Element := NodeDatas[Column].Element;
  if Assigned(Element) and Element.IsEditable then
    CellText := ViewValue(Element, Element.EditValue);
end;

procedure TfrmMain.vstSpreadSheetGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
var
  NodeDatas                   : PSpreadsheetNodeDatas;
  Element                     : IwbElement;
  MainRecord                  : IwbMainRecord;
begin
  CellText := '';

  if (Column < 0) or (Column >= TVirtualEditTree(Sender).Header.Columns.Count) then
    Exit;

  NodeDatas := Sender.GetNodeData(Node);
  if not Assigned(NodeDatas) then
    Exit;
  Element := NodeDatas[0].Element;
  if not Assigned(Element) then
    Exit;

  case Column of
    0: CellText := Element._File.Name;
    1: CellText := (Element as IwbMainRecord).LoadOrderFormID.ToDisplayString(xeContext.SlotLayout);
  else
    Element := NodeDatas[Column].Element;
    if not Assigned(Element) then
      Exit;
    if wbHoldsFormIDText(Element) then begin
      Element := Element.LinksTo;
      if Supports(Element, IwbMainRecord, MainRecord) then begin
        CellText := MainRecord.EditorID;
        if CellText = '' then
          CellText := MainRecord.LoadOrderFormID.ToDisplayString(xeContext.SlotLayout);
      end;
    end else
      CellText := ViewValue(Element, Element.Value);
  end;
end;

procedure TfrmMain.vstSpreadSheetClick(Sender: TObject);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  Element                     : IwbElement;
  HotColumn                   : TColumnIndex;
begin
  if GetKeyState(VK_CONTROL) >= 0 then
    Exit;

  HotColumn := TVirtualEditTree(Sender).HotColumn;

  if (HotColumn < 1) or (HotColumn >= TVirtualEditTree(Sender).Header.Columns.Count) then
    Exit;

  NodeDatas := TVirtualEditTree(Sender).GetNodeData(TVirtualEditTree(Sender).HotNode);
  if not Assigned(NodeDatas) then
    Exit;

  if HotColumn = 1 then begin
    Element := NodeDatas[0].Element
  end
  else begin
    Element := NodeDatas[HotColumn].Element;

    if not Assigned(Element) then
      Exit;

    Element := Element.LinksTo;
    while Assigned(Element) and (Element.ElementType <> etMainRecord) do
      Element := Element.Container;
  end;

  if Assigned(Element) then begin
    ForwardHistory := nil;
    JumpTo(Element as IwbMainRecord, False);
  end;
end;

procedure TfrmMain.vstSpreadSheetIncrementalSearch(Sender: TBaseVirtualTree; Node: PVirtualNode; const SearchText: string; var Result: Integer);
var
  CompareText                 : string;
  s                           : string;
  i                           : Integer;
begin
  UserWasActive := True;

  Result := 1;

  CompareText := TVirtualEditTree(Sender).
    Text[Node, Sender.FocusedColumn, False];

  s := SearchText;

  if Length(s) > Length(CompareText) then
    Exit;

  for i := 1 to Length(s) do
    if UpCase(s[i]) <> UpCase(CompareText[i]) then
      Exit;

  Result := 0;
end;

procedure TfrmMain.vstSpreadSheetCreateEditor(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; out EditLink: IVTEditLink);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  if Column < Sender.Tag then
    Exit;

  NodeDatas := Sender.GetNodeData(Node);
  if not Assigned(NodeDatas) then
    Exit;

  Element := NodeDatas[Column].Element;

  if not Assigned(Element) then
    Exit;

  vstCreateEditor(Element, EditLink);
end;

procedure TfrmMain.vstSpreadSheetWeaponInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
var
  NodeDatas                   : PSpreadsheetNodeDatas;
  MainRecord                  : IwbMainRecord;
  Rec                        : IwbRecord;
begin
  NodeDatas := Sender.GetNodeData(Node);
  if not Assigned(NodeDatas) then
    Exit;

  if not Supports(NodeDatas[0].Element, IwbMainRecord, MainRecord) then
    Exit;

  {EditorID}
  NodeDatas[2].Element := MainRecord.RecordBySignature['EDID'];

  {Weapon Name}
  NodeDatas[3].Element := MainRecord.RecordBySignature['FULL'];

  if xeContext.GameDefObj.IsOblivion then begin
    {Enchantment}
    NodeDatas[4].Element := SpreadSheetEnchantment(MainRecord, 'ENAM');

    Rec := MainRecord.RecordBySignature['DATA'];
    if Assigned(Rec) then begin
      NodeDatas[5].Element := Rec.ElementByName['Type'];
      NodeDatas[6].Element := Rec.ElementByName['Speed'];
      NodeDatas[7].Element := Rec.ElementByName['Reach'];
      NodeDatas[8].Element := Rec.ElementByName['Value'];
      NodeDatas[9].Element := Rec.ElementByName['Health'];
      NodeDatas[10].Element := Rec.ElementByName['Weight'];
      NodeDatas[11].Element := Rec.ElementByName['Damage'];
    end;
  end else begin
    {Enchantment}
    NodeDatas[4].Element := SpreadSheetEnchantment(MainRecord, 'EITM');
    {Amount}
    NodeDatas[12].Element := SpreadSheetEnchantment(MainRecord, 'EAMT');

    {Type}
    NodeDatas[5].Element := MainRecord.RecordBySignature['ETYP'];

      Rec := MainRecord.RecordBySignature['DATA'];
      if Assigned(Rec) then begin
        {Value}
        NodeDatas[8].Element := Rec.ElementByName['Value'];

        {Weight}
        NodeDatas[10].Element := Rec.ElementByName['Weight'];

        {Damage}
        NodeDatas[11].Element := Rec.ElementByName['Damage'];
      end;

    Rec := MainRecord.RecordBySignature['DNAM'];
    if Assigned(Rec) then begin
      {Speed}
      NodeDatas[6].Element := Rec.ElementByName['Speed'];

      {Reach}
      NodeDatas[7].Element := Rec.ElementByName['Reach'];

      {Skill}
      NodeDatas[13].Element := Rec.ElementByName['Skill'];

      {Stagger}
      NodeDatas[14].Element := Rec.ElementByName['Stagger'];

        {Range Min}
        NodeDatas[17].Element := Rec.ElementByName['Range Min'];

        {Range Max}
        NodeDatas[18].Element := Rec.ElementByName['Range Max'];
      end;

    Rec := MainRecord.RecordBySignature['CRDT'];
    if Assigned(Rec) then begin
        {CritDamage}
        NodeDatas[15].Element := Rec.ElementByName['Damage'];

      {Range Max}
        NodeDatas[16].Element := Rec.ElementByName['% Mult'];
      end;

      {Detection Sound}
      NodeDatas[19].Element := MainRecord.RecordBySignature['VNAM'];

    {Detection Sound}
    NodeDatas[20].Element := MainRecord.RecordBySignature['CNAM'];
  end;
end;

procedure TfrmMain.vstSpreadSheetPaintText(Sender: TBaseVirtualTree;
  const TargetCanvas: TCanvas; Node: PVirtualNode; Column: TColumnIndex;
  TextType: TVSTTextType);
var
  NodeDatas                   : PSpreadsheetNodeDatas;
  Element                     : IwbElement;
begin
  TargetCanvas.Font.Color := clWindowText;

  if (Column < 0) or (Column >= TVirtualEditTree(Sender).Header.Columns.Count) then
    Exit;

  Element := nil;
  if Column >= Sender.Tag then begin
    NodeDatas := Sender.GetNodeData(Node);
    if Assigned(NodeDatas) then
      Element := NodeDatas[Column].Element;
  end;

  if Assigned(Element) then begin

    if Element.Modified then
      TargetCanvas.Font.Style := TargetCanvas.Font.Style + [fsBold]
    else
      TargetCanvas.Font.Style := TargetCanvas.Font.Style - [fsBold];

    if Element.IsInjected then
      TargetCanvas.Font.Style := TargetCanvas.Font.Style + [fsItalic]
    else
      TargetCanvas.Font.Style := TargetCanvas.Font.Style - [fsItalic];
  end;
end;

procedure TfrmMain.vstSpreadSheetNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; const NewText: string);
var
  NodeDatas                   : PSpreadSheetNodeDatas;
  Element                     : IwbElement;
begin
  if not xeContext.Settings.EditAllowed then
    Exit;

  UserWasActive := True;

  if Column < Sender.Tag then
    Exit;

  NodeDatas := Sender.GetNodeData(Node);
  if Assigned(NodeDatas) then begin
    Element := NodeDatas[Column].Element;
    if Assigned(Element) and Element.IsEditable then begin

      if not EditWarn then
        Exit;

      Element.EditValue := ViewCommitText(Element, NewText);
    end;
  end;
end;

procedure TfrmMain.WMUser(var Message: TMessage);
var
  t : string;
begin
  Pointer(t) := Pointer(Message.WParam);
  if not Assigned(NewMessages) then
    NewMessages := TStringList.Create;

  var Strs := t.Split(CRLF);
  if Length(Strs) < 1 then
    SetLength(Strs, 1);

  for var s in Strs do
    NewMessages.Add(s);
end;

procedure TfrmMain.WMUser1(var Message: TMessage);
begin
  var lFile := IwbFile(Pointer(Message.WParam));
  if Assigned(lFile.SaveContextObj) then
    xeSaveContexts := xeSaveContexts + [lFile.SaveContextObj as IwbSaveContext];
  AddFile(lFile);
end;

procedure TfrmMain.WMUserLoaderDone(var Message: TMessage);

  procedure SetupTreeView(aTreeView: TVirtualEditTree);
  var
    j: Integer;
  begin
    with aTreeView.Header.Columns do
      for j := 0 to Pred(Count) do
        with Items[j] do begin
          if Options * [coVisible, coEnabled] = [coVisible, coEnabled] then
            Options := Options + [coAllowFocus]
          else
            Options := Options - [coAllowFocus];
          if j < 3 then
            Options := Options + [coFixed];
        end;
  end;

var
  i         : Integer;
  ModGroups : TwbModGroupPtrs;
  LoadOrder : Integer;
  NewFile   : IwbFile;
  MasterFile: IwbFile;
  WasUnsaved: Boolean;
begin
  var lModules := xeContext.ModuleList;
  var lModGroups := xeContext.ModGroupList;
  var lGameDef := xeContext.GameDefObj;
  var lLoaderStartTime := PDateTime(Message.WParam)^;
  Dec(LoadersRunning);
{$IFDEF XE_TEST_CONTROL_POINTS}
  TestEndSessionLoaderDone;
{$ENDIF}
  try
    xeContext.LoaderDone := True;
    wbStartTime := PDateTime(Message.WParam)^;
    LoadOrder := Message.LParam;
    if LoadOrder < 0 then begin
      Inc(wbShowStartTime);
      try
        if xeToolMode in [tmEdit] then begin
          // unchecked Show Tip checkbox, update setting
          if Assigned(frmTip) and not wbShowTip then begin
            Settings.WriteBool('Options', 'ShowTip', wbShowTip);
            Settings.UpdateFile;
          end;
          HideTip;
        end;

        if xeContext.LoaderError then begin
{$IFDEF XE_TEST_CONTROL_POINTS}
          if xeTestSwitches.Conflicts or xeTestSwitches.NavCopy or xeTestSwitches.Merge or xeTestSwitches.MergedPatch or
             xeTestSwitches.CopyInto or xeTestSwitches.Renumber or xeTestSwitches.ChangeFormID or xeTestSwitches.NewFile or
             xeTestSwitches.GameLink or xeTestSwitches.CheckMenus or xeTestSwitches.FormIDSearch or xeTestSwitches.SplitTreeLOD or xeTestSwitches.EndSession or xeTestSwitches.Save then begin
            wbProgress('Test mode FAILED: an error occured while loading modules');
            CheckResult := 255;
            if xeAutoExit then
              tmrShutdown.Enabled := True;
          end else
{$ENDIF}
          if xeUnattended then begin
            PostAddMessage('Error: An error occured while loading modules.');
            CheckResult := xeFailureExitCode;
            if not (xeToolMode in cLoadReportModes) then
              AutoDone := True;
          end else
            ShowMessage('An error occured while loading modules. Editing is disabled. Check the message log and correct the error.');
          Exit;
        end;

        if (xeToolMode in [tmLODgen, tmScript]) then begin
{$IFDEF XE_TEST_CONTROL_POINTS}
          if (xeTestSwitches.Pump <> '') and (xeTestSwitches.PumpDuringLoad = '') then
            TestPumpStart;
{$ENDIF}
          if not wbForceTerminate then
            tmrGenerator.Enabled := True
          else if xeUnattended and (CheckResult = 0) then
            CheckResult := xeFailureExitCode;
          Exit;
        end;

          if lGameDef.IsSkyrim then begin
          with vstSpreadSheetWeapon.Header.Columns[9] do
            Options := Options - [coVisible];
          for i := 12 to 20 do
            with vstSpreadSheetWeapon.Header.Columns[i] do
              Options := Options + [coVisible];

          with vstSpreadsheetArmor.Header.Columns[9] do
            Options := Options - [coVisible];
          with vstSpreadsheetArmor.Header.Columns[6] do
            Text := 'Armor Type';
          for i := 11 to 12 do
            with vstSpreadsheetArmor.Header.Columns[i] do
              Options := Options + [coVisible];

          with vstSpreadSheetAmmo.Header.Columns[5] do
            Options := Options - [coVisible];
          with vstSpreadSheetAmmo.Header.Columns[7] do
            Options := Options - [coVisible];
          with vstSpreadSheetAmmo.Header.Columns[4] do
            Text := 'Projectile';
          with vstSpreadSheetAmmo.Header.Columns[9] do
            Options := Options + [coVisible];
        end;

        SetupTreeView(vstSpreadSheetWeapon);
        SetupTreeView(vstSpreadsheetArmor);
        SetupTreeView(vstSpreadSheetAmmo);

        tbsWEAPSpreadsheet.TabVisible := lGameDef.IsOblivion or lGameDef.IsSkyrim;
        tbsARMOSpreadsheet.TabVisible := lGameDef.IsOblivion or lGameDef.IsSkyrim;
        tbsAMMOSpreadsheet.TabVisible := lGameDef.IsOblivion or lGameDef.IsSkyrim;

        if wbForceTerminate then begin
          MainLoadTerminated := True;
          GeneralProgressNoAbortCheck('Loading of modules got terminated early. Editing is disabled.');
          if xeUnattended and (CheckResult = 0) then
            CheckResult := xeFailureExitCode;
          Exit;
        end;

        tmrCheckUnsaved.Enabled := True;

        if xeContext.FirstLoadComplete then
          Exit;

        xeContext.FirstLoadComplete := True;

        ModGroups := nil;

        if not (xeQuickClean or (xeToolMode in wbAutoModes){$IFDEF XE_TEST_CONTROL_POINTS} or (xeTestSwitches.Conflicts and not xeTestSwitches.ConflictsModGroups){$ENDIF}) then
          if xeQuickShowConflicts or xeAutoLoad then begin
            ModGroups := lModGroups.ByName(True);
            lModGroups.ByName(False).ShowValidationMessages;
          end else
            if xeToolMode in [tmView, tmEdit] then begin
              with TfrmModGroupSelect.Create(Self) do try
                AllModGroups := lModGroups.ByName(True);
                lModGroups.ByName(False).ShowValidationMessages;
                LoadModGroupsSelection(AllModGroups);
                Caption := 'Which ModGroups do you want to activate?';
                PresetCategory := 'ActiveModGroups';
                if ShowModal = mrOk then begin
                  SaveModGroupsSelection(SelectedModGroups);
                  ModGroups := SelectedModGroups;
                end;
              finally
                Free;
              end;
            end;

        ModGroupsExist := ModGroups.Activate(ConflictView);
        ConflictView.ModGroupsEnabled := ModGroupsExist;
        mniModGroupsEnabled.Checked := ConflictView.ModGroupsEnabled;
        mniModGroupsDisabled.Checked := not ConflictView.ModGroupsEnabled;

{$IFDEF XE_TEST_CONTROL_POINTS}
        if (xeTestSwitches.Pump <> '') and (xeTestSwitches.PumpDuringLoad = '') then
          TestPumpStart;
{$ENDIF}

        if xeQuickShowConflicts then
          mniNavFilterConflicts.Click;

        if xeQuickClean then begin
{$IFDEF XE_TEST_CONTROL_POINTS}
          if xeTestSwitches.StateManifest <> '' then
            TestWriteStateManifest(lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)[0]._File);
{$ENDIF}
          pnlNavContent.Visible := False;
          try
            mniNavFilterForCleaning.Click;
            JumpTo(lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)[0]._File.Header, False);
            vstNav.ClearSelection;
            vstNav.FocusedNode := vstNav.FocusedNode.Parent;
            vstNav.Selected[vstNav.FocusedNode] := True;
            DoSetActiveRecord(nil);
            pgMain.ActivePage := tbsMessages;
            mniNavUndeleteAndDisableReferences.Click;
            mniNavRemoveIdenticalToMaster.Click;

            WasUnsaved := False;
            with lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)[0]._File do
              if esUnsaved in ElementStates then
                WasUnsaved := True;

            if xeQuickCleanAutoSave then begin
              if SaveChanged(True) >= srAbort then begin
                EndQuickCleanAfterFailedSave;
                Exit;
              end;

              if WasUnsaved then begin
                ResetAllConflict;

                mniNavFilterForCleaning.Click;
                JumpTo(lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)[0]._File.Header, False);
                vstNav.ClearSelection;
                vstNav.FocusedNode := vstNav.FocusedNode.Parent;
                vstNav.Selected[vstNav.FocusedNode] := True;
                DoSetActiveRecord(nil);
                pgMain.ActivePage := tbsMessages;
                mniNavUndeleteAndDisableReferences.Click;
                mniNavRemoveIdenticalToMaster.Click;

                WasUnsaved := False;
                with lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)[0]._File do
                  if esUnsaved in ElementStates then
                    WasUnsaved := True;

                if xeQuickCleanAutoSave then begin
                  if SaveChanged(True) >= srAbort then begin
                    EndQuickCleanAfterFailedSave;
                    Exit;
                  end;

                  if WasUnsaved then begin
                    mniNavFilterForCleaning.Click;
                    JumpTo(lModules.ModulesByLoadOrder(False).FilteredByFlag(mfTaggedForPluginMode)[0]._File.Header, False);
                    vstNav.ClearSelection;
                    vstNav.FocusedNode := vstNav.FocusedNode.Parent;
                    vstNav.Selected[vstNav.FocusedNode] := True;
                    DoSetActiveRecord(nil);
                    pgMain.ActivePage := tbsMessages;
                    mniNavUndeleteAndDisableReferences.Click;
                    mniNavRemoveIdenticalToMaster.Click;
                  end;
                end;
              end;
              mniNavLOManagersDirtyInfoClick(mniNavLOManagersDirtyInfo);
            end;
          finally
{$IFDEF XE_TEST_CONTROL_POINTS}
            if xeTestSwitches.StateManifest <> '' then
              TestWriteStateManifestEnd;
{$ENDIF}
            pnlNavContent.Visible := True;
            vstNav.Invalidate;
            xeQuickClean := False;
            wbProgress('Quick Clean mode finished.');
          end;
          if xeAutoExit then
            tmrShutdown.Enabled := True;
        end;

        if xeAutoGameLink then begin
          pmuMainPopup(Self);
          if mniMainPluggyLinkReference.Visible then begin
            mniMainPluggyLinkReference.Checked := True;
            mniMainPluggyLinkReference.Click;
            wbProgress('Auto GameLink mode activated.');
          end else
            wbProgress('Auto GameLink mode could not be activated.');
        end;

        if xeQuickSEQ then begin
          for i := High(Files) downto Low(Files) do
            if SameText(Files[i].FileName, xePluginToUse) then begin
              if GenerateSEQFileForFile(Files[i]) = sfrFailed then
                CheckResult := 1;
              if xeAutoExit then
                tmrShutdown.Enabled := True;
              break;
            end;
        end;

{$IFDEF XE_TEST_CONTROL_POINTS}
        if xeTestSwitches.Conflicts then
          if xeTestSwitches.ConflictsCompareTo <> '' then
            TLoaderThread.Create(xeTestSwitches.ConflictsCompareTo, Files[High(Files)])
          else begin
            DoTestConflictsDump;
            if xeAutoExit then
              tmrShutdown.Enabled := True;
          end;

        if xeTestSwitches.NavCopy then
          DoTestNavCopy;

        if xeTestSwitches.ViewText then begin
          DoTestViewText;
          if xeAutoExit then
            tmrShutdown.Enabled := True;
        end;

        if xeTestSwitches.WhatsNew then begin
          DoTestWhatsNew;
          if xeAutoExit then
            tmrShutdown.Enabled := True;
        end;

        if xeTestSwitches.Memos then begin
          DoTestMemos;
          if xeAutoExit then
            tmrShutdown.Enabled := True;
        end;

        if xeTestSwitches.ViewTree then
          if xeTestSwitches.ViewTreeCompareTo <> '' then
            TLoaderThread.Create(xeTestSwitches.ViewTreeCompareTo, Files[High(Files)])
          else begin
            DoTestViewTree;
            if xeAutoExit then
              tmrShutdown.Enabled := True;
          end;

        if xeTestSwitches.Options then
          DoTestOptions;

        if xeTestSwitches.CopyIntoGap then
          DoTestCopyIntoGap;

        if xeTestSwitches.NewFile then
          DoTestNewFile;

        if xeTestSwitches.GameLink then
          DoTestGameLink;

        if xeTestSwitches.CheckMenus then
          DoTestCheckMenus;

        if xeTestSwitches.FormIDSearch then
          DoTestFormIDSearch;

        if xeTestSwitches.SplitTreeLOD then
          DoTestSplitTreeLOD;

        if xeTestSwitches.DropMaster then
          DoTestDropMaster;

        if xeTestSwitches.DeltaPatch then
          DoTestDeltaPatchStart;

        if xeTestSwitches.Merge then
          DoTestMerge;

        if xeTestSwitches.MergedPatch then
          DoTestMergedPatch;

        if xeTestSwitches.CopyInto then
          DoTestCopyInto;

        if xeTestSwitches.Renumber then
          if xeTestSwitches.RenumberCompareTo <> '' then
            TLoaderThread.Create(xeTestSwitches.RenumberCompareTo, Files[High(Files)])
          else
            DoTestRenumber;

        if xeTestSwitches.ChangeFormID then
          if xeTestSwitches.ChangeFormIDCompareTo <> '' then
            TLoaderThread.Create(xeTestSwitches.ChangeFormIDCompareTo, Files[High(Files)])
          else
            DoTestChangeFormID;

        if xeTestSwitches.Hide then
          DoTestHide;

        if xeTestSwitches.Filter then
          DoTestFilter;

        if xeTestSwitches.SaveContexts then
          if xeTestSwitches.SaveContextsCompare <> '' then
            DoTestSaveContextsCompare
          else begin
            TestSaveContextsReport('LOAD-DONE');
            if xeAutoExit then
              tmrShutdown.Enabled := True;
          end;

        if xeTestSwitches.EndSession and not xeTestSwitches.EndSessionDuringLoad then
          DoTestEndSession;

        if xeTestSwitches.Save then
          TestSaveLoaded;
{$ENDIF}
      finally
        Dec(wbShowStartTime);
      end;
    end else begin
      NewFile := nil;
      MasterFile := nil;
      for i := High(Files) downto Low(Files) do
        if Files[i].LoadOrder = LoadOrder then begin
          NewFile := Files[i];
          Break;
        end;
      for i := Low(Files) to High(Files) do
        if Files[i].LoadOrder = LoadOrder then begin
          MasterFile := Files[i];
          Break;
        end;
      if Assigned(NewFile) and (fsIsDeltaPatch in NewFile.FileStates) then
        MasterFile := NewFile.CompareToFile;
      if not xeContext.LoaderError and not wbForceTerminate and Assigned(NewFile) and Assigned(MasterFile) and not MasterFile.Equals(NewFile) then begin
        if fsIsDeltaPatch in NewFile.FileStates then try

          PerformLongAction('Creating Delta Patch', '', procedure
          var
            Counts    : TwbDeltaPatchCounts;
            DirtyInfo : PwbDirtyInfo;
          begin
            xeQuickClean := True;

            DoSetActiveRecord(nil);
            pgMain.ActivePage := tbsMessages;

            UserWasActive := True;
            if EditWarn then begin
              wbStartTime := Now;
              Counts := wbConflictMakeDeltaPatch(MasterFile, NewFile, ConflictView,
                procedure(const aMessage: string) begin PostAddMessage(aMessage); end);

              PostAddMessage('[Removing "Identical to Master" records done] ' + ' Processed Records: ' + IntToStr(Counts.Processed) +
                ', Removed Records: ' + IntToStr(Counts.Removed) +
                ', Elapsed Time: ' + wbFormatElapsedTime( Now - wbStartTime));

              if Counts.Candidates > 0 then begin
                DirtyInfo := wbDirtyInfoFor(LOOTPluginInfos, NewFile.FileName, NewFile.CRC32);
                DirtyInfo.ITM := Counts.Removed;
              end;
            end;

            lModules.ModulesByLoadOrder(False).ExcludeAll(mfTaggedForPluginMode);
            Include(PwbModuleInfo(NewFile.ModuleInfo).miFlags, mfTaggedForPluginMode);
            xeQuickClean := True;
            mniNavFilterForCleaning.Click;
            JumpTo(NewFile.Header, False);
            vstNav.ClearSelection;
            vstNav.FocusedNode := vstNav.FocusedNode.Parent;
            vstNav.Selected[vstNav.FocusedNode] := True;
            DoSetActiveRecord(nil);
            pgMain.ActivePage := tbsMessages;
          end);

        finally
          xeQuickClean := False;
        end;
      end;

{$IFDEF XE_TEST_CONTROL_POINTS}
      if xeTestSwitches.DeltaPatch then
        DoTestDeltaPatchReport;

      if xeTestSwitches.NewFile then
        DoTestNewFileReport;

      if xeTestSwitches.Conflicts then begin
        if xeContext.LoaderError then begin
          wbProgress('Test Conflicts mode FAILED: an error occured while loading the compare to module');
          CheckResult := 255;
        end else
          DoTestConflictsDump;
        if xeAutoExit then
          tmrShutdown.Enabled := True;
      end;

      if xeTestSwitches.Renumber then
        if xeContext.LoaderError then begin
          wbProgress('Test Renumber mode FAILED: an error occured while loading the compare to module');
          CheckResult := 255;
          if xeAutoExit then
            tmrShutdown.Enabled := True;
        end else
          DoTestRenumber;

      if xeTestSwitches.ChangeFormID then
        if xeContext.LoaderError then begin
          wbProgress('Test Change FormID mode FAILED: an error occured while loading the compare to module');
          CheckResult := 255;
          if xeAutoExit then
            tmrShutdown.Enabled := True;
        end else
          DoTestChangeFormID;

      if xeTestSwitches.ViewTree and (xeTestSwitches.ViewTreeCompareTo <> '') then begin
        if xeContext.LoaderError or wbForceTerminate then begin
          wbProgress('Test View Tree mode FAILED: the compare to module did not load');
          CheckResult := 255;
        end else
          DoTestViewTree;
        if xeAutoExit then
          tmrShutdown.Enabled := True;
      end;

      if xeTestSwitches.SaveContexts then begin
        if xeContext.LoaderError then begin
          TestSaveContextsReport('LOAD-ERROR');
          CheckResult := 255;
        end else
          TestSaveContextsReport('LOAD-DONE');
        tmrShutdown.Enabled := True;
      end;
{$ENDIF}
    end;
  finally
    if xeContext.FirstLoadComplete then begin
      vstNav.PopupMenu := pmuNav;
      bnMainMenu.Enabled := True;
    end;
    PostAddMessage('[' + wbFormatElapsedTime(Now - lLoaderStartTime) + '] Background Loader: finished');
  end;
end;

procedure TfrmMain.WMUser3(var Message: TMessage);
begin
  if InNestedLoop then begin
    ResetActiveTreeDeferred := True;
    Exit;
  end;
  if tmrPendingSetActive.Enabled then
    tmrPendingSetActiveTimer(tmrPendingSetActive)
  else
    if PendingResetActiveTree then
      ResetActiveTree;
end;

procedure TfrmMain.WMUser4(var Message: TMessage);
begin
  if InNestedLoop then begin
    PluggyChangeDeferred := True;
    Exit;
  end;
  UpdateActiveFromPluggyLink;
end;

procedure TfrmMain.WMUser5(var Message: TMessage);
begin
  if InNestedLoop or ClosedDown then
    Exit;
  if DelayedExpandView then begin
    DelayedExpandView := False;
    ExpandView;
  end;
end;

procedure TfrmMain.UnLockOutPinned;
begin
  Dec(LockOutPinnedCount);
end;

procedure TfrmMain.UpdateActions;
var
  HintMode: TVTHintMode;
begin
  var lScopes := Length(MessageScopeMarks);
  try
    MessageScopeOpen;
    if not InNestedLoop then begin
      if CloseDeferred then begin
        CloseDeferred := False;
        Close;
        Exit;
      end;
      if ResetActiveTreeDeferred then begin
        ResetActiveTreeDeferred := False;
        PostMessage(Handle, WM_USER + 3, 0, 0);
      end;
      if PluggyChangeDeferred then begin
        PluggyChangeDeferred := False;
        PostMessage(Handle, WM_USER + 4, 0, 0);
      end;
    end;
    if DelayedExpandView then begin
      DelayedExpandView := False;
      ExpandView;
    end;
    if Enabled and pnlClient.Enabled then
      NavUpdate(False);
    if ViewRefreshDue then
      ResetActiveTree;
    inherited;

    if GetAsyncKeyState(VK_SHIFT) and $8000 <> 0 then
      HintMode := hmTooltip
    else
      HintMode := hmDefault;

    if HintMode <> vstView.HintMode then begin
      vstView.HintMode := HintMode;
      vstSpreadSheetWeapon.HintMode := HintMode;
      vstSpreadsheetArmor.HintMode := HintMode;
      vstSpreadSheetAmmo.HintMode := HintMode;
    end;
  finally
    MessageScopeClose(lScopes);
  end;
end;

procedure TfrmMain.UpdateActiveFromPluggyLink;
var
  FormID                      : TwbFormID;
  FileID                      : TwbFileID;
  _File                       : IwbFile;
  MainRecord                  : IwbMainRecord;
  Node                        : PVirtualNode;
  i                           : Integer;
begin
  case PluggyLinkState of
    plsReference: begin
      FormID := PluggyFormID;
      if FormID.FileID[xeContext.SlotLayout].FullSlot = $FF then
        FormID := PluggyBaseFormID;
    end;
    plsBase:
      FormID := PluggyBaseFormID;
    plsInventory:
      FormID := PluggyInventoryFormID;
    plsEnchantment:
      FormID := PluggyEnchantmentFormID;
    plsSpell:
      FormID := PluggySpellFormID;
  else
    Exit;
  end;

  if FormID.IsNull then
    Exit;

  var lLayout := xeContext.SlotLayout;
  FileID := FormID.FileID[lLayout];
  _File := nil;
  for i := Low(Files) to High(Files) do
    if Files[i].HasLoadOrderFileID and (Files[i].LoadOrderFileID = FileID) then begin
      _File := Files[i];
      break;
    end;
  if not Assigned(_File) then
    Exit;

  FormID.FileID[lLayout] := _File.FileFileID[True];
  MainRecord := _File.RecordByFormID[FormID, True, True];
  if Assigned(MainRecord) then begin
    MainRecord := MainRecord.WinningOverride;

    if MainRecord.Equals(ActiveRecord) then
      Exit;

    Node := FindNodeForElement(MainRecord);
    if not Assigned(Node) then begin
      MainRecord := MainRecord.MasterOrSelf;
      for i := 0 to Pred(MainRecord.OverrideCount) do begin
        Node := FindNodeForElement(MainRecord.Overrides[i]);
        if Assigned(Node) then
          Break;
      end;
    end;
    if Assigned(Node) then begin
      vstNav.ClearSelection;
      vstNav.FocusedNode := Node;
      vstNav.Selected[vstNav.FocusedNode] := True;
      SetActiveRecord(MainRecord);
    end else
      SetActiveRecord(MainRecord);
  end;
end;

procedure TfrmMain.vstNavDragAllowed(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; var Allowed: Boolean);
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

procedure TfrmMain.vstNavDragOver(Sender: TBaseVirtualTree; Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode; var Effect: Integer; var Accept: Boolean);
begin
  Accept := False;
end;

procedure TfrmMain.WndProc(var Message: TMessage);
var
  StyleName: string;
begin
  var lStyleChanged := Message.Msg = CM_CUSTOMSTYLECHANGED;
  if lStyleChanged then begin
    wbDarkMode := wbIsDarkMode;
    ViewHeaderDarkKnown := False;
    StyleName := TStyleManager.ActiveStyle.Name;
    if Assigned(Settings) then
      if Settings.ReadString('UI', 'Theme', '') <> StyleName then begin
        Settings.WriteString('UI', 'Theme', StyleName);
        Settings.UpdateFile;
      end;
    if not ClosedDown then
      UpdateTreeLineColor;
  end;
  var lScopes := Length(MessageScopeMarks);
  var lScoped := (wbParallelRefBuilds <> 0) and (lScopes = 0);
  try
    if lScoped then
      MessageScopeOpen;
    inherited;
    if lStyleChanged and (RowHeight > 0) and not ClosedDown and not (csDestroying in ComponentState) then
      SetDefaultNodeHeight(Trunc(RowHeight * (GetCurrentPPIScreen / PixelsPerInch)), True);
  finally
    if lScoped then
      MessageScopeClose(lScopes);
  end;
end;

{ TScopedWindowProc }

constructor TScopedWindowProc.Create(aControl: TControl);
begin
  inherited Create;
  swpOld := aControl.WindowProc;
  aControl.WindowProc := WndProc;
end;

procedure TScopedWindowProc.WndProc(var Message: TMessage);
begin
  frmMain.ScopedDispatch(swpOld, Message);
end;

{ TLoaderThread }

constructor TLoaderThread.Create(var aList: TStringList; aFileStates: TwbFileStates = []);
begin
  ltDataPath := xeContext.Settings.DataPath;
  ltMaster := '';
  ltLoadList := aList;
  aList := nil;
  ltStates := aFileStates;
  inherited Create(False);
  FreeOnTerminate := True;
  Inc(frmMain.LoadersRunning);
end;

constructor TLoaderThread.Create(const aFileName: string; const aMaster: IwbFile; aFileStates: TwbFileStates = []);
begin
  ltLoadOrderOffset := aMaster.LoadOrder;
  ltDataPath := '';
  ltLoadList := TStringList.Create;
  ltLoadList.Add(aFileName);
  ltMaster := aMaster.FileName;
  ltMasterFile := aMaster;
  ltStates := aFileStates;
  inherited Create(False);
  FreeOnTerminate := True;
  Inc(frmMain.LoadersRunning);
end;

destructor TLoaderThread.Destroy;
begin
  inherited;
  FreeAndNil(ltLoadList);
end;

var
  _LoaderProgressLock      : TRTLCriticalSection;
  _LoaderProgressLastShown : TDateTime;
  _LoaderProgressAction    : string;

procedure LoaderProgressNoAbortCheck(const s: string);
var
  t: string;
  lNow: TDateTime;
begin
  {$IFDEF USE_PARALLEL_BUILD_REFS}
  _LoaderProgressLock.Enter;
  try
  {$ENDIF}
    lNow := Now;
    if _LoaderProgressLastShown = 0 then
      _LoaderProgressLastShown := lNow;

    t := s;
    if (t = '') and (_LoaderProgressAction <> '') and ((lNow - _LoaderProgressLastShown) > 1/24/60/6 {10 seconds} ) then
      t := 'still ' + _LoaderProgressAction + '...';

    if t <> '' then begin
      frmMain.PostAddMessage('[' + wbFormatElapsedTime( lNow - wbStartTime) + '] Background Loader: ' + t);
      _LoaderProgressLastShown := lNow;
    end;
  {$IFDEF USE_PARALLEL_BUILD_REFS}
  finally
    _LoaderProgressLock.Leave;
  end;
  {$ENDIF}
end;

procedure LoaderProgress(const s: string);
begin
  LoaderProgressNoAbortCheck(s);
  if wbForceTerminate and not wbCancelLocked and (ProcessMessagesLockCount < 1) then
    Abort;
end;

procedure TLoaderThread.Execute;
var
  bsaCount                    : Integer;
  _File                       : IwbFile;
  s,t                         : string;
  b                           : TBytes;
//  F                           : TSearchRec;
  StartTime                   : TDateTime;
  {$IFNDEF USE_PARALLEL_BUILD_REFS}
  OnlyLoad: Boolean;
  {$ENDIF}
begin
  var lGameDef := xeContext.GameDefObj;
  StartTime := Now;
  wbStartTime := StartTime;
  try
    frmMain.LoaderStarted := True;
    _wbProgressCallback := LoaderProgress;
    wbCurrentTick := GetTickCount64;
    try
      LoaderProgress('starting...');
      {if ltLoadOrderOffset + ltLoadList.Count >= 255 then begin
        LoaderProgress('Too many plugins selected. Adding '+IntToStr(ltLoadList.Count)+' files would exceed the maximum index of 254');
        xeContext.LoaderError := True;
      end else} begin
        if xeContext.ContainerHandler = nil then begin
          xeContext.ContainerHandler := wbCreateContainerHandler(xeContext.GameDefObj);

          _LoaderProgressLastShown := Now;
          _LoaderProgressAction := 'loading resources';

          // Load archives defined in the game ini
          var lFoundArchives := TStringList.Create;
          try
            var lNotFoundArchives := TStringList.Create;
            try
              bsaCount := 0;
              if FileExists(xeContext.Settings.TheGameIniFileName) then begin
                if FileExists(xeContext.Settings.CustomIniFileName) then
                  bsaCount := xeContext.FindBSAs(xeContext.Settings.TheGameIniFileName, xeContext.Settings.CustomIniFileName, ltDataPath, lFoundArchives, lNotFoundArchives)
                else
                  bsaCount := xeContext.FindBSAs(xeContext.Settings.TheGameIniFileName, ltDataPath, lFoundArchives, lNotFoundArchives);
              end;

              if (bsaCount > 0) then begin
                for var lFoundIdx := 0 to Pred(lFoundArchives.Count) do
                  if xeContext.Settings.LoadBSAs then begin
                    LoaderProgress('[' + lFoundArchives[lFoundIdx] + '] Loading Resources.');
                    try
                      if lGameDef.ArchiveExtension = '.bsa' then
                        xeContext.ContainerHandler.AddBSA(MakeDataFileName(lFoundArchives[lFoundIdx], ltDataPath))
                      else if lGameDef.ArchiveExtension = '.ba2' then begin
                        var lContainer := xeContext.ContainerHandler.AddBA2(MakeDataFileName(lFoundArchives[lFoundIdx], ltDataPath));
                        var lBA2File: IwbBA2File;
                        if Supports(lContainer, IwbBA2File, lBA2File) then
                          LoaderProgress('[' + lFoundArchives[lFoundIdx] + '] Version: ' + lBA2File.Version.ToString);
                      end;
                    except
                      on E: Exception do
                        LoaderProgress(Format('[%s] Could not be loaded. <Error: [%s] %s>', [lFoundArchives[lFoundIdx], E.ClassName, E.Message]));
                    end;
                  end else
                    LoaderProgress('[' + lFoundArchives[lFoundIdx] + '] Skipped.');
                for var lNotFoundIdx := 0 to Pred(lNotFoundArchives.Count) do
                  LoaderProgress('Warning: <Can''t find ' + lNotFoundArchives[lNotFoundIdx] + '>')
              end;
            finally
              FreeAndNil(lNotFoundArchives);
            end;
          finally
            FreeAndNil(lFoundArchives);
          end;

          // Load archives associated with plugins
          for var lLoadListIdx := 0 to Pred(ltLoadList.Count) do begin
            var lFoundPluginArchives := TStringList.Create;
            try
              var lNotFoundPluginArchives := TStringList.Create;
              try
                // all games except old Skyrim load BSA files with partial matching, Skyrim requires exact names match
                // and can use a private ini to specify the bsa to use.
                if xeContext.HasBSAs(ChangeFileExt(ltLoadList[lLoadListIdx], ''), ltDataPath,
                    gcArchiveExactNameMatch in lGameDef.Capabilities, gcArchivePrivateIni in lGameDef.Capabilities, lFoundPluginArchives, lNotFoundPluginArchives)>0 then begin
                      for var lFoundPluginIdx := 0 to Pred(lFoundPluginArchives.Count) do
                        if xeContext.Settings.LoadBSAs then begin
                          LoaderProgress('[' + lFoundPluginArchives[lFoundPluginIdx] + '] Loading Resources.');
                          try
                            if lGameDef.ArchiveExtension = '.bsa' then
                              xeContext.ContainerHandler.AddBSA(MakeDataFileName(lFoundPluginArchives[lFoundPluginIdx], ltDataPath))
                            else if lGameDef.ArchiveExtension = '.ba2' then begin
                              var lContainer := xeContext.ContainerHandler.AddBA2(MakeDataFileName(lFoundPluginArchives[lFoundPluginIdx], ltDataPath));
                              var lBA2File: IwbBA2File;
                              if Supports(lContainer, IwbBA2File, lBA2File) then
                                LoaderProgress('[' + lFoundPluginArchives[lFoundPluginIdx] + '] Version: ' + lBA2File.Version.ToString);
                            end;
                          except
                            on E: Exception do
                              LoaderProgress(Format('[%s] Could not be loaded. <Error: [%s] %s>', [lFoundPluginArchives[lFoundPluginIdx], E.ClassName, E.Message]));
                          end;
                        end else
                          LoaderProgress('[' + lFoundPluginArchives[lFoundPluginIdx] + '] Skipped.');
                      for var lNotFoundPluginIdx := 0 to Pred(lNotFoundPluginArchives.Count) do
                        LoaderProgress('Warning: <Can''t find ' + lNotFoundPluginArchives[lNotFoundPluginIdx] + '>');
                end;
              finally
                FreeAndNil(lNotFoundPluginArchives);
              end;
            finally
              FreeAndNil(lFoundPluginArchives);
            end;

          end;
          LoaderProgress('[' + ltDataPath + '] Setting Resource Path.');
          xeContext.ContainerHandler.AddFolder(ltDataPath);
        end;

        if lGameDef.DefinedOptions.DecodeTextureHashes then begin
          LoaderProgress('Start building resources cache...');
          xeContext.ContainerHandler.StartCache;
        end;

        if gcWwiseSoundBanks in lGameDef.Capabilities then begin
          var lModules := TStringList.Create;
          try
            for var lFile in frmMain.Files do
              if not (fsIsHardcoded in lFile.FileStates) then
                lModules.Add(lFile.FileName);
            lModules.AddStrings(ltLoadList);
            wbBuildSoundBankCache(xeContext, lModules);
          finally
            lModules.Free;
          end;
        end;

        wbResourcesLoaded;

        _LoaderProgressAction := 'loading modules';

        for var
        lLoadListIdx := 0 to Pred(ltLoadList.Count) do begin

          if gcHardcodedFileIsFirstMaster in lGameDef.Capabilities then
            if (lLoadListIdx = 0) and (ltMaster = '') and (ltLoadOrderOffset = 0) and (ltLoadList.Count > 0) and SameText(ltLoadList[0], lGameDef.GameMasterEsm) then begin
              b := TwbHardcodedContainer.GetHardCodedDat(xeContext.GameDefObj.GameName);
              if Length(b) > 0 then begin
                t := lGameDef.GameExeName;
                LoaderProgress('loading "' + t + '"...');
                _File := xeContext.LoadFile(t, 0, '', [fsIsHardcoded], b);
                SetLength(ltFiles, Succ(Length(ltFiles)));
                ltFiles[High(ltFiles)] := _File;
                frmMain.SendAddFile(_File);
                if wbForceTerminate then
                  Exit;
                Inc(ltLoadOrderOffset);
              end else
                Assert(False, 'Can''t find Hardcoded module.')
            end;

          LoaderProgress('loading "' + ltLoadList[lLoadListIdx] + '"...');
          var lIsSave := xeSavesMode and
            not wbIsModule(ltLoadList[lLoadListIdx], xeContext.GameDefObj.GameExeName);
          var lSaveContext: IwbSaveContext := nil;
          if FileExists(ltLoadList[lLoadListIdx]) or TPath.IsPathRooted(ltLoadList[lLoadListIdx]) then
            s := ltLoadList[lLoadListIdx]
          else begin
            s := ltDataPath + ltLoadList[lLoadListIdx];
            if lIsSave then
              if not FileExists(s) then // Assume its a save in the save path
                s := xeContext.Settings.SavePath + ltLoadList[lLoadListIdx];
          end;
          if lIsSave and (ltMaster = '') and Assigned(lGameDef.RecordStreamSaveDefFor(s)) then
            _File := xeContext.LoadRecordStreamSave(s, lLoadListIdx + ltLoadOrderOffset)
          else if lIsSave then begin
            lSaveContext := wbCreateSaveContext(xeContextRef);
            _File := (lSaveContext as TwbSaveContext).LoadSave(s, lLoadListIdx + ltLoadOrderOffset, ltStates, ltMasterFile);
          end else
            _File := xeContext.LoadFile(s, lLoadListIdx + ltLoadOrderOffset, ltMaster, ltStates);
          SetLength(ltFiles, Succ(Length(ltFiles)));
          ltFiles[High(ltFiles)] := _File;
          frmMain.SendAddFile(_File);
          lSaveContext := nil;

          if wbForceTerminate then
            Exit;

          if (lLoadListIdx = 0) and (ltMaster = '') and (ltLoadOrderOffset = 0) and (ltLoadList.Count > 0) and SameText(ltLoadList[0], lGameDef.GameMasterEsm) then begin
            b := TwbHardcodedContainer.GetHardCodedDat(xeContext.GameDefObj.GameName);
            if Length(b) > 0 then begin
              t := lGameDef.GameExeName;
              LoaderProgress('loading "' + t + '"...');
              _File := xeContext.LoadFile(t, 0, ltDataPath + ltLoadList[lLoadListIdx], [fsIsHardcoded], b);
              SetLength(ltFiles, Succ(Length(ltFiles)));
              ltFiles[High(ltFiles)] := _File;
              frmMain.SendAddFile(_File);
              if wbForceTerminate then
                Exit;

              t := lGameDef.GameName + '.Hardcoded.esp';
              s := wbProgramPath + t;
              if FileExists(s) then
                System.SysUtils.DeleteFile(s);
            end;
          end;
        end;

        if xeContext.Settings.BuildRefs then begin
          _LoaderProgressAction := 'building references';
          {$IFDEF USE_PARALLEL_BUILD_REFS}
          xeContext.BuildingRefsParallel := True;
          try
            if not frmMain.SendRefPhase(True) then
              raise Exception.Create('The parallel reference build could not begin');
            TParallel.&For(Low(ltFiles), High(ltFiles), procedure(lLoadListIdx: Integer)
            var
              OnlyLoad : Boolean;
              _File    : IwbFile;
              s        : string;
            begin
              wbStartTime := StartTime;
              _wbProgressCallback := LoaderProgress;
              wbCurrentTick := GetTickCount64;
              try
                {$ELSE}
                for {$IFNDEF USE_PARALLEL_BUILD_REFS}var {$ENDIF}lLoadListIdx := Low(ltFiles) to High(ltFiles) do
                {$ENDIF}
                begin
                  _File := ltFiles[lLoadListIdx];
                  if (fsIsHardcoded in _File.FileStates) or not _File.IsNotPlugin then begin
                    try
                      OnlyLoad := False;
                      if (lGameDef.GameMode = gmSF1) and
                         (SizeOf(Pointer) = 4) and
                         (fsIsGameMaster in _File.FileStates)
                      then
                        OnlyLoad := True;
                      if not (OnlyLoad and (xeContext.Settings.DontCache or xeContext.Settings.DontCacheLoad)) then begin
                        if OnlyLoad then
                          s := 'loading'
                        else begin
                          s := 'building';
                          if not (xeContext.Settings.DontCache or xeContext.Settings.DontCacheLoad) then
                            s := 'loading or ' + s;
                        end;
                        LoaderProgress('[' + _File.FileName + '] Start ' + s + ' reference info.');
                        case _File.BuildOrLoadRef(OnlyLoad) of
                          blrBuilt:
                            s := 'Done building reference info.';
                          blrBuiltAndSaved:
                            s := 'Done building and saving reference info.';
                          blrLoaded:
                            s := 'Done loading reference info.';
                        else {blrNone:}
                          if OnlyLoad then
                            s := 'No cached reference info available.'
                          else
                            s := 'No reference info built or loaded.';
                        end;
                        LoaderProgress('[' + _File.FileName + '] ' + s);
                      end;
                    except
                      on E: EAbort do
                        wbForceTerminate := True;
                      on E: Exception do begin
                        LoaderProgressNoAbortCheck('Fatal: <' + e.ClassName + ': ' + e.Message + '>');
                        xeContext.LoaderError := True;
                      end;
                    end;
                    if xeContext.LoaderError or wbForceTerminate then
                      Exit;
                  end;
                end;
                  {$IFDEF USE_PARALLEL_BUILD_REFS}
              finally
                _wbProgressCallback := nil;
                wbCurrentTick := 0;
              end;
            end);
          finally
            frmMain.SendRefPhase(False);
            xeContext.BuildingRefsParallel := False;
          end;
          {$ENDIF}
        end;
      end;

    except
      on E: EAbort do
        wbForceTerminate := True;
      on E: Exception do begin
        LoaderProgressNoAbortCheck('Fatal: <' + e.ClassName + ': ' + e.Message + '>');
        xeContext.LoaderError := True;
      end;
    end;
  finally
    wbCurrentTick := 0;
    _LoaderProgressAction := '';
    if ltMaster = '' then
      ltLoadOrderOffset := -1;
    frmMain.SendLoaderDone(wbStartTime, ltLoadOrderOffset);
{$IFDEF XE_TEST_CONTROL_POINTS}
    frmMain.TestLoaderHoldAfterDone;
{$ENDIF}
    _wbProgressCallback := nil;
  end;
  {
    CELLList.Sorted := False;
    for i := 0 to Pred(CELLList.Count) do begin
      CELLList[i] := CELLList[i] + ' ('+IntToStr(Integer(CELLList.Objects[i]))+')';
    end;
    CELLList.SaveToFile('scptlist.txt');
  }
end;

{ TViewNodeData }

{ TTabHistoryEntry }

constructor TTabHistoryEntry.Create(aTabSheet: TTabSheet);
begin
  tiTabSheet := aTabSheet;
  inherited Create;
end;

procedure TTabHistoryEntry.Show;
begin
  frmMain.pgMain.ActivePage := tiTabSheet;
  frmMain.pgMainChange(frmMain.pgMain);
end;

{ TCompareRecordsHistoryEntry }

constructor TCompareRecordsHistoryEntry.Create(const aCompareRecords: TDynMainRecords);
begin
  crRecords := aCompareRecords;
  inherited Create;
end;

function TCompareRecordsHistoryEntry.Remove(const aMainRecord: IwbMainRecord): Boolean;
var
  i, j                        : Integer;
begin
  j := 0;
  SetLength(crRecords, Length(crRecords));
  for i := Low(crRecords) to High(crRecords) do
    if not crRecords[i].Equals(aMainRecord) then begin
      if i <> j then
        crRecords[j] := crRecords[i];
      Inc(j);
    end;
  if j <> Length(crRecords) then begin
    SetLength(crRecords, j);
    crRecordsChanged := True;
  end;
  Result := Length(crRecords) < 2;
end;

procedure TCompareRecordsHistoryEntry.Show;
var
  i                           : Integer;
begin
  with frmMain do begin
    LockOutPinned;
    try
      vstNav.ClearSelection;
      for i := Low(crRecords) to High(crRecords) do begin
        vstNav.FocusedNode := FindNodeForElement(crRecords[i]);
        vstNav.Selected[vstNav.FocusedNode] := True;
      end;
      DoSetActiveRecord(crRecords);
      pgMain.ActivePage := tbsView;
      pgMainChange(pgMain);
    finally
      UnLockOutPinned;
    end;
  end;
end;

{ THistoryEntry }

function THistoryEntry.Remove(const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;
end;

{ TCompareRecordsPosHistoryEntry }

constructor TCompareRecordsPosHistoryEntry.Create(const aCompareRecords: TDynMainRecords);
var
  i                           : Integer;
begin
  inherited;
  with frmMain, vstView, Header, Columns do begin
    crpOffsetXY := OffsetXY;
    crpFocusNode := FocusedNode;
    crpFocusColumn := FocusedColumn;
    if Assigned(crpFocusNode) then
      crpFocusRect := GetDisplayRect(crpFocusNode, crpFocusColumn, False);
    SetLength(crpColumnWidths, Count);
    for i := 0 to Pred(Count) do
      crpColumnWidths[i] := Items[i].Width;
  end;
end;

procedure TCompareRecordsPosHistoryEntry.Show;
var
  i                           : Integer;
  Node                        : PVirtualNode;
begin
  with frmMain, vstView, Header, Columns do begin
    LockOutPinned;
    try
      inherited;

      if not crRecordsChanged then begin

        if Count <> Length(crpColumnWidths) then
          Exit;

        for i := 0 to Pred(Count) do
          Items[i].Width := crpColumnWidths[i];

        UpdateScrollBars(False);

        OffsetXY := crpOffsetXY;

        if Assigned(crpFocusNode) then begin
          Node := vstView.GetNodeAt(crpFocusRect.Left + 2, crpFocusRect.Top + 2);
          if Assigned(Node) then
            FocusedNode := Node;
        end;
        FocusedColumn := crpFocusColumn;

        OffsetXY := crpOffsetXY;
      end;
    finally
      UnLockOutPinned;
    end;
  end;
end;

{ TMainRecordPosHistoryEntry }

constructor TMainRecordPosHistoryEntry.Create(const aMainRecord: IwbMainRecord);
var
  i                           : Integer;
begin
  inherited;
  with frmMain, vstView, Header, Columns do begin
    mrpOffsetXY := OffsetXY;
    mrpFocusNode := FocusedNode;
    mrpFocusColumn := FocusedColumn;
    if Assigned(mrpFocusNode) then
      mrpFocusRect := GetDisplayRect(mrpFocusNode, mrpFocusColumn, False);
    SetLength(mrpColumnWidths, Count);
    for i := 0 to Pred(Count) do
      mrpColumnWidths[i] := Items[i].Width;
  end;
end;

procedure TMainRecordPosHistoryEntry.Show;
var
  i                           : Integer;
  Node                        : PVirtualNode;
begin
  with frmMain, vstView, Header, Columns do begin
    LockOutPinned;
    try
      inherited;

      if Count <> Length(mrpColumnWidths) then
        Exit;

      for i := 0 to Pred(Count) do
        Items[i].Width := mrpColumnWidths[i];

      UpdateScrollBars(False);

      OffsetXY := mrpOffsetXY;

      if Assigned(mrpFocusNode) then begin
        Node := vstView.GetNodeAt(mrpFocusRect.Left + 2, mrpFocusRect.Top + 2);
        if Assigned(Node) then
          FocusedNode := Node;
      end;
      FocusedColumn := mrpFocusColumn;

      OffsetXY := mrpOffsetXY;
    finally
      UnLockOutPinned;
    end;
  end;
end;

{ TMainRecordHistoryEntry }

constructor TMainRecordHistoryEntry.Create(const aMainRecord: IwbMainRecord);
begin
  mrRecord := aMainRecord;
  inherited Create;
end;

function TMainRecordHistoryEntry.GetTabSheet: TTabSheet;
begin
  Result := frmMain.tbsView;
end;

function TMainRecordHistoryEntry.Remove(const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := mrRecord.Equals(aMainRecord);
end;

procedure TMainRecordHistoryEntry.Show;
begin
  with frmMain do begin
    LockOutPinned;
    try
      vstNav.ClearSelection;
      vstNav.FocusedNode := FindNodeForElement(mrRecord);
      vstNav.Selected[vstNav.FocusedNode] := True;
      DoSetActiveRecord(mrRecord);
      pgMain.ActivePage := GetTabSheet;
      pgMainChange(pgMain);
    finally
      UnLockOutPinned;
    end;
  end;
end;

{ TMainRecordRefByHistoryEntry }

function TMainRecordRefByHistoryEntry.GetTabSheet: TTabSheet;
begin
  Result := frmMain.tbsReferencedBy;
end;

{ TPluggyLinkThread }

procedure TPluggyLinkThread.ChangeDetected;

  function ReadTail(const aView: string): string;
  var
    Bytes    : TBytes;
    TailSize : Int64;
  begin
    with TBufferedFileStream.Create(plFolder + 'Pluggy'+xeContext.GameDefObj.AppName+aView+'.csv', fmOpenRead or fmShareDenyNone) do try
      TailSize := Size;
      if TailSize > 2024 then begin
        Position := TailSize - 2024;
        TailSize := 2024;
      end;
      SetLength(Bytes, TailSize);
      if TailSize > 0 then
        ReadBuffer(Bytes[0], TailSize);
    finally
      Free;
    end;
    Result := TEncoding.Default.GetString(Bytes);
  end;

var
  s                                                : string;
  FormID, BaseFormID, InventoryFormID, EnchantmentFormID, SpellFormID : TwbFormID;
begin
  try
    s := ReadTail('ViewWorld');
    with TStringList.Create do try
      Text := s;
      if Count < 2 then
        Exit;
      CommaText := Strings[Pred(Count)];
      if Count < 2 then
        Exit;
      FormID := TwbFormID.FromStr(Strings[0]);
      BaseFormID := TwbFormID.FromStr(Strings[1]);
    finally
      Free;
    end;
    s := ReadTail('ViewInventory');
    with TStringList.Create do try
      Text := s;
      if Count < 2 then
        Exit;
      CommaText := Strings[Pred(Count)];
      if Count < 2 then
        Exit;
      InventoryFormID := TwbFormID.FromStr(Strings[0]);
      EnchantmentFormID := TwbFormID.FromStr(Strings[1]);
    finally
      Free;
    end;
    s := ReadTail('ViewSpells');
    with TStringList.Create do try
      Text := s;
      if Count < 2 then
        Exit;
      CommaText := Strings[Pred(Count)];
      if Count < 1 then
        Exit;
      SpellFormID := TwbFormID.FromStr(Strings[0]);
    finally
      Free;
    end;
  except
    on E: Exception do begin
      if not plReadPending then
        frmMain.PostAddMessage('[PluggyLink] Error: ' + E.Message + ' (retrying every second)');
      plReadPending := True;
      Exit;
    end;
  end;
  plReadPending := False;

  if (FormID <> plLastFormID) or
     (BaseFormID <> plLastBaseFormID) or
     (InventoryFormID <> plLastInventoryFormID) or
     (EnchantmentFormID <> plLastEnchantmentFormID) or
     (SpellFormID <> plLastSpellFormID) then begin

    plLastFormID := FormID;
    plLastBaseFormID := BaseFormID;
    plLastInventoryFormID := InventoryFormID;
    plLastEnchantmentFormID := EnchantmentFormID;
    plLastSpellFormID := SpellFormID;

    frmMain.PostPluggyChange(FormID, BaseFormID, InventoryFormID, EnchantmentFormID, SpellFormID);
  end;
end;

procedure TPluggyLinkThread.Execute;
var
  WaitHandle : THandle;
begin
  plFolder := xeContext.Settings.MyGamesTheGamePath + 'Pluggy\User Files\';
  frmMain.PostAddMessage('[PluggyLink] Starting for: ' + plFolder);
  ChangeDetected;
  try
    WaitHandle := FindFirstChangeNotification(
      PChar(plFolder),
      False,
      FILE_NOTIFY_CHANGE_FILE_NAME or FILE_NOTIFY_CHANGE_LAST_WRITE
    );
    if WaitHandle = INVALID_HANDLE_VALUE then
      RaiseLastOSError;
    try
      repeat
        case WaitForSingleObject(WaitHandle, 1000) of
          WAIT_OBJECT_0: begin
            ChangeDetected;
            if not FindNextChangeNotification(WaitHandle) then
              RaiseLastOSError;
          end;
          WAIT_TIMEOUT:
            if plReadPending then
              ChangeDetected;
          WAIT_FAILED:
            RaiseLastOSError;
        end;
      until Terminated;
    finally
      if not FindCloseChangeNotification(WaitHandle) then
        RaiseLastOSError;
    end;
  except
    on E: Exception do
      frmMain.PostAddMessage('[PluggyLink] Error: ' + E.Message);
  end;
  frmMain.PostAddMessage('[PluggyLink] terminated');
end;


{ TwbComboEditLink }

procedure TwbComboEditLink.ComboEnter(Sender: TObject);
begin
  var lCombo := TComboBox(Sender);
  if (FCachedIndex >= 0) and (FCachedIndex < lCombo.Items.Count) then begin
    lCombo.ItemIndex := FCachedIndex;
    lCombo.Perform(CB_SETCURSEL, FCachedIndex, 0);
  end;
end;

constructor TwbComboEditLink.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FCachedIndex := -1;
  FIndexMap := TDictionary<string, Integer>.Create;
end;

destructor TwbComboEditLink.Destroy;
begin
  FIndexMap.Free;
  inherited;
end;

procedure TwbComboEditLink.PrepareEditControl;
begin
  inherited;

  with TComboBox(EditControl) do begin
    Items.BeginUpdate;
    try
      FIndexMap.Clear;
      for var lIdx := 0 to Pred(Items.Count) do
        FIndexMap.AddOrSetValue(Items[lIdx], lIdx);
    finally
      Items.EndUpdate;
    end;

    OnEnter := ComboEnter;
  end;
end;

procedure TwbComboEditLink.SetBounds(R: TRect);
begin  // Let's show from 1 to 32 lines to pick from
  var H := PickList.Count;
  if H > 32 then
    H := 32
  else if H < 1 then
     H := 1;

  H := H * TComboBox(EditControl).Font.Height ;
  R.Bottom := R.Bottom + Abs(H);

  inherited;
end;

procedure TwbComboEditLink.SetEditText(const Value: WideString);
begin
  inherited;

  var lCombo := TComboBox(EditControl);
  if lCombo.Style <> csDropDownList then begin
    if FIndexMap.TryGetValue(Value, FCachedIndex) then begin
      lCombo.ItemIndex := FCachedIndex;
      lCombo.Perform(CB_SETCURSEL, FCachedIndex, 0);
    end else begin
      FCachedIndex := -1;
      lCombo.Text := Value;
    end;
  end else
    lCombo.Text := Value;
end;

type
  TWinControlProtectedHacker = class(TWinControl);
  TMainWndProc = procedure(var Message: TMessage) of object;

var
  CodePointer_TWinControl_MainWndProc : TMainWndProc;
  Trampoline_TWinControl_MainWndProc : procedure(Self: TWinControlProtectedHacker; var Message: TMessage);

procedure Detour_TWinControl_MainWndProc(Self: TWinControlProtectedHacker; var Message: TMessage);
begin
  case Message.Msg of
    WM_PAINT: begin
      LockProcessMessages;
      try
        Trampoline_TWinControl_MainWndProc(Self, Message);
      finally
        UnLockProcessMessages;
      end;
    end;
  else
    Trampoline_TWinControl_MainWndProc(Self, Message);
  end;
end;


{ TGameLinkThread }

procedure TGameLinkThread.ChangeDetected;
var
  Stream : TBufferedFileStream;
  sl     : TStringList;

  SelectedRefID: TwbFormID;
  SelectedBaseID: TwbFormID;
begin
  sl := TStringList.Create;
  try
    try
      Stream := TBufferedFileStream.Create(glFolder + 'xEditLink.ini', fmOpenRead or fmShareDenyNone);
      try
        sl.LoadFromStream(Stream);
      finally
        Stream.Free;
      end;
    except
      on E: Exception do begin
        if not glReadPending then
          frmMain.PostAddMessage('[GameLink] Error: ' + E.Message + ' (retrying every second)');
        glReadPending := True;
        Exit;
      end;
    end;
    glReadPending := False;
    with TMemIniFile.Create('') do try
      SetStrings(sl);
      SelectedRefID := TwbFormID.FromStrDef(ReadString('Console', 'selectedRefID', '00000000'));
      SelectedBaseID := TwbFormID.FromStrDef(ReadString('Console', 'selectedBaseID', '00000000'));
    finally
      Free;
    end;
  finally
    sl.Free;
  end;

  if not SelectedRefID.IsNull then
    if (SelectedRefID <> glLastFormID) or
       (SelectedBaseID <> glLastBaseFormID) then begin

      glLastFormID := SelectedRefID;
      glLastBaseFormID := SelectedBaseID;

      frmMain.PostPluggyChange(SelectedRefID, SelectedBaseID, TwbFormID.Null, TwbFormID.Null, TwbFormID.Null);
    end;
end;

procedure TGameLinkThread.Execute;
var
  WaitHandle : THandle;
begin
  glFolder := xeContext.Settings.DataPath + 'xEdit\';
  frmMain.PostAddMessage('[GameLink] Starting for: ' + glFolder);
  ChangeDetected;
  try
    WaitHandle := FindFirstChangeNotification(
      PChar(glFolder),
      False,
      FILE_NOTIFY_CHANGE_FILE_NAME or FILE_NOTIFY_CHANGE_LAST_WRITE
    );
    if WaitHandle = INVALID_HANDLE_VALUE then
      RaiseLastOSError;
    try
      repeat
        case WaitForSingleObject(WaitHandle, 1000) of
          WAIT_OBJECT_0: begin
            ChangeDetected;
            if not FindNextChangeNotification(WaitHandle) then
              RaiseLastOSError;
          end;
          WAIT_TIMEOUT:
            if glReadPending then
              ChangeDetected;
          WAIT_FAILED:
            RaiseLastOSError;
        end;
      until Terminated;
    finally
      if not FindCloseChangeNotification(WaitHandle) then
        RaiseLastOSError;
    end;
  except
    on E: Exception do
      frmMain.PostAddMessage('[GameLink] Error: ' + E.Message);
  end;
  frmMain.PostAddMessage('[GameLink] terminated');

end;

{ TMainRecordElementHistoryEntry }

constructor TMainRecordElementHistoryEntry.Create(const aMainRecord: IwbMainRecord; const aElement: IwbElement);
begin
  inherited Create(aMainRecord);
  mreElement := aElement;
end;

procedure TMainRecordElementHistoryEntry.Show;
begin
  with frmMain do begin
    LockOutPinned;
    try
      ViewFocusedElement := mreElement;
      EditFocusedViewElement := False;
      NodeForViewFocusedElement := nil;
      ColumnForViewFocusedElement := NoColumn;

      inherited;

      if not Assigned(NodeForViewFocusedElement) and Assigned(ViewFocusedElement) and ViewFocusedElement.Equals(mreElement) then
        ResetActiveTree;

      ViewFocusedElement := nil;
      EditFocusedViewElement := False;
      if Assigned(NodeForViewFocusedElement) then begin
        vstViewFocusedNode := NodeForViewFocusedElement;
        if ColumnForViewFocusedElement <> NoColumn then
          vstView.FocusedColumn := ColumnForViewFocusedElement;
        vstView.TopNode := vstViewFocusedNode;
        vstView.ScrollIntoView(vstView.FocusedColumn, True, vstViewFocusedNode);
      end;
    finally
      UnLockOutPinned;
    end;
  end;
end;

{ TwbCheckGitHubReleaseThread }

procedure TwbCheckGitHubReleaseThread.Execute;
var
  J: TJsonBaseObject;
  A: TJsonArray;
  i: Integer;
  s: string;

  v, vmax: TwbVersion;
begin
  vmax := '';
  try
    var lContent := TrimLeft(GetUrlContent('https://api.github.com/repos/TES5Edit/TES5Edit/releases'));

    if lContent.StartsWith('[') then begin
      J := TJsonBaseObject.ParseUtf8(lContent);
      try
        if J is TJsonArray then begin
          A := J as TJsonArray;
          for i := 0 to Pred(A.Count) do try
            s := A.O[i].S['tag_name'];
            if s.StartsWith('xedit-') then try
              v := Copy(s, Succ(Length('xedit-')), High(Integer));
              if v > vmax then
                vmax := v;
            except
            end;
          except
          end;
        end;
      finally
        J.Free;
      end;
    end;
  except
  end;

  if Terminated then
    Exit;

  Synchronize(procedure begin
    if Assigned(frmMain) and not Terminated then begin
      frmMain.GitHubVersion := vmax;
      frmMain.ShowGitHubHint := Now + (1/24/60/6); // 10 seconds
    end;
  end);
end;

{ TwbCheckNexusModsReleaseThread }

procedure TwbCheckNexusModsReleaseThread.Execute;
var
  i: Integer;
  s: string;
  vmax: TwbVersion;
const
  csCheckFor = 'property="twitter:label1" content="version"';
  csExtractAfter = 'property="twitter:data1" content="';
begin
  var lUrl := xeNexusModsUrl;
  if lUrl = '' then
    Exit;

  vmax := '';
  try
    s := GetUrlContent(lUrl);
    s := s.ToLowerInvariant;
    if s.Contains(csCheckFor) then begin
      i := Pos(csExtractAfter, s);
      if i > 0 then begin
        Delete(s, 1, i + Pred(Length(csExtractAfter)));
        i := Pos('"', s);
        if i > 0 then begin
          Delete(s, i, High(Integer));
          vmax := s;
        end;
      end;
    end;
  except end;
  if Terminated then
    Exit;
  Synchronize(procedure begin
    if Assigned(frmMain) and not Terminated then begin
      frmMain.NexusModsVersion := vmax;
      frmMain.ShowNexusModsHint := Now + (1/24/60/6); // 10 seconds
    end;
  end);
end;

{ TxeSettingsFile }

constructor TxeSettingsFile.Create(const aFileName: string; const aReport: TwbSaveMessageProc);
begin
  inherited Create(aFileName);
  sfReport := aReport;
end;

procedure TxeSettingsFile.UpdateFile;
begin
  try
    inherited;
    sfWriteFailed := False;
  except
    on E: Exception do begin
      if not sfWriteFailed and Assigned(sfReport) then
        sfReport('Error: Could not write the settings file: <' + E.ClassName + ': ' + E.Message + '>');
      sfWriteFailed := True;
    end;
  end;
end;

type
  TDoDrawIcon = function (DC: HDC; Details: TThemedElementDetails; const R: TRect; himl: HIMAGELIST; Index: Integer; DPI: Integer = 0): Boolean of object;
  TUxThemeStyleHack = class(TUxThemeStyle);
  TCustomStyleHack = class(TCustomStyle);

var
  Trampoline_TUxThemeStyle_DoDrawIcon : function(Self: TUxThemeStyleHack; DC: HDC; Details: TThemedElementDetails; const R: TRect; himl: HIMAGELIST; Index: Integer; DPI: Integer = 0): Boolean;
  CodePointer_TUxThemeStyle_DoDrawIcon : TDoDrawIcon;

function Detour_TUxThemeStyle_DoDrawIcon(Self: TUxThemeStyleHack; DC: HDC;
  const Details: TThemedElementDetails; const R: TRect; himl: HIMAGELIST;
  Index: Integer; DPI: Integer = 0): Boolean;
var
  Icon: HICON;
  IW, IH: Integer;
begin
  if Details.Element = teButton then begin
    if not ImageList_GetIconSize(himl, IW, IH) then
      Exit(False);
    Icon := ImageList_GetIcon(himl, Index, LR_DEFAULTCOLOR);
    Result := DrawIconEx(DC, R.Left, R.Top, Icon, IW, IH, 0, 0, DI_NORMAL);
    DestroyIcon(Icon);
  end else
    Result := Trampoline_TUxThemeStyle_DoDrawIcon(Self, DC, Details, R, himl, Index, DPI)
end;

initialization
  wbLockProcessMessages := LockProcessMessages;
  wbUnLockProcessMessages := UnLockProcessMessages;
  wbProcessMessages := DoProcessMessages;

  {$IFDEF USE_PARALLEL_BUILD_REFS}
  _LoaderProgressLock.Initialize;
  {$ENDIF}

  with TWinControlProtectedHacker(TWinControl.Create(nil)) do try
    CodePointer_TWinControl_MainWndProc := MainWndProc;
  finally
    Free;
  end;

  with TUxThemeStyleHack(TUxThemeStyle.Create) do try
    CodePointer_TUxThemeStyle_DoDrawIcon := DoDrawIcon;
  finally
    Free;
  end;

  var Handle := BeginTransaction;
  try

    @Trampoline_TWinControl_MainWndProc := InterceptCreate(@CodePointer_TWinControl_MainWndProc, @Detour_TWinControl_MainWndProc);
    @Trampoline_TUxThemeStyle_DoDrawIcon := InterceptCreate(@CodePointer_TUxThemeStyle_DoDrawIcon, @Detour_TUxThemeStyle_DoDrawIcon);

  finally
    EndTransaction(Handle);
  end;


finalization
  {$IFDEF USE_PARALLEL_BUILD_REFS}
  _LoaderProgressLock.Free;
  {$ENDIF}

  var Handle := BeginTransaction;
  try

    InterceptRemove(@Trampoline_TWinControl_MainWndProc);
    InterceptRemove(@Trampoline_TUxThemeStyle_DoDrawIcon);

  finally
    EndTransaction(Handle);
  end;
end.


