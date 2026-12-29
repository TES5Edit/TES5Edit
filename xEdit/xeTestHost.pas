{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeTestHost;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.SysUtils,

  Vcl.ActnList,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,

  VirtualTrees,
  VirtualTrees.BaseTree,
  VirtualTrees.Types,

  Winapi.Windows,

  wbConflict,
  wbInterface;

type
  TxeTestHost = class(TComponent)
  public
    TestNavCopyPhase         : Integer;
    TestNavCopyTimer         : TTimer;
    TestNavCopyAnswer        : TTimer;
    TestNavCopyFileA         : IwbFile;
    TestNavCopyFileB         : IwbFile;
    TestNavCopyFileC         : IwbFile;
    TestNavCopyRecordsA      : TDynMainRecords;
    TestNavCopyRecordsB      : TDynMainRecords;
    TestNavCopyRecordsC      : TDynMainRecords;
    TestNavCopyRows          : TStringList;
    TestNavCopyStale         : Integer;
    TestNavCopyWouldRefresh  : Integer;
    TestNavCopyControlMisses : Integer;
    TestNavCopyStartGiven    : Boolean;
    TestOptionsTimer         : TTimer;
    TestOptionsAnswer        : TTimer;
    TestOptionsToggle        : Boolean;
    TestOptionsShown         : Boolean;
    TestOptionsDialogAlign   : Boolean;
    TestOptionsToggleNeverShow : Boolean;
    TestOptionsDialogNeverShow : Boolean;
    TestOptionsToggleTemplate  : Boolean;
    TestOptionsColourSet       : Boolean;
    TestOptionsColourAll       : TConflictAll;
    TestOptionsColourValue     : TColor;
    TestOptionsCloseTimer      : TTimer;
    TestOptionsClosePosted     : Boolean;
    TestCopyIntoGapTimer     : TTimer;
    TestGameLinkTimer        : TTimer;
    TestGameLinkTarget       : IwbMainRecord;
    TestGameLinkStart        : UInt64;
    TestGameLinkSecond       : IwbMainRecord;
    TestGameLinkPhase        : Integer;
    TestGameLinkBody         : string;
    TestGameLinkAnswer       : TTimer;
    TestGameLinkAnswered     : Boolean;
    TestGameLinkPointed      : UInt64;
    TestGameLinkPointFailures : Integer;
    TestGameLinkLock         : TFileStream;
    TestCheckMenusTimer      : TTimer;
    TestCheckMenusLines      : TStringList;
    TestCheckMenusStart      : Integer;
    TestCheckMenusStage      : Integer;
    TestCheckMenusAnswer     : TTimer;
    TestCheckMenusTyped      : string;
    TestCheckMenusTicks      : string;
    TestCheckMenusSeen       : string;
    TestCheckMenusKeywords   : string;
    TestCheckMenusMemo       : string;
    TestCheckMenusPickOld    : TVSTNewTextEvent;
    TestCheckMenusPickCalls  : Integer;
    TestCheckMenusPickText   : string;
    TestCheckMenusPickShown  : string;
    TestCheckMenusPickLink   : IVTEditLink;
    TestCheckMenusPickEditor : HWND;
    TestCheckMenusViewRow    : Integer;
    TestCheckMenusViewActed  : Boolean;
    TestCheckMenusViewSince  : UInt64;
    TestCheckMenusViewNode   : PVirtualNode;
    TestCheckMenusViewGen    : Integer;
    TestCheckMenusViewKey    : string;
    TestCheckMenusViewBefore : string;
    TestCheckMenusViewOffers : string;
    TestCheckMenusViewNote   : string;
    TestCheckMenusViewTarget : IwbMainRecord;
    TestCheckMenusViewGlobal : UInt64;
    TestFormIDSearchTimer    : TTimer;
    TestFormIDSearchTarget   : IwbMainRecord;
    TestFormIDSearchStart    : UInt64;
    TestFormIDSearchResult   : string;
    TestDropMasterTimer      : TTimer;
    TestDropMasterAnswer     : TTimer;
    TestDropMasterDetach     : IwbElement;
    TestDropMasterSeen       : string;
    TestDeltaPatchLines      : TStringList;
    TestDeltaPatchTimer      : TTimer;
    TestDeltaPatchCancelled  : Boolean;
    TestDeltaPatchComparing  : Boolean;
    TestDeltaPatchSecondDone : Boolean;
    TestDeltaPatchMasterFile : IwbFile;
    TestDeltaPatchClicking   : Boolean;
    TestDeltaPatchClicks     : TArray<string>;
    TestDeltaPatchClickIndex : Integer;
    TestDeltaPatchClickIdle  : Integer;
    TestDeltaPatchClickFrom  : Integer;
    TestDeltaPatchClickBusy  : Boolean;
    TestDeltaPatchClickTimer : TTimer;
    TestDeltaPatchClickAnswer : TTimer;
    TestDeltaPatchClickReply : string;
    TestDeltaPatchClickRecord : IwbMainRecord;
    TestDeltaPatchClickWnd   : HWND;
    TestEndSessionLines      : TStringList;
    TestEndSessionWritten    : Boolean;
    TestEndSessionTimer      : TTimer;
    TestEndSessionAnswer     : TTimer;
    TestEndSessionAnswerIndex : Integer;
    TestEndSessionLoaderDones : Integer;
    TestEndSessionRefusedTimer : TTimer;
    TestSaveTimer            : TTimer;
    TestSaveAnswer           : TTimer;
    TestHideTimer            : TTimer;
    TestMergeLines           : TStringList;
    TestMergeTimer           : TTimer;
    TestMergeAnswer          : TTimer;
    TestMergeTarget          : IwbFile;
    TestMergeNotOffered      : Boolean;
    TestMergedPatchLines     : TStringList;
    TestMergedPatchTimer     : TTimer;
    TestMergedPatchAnswer    : TTimer;
    TestMergedPatchAnswers   : Integer;
    TestMergedPatchMessages  : Integer;
    TestMergedPatchFileCount : Integer;
    TestCopyIntoLines        : TStringList;
    TestCopyIntoTimer        : TTimer;
    TestCopyIntoAnswer       : TTimer;
    TestCopyIntoTargets      : TArray<IwbFile>;
    TestCopyIntoAnswerIndex  : Integer;
    TestCopyIntoNotOffered   : string;
    TestCopyIntoNameGiven    : Boolean;
    TestCopyIntoAnswerCount  : Integer;
    TestRenumberLines        : TStringList;
    TestRenumberTimer        : TTimer;
    TestRenumberAnswer       : TTimer;
    TestRenumberTarget       : IwbFile;
    TestRenumberAnswerIndex  : Integer;
    TestRenumberStartIndex   : Integer;
    TestRenumberAnswerCount  : Integer;
    TestRenumberNotOffered   : Boolean;
    TestRenumberFallback     : Boolean;
    TestChangeFormIDLines    : TStringList;
    TestChangeFormIDTimer    : TTimer;
    TestChangeFormIDAnswer   : TTimer;
    TestChangeFormIDTarget   : IwbFile;
    TestChangeFormIDRecords  : TDynMainRecords;
    TestChangeFormIDBefore   : TArray<TwbFormID>;
    TestChangeFormIDMessages : Integer;
    TestChangeFormIDIdIndex  : Integer;
    TestChangeFormIDAnswerIndex : Integer;
    TestChangeFormIDRefIndex : Integer;
    TestChangeFormIDAnswerCount : Integer;
    TestChangeFormIDNotOffered  : Boolean;
    TestChangeFormIDFallback    : Boolean;
    TestChangeNameApplyHook     : TProc;
    TestChangeNamePlanHook      : TProc;
    TestChangeFormIDCsvAnswered : Boolean;
    TestChangeFormIDOverwriteAnswered : Boolean;
    TestChangeFormIDCancelAfterNo : Boolean;
    TestChangeFormIDOverwriteOwner : NativeUInt;
    TestChangeFormIDClosed      : Boolean;
    TestFilterAnswer         : TTimer;
    TestFilterAnswered       : string;
    TestPumpTimer            : TTimer;
    TestPumpDelivered        : Boolean;
    TestPumpEnded            : Boolean;
    TestPumpEndTick          : UInt64;
    TestPumpStartTick        : UInt64;
    TestPumpLastDialog       : HWND;
    TestPumpSeen             : string;
    TestPumpCtrlDown         : Boolean;
    TestPumpModalBase        : TCustomForm;
    TestPumpFocus            : HWND;
    TestPumpShortCut         : TAction;
    TestPumpBrowseNode       : PVirtualNode;
    TestPumpBrowseCount      : Integer;
    TestPumpClosePosted      : Boolean;
    TestPumpCloseEntered     : Boolean;
    TestPumpLastNote         : string;
    TestPumpWalkFile         : Integer;
    TestPumpWalkIndex        : Integer;
    TestPumpWalkReads        : Int64;
    TestPumpWalkChars        : Int64;
    TestPumpWalkFaults       : Int64;
    TestPumpWalkFirstFault   : string;
    TestPumpWalkStack        : TArray<IwbContainer>;
    TestPumpWalkPos          : TArray<Integer>;
    TestViewModalAnswer      : TTimer;
    TestViewModalGeneration : Cardinal;
    TestViewModalSeen        : string;
    TestViewModalMemo        : string;
    TestViewModalPages       : Boolean;
    TestViewOptionsFlip      : string;
    TestViewOptionsColor     : TColor;
  end;

  TxeTestSwitches = record
    Conflicts             : Boolean;
    ConflictsFile         : string;
    ConflictsCompareTo    : string;
    ConflictsFieldsFile   : string;
    ConflictsModGroups    : Boolean;
    NavCopy               : Boolean;
    NavCopyFile           : string;
    NavCopyEach           : Boolean;
    NavCopyTwo            : Boolean;
    NavCopySave           : Boolean;
    NavCopyDisk           : Boolean;
    NavCopyNoTouch        : Boolean;
    NavCopyEsm            : Boolean;
    NavCopyInject         : Boolean;
    NavCopyStart          : string;
    NavCopyMaster         : string;
    NavCopyPlugin         : string;
    NavCopyCount          : Integer;
    NavCopyNew            : Boolean;
    NavCopySignature      : string;
    ViewText              : Boolean;
    ViewTextFile          : string;
    ViewTextRecord        : string;
    WhatsNew              : Boolean;
    WhatsNewDir           : string;
    WhatsNewStyles        : string;
    Memos                 : Boolean;
    MemosDir              : string;
    StateManifest         : string;
    FileLists             : string;
    ToolModeAuto          : Boolean;
    ToolModeFault         : Boolean;
    LoaderHold            : Boolean;
    ScalePPI              : Integer;
    ViewTree              : Boolean;
    ViewTreeFile          : string;
    ViewTreeList          : string;
    ViewTreeHide          : string;
    ViewTreeStyle         : string;
    ViewTreeHideNoConflict: Boolean;
    ViewTreeLoading       : Boolean;
    ViewTreeReset         : Boolean;
    ViewTreeFocus         : Integer;
    ViewTreeFloor         : Boolean;
    ViewTreeTranslate     : Boolean;
    ViewTreeTime          : Integer;
    ViewTreeHeader        : Boolean;
    ViewTreeModal         : Boolean;
    ViewTreeProtected     : Boolean;
    ViewTreeMasters       : string;
    ViewTreeGesture       : string;
    ViewTreeHeaderDrop    : Boolean;
    ViewTreeHeaderRemove  : Boolean;
    ViewTreeRefByRemove   : Boolean;
    ViewTreeApplyFixups   : Boolean;
    ViewTreeNavVWD        : Boolean;
    ViewTreeTranslateRoutes: Boolean;
    ViewTreeCompareTo     : string;
    ViewTreeWalk          : Boolean;
    ViewTreeIdle          : Boolean;
    ViewTreeRemove        : Boolean;
    ViewTreePopup         : Boolean;
    Options               : Boolean;
    OptionsNav            : string;
    OptionsPath           : string;
    OptionsClose          : Boolean;
    OptionsFile           : string;
    CopyIntoGap           : Boolean;
    CopyIntoGapFile       : string;
    CopyIntoGapRecord     : string;
    CopyIntoGapSource     : string;
    CopyIntoGapOp         : string;
    NewFile               : Boolean;
    NewFileFile           : string;
    NewFileCompareTo      : string;
    NewFileModule         : string;
    NewFileTemplate       : Boolean;
    GameLink              : Boolean;
    GameLinkFile          : string;
    GameLinkModule        : string;
    GameLinkRefusedClose  : Boolean;
    GameLinkNoClose       : Boolean;
    GameLinkCancel        : Boolean;
    GameLinkLocked        : string;
    GameLinkPluggy        : string;
    GameLinkMyGames       : string;
    CheckMenus            : Boolean;
    CheckMenusFile        : string;
    CheckMenusModule      : string;
    CheckMenusRecord      : string;
    CheckMenusKeywords    : string;
    CheckMenusPick        : Boolean;
    CheckMenusPickCost    : string;
    CheckMenusView        : Boolean;
    CheckMenusNavAdd      : Boolean;
    CheckMenusClosePage   : string;
    CheckMenusCloseRoute  : string;
    FormIDSearch          : Boolean;
    FormIDSearchFile      : string;
    FormIDSearchModule    : string;
    SplitTreeLOD          : Boolean;
    SplitTreeLODFile      : string;
    SplitTreeLODWorld     : string;
    SplitTreeLODLight     : Integer;
    DropMaster            : Boolean;
    DropMasterFile        : string;
    DropMasterSpec        : string;
    DeltaPatch            : Boolean;
    DeltaPatchFile        : string;
    DeltaPatchMaster      : string;
    DeltaPatchNewer       : string;
    DeltaPatchName        : string;
    DeltaPatchHide        : string;
    DeltaPatchHideRecord  : string;
    DeltaPatchCancel      : Boolean;
    DeltaPatchSave        : string;
    DeltaPatchCompareTo   : string;
    DeltaPatchSecond      : string;
    DeltaPatchClose       : Boolean;
    DeltaPatchMenus       : Boolean;
    DeltaPatchClicks      : string;
    EndSession            : Boolean;
    EndSessionFile        : string;
    EndSessionSave        : string;
    EndSessionUnsaved     : string;
    EndSessionAnswer      : string;
    EndSessionLoad        : string;
    EndSessionClose       : Boolean;
    EndSessionDuringLoad  : Boolean;
    EndSessionLoadTerminated : Boolean;
    EndSessionRefused     : Boolean;
    Save                  : Boolean;
    SaveFile              : string;
    SavePlan              : string;
    Flow                  : Boolean;
    FlowFile              : string;
    FlowPlan              : string;
    FlowStopLoadAt        : string;
    Merge                 : Boolean;
    MergeFile             : string;
    MergeSource           : string;
    MergeTarget           : string;
    MergeOut              : string;
    MergedPatch           : Boolean;
    MergedPatchFile       : string;
    MergedPatchName       : string;
    MergedPatchOut        : string;
    MergedPatchAnswer     : string;
    CopyInto              : Boolean;
    CopyIntoFile          : string;
    CopyIntoMode          : string;
    CopyIntoSource        : string;
    CopyIntoRecords       : string;
    CopyIntoTargets       : string;
    CopyIntoTemplate      : string;
    CopyIntoEditorID      : string;
    CopyIntoAffixes       : string;
    CopyIntoAnswers       : string;
    CopyIntoOut           : string;
    Renumber              : Boolean;
    RenumberFile          : string;
    RenumberOp            : string;
    RenumberSource        : string;
    RenumberTarget        : string;
    RenumberStarts        : string;
    RenumberAnswers       : string;
    RenumberOut           : string;
    RenumberCompareTo     : string;
    RenumberFilter        : Boolean;
    ChangeFormID          : Boolean;
    ChangeFormIDFile      : string;
    ChangeFormIDRecords   : string;
    ChangeFormIDShift     : Boolean;
    KeepEditWarn          : Boolean;
    ChangeFormIDTwice     : Boolean;
    ChangeFormIDTarget    : string;
    ChangeFormIDIds       : string;
    ChangeFormIDAnswers   : string;
    ChangeFormIDRefs      : string;
    ChangeFormIDOut       : string;
    ChangeFormIDCompareTo : string;
    ChangeFormIDOp        : string;
    ChangeFormIDCsv       : string;
    ChangeFormIDOverwrite : string;
    ChangeFormIDView      : string;
    ChangeFormIDPinned    : string;
    ChangeFormIDRow       : string;
    ChangeFormIDBuild     : string;
    ChangeFormIDLoading   : Boolean;
    ChangeFormIDClick     : Boolean;
    Hide                  : Boolean;
    HideFile              : string;
    HideRecord            : string;
    HideMaster            : string;
    HideModule            : string;
    Filter                : Boolean;
    FilterFile            : string;
    FilterPreset          : string;
    FilterByValue         : string;
    FilterRemove          : string;
    FilterBaseEditorID    : string;
    FilterBaseName        : string;
    FilterHasVWDMesh      : string;
    FilterScaledActors    : Boolean;
    FilterArms            : string;
    FilterEdits           : string;
    FilterRefold          : Boolean;
    FilterSaveTo          : string;
    FilterBaseline        : Boolean;
    FilterImages          : Integer;
    Pump                  : string;
    PumpFile              : string;
    PumpAction            : string;
    PumpClient            : string;
    PumpAnswer            : string;
    PumpGenerator         : Boolean;
    PumpDirect            : Boolean;
    PumpModal             : Boolean;
    PumpDuringLoad        : string;
    PumpBeforeGenerator   : Boolean;
    PumpBeforeGeneratorHold : Integer;
    PumpHotkey            : string;
    PumpSearch            : string;
    SaveContexts          : Boolean;
    SaveContextsFile      : string;
    SaveContextsSave      : string;
    SaveContextsCompare   : string;
    SaveContextsCompareFrom : string;

    function ParsePump: Boolean;
    function ParseStateManifest: Boolean;
    function ParseToolMode: Boolean;
    function ParseFilter: Boolean;
    function ParseEdit: Boolean;
    function ParseFlow: Boolean;
    function ParseSaveContexts: Boolean;
    function Any: Boolean;
  end;

var
  xeTestSwitches: TxeTestSwitches;

implementation

uses
  Vcl.Dialogs,

  wbCommandLine,

  xeInit;

function TxeTestSwitches.ParsePump: Boolean;
var
  s: string;
begin
  Result := True;
  if wbFindCmdLineParam('testpump', Pump) then begin
    wbFindCmdLineParam('testpumpfile', PumpFile);
    wbFindCmdLineParam('testpumpaction', PumpAction);
    wbFindCmdLineParam('testpumpclient', PumpClient);
    wbFindCmdLineParam('testpumpanswer', PumpAnswer);
    PumpGenerator := FindCmdLineSwitch('testpumpgenerator');
    PumpDirect := FindCmdLineSwitch('testpumpdirect');
    PumpModal := FindCmdLineSwitch('testpumpmodal');
    wbFindCmdLineParam('testpumpduringload', PumpDuringLoad);
    PumpBeforeGenerator := wbFindCmdLineParam('testpumpbeforegenerator', s);
    if PumpBeforeGenerator then
      PumpBeforeGeneratorHold := StrToIntDef(s, -1);
    wbFindCmdLineParam('testpumphotkey', PumpHotkey);
    wbFindCmdLineParam('testpumpsearch', PumpSearch);
    if (PumpFile = '') or
       (PumpBeforeGenerator and ((PumpBeforeGeneratorHold < 0) or not (xeToolMode in [tmLODgen, tmScript]) or
         (PumpDuringLoad <> '') or PumpGenerator or PumpModal)) or
       not ((PumpAnswer = '') or SameText(PumpAnswer, 'yes') or SameText(PumpAnswer, 'no')) or
       not (SameText(Pump, 'close') or SameText(Pump, 'ctrlo') or SameText(Pump, 'xback') or
            SameText(Pump, 'pendingset') or SameText(Pump, 'tab') or SameText(Pump, 'cancelctrlo') or
            SameText(Pump, 'cancelshortcut') or SameText(Pump, 'endsession') or
            SameText(Pump, 'endsessionwait') or SameText(Pump, 'endsessioncancel') or SameText(Pump, 'endsessioncancelform') or
            SameText(Pump, 'endsessionappfirst') or SameText(Pump, 'closedeferred') or
            SameText(Pump, 'browse') or SameText(Pump, 'browseclose') or SameText(Pump, 'edidwalk') or
            SameText(Pump, 'initwalk') or SameText(Pump, 'hotkey') or SameText(Pump, 'edidsearch')) or
       not ((PumpClient = '') or SameText(PumpClient, 'enabled') or SameText(PumpClient, 'disabled')) or
       not ((PumpDuringLoad = '') or SameText(PumpDuringLoad, 'any') or SameText(PumpDuringLoad, 'refs')) or
       ((PumpDuringLoad <> '') and (SameText(Pump, 'xback') or SameText(Pump, 'pendingset'))) or
       ((SameText(Pump, 'browse') or SameText(Pump, 'browseclose') or SameText(Pump, 'edidwalk') or
         SameText(Pump, 'initwalk')) and (PumpDuringLoad = '')) or
       (SameText(Pump, 'closedeferred') and not PumpBeforeGenerator) or
       (SameText(Pump, 'endsession') and PumpBeforeGenerator) or
       (SameText(Pump, 'hotkey') <> (PumpHotkey <> '')) or
       (SameText(Pump, 'edidsearch') <> (PumpSearch <> '')) then begin
      ShowMessage('testpump requires -testpump:<close|ctrlo|xback|pendingset|tab|cancelctrlo|cancelshortcut|endsession|endsessionwait|endsessioncancel|' +
        'endsessioncancelform|endsessionappfirst|closedeferred|' +
        'browse|browseclose|edidwalk|initwalk|hotkey|edidsearch> ' +
        '-testpumpfile:<filename> [-testpumpaction:<text in the current action or caption>] [-testpumpclient:<enabled|disabled>] ' +
        '[-testpumpanswer:<yes|no>] [-testpumpgenerator] [-testpumpdirect] [-testpumpmodal] [-testpumpduringload:<any|refs>] ' +
        '[-testpumpbeforegenerator:<ms>] ' +
        '[-testpumphotkey:<script file>] [-testpumpsearch:<EditorID>]; browse, browseclose, edidwalk and initwalk only with -testpumpduringload, hotkey only with ' +
        '-testpumphotkey, edidsearch only with -testpumpsearch, ' +
        'xback and pendingset not with -testpumpduringload, endsessionwait and endsessioncancel send the query to the form and the ' +
        'application window, pump messages 1.5 s, then send WM_ENDSESSION true or false (a refusal ends the queries and sends ' +
        'WM_ENDSESSION false to every window queried, as Windows does; endsession, a query alone, not with -testpumpbeforegenerator), ' +
        'endsessioncancelform queries the form only and sends it WM_ENDSESSION false, endsessionappfirst queries the application window, ' +
        'pumps 1.5 s, then queries the form and ends, closedeferred (only with -testpumpbeforegenerator) posts WM_CLOSE and pumps ' +
        '1.5 s through DoProcessMessages, beforegenerator (the arrival held <ms> after the generator is armed) ' +
        'only in script or LODgen mode and not with -testpumpduringload, -testpumpgenerator or -testpumpmodal');
      Exit(False);
    end;
    if xeToolMode = tmLODgen then
      xeAutoLoad := True;
  end;
end;

function TxeTestSwitches.ParseStateManifest: Boolean;
begin
  Result := True;
  if wbFindCmdLineParam('teststatemanifest', StateManifest) and (StateManifest = '') then begin
    ShowMessage('teststatemanifest requires an output file, as -teststatemanifest:<filename>');
    Exit(False);
  end;
end;

function TxeTestSwitches.ParseToolMode: Boolean;
var
  s: string;
begin
  if wbFindCmdLineParam('testscaleppi', s) then begin
    ScalePPI := StrToIntDef(s, 0);
    if ScalePPI <= 0 then begin
      ShowMessage('testscaleppi requires a DPI, as -testscaleppi:<pixels per inch>');
      Exit(False);
    end;
  end;
  if wbFindCmdLineParam('testfilelists', FileLists) and (FileLists = '') then begin
    ShowMessage('testfilelists requires an output file, as -testfilelists:<filename>');
    Exit(False);
  end;
  ToolModeAuto := FindCmdLineSwitch('testtoolmodeauto');
  if ToolModeAuto then
    xeAutoLoad := True;
  ToolModeFault := FindCmdLineSwitch('testtoolmodefault');
  LoaderHold := FindCmdLineSwitch('testloaderhold');
  if wbFindCmdLineParam('testcheckmenus', CheckMenusFile) then begin
    if (CheckMenusFile = '') or not wbFindCmdLineParam('testcheckmenusmodule', CheckMenusModule) then begin
      ShowMessage('testcheckmenus requires -testcheckmenus:<filename> -testcheckmenusmodule:<module>');
      Exit(False);
    end;
    if not wbFindCmdLineParam('testcheckmenusrecord', CheckMenusRecord) then
      CheckMenusRecord := 'LEVI';
    wbFindCmdLineParam('testcheckmenuskeywords', CheckMenusKeywords);
    CheckMenusPick := FindCmdLineSwitch('testcheckmenuspick');
    wbFindCmdLineParam('testcheckmenuspickcost', CheckMenusPickCost);
    CheckMenusView := FindCmdLineSwitch('testcheckmenusview');
    CheckMenusNavAdd := FindCmdLineSwitch('testcheckmenusnavadd');
    wbFindCmdLineParam('testcheckmenusclosepage', CheckMenusClosePage);
    wbFindCmdLineParam('testcheckmenuscloseroute', CheckMenusCloseRoute);
    CheckMenus := True;
    xeAutoLoad := True;
    xeAutoExit := True;
  end;
  Result := not (xeToolMode in [tmEdit, tmView]) or ParseFilter;
end;

function TxeTestSwitches.ParseEdit: Boolean;
var
  s: string;
begin
  Result := True;
  KeepEditWarn := FindCmdLineSwitch('testkeepeditwarn');
  if wbFindCmdLineParam('testconflicts', ConflictsFile) then begin
    if ConflictsFile = '' then begin
      ShowMessage('testconflicts requires an output file, as -testconflicts:<filename>');
      Exit(False);
    end;
    Conflicts := True;
    xeAutoLoad      := True;
    wbFindCmdLineParam('comparetofile', ConflictsCompareTo);
    wbFindCmdLineParam('fieldsfile', ConflictsFieldsFile);
    ConflictsModGroups := FindCmdLineSwitch('modgroups');
  end;

  if wbFindCmdLineParam('testnavcopy', NavCopyFile) then begin
    if NavCopyFile = '' then begin
      ShowMessage('testnavcopy requires an output file, as -testnavcopy:<filename>');
      Exit(False);
    end;
    NavCopy := True;
    xeAutoLoad    := True;
    NavCopyEach := FindCmdLineSwitch('testnavcopyeach');
    NavCopyTwo := FindCmdLineSwitch('testnavcopytwo');
    NavCopySave := FindCmdLineSwitch('testnavcopysave');
    NavCopyNoTouch := FindCmdLineSwitch('testnavcopynotouch');
    NavCopyEsm := FindCmdLineSwitch('testnavcopyesm');
    NavCopyDisk := FindCmdLineSwitch('testnavcopydisk');
    NavCopyInject := FindCmdLineSwitch('testnavcopyinject');
    if NavCopySave then
      NavCopyTwo := True;
    var lValue: string;
    if wbFindCmdLineParam('testnavcopystart', lValue) and (lValue <> '') then
      NavCopyStart := lValue;
    if wbFindCmdLineParam('testnavcopymaster', lValue) and (lValue <> '') then
      NavCopyMaster := lValue;
    if wbFindCmdLineParam('testnavcopyplugin', lValue) and (lValue <> '') then
      NavCopyPlugin := lValue;
    if wbFindCmdLineParam('testnavcopycount', lValue) then
      NavCopyCount := StrToIntDef(lValue, NavCopyCount);
    NavCopyNew := FindCmdLineSwitch('testnavcopynew');
    if wbFindCmdLineParam('testnavcopysig', lValue) and (Length(lValue) = 4) then
      NavCopySignature := lValue;
  end;

  if wbFindCmdLineParam('testviewtext', ViewTextFile) then begin
    if ViewTextFile = '' then begin
      ShowMessage('testviewtext requires an output file, as -testviewtext:<filename>');
      Exit(False);
    end;
    ViewText := True;
    xeAutoLoad     := True;
    var lValue: string;
    if wbFindCmdLineParam('testviewrecord', lValue) and (lValue <> '') then
      ViewTextRecord := lValue;
  end;

  if wbFindCmdLineParam('testwhatsnew', WhatsNewDir) then begin
    if WhatsNewDir = '' then begin
      ShowMessage('testwhatsnew requires an output folder, as -testwhatsnew:<folder>');
      Exit(False);
    end;
    WhatsNew := True;
    xeAutoLoad := True;
    wbFindCmdLineParam('testwhatsnewstyles', WhatsNewStyles);
  end;

  if wbFindCmdLineParam('testmemos', MemosDir) then begin
    if MemosDir = '' then begin
      ShowMessage('testmemos requires an output folder, as -testmemos:<folder>');
      Exit(False);
    end;
    Memos := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testviewtree', ViewTreeFile) then begin
    if (ViewTreeFile = '') or not wbFindCmdLineParam('testviewrecords', ViewTreeList) or (ViewTreeList = '') then begin
      ShowMessage('testviewtree requires an output file and a record list, as -testviewtree:<filename> -testviewrecords:<filename>');
      Exit(False);
    end;
    ViewTree := True;
    xeAutoLoad     := True;
    wbFindCmdLineParam('testviewtreehide', ViewTreeHide);
    wbFindCmdLineParam('testviewtreestyle', ViewTreeStyle);
    ViewTreeHideNoConflict := FindCmdLineSwitch('testviewtreehidenoconflict');
    ViewTreeLoading := FindCmdLineSwitch('testviewtreeloading');
    ViewTreeReset := FindCmdLineSwitch('testviewtreereset');
    ViewTreeFloor := FindCmdLineSwitch('testviewtreefloor');
    ViewTreeTranslate := FindCmdLineSwitch('testviewtreetranslate');
    ViewTreeHeader := FindCmdLineSwitch('testviewtreeheader');
    ViewTreeModal := FindCmdLineSwitch('testviewtreemodal');
    ViewTreeProtected := FindCmdLineSwitch('testviewtreeprotected');
    wbFindCmdLineParam('testviewtreemasters', ViewTreeMasters);
    wbFindCmdLineParam('testviewtreegesture', ViewTreeGesture);
    if ViewTreeMasters <> '' then
      ViewTreeModal := True;
    ViewTreeHeaderDrop := FindCmdLineSwitch('testviewtreeheaderdrop');
    if ViewTreeHeaderDrop then
      ViewTreeModal := True;
    ViewTreeHeaderRemove := FindCmdLineSwitch('testviewtreeheaderremove');
    if ViewTreeHeaderRemove then
      ViewTreeModal := True;
    ViewTreeRefByRemove := FindCmdLineSwitch('testviewtreerefbyremove');
    if ViewTreeRefByRemove then
      ViewTreeModal := True;
    ViewTreeApplyFixups := FindCmdLineSwitch('testviewtreeapplyfixups');
    if ViewTreeApplyFixups then
      ViewTreeModal := True;
    ViewTreeNavVWD := FindCmdLineSwitch('testviewtreenavvwd');
    if ViewTreeNavVWD then
      ViewTreeModal := True;
    ViewTreeTranslateRoutes := FindCmdLineSwitch('testviewtreetranslateroutes');
    if ViewTreeTranslateRoutes then begin
      ViewTreeModal := True;
      ViewTreeTranslate := True;
    end;
    wbFindCmdLineParam('testviewtreecompareto', ViewTreeCompareTo);
    ViewTreeWalk := FindCmdLineSwitch('testviewtreewalk');
    ViewTreeIdle := FindCmdLineSwitch('testviewtreeidle');
    ViewTreeRemove := FindCmdLineSwitch('testviewtreeremove');
    ViewTreePopup := FindCmdLineSwitch('testviewtreepopup');
    var lFocus: string;
    if wbFindCmdLineParam('testviewtreefocus', lFocus) then
      ViewTreeFocus := StrToIntDef(lFocus, 0);
    if wbFindCmdLineParam('testviewtreetime', lFocus) then
      ViewTreeTime := StrToIntDef(lFocus, 0);
  end;

  if wbFindCmdLineParam('testoptions', OptionsFile) then begin
    if OptionsFile = '' then begin
      ShowMessage('testoptions requires an output file, as -testoptions:<filename>');
      Exit(False);
    end;
    Options := True;
    wbFindCmdLineParam('testoptionsnav', OptionsNav);
    wbFindCmdLineParam('testoptionspath', OptionsPath);
    OptionsClose := FindCmdLineSwitch('testoptionsclose');
    xeAutoLoad    := True;
  end;

  if wbFindCmdLineParam('testcopyintogap', CopyIntoGapFile) then begin
    if (CopyIntoGapFile = '') or
       not wbFindCmdLineParam('testcopyintogaprecord', CopyIntoGapRecord) or
       not wbFindCmdLineParam('testcopyintogapsource', CopyIntoGapSource) or
       not wbFindCmdLineParam('testcopyintogapop', CopyIntoGapOp) or
       not (SameText(CopyIntoGapOp, 'popup') or SameText(CopyIntoGapOp, 'dragover') or
            SameText(CopyIntoGapOp, 'drop') or SameText(CopyIntoGapOp, 'add')) then begin
      ShowMessage('testcopyintogap requires -testcopyintogap:<filename> -testcopyintogaprecord:<FormID> ' +
        '-testcopyintogapsource:<module> -testcopyintogapop:<popup|dragover|drop|add>');
      Exit(False);
    end;
    CopyIntoGap := True;
    xeAutoLoad        := True;
  end;

  if wbFindCmdLineParam('testnewfile', NewFileFile) then begin
    wbFindCmdLineParam('testnewfilecompareto', NewFileCompareTo);
    wbFindCmdLineParam('testnewfilemodule', NewFileModule);
    NewFileTemplate := FindCmdLineSwitch('testnewfiletemplate');
    if (NewFileFile = '') or ((NewFileCompareTo = '') <> (NewFileModule = '')) then begin
      ShowMessage('testnewfile requires -testnewfile:<filename> [-testnewfilecompareto:<file> -testnewfilemodule:<module>] ' +
        '[-testnewfiletemplate]');
      Exit(False);
    end;
    NewFile := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testgamelink', GameLinkFile) then begin
    if (GameLinkFile = '') or not wbFindCmdLineParam('testgamelinkmodule', GameLinkModule) then begin
      ShowMessage('testgamelink requires -testgamelink:<filename> -testgamelinkmodule:<module> ' +
        '[-testgamelinkrefusedclose [-testgamelinknoclose | -testgamelinkcancel]] [-testgamelinklocked:<once|repick|hold|range|rangehold|badutf8>] ' +
        '[-testgamelinkpluggy:<missing|stay>]');
      Exit(False);
    end;
    wbFindCmdLineParam('testgamelinklocked', GameLinkLocked);
    wbFindCmdLineParam('testgamelinkpluggy', GameLinkPluggy);
    wbFindCmdLineParam('M', GameLinkMyGames);
    GameLinkRefusedClose := FindCmdLineSwitch('testgamelinkrefusedclose');
    GameLinkNoClose := FindCmdLineSwitch('testgamelinknoclose');
    GameLinkCancel := FindCmdLineSwitch('testgamelinkcancel');
    GameLink := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testformidsearch', FormIDSearchFile) then begin
    if (FormIDSearchFile = '') or not wbFindCmdLineParam('testformidsearchmodule', FormIDSearchModule) then begin
      ShowMessage('testformidsearch requires -testformidsearch:<filename> -testformidsearchmodule:<module>');
      Exit(False);
    end;
    FormIDSearch := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testsplittreelod', SplitTreeLODFile) then begin
    if wbFindCmdLineParam('testsplittreelodlight', s) then
      SplitTreeLODLight := StrToIntDef(s, -1);
    if (SplitTreeLODFile = '') or not wbFindCmdLineParam('testsplittreelodworld', SplitTreeLODWorld) or
       (SplitTreeLODLight < 0) then begin
      ShowMessage('testsplittreelod requires -testsplittreelod:<filename> -testsplittreelodworld:<FormID of the worldspace in the ' +
        'game master> [-testsplittreelodlight:<number of light modules to create first>]');
      Exit(False);
    end;
    SplitTreeLOD := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testdropmaster', DropMasterFile) then begin
    if (DropMasterFile = '') or not wbFindCmdLineParam('testdropmasterspec', DropMasterSpec) then begin
      ShowMessage('testdropmaster requires -testdropmaster:<filename> ' +
        '-testdropmasterspec:<FormID>@<target module>,<FormID>@<source module>,<container>,<plain|modified|detach|mastersonly|unheld>');
      Exit(False);
    end;
    DropMaster := True;
    xeAutoLoad       := True;
  end;

  if wbFindCmdLineParam('testdeltapatch', DeltaPatchFile) then begin
    if (DeltaPatchFile = '') or
       not wbFindCmdLineParam('testdeltapatchmaster', DeltaPatchMaster) or
       not wbFindCmdLineParam('testdeltapatchnewer', DeltaPatchNewer) or
       not wbFindCmdLineParam('testdeltapatchname', DeltaPatchName) then begin
      ShowMessage('testdeltapatch requires -testdeltapatch:<filename> -testdeltapatchmaster:<module> ' +
        '-testdeltapatchnewer:<file> -testdeltapatchname:<name> [-testdeltapatchhide:<module>] [-testdeltapatchhiderec:<formid>] ' +
        '[-testdeltapatchcancel] [-testdeltapatchsave:<file>] [-testdeltapatchcompareto:<file>] [-testdeltapatchsecond:<file>] ' +
        '[-testdeltapatchclose] [-testdeltapatchmenus] [-testdeltapatchclicks:<role>[/<sig>/<id>]:<item>[=<answers>];...]');
      Exit(False);
    end;
    wbFindCmdLineParam('testdeltapatchhide', DeltaPatchHide);
    wbFindCmdLineParam('testdeltapatchhiderec', DeltaPatchHideRecord);
    wbFindCmdLineParam('testdeltapatchsave', DeltaPatchSave);
    wbFindCmdLineParam('testdeltapatchcompareto', DeltaPatchCompareTo);
    wbFindCmdLineParam('testdeltapatchsecond', DeltaPatchSecond);
    DeltaPatchCancel := FindCmdLineSwitch('testdeltapatchcancel');
    DeltaPatchClose := FindCmdLineSwitch('testdeltapatchclose');
    DeltaPatchMenus := FindCmdLineSwitch('testdeltapatchmenus');
    wbFindCmdLineParam('testdeltapatchclicks', DeltaPatchClicks);
    DeltaPatch := True;
    xeAutoLoad       := True;
  end;

  if wbFindCmdLineParam('testendsession', EndSessionFile) then begin
    if (EndSessionFile = '') or not wbFindCmdLineParam('testendsessionsave', EndSessionSave) then begin
      ShowMessage('testendsession requires -testendsession:<filename> -testendsessionsave:<module> [-testendsessionunsaved:<module>] ' +
        '[-testendsessionanswer:<ok|cancel>[,...]] [-testendsessionload:<file> [-testendsessionclose [-testendsessionrefused]] ' +
        '[-testendsessionloadterminated]] [-testendsessionduringload]');
      Exit(False);
    end;
    wbFindCmdLineParam('testendsessionunsaved', EndSessionUnsaved);
    wbFindCmdLineParam('testendsessionanswer', EndSessionAnswer);
    wbFindCmdLineParam('testendsessionload', EndSessionLoad);
    EndSessionClose := FindCmdLineSwitch('testendsessionclose');
    EndSessionDuringLoad := FindCmdLineSwitch('testendsessionduringload');
    EndSessionLoadTerminated := FindCmdLineSwitch('testendsessionloadterminated');
    EndSessionRefused := FindCmdLineSwitch('testendsessionrefused');
    EndSession := True;
    xeAutoLoad       := True;
  end;

  if wbFindCmdLineParam('testsave', SaveFile) then begin
    if (SaveFile = '') or not wbFindCmdLineParam('testsaveplan', SavePlan) or (SavePlan = '') then begin
      ShowMessage('testsave requires -testsave:<report file> -testsaveplan:<plan file>');
      Exit(False);
    end;
    Save := True;
    xeAutoLoad := True;
  end;

  if not ParseFlow then
    Exit(False);

  if wbFindCmdLineParam('testmerge', MergeFile) then begin
    if (MergeFile = '') or
       not wbFindCmdLineParam('testmergesource', MergeSource) or
       not wbFindCmdLineParam('testmergetarget', MergeTarget) or
       not wbFindCmdLineParam('testmergeout', MergeOut) then begin
      ShowMessage('testmerge requires -testmerge:<filename> -testmergesource:<module> -testmergetarget:<module> ' +
        '-testmergeout:<file>');
      Exit(False);
    end;
    Merge := True;
    xeAutoLoad  := True;
  end;

  if wbFindCmdLineParam('testmergedpatch', MergedPatchFile) then begin
    wbFindCmdLineParam('testmergedpatchanswer', MergedPatchAnswer);
    if (MergedPatchFile = '') or
       not wbFindCmdLineParam('testmergedpatchname', MergedPatchName) or (MergedPatchName = '') or
       not wbFindCmdLineParam('testmergedpatchout', MergedPatchOut) or (MergedPatchOut = '') or
       not ((MergedPatchAnswer = '') or SameText(MergedPatchAnswer, 'yes') or SameText(MergedPatchAnswer, 'no')) then begin
      ShowMessage('testmergedpatch requires -testmergedpatch:<filename> -testmergedpatchname:<module name without extension> ' +
        '-testmergedpatchout:<file> [-testmergedpatchanswer:<yes|no>]');
      Exit(False);
    end;
    MergedPatch := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testcopyinto', CopyIntoFile) then begin
    wbFindCmdLineParam('testcopyintotargets', CopyIntoTargets);
    wbFindCmdLineParam('testcopyintotemplate', CopyIntoTemplate);
    wbFindCmdLineParam('testcopyintoeditorid', CopyIntoEditorID);
    wbFindCmdLineParam('testcopyintoaffixes', CopyIntoAffixes);
    wbFindCmdLineParam('testcopyintoanswers', CopyIntoAnswers);
    if (CopyIntoFile = '') or
       not wbFindCmdLineParam('testcopyintomode', CopyIntoMode) or
       not (SameText(CopyIntoMode, 'override') or SameText(CopyIntoMode, 'overwrite') or SameText(CopyIntoMode, 'deep') or
            SameText(CopyIntoMode, 'deepoverwrite') or SameText(CopyIntoMode, 'new') or SameText(CopyIntoMode, 'wrapper') or
            SameText(CopyIntoMode, 'spawn')) or
       not wbFindCmdLineParam('testcopyintosource', CopyIntoSource) or
       not wbFindCmdLineParam('testcopyintorecords', CopyIntoRecords) or
       not wbFindCmdLineParam('testcopyintoout', CopyIntoOut) or (CopyIntoOut = '') or
       ((CopyIntoTargets = '') and (CopyIntoTemplate = '')) then begin
      ShowMessage('testcopyinto requires -testcopyinto:<filename> ' +
        '-testcopyintomode:<override|overwrite|deep|deepoverwrite|new|wrapper|spawn> -testcopyintosource:<module> ' +
        '-testcopyintorecords:<signature>[/<nested signature>][:<skip>[:<count>]] -testcopyintoout:<folder> and -testcopyintotargets:<module>[,<module>] ' +
        'or -testcopyintotemplate:<new file name> or both [-testcopyintoeditorid:<EditorID>] ' +
        '[-testcopyintoaffixes:<prefix to remove>|<suffix to remove>|<prefix to add>|<suffix to add>] ' +
        '[-testcopyintoanswers:<yes|no|yesall|noall|cancel>[,...]]');
      Exit(False);
    end;
    CopyInto := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testrenumber', RenumberFile) then begin
    wbFindCmdLineParam('testrenumbertarget', RenumberTarget);
    wbFindCmdLineParam('testrenumberstarts', RenumberStarts);
    wbFindCmdLineParam('testrenumberanswers', RenumberAnswers);
    wbFindCmdLineParam('testrenumbercompareto', RenumberCompareTo);
    RenumberFilter := FindCmdLineSwitch('testrenumberfilter');
    if (RenumberFile = '') or
       not wbFindCmdLineParam('testrenumberop', RenumberOp) or
       not (SameText(RenumberOp, 'renumber') or SameText(RenumberOp, 'inject') or SameText(RenumberOp, 'compact') or
         SameText(RenumberOp, 'compactmedium')) or
       not wbFindCmdLineParam('testrenumbersource', RenumberSource) or
       not wbFindCmdLineParam('testrenumberout', RenumberOut) or (RenumberOut = '') or
       (SameText(RenumberOp, 'inject') <> (RenumberTarget <> '')) then begin
      ShowMessage('testrenumber requires -testrenumber:<filename> -testrenumberop:<renumber|inject|compact|compactmedium> ' +
        '-testrenumbersource:<module> -testrenumberout:<folder>, -testrenumbertarget:<module> with inject only ' +
        '[-testrenumberstarts:<hex|cancel>[,...]] [-testrenumberanswers:<yes|no|cancel>[,...]] ' +
        '[-testrenumbercompareto:<file loaded to compare with the last module>] [-testrenumberfilter]');
      Exit(False);
    end;
    Renumber := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testchangeformid', ChangeFormIDFile) then begin
    wbFindCmdLineParam('testchangeformidtarget', ChangeFormIDTarget);
    wbFindCmdLineParam('testchangeformidids', ChangeFormIDIds);
    wbFindCmdLineParam('testchangeformidanswers', ChangeFormIDAnswers);
    wbFindCmdLineParam('testchangeformidrefs', ChangeFormIDRefs);
    wbFindCmdLineParam('testchangeformidcompareto', ChangeFormIDCompareTo);
    wbFindCmdLineParam('testchangeformidop', ChangeFormIDOp);
    wbFindCmdLineParam('testchangeformidcsv', ChangeFormIDCsv);
    wbFindCmdLineParam('testchangeformidoverwrite', ChangeFormIDOverwrite);
    wbFindCmdLineParam('testchangeformidview', ChangeFormIDView);
    wbFindCmdLineParam('testchangeformidpinned', ChangeFormIDPinned);
    wbFindCmdLineParam('testchangeformidrow', ChangeFormIDRow);
    wbFindCmdLineParam('testchangeformidbuild', ChangeFormIDBuild);
    ChangeFormIDShift := FindCmdLineSwitch('testchangeformidshift');
    ChangeFormIDTwice := FindCmdLineSwitch('testchangeformidtwice');
    ChangeFormIDLoading := FindCmdLineSwitch('testchangeformidloading');
    ChangeFormIDClick := FindCmdLineSwitch('testchangeformidclick');
    if ChangeFormIDOp = '' then
      ChangeFormIDOp := 'changeformid';
    if (ChangeFormIDFile = '') or
       not wbFindCmdLineParam('testchangeformidrecords', ChangeFormIDRecords) or (ChangeFormIDRecords = '') or
       not wbFindCmdLineParam('testchangeformidout', ChangeFormIDOut) or (ChangeFormIDOut = '') or
       not (SameText(ChangeFormIDOp, 'changeformid') or SameText(ChangeFormIDOp, 'changerefs') or
            SameText(ChangeFormIDOp, 'batchrefs') or SameText(ChangeFormIDOp, 'cleanupinjected') or
            SameText(ChangeFormIDOp, 'localize') or SameText(ChangeFormIDOp, 'locview') or
            SameText(ChangeFormIDOp, 'setvwd') or SameText(ChangeFormIDOp, 'setvwdinto') or
            SameText(ChangeFormIDOp, 'copyidle') or SameText(ChangeFormIDOp, 'copyrows') or
            SameText(ChangeFormIDOp, 'copyspawnrate') or SameText(ChangeFormIDOp, 'viewadd') or
            SameText(ChangeFormIDOp, 'createseq') or ChangeFormIDOp.StartsWith('refby', True) or
            SameText(ChangeFormIDOp, 'savemessages') or
            SameText(ChangeFormIDOp, 'changename') or SameText(ChangeFormIDOp, 'changenamef2') or
            SameText(ChangeFormIDOp, 'changenamedirect') or SameText(ChangeFormIDOp, 'changenameclosing') or
            SameText(ChangeFormIDOp, 'changenamelastnil') or SameText(ChangeFormIDOp, 'changenamenofocus') or
            SameText(ChangeFormIDOp, 'changenamelastnilmsg') or SameText(ChangeFormIDOp, 'changenamedeep') or
            SameText(ChangeFormIDOp, 'changenamepending') or SameText(ChangeFormIDOp, 'changenamependingmsg') or
            SameText(ChangeFormIDOp, 'changenamepinned') or SameText(ChangeFormIDOp, 'changenameexpand') or
            SameText(ChangeFormIDOp, 'changenamerefby') or SameText(ChangeFormIDOp, 'changenamerefbynote')) or
       ((SameText(ChangeFormIDOp, 'copyrows') or ChangeFormIDOp.StartsWith('refby', True)) and (ChangeFormIDView = '')) or
       (SameText(ChangeFormIDOp, 'viewadd') and ((ChangeFormIDTarget = '') or (ChangeFormIDRow = ''))) or
       ((SameText(ChangeFormIDOp, 'batchrefs') or SameText(ChangeFormIDOp, 'localize') or
         SameText(ChangeFormIDOp, 'copyspawnrate')) and (ChangeFormIDTarget = '')) then begin
      ShowMessage('testchangeformid requires -testchangeformid:<filename> -testchangeformidrecords:<EditorID>@<module>[,...] ' +
        '(setvwd, setvwdinto, createseq: also @<module>, the file''s node) -testchangeformidout:<folder> ' +
        '[-testchangeformidop:<changeformid|changerefs|batchrefs|cleanupinjected|localize|locview|setvwd|setvwdinto|copyidle|copyrows|' +
        'copyspawnrate|viewadd|createseq>] (copyspawnrate: Copy as Spawn Rate Override into -testchangeformidtarget, the copy''s leveled ' +
        'entries reported) (createseq: Create SEQ File on the selected files) ' +
        '(viewadd: each record shown in the View tab, the row named by -testchangeformidrow:<element name> focused in the column of ' +
        '-testchangeformidtarget:<module>, whether Add is offered, and Add clicked when it is) ' +
        '(copyrows: the records compared in the view, the source column the record -testchangeformidview names; the subrecord ' +
        'and target lists answered with the next two of -testchangeformidrefs; -testchangeformidview:nav:<EditorID>@<module> ' +
        'leaves the view to what the nav selection itself shows; -testchangeformidpinned:<EditorID>@<module>[,...] compares ' +
        'those records and pins the view before the records are selected) ' +
        '(copyidle: the idle list answered with the next of -testchangeformidrefs, listed folders joined by ;, none or cancel; the model ' +
        'prefix prompt with the next of -testchangeformidids) ' +
        '(refby<item>: the Referenced By tab of the record -testchangeformidview names, its rows that are the records selected, and ' +
        'the item clicked -- vwd, notvwd, markmodified, remove, copyinto, copyintooverwrite, deepcopyinto, deepcopyintooverwrite, ' +
        'copyasnew, disabledinto or compare) ' +
        '[-testchangeformidshift] [-testchangeformidtarget:<module|new>] (batchrefs, localize: the file focused; new: the ' +
        'picker''s first <new file> template, its name prompt answered with the next of -testchangeformidids) ' +
        '[-testchangeformidids:<hex|empty|offered|cancel>[,...]] ' +
        '[-testchangeformidanswers:<yes|no|yesall|cancel|ok|translate:<from>:<to>>[,...]] ' +
        '[-testchangeformidrefs:<all|none|cancel|<index>[;<index>...]>[,...]] [-testchangeformidcsv:<file|cancel>] [-testchangeformidoverwrite:<yes|no>] ' +
        '[-testchangeformidview:<none|<EditorID>@<module>>] (changerefs: the view left empty, or showing that record) ' +
        '[-testchangeformidbuild:<all|<module>[,...]>] (references built before the command) [-testchangeformidloading] (the command ' +
        'run while the loader is not done) [-testchangeformidclick] (the menu item clicked rather than its handler called) ' +
        '[-testchangeformidcompareto:<file loaded to compare with the last module>]');
      Exit(False);
    end;
    ChangeFormID := True;
    xeAutoLoad := True;
  end;

  if wbFindCmdLineParam('testhide', HideFile) then begin
    if (HideFile = '') or
       not wbFindCmdLineParam('testhiderecord', HideRecord) or
       not wbFindCmdLineParam('testhidemaster', HideMaster) or
       not wbFindCmdLineParam('testhidemodule', HideModule) then begin
      ShowMessage('testhide requires -testhide:<filename> -testhiderecord:<formid> -testhidemaster:<module> ' +
        '-testhidemodule:<module>');
      Exit(False);
    end;
    Hide := True;
    xeAutoLoad := True;
  end;

end;

function TxeTestSwitches.ParseFilter: Boolean;
var
  s : string;
begin
  Result := True;
  if wbFindCmdLineParam('testfilter', FilterFile) then begin
    wbFindCmdLineParam('testfilterpreset', FilterPreset);
    wbFindCmdLineParam('testfilterbyvalue', FilterByValue);
    wbFindCmdLineParam('testfilterremove', FilterRemove);
    wbFindCmdLineParam('testfilterbaseeditorid', FilterBaseEditorID);
    wbFindCmdLineParam('testfilterbasename', FilterBaseName);
    wbFindCmdLineParam('testfilterhasvwdmesh', FilterHasVWDMesh);
    FilterScaledActors := FindCmdLineSwitch('testfilterscaledactors');
    wbFindCmdLineParam('testfilterarms', FilterArms);
    wbFindCmdLineParam('testfilteredits', FilterEdits);
    FilterRefold := FindCmdLineSwitch('testfilterrefold');
    wbFindCmdLineParam('testfiltersaveto', FilterSaveTo);
    FilterBaseline := FindCmdLineSwitch('testfilterbaseline');
    if wbFindCmdLineParam('testfilterimages', s) then
      FilterImages := StrToIntDef(s, 0);
    if (FilterFile = '') or
       not ((FilterPreset = '') or SameText(FilterPreset, 'cleaning') or
            SameText(FilterPreset, 'conflicts')) or
       not ((FilterHasVWDMesh = '') or SameText(FilterHasVWDMesh, 'true') or SameText(FilterHasVWDMesh, 'false')) then begin
      ShowMessage('testfilter requires -testfilter:<filename> [-testfilterpreset:<cleaning|conflicts>] ' +
        '[-testfilterbyvalue:<text>] [-testfilterremove:<module>] [-testfilterbaseeditorid:<regex>] [-testfilterbasename:<regex>] ' +
        '[-testfilterhasvwdmesh:<true|false>] [-testfilterscaledactors] [-testfilterarms:<arm;arm;...>]');
      Exit(False);
    end;
    Filter := True;
    xeAutoLoad := True;
    xeAutoExit := True;
  end;
end;

function TxeTestSwitches.ParseFlow: Boolean;
begin
  Result := True;
  if wbFindCmdLineParam('testflow', FlowFile) then begin
    if (FlowFile = '') or not wbFindCmdLineParam('testflowplan', FlowPlan) or (FlowPlan = '') then begin
      ShowMessage('testflow requires -testflow:<report file> -testflowplan:<plan file>, and in saves mode -testflowsave:<save>');
      Exit(False);
    end;
    wbFindCmdLineParam('testflowsave', SaveContextsSave);
    wbFindCmdLineParam('testflowstopload', FlowStopLoadAt);
    Flow := True;
    xeAutoLoad := True;
  end;
end;

function TxeTestSwitches.ParseSaveContexts: Boolean;
begin
  Result := not xeSavesMode or ParseFlow;
  if not Result then
    Exit;
  if wbFindCmdLineParam('testsavecontexts', SaveContextsFile) then begin
    if (SaveContextsFile = '') or not xeSavesMode or
       not wbFindCmdLineParam('testsavecontextssave', SaveContextsSave) then begin
      ShowMessage('testsavecontexts runs in saves mode and requires -testsavecontexts:<filename> -testsavecontextssave:<save> [-testsavecontextscompare:<file> [-testsavecontextscomparefrom:<loaded file>]]');
      Exit(False);
    end;
    wbFindCmdLineParam('testsavecontextscompare', SaveContextsCompare);
    wbFindCmdLineParam('testsavecontextscomparefrom', SaveContextsCompareFrom);
    SaveContexts := True;
    xeAutoLoad := True;
    xeAutoExit := True;
    if wbFindCmdLineParam('testviewtree', ViewTreeFile) then begin
      if (ViewTreeFile = '') or not wbFindCmdLineParam('testviewrecords', ViewTreeList) or (ViewTreeList = '') then begin
        ShowMessage('testviewtree requires an output file and a record list, as -testviewtree:<filename> -testviewrecords:<filename>');
        Exit(False);
      end;
      ViewTree := True;
    end;
    if wbFindCmdLineParam('testviewtext', ViewTextFile) then begin
      if ViewTextFile = '' then begin
        ShowMessage('testviewtext requires an output file, as -testviewtext:<filename>');
        Exit(False);
      end;
      ViewText := True;
      var lValue: string;
      if wbFindCmdLineParam('testviewrecord', lValue) and (lValue <> '') then
        ViewTextRecord := lValue;
    end;
  end;
end;

function TxeTestSwitches.Any: Boolean;
begin
  Result := Conflicts or NavCopy or ViewText or WhatsNew or Memos or ViewTree or Options or CopyIntoGap or NewFile or GameLink or CheckMenus or FormIDSearch or SplitTreeLOD or DropMaster or DeltaPatch or Merge or MergedPatch or CopyInto or
    Renumber or ChangeFormID or Hide or Filter or SaveContexts or EndSession or Save or Flow or (Pump <> '') or (StateManifest <> '');
end;

initialization
  xeTestSwitches.NavCopyStart := '000001';
  xeTestSwitches.NavCopyMaster := 'NavCopyA.esp';
  xeTestSwitches.NavCopyPlugin := 'NavCopyB.esp';
  xeTestSwitches.NavCopyCount := 12;
  xeTestSwitches.NavCopySignature := 'QUST';
  xeTestSwitches.ViewTextRecord := '00000007';
end.
