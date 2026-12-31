{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeTestControlPoints;

{$I xeDefines.inc}

interface

uses
  VirtualTrees.BaseTree,
  VirtualTrees.Types,
  System.Actions,
  System.Generics.Collections,
  System.Generics.Defaults,
  System.IniFiles,
  System.SysUtils,
  System.Classes,

  Vcl.ActnList,
  Vcl.Buttons,
  Vcl.CheckLst,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,

  FileContainer,

  JvBalloonHint,
  JvComponentBase,

  SynMemo,

  VirtualTrees,
  VirtualEditTree,

  Winapi.ActiveX,
  Winapi.Messages,
  Winapi.Windows,

  wbDataFormat,
  wbHash,
  wbInterface,
  wbConflict,
  wbRecordFilter,
  wbLoadOrder,
  wbModGroups,

  xeScriptHost,
  xeTestHost,
  xeMainForm;

type
  TxeTestFormHelper = class helper for TfrmMain
  public
    procedure TestChangeNameOutcomeKey(Sender: TObject);
    procedure TestFilterAnswerTimer(Sender: TObject);
    procedure TestViewModalAnswerTimer(Sender: TObject);
    procedure TestPumpStart;
    procedure TestPumpEndSessionWait(const aMode: string);
    procedure TestPumpCloseDeferred;
    procedure TestPumpBrowseStep;
    procedure TestPumpEdidWalkStep;
    procedure TestPumpInitWalkStep;
    function TestPumpRefDigest: string;
    function TestPumpInside: Boolean;
    procedure TestPumpNote(const aText: string; aDropRepeat: Boolean = False);
    procedure TestPumpSetCtrl(aDown: Boolean);
    procedure TestPumpTimerTimer(Sender: TObject);
    procedure TestPumpShortCutExecute(Sender: TObject);
    procedure TestMergeRunTimer(Sender: TObject);
    procedure TestMergeAnswerTimer(Sender: TObject);
    procedure TestMergeWrite;
    procedure TestMergedPatchRunTimer(Sender: TObject);
    procedure TestMergedPatchAnswerTimer(Sender: TObject);
    procedure TestMergedPatchReportTimer(Sender: TObject);
    procedure TestMergedPatchWrite;
    procedure TestCopyIntoRunTimer(Sender: TObject);
    procedure TestCopyIntoAnswerTimer(Sender: TObject);
    procedure TestCopyIntoWrite;
    procedure TestRenumberRunTimer(Sender: TObject);
    procedure TestRenumberAnswerTimer(Sender: TObject);
    procedure TestRenumberWrite;
    procedure TestChangeFormIDRunTimer(Sender: TObject);
    procedure TestChangeFormIDAnswerTimer(Sender: TObject);
    procedure TestChangeFormIDReportTimer(Sender: TObject);
    procedure TestChangeFormIDAfter(aLines: TStrings);
    procedure TestChangeFormIDNodes(aLines: TStrings);
    procedure TestChangeFormIDLocView(aLines: TStrings);
    procedure TestChangeFormIDViewAdd(aLines: TStrings);
    function TestRefByMenuItem: TMenuItem;
    procedure TestRefByShow(aLines: TStrings);
    procedure TestRefByRows(aLines: TStrings; const aWhen: string);
    procedure TestChangeFormIDSave;
    procedure TestChangeFormIDWrite;
    procedure TestChangeFormIDOnClose;
    procedure TestLoaderHoldAfterDone;
    procedure TestLoaderHoldRelease;
    procedure TestDeltaPatchStates(const aWhen: string);
    procedure TestDeltaPatchMenus;
    procedure TestDeltaPatchWrite(aShutdown: Boolean = True);
    procedure TestDeltaPatchClose;
    procedure TestDeltaPatchLoad(const aMaster: IwbFile);
    procedure TestDeltaPatchCancelTimer(Sender: TObject);
    procedure TestDeltaPatchSecondTimer(Sender: TObject);
    function TestDeltaPatchRoleFile(const aRole: string): IwbFile;
    procedure TestDeltaPatchClickStart;
    procedure TestDeltaPatchClickRun(Sender: TObject);
    procedure TestDeltaPatchClickOne(const aSpec: string);
    procedure TestDeltaPatchClickOutcome;
    procedure TestDeltaPatchClickAnswerTimer(Sender: TObject);
    procedure TestDeltaPatchClickException(Sender: TObject; E: Exception);
    procedure TestHideRunTimer(Sender: TObject);
    procedure TestOptionsRunTimer(Sender: TObject);
    procedure TestOptionsAnswerTimer(Sender: TObject);
    procedure TestOptionsCloseTimerTimer(Sender: TObject);
    procedure TestCopyIntoGapRunTimer(Sender: TObject);
    procedure TestDropMasterRunTimer(Sender: TObject);
    procedure TestDropMasterAnswerTimer(Sender: TObject);
    function TestNavCopyLastPhase: Integer;
    procedure TestNavCopyPhaseTimer(Sender: TObject);
    procedure TestNavCopyAnswerTimer(Sender: TObject);
    procedure TestNavCopyBuild;
    procedure TestNavCopyLocateOnDisk;
    procedure TestNavCopyShowPairs;
    procedure TestNavCopyInject;
    procedure TestNavCopyCacheReport(const aWhen: string);
    procedure TestNavCopyCopy;
    procedure TestNavCopyVerify;
    procedure TestNavCopyPaintAll;
    procedure TestNavCopyCollect(const aPhase: string; aWithTruth: Boolean);
    procedure TestNavCopyFields(const aRecord: IwbMainRecord);
    procedure TestNavCopyWrite;
    procedure DoTestConflictsDump;
    procedure DoTestNavCopy;
    procedure DoTestViewText;
    procedure DoTestWhatsNew;
    procedure DoTestMemos;
    procedure DoTestViewTree;
    procedure DoTestOptions;
    procedure DoTestCopyIntoGap;
    procedure DoTestNewFile;
    procedure DoTestNewFileReport(const aFailure: string = '');
    procedure DoTestGameLink;
    procedure TestGameLinkPointAt(const aRecord: IwbMainRecord);
    procedure TestGameLinkRunTimer(Sender: TObject);
    procedure TestGameLinkAnswerTimer(Sender: TObject);
    procedure TestGameLinkWrite(const aBody: string);
    function TestGameLinkLockedRange: Boolean;
    function TestGameLinkLockedHold: Boolean;
    procedure TestGameLinkReleaseLock;
    function TestGameLinkPluggyFile(const aView: string): string;
    function TestGameLinkPluggyWorld(const aRecord: IwbMainRecord): string;
    procedure TestGameLinkWriteFile(const aFileName, aText: string);
    procedure DoTestCheckMenus;
    procedure TestCheckMenusRunTimer(Sender: TObject);
    procedure TestCheckMenusAnswerTimer(Sender: TObject);
    procedure TestCheckMenusNavAdd;
    procedure TestCheckMenusWrite;
    procedure TestCheckMenusException(Sender: TObject; E: Exception);
    procedure TestCheckMenusExpectedException(Sender: TObject; E: Exception);
    procedure TestCheckMenusCloseEntered;
    procedure TestCloseRouteShow;
    procedure TestCloseRouteFault(const aRoute: string);
    procedure TestCloseRouteModal(aOwner: HWND);
    procedure TestCloseRouteReenter;
    procedure TestCheckMenusPickNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; NewText: string);
    procedure TestCheckMenusPick;
    procedure TestCheckMenusPickControls;
    procedure TestCheckMenusPickCostRun;
    function TestCheckMenusViewStep: Boolean;
    function TestPickOpen(const aElement: IwbElement; aEdit: Boolean = True): TObject;
    function TestPickList(aLink: TObject): TArray<string>;
    function TestPickShown(aLink: TObject): string;
    procedure TestPickKey(aKey: Word);
    procedure TestPickChars(const aText: string);
    procedure TestPickPump;
    procedure DoTestFormIDSearch;
    procedure TestFormIDSearchRunTimer(Sender: TObject);
    procedure TestFormIDSearchWrite(const aBody: string);
    procedure DoTestSplitTreeLOD;
    procedure DoTestDropMaster;
    procedure DoTestDeltaPatchStart;
    procedure DoTestDeltaPatchReport;
    procedure DoTestMerge;
    procedure DoTestMergedPatch;
    procedure DoTestCopyInto;
    procedure DoTestRenumber;
    procedure DoTestChangeFormID;
    procedure DoTestHide;
    procedure DoTestFilter;
    procedure DoTestFilterArms;
    procedure TestFilterImages(aLines: TStrings);
    procedure TestFilterEdits(aLines: TStrings);
    procedure TestFilterRemove(aLines: TStrings);
    procedure TestFilterRefold(aLines: TStrings);
    procedure DoTestSaveContextsCompare;
    procedure DoTestEndSession;
    procedure TestEndSessionBegin;
    procedure TestEndSessionStartTimer;
    procedure TestEndSessionDuringLoad;
    procedure TestEndSessionRunTimer(Sender: TObject);
    procedure TestEndSessionStartAnswer;
    procedure TestEndSessionAnswerTimer(Sender: TObject);
    procedure TestEndSessionRefusedTimer(Sender: TObject);
    procedure TestEndSessionLoad(const aMaster: IwbFile);
    procedure TestEndSessionAdd(const aLine: string);
    procedure TestEndSessionWrite;
    procedure TestEndSessionLoaderDone;
    procedure TestEndSessionStage(const aStage: string);
    procedure TestSaveStart;
    procedure TestSaveLoaded;
    procedure TestSaveStepTimer(Sender: TObject);
    procedure TestSaveAnswerTimer(Sender: TObject);
    procedure TestSaveStep(const aStep: TArray<string>);
    procedure TestSaveViewEdit(const aRecord: IwbMainRecord; const aField, aText: string);
    procedure TestSaveGesture(const aGesture: string);
    procedure TestSaveChoose(const aStep: TArray<string>);
    procedure TestSaveEndSession;
    procedure TestSaveMisplace(const aModule: string);
    procedure TestSaveRestore;
    procedure TestSaveAnswerFiles(aForm: TCustomForm);
    procedure TestSaveCaller(const aCaller: string);
    procedure TestSaveArrival(const aWhat: string);
    procedure TestSaveEnter(aSilent, aShowMessageIfNothing: Boolean);
    procedure TestSaveListed(aList: TCheckListBox; aBackup: Boolean);
    procedure TestSaveWritten(const aName: string; const aWrite: TwbSaveWrite);
    procedure TestSaveCommitFailed;
    procedure TestSaveCommitted(const aName: string; const aWrite: TwbSaveWrite);
    procedure TestSaveRaised(aError: Exception);
    procedure TestSaveLeave(aResult: TwbSaveResult);
    procedure TestWriteStateManifest(const aTarget: IwbFile);
    procedure TestWriteStateManifestEnd;
    procedure TestWriteFileLists;
  end;

procedure TestSaveContextsReport(const aStage: string);
procedure TestSaveAfterRename(aAnyError: Boolean);

implementation

uses
  JvRichEdit,
  Winapi.RichEdit,

  StateManifest,
  StateManifestValues,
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
  Vcl.Imaging.pngimage,
  Vcl.Styles,
  Vcl.Styles.Utils.SystemMenu,
  Vcl.Themes,

  Winapi.CommCtrl,
  Winapi.CommDlg,
  Winapi.Dlgs,
  Winapi.ShellAPI,
  Winapi.WinInet,

{$IFNDEF LiteVersion}
  cxCheckComboBox,
  cxDropDownEdit,
  cxTextEdit,
  cxVTEditors,
{$ENDIF}

  DDetours,

  ImagingTypes,

  JsonDataObjects,

  SynEditTypes,

  VirtualTrees.EditLink,
  VTEditors,

  wbBetterStringList,
  wbBSA,
  wbDataFormatWwise,
  wbHardcoded,
  wbHelpers,
  wbImplementation,
  wbLOD,
  wbMemoryManager,
  wbSort,

  xeDeveloperMessageForm,
  xeEditWarningForm,
  xeFilterOptionsForm,
  xeFileSelectForm,
  xeInit,
  xeNavFrame,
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
  xeTipForm,
  xeViewElementsForm,
  xeWorldspaceCellDetailsForm;

var
  xeChangeNameTerminateArmed  : Boolean;
  xeChangeNameRaiseArmed      : Boolean;
  xeChangeNameRaiseEmptyArmed : Boolean;
  xeChangeNameCloseArmed      : Boolean;
  xeChangeNameCloseRaiseArmed : Boolean;
  xeChangeNameProgCloseArmed  : Boolean;
  xeChangeNameCloseTailAt     : Integer;
  xeChangeNameCloseTailSeen   : Integer;
  xeChangeNameProgCloseAt     : Integer;
  xeChangeNameProgCloseSeen   : Integer;
  xeChangeNameCloseTo         : HWND;
  xeChangeNameCloseForm       : TForm;
  xeChangeNameTerminatedAt    : string;
  xeChangeNameSavedProgress   : TwbProgressCallback;
  xeChangeNameStampLines      : TStrings;
  xeChangeNameStampBase       : Int64;
  xeChangeNameKeyTo           : HWND;
  xeChangeNameRefsFiles       : TArray<IwbFile>;
  xeChangeNameRecloseArmed    : Boolean;
  xeChangeNameJoinArmed       : Boolean;
  xeChangeNameJoinRaised      : Integer;
  xeChangeNameJoinPrev        : TwbProgressCallback;

procedure xeChangeNameJoinRaiseProgress(const aStatus: string);
begin
  if Assigned(xeChangeNameJoinPrev) then
    xeChangeNameJoinPrev(aStatus);
  if xeChangeNameJoinArmed and (aStatus.Contains('is being overridden by record') or
     aStatus.Contains('while trying to determine master record')) then begin
    Inc(xeChangeNameJoinRaised);
    raise Exception.Create('Change NAME test: raised on the override warning');
  end;
end;

procedure xeChangeNameJoinDisarm(const aLines: TStrings);
begin
  if not xeChangeNameJoinArmed then
    Exit;
  xeChangeNameJoinArmed := False;
  _wbProgressCallback := xeChangeNameJoinPrev;
  xeChangeNameJoinPrev := nil;
  aLines.Add('joinraise' + #9 + 'taken ' + IntToStr(xeChangeNameJoinRaised));
end;

procedure xeChangeNameStamp(const aName: string);
var
  lNow, lFreq                    : Int64;
  lCreate, lExit, lKernel, lUser : TFileTime;
begin
  if not Assigned(xeChangeNameStampLines) then
    Exit;
  QueryPerformanceCounter(lNow);
  QueryPerformanceFrequency(lFreq);
  GetThreadTimes(GetCurrentThread, lCreate, lExit, lKernel, lUser);
  var lCpu := (Int64(lKernel.dwLowDateTime) or (Int64(lKernel.dwHighDateTime) shl 32)) +
    (Int64(lUser.dwLowDateTime) or (Int64(lUser.dwHighDateTime) shl 32));
  xeChangeNameStampLines.Add('tick' + #9 + aName + #9 + 'wall ' + IntToStr((lNow - xeChangeNameStampBase) * 1000 div lFreq) + #9 +
    'cpu ' + IntToStr(lCpu div 10000));
end;

procedure xeChangeNameTerminateProgress(const aStatus: string);
begin
  if xeChangeNameTerminateArmed and aStatus.StartsWith('Building reference information for') then begin
    xeChangeNameTerminateArmed := False;
    xeChangeNameTerminatedAt := aStatus;
    wbForceTerminate := True;
  end;
  if xeChangeNameRaiseArmed and aStatus.StartsWith('Building reference information for') then begin
    xeChangeNameRaiseArmed := False;
    xeChangeNameTerminatedAt := aStatus;
    raise Exception.Create('Change NAME test: an injected build failure');
  end;
  if xeChangeNameRaiseEmptyArmed and aStatus.StartsWith('Building reference information for') then begin
    xeChangeNameRaiseEmptyArmed := False;
    xeChangeNameTerminatedAt := aStatus;
    raise Exception.Create('');
  end;
  if xeChangeNameCloseArmed and aStatus.StartsWith('Building reference information for') then begin
    xeChangeNameCloseArmed := False;
    xeChangeNameTerminatedAt := aStatus;
    PostMessage(xeChangeNameCloseTo, WM_CLOSE, 0, 0);
  end;
  if xeChangeNameCloseRaiseArmed and aStatus.StartsWith('Building reference information for') then begin
    xeChangeNameCloseRaiseArmed := False;
    xeChangeNameTerminatedAt := aStatus;
    PostMessage(xeChangeNameCloseTo, WM_CLOSE, 0, 0);
    raise Exception.Create('Change NAME test: an injected build failure after a close');
  end;
  if xeChangeNameProgCloseArmed and aStatus.StartsWith('Building reference information for') then begin
    xeChangeNameProgCloseArmed := False;
    xeChangeNameTerminatedAt := aStatus;
    var lCloseForm := xeChangeNameCloseForm;
    TThread.ForceQueue(nil, procedure begin lCloseForm.Close; end);
    DoProcessMessages;
  end;
  if (xeChangeNameProgCloseAt > 0) and aStatus.StartsWith('Building reference information for') then begin
    Inc(xeChangeNameProgCloseSeen);
    if xeChangeNameProgCloseSeen = xeChangeNameProgCloseAt then begin
      xeChangeNameProgCloseAt := 0;
      xeChangeNameTerminatedAt := aStatus;
      var lCloseForm2 := xeChangeNameCloseForm;
      TThread.ForceQueue(nil, procedure begin lCloseForm2.Close; end);
      DoProcessMessages;
    end;
  end;
  if (xeChangeNameCloseTailAt > 0) and aStatus.StartsWith('Building reference information for') then begin
    Inc(xeChangeNameCloseTailSeen);
    if xeChangeNameCloseTailSeen = xeChangeNameCloseTailAt then begin
      xeChangeNameCloseTailAt := 0;
      xeChangeNameTerminatedAt := aStatus;
      PostMessage(xeChangeNameCloseTo, WM_CLOSE, 0, 0);
    end;
  end;
  if Assigned(xeChangeNameSavedProgress) then
    xeChangeNameSavedProgress(aStatus);
end;

var
  _TestSaveContextsFiles    : TArray<IwbFile>;
  _TestSaveContextsContexts : TArray<Pointer>;

procedure TestSaveContextsReport(const aStage: string);

  function FileLabel(const aFile: IwbFile): string;
  begin
    if not Assigned(aFile) then
      Exit('nil');
    for var lIdx := Low(_TestSaveContextsFiles) to High(_TestSaveContextsFiles) do
      if _TestSaveContextsFiles[lIdx].Equals(aFile) then
        Exit(Chr(Ord('A') + lIdx));
    Result := aFile.FileName;
  end;

  function ContextLabel(aSaveContext: TwbSaveContext): string;
  begin
    if not Assigned(aSaveContext) then
      Exit('nil');
    var lIdx := High(_TestSaveContextsContexts);
    while (lIdx >= 0) and (_TestSaveContextsContexts[lIdx] <> Pointer(aSaveContext)) do
      Dec(lIdx);
    if lIdx < 0 then begin
      _TestSaveContextsContexts := _TestSaveContextsContexts + [Pointer(aSaveContext)];
      lIdx := High(_TestSaveContextsContexts);
    end;
    Result := 'SC' + IntToStr(Succ(lIdx));
  end;

  function ModuleText(const aFile: IwbFile): string;
  begin
    if Assigned(aFile.ModuleInfo) then
      Result := 'assigned ' + PwbModuleInfo(aFile.ModuleInfo).miOriginalName
    else
      Result := 'nil';
  end;

  function MastersText(const aFile: IwbFile): string;
  begin
    Result := '';
    for var lIdx := 0 to Pred(aFile.MasterCount[False]) do
      Result := Result + ' ' + FileLabel(aFile.Masters[lIdx, False]);
  end;

begin
  var lGameExeName := xeContext.GameDefObj.GameExeName;
  var lLines := TStringList.Create;
  try
    lLines.Add('[' + aStage + ']');
    if (aStage = 'LOAD-DONE') or (aStage = 'LOAD-ERROR') then begin
      _TestSaveContextsFiles := nil;
      for var lCompareLoad := False to True do
        for var lFile in frmMain.Files do
          if not wbIsModule(lFile.FileName, lGameExeName) and ((fsIsCompareLoad in lFile.FileStates) = lCompareLoad) then
            _TestSaveContextsFiles := _TestSaveContextsFiles + [lFile];
    end;
    lLines.Add('contextFiles=' + IntToStr(Length(xeContext.Files)));
    for var lFile in xeContext.Files do
      lLines.Add('  ' + FileLabel(lFile));
    for var lFile in _TestSaveContextsFiles do begin
      lLines.Add(Format('save %s: file=%s compareLoad=%s saveContext=%s module=%s', [FileLabel(lFile), lFile.FileName,
        BoolToStr(fsIsCompareLoad in lFile.FileStates, True), ContextLabel(lFile.SaveContextObj), ModuleText(lFile)]));
      if aStage <> 'AFTER-FORCECLOSEDFILES' then begin
        lLines.Add(Format('save %s masters:%s', [FileLabel(lFile), MastersText(lFile)]));
        var lWhat: string;
        lLines.Add(Format('save %s: notPlugin=%s editable=%s canBeSaved=%s records=%d', [FileLabel(lFile),
          BoolToStr(lFile.IsNotPlugin, True), BoolToStr(lFile.IsEditable, True), BoolToStr(lFile.CanBeSaved(lWhat), True),
          lFile.RecordCount]));
        if (aStage = 'LOAD-DONE') and lFile.IsNotPlugin and not Assigned(lFile.SaveContextObj) then begin
          var lCell: string := '-';
          var lRef: string := '-';
          for var lRecIdx := 0 to Pred(lFile.RecordCount) do begin
            var lRecord := lFile.Records[lRecIdx];
            if lRecord.IsMaster then
              Continue;
            if (lCell = '-') and (lRecord.Signature = 'CELL') and Assigned(lRecord.ElementByName['Fog of War']) then
              lCell := lRecord.LoadOrderFormID.ToString;
            if (lRef = '-') and (lRecord.Signature = 'REFR') and
               not SameText(lRecord.ElementEditValues['NAME'], lRecord.MasterOrSelf.ElementEditValues['NAME']) then
              lRef := lRecord.LoadOrderFormID.ToString;
          end;
          lLines.Add(Format('save %s: a changed cell with fog of war %s, an overriding reference storing another base name %s',
            [FileLabel(lFile), lCell, lRef]));
        end;
      end;
    end;
    if (aStage = 'LOAD-DONE') and (Length(_TestSaveContextsFiles) = 2) then begin
      var lA := _TestSaveContextsFiles[0];
      var lB := _TestSaveContextsFiles[1];
      lLines.Add('A and B share a save context=' + BoolToStr(lA.SaveContextObj = lB.SaveContextObj, True));
      lLines.Add('B compare master is A=' + BoolToStr((lB.MasterCount[False] > 0) and
        lB.Masters[Pred(lB.MasterCount[False]), False].Equals(lA), True));
      lLines.Add('B compareToFile=' + FileLabel(lB.CompareToFile));
    end;
    if aStage = 'AFTER-FORCECLOSEDFILES' then begin
      lLines.Add('exit reached');
      _TestSaveContextsFiles := nil;
    end;
    TFile.AppendAllText(xeTestSwitches.SaveContextsFile, lLines.Text);
  finally
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.DoTestSaveContextsCompare;
begin
  for var lIdx := High(Files) downto Low(Files) do
    if ((xeTestSwitches.SaveContextsCompareFrom = '') and not wbIsModule(Files[lIdx].FileName, xeContext.GameDefObj.GameExeName)) or
       SameText(Files[lIdx].FileName, xeTestSwitches.SaveContextsCompareFrom) then begin
      DoCompareTo(Files[lIdx], xeTestSwitches.SaveContextsCompare);
      if xeContext.LoaderDone then begin
        TestSaveContextsReport('COMPARE-REFUSED');
        tmrShutdown.Enabled := True;
      end;
      Exit;
    end;
  TestSaveContextsReport('NO-SAVE-LOADED');
  CheckResult := 255;
  tmrShutdown.Enabled := True;
end;

function xeCompareTestConflictRows(List: TStringList; Index1, Index2: Integer): Integer;
begin
  Result := CompareStr(List[Index1], List[Index2]);
end;

procedure TxeTestFormHelper.DoTestConflictsDump;
const
  cTab = #9;
var
  lHeader, lData : TStringList;
  lFile          : IwbFile;
  lCompareTo     : IwbFile;
  lRec           : IwbMainRecord;
  lCA            : TConflictAll;
  lCT            : TConflictThis;
  i, j           : Integer;
  lTmpFile       : string;
  lEditorID      : string;
  lFields        : TStreamWriter;
  lFieldsTmp     : string;
  lFieldRows     : Integer;
  lChain         : TDynViewNodeDatas;
  lChainKey      : string;
  lOnField       : TFieldConflictProc;
begin
  try
    lHeader := TStringList.Create;
    try
      lData := TStringList.Create;
      try
        lHeader.Add('# xEdit conflict status dump');
        lHeader.Add('# ' + xeApplicationTitle);
        lHeader.Add('#');
        lHeader.Add('# Columns, tab separated:');
        lHeader.Add('#   load order / file / signature / load order FormID / local FormID /');
        lHeader.Add('#   EditorID / ConflictAll / ConflictThis');
        lHeader.Add('#   EditorID escapes backslash, tab, CR and LF as \\ \t \r \n');
        lHeader.Add('#');
        lHeader.Add('# ConflictAll is the aggregate over the whole override chain and ConflictThis');
        lHeader.Add('# belongs to this record alone. Neither reaches individual fields: the child');
        lHeader.Add('# walk keeps maxima, so a field can move while both of these stand still.');
        lHeader.Add('# An unchanged dump is evidence that nothing moved, not proof of it.');
        lHeader.Add('#');
        lHeader.Add('# Inputs that change what gets computed. A comparison is only meaningful');
        lHeader.Add('# between runs whose values here agree. manifestVersion says which set');
        lHeader.Add('# of inputs this dump was required to record; a reader compares a dump');
        lHeader.Add('# against its own version rather than against the current one.');
        lHeader.Add('#   manifestVersion      = 2');
        lHeader.Add('#   ModGroupsEnabled     = ' + BoolToStr(FrontNav.ConflictView.ModGroupsEnabled, True));
        lHeader.Add('#   OnlyShowMasterAndLeafs = ' + BoolToStr(FrontNav.ConflictView.OnlyMasterAndLeafs, True));
        lHeader.Add('#   wbAlignArrayElements = ' + BoolToStr(FrontNav.ConflictView.AlignArrayElements, True));
        lHeader.Add('#   wbAlignArrayLimit    = ' + IntToStr(FrontNav.ConflictView.AlignArrayLimit));
        lHeader.Add('#   wbBuildRefs          = ' + BoolToStr(xeContext.Settings.BuildRefs, True));
        lHeader.Add('#   wbCompareRawData     = ' + BoolToStr(xeContext.Settings.CompareRawData, True));
        lHeader.Add('#   wbTranslationMode    = ' + BoolToStr(xeContext.Settings.TranslationMode, True));
        lHeader.Add('#   wbLoadBSAs           = ' + BoolToStr(xeContext.Settings.LoadBSAs, True));
        lHeader.Add('#   wbLoaderDone         = ' + BoolToStr(xeContext.LoaderDone, True));
        lHeader.Add('#   xeQuickShowConflicts = ' + BoolToStr(xeQuickShowConflicts, True));
        lHeader.Add('#   wbActorTemplateHide  = ' + BoolToStr(wbActorTemplateHide, True));
        lHeader.Add('#   wbAllowInternalEdit  = ' + BoolToStr(xeContext.Settings.AllowInternalEdit, True));
        lHeader.Add('#   wbCanSortINFO        = ' + BoolToStr(gcCanSortINFO in xeContext.GameDefObj.Capabilities, True));
        lHeader.Add('#   wbDecodeTextureHashes = ' + BoolToStr(xeContext.GameDefObj.DefinedOptions.DecodeTextureHashes, True));
        lHeader.Add('#   wbDisplayLoadOrderFormID = ' + BoolToStr(wbDisplayLoadOrderFormID, True));
        lHeader.Add('#   wbDisplayShorterNames = ' + BoolToStr(wbDisplayShorterNames, True));
        lHeader.Add('#   wbEditAllowed        = ' + BoolToStr(xeContext.Settings.EditAllowed, True));
        lHeader.Add('#   wbFillINOA           = ' + BoolToStr(xeContext.Settings.FillINOA, True));
        lHeader.Add('#   wbFillINOM           = ' + BoolToStr(xeContext.Settings.FillINOM, True));
        lHeader.Add('#   wbFillPNAM           = ' + BoolToStr(xeContext.Settings.FillPNAM, True));
        lHeader.Add('#   wbFlagsAsArray       = ' + BoolToStr(xeContext.Settings.FlagsAsArray, True));
        lHeader.Add('#   wbHideIgnored        = ' + BoolToStr(xeContext.Settings.HideIgnored, True));
        lHeader.Add('#   wbHideLargeSubrecords = ' + BoolToStr(xeContext.GameDefObj.DefinedOptions.HideLargeSubrecords, True));
        lHeader.Add('#   wbHideNeverShow      = ' + BoolToStr(xeContext.Settings.HideNeverShow, True));
        lHeader.Add('#   wbHideUnused         = ' + BoolToStr(wbHideUnused, True));
        lHeader.Add('#   wbShowFlagEnumValue  = False');
        lHeader.Add('#   wbSimpleRecords      = ' + BoolToStr(xeContext.GameDefObj.DefinedOptions.SimpleRecords, True));
        lHeader.Add('#   wbSortFLST           = ' + BoolToStr(wbSortFLST, True));
        lHeader.Add('#   wbSortINFO           = ' + BoolToStr(xeContext.Settings.SortINFO, True));
        lHeader.Add('#   wbSortSubRecords     = ' + BoolToStr(xeContext.Settings.SortSubRecords, True));
        lHeader.Add('#');
        lHeader.Add('# Loaded modules, and for each one whether it carries a compare to file.');
        lHeader.Add('#');
        lHeader.Add('# sameMasters is the flag that decides whether the compare to identity branch');
        lHeader.Add('# can be taken at all, so it is the value worth reading here.');
        lHeader.Add('#');
        lHeader.Add('# The two master counts are read AFTER loading finished, and they are NOT the');
        lHeader.Add('# numbers the flag was computed from. The flag is decided while the file is');
        lHeader.Add('# being built, and a master added after that point still shows up here. So the');
        lHeader.Add('# counts below can disagree with the flag beside them without either being');
        lHeader.Add('# wrong, and they must not be read as its explanation. Observed on Oblivion:');
        lHeader.Add('# the hardcoded overlay reports one master here and sameMasters is still True,');
        lHeader.Add('# because it had none at the moment the comparison ran.');

        for i := Low(Files) to High(Files) do begin
          lFile := Files[i];
          lTmpFile := Format('#   %.3d %s mastersAfterLoad=%d', [lFile.LoadOrder, lFile.FileName,
                                                                 lFile.MasterCount[True]]);
          if fsIsHardcoded in lFile.FileStates then
            lTmpFile := lTmpFile + ' hardcoded';
          if fsIsGameMaster in lFile.FileStates then
            lTmpFile := lTmpFile + ' gamemaster';
          lCompareTo := lFile.CompareToFile;
          if Assigned(lCompareTo) then
            lTmpFile := lTmpFile + Format(' compareTo=%s compareToMastersAfterLoad=%d sameMasters=%s',
                                          [lCompareTo.FileName, lCompareTo.MasterCount[True],
                                           BoolToStr(fsCompareToHasSameMasters in lFile.FileStates, True)]);
          lHeader.Add(lTmpFile);
        end;
        lHeader.Add('#');

        lFields := nil;
        lOnField := nil;
        lFieldRows := 0;
        try
          if xeTestSwitches.ConflictsFieldsFile <> '' then begin
            lFieldsTmp := xeTestSwitches.ConflictsFieldsFile + '.partial';
            lFields := TStreamWriter.Create(lFieldsTmp, False, TEncoding.UTF8);
            lFields.WriteLine('# xEdit conflict status dump, fields');
            lFields.WriteLine('# ' + xeApplicationTitle);
            lFields.WriteLine('#');
            lFields.WriteLine('# Columns, tab separated:');
            lFields.WriteLine('#   load order FormID of the first record in the override chain / signature /');
            lFields.WriteLine('#   element path / ConflictAll of this element over the chain / load order /');
            lFields.WriteLine('#   file / ConflictThis of this file''s element');
            lFields.WriteLine('#   The path escapes tab, CR and LF as \t \r \n');
            lFields.WriteLine('#');
            lFields.WriteLine('# One row per element per file of the chain, in walk order: files in load');
            lFields.WriteLine('# order, records in file order, elements in tree order. A file whose record');
            lFields.WriteLine('# lacks the element still gets a row, carrying the verdict the comparison gave');
            lFields.WriteLine('# the missing element. Every chain of two or more records is walked, including');
            lFields.WriteLine('# a compare to pair the record dump reports as identical to master.');
            lFields.WriteLine('# The row count is the last line.');
            lFields.WriteLine('#');
            lOnField :=
              procedure(const aNodeDatas: TDynViewNodeDatas; aConflictAll: TConflictAll)
              var
                k        : Integer;
                lElement : IwbElement;
                lPath    : string;
                lMember  : IwbMainRecord;
                lWhere   : string;
              begin
                lElement := nil;
                for k := Low(aNodeDatas) to High(aNodeDatas) do
                  if Assigned(aNodeDatas[k].Element) then begin
                    lElement := aNodeDatas[k].Element;
                    Break;
                  end;
                if not Assigned(lElement) then
                  Exit;

                lPath := lElement.Path
                  .Replace(#9, '\t', [rfReplaceAll])
                  .Replace(#13, '\r', [rfReplaceAll])
                  .Replace(#10, '\n', [rfReplaceAll]);

                for k := Low(aNodeDatas) to High(aNodeDatas) do begin
                  if (k <= High(lChain)) and Supports(lChain[k].Element, IwbMainRecord, lMember) then
                    lWhere := Format('%.3d', [lMember._File.LoadOrder]) + cTab + lMember._File.FileName
                  else
                    lWhere := cTab;
                  lFields.WriteLine(lChainKey + lPath + cTab +
                                    wbNameConflictAll[aConflictAll] + cTab +
                                    lWhere + cTab +
                                    wbNameConflictThis[aNodeDatas[k].ConflictThis]);
                  Inc(lFieldRows);
                end;
              end;
          end;

          for i := Low(Files) to High(Files) do begin
            lFile := Files[i];
            wbProgress('[Test Conflicts] ' + lFile.FileName + ' (' + IntToStr(lFile.RecordCount) + ' records)');
            for j := 0 to Pred(lFile.RecordCount) do begin
              lRec := lFile.Records[j];
              if not Assigned(lRec) then
                Continue;

              FrontNav.ConflictLevelForMainRecord(lRec, lCA, lCT);

              if lRec.CanHaveEditorID then
                lEditorID := lRec.EditorID
                  .Replace('\', '\\', [rfReplaceAll])
                  .Replace(#9, '\t', [rfReplaceAll])
                  .Replace(#13, '\r', [rfReplaceAll])
                  .Replace(#10, '\n', [rfReplaceAll])
              else
                lEditorID := '';

              lData.Add(Format('%.3d', [lFile.LoadOrder]) + cTab +
                        lFile.FileName + cTab +
                        string(lRec.Signature) + cTab +
                        IntToHex(lRec.LoadOrderFormID.ToCardinal, 8) + cTab +
                        IntToHex(lRec.FormID.ToCardinal, 8) + cTab +
                        lEditorID + cTab +
                        wbNameConflictAll[lCA] + cTab +
                        wbNameConflictThis[lCT]);

              if Assigned(lFields) then begin
                lChain := FrontNav.NodeDatasForMainRecord(lRec);
                if (Length(lChain) > 1) and Assigned(lChain[0].Element) and lChain[0].Element.Equals(lRec) then begin
                  lChainKey := IntToHex(lRec.LoadOrderFormID.ToCardinal, 8) + cTab + string(lRec.Signature) + cTab;
                  ConflictLevelForChildNodeDatas(lChain, False,
                    lRec.MasterOrSelf.IsInjected and not ((lRec.Signature = 'GMST') or (lRec.Signature = 'DFOB')),
                    FrontNav.ConflictView,
                    procedure(const aMessage: string) begin PostAddMessage(aMessage); end,
                    lOnField);
                end;
              end;
            end;
          end;

          if Assigned(lFields) then begin
            lFields.WriteLine('# rows: ' + IntToStr(lFieldRows));
            FreeAndNil(lFields);
            if not MoveFileEx(PChar(lFieldsTmp), PChar(xeTestSwitches.ConflictsFieldsFile), MOVEFILE_REPLACE_EXISTING) then
              RaiseLastOSError;
            wbProgress('Test Conflicts fields: ' + IntToStr(lFieldRows) + ' rows written to ' + xeTestSwitches.ConflictsFieldsFile);
          end;
        finally
          lFields.Free;
        end;

        lData.CustomSort(xeCompareTestConflictRows);
        lHeader.Add('# rows: ' + IntToStr(lData.Count));
        lHeader.AddStrings(lData);

        lTmpFile := xeTestSwitches.ConflictsFile + '.partial';
        lHeader.SaveToFile(lTmpFile, TEncoding.UTF8);
        if not MoveFileEx(PChar(lTmpFile), PChar(xeTestSwitches.ConflictsFile), MOVEFILE_REPLACE_EXISTING) then
          RaiseLastOSError;

        wbProgress('Test Conflicts mode finished. ' + IntToStr(lData.Count) + ' rows written to ' +
                   xeTestSwitches.ConflictsFile);
      finally
        lData.Free;
      end;
    finally
      lHeader.Free;
    end;
  except
    on E: Exception do begin
      wbProgress('Test Conflicts mode FAILED: ' + E.ClassName + ': ' + E.Message);
      CheckResult := 255;
    end;
  end;
end;

procedure TxeTestFormHelper.DoTestNavCopy;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  TestHost.TestNavCopyRows := TStringList.Create;
  TestHost.TestNavCopyPhase := 0;
  TestHost.TestNavCopyTimer := TTimer.Create(Self);
  TestHost.TestNavCopyTimer.Interval := 1500;
  TestHost.TestNavCopyTimer.OnTimer := TestNavCopyPhaseTimer;
  TestHost.TestNavCopyTimer.Enabled := True;
end;

function TxeTestFormHelper.TestNavCopyLastPhase: Integer;
begin
  Result := 3;
  if xeTestSwitches.NavCopyInject then
    Inc(Result);
end;

procedure TxeTestFormHelper.TestNavCopyPhaseTimer(Sender: TObject);
begin
  TestHost.TestNavCopyTimer.Enabled := False;
  try
    Inc(TestHost.TestNavCopyPhase);
    if TestHost.TestNavCopyPhase = 1 then
      TestNavCopyBuild
    else if xeTestSwitches.NavCopyInject and (TestHost.TestNavCopyPhase = 2) then
      TestNavCopyInject
    else if TestHost.TestNavCopyPhase = Pred(TestNavCopyLastPhase) then
      TestNavCopyCopy
    else if TestHost.TestNavCopyPhase = TestNavCopyLastPhase then
      TestNavCopyVerify;
    if TestHost.TestNavCopyPhase < TestNavCopyLastPhase then
      TestHost.TestNavCopyTimer.Enabled := True
    else if xeAutoExit then
      tmrShutdown.Enabled := True;
  except
    on E: Exception do begin
      AddMessage(Format('[Test Nav Copy] FAILED in phase %d: %s: %s', [TestHost.TestNavCopyPhase, E.ClassName, E.Message]));
      CheckResult := 255;
      if xeAutoExit then
        tmrShutdown.Enabled := True;
    end;
  end;
end;

procedure TxeTestFormHelper.TestNavCopyAnswerTimer(Sender: TObject);
var
  lForm   : TCustomForm;
  lResult : TModalResult;
  lText   : string;
  lExtra  : string;

  function HasButton(aOwner: TComponent; aResult: TModalResult): Boolean;
  var
    i: Integer;
  begin
    Result := False;
    for i := 0 to Pred(aOwner.ComponentCount) do begin
      if (aOwner.Components[i] is TButton) and (TButton(aOwner.Components[i]).ModalResult = aResult) then
        Exit(True);
      if HasButton(aOwner.Components[i], aResult) then
        Exit(True);
    end;
  end;

  procedure CollectText(aOwner: TComponent);
  var
    i: Integer;
  begin
    for i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        lText := lText + ' ' + TLabel(aOwner.Components[i]).Caption;
      CollectText(aOwner.Components[i]);
    end;
  end;

  function FindEdit(aOwner: TComponent): TEdit;
  var
    i: Integer;
  begin
    Result := nil;
    for i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TEdit then
        Exit(TEdit(aOwner.Components[i]));
      Result := FindEdit(aOwner.Components[i]);
      if Assigned(Result) then
        Exit;
    end;
  end;

var
  lEdit : TEdit;
begin
  if (TestHost.TestNavCopyPhase = Pred(TestNavCopyLastPhase)) and not xeTestSwitches.NavCopyNoTouch then
    TestNavCopyPaintAll;
  lForm := nil;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := Screen.CustomForms[i];
      Break;
    end;
  if not Assigned(lForm) then
    Exit;
  lResult := mrNone;
  lExtra := '';
  lText := '';
  CollectText(lForm);
  if lForm is TfrmModuleSelect then begin
    lResult := mrOk;
    if Assigned(TestHost.TestNavCopyFileA) then
      Include(PwbModuleInfo(TestHost.TestNavCopyFileA.ModuleInfo).miFlags, mfTagged);
    with TfrmModuleSelect(lForm) do
      lExtra := ' modules: ' + string.Join(' | ', AllModules.ToStrings(True)) + ' error: ' + pnlError.Caption;
  end else if lText.Contains('preserve ObjectIDs') and HasButton(lForm, mrNo) then
    lResult := mrNo
  else if string(lForm.Caption).StartsWith('Start from') and HasButton(lForm, mrOk) then begin
    lEdit := FindEdit(lForm);
    if Assigned(lEdit) then begin
      lExtra := ' offered: ' + lEdit.Text;
      if not TestHost.TestNavCopyStartGiven then begin
        lEdit.Text := xeTestSwitches.NavCopyStart;
        TestHost.TestNavCopyStartGiven := True;
      end;
      lExtra := lExtra + ' entered: ' + lEdit.Text;
    end;
    lResult := mrOk;
  end else if xeTestSwitches.NavCopyEach and HasButton(lForm, mrYes) then
    lResult := mrYes
  else if HasButton(lForm, mrYesToAll) then
    lResult := mrYesToAll
  else if HasButton(lForm, mrYes) then
    lResult := mrYes
  else if HasButton(lForm, mrOk) then
    lResult := mrOk;
  if lResult = mrNone then
    Exit;
  lText := lText.Replace(#13, ' ').Replace(#10, ' ');
  if Length(lText) > 300 then
    lText := Copy(lText, 1, 300) + '...';
  AddMessage(Format('[Test Nav Copy] answering "%s" (%s) with %d:%s%s', [lForm.Caption, lForm.ClassName, lResult, lText, lExtra]));
  lForm.ModalResult := lResult;
end;

procedure TxeTestFormHelper.TestNavCopyBuild;
var
  i           : Integer;
  lGameMaster : IwbFile;
  lGroup      : IwbContainerElementRef;
  lSource     : IwbMainRecord;
  lRecordA    : IwbMainRecord;
  lRecordB    : IwbMainRecord;
  lRecordC    : IwbMainRecord;
  lNode       : PVirtualNode;
begin
  if not xeContext.Settings.EditAllowed then
    raise Exception.Create('editing is not allowed in this run');

  lGameMaster := nil;
  for i := Low(Files) to High(Files) do
    if fsIsGameMaster in Files[i].FileStates then
      lGameMaster := Files[i];
  if not Assigned(lGameMaster) then
    raise Exception.Create('no game master is loaded');
  if not Supports(lGameMaster.GroupBySignature['QUST'], IwbContainerElementRef, lGroup) then
    raise Exception.Create('no QUST group in ' + lGameMaster.FileName);

  if xeTestSwitches.NavCopyDisk then begin
    TestNavCopyLocateOnDisk;
    Exit;
  end;

  if xeTestSwitches.NavCopyEsm then begin
    TestHost.TestNavCopyFileA := AddNewFileName('NavCopyA.esm', False, False);
    TestHost.TestNavCopyFileA.IsESM := True;
  end else
    TestHost.TestNavCopyFileA := AddNewFileName('NavCopyA.esp', False, False);
  TestHost.TestNavCopyFileA.AddMasterIfMissing(xeContext.GameDefObj.GameMasterEsm);
  TestHost.TestNavCopyFileB := AddNewFileName('NavCopyB.esp', False, False);
  TestHost.TestNavCopyFileB.AddMasterIfMissing(xeContext.GameDefObj.GameMasterEsm);
  TestHost.TestNavCopyFileB.AddMasterIfMissing(TestHost.TestNavCopyFileA.FileName);
  if xeTestSwitches.NavCopyTwo then
    TestHost.TestNavCopyFileC := TestHost.TestNavCopyFileB
  else begin
    TestHost.TestNavCopyFileC := AddNewFileName('NavCopyC.esp', False, False);
    TestHost.TestNavCopyFileC.AddMasterIfMissing(xeContext.GameDefObj.GameMasterEsm);
    TestHost.TestNavCopyFileC.AddMasterIfMissing(TestHost.TestNavCopyFileA.FileName);
  end;

  for i := 0 to Pred(lGroup.ElementCount) do begin
    if Length(TestHost.TestNavCopyRecordsA) >= xeTestSwitches.NavCopyCount then
      Break;
    if not Supports(lGroup.Elements[i], IwbMainRecord, lSource) then
      Continue;
    if not lSource.CanCopy or not Assigned(lSource.ElementBySignature['FULL']) then
      Continue;
    lRecordA := TestHost.TestNavCopyFileA.AddCopy(lSource, [cfAsNew, cfDeepCopy], wbNoCopyRules) as IwbMainRecord;
    if not Assigned(lRecordA) then
      Continue;
    lRecordB := TestHost.TestNavCopyFileB.AddCopy(lRecordA, [cfDeepCopy], wbNoCopyRules) as IwbMainRecord;
    if not Assigned(lRecordB) then
      raise Exception.Create('no override of ' + lRecordA.Name + ' was created');
    lRecordB.ElementEditValues['FULL'] := lRecordB.ElementEditValues['FULL'] + ' (B)';
    if Assigned(lRecordB.ElementByPath['DATA - General\Priority']) then
      lRecordB.ElementNativeValues['DATA - General\Priority'] := (Integer(lRecordB.ElementNativeValues['DATA - General\Priority']) + 1) and $FF;
    if xeTestSwitches.NavCopyTwo then
      lRecordC := lRecordB
    else begin
      lRecordC := TestHost.TestNavCopyFileC.AddCopy(lRecordA, [cfDeepCopy], wbNoCopyRules) as IwbMainRecord;
      if not Assigned(lRecordC) then
        raise Exception.Create('no second override of ' + lRecordA.Name + ' was created');
      lRecordC.ElementEditValues['FULL'] := lRecordC.ElementEditValues['FULL'] + ' (C)';
      if Assigned(lRecordC.ElementByPath['DATA - General\Priority']) then
        lRecordC.ElementNativeValues['DATA - General\Priority'] := (Integer(lRecordC.ElementNativeValues['DATA - General\Priority']) + 2) and $FF;
    end;
    SetLength(TestHost.TestNavCopyRecordsA, Succ(Length(TestHost.TestNavCopyRecordsA)));
    TestHost.TestNavCopyRecordsA[High(TestHost.TestNavCopyRecordsA)] := lRecordA;
    SetLength(TestHost.TestNavCopyRecordsB, Succ(Length(TestHost.TestNavCopyRecordsB)));
    TestHost.TestNavCopyRecordsB[High(TestHost.TestNavCopyRecordsB)] := lRecordB;
    SetLength(TestHost.TestNavCopyRecordsC, Succ(Length(TestHost.TestNavCopyRecordsC)));
    TestHost.TestNavCopyRecordsC[High(TestHost.TestNavCopyRecordsC)] := lRecordC;
  end;
  if Length(TestHost.TestNavCopyRecordsA) < 1 then
    raise Exception.Create('no QUST record could be copied from ' + lGameMaster.FileName);

  for i := Low(TestHost.TestNavCopyRecordsA) to High(TestHost.TestNavCopyRecordsA) do begin
    lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyRecordsA[i]);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + TestHost.TestNavCopyRecordsA[i].Name);
    FrontNav.vstNav.FullyVisible[lNode] := True;
    lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyRecordsB[i]);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + TestHost.TestNavCopyRecordsB[i].Name);
    FrontNav.vstNav.FullyVisible[lNode] := True;
    lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyRecordsC[i]);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + TestHost.TestNavCopyRecordsC[i].Name);
    FrontNav.vstNav.FullyVisible[lNode] := True;
    if i = 0 then
      FrontNav.vstNav.FocusedNode := lNode;
  end;
  AddMessage(Format('[Test Nav Copy] %d QUST records copied as new into %s and overridden with a changed FULL and priority in %s and again in %s',
    [Length(TestHost.TestNavCopyRecordsA), TestHost.TestNavCopyFileA.FileName, TestHost.TestNavCopyFileB.FileName, TestHost.TestNavCopyFileC.FileName]));
  if xeTestSwitches.NavCopySave then begin
    xeContext.Settings.DontSave := False;
    AddMessage('[Test Nav Copy] the fixture will be saved on shutdown; no copy in this run');
    CheckResult := 0;
    TestNavCopyWrite;
    TestHost.TestNavCopyPhase := TestNavCopyLastPhase;
  end;
end;

procedure TxeTestFormHelper.TestNavCopyLocateOnDisk;
var
  i        : Integer;
  lGroup   : IwbContainerElementRef;
  lRecordA : IwbMainRecord;
  lRecordB : IwbMainRecord;
begin
  for i := Low(Files) to High(Files) do
    if SameText(Files[i].FileName, xeTestSwitches.NavCopyMaster) then
      TestHost.TestNavCopyFileA := Files[i]
    else if SameText(Files[i].FileName, xeTestSwitches.NavCopyPlugin) then
      TestHost.TestNavCopyFileB := Files[i];
  if not Assigned(TestHost.TestNavCopyFileA) or not Assigned(TestHost.TestNavCopyFileB) then
    raise Exception.Create(xeTestSwitches.NavCopyMaster + ' and ' + xeTestSwitches.NavCopyPlugin + ' must both be loaded');
  TestHost.TestNavCopyFileC := TestHost.TestNavCopyFileB;
  if xeTestSwitches.NavCopyNew then begin
    var lLayout := xeContext.SlotLayout;
    for i := 0 to Pred(TestHost.TestNavCopyFileB.RecordCount) do begin
      if Length(TestHost.TestNavCopyRecordsB) >= xeTestSwitches.NavCopyCount then
        Break;
      lRecordB := TestHost.TestNavCopyFileB.Records[i];
      if not SameText(string(lRecordB.Signature), xeTestSwitches.NavCopySignature) or
         (lRecordB.LoadOrderFormID.FileID[lLayout] <> TestHost.TestNavCopyFileB.LoadOrderFileID) then
        Continue;
      SetLength(TestHost.TestNavCopyRecordsA, Succ(Length(TestHost.TestNavCopyRecordsA)));
      TestHost.TestNavCopyRecordsA[High(TestHost.TestNavCopyRecordsA)] := lRecordB;
      SetLength(TestHost.TestNavCopyRecordsB, Succ(Length(TestHost.TestNavCopyRecordsB)));
      TestHost.TestNavCopyRecordsB[High(TestHost.TestNavCopyRecordsB)] := lRecordB;
      SetLength(TestHost.TestNavCopyRecordsC, Succ(Length(TestHost.TestNavCopyRecordsC)));
      TestHost.TestNavCopyRecordsC[High(TestHost.TestNavCopyRecordsC)] := lRecordB;
      AddMessage(Format('[Test Nav Copy] new record %s', [lRecordB.Name]));
    end;
    if Length(TestHost.TestNavCopyRecordsB) < 1 then
      raise Exception.Create('no new ' + xeTestSwitches.NavCopySignature + ' record in ' + TestHost.TestNavCopyFileB.FileName);
    TestNavCopyShowPairs;
    AddMessage(Format('[Test Nav Copy] %d new %s records of %s loaded from disk, to be copied as override into %s',
      [Length(TestHost.TestNavCopyRecordsB), xeTestSwitches.NavCopySignature, TestHost.TestNavCopyFileB.FileName, TestHost.TestNavCopyFileA.FileName]));
    Exit;
  end;
  if not Supports(TestHost.TestNavCopyFileA.GroupBySignature[StrToSignature(xeTestSwitches.NavCopySignature)], IwbContainerElementRef, lGroup) then
    raise Exception.Create('no ' + xeTestSwitches.NavCopySignature + ' group in ' + TestHost.TestNavCopyFileA.FileName);
  for i := 0 to Pred(lGroup.ElementCount) do begin
    if Length(TestHost.TestNavCopyRecordsA) >= xeTestSwitches.NavCopyCount then
      Break;
    if not Supports(lGroup.Elements[i], IwbMainRecord, lRecordA) then
      Continue;
    lRecordB := TestHost.TestNavCopyFileB.ContainedRecordByLoadOrderFormID[lRecordA.LoadOrderFormID, False];
    if not Assigned(lRecordB) then
      Continue;
    SetLength(TestHost.TestNavCopyRecordsA, Succ(Length(TestHost.TestNavCopyRecordsA)));
    TestHost.TestNavCopyRecordsA[High(TestHost.TestNavCopyRecordsA)] := lRecordA;
    SetLength(TestHost.TestNavCopyRecordsB, Succ(Length(TestHost.TestNavCopyRecordsB)));
    TestHost.TestNavCopyRecordsB[High(TestHost.TestNavCopyRecordsB)] := lRecordB;
    SetLength(TestHost.TestNavCopyRecordsC, Succ(Length(TestHost.TestNavCopyRecordsC)));
    TestHost.TestNavCopyRecordsC[High(TestHost.TestNavCopyRecordsC)] := lRecordB;
  end;
  if Length(TestHost.TestNavCopyRecordsA) < 1 then
    raise Exception.Create('no record of ' + TestHost.TestNavCopyFileA.FileName + ' is overridden by ' + TestHost.TestNavCopyFileB.FileName);
  TestNavCopyShowPairs;
  AddMessage(Format('[Test Nav Copy] %d QUST records of %s loaded from disk are overridden by %s loaded from disk',
    [Length(TestHost.TestNavCopyRecordsA), TestHost.TestNavCopyFileA.FileName, TestHost.TestNavCopyFileB.FileName]));
end;

procedure TxeTestFormHelper.TestNavCopyShowPairs;
var
  i     : Integer;
  lNode : PVirtualNode;
begin
  for i := Low(TestHost.TestNavCopyRecordsA) to High(TestHost.TestNavCopyRecordsA) do begin
    lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyRecordsA[i]);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + TestHost.TestNavCopyRecordsA[i].Name);
    FrontNav.vstNav.FullyVisible[lNode] := True;
    lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyRecordsB[i]);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + TestHost.TestNavCopyRecordsB[i].Name);
    FrontNav.vstNav.FullyVisible[lNode] := True;
    if i = 0 then
      FrontNav.vstNav.FocusedNode := lNode;
  end;
end;

procedure TxeTestFormHelper.TestNavCopyInject;
var
  lNode   : PVirtualNode;
  lBefore : Integer;
  lAfter  : Integer;

  function OwnRecords(const aFile: IwbFile): Integer;
  var
    i: Integer;
  begin
    Result := 0;
    var lLayout := xeContext.SlotLayout;
    for i := 0 to Pred(aFile.RecordCount) do
      if aFile.Records[i].LoadOrderFormID.FileID[lLayout] = aFile.LoadOrderFileID then
        Inc(Result);
  end;

begin
  lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyFileB);
  if not Assigned(lNode) then
    raise Exception.Create('no nav node for ' + TestHost.TestNavCopyFileB.FileName);
  FrontNav.vstNav.ClearSelection;
  FrontNav.vstNav.Selected[lNode] := True;
  FrontNav.vstNav.FocusedNode := lNode;
  lBefore := OwnRecords(TestHost.TestNavCopyFileB);
  AddMessage(Format('[Test Nav Copy] injecting the %d own records of %s into %s through Inject Forms into master, start FormID %s, ObjectIDs not preserved',
    [lBefore, TestHost.TestNavCopyFileB.FileName, TestHost.TestNavCopyFileA.FileName, xeTestSwitches.NavCopyStart]));
  mniNavRenumberFormIDsFromClick(mniNavRenumberFormIDsInject);
  lAfter := OwnRecords(TestHost.TestNavCopyFileB);
  AddMessage(Format('[Test Nav Copy] inject returned; %s has %d own records now, %d before', [TestHost.TestNavCopyFileB.FileName, lAfter, lBefore]));
  if (lBefore > 0) and (lAfter = lBefore) then begin
    AddMessage('[Test Nav Copy] NO VERDICT: the inject changed no FormID');
    CheckResult := 2;
    TestNavCopyWrite;
    TestHost.TestNavCopyPhase := TestNavCopyLastPhase;
    Exit;
  end;
  FrontNav.vstNav.Expanded[lNode] := True;
  TestNavCopyShowPairs;
end;

procedure TestNavCopyProgress(const s: string);
begin
  if Assigned(frmMain) then
    frmMain.TestNavCopyPaintAll;
  GeneralProgress(s);
end;

procedure TxeTestFormHelper.TestNavCopyCopy;
var
  i          : Integer;
  lNode      : PVirtualNode;
  lModified  : Integer;
begin
  TestNavCopyPaintAll;
  TestNavCopyCollect('pre', False);
  if (TestHost.TestNavCopyControlMisses > 0) and not xeTestSwitches.NavCopyNew then begin
    AddMessage(Format('[Test Nav Copy] NO VERDICT: %d of %d overriding nodes did not show a conflict before the copy',
      [TestHost.TestNavCopyControlMisses, Length(TestHost.TestNavCopyRecordsC)]));
    CheckResult := 2;
    TestNavCopyWrite;
    TestHost.TestNavCopyPhase := TestNavCopyLastPhase;
    Exit;
  end;

  FrontNav.vstNav.ClearSelection;
  for i := Low(TestHost.TestNavCopyRecordsC) to High(TestHost.TestNavCopyRecordsC) do begin
    lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyRecordsC[i]);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + TestHost.TestNavCopyRecordsC[i].Name);
    FrontNav.vstNav.Selected[lNode] := True;
    if i = 0 then
      FrontNav.vstNav.FocusedNode := lNode;
  end;

  SetLength(_PreviousCopyIntoSelectedModules, 1);
  _PreviousCopyIntoSelectedModules[0] := PwbModuleInfo(TestHost.TestNavCopyFileA.ModuleInfo);
  var lItem := mniNavCopyAsOverrideWithOverwrite;
  if xeTestSwitches.NavCopyNew then
    lItem := mniNavCopyAsOverride;
  AddMessage(Format('[Test Nav Copy] copying the %d selected records of %s through "%s" into %s, painting every nav node at each progress call',
    [Length(TestHost.TestNavCopyRecordsC), TestHost.TestNavCopyFileC.FileName, StripHotkey(lItem.Caption), TestHost.TestNavCopyFileA.FileName]));
  if not xeTestSwitches.NavCopyNoTouch then
    _wbProgressCallback := TestNavCopyProgress;
  try
    mniNavCopyIntoClick(lItem);
  finally
    _wbProgressCallback := GeneralProgress;
  end;

  lModified := 0;
  if xeTestSwitches.NavCopyNew then begin
    for i := Low(TestHost.TestNavCopyRecordsC) to High(TestHost.TestNavCopyRecordsC) do begin
      var lCopy := TestHost.TestNavCopyFileA.ContainedRecordByLoadOrderFormID[TestHost.TestNavCopyRecordsC[i].LoadOrderFormID, False];
      if Assigned(lCopy) then begin
        TestHost.TestNavCopyRecordsA[i] := lCopy;
        Inc(lModified);
      end;
    end;
    AddMessage(Format('[Test Nav Copy] copy returned; %d of %d records now exist in %s', [lModified, Length(TestHost.TestNavCopyRecordsA), TestHost.TestNavCopyFileA.FileName]));
  end else begin
    for i := Low(TestHost.TestNavCopyRecordsA) to High(TestHost.TestNavCopyRecordsA) do
      if TestHost.TestNavCopyRecordsA[i].ElementEditValues['FULL'] = TestHost.TestNavCopyRecordsC[i].ElementEditValues['FULL'] then
        Inc(lModified);
    AddMessage(Format('[Test Nav Copy] copy returned; %d of %d records in %s now carry the FULL of their override', [lModified, Length(TestHost.TestNavCopyRecordsA), TestHost.TestNavCopyFileA.FileName]));
  end;
  TestNavCopyCacheReport('after the copy returned');
  if lModified < Length(TestHost.TestNavCopyRecordsA) then begin
    AddMessage('[Test Nav Copy] NO VERDICT: the copy did not reach every record');
    CheckResult := 2;
    TestNavCopyWrite;
    TestHost.TestNavCopyPhase := TestNavCopyLastPhase;
  end;
end;

procedure TxeTestFormHelper.TestNavCopyCacheReport(const aWhen: string);
var
  i        : Integer;
  lNode    : PVirtualNode;
  lNodeCA  : string;
  lRecord  : IwbMainRecord;
  lCA, lMasterCA : TConflictAll;
  lCT, lMasterCT : TConflictThis;

  function SortedFlags(const aRecord: IwbMainRecord): string;
  var
    lPath     : string;
    lSortable : IwbSortableContainer;
  begin
    Result := '';
    for lPath in ['VMAD - Virtual Machine Adapter\Scripts', 'Aliases'] do
      if Supports(aRecord.ElementByPath[lPath], IwbSortableContainer, lSortable) then
        Result := Result + ' ' + lPath.Substring(lPath.LastIndexOf('\') + 1) + '=' + BoolToStr(lSortable.Sorted, True) +
          '/' + IntToStr(lSortable.ElementCount) + '/' + BoolToStr(lSortable.Sorted, True)
      else
        Result := Result + ' ' + lPath.Substring(lPath.LastIndexOf('\') + 1) + '=none';
  end;

begin
  AddMessage(Format('[Test Nav Copy] record caches %s: wbCopyIsRunning=%d', [aWhen, wbCopyIsRunning]));
  for i := Low(TestHost.TestNavCopyRecordsC) to High(TestHost.TestNavCopyRecordsC) do begin
    lRecord := TestHost.TestNavCopyRecordsC[i];
    lNode := FrontNav.FindNodeForElement(lRecord);
    if Assigned(lNode) then
      lNodeCA := wbNameConflictAll[PNavNodeData(FrontNav.vstNav.GetNodeData(lNode)).ConflictAll] + ' gen ' + IntToStr(PNavNodeData(FrontNav.vstNav.GetNodeData(lNode)).ElementGen)
    else
      lNodeCA := 'no node';
    FrontNav.ConflictView.Peek(lRecord, lCA, lCT);
    FrontNav.ConflictView.Peek(TestHost.TestNavCopyRecordsA[i], lMasterCA, lMasterCT);
    AddMessage(Format('[Test Nav Copy]   %s: record %s / %s gen %d sorted%s; master %s / %s gen %d sorted%s; node %s',
      [lRecord.EditorID, wbNameConflictAll[lCA], wbNameConflictThis[lCT], lRecord.ElementGeneration, SortedFlags(lRecord),
       wbNameConflictAll[lMasterCA], wbNameConflictThis[lMasterCT], TestHost.TestNavCopyRecordsA[i].ElementGeneration, SortedFlags(TestHost.TestNavCopyRecordsA[i]),
       lNodeCA]));
  end;
end;

procedure TxeTestFormHelper.TestNavCopyVerify;
var
  lNode  : PVirtualNode;
  lImage : Vcl.Graphics.TBitmap;
begin
  TestNavCopyCacheReport('before the post paint');
  if xeTestSwitches.NavCopyNoTouch then begin
    lNode := FrontNav.FindNodeForElement(TestHost.TestNavCopyRecordsC[0]);
    if Assigned(lNode) then begin
      FrontNav.vstNav.ScrollIntoView(lNode, True);
      FrontNav.vstNav.Repaint;
    end;
    DoProcessMessages;
    lImage := GetFormImage;
    try
      lImage.SaveToFile(ChangeFileExt(xeTestSwitches.NavCopyFile, '.bmp'));
    finally
      lImage.Free;
    end;
    AddMessage('[Test Nav Copy] no explicit paint after the copy; the form image is ' + ChangeFileExt(xeTestSwitches.NavCopyFile, '.bmp'));
  end else
    TestNavCopyPaintAll;
  TestNavCopyCollect('post', True);
  if TestHost.TestNavCopyStale > 0 then
    CheckResult := 1
  else
    CheckResult := 0;
  AddMessage(Format('[Test Nav Copy] %d STALE, %d WOULD-REFRESH nav nodes after the copy', [TestHost.TestNavCopyStale, TestHost.TestNavCopyWouldRefresh]));
  TestNavCopyWrite;
end;

procedure TxeTestFormHelper.TestNavCopyPaintAll;
var
  lNode   : PVirtualNode;
  lColor  : TColor;
  lAction : TItemEraseAction;
begin
  lNode := FrontNav.vstNav.GetFirstInitialized;
  while Assigned(lNode) do begin
    lColor := clNone;
    lAction := eaDefault;
    FrontNav.vstNavBeforeItemErase(FrontNav.vstNav, FrontNav.vstNav.Canvas, lNode, Default(TRect), lColor, lAction);
    lNode := FrontNav.vstNav.GetNextInitialized(lNode);
  end;
end;

procedure TxeTestFormHelper.TestNavCopyCollect(const aPhase: string; aWithTruth: Boolean);
const
  cTab = #9;
var
  lNode     : PVirtualNode;
  lNodeData : PNavNodeData;
  lRecord   : IwbMainRecord;
  lRecords  : TDynMainRecords;
  lNodes    : TNodeArray;
  lGens     : TArray<Integer>;
  i         : Integer;
  lCA       : TConflictAll;
  lCT       : TConflictThis;
  lRow      : string;
  lVerdict  : string;
begin
  lNode := FrontNav.vstNav.GetFirstInitialized;
  while Assigned(lNode) do begin
    lNodeData := FrontNav.vstNav.GetNodeData(lNode);
    if Assigned(lNodeData) and Supports(lNodeData.Element, IwbMainRecord, lRecord) and (lRecord.Signature <> xeContext.GameDefObj.HeaderSignature) then
      if lRecord._File.Equals(TestHost.TestNavCopyFileA) or lRecord._File.Equals(TestHost.TestNavCopyFileB) or lRecord._File.Equals(TestHost.TestNavCopyFileC) then begin
        SetLength(lNodes, Succ(Length(lNodes)));
        lNodes[High(lNodes)] := lNode;
        SetLength(lRecords, Succ(Length(lRecords)));
        lRecords[High(lRecords)] := lRecord;
        SetLength(lGens, Succ(Length(lGens)));
        lGens[High(lGens)] := lRecord.ElementGeneration;
      end;
    lNode := FrontNav.vstNav.GetNextInitialized(lNode);
  end;

  if aWithTruth then
    for i := Low(lRecords) to High(lRecords) do
      lRecords[i].ResetConflict;

  for i := Low(lRecords) to High(lRecords) do begin
    lNodeData := FrontNav.vstNav.GetNodeData(lNodes[i]);
    lRecord := lRecords[i];
    lRow := aPhase + cTab +
            lRecord._File.FileName + cTab +
            string(lRecord.Signature) + cTab +
            IntToHex(lRecord.LoadOrderFormID.ToCardinal, 8) + cTab +
            lRecord.EditorID + cTab +
            wbNameConflictAll[lNodeData.ConflictAll] + cTab +
            wbNameConflictThis[lNodeData.ConflictThis] + cTab +
            IntToStr(lNodeData.ElementGen) + cTab +
            IntToStr(lGens[i]);
    if aWithTruth then begin
      FrontNav.ConflictLevelForMainRecord(lRecord, lCA, lCT);
      if lRecord._File.Equals(TestHost.TestNavCopyFileC) then begin
        var lCA2: TConflictAll;
        var lCT2: TConflictThis;
        lRecord.ResetConflict;
        FrontNav.ConflictLevelForMainRecord(lRecord, lCA2, lCT2);
        if (lCA2 <> lCA) or (lCT2 <> lCT) then
          AddMessage(Format('[Test Nav Copy] SECOND fresh computation differs for %s: first %s / %s, second %s / %s',
            [lRecord.EditorID, wbNameConflictAll[lCA], wbNameConflictThis[lCT], wbNameConflictAll[lCA2], wbNameConflictThis[lCT2]]));
        lCA := lCA2;
        lCT := lCT2;
      end;
      if (lCA = lNodeData.ConflictAll) and (lCT = lNodeData.ConflictThis) then
        lVerdict := 'OK'
      else if lNodeData.ConflictAll = caUnknown then begin
        lVerdict := 'UNPAINTED';
        Inc(TestHost.TestNavCopyWouldRefresh);
      end else if lNodeData.ElementGen = lGens[i] then begin
        lVerdict := 'STALE';
        Inc(TestHost.TestNavCopyStale);
      end else begin
        lVerdict := 'WOULD-REFRESH';
        Inc(TestHost.TestNavCopyWouldRefresh);
      end;
      lRow := lRow + cTab + wbNameConflictAll[lCA] + cTab + wbNameConflictThis[lCT] + cTab + lVerdict;
      if lRecord._File.Equals(TestHost.TestNavCopyFileC) and (lCT <> ctIdenticalToMaster) then
        TestNavCopyFields(lRecord);
    end else
      if lRecord._File.Equals(TestHost.TestNavCopyFileC) and
         ((lNodeData.ConflictAll <= caNoConflict) or (lNodeData.ConflictThis = ctIdenticalToMaster)) then
        Inc(TestHost.TestNavCopyControlMisses);
    TestHost.TestNavCopyRows.Add(lRow);
  end;
  AddMessage(Format('[Test Nav Copy] %s: %d nav nodes recorded', [aPhase, Length(lRecords)]));
end;

procedure TxeTestFormHelper.TestNavCopyFields(const aRecord: IwbMainRecord);
const
  cTab = #9;
var
  lChain : TDynViewNodeDatas;
  lKey   : string;
begin
  lChain := FrontNav.NodeDatasForMainRecord(aRecord);
  if Length(lChain) < 2 then
    Exit;
  lKey := 'field' + cTab + aRecord._File.FileName + cTab + IntToHex(aRecord.LoadOrderFormID.ToCardinal, 8) + cTab;
  ConflictLevelForChildNodeDatas(lChain, False,
    aRecord.MasterOrSelf.IsInjected and not ((aRecord.Signature = 'GMST') or (aRecord.Signature = 'DFOB')),
    FrontNav.ConflictView,
    procedure(const aMessage: string) begin PostAddMessage(aMessage); end,
    procedure(const aNodeDatas: TDynViewNodeDatas; aConflictAll: TConflictAll)
    var
      k        : Integer;
      lElement : IwbElement;
    begin
      lElement := nil;
      for k := Low(aNodeDatas) to High(aNodeDatas) do
        if Assigned(aNodeDatas[k].Element) then begin
          lElement := aNodeDatas[k].Element;
          Break;
        end;
      if not Assigned(lElement) then
        Exit;
      for k := Low(aNodeDatas) to High(aNodeDatas) do
        if (k <= High(lChain)) and Assigned(lChain[k].Element) and lChain[k].Element.Equals(aRecord) then
          if aNodeDatas[k].ConflictThis > ctIdenticalToMaster then
            TestHost.TestNavCopyRows.Add(lKey + lElement.Path.Replace(#9, '\t', [rfReplaceAll]) + cTab +
              wbNameConflictAll[aConflictAll] + cTab + wbNameConflictThis[aNodeDatas[k].ConflictThis]);
    end);
end;

procedure TxeTestFormHelper.TestNavCopyWrite;
var
  lLines : TStringList;
  lTmp   : string;
begin
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit nav tree copy probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('#');
    lLines.Add('# Columns, tab separated: phase / file / signature / load order FormID / EditorID /');
    lLines.Add('#   node ConflictAll / node ConflictThis / node ElementGen / record ElementGeneration');
    lLines.Add('#   post rows add: fresh ConflictAll / fresh ConflictThis / verdict');
    lLines.Add('# STALE = the node shows a verdict a fresh computation contradicts and its generation');
    lLines.Add('#   equals the record''s, so a repaint would not recompute it.');
    lLines.Add('# WOULD-REFRESH = the node is wrong but its generation differs, so a repaint recomputes it;');
    lLines.Add('#   UNPAINTED = the node holds no verdict yet (never painted since its last reset), so a paint computes it.');
    lLines.Add('#');
    lLines.Add('# controlMisses = ' + IntToStr(TestHost.TestNavCopyControlMisses));
    lLines.Add('# stale = ' + IntToStr(TestHost.TestNavCopyStale));
    lLines.Add('# wouldRefresh = ' + IntToStr(TestHost.TestNavCopyWouldRefresh));
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lLines.AddStrings(TestHost.TestNavCopyRows);
    lTmp := xeTestSwitches.NavCopyFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.NavCopyFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
    AddMessage(Format('[Test Nav Copy] %d rows written to %s', [TestHost.TestNavCopyRows.Count, xeTestSwitches.NavCopyFile]));
  finally
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.DoTestViewText;
var
  lRecord : IwbMainRecord;
  lLines  : TStringList;
  lTmp    : string;
begin
  lRecord := nil;
  var lFormID := TwbFormID.FromStr(xeTestSwitches.ViewTextRecord);
  for var i := High(Files) downto Low(Files) do begin
    lRecord := Files[i].RecordByFormID[lFormID, True, True];
    if Assigned(lRecord) then
      Break;
  end;
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit view text probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# showFlagEnumValue = ' + BoolToStr(Cells.ShowFlagEnumValue, True));
    lLines.Add('# record = ' + xeTestSwitches.ViewTextRecord);
    lLines.Add('# Columns, tab separated: indented name / per record column: cell text, edit text');
    if not Assigned(lRecord) then
      lLines.Add('# NOT FOUND')
    else begin
      lLines.Add('# found = ' + lRecord.Name);
      DoSetActiveRecord(lRecord);
      FrontView.vstView.FullExpand;
      for var lNode in FrontView.vstView.Nodes(False) do begin
        var lLine := StringOfChar(' ', 2 * Integer(FrontView.vstView.GetNodeLevel(lNode))) + FrontView.vstView.Text[lNode, 0, False];
        for var lColumn := 1 to Pred(FrontView.vstView.Header.Columns.Count) do begin
          var lEditText := '';
          FrontView.vstViewGetEditText(FrontView.vstView, lNode, lColumn, lEditText);
          lLine := lLine + #9 + FrontView.vstView.Text[lNode, lColumn, False] + #9 + lEditText;
        end;
        lLines.Add(lLine);
      end;
    end;
    lTmp := xeTestSwitches.ViewTextFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.ViewTextFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
    AddMessage(Format('[Test View Text] %d rows written to %s', [lLines.Count, xeTestSwitches.ViewTextFile]));
  finally
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.DoTestMemos;
var
  lLines : TStringList;

  function B(aValue: Boolean): string;
  begin
    Result := BoolToStr(aValue, True);
  end;

  function WindowClassName(aControl: TWinControl): string;
  var
    lName : array[0..255] of Char;
  begin
    SetString(Result, lName, GetClassName(aControl.Handle, lName, Length(lName)));
  end;

  function WindowClassState(const aName: string): string;
  var
    lClass : TWndClassEx;
  begin
    FillChar(lClass, SizeOf(lClass), 0);
    lClass.cbSize := SizeOf(lClass);
    if GetClassInfoEx(HInstance, PChar(aName), lClass) then
      Result := Format('registered extra %d', [lClass.cbWndExtra])
    else
      Result := 'not registered';
  end;

  function HandlerName(const aMethod: TMethod): string;
  begin
    if not Assigned(aMethod.Code) then
      Exit('-');
    Result := '?';
    if Assigned(aMethod.Data) then
      Result := string(TObject(aMethod.Data).MethodName(aMethod.Code));
  end;

  procedure Describe(const aName: string; aMemo: TSynMemo);
  begin
    aMemo.HandleNeeded;
    var lHighlighter: string := '-';
    if Assigned(aMemo.Highlighter) then
      lHighlighter := aMemo.Highlighter.ClassName;
    var lPopup: string := '-';
    if Assigned(aMemo.PopupMenu) then
      lPopup := aMemo.PopupMenu.Name;
    lLines.Add(aName + #9'class ' + aMemo.ClassName + ' window ' + WindowClassName(aMemo) + ' name ' + aMemo.Name +
      ' owner ' + aMemo.Owner.Name + ' parent ' + aMemo.Parent.Name + ' visible ' + B(aMemo.Visible));
    lLines.Add(aName + Format(#9'align %d withmargins %s margins %d %d %d %d bounds %d %d %d %d taborder %d tabstop %s ppi %d',
      [Ord(aMemo.Align), B(aMemo.AlignWithMargins), aMemo.Margins.Left, aMemo.Margins.Top, aMemo.Margins.Right,
       aMemo.Margins.Bottom, aMemo.Left, aMemo.Top, aMemo.Width, aMemo.Height, aMemo.TabOrder, B(aMemo.TabStop),
       aMemo.CurrentPPI]));
    lLines.Add(aName + Format(#9'font %s height %d charset %d color %.8x style %d parentfont %s parentcolor %s color %.8x',
      [aMemo.Font.Name, aMemo.Font.Height, aMemo.Font.Charset, Cardinal(aMemo.Font.Color), Byte(aMemo.Font.Style),
       B(aMemo.ParentFont), B(aMemo.ParentColor), Cardinal(aMemo.Color)]));
    lLines.Add(aName + Format(#9'readonly %s scrollbars %d wordwrap %s hideselection %s wanttabs %s wantreturns %s border %d popup %s',
      [B(aMemo.ReadOnly), Ord(aMemo.ScrollBars), B(aMemo.WordWrap), B(aMemo.HideSelection), B(aMemo.WantTabs),
       B(aMemo.WantReturns), Ord(aMemo.BorderStyle), lPopup]));
    lLines.Add(aName + Format(#9'gutter %s %d rightedge %d highlighter %s doublebuffered %s modified %s',
      [B(aMemo.Gutter.Visible), aMemo.Gutter.Width, aMemo.RightEdge, lHighlighter, B(aMemo.DoubleBuffered), B(aMemo.Modified)]));
    var lFirst: string := '';
    if aMemo.Lines.Count > 0 then
      lFirst := aMemo.Lines[0];
    lLines.Add(aName + #9'first line ' + IntToStr(Length(lFirst)) + ' chars ' + lFirst.Substring(0, 10));
    lLines.Add(aName + #9'events dblclick ' + HandlerName(TMethod(aMemo.OnDblClick)) + ' keydown ' + HandlerName(TMethod(aMemo.OnKeyDown)) +
      ' keypress ' + HandlerName(TMethod(aMemo.OnKeyPress)) + ' keyup ' + HandlerName(TMethod(aMemo.OnKeyUp)) +
      ' mouseup ' + HandlerName(TMethod(aMemo.OnMouseUp)) + ' change ' + HandlerName(TMethod(aMemo.OnChange)));
    var lVert: TScrollInfo;
    var lHorz: TScrollInfo;
    FillChar(lVert, SizeOf(lVert), 0);
    lVert.cbSize := SizeOf(lVert);
    lVert.fMask := SIF_ALL;
    lHorz := lVert;
    GetScrollInfo(aMemo.Handle, SB_VERT, lVert);
    GetScrollInfo(aMemo.Handle, SB_HORZ, lHorz);
    var lOrigin: TDisplayCoord;
    lOrigin.Column := 1;
    lOrigin.Row := 1;
    var lPixel := aMemo.RowColumnToPixels(lOrigin);
    lLines.Add(aName + Format(#9'native vscroll %d %d %d %d hscroll %d %d %d %d topline %d leftchar %d linesinwindow %d charsinwindow %d charwidth %d lineheight %d origin %d %d client %d %d',
      [lVert.nMin, lVert.nMax, Integer(lVert.nPage), lVert.nPos, lHorz.nMin, lHorz.nMax, Integer(lHorz.nPage), lHorz.nPos,
       aMemo.TopLine, aMemo.LeftChar, aMemo.LinesInWindow, aMemo.CharsInWindow, aMemo.CharWidth, aMemo.LineHeight,
       lPixel.X, lPixel.Y, aMemo.ClientWidth, aMemo.ClientHeight]));
  end;

  procedure PlainMemo(const aName: string; aMemo: Vcl.StdCtrls.TMemo);
  begin
    aMemo.Lines.Add('probe one');
    aMemo.Lines.Add('probe two');
    lLines.Add(aName + Format(#9'class %s window %s lines %d textlength %d text %s',
      [aMemo.ClassName, WindowClassName(aMemo), aMemo.Lines.Count, GetWindowTextLength(aMemo.Handle),
       string(aMemo.Text).Replace(#13#10, '|')]));
  end;

begin
  lLines := TStringList.Create;
  try
    ForceDirectories(xeTestSwitches.MemosDir);
    try
      lLines.Add('start'#9'TMemo ' + WindowClassState('TMemo') + ' TSynMemo ' + WindowClassState('TSynMemo') +
        ' messages handle ' + B(mmoMessages.HandleAllocated) + ' info handle ' + B(Memo1.HandleAllocated));

      var lForm := TForm.CreateNew(nil);
      try
        var lMemo := Vcl.StdCtrls.TMemo.Create(lForm);
        lMemo.Parent := lForm;
        PlainMemo('vcl', lMemo);
      finally
        lForm.Free;
      end;

      var lAnalyzer := TfrmLogAnalyzer.Create(nil);
      try
        PlainMemo('loganalyzer', lAnalyzer.memoText);
      finally
        lAnalyzer.Free;
      end;

      Describe('messages', mmoMessages);
      lLines.Add('messages'#9'filled ' + B(mmoMessages.Lines.Count > 0));
      Describe('info', Memo1);
      lLines.Add('info'#9'lines ' + IntToStr(Memo1.Lines.Count));
      TFile.WriteAllBytes(TPath.Combine(xeTestSwitches.MemosDir, 'info.txt'), TEncoding.UTF8.GetBytes(Memo1.Lines.Text));

      var lScript := TfrmScript.Create(nil);
      try
        Describe('script', lScript.Editor);
        lScript.Editor.Lines.Text := 'unit A;'#13#10'end.';
        lLines.Add('script'#9'lines ' + IntToStr(lScript.Editor.Lines.Count) + ' text ' + lScript.Editor.Lines.Text.Replace(#13#10, '|'));
      finally
        lScript.Free;
      end;

      var lView := TfrmViewElements.Create(nil);
      try
        lView.Settings := Settings;
        lView.AddElement(Files[High(Files)].Elements[0], False, False);
        var lViewMemo := lView.pcView.Pages[0].Controls[0] as TSynMemo;
        Describe('view', lViewMemo);
        lLines.Add('view'#9'lines ' + IntToStr(lViewMemo.Lines.Count));
      finally
        lView.Free;
      end;

      lLines.Add('end'#9'TMemo ' + WindowClassState('TMemo') + ' TSynMemo ' + WindowClassState('TSynMemo'));
    except
      on E: Exception do
        lLines.Add('exception'#9 + E.ClassName + ': ' + E.Message);
    end;
    lLines.WriteBOM := False;
    lLines.SaveToFile(TPath.Combine(xeTestSwitches.MemosDir, 'report.txt'), TEncoding.UTF8);
  finally
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.DoTestWhatsNew;

  function CharColors(aEdit: TJvRichEdit; const aText: string): string;
  var
    lFormat : TCharFormat2;
  begin
    var lAt := aEdit.FindText(aText, 0, MaxInt, [stMatchCase]);
    if lAt < 0 then
      Exit('<not found>');
    aEdit.SelStart := lAt;
    aEdit.SelLength := 1;
    FillChar(lFormat, SizeOf(lFormat), 0);
    lFormat.cbSize := SizeOf(lFormat);
    lFormat.dwMask := CFM_COLOR or CFM_BACKCOLOR or CFM_FACE or CFM_LINK;
    aEdit.Perform(EM_GETCHARFORMAT, SCF_SELECTION, LPARAM(@lFormat));
    aEdit.SelLength := 0;
    Result := Format('text %.6x%s back %.6x%s font %s%s', [lFormat.crTextColor,
      IfThen(lFormat.dwEffects and CFE_AUTOCOLOR <> 0, ' auto', ''), lFormat.crBackColor,
      IfThen(lFormat.dwEffects and CFE_AUTOBACKCOLOR <> 0, ' auto', ''), string(lFormat.szFaceName),
      IfThen(lFormat.dwEffects and CFE_LINK <> 0, ' link', '')]);
  end;

  procedure Render(aEdit: TJvRichEdit; aFirst: Integer; aBackground: TColor; const aFile: string);
  var
    lRange : TFormatRange;
  begin
    var lBitmap := Vcl.Graphics.TBitmap.Create;
    try
      lBitmap.PixelFormat := pf24bit;
      lBitmap.SetSize(aEdit.ClientWidth, aEdit.ClientHeight);
      lBitmap.Canvas.Brush.Color := aBackground;
      lBitmap.Canvas.FillRect(Rect(0, 0, lBitmap.Width, lBitmap.Height));
      FillChar(lRange, SizeOf(lRange), 0);
      lRange.hdc := lBitmap.Canvas.Handle;
      lRange.hdcTarget := lRange.hdc;
      lRange.rc := Rect(0, 0, MulDiv(lBitmap.Width, 1440, GetDeviceCaps(lRange.hdc, LOGPIXELSX)),
        MulDiv(lBitmap.Height, 1440, GetDeviceCaps(lRange.hdc, LOGPIXELSY)));
      lRange.rcPage := lRange.rc;
      lRange.chrg.cpMin := aFirst;
      lRange.chrg.cpMax := -1;
      aEdit.Perform(EM_FORMATRANGE, 1, LPARAM(@lRange));
      aEdit.Perform(EM_FORMATRANGE, 0, 0);
      var lPng := TPngImage.Create;
      try
        lPng.Assign(lBitmap);
        lPng.SaveToFile(aFile);
      finally
        lPng.Free;
      end;
    finally
      lBitmap.Free;
    end;
  end;

var
  lForm  : TfrmRichEdit;
  lLines : TStringList;
begin
  lForm := nil;
  for var i := 0 to Pred(tbsWhatsNew.ControlCount) do
    if tbsWhatsNew.Controls[i] is TfrmRichEdit then
      lForm := TfrmRichEdit(tbsWhatsNew.Controls[i]);
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit What''s New render probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# per style: whether it was set, the active style, the style''s edit colours, clWindow / clWindowText as the process resolves them, ' +
      'the background the RichEdit paints, and the colours of a body, a code, a heading and a link character');
    ForceDirectories(xeTestSwitches.WhatsNewDir);
    if not Assigned(lForm) then
      lLines.Add('# NO WHAT''S NEW FORM')
    else begin
      var lStyles := TStringList.Create;
      try
        lStyles.Delimiter := ',';
        lStyles.StrictDelimiter := True;
        lStyles.DelimitedText := xeTestSwitches.WhatsNewStyles;
        if lStyles.Count = 0 then
          lStyles.Add(TStyleManager.ActiveStyle.Name);
        for var lStyle in lStyles do begin
          var lSet := TStyleManager.TrySetStyle(lStyle, False);
          for var lPump := 1 to 10 do
            Application.ProcessMessages;
          var lEdit := lForm.reMain;
          lEdit.HandleNeeded;
          var lBackground := TColor(lEdit.Perform(EM_SETBKGNDCOLOR, 0, 0));
          lEdit.Perform(EM_SETBKGNDCOLOR, 0, lBackground);
          var lName := lStyle.Replace(' ', '_');
          Render(lEdit, 0, ColorToRGB(lBackground), TPath.Combine(xeTestSwitches.WhatsNewDir, lName + '-top.png'));
          var lAt := lEdit.FindText('What''s New in xEdit 4.1.5r?', 0, MaxInt, [stMatchCase]);
          if lAt >= 0 then
            Render(lEdit, lAt, ColorToRGB(lBackground), TPath.Combine(xeTestSwitches.WhatsNewDir, lName + '-415r.png'));
          lAt := lEdit.FindText('https://moiman100', 0, MaxInt, [stMatchCase]);
          if lAt >= 0 then
            Render(lEdit, lEdit.Perform(EM_LINEINDEX, lEdit.Perform(EM_LINEFROMCHAR, lAt, 0), 0), ColorToRGB(lBackground),
              TPath.Combine(xeTestSwitches.WhatsNewDir, lName + '-link.png'));
          lLines.Add(Format('%s set=%s active=%s custom=%s scedit=%.6x edittext=%.6x window=%.6x windowtext=%.6x ' +
            'background=%.6x body=[%s] code=[%s] heading=[%s] link=[%s]', [lStyle,
            BoolToStr(lSet, True), TStyleManager.ActiveStyle.Name, BoolToStr(TStyleManager.IsCustomStyleActive, True),
            ColorToRGB(StyleServices.GetStyleColor(scEdit)), ColorToRGB(StyleServices.GetStyleFontColor(sfEditBoxTextNormal)),
            ColorToRGB(clWindow), ColorToRGB(clWindowText),
            ColorToRGB(lBackground), CharColors(lEdit, 'If you share your mods'), CharColors(lEdit, 'ElminsterAU'),
            CharColors(lEdit, 'Request for Mod Authors'), CharColors(lEdit, 'https://moiman100')]));
        end;
      finally
        lStyles.Free;
      end;
    end;
    lLines.SaveToFile(TPath.Combine(xeTestSwitches.WhatsNewDir, 'report.txt'), TEncoding.UTF8);
    AddMessage(Format('[Test What''s New] %d lines written to %s', [lLines.Count, xeTestSwitches.WhatsNewDir]));
  finally
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.DoTestViewTree;
const
  cFlagChars: array[TwbConflictNodeFlag] of Char = ('D', 'I', 'U', 'S', 'A', 'P', 'E');
var
  lLines   : TStringList;
  lList    : TStringList;
  lRecords : TDynMainRecords;
  lTmp     : string;

  function FindRecord(const aFormID: string): IwbMainRecord;
  begin
    Result := nil;
    var lParts := Trim(aFormID).Split(['@']);
    if (Length(lParts) = 2) and SameText(lParts[0], 'HEADER') then begin
      for var i := High(Files) downto Low(Files) do
        if SameText(Files[i].FileName, lParts[1]) then
          Exit(Files[i].Header);
      raise Exception.Create('no module ' + lParts[1]);
    end;
    var lFormID := TwbFormID.FromStr(lParts[0]);
    for var i := High(Files) downto Low(Files) do
      if (Length(lParts) = 1) or SameText(Files[i].FileName, lParts[1]) then begin
        Result := Files[i].RecordByFormID[lFormID, True, True];
        if Assigned(Result) then
          Exit;
      end;
    raise Exception.Create('no record ' + aFormID);
  end;

  function Cells(aDatas: PViewNodeDatas): string;
  begin
    Result := '';
    for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do begin
      var lFlags := '';
      for var lFlag := Low(TwbConflictNodeFlag) to High(TwbConflictNodeFlag) do
        if lFlag in aDatas[i].ViewNodeFlags then
          lFlags := lFlags + cFlagChars[lFlag];
      Result := Result + #9 + IfThen(Assigned(aDatas[i].Element), 'E', '-') + ':' +
        wbNameConflictThis[aDatas[i].ConflictThis] + ':' + lFlags;
    end;
  end;

  function Path(aNode: PVirtualNode): string;
  begin
    Result := '';
    while Assigned(aNode) and (aNode <> FrontView.vstView.RootNode) do begin
      if Result = '' then
        Result := IntToStr(aNode.Index)
      else
        Result := IntToStr(aNode.Index) + '.' + Result;
      aNode := aNode.Parent;
    end;
  end;

  procedure Build(const aRecords: TDynMainRecords);
  begin
    var lLoaderDone := xeContext.LoaderDone;
    if xeTestSwitches.ViewTreeLoading then
      xeContext.LoaderDone := False;
    try
      DoSetActiveRecord(IwbMainRecord(nil));
      if Length(aRecords) = 1 then
        DoSetActiveRecord(aRecords[0], True)
      else
        DoSetActiveRecord(aRecords);
      if xeTestSwitches.ViewTreeReset then
        FrontView.ResetActiveTree;
    finally
      xeContext.LoaderDone := lLoaderDone;
    end;
  end;

  procedure FocusProbe(aEntry: Integer; const aRecords: TDynMainRecords);
  var
    lNodes    : TArray<PVirtualNode>;
    lPaths    : TArray<string>;
    lColumns  : TArray<Integer>;
    lElements : TArray<IwbElement>;
  begin
    for var lNode in FrontView.vstView.Nodes(False) do
      lNodes := lNodes + [lNode];
    var lStep := Max(1, Length(lNodes) div xeTestSwitches.ViewTreeFocus);
    var lIndex := 0;
    while lIndex <= High(lNodes) do begin
      var lNode := lNodes[lIndex];
      var lDatas: PViewNodeDatas := FrontView.ViewCells(lNode);
      var lParent: PViewNodeDatas;
      if lNode.Parent = FrontView.vstView.RootNode then
        lParent := @FrontView.ActiveRecords[0]
      else
        lParent := FrontView.ViewCells(lNode.Parent);
      for var c := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do begin
        var lElement := lDatas[c].Element;
        if not Assigned(lElement) and Assigned(lParent) then
          lElement := wbConflictCellElement(lParent[c], lNode.Index);
        if Assigned(lElement) then begin
          lPaths := lPaths + [Path(lNode)];
          lColumns := lColumns + [c];
          lElements := lElements + [lElement];
        end;
      end;
      Inc(lIndex, lStep);
    end;
    for var k := Low(lElements) to High(lElements) do begin
      FrontView.ViewFocusedElement := lElements[k];
      FrontView.NodeForViewFocusedElement := nil;
      FrontView.ColumnForViewFocusedElement := NoColumn;
      Build(aRecords);
      var lFound := 'none';
      if Assigned(FrontView.NodeForViewFocusedElement) then
        lFound := Path(FrontView.NodeForViewFocusedElement);
      lLines.Add(Format('# focus %d'#9'%s'#9'%d'#9'%s'#9'%d', [aEntry, lPaths[k], lColumns[k], lFound, FrontView.ColumnForViewFocusedElement]));
    end;
    FrontView.ViewFocusedElement := nil;
    FrontView.NodeForViewFocusedElement := nil;
    FrontView.ColumnForViewFocusedElement := NoColumn;
  end;

  procedure HeldMemory(out aBytes, aBlocks: Int64);
  var
    lState : TMemoryManagerState;
  begin
    GetMemoryManagerState(lState);
    aBytes := lState.TotalAllocatedMediumBlockSize + lState.TotalAllocatedLargeBlockSize;
    aBlocks := lState.AllocatedMediumBlockCount + lState.AllocatedLargeBlockCount;
    for var i := Low(lState.SmallBlockTypeStates) to High(lState.SmallBlockTypeStates) do begin
      Inc(aBytes, Int64(lState.SmallBlockTypeStates[i].AllocatedBlockCount) * lState.SmallBlockTypeStates[i].UseableBlockSize);
      Inc(aBlocks, lState.SmallBlockTypeStates[i].AllocatedBlockCount);
    end;
{$IFDEF CPUX64}
    Inc(aBytes, wbSmallBlockBytesInUse + wbLargeBlockBytesInUse);
{$ENDIF}
  end;

  procedure TimeProbe(aEntry: Integer; const aRecords: TDynMainRecords);
  var
    lTicks   : TArray<Int64>;
    lBytes0  : Int64;
    lBlocks0 : Int64;
    lBytes1  : Int64;
    lBlocks1 : Int64;
  begin
    DoSetActiveRecord(IwbMainRecord(nil));
    HeldMemory(lBytes0, lBlocks0);
    Build(aRecords);
    HeldMemory(lBytes1, lBlocks1);
    for var k := 1 to xeTestSwitches.ViewTreeTime do begin
      var lWatch := TStopwatch.StartNew;
      Build(aRecords);
      lTicks := lTicks + [lWatch.ElapsedTicks];
    end;
    TArray.Sort<Int64>(lTicks);
    lLines.Add(Format('# time %d'#9'min %.3f ms'#9'median %.3f ms'#9'held %d bytes %d blocks',
      [aEntry, lTicks[0] * 1000 / TStopwatch.Frequency, lTicks[Length(lTicks) div 2] * 1000 / TStopwatch.Frequency,
       lBytes1 - lBytes0, lBlocks1 - lBlocks0]));
  end;

  function RootLine: string;
  begin
    Result := wbNameConflictAll[FrontView.ActiveRecords[0].ConflictAll] + Cells(@FrontView.ActiveRecords[0]);
  end;

  procedure Collapsed(aEntry: Integer);
  begin
    var lCount := 0;
    var lPaths := '';
    for var lNode in FrontView.vstView.Nodes(False) do
      if FrontView.vstView.HasChildren[lNode] and not FrontView.vstView.Expanded[lNode] then begin
        Inc(lCount);
        lPaths := lPaths + ' ' + Path(lNode);
      end;
    lLines.Add(Format('# collapsed %d'#9'%d'#9'%s', [aEntry, lCount, Trim(lPaths)]));
  end;

  procedure WalkProbe(aEntry: Integer);
  var
    lRecord       : IwbMainRecord;
    lConflictAll  : TConflictAll;
    lConflictThis : TConflictThis;
  begin
    var lBuilt := FrontView.ViewTree.IsStale;
    for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Supports(FrontView.ActiveRecords[i].Element, IwbMainRecord, lRecord) then
        FrontNav.ConflictLevelForMainRecord(lRecord, lConflictAll, lConflictThis);
    lLines.Add(Format('# treestale %d'#9'%s'#9'%s', [aEntry, BoolToStr(lBuilt, True), BoolToStr(FrontView.ViewTree.IsStale, True)]));
  end;

  procedure IdleProbe(aEntry: Integer; const aRecords: TDynMainRecords);

    function RowLines: string;
    begin
      Result := '';
      for var lNode in FrontView.vstView.Nodes(False) do
        Result := Result + Path(lNode) + #9 + wbNameConflictAll[PViewNodeDatas(FrontView.ViewCells(lNode))[0].ConflictAll] + #9 +
          IfThen(FrontView.vstView.IsVisible[lNode], 'V', 'h') + Cells(FrontView.ViewCells(lNode)) + #10;
    end;

    procedure Pump;
    begin
      Application.ProcessMessages;
      UpdateActions;
    end;

    procedure Run(const aCase: string; const aHold, aRelease, aChange, aUndo: TProc);
    begin
      TFile.AppendAllText(xeTestSwitches.ViewTreeFile + '.progress', Format('%d'#9'idle %s', [aEntry, aCase]) + sLineBreak);
      Build(aRecords);
      var lGeneration := FrontView.ViewTreeGeneration;
      if Assigned(aHold) then
        aHold();
      aChange();
      Pump;
      var lHeld := FrontView.ViewTreeGeneration <> lGeneration;
      var lPage := pgMain.ActivePage.Name;
      if Assigned(aRelease) then begin
        aRelease();
        Pump;
      end;
      var lRebuilt := FrontView.ViewTreeGeneration <> lGeneration;
      var lShown := RowLines;
      Build(aRecords);
      var lFresh := lShown = RowLines;
      if Assigned(aUndo) then
        aUndo();
      lLines.Add(Format('# idle %d'#9'%s'#9'held %s'#9'rebuilt %s'#9'fresh %s'#9'page %s',
        [aEntry, aCase, BoolToStr(lHeld, True), BoolToStr(lRebuilt, True), BoolToStr(lFresh, True), lPage]));
    end;

  var
    lEdited : IwbMainRecord;
  begin
    var lOptionsWith: TProc<string, TColor> :=
      procedure(aFlip: string; aColor: TColor)
      begin
        TestHost.TestViewOptionsFlip := aFlip;
        TestHost.TestViewOptionsColor := aColor;
        TestHost.TestViewModalAnswer.Enabled := True;
        try
          mniNavOptionsClick(nil);
        finally
          TestHost.TestViewModalAnswer.Enabled := False;
          TestHost.TestViewOptionsFlip := '';
          TestHost.TestViewOptionsColor := clNone;
        end;
      end;
    var lOptions: TProc :=
      procedure
      begin
        lOptionsWith('cbHideIgnored', clNone);
      end;
    var lBenign: TProc :=
      procedure
      begin
        lOptionsWith('cbCollapseBenignArray', clNone);
      end;
    var lToggle: TProc :=
      procedure
      begin
        FrontNav.ConflictView.QuickShowConflicts := not FrontNav.ConflictView.QuickShowConflicts;
      end;
    var lSetHeaderStates: TProc<THeaderStates> :=
      procedure(aStates: THeaderStates)
      begin
        var lField := TRttiContext.Create.GetType(FrontView.vstView.Header.ClassType).GetField('FStates');
        if not Assigned(lField) then
          raise Exception.Create('no RTTI for the header''s FStates');
        lField.SetValue(FrontView.vstView.Header, TValue.From<THeaderStates>(aStates));
      end;
    Run('quiet', nil, nil, procedure begin end, nil);
    Run('options', nil, nil, lOptions, lOptions);
    Run('view input', nil, nil, lToggle, lToggle);
    for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if not Assigned(lEdited) and Supports(FrontView.ActiveRecords[i].Element, IwbMainRecord, lEdited) then
        if not lEdited.IsEditable or lEdited.IsMaster then
          lEdited := nil;
    if Assigned(lEdited) then begin
      var lEditorID := lEdited.EditorID;
      Run('edit', nil, nil,
        procedure begin lEdited.EditorID := lEditorID + 'Idle' end,
        procedure begin lEdited.EditorID := lEditorID end);
    end else
      lLines.Add(Format('# idle %d'#9'edit'#9'skipped: no editable override shown', [aEntry]));
    if aEntry = 1 then
      Run('file', nil, nil, procedure begin AddNewFileName(Format('xeIdleProbe%d.esp', [aEntry]), False, False) end, nil);
    var lHeld: TArray<TPair<string, TVirtualTreeStates>> := [
      TPair<string, TVirtualTreeStates>.Create('tsEditing', [tsEditing]),
      TPair<string, TVirtualTreeStates>.Create('tsEditPending', [tsEditPending]),
      TPair<string, TVirtualTreeStates>.Create('tsVCLDragging', [tsVCLDragging]),
      TPair<string, TVirtualTreeStates>.Create('tsVCLDragPending', [tsVCLDragPending]),
      TPair<string, TVirtualTreeStates>.Create('tsOLEDragging', [tsOLEDragging]),
      TPair<string, TVirtualTreeStates>.Create('tsOLEDragPending', [tsOLEDragPending])];
    for var lPair in lHeld do
      Run('held ' + lPair.Key,
        procedure begin FrontView.vstView.TreeStates := FrontView.vstView.TreeStates + lPair.Value end,
        procedure begin FrontView.vstView.TreeStates := FrontView.vstView.TreeStates - lPair.Value end,
        lToggle, lToggle);
    Run('held nav tsVCLDragging',
      procedure begin FrontNav.vstNav.TreeStates := FrontNav.vstNav.TreeStates + [tsVCLDragging] end,
      procedure begin FrontNav.vstNav.TreeStates := FrontNav.vstNav.TreeStates - [tsVCLDragging] end,
      lToggle, lToggle);
    for var lHeader in [hsDragging, hsColumnWidthTracking] do
      Run('held header ' + GetEnumName(TypeInfo(THeaderState), Ord(lHeader)),
        procedure begin lSetHeaderStates(FrontView.vstView.Header.States + [lHeader]) end,
        procedure begin lSetHeaderStates(FrontView.vstView.Header.States - [lHeader]) end,
        lToggle, lToggle);
    Run('held pnlClient disabled',
      procedure begin pnlClient.Enabled := False end,
      procedure begin pnlClient.Enabled := True end,
      lToggle, lToggle);
    Run('held loading',
      procedure begin xeContext.LoaderDone := False end,
      procedure begin xeContext.LoaderDone := True end,
      lToggle, lToggle);
    Run('held other page',
      procedure begin pgMain.ActivePage := tbsMessages end,
      procedure begin pgMain.ActivePage := tbsView end,
      lToggle, lToggle);
    lHeld := [
      TPair<string, TVirtualTreeStates>.Create('tsLeftButtonDown', [tsLeftButtonDown]),
      TPair<string, TVirtualTreeStates>.Create('tsMiddleButtonDown', [tsMiddleButtonDown]),
      TPair<string, TVirtualTreeStates>.Create('tsRightButtonDown', [tsRightButtonDown])];
    for var lPair in lHeld do
      Run('held ' + lPair.Key,
        procedure begin FrontView.vstView.TreeStates := FrontView.vstView.TreeStates + lPair.Value end,
        procedure begin FrontView.vstView.TreeStates := FrontView.vstView.TreeStates - lPair.Value end,
        lToggle, lToggle);
    Run('held script running',
      procedure begin ScriptRunning := True end,
      procedure begin ScriptRunning := False end,
      lToggle, lToggle);
    Run('held view expanding',
      procedure begin FrontView.RebuildingViewTree := True end,
      procedure begin FrontView.RebuildingViewTree := False end,
      lToggle, lToggle);
    Run('options collapse benign array', nil, nil, lBenign, lBenign);
    TFile.AppendAllText(xeTestSwitches.ViewTreeFile + '.progress', Format('%d'#9'idle colour', [aEntry]) + sLineBreak);
    Build(aRecords);
    if FrontView.ViewHeaderConflictAll >= caNoConflict then begin
      var lConflictAll := FrontView.ViewHeaderConflictAll;
      var lColor := wbColorConflictAll[lConflictAll];
      lOptionsWith('', lColor xor $00404040);
      Pump;
      var lExpected := wbLighter(ConflictAllToColor(lConflictAll), 0.85);
      lLines.Add(Format('# idle %d'#9'colour %s'#9'header %s', [aEntry, wbNameConflictAll[lConflictAll],
        BoolToStr(FrontView.vstView.Header.Background = lExpected, True)]));
      lOptionsWith('', lColor);
    end else
      lLines.Add(Format('# idle %d'#9'colour'#9'skipped: no header verdict colour', [aEntry]));
    Build(aRecords);
  end;

  procedure PopupProbe(aEntry: Integer);
  begin
    var lRow := 0;
    for var lNode in FrontView.vstView.Nodes(False) do begin
      if lNode.Parent <> FrontView.vstView.RootNode then
        Continue;
      var lCells: PViewNodeDatas := FrontView.ViewCells(lNode);
      var lName: string := '-';
      if Assigned(lCells) and Assigned(lCells[0].Element) then
        lName := lCells[0].Element.Name;
      FrontView.vstViewFocusedNode := lNode;
      FrontView.vstView.FocusedColumn := 1;
      var lResult: string;
      try
        pmuViewPopup(Self);
        lResult := 'Remove visible ' + BoolToStr(mniViewRemove.Visible, True);
      except
        on E: Exception do
          lResult := 'RAISED ' + E.ClassName + ': ' + E.Message;
      end;
      lLines.Add(Format('# popup %d'#9'row %d'#9'%s'#9'%s', [aEntry, lRow, lName, lResult]));
      Inc(lRow);
    end;
  end;

  procedure RemoveProbe(aEntry: Integer);
  var
    lRecord : IwbMainRecord;
  begin
    lRecord := FrontView.ActiveRecord;
    if not Assigned(lRecord) and (Length(FrontView.ActiveRecords) > 0) then
      Supports(FrontView.ActiveRecords[High(FrontView.ActiveRecords)].Element, IwbMainRecord, lRecord);
    if not Assigned(lRecord) or not lRecord.IsRemovable then begin
      lLines.Add(Format('# remove %d'#9'skipped: no removable record shown', [aEntry]));
      Exit;
    end;
    var lName := lRecord.Name;
    lRecord.Remove;
    lLines.Add(Format('# remove %d'#9'%s'#9'file %s'#9'stale %s'#9'due %s', [aEntry, lName,
      IfThen(Assigned(lRecord._File), 'kept', 'nil'), BoolToStr(Assigned(FrontView.ViewTree) and FrontView.ViewTree.IsStale, True),
      BoolToStr(FrontView.ViewRefreshDue, True)]));
    try
      FrontView.ResetActiveTree;
      var lShown: string := '-';
      if Assigned(FrontView.ActiveRecord) then
        if FrontView.ActiveRecord.Equals(lRecord) then
          lShown := 'the removed record'
        else
          lShown := FrontView.ActiveRecord.Name;
      var lRemovedColumn := False;
      for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
        if Assigned(FrontView.ActiveRecords[i].Element) and FrontView.ActiveRecords[i].Element.Equals(lRecord) then
          lRemovedColumn := True;
      lLines.Add(Format('# remove %d'#9'reset'#9'shown %s'#9'%d columns'#9'removed record in a column %s',
        [aEntry, lShown, Length(FrontView.ActiveRecords), BoolToStr(lRemovedColumn, True)]));
    except
      on E: Exception do
        lLines.Add(Format('# remove %d'#9'reset'#9'%s: %s', [aEntry, E.ClassName, E.Message]));
    end;
  end;

  procedure FloorProbe(aEntry: Integer; const aRecords: TDynMainRecords);
  begin
    var lHeaderRows := FrontView.ActiveRecords[0].Container.AdditionalElementCount;
    var lEdits := 0;
    if xeContext.BeginInternalEdit(True) then try
      for var lNode in FrontView.vstView.Nodes(False) do begin
        if FrontView.vstView.HasChildren[lNode] then
          Continue;
        var lTop := lNode;
        while lTop.Parent <> FrontView.vstView.RootNode do
          lTop := lTop.Parent;
        if Integer(lTop.Index) < lHeaderRows then
          Continue;
        var lDatas: PViewNodeDatas := FrontView.ViewCells(lNode);
        if not Assigned(lDatas[0].Element) then
          Continue;
        var lValue := lDatas[0].Element.EditValue;
        for var c := Succ(Low(FrontView.ActiveRecords)) to High(FrontView.ActiveRecords) do
          if Assigned(lDatas[c].Element) and (lDatas[c].Element.EditValue <> lValue) then begin
            lDatas[c].Element.EditValue := lValue;
            Inc(lEdits);
          end;
      end;
    finally
      wbEndInternalEdit;
    end;
    lLines.Add(Format('# floor %d'#9'edits'#9'%d', [aEntry, lEdits]));
    lLines.Add(Format('# floor %d'#9'before'#9'%s', [aEntry, RootLine]));
    FrontView.ResetActiveTree;
    lLines.Add(Format('# floor %d'#9'reset'#9'%s', [aEntry, RootLine]));
    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(aRecords);
    lLines.Add(Format('# floor %d'#9'fresh'#9'%s', [aEntry, RootLine]));
  end;

  function Dominant(aBitmap: Vcl.Graphics.TBitmap; aLeft, aRight: Integer): string;
  begin
    var lCounts := TDictionary<TColor, Integer>.Create;
    try
      var lTotal := 0;
      for var y := 2 to aBitmap.Height - 3 do
        for var x := Max(aLeft, 0) to Min(aRight, aBitmap.Width - 1) do begin
          var lColor := aBitmap.Canvas.Pixels[x, y];
          var lCount := 0;
          lCounts.TryGetValue(lColor, lCount);
          lCounts.AddOrSetValue(lColor, lCount + 1);
          Inc(lTotal);
        end;
      var lBest: TColor := clNone;
      var lBestCount := 0;
      var lSecond: TColor := clNone;
      var lSecondCount := 0;
      for var lPair in lCounts do
        if lPair.Value > lBestCount then begin
          lSecond := lBest;
          lSecondCount := lBestCount;
          lBest := lPair.Key;
          lBestCount := lPair.Value;
        end else if lPair.Value > lSecondCount then begin
          lSecond := lPair.Key;
          lSecondCount := lPair.Value;
        end;
      if lTotal = 0 then
        Result := 'empty'
      else
        Result := Format('%.6x %d%% / %.6x %d%%', [ColorToRGB(lBest), lBestCount * 100 div lTotal, ColorToRGB(lSecond),
          lSecondCount * 100 div lTotal]);
    finally
      lCounts.Free;
    end;
  end;

  function PaintHeader(const aMode: string; aEntry: Integer): string;
  begin
    var lColumns := FrontView.vstView.Header.Columns;
    var lBitmap := Vcl.Graphics.TBitmap.Create;
    try
      lBitmap.PixelFormat := pf32bit;
      lBitmap.SetSize(lColumns.TotalWidth + 40, FrontView.vstView.Header.Height);
      lBitmap.Canvas.Brush.Color := $FF00FF;
      lBitmap.Canvas.FillRect(Rect(0, 0, lBitmap.Width, lBitmap.Height));
      lColumns.PaintHeader(lBitmap.Canvas, Rect(0, 0, lBitmap.Width, lBitmap.Height), Point(0, 0));
      lBitmap.SaveToFile(Format('%s.header%d-%s.bmp', [xeTestSwitches.ViewTreeFile, aEntry, StringReplace(aMode, ' ', '', [rfReplaceAll])]));
      Result := Format('%s'#9'themes %s'#9'background %.6x'#9'dark %s', [aMode, BoolToStr(tsUseThemes in FrontView.vstView.TreeStates, True),
        ColorToRGB(FrontView.vstView.Header.Background), BoolToStr(FrontView.ViewHeaderIsDark, True)]);
      for var c := 0 to Pred(lColumns.Count) do
        Result := Result + #9 + Dominant(lBitmap, lColumns[c].Left + 3, lColumns[c].Left + lColumns[c].Width - 4);
      Result := Result + #9'tail ' + Dominant(lBitmap, lColumns.TotalWidth + 3, lBitmap.Width - 4);
    finally
      lBitmap.Free;
    end;
  end;

  procedure HeaderProbe(aEntry: Integer);
  begin
    var lExpected := 'none';
    var lRoot := caUnknown;
    if Length(FrontView.ActiveRecords) > 0 then
      lRoot := FrontView.ActiveRecords[0].ConflictAll;
    if lRoot >= caNoConflict then
      lExpected := Format('%.6x', [ColorToRGB(wbLighter(ConflictAllToColor(lRoot), 0.85))]);
    for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      lExpected := lExpected + Format(' | %s text %.6x', [wbNameConflictThis[FrontView.ActiveRecords[i].ConflictThis],
        ColorToRGB(FrontView.ViewHeaderCaptionColor(FrontView.ActiveRecords[i].ConflictThis))]);
    var lHeightBefore := FrontView.vstView.Header.Height;
    var lFontColorBefore := FrontView.vstView.Header.Font.Color;
    var lOptions := FrontView.vstView.TreeOptions.PaintOptions;
    FrontView.vstView.TreeOptions.PaintOptions := lOptions - [toThemeAware];
    try
      lLines.Add(Format('# header %d'#9'%s'#9'expected %s'#9'style %s'#9'%s',
        [aEntry, wbNameConflictAll[lRoot], lExpected, TStyleManager.ActiveStyle.Name, PaintHeader('unthemed first', aEntry)]));
    finally
      FrontView.vstView.TreeOptions.PaintOptions := lOptions;
    end;
    lLines.Add(Format('# header %d'#9'%s'#9'expected %s'#9'style %s'#9'%s',
      [aEntry, wbNameConflictAll[lRoot], lExpected, TStyleManager.ActiveStyle.Name, PaintHeader('as is', aEntry)]));
    FrontView.vstView.TreeOptions.PaintOptions := lOptions - [toThemeAware];
    try
      lLines.Add(Format('# header %d'#9'%s'#9'expected %s'#9'style %s'#9'%s',
        [aEntry, wbNameConflictAll[lRoot], lExpected, TStyleManager.ActiveStyle.Name, PaintHeader('unthemed', aEntry)]));
    finally
      FrontView.vstView.TreeOptions.PaintOptions := lOptions;
    end;
    lLines.Add(Format('# header %d'#9'heights'#9'nav row %d header %d'#9'view header before %d after %d'#9'font colour before %.8x after %.8x',
      [aEntry, Integer(FrontNav.vstNav.DefaultNodeHeight), Integer(FrontNav.vstNav.Header.Height), Integer(lHeightBefore), Integer(FrontView.vstView.Header.Height),
      Cardinal(lFontColorBefore), Cardinal(FrontView.vstView.Header.Font.Color)]));
  end;

  procedure StyleProbe(const aStyles: string);

    function TreeHeights(const aName: string; aTree: TVirtualEditTree): string;
    begin
      aTree.HandleNeeded;
      var lNode := 'none';
      var lFirst := aTree.GetFirst;
      if Assigned(lFirst) then
        lNode := IntToStr(Integer(aTree.NodeHeight[lFirst]));
      Result := Format(#9'%s row %d node %s header %d roots %d', [aName, Integer(aTree.DefaultNodeHeight), lNode, Integer(aTree.Header.Height),
        Integer(aTree.RootNodeCount)]);
    end;

    function Heights: string;
    begin
      Result := TreeHeights('nav', FrontNav.vstNav) + TreeHeights('view', FrontView.vstView) + TreeHeights('weapon', vstSpreadSheetWeapon) +
        TreeHeights('armor', vstSpreadSheetArmor) + TreeHeights('ammo', vstSpreadSheetAmmo) + TreeHeights('referenced by', vstReferencedBy);
    end;

  begin
    lLines.Add('# style'#9'before'#9 + TStyleManager.ActiveStyle.Name + Heights);
    for var lStyle in aStyles.Split([',']) do begin
      var lSet := TStyleManager.TrySetStyle(lStyle, False);
      for var lPump := 1 to 20 do
        Application.ProcessMessages;
      lLines.Add('# style'#9'after'#9 + BoolToStr(lSet, True) + ' ' + TStyleManager.ActiveStyle.Name + Heights);
    end;
    SetDefaultNodeHeight(FrontNav.vstNav.DefaultNodeHeight + 8);
    lLines.Add('# style'#9'row height + 8'#9 + TStyleManager.ActiveStyle.Name + Heights);
  end;

  procedure ModalProbe(aEntry: Integer; const aRecord, aTarget, aSwitchTo: IwbMainRecord);

    procedure Restore;
    begin
      for var lRecord in [aRecord, aTarget] do
        if lRecord.IsEditable and not lRecord.IsMaster then begin
          lRecord.Assign(Low(Integer), lRecord.Master, False);
          lRecord.UpdateRefs;
        end;
    end;

    procedure SelectInNav;
    begin
      FrontNav.vstNav.ClearSelection;
      for var lRecord in [aRecord, aTarget] do begin
        var lNode := FrontNav.FindNodeForElement(lRecord);
        if not Assigned(lNode) then
          raise Exception.Create('no nav node for ' + lRecord.Name);
        FrontNav.vstNav.Selected[lNode] := True;
      end;
      if FrontView.tmrPendingSetActive.Enabled then
        FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
    end;

    function Digest(const aMainRecord: IwbMainRecord): string;
    begin
      var lText := '';
      for var i := 0 to Pred(aMainRecord.ElementCount) do
        lText := lText + aMainRecord.Elements[i].Name + '=' + aMainRecord.Elements[i].EditValue + #10;
      var lHash: Cardinal := 2166136261;
      for var lChar in lText do
        lHash := Cardinal((UInt64(lHash xor Ord(lChar)) * 16777619) and $FFFFFFFF);
      Result := Format('%d elements, %d chars, hash %.8x', [aMainRecord.ElementCount, Length(lText), lHash]);
    end;

    function Leaves(const aElement: IwbElement): string;
    var
      lContainer : IwbContainerElementRef;
    begin
      if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
        Result := '';
        for var i := 0 to Pred(lContainer.ElementCount) do
          if lContainer.Elements[i].Name <> 'Record Header' then
            Result := Result + Leaves(lContainer.Elements[i]);
      end else
        Result := aElement.Name + '=' + aElement.EditValue + '; ';
    end;

    procedure BeginGesture(const aName: string; aRow: PVirtualNode; aColumn: Integer; aSwitch: Boolean; out aDelay, aFocused: Integer);
    begin
      TFile.AppendAllText(xeTestSwitches.ViewTreeFile + '.progress', Format('%d'#9'%s', [aEntry, aName]) + sLineBreak);
      FrontView.vstViewFocusedNode := aRow;
      FrontView.vstView.FocusedColumn := aColumn;
      EditWarnOk := False;
      TestHost.TestViewModalGeneration := FrontView.ViewTreeGeneration;
      TestHost.TestViewModalSeen := '';
      aDelay := ViewOptions.ShowDelay;
      if aSwitch then begin
        ViewOptions.ShowDelay := 50;
        FrontView.SetActiveRecord(aSwitchTo);
      end;
      aFocused := FrontView.vstView.FocusedColumn;
      TestHost.TestViewModalAnswer.Enabled := True;
    end;

    procedure EndGesture(const aName, aResult: string; aDelay, aFocused: Integer);
    begin
      TestHost.TestViewModalAnswer.Enabled := False;
      FrontView.tmrPendingSetActive.Enabled := False;
      ViewOptions.ShowDelay := aDelay;
      EditWarnOk := True;
      if FrontView.vstView.IsEditing then
        FrontView.vstView.CancelEditNode;
      FrontView.ViewFocusedElement := nil;
      FrontView.EditFocusedViewElement := False;
      var lShown: string := '-';
      if (Length(FrontView.ActiveRecords) > 0) and Assigned(FrontView.ActiveRecords[0].Element) then
        lShown := FrontView.ActiveRecords[0].Element.Name;
      lLines.Add(Format('# modal %d'#9'%s'#9'column %d'#9'dialogs%s'#9'%s'#9'shows %s',
        [aEntry, aName, aFocused, TestHost.TestViewModalSeen, aResult, lShown]));
    end;

    procedure Run(const aName: string; aSwitch, aCopy: Boolean);
    begin
      if not xeTestSwitches.ViewTreeProtected and (xeTestSwitches.ViewTreeMasters = '') then
        Restore;
      if aCopy then
        SelectInNav;
      Build([aRecord]);
      var lRow: PVirtualNode := nil;
      for var lNode in FrontView.vstView.Nodes(False) do
        if (lNode.Parent = FrontView.vstView.RootNode) and Assigned(FrontView.ViewCells(lNode)[0].Element) and
           FrontView.ViewCells(lNode)[0].Element.Name.StartsWith('EDID') then begin
          lRow := lNode;
          Break;
        end;
      if not Assigned(lRow) then begin
        lLines.Add(Format('# modal %d'#9'%s'#9'no EDID row', [aEntry, aName]));
        Exit;
      end;
      var lTargetBefore := Digest(aTarget) + ', modified ' + BoolToStr(aTarget.Modified, True);
      var lDelay, lFocused: Integer;
      BeginGesture(aName, lRow, Length(FrontView.ActiveRecords), aSwitch, lDelay, lFocused);
      var lResult := 'returned';
      try
        if aCopy then
          mniViewCopyMultipleToSelectedRecordsClick(nil)
        else
          mniViewEditClick(nil);
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture(aName, lResult, lDelay, lFocused);
      if aCopy then
        lLines.Add(Format('# modal %d'#9'%s'#9'target %s', [aEntry, aName, Digest(aTarget)]));
      if xeTestSwitches.ViewTreeProtected then
        lLines.Add(Format('# protected %d'#9'%s'#9'target before %s'#9'after %s, modified %s',
          [aEntry, aName, lTargetBefore, Digest(aTarget), BoolToStr(aTarget.Modified, True)]));
      if xeTestSwitches.ViewTreeMasters <> '' then begin
        var lMasters := '';
        for var i := 0 to Pred(aTarget._File.MasterCount[True]) do
          lMasters := lMasters + ' ' + aTarget._File.Masters[i, True].FileName;
        lLines.Add(Format('# masters %d'#9'%s'#9'target masters [%s]'#9'target %s'#9'modified %s',
          [aEntry, aName, lMasters.Trim, Leaves(aTarget).Trim, BoolToStr(aTarget.Modified, True)]));
      end;
    end;

    procedure RunMemo(const aName: string);
    begin
      Restore;
      Build([aRecord]);
      var lColumn := Pred(Length(FrontView.ActiveRecords));
      var lRow: PVirtualNode := nil;
      for var lNode in FrontView.vstView.Nodes(False) do
        if (lNode.Parent = FrontView.vstView.RootNode) and Assigned(FrontView.ViewCells(lNode)[lColumn].Element) and
           FrontView.ViewCells(lNode)[lColumn].Element.Name.StartsWith('EDID') then begin
          lRow := lNode;
          Break;
        end;
      if not Assigned(lRow) then begin
        lLines.Add(Format('# modal %d'#9'%s'#9'no EDID row', [aEntry, aName]));
        Exit;
      end;
      var lEdited := FrontView.ViewCells(lRow)[lColumn].Element;
      var lBefore := lEdited.EditValue;
      TestHost.TestViewModalMemo := 'D174Probe';
      var lDelay, lFocused: Integer;
      BeginGesture(aName, lRow, Succ(lColumn), False, lDelay, lFocused);
      var lResult := 'returned';
      try
        mniViewEditClick(nil);
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture(aName, lResult, lDelay, lFocused);
      TestHost.TestViewModalMemo := '';
      lLines.Add(Format('# modal %d'#9'%s'#9'value before %s'#9'after %s'#9'record %s',
        [aEntry, aName, lBefore, lEdited.EditValue, aRecord.EditorID]));
    end;

    function FirstLink(const aElement: IwbElement): IwbElement;
    var
      lContainer : IwbContainerElementRef;
      lLinked    : IwbMainRecord;
    begin
      Result := nil;
      if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
        for var i := 0 to Pred(lContainer.ElementCount) do
          if lContainer.Elements[i].Name <> 'Record Header' then begin
            Result := FirstLink(lContainer.Elements[i]);
            if Assigned(Result) then
              Exit;
          end;
      end else if Supports(aElement.LinksTo, IwbMainRecord, lLinked) then
        Result := aElement;
    end;

    procedure RunMasters(const aGesture: string);
    begin
      var lName := aGesture + ', masters ' + xeTestSwitches.ViewTreeMasters;
      var lSource := FirstLink(aRecord);
      var lTargetLeaf := FirstLink(aTarget);
      if not (Assigned(lSource) and Assigned(lTargetLeaf)) then begin
        lLines.Add(Format('# modal %d'#9'%s'#9'no record-naming leaf', [aEntry, lName]));
        Exit;
      end;
      Build([aRecord, aTarget]);
      FrontView.vstView.FullExpand;
      var lRow: PVirtualNode := nil;
      for var lNode in FrontView.vstView.Nodes(False) do
        if Assigned(FrontView.ViewCells(lNode)) and Assigned(FrontView.ViewCells(lNode)[1].Element) and FrontView.ViewCells(lNode)[1].Element.Equals(lTargetLeaf) then begin
          lRow := lNode;
          Break;
        end;
      if not Assigned(lRow) then begin
        lLines.Add(Format('# modal %d'#9'%s'#9'no view row for %s', [aEntry, lName, lTargetLeaf.Path]));
        Exit;
      end;
      var lNamed := lSource.LinksTo as IwbMainRecord;
      var lRefsBefore := lNamed.ReferencedByCount;
      var lDelay, lFocused: Integer;
      BeginGesture(lName, lRow, 2, False, lDelay, lFocused);
      var lResult := 'returned';
      try
        if SameText(aGesture, 'sheet') then
          SpreadSheetDrop(lTargetLeaf, lSource)
        else if SameText(aGesture, 'drop') then
          lResult := 'returned ' + BoolToStr(FrontView.PerformDrop(FrontView.vstView, lRow, 2, lSource.LinksTo), True)
        else
          lResult := 'unknown gesture';
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture(lName, lResult, lDelay, lFocused);
      var lMasters := '';
      for var i := 0 to Pred(aTarget._File.MasterCount[True]) do
        lMasters := lMasters + ' ' + aTarget._File.Masters[i, True].FileName;
      lLines.Add(Format('# masters %d'#9'%s'#9'target masters [%s]'#9'target %s'#9'modified %s',
        [aEntry, lName, lMasters.Trim, Leaves(aTarget).Trim, BoolToStr(aTarget.Modified, True)]));
      var lHolds := False;
      for var i := 0 to Pred(lNamed.ReferencedByCount) do
        if lNamed.ReferencedBy[i].Equals(aTarget) then
          lHolds := True;
      lLines.Add(Format('# refs %d'#9'%s'#9'%s referenced by %d before, %d after; the target among them %s; target file refs built %s',
        [aEntry, lName, lNamed.EditorID, lRefsBefore, lNamed.ReferencedByCount, BoolToStr(lHolds, True),
         BoolToStr(fsRefsBuild in aTarget._File.FileStates, True)]));
    end;

  const
    mgCopyToSelected = 0;
    mgSetToDefault   = 1;
    mgDrop           = 2;
    mgAdd            = 3;
    mgEditLeaf       = 4;
    mgEditStruct     = 5;
    mgRemove         = 6;
    mgHeaderDropped  = 7;
    mgCopyProtected  = 8;
    mgCopyMissing    = 9;

    function CompareRow(aGesture: Integer): PVirtualNode;
    begin
      Result := nil;
      var lHeaderRows := 0;
      if Assigned(FrontView.ActiveRecords[0].Container) then
        lHeaderRows := FrontView.ActiveRecords[0].Container.AdditionalElementCount;
      for var lNode in FrontView.vstView.Nodes(False) do begin
        if (lNode.Parent <> FrontView.vstView.RootNode) or (Integer(lNode.Index) < lHeaderRows) then
          Continue;
        var lCells: PViewNodeDatas := FrontView.ViewCells(lNode);
        if not Assigned(lCells) then
          Continue;
        var lFirst := lCells[0].Element;
        var lSecond := lCells[1].Element;
        var lFound := False;
        case aGesture of
          mgCopyToSelected, mgDrop:
            lFound := Assigned(lFirst) and Assigned(lSecond) and lSecond.IsEditable and not lFirst.Name.StartsWith('EDID') and
              (lFirst.EditValue <> lSecond.EditValue);
          mgSetToDefault:
            lFound := Assigned(lSecond) and lSecond.IsEditable and not FrontView.vstView.HasChildren[lNode] and lSecond.CanContainFormIDs;
          mgAdd:
            lFound := Assigned(lFirst) <> Assigned(lSecond);
          mgEditLeaf:
            lFound := Assigned(lSecond) and lSecond.IsEditable and not FrontView.vstView.HasChildren[lNode] and
              not lSecond.Name.StartsWith('EDID');
          mgEditStruct:
            lFound := Assigned(lSecond) and not lSecond.IsEditable and FrontView.vstView.HasChildren[lNode];
          mgRemove:
            lFound := Assigned(lFirst) and Assigned(lSecond) and lFirst.IsRemovable and lSecond.IsRemovable;
          mgHeaderDropped:
            lFound := True;
          mgCopyProtected:
            lFound := Assigned(lFirst) and Assigned(lSecond) and not lFirst.Name.StartsWith('EDID') and
              (lCells[0].ConflictAll > caNoConflict);
          mgCopyMissing:
            lFound := Assigned(lFirst) and not Assigned(lSecond) and not lFirst.Name.StartsWith('EDID');
        end;
        if lFound then
          Exit(lNode);
      end;
    end;

    procedure RunCompare(const aName: string; aSwitch: Boolean; aGesture: Integer);
    begin
      if not (aGesture in [mgCopyProtected, mgCopyMissing]) then
        Restore;
      Build([aRecord, aTarget]);
      if Length(FrontView.ActiveRecords) <> 2 then begin
        lLines.Add(Format('# modal %d'#9'%s'#9'no compare view', [aEntry, aName]));
        Exit;
      end;
      var lRow := CompareRow(aGesture);
      if not Assigned(lRow) then begin
        lLines.Add(Format('# modal %d'#9'%s'#9'no row', [aEntry, aName]));
        Exit;
      end;
      var lColumn := 2;
      if (aGesture in [mgCopyToSelected, mgDrop, mgRemove, mgHeaderDropped, mgCopyProtected, mgCopyMissing]) or
         (aGesture = mgAdd) and not Assigned(FrontView.ViewCells(lRow)[0].Element) then
        lColumn := 1;
      var lSource := FrontView.ViewCells(lRow)[0].Element;
      var lEdited := FrontView.ViewCells(lRow)[Pred(lColumn)].Element;
      var lRowName := '';
      for var c := 0 to 1 do
        if (lRowName = '') and Assigned(FrontView.ViewCells(lRow)[c].Element) then
          lRowName := FrontView.ViewCells(lRow)[c].Element.Name;
      var lTargetBefore := Digest(aTarget) + ', modified ' + BoolToStr(aTarget.Modified, True);
      var lDelay, lFocused: Integer;
      BeginGesture(aName, lRow, lColumn, aSwitch, lDelay, lFocused);
      var lResult := 'returned';
      try
        case aGesture of
          mgCopyToSelected, mgCopyProtected, mgCopyMissing:
            mniViewCopyToSelectedRecordsClick(nil);
          mgSetToDefault:
            mniViewSetToDefaultClick(nil);
          mgDrop:
            FrontView.PerformDrop(FrontView.vstView, lRow, 2, lSource);
          mgAdd: begin
            pmuViewPopup(Self);
            if mniViewAdd.Visible and mniViewAdd.Enabled and (mniViewAdd.Count = 0) then
              mniViewAdd.Click
            else
              lResult := 'add not offered';
          end;
          mgEditLeaf, mgEditStruct:
            FrontView.vstView.EditNode(lRow, 2);
          mgRemove:
            mniViewRemoveFromSelectedClick(nil);
          mgHeaderDropped: begin
            var lHandled := False;
            FrontView.vstViewHeaderDropped(FrontView.vstView.Header, 1, 2, lHandled);
          end;
        end;
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture(aName, lResult, lDelay, lFocused);
      if aGesture in [mgCopyProtected, mgCopyMissing] then
        lLines.Add(Format('# protected %d'#9'%s'#9'row %s'#9'target before %s'#9'after %s, modified %s',
          [aEntry, aName, lRowName, lTargetBefore, Digest(aTarget), BoolToStr(aTarget.Modified, True)]));
      var lRefs := '';
      for var i := 0 to Pred(aTarget.ReferencesCount) do
        lRefs := lRefs + ' ' + aTarget.References[i].Signature + ':' + IntToHex64(Cardinal(aTarget.References[i].LoadOrderFormID), 8);
      var lValue: string := '-';
      if Assigned(lEdited) then
        lValue := lEdited.EditValue;
      lLines.Add(Format('# modal %d'#9'%s'#9'row %s'#9'value %s'#9'focus after %d'#9'records %s, refs %d | %s, refs%s',
        [aEntry, aName, lRowName, lValue, FrontView.vstView.FocusedColumn, Digest(aRecord), aRecord.ReferencesCount, Digest(aTarget),
         lRefs]));
    end;

    procedure HeaderDropProbe;

      function MasterList(const aHeader: IwbMainRecord): string;
      var
        lList  : IwbContainerElementRef;
        lEntry : IwbContainerElementRef;
      begin
        Result := Format('masters %d, %s', [aHeader._File.MasterCount[True], Digest(aHeader)]);
        var lHedr: IwbContainerElementRef;
        if Supports(aHeader.ElementBySignature['HEDR'], IwbContainerElementRef, lHedr) then
          Result := Result + Format(', HEDR %s / %s', [lHedr.ElementEditValues['Number of Records'],
            lHedr.ElementEditValues['Next Object ID']]);
        if not Supports(aHeader.ElementByName['Master Files'], IwbContainerElementRef, lList) then
          Exit(Result + ', no list');
        Result := Result + Format(', list %d:', [lList.ElementCount]);
        for var i := 0 to Pred(lList.ElementCount) do begin
          var lName: string := '?';
          if Supports(lList.Elements[i], IwbContainerElementRef, lEntry) and Assigned(lEntry.ElementBySignature['MAST']) then
            lName := lEntry.ElementBySignature['MAST'].EditValue;
          Result := Result + ' "' + lName + '"';
        end;
      end;

    begin
      Build([aRecord, aTarget]);
      if Length(FrontView.ActiveRecords) <> 2 then begin
        lLines.Add(Format('# headers %d'#9'no compare view', [aEntry]));
        Exit;
      end;
      lLines.Add(Format('# headers %d'#9'before'#9'source %s'#9'target %s, modified %s',
        [aEntry, MasterList(aRecord), MasterList(aTarget), BoolToStr(aTarget.Modified, True)]));
      var lRow: PVirtualNode := nil;
      for var lNode in FrontView.vstView.Nodes(False) do
        if (lNode.Parent = FrontView.vstView.RootNode) and Assigned(FrontView.ViewCells(lNode)[0].Element) and
           SameText(FrontView.ViewCells(lNode)[0].Element.Name, 'Master Files') then begin
          lRow := lNode;
          Break;
        end;
      var lDelay, lFocused: Integer;
      if Assigned(lRow) and not Assigned(FrontView.ViewCells(lRow)[1].Element) then begin
        var lSource := FrontView.ViewCells(lRow)[0].Element;
        var lDropNode := lRow;
        var lIndex, lAligned: Integer;
        var lTargetElement: IwbElement;
        var lOffered := FrontView.GetTargetElement(FrontView.vstView, lDropNode, 2, lIndex, lTargetElement, lAligned) and
          (lTargetElement <> lSource) and lTargetElement.CanAssign(lIndex, lSource, True);
        var lResult := 'not offered';
        if lOffered then begin
          BeginGesture('member drop', lRow, 2, False, lDelay, lFocused);
          lResult := 'returned';
          try
            FrontView.PerformDrop(FrontView.vstView, lRow, 2, lSource);
          except
            on E: Exception do
              lResult := E.ClassName + ': ' + E.Message;
          end;
          EndGesture('member drop', lResult, lDelay, lFocused);
        end;
        lLines.Add(Format('# headers %d'#9'member drop'#9'offered %s'#9'%s'#9'target %s, modified %s',
          [aEntry, BoolToStr(lOffered, True), lResult, MasterList(aTarget), BoolToStr(aTarget.Modified, True)]));
      end;
      Build([aRecord, aTarget]);
      begin
        BeginGesture('header drop', FrontView.vstView.GetFirst, 1, False, lDelay, lFocused);
        var lResult := 'returned';
        try
          var lHandled := False;
          FrontView.vstViewHeaderDropped(FrontView.vstView.Header, 1, 2, lHandled);
        except
          on E: Exception do
            lResult := E.ClassName + ': ' + E.Message;
        end;
        EndGesture('header drop', lResult, lDelay, lFocused);
        lLines.Add(Format('# headers %d'#9'header drop'#9'%s'#9'target %s, modified %s',
          [aEntry, lResult, MasterList(aTarget), BoolToStr(aTarget.Modified, True)]));
      end;
    end;

    procedure HeaderRemoveProbe;

      function State(const aFile: IwbFile): string;
      begin
        var lHeader := aFile.Header;
        if Assigned(lHeader) then begin
          Result := 'header ' + lHeader.Signature + ' ' + Digest(lHeader);
          var lHedr: IwbContainerElementRef;
          if Supports(lHeader.ElementBySignature['HEDR'], IwbContainerElementRef, lHedr) then
            Result := Result + Format(', HEDR %s / %s / %s', [lHedr.ElementEditValues['Version'],
              lHedr.ElementEditValues['Number of Records'], lHedr.ElementEditValues['Next Object ID']]);
        end else
          Result := 'no header';
        Result := Format('%s, %d records, modified %s', [Result, aFile.RecordCount, BoolToStr(aFile.Modified, True)]);
      end;

      function Written(const aFile: IwbFile): string;
      begin
        Result := 'writes';
        var lStream := TMemoryStream.Create;
        try
          try
            aFile.WriteToStream(lStream, rmNo);
          except
            on E: Exception do
              Result := 'write refused: ' + E.Message;
          end;
        finally
          lStream.Free;
        end;
      end;

    begin
      Build([aRecord, aTarget]);
      if Length(FrontView.ActiveRecords) <> 2 then begin
        lLines.Add(Format('# hremove %d'#9'no compare view', [aEntry]));
        Exit;
      end;
      var lRtti := TRttiContext.Create;
      var lField := lRtti.GetType(FrontView.vstView.Header.Columns.ClassType).GetField('FPopupIndex');
      for var lColumn := 1 to 2 do begin
        lField.SetValue(FrontView.vstView.Header.Columns, lColumn);
        pmuViewHeaderPopup(nil);
        lLines.Add(Format('# hremove %d'#9'offer %d'#9'%s'#9'Remove visible %s', [aEntry, lColumn,
          FrontView.ActiveRecords[Pred(lColumn)].Element._File.FileName, BoolToStr(mniViewHeaderRemove.Visible, True)]));
      end;
      var lClick := 2;
      if not FrontView.ActiveRecords[0].Element._File.IsEditable then
        lClick := 1;
      var lRecord := FrontView.ActiveRecords[Pred(lClick)].Element as IwbMainRecord;
      var lFile := lRecord._File;
      lLines.Add(Format('# hremove %d'#9'before'#9'column %d: %s in %s'#9'%s', [aEntry, lClick, lRecord.Name, lFile.FileName,
        State(lFile)]));
      lField.SetValue(FrontView.vstView.Header.Columns, lClick);
      var lDelay, lFocused: Integer;
      BeginGesture('header remove', FrontView.vstView.GetFirst, lClick, False, lDelay, lFocused);
      var lResult := 'returned';
      try
        mniViewHeaderRemoveClick(nil);
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture('header remove', lResult, lDelay, lFocused);
      var lWhere := 'removed';
      if Assigned(lRecord.Container) and Assigned(lRecord._File) and lRecord._File.Equals(lFile) then
        lWhere := 'in its file';
      lLines.Add(Format('# hremove %d'#9'remove'#9'%s'#9'%s'#9'%s', [aEntry, lResult, lWhere, State(lFile)]));
      if lFile.IsEditable then
        lLines.Add(Format('# hremove %d'#9'write'#9'%s', [aEntry, Written(lFile)]));
    end;

    procedure RefByRemoveProbe;

      function State(const aFile: IwbFile): string;
      begin
        var lHeader := aFile.Header;
        if Assigned(lHeader) then begin
          Result := 'header ' + Digest(lHeader);
          var lHedr: IwbContainerElementRef;
          if Supports(lHeader.ElementBySignature['HEDR'], IwbContainerElementRef, lHedr) then
            Result := Result + Format(', HEDR %s / %s / %s', [lHedr.ElementEditValues['Version'],
              lHedr.ElementEditValues['Number of Records'], lHedr.ElementEditValues['Next Object ID']]);
        end else
          Result := 'no header';
        Result := Format('%s: %s, %d records, modified %s', [aFile.FileName, Result, aFile.RecordCount, BoolToStr(aFile.Modified, True)]);
      end;

      function Where(const aRecord: IwbMainRecord; const aFile: IwbFile): string;
      begin
        Result := 'removed';
        if Assigned(aRecord.Container) and Assigned(aRecord._File) and aRecord._File.Equals(aFile) then
          Result := 'in its file';
        Result := Format('%s in %s: %s, chain overrides %d', [aRecord.Name, aFile.FileName, Result,
          aRecord.MasterOrSelf.OverrideCount]);
      end;

    begin
      DoSetActiveRecord(IwbMainRecord(nil));
      DoSetActiveRecord(aRecord);
      Application.ProcessMessages;
      pgMain.ActivePage := tbsReferencedBy;
      pgMainChange(pgMain);
      Application.ProcessMessages;
      vstReferencedBy.SelectAll(False);
      var lAll := GetRefBySelectionAsMainRecords;
      if Length(lAll) <> Integer(vstReferencedBy.SelectedCount) then
        raise Exception.Create(Format('Referenced By maps %d records to %d rows', [Length(lAll), vstReferencedBy.SelectedCount]));
      vstReferencedBy.ClearSelection;
      var lOrder := '';
      var k := 0;
      var lNode := vstReferencedBy.GetFirst;
      while Assigned(lNode) do begin
        for var j := 1 to High(lRecords) do
          if lAll[k].Equals(lRecords[j]) then begin
            vstReferencedBy.Selected[lNode] := True;
            lOrder := lOrder + ' ' + lAll[k].EditorID + '@' + lAll[k]._File.FileName;
            Break;
          end;
        Inc(k);
        lNode := vstReferencedBy.GetNext(lNode);
      end;
      var lSelected := GetRefBySelectionAsMainRecords;
      lLines.Add(Format('# refby %d'#9'selection'#9'rows %d, selected %d:%s', [aEntry, Length(lAll), Length(lSelected), lOrder]));
      var lFiles: TArray<IwbFile> := [];
      for var lRec in lSelected do begin
        var lKnown := False;
        for var lFile in lFiles do
          lKnown := lKnown or lFile.Equals(lRec._File);
        if not lKnown then
          lFiles := lFiles + [lRec._File];
      end;
      var lRecFiles: TArray<IwbFile> := [];
      for var lRec in lSelected do
        lRecFiles := lRecFiles + [lRec._File];
      for var i := Low(lSelected) to High(lSelected) do
        lLines.Add(Format('# refby %d'#9'record %d before'#9'%s', [aEntry, i, Where(lSelected[i], lRecFiles[i])]));
      for var i := Low(lFiles) to High(lFiles) do
        lLines.Add(Format('# refby %d'#9'file %d before'#9'%s', [aEntry, i, State(lFiles[i])]));
      var lMasters: TArray<IwbMainRecord> := [];
      var lMasterNames: TArray<string> := [];
      for var lRec in lSelected do begin
        lMasters := lMasters + [lRec.MasterOrSelf];
        lMasterNames := lMasterNames + [lRec.MasterOrSelf.Name + ' in ' + lRec.MasterOrSelf._File.FileName];
      end;
      for var i := Low(lMasters) to High(lMasters) do
        lLines.Add(Format('# refby %d'#9'chain %d before'#9'%s: overrides %d', [aEntry, i, lMasterNames[i],
          lMasters[i].OverrideCount]));
      pmuRefByPopup(nil);
      lLines.Add(Format('# refby %d'#9'offer'#9'Remove visible %s', [aEntry, BoolToStr(mniRefByRemove.Visible, True)]));
      var lDelay, lFocused: Integer;
      BeginGesture('refby remove', nil, 0, False, lDelay, lFocused);
      var lResult := 'returned';
      try
        mniRefByRemoveClick(nil);
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture('refby remove', lResult, lDelay, lFocused);
      for var i := Low(lSelected) to High(lSelected) do
        lLines.Add(Format('# refby %d'#9'record %d after'#9'%s', [aEntry, i, Where(lSelected[i], lRecFiles[i])]));
      for var i := Low(lFiles) to High(lFiles) do
        lLines.Add(Format('# refby %d'#9'file %d after'#9'%s', [aEntry, i, State(lFiles[i])]));
      for var i := Low(lMasters) to High(lMasters) do
        lLines.Add(Format('# refby %d'#9'chain %d after'#9'%s: overrides %d', [aEntry, i, lMasterNames[i],
          lMasters[i].OverrideCount]));
      pgMain.ActivePage := tbsMessages;
    end;

    procedure NavVWDProbe;

      function State(const aFile: IwbFile): string;
      begin
        var lHeader := aFile.Header;
        if Assigned(lHeader) then begin
          Result := 'header ' + Digest(lHeader);
          var lHedr: IwbContainerElementRef;
          if Supports(lHeader.ElementBySignature['HEDR'], IwbContainerElementRef, lHedr) then
            Result := Result + Format(', HEDR %s / %s / %s', [lHedr.ElementEditValues['Version'],
              lHedr.ElementEditValues['Number of Records'], lHedr.ElementEditValues['Next Object ID']]);
        end else
          Result := 'no header';
        Result := Format('%s, %d records, modified %s', [Result, aFile.RecordCount, BoolToStr(aFile.Modified, True)]);
      end;

      function RefState(const aRecord: IwbMainRecord): string;
      begin
        var lType := -1;
        var lLabel: Cardinal := 0;
        var lGroup: IwbGroupRecord;
        if Supports(aRecord.Container, IwbGroupRecord, lGroup) then begin
          lType := lGroup.GroupType;
          lLabel := lGroup.GroupLabel;
        end;
        Result := Format('VWD %s, group %d, modified %s, editable %s, flags %.8x, label %.8x',
          [BoolToStr(aRecord.IsVisibleWhenDistant, True), lType, BoolToStr(aRecord.Modified, True),
          BoolToStr(aRecord.IsEditable, True), aRecord.Flags._Flags, lLabel]);
      end;

      function NodeName(aNode: PVirtualNode): string;
      begin
        Result := '?';
        var lData := PNavNodeData(FrontNav.vstNav.GetNodeData(aNode));
        var lRec: IwbMainRecord;
        if Assigned(lData) and Supports(lData.Element, IwbMainRecord, lRec) then
          Result := lRec.EditorID + '@' + lRec._File.FileName;
      end;

    begin
      var lSelected: TArray<IwbMainRecord> := [];
      var lNames: TArray<string> := [];
      for var j := 1 to High(lRecords) do begin
        lSelected := lSelected + [lRecords[j]];
        lNames := lNames + [lRecords[j].EditorID + '@' + lRecords[j]._File.FileName];
      end;
      var lFiles: TArray<IwbFile> := [];
      var lFileNames: TArray<string> := [];
      for var i := Low(Files) to High(Files) do begin
        lFiles := lFiles + [Files[i]];
        lFileNames := lFileNames + [Files[i].FileName];
      end;
      FrontNav.vstNav.ClearSelection;
      var lFocus: PVirtualNode := nil;
      for var i := Low(lSelected) to High(lSelected) do begin
        var lNode := FrontNav.FindNodeForElement(lSelected[i]);
        if not Assigned(lNode) then
          raise Exception.Create('no nav node for ' + lNames[i]);
        FrontNav.vstNav.Selected[lNode] := True;
        lFocus := lNode;
      end;
      FrontNav.vstNav.FocusedNode := lFocus;
      if FrontView.tmrPendingSetActive.Enabled then
        FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
      for var i := Low(lSelected) to High(lSelected) do
        FrontNav.vstNav.Selected[FrontNav.FindNodeForElement(lSelected[i])] := True;
      var lOrder := '';
      for var lNode in FrontNav.vstNav.GetSortedSelection(True) do
        lOrder := lOrder + ' ' + NodeName(lNode);
      lLines.Add(Format('# navvwd %d'#9'selection'#9'selected %d:%s'#9'focused %s', [aEntry, FrontNav.vstNav.SelectedCount, lOrder,
        NodeName(FrontNav.vstNav.FocusedNode)]));
      for var i := Low(lSelected) to High(lSelected) do
        lLines.Add(Format('# navvwd %d'#9'record %d before'#9'%s: %s', [aEntry, i, lNames[i], RefState(lSelected[i])]));
      for var i := Low(lFiles) to High(lFiles) do
        lLines.Add(Format('# navvwd %d'#9'file %s before'#9'%s', [aEntry, lFileNames[i], State(lFiles[i])]));
      pmuNavPopup(nil);
      lLines.Add(Format('# navvwd %d'#9'offer'#9'VWD visible %s, Not VWD visible %s', [aEntry,
        BoolToStr(mniNavCellChildVWD.Visible, True), BoolToStr(mniNavCellChildNotVWD.Visible, True)]));
      var lItem := mniNavCellChildVWD;
      var lGesture := 'nav vwd';
      if lSelected[0].IsVisibleWhenDistant then begin
        lItem := mniNavCellChildNotVWD;
        lGesture := 'nav not vwd';
      end;
      var lDelay, lFocused: Integer;
      BeginGesture(lGesture, nil, 0, False, lDelay, lFocused);
      var lResult := 'returned';
      try
        mniNavCellChild(lItem);
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture(lGesture, lResult, lDelay, lFocused);
      for var i := Low(lSelected) to High(lSelected) do
        lLines.Add(Format('# navvwd %d'#9'record %d after'#9'%s: %s', [aEntry, i, lNames[i], RefState(lSelected[i])]));
      for var i := Low(lFiles) to High(lFiles) do
        lLines.Add(Format('# navvwd %d'#9'file %s after'#9'%s', [aEntry, lFileNames[i], State(lFiles[i])]));
      pgMain.ActivePage := tbsMessages;
    end;

    procedure ApplyFixupsProbe;

      function Marked(aRaw: Boolean; const aElement: IwbElement): string;
      begin
        var lWas := wbShowInternalEdit;
        wbShowInternalEdit := aRaw;
        try
          Result := BoolToStr(aElement.Modified, True);
        finally
          wbShowInternalEdit := lWas;
        end;
      end;

      function State(const aMainRecord: IwbMainRecord): string;
      begin
        Result := Format('%s, modified %s, raw %s, file modified %s, shown %s', [Digest(aMainRecord), Marked(False, aMainRecord),
          Marked(True, aMainRecord), BoolToStr(aMainRecord._File.Modified, True),
          BoolToStr(Assigned(FrontView.ActiveRecord) and FrontView.ActiveRecord.Equals(aMainRecord), True)]);
      end;

      function Written(const aFile: IwbFile): string;
      begin
        Result := 'writes';
        var lStream := TMemoryStream.Create;
        try
          try
            aFile.WriteToStream(lStream, rmNo);
          except
            on E: Exception do
              Result := 'write refused: ' + E.Message;
          end;
        finally
          lStream.Free;
        end;
      end;

      function Captions: string;
      begin
        Result := '';
        for var i := 0 to Pred(FrontView.vstView.Header.Columns.Count) do
          Result := Result + '|' + FrontView.vstView.Header.Columns[i].Text;
      end;

    begin
      DoSetActiveRecord(IwbMainRecord(nil));
      DoSetActiveRecord(aRecord);
      Application.ProcessMessages;
      var lNode := FrontNav.FindNodeForElement(aRecord);
      if not Assigned(lNode) then
        raise Exception.Create('no nav node for ' + aRecord.Name);
      FrontNav.vstNav.ClearSelection;
      FrontNav.vstNav.FocusedNode := lNode;
      FrontNav.vstNav.Selected[lNode] := True;
      if FrontView.tmrPendingSetActive.Enabled then
        FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
      var lPartnerSpec := '';
      for var lParam := 1 to ParamCount do
        if ParamStr(lParam).StartsWith('-testviewtreeapplyfixupscompare:', True) then
          lPartnerSpec := ParamStr(lParam).Substring(Length('-testviewtreeapplyfixupscompare:'));
      if lPartnerSpec <> '' then begin
        var lPartner := FindRecord(lPartnerSpec);
        if lPartner.MasterOrSelf.Equals(aRecord.MasterOrSelf) then
          raise Exception.Create(lPartnerSpec + ' is in the chain of ' + aRecord.Name);
        DoSetActiveRecord(TDynMainRecords.Create(lPartner, aRecord));
        Application.ProcessMessages;
      end;
      var lViewBefore := Captions;
      lLines.Add(Format('# fixups %d'#9'before'#9'%s in %s'#9'%s', [aEntry, aRecord.Name, aRecord._File.FileName, State(aRecord)]));
      pmuNavPopup(nil);
      var lItem := FindComponent('mniNavApplyFixups') as TMenuItem;
      if not Assigned(lItem) then begin
        lLines.Add(Format('# fixups %d'#9'offer'#9'no item', [aEntry]));
        Exit;
      end;
      lLines.Add(Format('# fixups %d'#9'offer'#9'Apply Fixups visible %s, Mark Modified visible %s', [aEntry,
        BoolToStr(lItem.Visible, True), BoolToStr(mniNavMarkModified.Visible, True)]));
      if not lItem.Visible then
        Exit;
      var lFrom := mmoMessages.Lines.Count;
      var lDelay, lFocused: Integer;
      BeginGesture('apply fixups', nil, 0, False, lDelay, lFocused);
      var lResult := 'returned';
      try
        lItem.Click;
      except
        on E: Exception do
          lResult := E.ClassName + ': ' + E.Message;
      end;
      EndGesture('apply fixups', lResult, lDelay, lFocused);
      for var lDrain := 1 to 40 do begin
        Application.ProcessMessages;
        TThread.Sleep(50);
      end;
      lLines.Add(Format('# fixups %d'#9'view'#9'before %s'#9'after %s', [aEntry, lViewBefore, Captions]));
      lLines.Add(Format('# fixups %d'#9'after'#9'%s in %s'#9'%s', [aEntry, aRecord.Name, aRecord._File.FileName, State(aRecord)]));
      for var i := lFrom to Pred(mmoMessages.Lines.Count) do
        lLines.Add(Format('# fixups %d'#9'message'#9'%s', [aEntry, mmoMessages.Lines[i]]));
      lLines.Add(Format('# fixups %d'#9'write'#9'%s', [aEntry, Written(aRecord._File)]));
      if FindCmdLineSwitch('testviewtreeapplyfixupssecond') then begin
        for var lDrain := 1 to 40 do begin
          Application.ProcessMessages;
          TThread.Sleep(50);
        end;
        var lSecondFrom := mmoMessages.Lines.Count;
        pmuNavPopup(nil);
        BeginGesture('apply fixups again', nil, 0, False, lDelay, lFocused);
        var lSecond := 'returned';
        try
          lItem.Click;
        except
          on E: Exception do
            lSecond := E.ClassName + ': ' + E.Message;
        end;
        EndGesture('apply fixups again', lSecond, lDelay, lFocused);
        for var lDrain := 1 to 40 do begin
          Application.ProcessMessages;
          TThread.Sleep(50);
        end;
        lLines.Add(Format('# fixups %d'#9'secondclick'#9'%s', [aEntry, lSecond]));
        for var i := lSecondFrom to Pred(mmoMessages.Lines.Count) do
          lLines.Add(Format('# fixups %d'#9'second'#9'%s', [aEntry, mmoMessages.Lines[i]]));
      end;
      pgMain.ActivePage := tbsMessages;
    end;

    procedure TranslateRoutesProbe;

      function TrDigest(const aRec: IwbMainRecord): string;
      begin
        var lHash: Cardinal := 2166136261;
        for var lChar in Leaves(aRec) + IntToHex(aRec.Flags._Flags, 8) + aRec.EditorID do
          lHash := Cardinal((UInt64(lHash xor Ord(lChar)) * 16777619) and $FFFFFFFF);
        Result := Format('%.8x', [lHash]);
      end;

      procedure TrSay(const aRoute, aText: string);
      begin
        lLines.Add(Format('# translate %d'#9'%s'#9'%s', [aEntry, aRoute, aText]));
      end;

      procedure TrChanged(const aRoute, aResult, aBefore: string);
      begin
        var lAfter := TrDigest(aTarget);
        TrSay(aRoute, Format('%s'#9'target %s -> %s'#9'changed %s', [aResult, aBefore, lAfter, BoolToStr(aBefore <> lAfter, True)]));
      end;

      function TrRow(const aName: string; aNth: Integer; aCell: Integer = 1): PVirtualNode;
      begin
        Result := nil;
        FrontView.vstView.FullExpand;
        var lSeen := 0;
        for var lNode in FrontView.vstView.Nodes(False) do begin
          var lCells := FrontView.ViewCells(lNode);
          if not Assigned(lCells) or not Assigned(lCells[aCell].Element) then
            Continue;
          var lName := lCells[aCell].Element.Name;
          if SameText(lName, aName) or lName.StartsWith(aName + ' - ') then begin
            if lSeen = aNth then
              Exit(lNode);
            Inc(lSeen);
          end;
        end;
        TrSay('row', 'no row ' + aName + ' #' + IntToStr(aNth));
      end;

      function TrLeaf(const aName: string; aCell: Integer = 1): PVirtualNode;
      begin
        Result := TrRow(aName, 0, aCell);
        if not Assigned(Result) then
          Exit;
        Result := FrontView.vstView.GetFirstChild(Result);
        if not Assigned(Result) or not Assigned(FrontView.ViewCells(Result)) then begin
          TrSay('row', 'no leaf row under ' + aName);
          Result := nil;
        end;
      end;

      function TrKey(const aRoute: string; aRow: PVirtualNode; aKey: Word): string;
      begin
        var lDelay, lFocused: Integer;
        BeginGesture('translate ' + aRoute, aRow, 2, False, lDelay, lFocused);
        Result := 'returned';
        try
          var lKey := aKey;
          FrontView.vstViewKeyDown(FrontView.vstView, lKey, [ssCtrl]);
          Result := 'returned, key ' + IntToStr(lKey);
        except
          on E: Exception do
            Result := E.ClassName + ': ' + E.Message;
        end;
        EndGesture('translate ' + aRoute, Result, lDelay, lFocused);
      end;

      function TrEditGate(const aRoute: string; aRow: PVirtualNode): Boolean;
      begin
        Result := False;
        var lCell := FrontView.ViewCells(aRow)[1].Element;
        var lVisible := FrontView.vstView.IsVisible[aRow];
        var lDelay, lFocused: Integer;
        BeginGesture('translate ' + aRoute, aRow, 2, False, lDelay, lFocused);
        var lResult := 'returned';
        try
          FrontView.vstViewEditing(FrontView.vstView, aRow, 2, Result);
        except
          on E: Exception do
            lResult := E.ClassName + ': ' + E.Message;
        end;
        EndGesture('translate ' + aRoute, lResult, lDelay, lFocused);
        TrSay(aRoute, Format('%s'#9'visible %s'#9'ignored %s'#9'allowed %s', [lResult, BoolToStr(lVisible, True),
          BoolToStr(lCell.ConflictPriority = cpIgnore, True), BoolToStr(Result, True)]));
      end;

      procedure TrHeaderDrop;
      begin
        Build([aRecord, aTarget]);
        var lBefore := TrDigest(aTarget);
        var lDelay, lFocused: Integer;
        BeginGesture('translate header drop', FrontView.vstView.GetFirst, 1, False, lDelay, lFocused);
        var lResult := 'returned';
        try
          var lHandled := False;
          FrontView.vstViewHeaderDropped(FrontView.vstView.Header, 1, 2, lHandled);
        except
          on E: Exception do
            lResult := E.ClassName + ': ' + E.Message;
        end;
        EndGesture('translate header drop', lResult, lDelay, lFocused);
        TrChanged('header drop', lResult, lBefore);
      end;

      procedure TrMove;
      begin
        Build([aRecord, aTarget]);
        var lRow := TrRow('Log Entry', 0);
        if not Assigned(lRow) then
          Exit;
        FrontView.vstViewFocusedNode := lRow;
        FrontView.vstView.FocusedColumn := 2;
        pmuViewPopup(nil);
        TrSay('move offer', 'Move Down enabled ' + BoolToStr(mniViewMoveDown.Enabled, True));
        var lBefore := TrDigest(aTarget);
        TrChanged('move down', TrKey('move down', lRow, VK_DOWN), lBefore);
        Build([aRecord, aTarget]);
        lRow := TrRow('Log Entry', 1);
        if not Assigned(lRow) then
          Exit;
        lBefore := TrDigest(aTarget);
        TrChanged('move up', TrKey('move up', lRow, VK_UP), lBefore);
      end;

      procedure TrDialog(const aRoute, aMemo: string; aEdit: Boolean);
      begin
        Build([aRecord, aTarget, aSwitchTo]);
        var lRow := TrLeaf('DATA');
        if not Assigned(lRow) then
          Exit;
        var lText := FrontView.ViewCells(lRow)[1].Element;
        var lInt := FrontView.ViewCells(lRow)[2].Element;
        if not (Assigned(lText) and Assigned(lInt)) then begin
          TrSay('row', 'the dialog row lacks a version');
          Exit;
        end;
        var lTextBefore := lText.EditValue;
        var lIntBefore := lInt.EditValue;
        FrontView.vstViewFocusedNode := lRow;
        FrontView.vstView.FocusedColumn := 2;
        pmuViewPopup(nil);
        var lOffered := BoolToStr(mniViewEdit.Visible, True);
        var lDelay, lFocused: Integer;
        BeginGesture('translate ' + aRoute, lRow, 2, False, lDelay, lFocused);
        TestHost.TestViewModalPages := True;
        TestHost.TestViewModalMemo := aMemo;
        var lResult := 'returned';
        try
          if aEdit then
            mniViewEditClick(nil)
          else
            FrontView.vstViewDblClick(FrontView.vstView);
        except
          on E: Exception do
            lResult := E.ClassName + ': ' + E.Message;
        end;
        TestHost.TestViewModalPages := False;
        TestHost.TestViewModalMemo := '';
        var lSeen := TestHost.TestViewModalSeen;
        EndGesture('translate ' + aRoute, lResult, lDelay, lFocused);
        TrSay(aRoute, Format('%s'#9'Edit offered %s'#9'text %s -> %s'#9'int %s -> %s'#9'dialogs%s', [lResult, lOffered, lTextBefore,
          lText.EditValue, lIntBefore, lInt.EditValue, lSeen]));
      end;

      procedure TrDrop(const aRoute, aName: string; aCell: Integer = 1; aLeaf: Boolean = False; const aSourceSig: string = '');
      begin
        Build([aRecord, aTarget]);
        var lRow: PVirtualNode;
        if aLeaf then
          lRow := TrLeaf(aName, aCell)
        else
          lRow := TrRow(aName, 0, aCell);
        if not Assigned(lRow) then
          Exit;
        var lSource := FrontView.ViewCells(lRow)[0].Element;
        if aSourceSig <> '' then
          lSource := aRecord.RecordBySignature[StrToSignature(aSourceSig)];
        if not Assigned(lSource) then begin
          TrSay('row', 'no source on ' + aName);
          Exit;
        end;
        var lCell := FrontView.ViewCells(lRow)[1].Element;
        var lCells := Format(', cell empty %s, source ignored %s, target ignored %s', [BoolToStr(not Assigned(lCell), True),
          BoolToStr(lSource.ConflictPriority = cpIgnore, True), BoolToStr(Assigned(lCell) and (lCell.ConflictPriority = cpIgnore), True)]);
        var lBefore := TrDigest(aTarget);
        var lDelay, lFocused: Integer;
        BeginGesture('translate ' + aRoute, lRow, 2, False, lDelay, lFocused);
        var lResult := 'returned';
        try
          lResult := 'returned ' + BoolToStr(FrontView.PerformDrop(FrontView.vstView, lRow, 2, lSource), True) + lCells;
        except
          on E: Exception do
            lResult := E.ClassName + ': ' + E.Message;
        end;
        EndGesture('translate ' + aRoute, lResult, lDelay, lFocused);
        TrChanged(aRoute, lResult, lBefore);
      end;

      procedure TrValue;
      begin
        Build([aRecord, aTarget]);
        var lRow := TrLeaf('DATA');
        if not Assigned(lRow) then
          Exit;
        var lCell := FrontView.ViewCells(lRow)[1].Element;
        var lAllowed := TrEditGate('edit value', lRow);
        FrontView.vstViewFocusedNode := lRow;
        FrontView.vstView.FocusedColumn := 2;
        pmuViewPopup(nil);
        TrSay('edit offer', 'Edit visible ' + BoolToStr(mniViewEdit.Visible, True));
        if lAllowed then begin
          TrSay('cut', 'skipped: the cell is editable, so the key would reach the clipboard');
          TrSay('paste', 'skipped: the cell is editable, so the key would reach the clipboard');
          Exit;
        end;
        if not OpenClipboard(Handle) then begin
          TrSay('cut', 'skipped: the clipboard could not be held');
          TrSay('paste', 'skipped: the clipboard could not be held');
          Exit;
        end;
        try
          var lValue := lCell.EditValue;
          var lClip := GetClipboardSequenceNumber;
          var lResult := TrKey('cut', lRow, Ord('X'));
          TrSay('cut', Format('%s'#9'value %s -> %s'#9'clipboard %d -> %d', [lResult, lValue, lCell.EditValue, lClip, GetClipboardSequenceNumber]));
          lValue := lCell.EditValue;
          lClip := GetClipboardSequenceNumber;
          lResult := TrKey('paste', lRow, Ord('V'));
          TrSay('paste', Format('%s'#9'value %s -> %s'#9'clipboard %d -> %d', [lResult, lValue, lCell.EditValue, lClip, GetClipboardSequenceNumber]));
        finally
          CloseClipboard;
        end;
      end;

      procedure TrSheet;
      begin
        DoSetActiveRecord(IwbMainRecord(nil));
        Application.ProcessMessages;
        var lOpenDelay, lOpenFocused: Integer;
        BeginGesture('translate sheet open', nil, 0, False, lOpenDelay, lOpenFocused);
        try
          pgMain.ActivePage := tbsWEAPSpreadsheet;
          pgMainChange(pgMain);
          Application.ProcessMessages;
        finally
          TrSay('sheet open', 'dialogs' + TestHost.TestViewModalSeen);
          EndGesture('translate sheet open', 'returned', lOpenDelay, lOpenFocused);
        end;
        var lTree := vstSpreadSheetWeapon;
        var lTargetDatas: PSpreadSheetNodeDatas := nil;
        var lSourceDatas: PSpreadSheetNodeDatas := nil;
        var lTargetNode: PVirtualNode := nil;
        for var lNode in lTree.Nodes(False) do begin
          var lDatas := PSpreadSheetNodeDatas(lTree.GetNodeData(lNode));
          var lRec: IwbMainRecord;
          if not Assigned(lDatas) or not Supports(lDatas[0].Element, IwbMainRecord, lRec) then
            Continue;
          if lRec.Equals(aTarget) then begin
            lTargetDatas := lDatas;
            lTargetNode := lNode;
          end else if lRec.Equals(aRecord) then
            lSourceDatas := lDatas;
        end;
        if not (Assigned(lTargetDatas) and Assigned(lSourceDatas)) then begin
          TrSay('sheet', 'no sheet rows for both versions');
          pgMain.ActivePage := tbsMessages;
          Exit;
        end;
        var lColumns: TArray<Integer> := [-1, -1];
        for var c := lTree.Tag to Pred(lTree.Header.Columns.Count) do
          if Assigned(lTargetDatas[c].Element) then begin
            var lName := lTargetDatas[c].Element.Name;
            if SameText(lTree.Header.Columns[c].Text, 'Damage') then
              lColumns[0] := c
            else if lName.StartsWith('FULL') then
              lColumns[1] := c;
          end;
        for var k := 0 to 1 do begin
          var lCol := lColumns[k];
          var lWhat := 'damage';
          if k = 1 then
            lWhat := 'name';
          if lCol < 0 then begin
            TrSay('sheet edit ' + lWhat, 'no column');
            Continue;
          end;
          var lAllowed := False;
          var lDelay, lFocused: Integer;
          BeginGesture('translate sheet edit ' + lWhat, nil, 0, False, lDelay, lFocused);
          var lResult := 'returned';
          try
            vstSpreadSheetEditing(lTree, lTargetNode, lCol, lAllowed);
          except
            on E: Exception do
              lResult := E.ClassName + ': ' + E.Message;
          end;
          EndGesture('translate sheet edit ' + lWhat, lResult, lDelay, lFocused);
          TrSay('sheet edit ' + lWhat, Format('%s'#9'column %d %s'#9'allowed %s', [lResult, lCol, lTargetDatas[lCol].Element.Name,
            BoolToStr(lAllowed, True)]));
          var lBefore := TrDigest(aTarget);
          BeginGesture('translate sheet drop ' + lWhat, nil, 0, False, lDelay, lFocused);
          lResult := 'returned';
          try
            SpreadSheetDrop(lTargetDatas[lCol].Element, lSourceDatas[lCol].Element);
          except
            on E: Exception do
              lResult := E.ClassName + ': ' + E.Message;
          end;
          EndGesture('translate sheet drop ' + lWhat, lResult, lDelay, lFocused);
          TrChanged('sheet drop ' + lWhat, lResult, lBefore);
        end;
        pgMain.ActivePage := tbsMessages;
      end;

      procedure TrNavOffers;
      begin
        var lNode := FrontNav.FindNodeForElement(aTarget._File);
        if not Assigned(lNode) then begin
          TrSay('nav offers', 'no nav node for ' + aTarget._File.FileName);
          Exit;
        end;
        FrontNav.vstNav.ClearSelection;
        FrontNav.vstNav.Selected[lNode] := True;
        FrontNav.vstNav.FocusedNode := lNode;
        pmuNavPopup(nil);
        TrSay('nav offers', Format('ONAM item %s'#9'Apply Script %s'#9'header has ONAM %s', [
          BoolToStr(mniMarkallfileswithoutONAMasmodified.Visible, True), BoolToStr(mniNavApplyScript.Visible, True),
          BoolToStr(xeContext.GameDefObj.FileHeaderHasONAM, True)]));
      end;

      procedure TrUndefined;
      begin
        Build([aRecord, aTarget]);
        FrontView.vstView.FullExpand;
        var lCount := 0;
        var lGate: string := '-';
        for var lNode in FrontView.vstView.Nodes(False) do begin
          var lCells := FrontView.ViewCells(lNode);
          if not Assigned(lCells) or not Assigned(lCells[1].Element) or Assigned(lCells[1].Element.Def) then
            Continue;
          Inc(lCount);
          if lCount = 1 then begin
            var lName := lCells[1].Element.Name;
            try
              lGate := lName + ' allowed ' + BoolToStr(TrEditGate('edit undefined', lNode), True);
            except
              on E: Exception do
                lGate := lName + ' ' + E.ClassName + ': ' + E.Message;
            end;
          end;
        end;
        TrSay('undefined', Format('cells without a def %d'#9'%s', [lCount, lGate]));
      end;

    begin
      TrSay('mode', Format('translation %s'#9'hide ignored %s'#9'hide never show %s'#9'hide unused %s', [
        BoolToStr(xeContext.Settings.TranslationMode, True), BoolToStr(xeContext.Settings.HideIgnored, True),
        BoolToStr(xeContext.Settings.HideNeverShow, True), BoolToStr(wbHideUnused, True)]));
      case aEntry of
        1: begin
          Build([aRecord, aTarget]);
          var lRow := TrRow('FULL', 0);
          if Assigned(lRow) then
            TrEditGate('edit name', lRow);
          TrHeaderDrop;
        end;
        2: TrMove;
        3: TrDrop('drop stage', 'Stage');
        4: TrDrop('drop name', 'FULL');
        5: TrValue;
        6: TrSheet;
        7: TrNavOffers;
        8: TrDrop('drop empty name', 'FULL', 0);
        9: begin
          TrDialog('dialog dblclick', 'Hallo Welt', False);
          TrDialog('dialog edit', 'Guten Tag', True);
        end;
        10: TrDrop('drop ignored source', 'DATA', 1, True, 'EDID');
        11: TrUndefined;
      else
        TrSay('entry', 'no route for this entry');
      end;
    end;

  begin
    if xeTestSwitches.ViewTreeApplyFixups then begin
      ApplyFixupsProbe;
      Exit;
    end;
    if xeTestSwitches.ViewTreeTranslateRoutes then begin
      TranslateRoutesProbe;
      Exit;
    end;
    if xeTestSwitches.ViewTreeNavVWD then begin
      NavVWDProbe;
      Exit;
    end;
    if xeTestSwitches.ViewTreeRefByRemove then begin
      RefByRemoveProbe;
      Exit;
    end;
    if xeTestSwitches.ViewTreeHeaderRemove then begin
      HeaderRemoveProbe;
      Exit;
    end;
    if xeTestSwitches.ViewTreeHeaderDrop then begin
      HeaderDropProbe;
      Exit;
    end;
    if (xeTestSwitches.ViewTreeMasters <> '') and (xeTestSwitches.ViewTreeGesture <> '') then begin
      RunMasters(xeTestSwitches.ViewTreeGesture);
      Exit;
    end;
    if xeTestSwitches.ViewTreeMasters <> '' then begin
      Run('copy multiple, masters ' + xeTestSwitches.ViewTreeMasters, False, True);
      Exit;
    end;
    if xeTestSwitches.ViewTreeProtected then begin
      var lAllowEditGameMaster := xeContext.Settings.AllowEditGameMaster;
      try
        xeContext.Settings.AllowEditGameMaster := False;
        RunCompare('copy to selected, protected target', False, mgCopyProtected);
        RunCompare('copy to selected, protected missing', False, mgCopyMissing);
        Run('copy multiple, protected target', False, True);
        xeContext.Settings.AllowEditGameMaster := True;
        Run('copy multiple, game master editable', False, True);
      finally
        xeContext.Settings.AllowEditGameMaster := lAllowEditGameMaster;
      end;
      Exit;
    end;
    RunCompare('set to default', False, mgSetToDefault);
    RunCompare('set to default, switched', True, mgSetToDefault);
    RunCompare('drop', False, mgDrop);
    RunCompare('drop, switched', True, mgDrop);
    RunCompare('copy to selected', False, mgCopyToSelected);
    RunCompare('copy to selected, switched', True, mgCopyToSelected);
    RunCompare('add', False, mgAdd);
    RunCompare('add, switched', True, mgAdd);
    RunCompare('edit in place', False, mgEditLeaf);
    RunCompare('edit in place, switched', True, mgEditLeaf);
    RunCompare('edit in place, struct', False, mgEditStruct);
    RunCompare('edit in place, struct, switched', True, mgEditStruct);
    RunCompare('remove from selected', False, mgRemove);
    RunCompare('remove from selected, switched', True, mgRemove);
    RunCompare('header drop', False, mgHeaderDropped);
    RunCompare('header drop, switched', True, mgHeaderDropped);
    Run('edit', False, False);
    Run('edit, switched', True, False);
    RunMemo('edit, memo changed');
    Run('copy multiple', False, True);
    Run('copy multiple, switched', True, True);
  end;

begin
  lLines := TStringList.Create;
  lList := TStringList.Create;
  try
    lLines.Add('# xEdit view tree probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# list = ' + xeTestSwitches.ViewTreeList + ', hide = ' + xeTestSwitches.ViewTreeHide + ', hide no conflict = ' +
      BoolToStr(xeTestSwitches.ViewTreeHideNoConflict, True) + ', loading = ' + BoolToStr(xeTestSwitches.ViewTreeLoading, True) + ', reset = ' +
      BoolToStr(xeTestSwitches.ViewTreeReset, True) + ', focus = ' + IntToStr(xeTestSwitches.ViewTreeFocus) + ', floor = ' +
      BoolToStr(xeTestSwitches.ViewTreeFloor, True) + ', translate = ' + BoolToStr(xeTestSwitches.ViewTreeTranslate, True) + ', time = ' +
      IntToStr(xeTestSwitches.ViewTreeTime) + ', hide ignored = ' +
      BoolToStr(xeContext.Settings.HideIgnored, True) + ', hide never show = ' + BoolToStr(xeContext.Settings.HideNeverShow, True));
    lLines.Add('# Columns, tab separated: entry / row path / row ConflictAll / visible / per record column: element:ConflictThis:flags');
    CheckResult := 2;
    try
      if xeTestSwitches.ViewTreeHide <> '' then begin
        var lHidden := False;
        for var i := Low(Files) to High(Files) do
          if SameText(Files[i].FileName, xeTestSwitches.ViewTreeHide) then begin
            FrontNav.ConflictView.Hidden.Hide(Files[i]);
            lHidden := True;
          end;
        if not lHidden then
          raise Exception.Create('no module ' + xeTestSwitches.ViewTreeHide);
      end;
      if xeTestSwitches.ViewTreeHideNoConflict then
        ViewOptions.HideNoConflict := True;
      if xeTestSwitches.ViewTreeTranslate then
        xeContext.Settings.TranslationMode := True;
      if xeTestSwitches.ViewTreeTranslateRoutes then begin
        xeContext.Settings.HideIgnored := True;
        xeContext.Settings.HideNeverShow := True;
        wbHideUnused := True;
      end;
      if xeTestSwitches.ViewTreeFloor then
        xeContext.Settings.DontSave := True;
      if xeTestSwitches.ViewTreeModal or xeTestSwitches.ViewTreeIdle or xeTestSwitches.ViewTreeRemove then begin
        xeContext.Settings.DontSave := True;
        TestHost.TestViewModalAnswer := TTimer.Create(Self);
        TestHost.TestViewModalAnswer.Enabled := False;
        TestHost.TestViewModalAnswer.Interval := 300;
        TestHost.TestViewModalAnswer.OnTimer := TestViewModalAnswerTimer;
        TestHost.TestViewOptionsColor := clNone;
        System.SysUtils.DeleteFile(xeTestSwitches.ViewTreeFile + '.progress');
      end;
      lList.LoadFromFile(xeTestSwitches.ViewTreeList);
      var lEntry := 0;
      for var lLine in lList do begin
        if (Trim(lLine) = '') or lLine.StartsWith('#') then
          Continue;
        Inc(lEntry);
        lRecords := nil;
        for var lFormID in lLine.Split([',']) do
          lRecords := lRecords + [FindRecord(lFormID)];
        Build(lRecords);
        var lColumns := '';
        for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
          if Assigned(FrontView.ActiveRecords[i].Element) then
            lColumns := lColumns + ' ' + FrontView.ActiveRecords[i].Element._File.FileName
          else
            lColumns := lColumns + ' -';
        lLines.Add(Format('# entry %d: %s -> %s | %d columns:%s | %d root rows',
          [lEntry, Trim(lLine), lRecords[0].Name, Length(FrontView.ActiveRecords), lColumns, FrontView.vstView.RootNodeCount]));
        if Length(FrontView.ActiveRecords) = 0 then
          Continue;
        lLines.Add(IntToStr(lEntry) + #9 + 'root' + #9 + wbNameConflictAll[FrontView.ActiveRecords[0].ConflictAll] + #9 + '-' +
          Cells(@FrontView.ActiveRecords[0]));
        for var lNode in FrontView.vstView.Nodes(False) do
          lLines.Add(IntToStr(lEntry) + #9 + Path(lNode) + #9 +
            wbNameConflictAll[PViewNodeDatas(FrontView.ViewCells(lNode))[0].ConflictAll] + #9 +
            IfThen(FrontView.vstView.IsVisible[lNode], 'V', 'h') + Cells(FrontView.ViewCells(lNode)));
        var lStale := False;
        for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
          with FrontView.ActiveRecords[i] do
            if Assigned(Element) and (ElementGen <> Element.ElementGeneration) or
               Assigned(Container) and (ContainerGen <> Container.ElementGeneration) then
              lStale := True;
        lLines.Add(Format('# stale %d'#9'%s', [lEntry, BoolToStr(lStale, True)]));
        if xeTestSwitches.ViewTreeWalk then
          WalkProbe(lEntry);
        if xeTestSwitches.ViewTreeIdle then
          IdleProbe(lEntry, lRecords);
        Collapsed(lEntry);
        if xeTestSwitches.ViewTreeHeader then
          HeaderProbe(lEntry);
        if xeTestSwitches.ViewTreeModal and (Length(lRecords) > 1) then
          ModalProbe(lEntry, lRecords[0], lRecords[1], lRecords[High(lRecords)]);
        if xeTestSwitches.ViewTreeFocus > 0 then
          FocusProbe(lEntry, lRecords);
        if xeTestSwitches.ViewTreeFloor and (Length(lRecords) > 1) then
          FloorProbe(lEntry, lRecords);
        if xeTestSwitches.ViewTreeTime > 0 then
          TimeProbe(lEntry, lRecords);
        if xeTestSwitches.ViewTreeRemove then
          RemoveProbe(lEntry);
        if xeTestSwitches.ViewTreePopup then
          PopupProbe(lEntry);
      end;
      if xeTestSwitches.ViewTreeStyle <> '' then
        StyleProbe(xeTestSwitches.ViewTreeStyle);
      DoSetActiveRecord(IwbMainRecord(nil));
      if xeTestSwitches.ViewTreeHeader then
        HeaderProbe(0);
      CheckResult := 0;
    except
      on E: Exception do begin
        AddMessage('[Test View Tree] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.ViewTreeFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.ViewTreeFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lList.Free;
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.DoTestOptions;
begin
  xeContext.Settings.DontSave := True;
  TestHost.TestOptionsAnswer := TTimer.Create(Self);
  TestHost.TestOptionsAnswer.Enabled := False;
  TestHost.TestOptionsAnswer.Interval := 250;
  TestHost.TestOptionsAnswer.OnTimer := TestOptionsAnswerTimer;
  TestHost.TestOptionsTimer := TTimer.Create(Self);
  TestHost.TestOptionsTimer.Interval := 500;
  TestHost.TestOptionsTimer.OnTimer := TestOptionsRunTimer;
  TestHost.TestOptionsTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestOptionsRunTimer(Sender: TObject);
const
  cArms    : array[0..8] of string = ('unchanged', 'toggle', 'restore', 'toggle never show', 'restore never show',
    'toggle template hide', 'restore template hide', 'colour', 'restore colour');
  cVerdict : array[Boolean] of string = ('FAIL', 'PASS');
var
  lPathNode        : PVirtualNode;
  lPathStale       : Integer;
  lColourSaved     : TColor;
  lLines           : TStringList;
  lFailed          : Integer;
  lEpochBefore     : Cardinal;
  lEpochAfter      : Cardinal;
  lAlignBefore     : Boolean;
  lAlignAfter      : Boolean;
  lNeverShowBefore : Boolean;
  lNeverShowAfter  : Boolean;
  lPass            : Boolean;
  lTmp             : string;
  lNavRecords      : TDynMainRecords;
  lNavVerdicts     : TArray<string>;
  lNavGens         : TArray<Integer>;
  lNavEpoch        : Cardinal;

  function NavVerdict(const aRecord: IwbMainRecord): string;
  var
    lCA : TConflictAll;
    lCT : TConflictThis;
  begin
    FrontNav.ConflictLevelForMainRecord(aRecord, lCA, lCT);
    Result := wbNameConflictAll[lCA] + ' / ' + wbNameConflictThis[lCT];
  end;

  procedure NavBefore;
  var
    lFile : IwbFile;
  begin
    lNavRecords := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, xeTestSwitches.OptionsNav) then
        lFile := Files[i];
    if not Assigned(lFile) then
      raise Exception.Create('-testoptionsnav: no loaded file ' + xeTestSwitches.OptionsNav);
    SetLength(lNavRecords, lFile.RecordCount);
    SetLength(lNavVerdicts, lFile.RecordCount);
    SetLength(lNavGens, lFile.RecordCount);
    var lCount := 0;
    for var i := 0 to Pred(lFile.RecordCount) do begin
      var lRecord := lFile.Records[i];
      if lRecord.Signature = xeContext.GameDefObj.HeaderSignature then
        Continue;
      lNavRecords[lCount] := lRecord;
      lNavVerdicts[lCount] := NavVerdict(lRecord);
      lNavGens[lCount] := lRecord.ElementGeneration;
      Inc(lCount);
    end;
    SetLength(lNavRecords, lCount);
    lNavEpoch := FrontNav.ConflictView.Epoch;
  end;

  procedure NavAfter(const aArm: string);
  begin
    var lMoved := 0;
    var lStale := 0;
    var lExamples := 0;
    var lCachedStale := 0;
    var lEpochKept := FrontNav.ConflictView.Epoch = lNavEpoch;
    for var i := Low(lNavRecords) to High(lNavRecords) do begin
      var lGenKept := lNavRecords[i].ElementGeneration = lNavGens[i];
      var lCached := NavVerdict(lNavRecords[i]);
      lNavRecords[i].ResetConflict;
      var lFresh := NavVerdict(lNavRecords[i]);
      if lCached <> lFresh then begin
        Inc(lCachedStale);
        if lCachedStale <= 5 then
          lLines.Add(Format('# nav %s'#9'cached example'#9'%s'#9'cached %s'#9'fresh %s', [aArm, lNavRecords[i].Name, lCached, lFresh]));
      end;
      if lFresh <> lNavVerdicts[i] then begin
        Inc(lMoved);
        if lGenKept and lEpochKept then
          Inc(lStale);
        if lExamples < 5 then begin
          Inc(lExamples);
          lLines.Add(Format('# nav %s'#9'example'#9'%s'#9'before %s'#9'after %s'#9'generation %s'#9'epoch %s', [aArm,
            lNavRecords[i].Name, lNavVerdicts[i], lFresh, IfThen(lGenKept, 'kept', 'moved'), IfThen(lEpochKept, 'kept', 'moved')]));
        end;
      end;
    end;
    lLines.Add(Format('# nav %s'#9'file %s'#9'records %d'#9'moved %d'#9'moved with generation and epoch kept %d',
      [aArm, xeTestSwitches.OptionsNav, Length(lNavRecords), lMoved, lStale]));
    lLines.Add(Format('# nav %s'#9'cached verdict differs from fresh %d', [aArm, lCachedStale]));
    lNavRecords := nil;
  end;

  procedure PathCheck(const aArm: string);
  var
    lData : PNavNodeData;
    lBack : TColor;
    lFont : TColor;
  begin
    var lPending := False;
    var lRgn := CreateRectRgn(0, 0, 0, 0);
    try
      if GetUpdateRgn(FrontNav.vstNav.Handle, lRgn, False) > NULLREGION then
        lPending := RectInRegion(lRgn, FrontNav.vstNav.GetDisplayRect(lPathNode, NoColumn, False));
    finally
      DeleteObject(lRgn);
    end;
    FrontNav.vstNav.Repaint;
    lData := FrontNav.vstNav.GetNodeData(lPathNode);
    if lData.ConflictAll >= caNoConflict then
      lBack := wbLighter(ConflictAllToColor(lData.ConflictAll), 0.85)
    else
      lBack := FrontNav.vstNav.Color;
    lFont := wbDarker(ConflictThisToColor(lData.ConflictThis));
    var lStale := (lblPath.Color <> lBack) or (lblPath.Font.Color <> lFont);
    if lStale then
      Inc(lPathStale);
    lLines.Add(Format('# path %s'#9'nav %s / %s'#9'label %s / %s'#9'expected %s / %s'#9'%s'#9'row repaint pending %s', [aArm,
      wbNameConflictAll[lData.ConflictAll], wbNameConflictThis[lData.ConflictThis], ColorToString(lblPath.Color),
      ColorToString(lblPath.Font.Color), ColorToString(lBack), ColorToString(lFont), IfThen(lStale, 'STALE', 'current'),
      BoolToStr(lPending, True)]));
  end;

  procedure PathSelect;
  begin
    var lAt := Pos('@', xeTestSwitches.OptionsPath);
    if lAt < 2 then
      raise Exception.Create('-testoptionspath: not <FormID>@<module>: ' + xeTestSwitches.OptionsPath);
    var lFormID := TwbFormID.FromStr(Copy(xeTestSwitches.OptionsPath, 1, Pred(lAt)));
    var lModule := Copy(xeTestSwitches.OptionsPath, Succ(lAt), MaxInt);
    var lRecord: IwbMainRecord := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, lModule) then
        lRecord := Files[i].RecordByFormID[lFormID, True, True];
    if not Assigned(lRecord) then
      raise Exception.Create('-testoptionspath: no record ' + xeTestSwitches.OptionsPath);
    lPathNode := FrontNav.FindNodeForElement(lRecord);
    if not Assigned(lPathNode) then
      raise Exception.Create('-testoptionspath: no nav node for ' + lRecord.Name);
    FrontNav.vstNav.ClearSelection;
    FrontNav.vstNav.FocusedNode := lPathNode;
    FrontNav.vstNav.Selected[lPathNode] := True;
    FrontNav.vstNav.ScrollIntoView(lPathNode, True);
    FrontNav.vstNav.Repaint;
    FrontNav.vstNavChange(FrontNav.vstNav, lPathNode);
    TestHost.TestOptionsColourAll := PNavNodeData(FrontNav.vstNav.GetNodeData(lPathNode)).ConflictAll;
    lColourSaved := wbColorConflictAll[TestHost.TestOptionsColourAll];
    lLines.Add('# path record' + #9 + lRecord.Name);
    PathCheck('selected');
  end;

begin
  TestHost.TestOptionsTimer.Enabled := False;
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit options epoch probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# Columns, tab separated: arm, toggled, dialog shown, dialog align, epoch before, epoch after, align before, align after, ' +
      'dialog never show, never show before, never show after, verdict');
    lFailed := 0;
    lPathNode := nil;
    lPathStale := 0;
    try
      if xeTestSwitches.OptionsPath <> '' then
        PathSelect;
      for var lArm := Low(cArms) to High(cArms) do begin
        if (lArm in [7, 8]) and not Assigned(lPathNode) then
          Continue;
        TestHost.TestOptionsToggle := lArm in [1, 2];
        TestHost.TestOptionsToggleNeverShow := lArm in [3, 4];
        TestHost.TestOptionsToggleTemplate := lArm in [5, 6];
        TestHost.TestOptionsColourSet := lArm in [7, 8];
        if lArm <> 7 then
          TestHost.TestOptionsColourValue := lColourSaved
        else if lColourSaved = TColor($004080FF) then
          TestHost.TestOptionsColourValue := TColor($0080FF40)
        else
          TestHost.TestOptionsColourValue := TColor($004080FF);
        TestHost.TestOptionsShown := False;
        var lTemplateBefore := wbActorTemplateHide;
        lEpochBefore := FrontNav.ConflictView.Epoch;
        lAlignBefore := FrontNav.ConflictView.AlignArrayElements;
        lNeverShowBefore := xeContext.Settings.HideNeverShow;
        if xeTestSwitches.OptionsNav <> '' then
          NavBefore;
        if xeTestSwitches.OptionsClose and (lArm = 1) then begin
          System.SysUtils.DeleteFile(xeTestSwitches.OptionsFile + '.progress');
          TestHost.TestOptionsClosePosted := False;
          TestHost.TestOptionsCloseTimer := TTimer.Create(Self);
          TestHost.TestOptionsCloseTimer.Interval := 1;
          TestHost.TestOptionsCloseTimer.OnTimer := TestOptionsCloseTimerTimer;
        end;
        TestHost.TestOptionsAnswer.Enabled := True;
        try
          try
            mniNavOptionsClick(nil);
            if Assigned(TestHost.TestOptionsCloseTimer) then
              TFile.AppendAllText(xeTestSwitches.OptionsFile + '.progress', 'Options handler returned' + sLineBreak);
          except
            on E: Exception do begin
              if Assigned(TestHost.TestOptionsCloseTimer) then
                TFile.AppendAllText(xeTestSwitches.OptionsFile + '.progress', 'Options handler raised ' + E.ClassName + ': ' + E.Message + sLineBreak);
              raise;
            end;
          end;
        finally
          TestHost.TestOptionsAnswer.Enabled := False;
          TestHost.TestOptionsColourSet := False;
          FreeAndNil(TestHost.TestOptionsCloseTimer);
        end;
        if Assigned(lPathNode) then
          PathCheck(cArms[lArm]);
        if xeTestSwitches.OptionsNav <> '' then
          NavAfter(cArms[lArm]);
        lEpochAfter := FrontNav.ConflictView.Epoch;
        lAlignAfter := FrontNav.ConflictView.AlignArrayElements;
        lNeverShowAfter := xeContext.Settings.HideNeverShow;
        lPass := TestHost.TestOptionsShown and (TestHost.TestOptionsDialogAlign = lAlignBefore) and (TestHost.TestOptionsDialogNeverShow = lNeverShowBefore) and
          ((lAlignAfter <> lAlignBefore) = TestHost.TestOptionsToggle) and ((lNeverShowAfter <> lNeverShowBefore) = TestHost.TestOptionsToggleNeverShow) and
          ((wbActorTemplateHide <> lTemplateBefore) = TestHost.TestOptionsToggleTemplate);
        if not (TestHost.TestOptionsToggleNeverShow or TestHost.TestOptionsToggleTemplate) then
          lPass := lPass and ((lEpochAfter <> lEpochBefore) = TestHost.TestOptionsToggle);
        if TestHost.TestOptionsToggleTemplate then
          lLines.Add(Format('# %s'#9'actor template hide %s -> %s', [cArms[lArm], BoolToStr(lTemplateBefore, True),
            BoolToStr(wbActorTemplateHide, True)]));
        if not lPass then
          Inc(lFailed);
        lLines.Add(string.Join(#9, [cArms[lArm], BoolToStr(TestHost.TestOptionsToggle, True), BoolToStr(TestHost.TestOptionsShown, True),
          BoolToStr(TestHost.TestOptionsDialogAlign, True), lEpochBefore.ToString, lEpochAfter.ToString, BoolToStr(lAlignBefore, True),
          BoolToStr(lAlignAfter, True), BoolToStr(TestHost.TestOptionsDialogNeverShow, True), BoolToStr(lNeverShowBefore, True),
          BoolToStr(lNeverShowAfter, True), cVerdict[lPass]]));
        AddMessage(Format('[Test Options] %s: epoch %d -> %d, align %s -> %s, never show %s -> %s, %s', [cArms[lArm], lEpochBefore,
          lEpochAfter, BoolToStr(lAlignBefore, True), BoolToStr(lAlignAfter, True), BoolToStr(lNeverShowBefore, True),
          BoolToStr(lNeverShowAfter, True), cVerdict[lPass]]));
      end;
      if Assigned(lPathNode) then
        lLines.Add(Format('# path stale %d', [lPathStale]));
      if xeTestSwitches.OptionsNav <> '' then
        for var lReset := 0 to 1 do begin
          NavBefore;
          TestHost.TestOptionsToggle := True;
          TestHost.TestOptionsToggleNeverShow := False;
          TestHost.TestOptionsToggleTemplate := False;
          TestHost.TestOptionsAnswer.Enabled := True;
          try
            mniNavOptionsClick(nil);
          finally
            TestHost.TestOptionsAnswer.Enabled := False;
          end;
          var lWatch := TStopwatch.StartNew;
          FrontNav.ResetAllConflict;
          lLines.Add(Format('# nav reset all conflict'#9'%d ms', [lWatch.ElapsedMilliseconds]));
          NavAfter(IfThen(lReset = 0, 'toggle then reset', 'restore then reset'));
        end;
      if lFailed = 0 then
        CheckResult := 0
      else
        CheckResult := 1;
    except
      on E: Exception do begin
        AddMessage('[Test Options] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
        CheckResult := 255;
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.OptionsFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.OptionsFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.TestOptionsCloseTimerTimer(Sender: TObject);
begin
  if TestHost.TestOptionsClosePosted or pnlClient.Enabled then
    Exit;
  TestHost.TestOptionsClosePosted := True;
  TFile.AppendAllText(xeTestSwitches.OptionsFile + '.progress', 'close posted during the reset: ' + wbCurrentAction + sLineBreak);
  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

procedure TxeTestFormHelper.TestOptionsAnswerTimer(Sender: TObject);
var
  lForm: TfrmOptions;
begin
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] is TfrmOptions) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := TfrmOptions(Screen.CustomForms[i]);
      TestHost.TestOptionsShown := True;
      TestHost.TestOptionsDialogAlign := lForm.cbAlignArrayElements.Checked;
      TestHost.TestOptionsDialogNeverShow := lForm.cbHideNeverShow.Checked;
      if TestHost.TestOptionsToggle then
        lForm.cbAlignArrayElements.Checked := not lForm.cbAlignArrayElements.Checked;
      if TestHost.TestOptionsToggleNeverShow then
        lForm.cbHideNeverShow.Checked := not lForm.cbHideNeverShow.Checked;
      if TestHost.TestOptionsToggleTemplate then
        lForm.cbActorTemplateHide.Checked := not lForm.cbActorTemplateHide.Checked;
      if TestHost.TestOptionsColourSet then
        wbColorConflictAll[TestHost.TestOptionsColourAll] := TestHost.TestOptionsColourValue;
      lForm.ModalResult := mrOk;
      Exit;
    end;
end;

procedure TxeTestFormHelper.TestViewModalAnswerTimer(Sender: TObject);
begin
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      var lReplaced := FrontView.ViewTreeGeneration <> TestHost.TestViewModalGeneration;
      TestHost.TestViewModalSeen := TestHost.TestViewModalSeen + ' ' + Screen.CustomForms[i].ClassName + IfThen(lReplaced, ':replaced', ':kept') +
        IfThen(IsWindowEnabled(Handle), ':main-enabled', ':main-disabled');
      if TestHost.TestViewModalPages and (Screen.CustomForms[i] is TfrmViewElements) then begin
        var lView := TfrmViewElements(Screen.CustomForms[i]).pcView;
        for var p := 0 to Pred(lView.PageCount) do
          for var c := 0 to Pred(lView.Pages[p].ControlCount) do
            if lView.Pages[p].Controls[c] is TSynMemo then
              TestHost.TestViewModalSeen := TestHost.TestViewModalSeen + Format('(page %d %s %s)', [p, lView.Pages[p].Caption,
                IfThen(TSynMemo(lView.Pages[p].Controls[c]).ReadOnly, 'ro', 'rw')]);
      end;
      if (TestHost.TestViewModalMemo <> '') and (Screen.CustomForms[i] is TfrmViewElements) then begin
        var lPage := TfrmViewElements(Screen.CustomForms[i]).pcView.ActivePage;
        if Assigned(lPage) then
          for var c := 0 to Pred(lPage.ControlCount) do
            if (lPage.Controls[c] is TSynMemo) and not TSynMemo(lPage.Controls[c]).ReadOnly then begin
              TSynMemo(lPage.Controls[c]).Text := TestHost.TestViewModalMemo;
              TSynMemo(lPage.Controls[c]).Modified := True;
              TestHost.TestViewModalSeen := TestHost.TestViewModalSeen + '(memo set on ' + lPage.Caption + ')';
            end;
      end;
      if Screen.CustomForms[i] is TfrmOptions then begin
        if TestHost.TestViewOptionsFlip <> '' then
          with Screen.CustomForms[i].FindComponent(TestHost.TestViewOptionsFlip) as TCheckBox do
            Checked := not Checked;
        if TestHost.TestViewOptionsColor <> clNone then
          wbColorConflictAll[FrontView.ViewHeaderConflictAll] := TestHost.TestViewOptionsColor;
      end;
      Screen.CustomForms[i].ModalResult := mrOk;
      Exit;
    end;
  var lWnd: HWND := 0;
  repeat
    lWnd := FindWindowEx(0, lWnd, '#32770', nil);
    if (lWnd <> 0) and IsWindowVisible(lWnd) and IsWindowEnabled(lWnd) and
       (GetWindowThreadProcessId(lWnd, nil) = MainThreadID) then begin
      var lReplaced := FrontView.ViewTreeGeneration <> TestHost.TestViewModalGeneration;
      var lCaption: array[0..255] of Char;
      GetWindowText(lWnd, lCaption, Length(lCaption));
      TestHost.TestViewModalSeen := TestHost.TestViewModalSeen + ' "' + string(lCaption) + '"' + IfThen(lReplaced, ':replaced', ':kept') +
        IfThen(IsWindowEnabled(Handle), ':main-enabled', ':main-disabled');
      if SameText(xeTestSwitches.ViewTreeMasters, 'no') then
        SendMessage(lWnd, WM_USER + 102, IDNO, 0)
      else
        SendMessage(lWnd, WM_USER + 102, IDYES, 0);
      Exit;
    end;
  until lWnd = 0;
end;

procedure TxeTestFormHelper.DoTestCopyIntoGap;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  TestHost.TestCopyIntoGapTimer := TTimer.Create(Self);
  TestHost.TestCopyIntoGapTimer.Interval := 500;
  TestHost.TestCopyIntoGapTimer.OnTimer := TestCopyIntoGapRunTimer;
  TestHost.TestCopyIntoGapTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestCopyIntoGapRunTimer(Sender: TObject);

  function ElementText(const aElement: IwbElement): string;
  var
    lContainer : IwbContainerElementRef;
  begin
    if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
      Result := '';
      for var i := 0 to Pred(lContainer.ElementCount) do begin
        if i > 0 then
          Result := Result + ' | ';
        Result := Result + ElementText(lContainer.Elements[i]);
      end;
    end else
      Result := aElement.EditValue;
  end;

  procedure AddContainer(aLines: TStrings; const aTag: string; const aContainer: IwbContainerElementRef);
  var
    lRows : string;
  begin
    lRows := '';
    for var i := 0 to Pred(aContainer.ElementCount) do begin
      aLines.Add(aTag + #9 + IntToStr(i) + #9 + ElementText(aContainer.Elements[i]));
      lRows := lRows + ' ' + IntToStr(aContainer.Elements[i].SortOrder);
    end;
    aLines.Add('# ' + aTag + ' rows:' + lRows);
  end;

var
  lLines       : TStringList;
  lSource      : IwbMainRecord;
  lRecord      : IwbMainRecord;
  lColumn      : Integer;
  lGapNode     : PVirtualNode;
  lNodeDatas   : PViewNodeDatas;
  lParentDatas : PViewNodeDatas;
  lGapSource   : IwbElement;
  lContainer   : IwbContainerElementRef;
  lTmp         : string;
begin
  TestHost.TestCopyIntoGapTimer.Enabled := False;
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit copy-into-gap probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# record = ' + xeTestSwitches.CopyIntoGapRecord + ', source = ' + xeTestSwitches.CopyIntoGapSource + ', op = ' + xeTestSwitches.CopyIntoGapOp);
    lLines.Add('# Columns, tab separated: what / index / text; the "#" rows lines carry each element''s SortOrder');
    CheckResult := 2;
    try
      lSource := nil;
      var lFormID := TwbFormID.FromStr(xeTestSwitches.CopyIntoGapRecord);
      for var i := Low(Files) to High(Files) do
        if SameText(Files[i].FileName, xeTestSwitches.CopyIntoGapSource) then
          lSource := Files[i].RecordByFormID[lFormID, True, True];
      if not Assigned(lSource) then
        raise Exception.Create('no record ' + xeTestSwitches.CopyIntoGapRecord + ' in ' + xeTestSwitches.CopyIntoGapSource);

      var lFile := AddNewFileName('CopyIntoGap.esp', False, False);
      if not AddRequiredMasters(lSource, lFile, False, True) then
        raise Exception.Create('the masters of ' + lSource.Name + ' could not be added');
      lRecord := lFile.AddCopy(lSource, [cfDeepCopy], wbNoCopyRules) as IwbMainRecord;
      if not Assigned(lRecord) then
        raise Exception.Create('no override of ' + lSource.Name + ' was created');

      DoSetActiveRecord(lRecord);
      FrontView.vstView.FullExpand;
      lColumn := -1;
      for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
        if Assigned(FrontView.ActiveRecords[i].Element) and FrontView.ActiveRecords[i].Element.Equals(lRecord) then
          lColumn := i;
      if lColumn < 0 then
        raise Exception.Create('the override is not a column of the View tab');
      lLines.Add('columns' + #9 + IntToStr(Length(FrontView.ActiveRecords)) + #9 + 'target ' + IntToStr(lColumn) + ' ' + lFile.FileName);

      lGapNode := nil;
      lGapSource := nil;
      lParentDatas := nil;
      for var lNode in FrontView.vstView.Nodes(False) do begin
        lNodeDatas := FrontView.ViewCells(lNode);
        if lNode.Parent = FrontView.vstView.RootNode then
          lParentDatas := @FrontView.ActiveRecords[0]
        else
          lParentDatas := FrontView.ViewCells(lNode.Parent);
        if not Assigned(lNodeDatas) or not Assigned(lParentDatas) then
          Continue;
        if not (vnfIsAligned in lParentDatas[lColumn].ViewNodeFlags) or Assigned(lNodeDatas[lColumn].Element) or
           not Assigned(lParentDatas[lColumn].Element) then
          Continue;
        for var k := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
          if (k <> lColumn) and Assigned(lNodeDatas[k].Element) then begin
            lGapSource := lNodeDatas[k].Element;
            Break;
          end;
        if Assigned(lGapSource) then begin
          lGapNode := lNode;
          Break;
        end;
      end;
      if not Assigned(lGapNode) then
        raise Exception.Create('no aligned gap in the override''s column');
      if not Supports(lParentDatas[lColumn].Element, IwbContainerElementRef, lContainer) then
        raise Exception.Create('the gap''s parent is not a container');
      lLines.Add('gap' + #9 + IntToStr(lGapNode.Index) + #9 + lContainer.Path);
      var lGapMemoryIndex: Integer;
      var lGapValid := wbConflictAlignedGap(lParentDatas[lColumn], lGapNode.Index, lGapMemoryIndex);
      lLines.Add('# gap valid' + #9 + BoolToStr(lGapValid, True) + #9 + 'memory index ' + IntToStr(lGapMemoryIndex));
      lLines.Add('source' + #9 + '-' + #9 + ElementText(lGapSource));
      AddContainer(lLines, 'before', lContainer);

      if SameText(xeTestSwitches.CopyIntoGapOp, 'popup') then begin
        FrontView.OverrideViewFocusedNode := lGapNode;
        try
          FrontView.vstView.FocusedColumn := Succ(lColumn);
          pmuViewPopup(Self);
          lLines.Add('popup' + #9 + 'add visible' + #9 + BoolToStr(mniViewAdd.Visible and mniViewAdd.Enabled, True));
        finally
          FrontView.OverrideViewFocusedNode := nil;
        end;
      end else if SameText(xeTestSwitches.CopyIntoGapOp, 'dragover') then begin
        var lTargetNode := lGapNode;
        var lTargetIndex: Integer;
        var lTargetElement: IwbElement;
        var lAlignedMemoryIndex: Integer;
        var lAccept := FrontView.GetTargetElement(FrontView.vstView, lTargetNode, Succ(lColumn), lTargetIndex, lTargetElement, lAlignedMemoryIndex) and
          (lTargetElement <> lGapSource) and lTargetElement.CanAssign(lTargetIndex, lGapSource, True);
        lLines.Add('dragover' + #9 + 'accept' + #9 + BoolToStr(lAccept, True));
        lLines.Add('# dragover aligned memory index' + #9 + IntToStr(lAlignedMemoryIndex));
      end else if SameText(xeTestSwitches.CopyIntoGapOp, 'drop') then begin
        lLines.Add('drop' + #9 + 'performed' + #9 + BoolToStr(FrontView.PerformDrop(FrontView.vstView, lGapNode, Succ(lColumn), lGapSource), True));
        AddContainer(lLines, 'after', lContainer);
      end else begin
        FrontView.OverrideViewFocusedNode := lGapNode;
        try
          FrontView.vstView.FocusedColumn := Succ(lColumn);
          pmuViewPopup(Self);
          var lClicked := mniViewAdd.Visible and mniViewAdd.Enabled;
          if lClicked then
            if mniViewAdd.Count > 0 then
              mniViewAdd.Items[0].Click
            else
              mniViewAdd.Click;
          lLines.Add('add' + #9 + 'clicked' + #9 + BoolToStr(lClicked, True));
        finally
          FrontView.OverrideViewFocusedNode := nil;
        end;
        AddContainer(lLines, 'after', lContainer);
      end;
      CheckResult := 0;
    except
      on E: Exception do begin
        AddMessage('[Test Copy Into Gap] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.CopyIntoGapFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.CopyIntoGapFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

function TestFileIDText(const aFile: IwbFile): string;
begin
  if aFile.HasLoadOrderFileID then
    Result := aFile.LoadOrderFileID.ToString
  else
    Result := 'no slot';
end;

procedure TxeTestFormHelper.DoTestNewFile;
begin
  xeContext.Settings.DontSave := True;
  if xeTestSwitches.NewFileCompareTo = '' then begin
    DoTestNewFileReport;
    Exit;
  end;
  for var lFile in Files do
    if SameText(lFile.FileName, xeTestSwitches.NewFileModule) then begin
      DoCompareTo(lFile, xeTestSwitches.NewFileCompareTo);
      if xeContext.LoaderDone then
        DoTestNewFileReport('the compare load of ' + xeTestSwitches.NewFileCompareTo + ' did not start');
      Exit;
    end;
  DoTestNewFileReport('no module ' + xeTestSwitches.NewFileModule);
end;

procedure TxeTestFormHelper.DoTestNewFileReport(const aFailure: string);
var
  lLines    : TStringList;
  lMasters  : TStringList;
  lNew      : IwbFile;
  lLast     : IwbFile;
  lShared   : string;
  lSharedID : string;
  lRefused  : Boolean;
  lTmp      : string;
begin
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit new-file probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# compareto = ' + xeTestSwitches.NewFileCompareTo + ', module = ' + xeTestSwitches.NewFileModule +
      ', overload = ' + IfThen(xeTestSwitches.NewFileTemplate, 'template', 'boolean'));
    lLines.Add('# Columns, tab separated: what / file / load order / load order FileID / text');
    CheckResult := 2;
    try
      if aFailure <> '' then
        raise Exception.Create(aFailure);
      if xeContext.LoaderError then
        raise Exception.Create('an error occured while loading the compare to module');
      for var lFile in Files do
        lLines.Add('file' + #9 + lFile.FileName + #9 + IntToStr(lFile.LoadOrder) + #9 + TestFileIDText(lFile) + #9 +
          IfThen(fsIsCompareLoad in lFile.FileStates, 'compare load', ''));

      var lName := 'xeNewFileProbe.esp';
      if xeTestSwitches.NewFileTemplate then begin
        var lTemplates := xeContext.ModuleList.ModulesByLoadOrder(True).FilteredByFlag(mfValid).FilteredByFlag(mfTemplate);
        if Length(lTemplates) = 0 then
          raise Exception.Create('no module template');
        lName := 'xeNewFileProbe' + lTemplates[0].miExtension.ToString;
        lNew := AddNewFileName(lName, lTemplates[0]);
      end else
        lNew := AddNewFileName(lName, False, False);
      if not Assigned(lNew) then
        raise Exception.Create('no new file was created');
      if not SameText(lNew.FileName, lName) or not lNew.Equals(Files[High(Files)]) then
        raise Exception.Create('the new file is ' + lNew.FileName + ', not a new ' + lName);
      lShared := '';
      lSharedID := '';
      lLast := nil;
      for var lFile in Files do
        if not lFile.Equals(lNew) then begin
          if lFile.LoadOrder = lNew.LoadOrder then
            lShared := lShared + ' ' + lFile.FileName;
          if lFile.HasLoadOrderFileID and lNew.HasLoadOrderFileID and (lFile.LoadOrderFileID = lNew.LoadOrderFileID) then
            lSharedID := lSharedID + ' ' + lFile.FileName;
          if not (fsIsCompareLoad in lFile.FileStates) and not lFile.IsNotPlugin and
             (not Assigned(lLast) or (lFile.LoadOrder > lLast.LoadOrder)) then
            lLast := lFile;
        end;
      lLines.Add('new' + #9 + lNew.FileName + #9 + IntToStr(lNew.LoadOrder) + #9 + TestFileIDText(lNew) + #9 +
        'shares its load order with:' + lShared + '; its FileID with:' + lSharedID);
      if not Assigned(lLast) then
        raise Exception.Create('no module was loaded');

      lRefused := False;
      lMasters := TStringList.Create;
      try
        lMasters.AddObject(lLast.FileName, Pointer(lLast));
        try
          AddRequiredMasters(lMasters, lNew, True);
          var lAdded := False;
          for var m := 0 to Pred(lNew.MasterCount[True]) do
            if lNew.Masters[m, True].Equals(lLast) then
              lAdded := True;
          if lAdded then
            lLines.Add('master' + #9 + lLast.FileName + #9 + IntToStr(lLast.LoadOrder) + #9 + TestFileIDText(lLast) + #9 + 'added')
          else begin
            lRefused := True;
            lLines.Add('master' + #9 + lLast.FileName + #9 + IntToStr(lLast.LoadOrder) + #9 + TestFileIDText(lLast) + #9 +
              'not among the masters afterwards');
          end;
        except
          on E: Exception do begin
            lRefused := True;
            lLines.Add('master' + #9 + lLast.FileName + #9 + IntToStr(lLast.LoadOrder) + #9 + TestFileIDText(lLast) + #9 +
              'refused: ' + E.Message);
          end;
        end;
      finally
        lMasters.Free;
      end;
      if (lShared <> '') or (lSharedID <> '') or lRefused then
        CheckResult := 1
      else
        CheckResult := 0;
    except
      on E: Exception do begin
        AddMessage('[Test New File] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.NewFileFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.NewFileFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.DoTestGameLink;
begin
  xeContext.Settings.DontSave := True;
  TestHost.TestGameLinkTarget := nil;
  try
    if xeContext.GameDefObj.GameMode = gmTES4 then begin
      if (xeTestSwitches.GameLinkMyGames = '') or not xeContext.Settings.MyGamesTheGamePath.EndsWith('\') or
         not SameText(IncludeTrailingPathDelimiter(xeTestSwitches.GameLinkMyGames), xeContext.Settings.MyGamesTheGamePath) then
        raise Exception.Create('Oblivion links through Pluggy''s files under My Games: name a scratch folder with -M:<folder>\');
      if SameText(xeTestSwitches.GameLinkLocked, 'badutf8') then
        raise Exception.Create('Oblivion''s link decodes its files with the system code page, which cannot fail');
    end else if xeTestSwitches.GameLinkPluggy <> '' then
      raise Exception.Create('-testgamelinkpluggy needs Oblivion');
    var lModule: IwbFile := nil;
    for var lFile in Files do
      if SameText(lFile.FileName, xeTestSwitches.GameLinkModule) and not (fsIsCompareLoad in lFile.FileStates) then
        lModule := lFile;
    if not Assigned(lModule) then
      raise Exception.Create('no module ' + xeTestSwitches.GameLinkModule);
    TestHost.TestGameLinkSecond := nil;
    for var j := 0 to Pred(lModule.RecordCount) do begin
      var lRecord := lModule.Records[j];
      if (lRecord.Signature <> 'TES4') and lRecord.MasterOrSelf.Equals(lRecord) and not lRecord.IsInjected then
        if not Assigned(TestHost.TestGameLinkTarget) then
          TestHost.TestGameLinkTarget := lRecord
        else if lRecord.EditorID <> '' then begin
          TestHost.TestGameLinkSecond := lRecord;
          Break;
        end;
    end;
    if not Assigned(TestHost.TestGameLinkTarget) then
      raise Exception.Create('no record of its own in ' + lModule.FileName);
    if (xeTestSwitches.GameLinkRefusedClose or (xeTestSwitches.GameLinkLocked <> '') or (xeTestSwitches.GameLinkPluggy <> '')) and
       not Assigned(TestHost.TestGameLinkSecond) then
      raise Exception.Create('no second record of its own with an EditorID in ' + lModule.FileName);
    if xeTestSwitches.GameLinkRefusedClose then begin
      xeContext.Settings.DontSave := False;
      EditWarnOk := True;
    end;
    if xeContext.GameDefObj.GameMode = gmTES4 then begin
      TestGameLinkWriteFile(TestGameLinkPluggyFile('ViewInventory'), 'ItemID,EnchantmentID'#13#10'00000000,00000000'#13#10);
      if not SameText(xeTestSwitches.GameLinkPluggy, 'missing') then
        TestGameLinkWriteFile(TestGameLinkPluggyFile('ViewSpells'), 'SpellID,Name'#13#10'00000000,none'#13#10)
      else if FileExists(TestGameLinkPluggyFile('ViewSpells')) and not System.SysUtils.DeleteFile(TestGameLinkPluggyFile('ViewSpells')) then
        RaiseLastOSError;
    end;
    TestGameLinkPointAt(TestHost.TestGameLinkTarget);
    DoSetActiveRecord(nil);
    pmuMainPopup(Self);
    if not mniMainPluggyLinkReference.Visible then
      raise Exception.Create('GameLink is not offered');
    mniMainPluggyLinkReference.Checked := True;
    mniMainPluggyLinkReference.Click;
  except
    on E: Exception do begin
      TestHost.TestGameLinkTarget := nil;
      CheckResult := 2;
      TestGameLinkWrite('# FAILED: ' + E.ClassName + ': ' + E.Message);
      Exit;
    end;
  end;
  TestHost.TestGameLinkStart := GetTickCount64;
  TestHost.TestGameLinkTimer := TTimer.Create(Self);
  TestHost.TestGameLinkTimer.Interval := 250;
  TestHost.TestGameLinkTimer.OnTimer := TestGameLinkRunTimer;
  TestHost.TestGameLinkTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestGameLinkPointAt(const aRecord: IwbMainRecord);
begin
  TestHost.TestGameLinkPointed := GetTickCount64;
  try
    if xeContext.GameDefObj.GameMode = gmTES4 then
      TestGameLinkWriteFile(TestGameLinkPluggyFile('ViewWorld'), TestGameLinkPluggyWorld(aRecord))
    else
      TestGameLinkWriteFile(xeContext.Settings.DataPath + 'xEdit\xEditLink.ini', '[Console]'#13#10'selectedRefID=' + aRecord.LoadOrderFormID.ToString + #13#10);
  except
    on E: Exception do
      Inc(TestHost.TestGameLinkPointFailures);
  end;
end;

function TxeTestFormHelper.TestGameLinkPluggyFile(const aView: string): string;
begin
  Result := xeContext.Settings.MyGamesTheGamePath + 'Pluggy\User Files\Pluggy' + xeContext.GameDefObj.AppName + aView + '.csv';
end;

function TxeTestFormHelper.TestGameLinkPluggyWorld(const aRecord: IwbMainRecord): string;
begin
  Result := 'RefID,BaseID'#13#10;
  for var i := 1 to 150 do
    Result := Result + '00000000,00000000'#13#10;
  Result := Result + aRecord.LoadOrderFormID.ToString + ',' + aRecord.LoadOrderFormID.ToString + #13#10;
end;

procedure TxeTestFormHelper.TestGameLinkWriteFile(const aFileName, aText: string);
begin
  ForceDirectories(ExtractFilePath(aFileName));
  var lBytes := TEncoding.ASCII.GetBytes(aText);
  var lStream := TFileStream.Create(aFileName, fmCreate or fmShareDenyWrite);
  try
    lStream.WriteBuffer(lBytes[0], Length(lBytes));
  finally
    lStream.Free;
  end;
end;

procedure TxeTestFormHelper.TestGameLinkRunTimer(Sender: TObject);

  function ActiveText: string;
  begin
    Result := 'none';
    if Assigned(FrontView.ActiveRecord) then
      Result := FrontView.ActiveRecord.Name + #9 + FrontView.ActiveRecord._File.FileName + #9 + FrontView.ActiveRecord.LoadOrderFormID.ToString;
  end;

begin
  case TestHost.TestGameLinkPhase of
    5: begin
      if GetTickCount64 < TestHost.TestGameLinkStart + 3000 then
        Exit;
      var lSecond := TestHost.TestGameLinkSecond;
      var lStayed := Assigned(FrontView.ActiveRecord) and FrontView.ActiveRecord.Equals(lSecond.WinningOverride);
      TestHost.TestGameLinkTimer.Enabled := False;
      TestHost.TestGameLinkSecond := nil;
      if lStayed then
        CheckResult := 0
      else
        CheckResult := 1;
      xeContext.Settings.DontSave := True;
      TestGameLinkWrite(TestHost.TestGameLinkBody + #13#10 +
        'second' + #9 + lSecond.Name + #9 + lSecond._File.FileName + #9 + lSecond.LoadOrderFormID.ToString + #13#10 +
        'after' + #9 + ActiveText + #13#10 +
        'pointfailures' + #9 + IntToStr(TestHost.TestGameLinkPointFailures));
      PostMessage(Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    4: begin
      if GetTickCount64 < TestHost.TestGameLinkStart + 2000 then
        Exit;
      TestGameLinkReleaseLock;
      if SameText(xeTestSwitches.GameLinkLocked, 'repick') then begin
        TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'repick' + #9 + 'the menu item picked again';
        mniMainPluggyLinkReference.Checked := True;
        mniMainPluggyLinkReference.Click;
      end;
      if TestGameLinkLockedHold then
        TestHost.TestGameLinkPointed := High(UInt64) - 100000
      else
        TestGameLinkPointAt(TestHost.TestGameLinkSecond);
      TestHost.TestGameLinkStart := GetTickCount64;
      TestHost.TestGameLinkPhase := 2;
      Exit;
    end;
    3: begin
      if GetTickCount64 < TestHost.TestGameLinkStart + 1500 then
        Exit;
      wbForceTerminate := False;
      TestGameLinkPointAt(TestHost.TestGameLinkSecond);
      TestHost.TestGameLinkStart := GetTickCount64;
      TestHost.TestGameLinkPhase := 2;
      Exit;
    end;
    1: begin
      if not TestHost.TestGameLinkAnswered or not Assigned(FrontNav.vstNav) then
        Exit;
      for var i := 0 to Pred(Screen.CustomFormCount) do
        if Screen.CustomForms[i] is TfrmFileSelect then
          Exit;
      TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'refused' + #9 + 'terminate ' + BoolToStr(wbForceTerminate, True);
      TestGameLinkPointAt(TestHost.TestGameLinkSecond);
      TestHost.TestGameLinkStart := GetTickCount64;
      TestHost.TestGameLinkPhase := 2;
      Exit;
    end;
    2: begin
      var lSecond := TestHost.TestGameLinkSecond;
      var lFollowed := Assigned(FrontView.ActiveRecord) and FrontView.ActiveRecord.Equals(lSecond.WinningOverride);
      if not lFollowed and (GetTickCount64 < TestHost.TestGameLinkStart + 20000) then begin
        if GetTickCount64 >= TestHost.TestGameLinkPointed + 3000 then
          TestGameLinkPointAt(lSecond);
        Exit;
      end;
      TestHost.TestGameLinkTimer.Enabled := False;
      TestHost.TestGameLinkSecond := nil;
      if lFollowed then
        CheckResult := 0
      else
        CheckResult := 1;
      xeContext.Settings.DontSave := True;
      TestGameLinkWrite(TestHost.TestGameLinkBody + #13#10 +
        'second' + #9 + lSecond.Name + #9 + lSecond._File.FileName + #9 + lSecond.LoadOrderFormID.ToString + #13#10 +
        'after' + #9 + ActiveText + #13#10 +
        'pointfailures' + #9 + IntToStr(TestHost.TestGameLinkPointFailures));
      PostMessage(Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
  end;
  if SameText(xeTestSwitches.GameLinkPluggy, 'missing') and Assigned(TestHost.TestGameLinkTarget) and
     (GetTickCount64 >= TestHost.TestGameLinkStart + 2000) and not FileExists(TestGameLinkPluggyFile('ViewSpells')) then begin
    TestGameLinkWriteFile(TestGameLinkPluggyFile('ViewSpells'), 'SpellID,Name'#13#10'00000000,none'#13#10);
    AddMessage('[Test GameLink] the spells file written 2 s after the link started');
  end;
  if not Assigned(TestHost.TestGameLinkTarget) or not Assigned(FrontView.ActiveRecord) and (GetTickCount64 < TestHost.TestGameLinkStart + 20000) then
    Exit;
  var lTarget := TestHost.TestGameLinkTarget;
  TestHost.TestGameLinkTarget := nil;
  var lFound := Assigned(FrontView.ActiveRecord) and FrontView.ActiveRecord.Equals(lTarget.WinningOverride);
  TestHost.TestGameLinkBody :=
    'target' + #9 + lTarget.Name + #9 + lTarget._File.FileName + #9 + lTarget.LoadOrderFormID.ToString + #13#10 +
    'active' + #9 + ActiveText;
  if SameText(xeTestSwitches.GameLinkPluggy, 'missing') then
    TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'missing' + #9 + 'the spells file absent when the link started, written 2 s later';
  if not (xeTestSwitches.GameLinkRefusedClose or (xeTestSwitches.GameLinkLocked <> '') or SameText(xeTestSwitches.GameLinkPluggy, 'stay')) or
     not lFound then begin
    TestHost.TestGameLinkTimer.Enabled := False;
    if lFound then
      CheckResult := 0
    else
      CheckResult := 1;
    TestGameLinkWrite(TestHost.TestGameLinkBody);
    if xeTestSwitches.GameLinkRefusedClose then begin
      xeContext.Settings.DontSave := True;
      PostMessage(Handle, WM_CLOSE, 0, 0);
    end;
    Exit;
  end;
  if xeTestSwitches.GameLinkLocked <> '' then begin
    var lRange := TestGameLinkLockedRange;
    var lHold := TestGameLinkLockedHold;
    var lBadText := SameText(xeTestSwitches.GameLinkLocked, 'badutf8');
    var lWritten := lTarget;
    if lHold then
      lWritten := TestHost.TestGameLinkSecond;
    try
      var lPath := xeContext.Settings.DataPath + 'xEdit\xEditLink.ini';
      var lBytes := TEncoding.ASCII.GetBytes('[Console]'#13#10'selectedRefID=' + lWritten.LoadOrderFormID.ToString + #13#10);
      if xeContext.GameDefObj.GameMode = gmTES4 then begin
        lPath := TestGameLinkPluggyFile('ViewWorld');
        lBytes := TEncoding.ASCII.GetBytes(TestGameLinkPluggyWorld(lWritten));
      end;
      if lBadText then begin
        lBytes := [$EF, $BB, $BF, $5B, $C3, $28, $5D, $0D, $0A];
        var lStream := TFileStream.Create(lPath, fmCreate or fmShareDenyWrite);
        try
          lStream.WriteBuffer(lBytes[0], Length(lBytes));
        finally
          lStream.Free;
        end;
      end else begin
        if lRange then begin
          TestHost.TestGameLinkLock := TFileStream.Create(lPath, fmOpenReadWrite or fmShareDenyNone);
          if not LockFile(TestHost.TestGameLinkLock.Handle, 0, 0, $10000, 0) then
            RaiseLastOSError;
        end else
          TestHost.TestGameLinkLock := TFileStream.Create(lPath, fmOpenReadWrite or fmShareExclusive);
        TestHost.TestGameLinkLock.Size := 0;
        TestHost.TestGameLinkLock.WriteBuffer(lBytes[0], Length(lBytes));
        FlushFileBuffers(TestHost.TestGameLinkLock.Handle);
      end;
    except
      on E: Exception do begin
        TestGameLinkReleaseLock;
        TestHost.TestGameLinkTimer.Enabled := False;
        CheckResult := 2;
        TestGameLinkWrite(TestHost.TestGameLinkBody + #13#10'# FAILED: ' + E.ClassName + ': ' + E.Message);
        Exit;
      end;
    end;
    if lBadText then
      TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'locked' + #9 +
        'the link file rewritten as a UTF-8 BOM and an invalid UTF-8 sequence, the second record written 2 s later'
    else
      TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'locked' + #9 +
        IfThen(lRange, 'the link file shared and its bytes locked for 2 s, ', 'the link file held without sharing for 2 s, ') +
        IfThen(lHold, 'the second record written while held, nothing written after', 'written once');
    TestHost.TestGameLinkStart := GetTickCount64;
    TestHost.TestGameLinkPhase := 4;
    Exit;
  end;
  if SameText(xeTestSwitches.GameLinkPluggy, 'stay') then begin
    JumpTo(TestHost.TestGameLinkSecond.WinningOverride, False);
    TestGameLinkWriteFile(TestGameLinkPluggyFile('ViewSpells'), 'SpellID,Name'#13#10'00000000,none'#13#10);
    TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'stay' + #9 +
      'the editor moved to the second record, then the spells file rewritten unchanged';
    TestHost.TestGameLinkStart := GetTickCount64;
    TestHost.TestGameLinkPhase := 5;
    Exit;
  end;
  if xeTestSwitches.GameLinkCancel then begin
    TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'terminate' + #9 + 'set for 1.5 s';
    wbForceTerminate := True;
    TestHost.TestGameLinkStart := GetTickCount64;
    TestHost.TestGameLinkPhase := 3;
    Exit;
  end;
  if xeTestSwitches.GameLinkNoClose then begin
    TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'noclose';
    TestGameLinkPointAt(TestHost.TestGameLinkSecond);
    TestHost.TestGameLinkStart := GetTickCount64;
    TestHost.TestGameLinkPhase := 2;
    Exit;
  end;
  TestHost.TestGameLinkSecond.EditorID := TestHost.TestGameLinkSecond.EditorID + 'RC';
  TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'changed' + #9 + TestHost.TestGameLinkSecond.Name;
  TestHost.TestGameLinkAnswer := TTimer.Create(Self);
  TestHost.TestGameLinkAnswer.Interval := 100;
  TestHost.TestGameLinkAnswer.OnTimer := TestGameLinkAnswerTimer;
  TestHost.TestGameLinkAnswer.Enabled := True;
  TestHost.TestGameLinkPhase := 1;
  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

procedure TxeTestFormHelper.TestGameLinkAnswerTimer(Sender: TObject);
begin
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] is TfrmFileSelect) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      TestHost.TestGameLinkAnswer.Enabled := False;
      TestHost.TestGameLinkBody := TestHost.TestGameLinkBody + #13#10'dialog' + #9 + 'cancel';
      Screen.CustomForms[i].ModalResult := mrCancel;
      TestHost.TestGameLinkAnswered := True;
      Exit;
    end;
end;

function TxeTestFormHelper.TestGameLinkLockedRange: Boolean;
begin
  Result := SameText(xeTestSwitches.GameLinkLocked, 'range') or SameText(xeTestSwitches.GameLinkLocked, 'rangehold');
end;

function TxeTestFormHelper.TestGameLinkLockedHold: Boolean;
begin
  Result := SameText(xeTestSwitches.GameLinkLocked, 'hold') or SameText(xeTestSwitches.GameLinkLocked, 'rangehold');
end;

procedure TxeTestFormHelper.TestGameLinkReleaseLock;
begin
  if Assigned(TestHost.TestGameLinkLock) and TestGameLinkLockedRange then
    UnlockFile(TestHost.TestGameLinkLock.Handle, 0, 0, $10000, 0);
  FreeAndNil(TestHost.TestGameLinkLock);
end;

procedure TxeTestFormHelper.TestGameLinkWrite(const aBody: string);
var
  lLines : TStringList;
  lTmp   : string;
begin
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit GameLink probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# module = ' + xeTestSwitches.GameLinkModule);
    lLines.Add('# Columns, tab separated: what / record / file / load order FormID');
    for var lFile in Files do
      lLines.Add('file' + #9 + lFile.FileName + #9 + IntToStr(lFile.LoadOrder) + #9 + TestFileIDText(lFile));
    lLines.Add(aBody);
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.GameLinkFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.GameLinkFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.DoTestCheckMenus;
begin
  Application.OnException := TestCheckMenusException;
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  TestHost.TestCheckMenusLines := TStringList.Create;
  TestHost.TestCheckMenusAnswer := TTimer.Create(Self);
  TestHost.TestCheckMenusAnswer.Enabled := False;
  TestHost.TestCheckMenusAnswer.Interval := 200;
  TestHost.TestCheckMenusAnswer.OnTimer := TestCheckMenusAnswerTimer;
  TestHost.TestCheckMenusTimer := TTimer.Create(Self);
  TestHost.TestCheckMenusTimer.Interval := 500;
  TestHost.TestCheckMenusTimer.OnTimer := TestCheckMenusRunTimer;
  TestHost.TestCheckMenusTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestCheckMenusRunTimer(Sender: TObject);

  function Module: IwbFile;
  begin
    for var lFile in Files do
      if SameText(lFile.FileName, xeTestSwitches.CheckMenusModule) then
        Exit(lFile);
    raise Exception.Create('no module ' + xeTestSwitches.CheckMenusModule);
  end;

  procedure Select(const aElement: IwbElement);
  begin
    var lNode := FrontNav.FindNodeForElement(aElement);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + aElement.Name);
    FrontNav.vstNav.ClearSelection;
    FrontNav.vstNav.FullyVisible[lNode] := True;
    FrontNav.vstNav.FocusedNode := lNode;
    FrontNav.vstNav.Selected[lNode] := True;
  end;

  procedure Menus(const aStage: string);
  begin
    pmuNavPopup(nil);
    for var lItem in TArray<TMenuItem>.Create(mniNavCheckForErrors, mniNavCheckForCircularLeveledLists, mniNavSetVWDAuto, mniNavSetVWDAutoInto,
      mniNavLOManagersDirtyInfo, mniNavRemoveIdenticalToMaster, mniNavUndeleteAndDisableReferences, mniNavRemoveIdenticalToMasterObsolete,
      mniNavUndeleteAndDisableReferencesObsolete, mniNavAddMasters, mniNavSortMasters, mniNavCleanMasters, mniNavBatchChangeReferencingRecords,
      mniNavApplyScript, mniNavCopyAsOverride, mniNavCopyIdle, mniNavCellChildNotVWD, mniNavBuildReachable,
      mniMarkallfileswithoutONAMasmodified) do
      TestHost.TestCheckMenusLines.Add('menu' + #9 + aStage + #9 + lItem.Name + #9 + BoolToStr(lItem.Visible, True));
  end;

  procedure EditMenus(const aStage: string);
  begin
    pmuNavPopup(nil);
    for var lItem in TArray<TMenuItem>.Create(mniNavCreateMergedPatch, mniNavCopyIdle, mniNavCellChildNotVWD, mniNavCellChildVWD) do
      TestHost.TestCheckMenusLines.Add('editmenu' + #9 + aStage + #9 + lItem.Name + #9 + BoolToStr(lItem.Visible, True));
  end;

  procedure RefByMenus(const aStage: string);

    procedure Report(const aSelection: string);
    begin
      pmuRefByPopup(nil);
      for var lItem in TArray<TMenuItem>.Create(mniRefByCopyOverrideInto, mniRefByCopyDisabledOverrideInto, mniRefByVWD, mniRefByNotVWD,
        mniRefByApplyScript, mniRefByCompareSelected) do
        TestHost.TestCheckMenusLines.Add('refbymenu' + #9 + aStage + aSelection + #9 + IntToStr(vstReferencedBy.SelectedCount) + #9 +
          lItem.Name + #9 + BoolToStr(lItem.Visible, True));
    end;

  begin
    pgMain.ActivePage := tbsReferencedBy;
    pgMainChange(pgMain);
    Application.ProcessMessages;
    TestHost.TestCheckMenusLines.Add('refbymode' + #9 + aStage + #9 + 'edit allowed ' + BoolToStr(xeContext.Settings.EditAllowed, True) + #9 +
      'translation ' + BoolToStr(xeContext.Settings.TranslationMode, True));
    vstReferencedBy.SelectAll(False);
    Report('');
    vstReferencedBy.ClearSelection;
    Report('-none');
    var lFirst := vstReferencedBy.GetFirst;
    if Assigned(lFirst) then
      vstReferencedBy.Selected[lFirst] := True;
    Report('-one');
  end;

  procedure RefByView(const aStage: string; const aRecord: IwbMainRecord);
  begin
    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(aRecord);
    Application.ProcessMessages;
    var lFirst := '';
    var lCount := 0;
    if tbsReferencedBy.TabVisible then begin
      pgMain.ActivePage := tbsReferencedBy;
      pgMainChange(pgMain);
      Application.ProcessMessages;
      lCount := vstReferencedBy.RootNodeCount;
      if Assigned(lblReferencedByNote) and lblReferencedByNote.Visible then
        lFirst := lblReferencedByNote.Caption;
    end;
    TestHost.TestCheckMenusLines.Add('refby' + #9 + aStage + #9 + BoolToStr(tbsReferencedBy.TabVisible, True) + #9 + IntToStr(lCount) + #9 + IntToStr(aRecord.MasterOrSelf.ReferencedByCount) + #9 + lFirst);
  end;

  function CopyName(const aElement: IwbElement): string;
  begin
    var lRecord: IwbMainRecord;
    var lGroup: IwbGroupRecord;
    if Supports(aElement, IwbMainRecord, lRecord) then begin
      Result := Trim(string(lRecord.Signature) + ' ' + lRecord.EditorID);
      if Supports(lRecord.Container, IwbGroupRecord, lGroup) and (lGroup.GroupType <> 0) then
        Result := Result + ' in ' + CopyName(lGroup);
    end else if Supports(aElement, IwbGroupRecord, lGroup) then begin
      if lGroup.GroupType = 0 then
        Result := 'GRUP ' + string(TwbSignature(lGroup.GroupLabel))
      else if Assigned(lGroup.ChildrenOf) then
        Result := 'GRUP' + IntToStr(lGroup.GroupType) + ' of ' + CopyName(lGroup.ChildrenOf)
      else
        Result := 'GRUP' + IntToStr(lGroup.GroupType);
    end else
      Result := aElement.Name;
  end;

  procedure CopyCollect(const aElement: IwbElement; aList: TList<IwbElement>);
  begin
    var lRecord: IwbMainRecord;
    var lGroup: IwbGroupRecord;
    if Supports(aElement, IwbMainRecord, lRecord) then begin
      if lRecord.Signature <> 'TES3' then
        aList.Add(lRecord);
    end else if Supports(aElement, IwbGroupRecord, lGroup) then begin
      aList.Add(lGroup);
      for var i := 0 to Pred(lGroup.ElementCount) do
        CopyCollect(lGroup.Elements[i], aList);
    end;
  end;

  procedure CopyLines(const aFamily, aName: string; const aItems: array of TMenuItem);
  begin
    for var lItem in aItems do
      TestHost.TestCheckMenusLines.Add('copymenu' + #9 + aFamily + #9 + aName + #9 + lItem.Name + #9 + BoolToStr(lItem.Visible, True));
  end;

  procedure CopyNav(const aName: string);
  begin
    pmuNavPopup(nil);
    CopyLines('nav', aName, [mniNavCopyAsOverride, mniNavCopyAsOverrideWithOverwrite, mniNavDeepCopyAsOverride,
      mniNavDeepCopyAsOverrideWithOverwriting, mniNavCopyAsNewRecord]);
  end;

  procedure CopySelectMany(const aElements: array of IwbElement);
  begin
    FrontNav.vstNav.ClearSelection;
    for var k := Low(aElements) to High(aElements) do begin
      var lNode := FrontNav.FindNodeForElement(aElements[k]);
      if not Assigned(lNode) then
        raise Exception.Create('no nav node for ' + aElements[k].Name);
      FrontNav.vstNav.FullyVisible[lNode] := True;
      if k = Low(aElements) then
        FrontNav.vstNav.FocusedNode := lNode;
    end;
    for var k := Low(aElements) to High(aElements) do
      FrontNav.vstNav.Selected[FrontNav.FindNodeForElement(aElements[k])] := True;
  end;

  procedure CopyView(const aName: string; const aRecord: IwbMainRecord);
  begin
    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(aRecord);
    Application.ProcessMessages;
    var lColumn := -1;
    for var k := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Assigned(FrontView.ActiveRecords[k].Element) and FrontView.ActiveRecords[k].Element.Equals(aRecord) then
        lColumn := Succ(k);
    if lColumn < 1 then
      raise Exception.Create('no View column for ' + aName);
    var lColumns := FrontView.vstView.Header.Columns;
    var lRtti := TRttiContext.Create;
    var lField := lRtti.GetType(lColumns.ClassType).GetField('FPopupIndex');
    if not Assigned(lField) then
      raise Exception.Create('no FPopupIndex field');
    PInteger(PByte(lColumns) + lField.Offset)^ := lColumn;
    if lColumns.PopupIndex <> lColumn then
      raise Exception.Create('the View header popup column did not take ' + IntToStr(lColumn));
    pmuViewHeaderPopup(nil);
    CopyLines('view', aName, [mniViewHeaderCopyAsOverride, mniViewHeaderCopyAsOverrideWithOverwriting, mniViewHeaderDeepCopyAsOverride,
      mniViewHeaderDeepCopyAsOverrideWithOverwriting, mniViewHeaderCopyAsNewRecord]);
  end;

  procedure CopyRefBy(const aName: string; const aRecord: IwbMainRecord);
  begin
    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(aRecord);
    Application.ProcessMessages;
    pgMain.ActivePage := tbsReferencedBy;
    pgMainChange(pgMain);
    Application.ProcessMessages;
    vstReferencedBy.SelectAll(False);
    pmuRefByPopup(nil);
    CopyLines('refby', aName + ' (' + IntToStr(vstReferencedBy.SelectedCount) + ' rows)', [mniRefByCopyOverrideInto,
      mniRefByCopyOverrideIntoWithOverwriting, mniRefByDeepCopyOverrideInto, mniRefByDeepCopyOverrideIntoWithOverwriting, mniRefByCopyAsNewInto]);
    pgMain.ActivePage := tbsMessages;
  end;

  function CopySwitch(const aSwitch: string): TArray<string>;
  begin
    Result := nil;
    for var k := 1 to ParamCount do
      if ParamStr(k).StartsWith('-' + aSwitch + ':', True) then
        Exit(ParamStr(k).Substring(Length(aSwitch) + 2).Split([';'], TStringSplitOptions.ExcludeEmpty));
  end;

  function CopyFind(aList: TList<IwbElement>; aNames: TStringList; const aName: string): IwbElement;
  begin
    for var k := 0 to Pred(aNames.Count) do
      if aNames[k] = aName then
        Exit(aList[k]);
    raise Exception.Create('no element named ' + aName);
  end;

  procedure CopyOffers(const aModule: IwbFile);
  var
    lList  : TList<IwbElement>;
    lNames : TStringList;
  begin
    lList := TList<IwbElement>.Create;
    lNames := TStringList.Create;
    try
      for var i := 0 to Pred(aModule.ElementCount) do
        CopyCollect(aModule.Elements[i], lList);
      for var lElement in lList do begin
        var lName := CopyName(lElement);
        lNames.Add(lName);
        TestHost.TestCheckMenusLines.Add('copyelement' + #9 + lName);
        Select(lElement);
        CopyNav(lName);
        var lRecord: IwbMainRecord;
        if Supports(lElement, IwbMainRecord, lRecord) then
          CopyView(lName, lRecord);
      end;
      for var lMix in CopySwitch('testcheckmenuscopymix') do begin
        var lParts := lMix.Split(['+']);
        var lElements: TArray<IwbElement>;
        SetLength(lElements, Length(lParts));
        for var k := Low(lParts) to High(lParts) do
          lElements[k] := CopyFind(lList, lNames, lParts[k]);
        CopySelectMany(lElements);
        CopyNav(lMix + ' (' + IntToStr(Length(FrontNav.vstNav.GetSortedSelection(True))) + ' selected)');
      end;
      for var lFile in xeContext.Files do
        lFile.BuildRef;
      for var lTarget in CopySwitch('testcheckmenuscopyrefby') do
        CopyRefBy(lTarget, CopyFind(lList, lNames, lTarget) as IwbMainRecord);
    finally
      lNames.Free;
      lList.Free;
    end;
  end;

  procedure RunChecks;
  begin
    var lModule := Module;
    var lRecord: IwbMainRecord := nil;
    for var j := 0 to Pred(lModule.RecordCount) do
      if string(lModule.Records[j].Signature) = xeTestSwitches.CheckMenusRecord then begin
        lRecord := lModule.Records[j];
        Break;
      end;
    if not Assigned(lRecord) then
      raise Exception.Create('no ' + xeTestSwitches.CheckMenusRecord + ' in ' + lModule.FileName);

    Select(lModule);
    Menus('module');
    Select(lRecord);
    Menus('record');
    if FindCmdLineSwitch('testcheckmenusedit') then begin
      Select(lModule);
      EditMenus('module');
      Select(lRecord);
      EditMenus('record');
      var lReference: IwbMainRecord := nil;
      for var j := 0 to Pred(lModule.RecordCount) do
        if lModule.Records[j].Signature = 'REFR' then begin
          lReference := lModule.Records[j];
          Break;
        end;
      if not Assigned(lReference) then
        raise Exception.Create('no REFR in ' + lModule.FileName);
      Select(lReference);
      EditMenus('reference');
      Select(lRecord);
    end;
    if FindCmdLineSwitch('testcheckmenusrefby') then begin
      RefByView('unbuilt', lRecord);
      var lOffered := 0;
      for var lFile in xeContext.Files do
        if lFile.ReferenceBuildOffered then
          Inc(lOffered);
      TestHost.TestCheckMenusLines.Add('refby-offered' + #9 + 'unbuilt' + #9 + IntToStr(lOffered));
      for var lFile in xeContext.Files do
        lFile.BuildRef;
      lOffered := 0;
      for var lFile in xeContext.Files do
        if lFile.ReferenceBuildOffered then
          Inc(lOffered);
      TestHost.TestCheckMenusLines.Add('refby-offered' + #9 + 'built' + #9 + IntToStr(lOffered));
      RefByView('built', lRecord);
      if FindCmdLineSwitch('testcheckmenusedit') then
        RefByMenus('built');
      pgMain.ActivePage := tbsMessages;
    end;
    if FindCmdLineSwitch('testcheckmenuscopy') then
      CopyOffers(lModule);
    var lAllow := wbManualCleaningAllow;
    var lHide := wbManualCleaningHide;
    try
      wbManualCleaningHide := False;
      wbManualCleaningAllow := True;
      Menus('record-cleaning-allowed');
      wbManualCleaningAllow := False;
      Menus('record-cleaning-not-allowed');
    finally
      wbManualCleaningAllow := lAllow;
      wbManualCleaningHide := lHide;
    end;

    Application.ProcessMessages;
    tmrMessagesTimer(nil);
    TestHost.TestCheckMenusStart := mmoMessages.Lines.Count;
    mniNavCheckForErrorsClick(nil);
    var lWatch := TStopwatch.StartNew;
    mniNavCheckForCircularLeveledListsClick(nil);
    TestHost.TestCheckMenusLines.Add('timing' + #9 + 'circular' + #9 + IntToStr(lWatch.ElapsedMilliseconds));
    if xeContext.GameDefObj.IsMorrowind then begin
      var lLoaderDone := xeContext.LoaderDone;
      try
        xeContext.LoaderDone := False;
        mniNavCheckForCircularLeveledListsClick(nil);
      finally
        xeContext.LoaderDone := lLoaderDone;
      end;
    end;
  end;

  procedure ReportMessages;
  begin
    Application.ProcessMessages;
    tmrMessagesTimer(nil);
    for var i := TestHost.TestCheckMenusStart to Pred(mmoMessages.Lines.Count) do
      TestHost.TestCheckMenusLines.Add('message' + #9 + mmoMessages.Lines[i]);
  end;

  procedure CaptureSheet(aTab: TTabSheet; const aName: string);
  const
    cRowsWritten = 50;
    cEnchantmentColumn = 4;
  begin
    var lTree := aTab.Controls[0] as TVirtualEditTree;
    TestHost.TestCheckMenusTyped := '';
    TestHost.TestCheckMenusSeen := '';
    TestHost.TestCheckMenusKeywords := '';
    TestHost.TestCheckMenusAnswer.Enabled := True;
    try
      pgMain.ActivePage := aTab;
    finally
      TestHost.TestCheckMenusAnswer.Enabled := False;
    end;
    TestHost.TestCheckMenusLines.Add(aName + 'dialogs' + #9 + TestHost.TestCheckMenusSeen);
    TestHost.TestCheckMenusLines.Add(aName + 'keywords' + #9 + TestHost.TestCheckMenusKeywords);

    var RowText := function(aNode: PVirtualNode): string
    begin
      Result := '';
      for var c := 0 to Pred(lTree.Header.Columns.Count) do
        Result := Result + #9 + lTree.Text[aNode, c, False];
    end;

    var lRow := 0;
    var lEnchanted := False;
    for var lNode in lTree.Nodes(False) do begin
      if lRow < cRowsWritten then
        TestHost.TestCheckMenusLines.Add(aName + #9 + IntToStr(lRow) + RowText(lNode));
      if not lEnchanted and (lTree.Text[lNode, cEnchantmentColumn, False] <> '') then begin
        lEnchanted := True;
        TestHost.TestCheckMenusLines.Add(aName + 'enchanted' + #9 + IntToStr(lRow) + RowText(lNode));
      end;
      Inc(lRow);
    end;
    TestHost.TestCheckMenusLines.Add(aName + 'rows' + #9 + IntToStr(lRow));
    pgMain.ActivePage := tbsView;
  end;

  procedure EditFormIDValue;
  begin
    var lModule := Module;
    var lRecord: IwbMainRecord := nil;
    for var j := 0 to Pred(lModule.RecordCount) do
      if (lModule.Records[j].Signature = 'WEAP') and Assigned(lModule.Records[j].ElementBySignature['ENAM']) then begin
        lRecord := lModule.Records[j];
        Break;
      end;
    if not Assigned(lRecord) then
      raise Exception.Create('no WEAP holding ENAM in ' + lModule.FileName);

    var lOtherFormID := '';
    var lIsEdit := xeContext.Settings.EditAllowed;

    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(lRecord, True);
    var lColumn := -1;
    for var c := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if lRecord.Equals(FrontView.ActiveRecords[c].Element) then
        lColumn := c;
    var lRow: PVirtualNode := nil;
    var lElement: IwbElement := nil;
    if lColumn >= 0 then
      for var lNode in FrontView.vstView.Nodes(False) do begin
        lElement := FrontView.ViewCells(lNode)[lColumn].Element;
        if Assigned(lElement) and lElement.Name.StartsWith('ENAM') then begin
          lRow := lNode;
          Break;
        end;
      end;
    if not Assigned(lRow) then
      raise Exception.Create('no ENAM row for ' + lRecord.Name);

    var lOld := lElement.EditValue;
    for var j := 0 to Pred(lModule.RecordCount) do
      if lModule.Records[j].Signature = 'ENCH' then begin
        var lCandidate := lModule.Records[j].LoadOrderFormID.ToString;
        if not lOld.Contains(lCandidate) then begin
          lOtherFormID := lCandidate;
          Break;
        end;
      end;
    if lOtherFormID = '' then
      raise Exception.Create('no other ENCH in ' + lModule.FileName);
    var lConvert := xeContext.Settings.ConvertIntFormID;
    xeContext.Settings.ConvertIntFormID := True;
    try
      TestHost.TestCheckMenusTyped := IntToStr(StrToInt('$' + lOtherFormID));
      TestHost.TestCheckMenusSeen := '';
      FrontView.vstViewFocusedNode := lRow;
      FrontView.vstView.FocusedColumn := Succ(lColumn);
      TestHost.TestCheckMenusAnswer.Enabled := True;
      try
        mniViewEditClick(nil);
      finally
        TestHost.TestCheckMenusAnswer.Enabled := False;
      end;
    finally
      xeContext.Settings.ConvertIntFormID := lConvert;
    end;
    TestHost.TestCheckMenusLines.Add('edit' + #9 + BoolToStr(lIsEdit, True) + #9 + lRecord.Name + #9 + lOld + #9 + lOtherFormID + #9 +
      TestHost.TestCheckMenusTyped + #9 + TestHost.TestCheckMenusSeen + #9 + lElement.EditValue);
  end;

  procedure NameLinkReaders;

    function RaceOf(const aRecord: IwbMainRecord): IwbMainRecord;
    begin
      Result := nil;
      var lRace := aRecord.ElementBySignature['RNAM'];
      if Assigned(lRace) then
        Supports(lRace.LinksTo, IwbMainRecord, Result);
    end;

    function RaceRow(aColumn: Integer): PVirtualNode;
    begin
      Result := nil;
      for var lNode in FrontView.vstView.Nodes(False) do begin
        var lCells := FrontView.ViewCells(lNode);
        if Assigned(lCells) and Assigned(lCells[aColumn].Element) and lCells[aColumn].Element.Name.StartsWith('RNAM') then
          Exit(lNode);
      end;
    end;

    procedure SetControl(aDown: Boolean);
    var
      lKeys : TKeyboardState;
    begin
      GetKeyboardState(lKeys);
      if aDown then
        lKeys[VK_CONTROL] := $80
      else
        lKeys[VK_CONTROL] := 0;
      SetKeyboardState(lKeys);
    end;

    procedure SetHotColumn(aColumn: TColumnIndex);
    begin
      var lField := TRttiContext.Create.GetType(TBaseVirtualTree).GetField('FCurrentHotColumn');
      if not Assigned(lField) then
        raise Exception.Create('no FCurrentHotColumn');
      lField.SetValue(FrontView.vstView, TValue.From<TColumnIndex>(aColumn));
    end;

    function SortedNames(const aNames: TArray<string>): string;
    begin
      var lNames := Copy(aNames);
      TArray.Sort<string>(lNames);
      Result := string.Join(',', lNames);
    end;

    function Names(const aRecords: array of IwbMainRecord): string;
    begin
      var lNames: TArray<string> := nil;
      for var lRecord in aRecords do
        lNames := lNames + [lRecord.EditorID];
      Result := SortedNames(lNames);
    end;

    function ActiveNames: string;
    var
      lRecord : IwbMainRecord;
    begin
      var lNames: TArray<string> := nil;
      for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
        if Supports(FrontView.ActiveRecords[i].Element, IwbMainRecord, lRecord) then
          lNames := lNames + [lRecord.EditorID];
      Result := SortedNames(lNames);
    end;

    procedure CompareRow(const aLabel: string; const aFirst, aSecond: IwbMainRecord);
    begin
      DoSetActiveRecord(TDynMainRecords.Create(aFirst, aSecond));
      var lRow := RaceRow(0);
      if not Assigned(lRow) then
        raise Exception.Create('no race row comparing ' + aFirst.Name + ' and ' + aSecond.Name);
      FrontView.vstViewFocusedNode := lRow;
      FrontView.vstView.FocusedColumn := 1;
      var lEdit := xeContext.Settings.EditAllowed;
      try
        xeContext.Settings.EditAllowed := True;
        pmuViewPopup(nil);
      finally
        xeContext.Settings.EditAllowed := lEdit;
      end;
      var lOffered := mniViewCompareReferencedRow.Visible;
      var lAfter := '';
      if lOffered then begin
        mniViewCompareReferencedRowClick(nil);
        lAfter := ActiveNames;
      end;
      TestHost.TestCheckMenusLines.Add('compareref' + #9 + aLabel + #9 + BoolToStr(lOffered, True) + #9 + Names([RaceOf(aFirst), RaceOf(aSecond)]) + #9 + lAfter);
    end;

  begin
    var lModule := Module;
    var lFirst, lOther, lSame: IwbMainRecord;
    for var j := 0 to Pred(lModule.RecordCount) do begin
      var lRecord := lModule.Records[j];
      if (lRecord.Signature <> 'NPC_') or not Assigned(RaceOf(lRecord)) then
        Continue;
      if not Assigned(lFirst) then
        lFirst := lRecord
      else if not Assigned(lOther) and not RaceOf(lRecord).Equals(RaceOf(lFirst)) then
        lOther := lRecord
      else if not Assigned(lSame) and RaceOf(lRecord).Equals(RaceOf(lFirst)) then
        lSame := lRecord;
      if Assigned(lOther) and Assigned(lSame) then
        Break;
    end;
    if not (Assigned(lFirst) and Assigned(lOther) and Assigned(lSame)) then begin
      TestHost.TestCheckMenusLines.Add('namelinks' + #9 + 'no three NPC_ with races in ' + lModule.FileName);
      Exit;
    end;

    for var lDown := False to True do begin
      DoSetActiveRecord(IwbMainRecord(nil));
      DoSetActiveRecord(lFirst, True);
      var lRow := RaceRow(0);
      if not Assigned(lRow) then
        raise Exception.Create('no race row for ' + lFirst.Name);
      SetControl(lDown);
      try
        FrontView.vstView.HotNode := lRow;
        SetHotColumn(1);
        FrontView.vstView.UpdateHotTrack;
        var lHot := FrontView.vstView.HotTrack;
        FrontView.vstViewClick(nil);
        TestHost.TestCheckMenusLines.Add('hottrack' + #9 + BoolToStr(lDown, True) + #9 + BoolToStr(lHot, True) + #9 + RaceOf(lFirst).EditorID + #9 +
          lFirst.EditorID + #9 + ActiveNames);
      finally
        SetControl(False);
        SetHotColumn(NoColumn);
        FrontView.vstView.HotNode := nil;
      end;
    end;
    CompareRow('distinct', lFirst, lOther);
    CompareRow('same', lFirst, lSame);
  end;

begin
  TestHost.TestCheckMenusTimer.Enabled := False;
  try
    case TestHost.TestCheckMenusStage of
      0: RunChecks;
      1: ReportMessages;
      2: if tbsWEAPSpreadsheet.TabVisible then begin
           CaptureSheet(tbsWEAPSpreadsheet, 'sheetweap');
           CaptureSheet(tbsARMOSpreadsheet, 'sheetarmo');
           CaptureSheet(tbsAMMOSpreadsheet, 'sheetammo');
         end;
      3: if xeContext.GameDefObj.IsOblivion then
           EditFormIDValue
         else if xeContext.GameDefObj.IsMorrowind then
           NameLinkReaders;
      4: if xeTestSwitches.CheckMenusPick then
           if xeContext.GameDefObj.IsMorrowind then
             TestCheckMenusPick
           else
             TestCheckMenusPickControls;
      5: if xeTestSwitches.CheckMenusPickCost <> '' then
           TestCheckMenusPickCostRun;
      6: if xeTestSwitches.CheckMenusView and not TestCheckMenusViewStep then begin
           TestHost.TestCheckMenusTimer.Enabled := True;
           Exit;
         end;
      7: if xeTestSwitches.CheckMenusNavAdd then
           TestCheckMenusNavAdd;
    else
      TestCheckMenusWrite;
      Exit;
    end;
  except
    on E: Exception do begin
      CheckResult := 2;
      TestHost.TestCheckMenusLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      TestCheckMenusWrite;
      Exit;
    end;
  end;
  Inc(TestHost.TestCheckMenusStage);
  TestHost.TestCheckMenusTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestCheckMenusNavAdd;
var
  lFile : IwbFile;

  procedure Click(const aElement: IwbElement; const aKind, aTyped: string; aShift: Boolean; out aRaised: string);
  var
    lKeys : TKeyboardState;
  begin
    aRaised := '';
    FrontNav.vstNav.FocusedNode := FrontNav.FindNodeForElement(aElement);
    var lItem := TMenuItem.Create(nil);
    try
      lItem.Caption := aKind;
      TestHost.TestCheckMenusTyped := aTyped;
      TestHost.TestCheckMenusSeen := '';
      GetKeyboardState(lKeys);
      if aShift then begin
        lKeys[VK_SHIFT] := $80;
        SetKeyboardState(lKeys);
      end;
      TestHost.TestCheckMenusAnswer.Enabled := True;
      try
        try
          mniNavAddClick(lItem);
        except
          on E: Exception do
            aRaised := E.Message;
        end;
      finally
        TestHost.TestCheckMenusAnswer.Enabled := False;
        lKeys[VK_SHIFT] := 0;
        SetKeyboardState(lKeys);
      end;
    finally
      lItem.Free;
    end;
  end;

  function Focused: string;
  begin
    Result := '';
    var lData: PNavNodeData := FrontNav.vstNav.GetNodeData(FrontNav.vstNav.FocusedNode);
    if Assigned(lData) and Assigned(lData.Element) then
      Result := lData.Element.Name;
  end;

  procedure Row(const aName, aRaised: string; const aGroup: IwbContainerElementRef);
  begin
    var lCount := -1;
    if Assigned(aGroup) then
      lCount := aGroup.ElementCount;
    TestHost.TestCheckMenusLines.Add('navadd' + #9 + aName + #9 + 'seen[' + TestHost.TestCheckMenusSeen.Trim + ']' + #9 + 'raised[' + aRaised + ']' + #9 +
      'count ' + IntToStr(lCount) + #9 + 'focus[' + Focused + ']');
  end;

var
  lRaised : string;
  lGroup  : IwbContainerElementRef;
begin
  for var i := Low(Files) to High(Files) do
    if SameText(Files[i].FileName, xeTestSwitches.CheckMenusModule) then
      lFile := Files[i];
  if not Assigned(lFile) then
    raise Exception.Create('no module ' + xeTestSwitches.CheckMenusModule);
  TestHost.TestCheckMenusLines.Add('navoffer' + #9 + string.Join(',', (lFile as IwbContainer).GetAddList));

  for var lKind in ['GLOB - Global', 'NPC_ - Non-Player Character'] do begin
    Click(lFile, lKind, '', False, lRaised);
    Row('group ' + Copy(lKind, 1, 4), lRaised, nil);
    Supports(lFile.GroupBySignature[StrToSignature(lKind)], IwbContainerElementRef, lGroup);
    Click(lGroup, lKind, '', False, lRaised);
    Row('single ' + Copy(lKind, 1, 4), lRaised, lGroup);
  end;

  Click(lFile, 'SKIL - Skill', '', False, lRaised);
  Supports(lFile.GroupBySignature['SKIL'], IwbContainerElementRef, lGroup);
  Click(lGroup, 'SKIL - Skill', '', False, lRaised);
  Row('refused SKIL', lRaised, lGroup);
  TestHost.TestCheckMenusLines.Add('navtop' + #9 + 'SKIL' + #9 + IntToStr(Length((lGroup as IwbContainer).GetAddList)));

  Click(lFile, 'GLOB - Global', '', False, lRaised);
  Supports(lFile.GroupBySignature['GLOB'], IwbContainerElementRef, lGroup);
  Click(lGroup, 'GLOB - Global', '3', True, lRaised);
  Row('batch GLOB', lRaised, lGroup);
  lGroup := nil;

  var lCellFile: IwbFile := nil;
  for var i := Low(Files) to High(Files) do
    if SameText(Files[i].FileName, 'xedit-navcell.esp') then
      lCellFile := Files[i];
  if Assigned(lCellFile) then begin
    var lExterior: IwbMainRecord := nil;
    var lInterior: IwbMainRecord := nil;
    for var i := 0 to Pred(lCellFile.RecordCount) do
      if lCellFile.Records[i].EditorID = 'xedit_vm_ext' then
        lExterior := lCellFile.Records[i]
      else if lCellFile.Records[i].EditorID = 'xedit_vm_int' then
        lInterior := lCellFile.Records[i];
    TestHost.TestCheckMenusLines.Add('navcell' + #9 + 'exterior' + #9 + string.Join(',', lExterior.GetAddList));
    TestHost.TestCheckMenusLines.Add('navcell' + #9 + 'interior' + #9 + string.Join(',', lInterior.GetAddList));
    var lBefore := lCellFile.RecordCount;
    Click(lExterior, 'LAND - Landscape', '', False, lRaised);
    Row('cell LAND', lRaised, nil);
    TestHost.TestCheckMenusLines.Add('navcount' + #9 + 'cell LAND' + #9 + IntToStr(lCellFile.RecordCount - lBefore));
    lBefore := lCellFile.RecordCount;
    Click(lExterior, 'LAND - Landscape', '', False, lRaised);
    Row('cell LAND again', lRaised, nil);
    TestHost.TestCheckMenusLines.Add('navcount' + #9 + 'cell LAND again' + #9 + IntToStr(lCellFile.RecordCount - lBefore));
    lBefore := lCellFile.RecordCount;
    Click(lInterior, 'LAND - Landscape', '', False, lRaised);
    Row('cell LAND interior', lRaised, nil);
    TestHost.TestCheckMenusLines.Add('navcount' + #9 + 'cell LAND interior' + #9 + IntToStr(lCellFile.RecordCount - lBefore));
    lBefore := lCellFile.RecordCount;
    Click(lInterior, 'PGRD - Path Grid', '', False, lRaised);
    Row('cell PGRD', lRaised, nil);
    TestHost.TestCheckMenusLines.Add('navcount' + #9 + 'cell PGRD' + #9 + IntToStr(lCellFile.RecordCount - lBefore));
    lBefore := lCellFile.RecordCount;
    Click(lInterior, 'REFR - Placed Object', '', False, lRaised);
    Row('cell REFR', lRaised, nil);
    TestHost.TestCheckMenusLines.Add('navcount' + #9 + 'cell REFR' + #9 + IntToStr(lCellFile.RecordCount - lBefore));
    lBefore := lCellFile.RecordCount;
    Click(lInterior, 'REFR - Placed Object', '', False, lRaised);
    Row('cell REFR second', lRaised, nil);
    TestHost.TestCheckMenusLines.Add('navcount' + #9 + 'cell REFR second' + #9 + IntToStr(lCellFile.RecordCount - lBefore));
    lBefore := lCellFile.RecordCount;
    Click(lExterior, 'REFR - Placed Object', '', False, lRaised);
    Row('cell REFR exterior', lRaised, nil);
    TestHost.TestCheckMenusLines.Add('navcount' + #9 + 'cell REFR exterior' + #9 + IntToStr(lCellFile.RecordCount - lBefore));
    var lCellWritten := xeTestSwitches.CheckMenusFile + '.navcell.esp';
    var lCellStream := TFileStream.Create(lCellWritten, fmCreate);
    try
      lCellFile.WriteToStream(lCellStream, rmNo);
    finally
      lCellStream.Free;
    end;
  end;

  var lWritten := xeTestSwitches.CheckMenusFile + '.navadd.esp';
  try
    var lStream := TFileStream.Create(lWritten, fmCreate);
    try
      lFile.WriteToStream(lStream, rmNo);
    finally
      lStream.Free;
    end;
    TestHost.TestCheckMenusLines.Add('navwrote' + #9 + 'ok');
  except
    on E: Exception do
      TestHost.TestCheckMenusLines.Add('navwrote' + #9 + E.Message);
  end;
end;

procedure TxeTestFormHelper.TestCheckMenusAnswerTimer(Sender: TObject);
begin
  for var i := 0 to Pred(Screen.CustomFormCount) do begin
    var lForm := Screen.CustomForms[i];
    if (lForm = Self) or not lForm.Visible or not (fsModal in lForm.FormState) or (lForm.ModalResult <> mrNone) then
      Continue;
    TestHost.TestCheckMenusSeen := TestHost.TestCheckMenusSeen + ' ' + lForm.ClassName;
    if lForm is TfrmFileSelect then begin
      var lList := TfrmFileSelect(lForm).CheckListBox1;
      if lForm.Caption = 'Select Keywords to filter on' then begin
        var lTicked := 0;
        for var j := 0 to Pred(lList.Count) do begin
          var lName := lList.Items[j];
          lList.Checked[j] := (Pos(' [', lName) > 0) and (Pos(',' + Copy(lName, 1, Pred(Pos(' [', lName))) + ',', ',' + xeTestSwitches.CheckMenusKeywords + ',') > 0);
          if lList.Checked[j] then
            Inc(lTicked);
        end;
        TestHost.TestCheckMenusKeywords := IntToStr(lList.Count) + #9 + IntToStr(lTicked);
      end else if TestHost.TestCheckMenusTicks <> '' then
        for var j := 0 to Pred(lList.Count) do
          lList.Checked[j] := (j < Length(TestHost.TestCheckMenusTicks)) and (TestHost.TestCheckMenusTicks[Succ(j)] = '1')
      else
        for var j := 0 to Pred(lList.Count) do
          lList.Checked[j] := True;
    end;
    if TestHost.TestCheckMenusTyped <> '' then
      for var j := 0 to Pred(lForm.ComponentCount) do
        if lForm.Components[j] is TEdit then
          TEdit(lForm.Components[j]).Text := TestHost.TestCheckMenusTyped;
    if (TestHost.TestCheckMenusMemo <> '') and (lForm is TfrmViewElements) then begin
      var lPage := TfrmViewElements(lForm).pcView.ActivePage;
      if Assigned(lPage) then
        for var c := 0 to Pred(lPage.ControlCount) do
          if (lPage.Controls[c] is TSynMemo) and not TSynMemo(lPage.Controls[c]).ReadOnly then begin
            TSynMemo(lPage.Controls[c]).Text := TestHost.TestCheckMenusMemo;
            TSynMemo(lPage.Controls[c]).Modified := True;
          end;
    end;
    lForm.ModalResult := mrOk;
    Exit;
  end;
end;

procedure TxeTestFormHelper.TestCheckMenusException(Sender: TObject; E: Exception);
begin
  var lSender := '';
  if Assigned(Sender) then
    lSender := Sender.ClassName;
  TFile.AppendAllText(xeTestSwitches.CheckMenusFile + '.exceptions', lSender + #9 + E.ClassName + #9 + E.Message + sLineBreak, TEncoding.UTF8);
end;

procedure TxeTestFormHelper.TestCheckMenusExpectedException(Sender: TObject; E: Exception);
begin
  var lSender := '';
  if Assigned(Sender) then
    lSender := Sender.ClassName;
  TestHost.TestCheckMenusSeen := TestHost.TestCheckMenusSeen + lSender + ' ' + E.ClassName + ': ' + E.Message + ';';
  for var i := 1 to 4 do begin
    Application.ProcessMessages;
    CheckSynchronize;
    Sleep(5);
  end;
end;

procedure TxeTestFormHelper.TestCheckMenusCloseEntered;
begin
  var lPage := '<none>';
  if Assigned(pgMain.ActivePage) then
    lPage := pgMain.ActivePage.Name;
  TFile.AppendAllText(xeTestSwitches.CheckMenusFile + '.close', 'closeentry' + #9 + lPage + sLineBreak, TEncoding.UTF8);
end;

procedure TxeTestFormHelper.TestCloseRouteShow;
begin
  Application.OnException := TestCheckMenusException;
  TFile.WriteAllText(xeTestSwitches.CheckMenusFile, 'closeroute' + #9 + 'prestart' + sLineBreak + '# checkResult = 0' + sLineBreak, TEncoding.UTF8);
  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

procedure TxeTestFormHelper.TestCloseRouteFault(const aRoute: string);
begin
  if xeTestSwitches.CheckMenusCloseRoute <> aRoute then
    Exit;
  xeTestSwitches.CheckMenusCloseRoute := '';
  raise Exception.Create('Fault raised by -testcheckmenuscloseroute:' + aRoute);
end;

procedure TxeTestFormHelper.TestCloseRouteReenter;
begin
  if xeTestSwitches.CheckMenusCloseRoute <> 'reenter' then
    Exit;
  xeTestSwitches.CheckMenusCloseRoute := '';
  Perform(WM_CLOSE, 0, 0);
end;

function MessageBoxTimeoutW(aWnd: HWND; aText, aCaption: PWideChar; aType: UINT; aLanguage: WORD; aMilliseconds: DWORD): Integer; stdcall; external user32;

procedure TxeTestFormHelper.TestCloseRouteModal(aOwner: HWND);
begin
  if not xeTestSwitches.CheckMenus then
    Exit;
  TFile.AppendAllText(xeTestSwitches.CheckMenusFile + '.route', 'dorename' + sLineBreak, TEncoding.UTF8);
  if xeTestSwitches.CheckMenusCloseRoute.StartsWith('modal') then begin
    if MessageBoxTimeoutW(aOwner, 'The modal loop a failed rename shows', 'Close route', 0, 0, 500) = 0 then
      raise Exception.Create('no modal loop');
    TFile.AppendAllText(xeTestSwitches.CheckMenusFile + '.route', 'modal owner ' + BoolToStr(aOwner <> 0, True) + sLineBreak, TEncoding.UTF8);
  end;
end;

procedure TxeTestFormHelper.TestCheckMenusWrite;
begin
  if xeTestSwitches.CheckMenusClosePage <> '' then
    try
      var lPage: TTabSheet := nil;
      for var i := 0 to Pred(pgMain.PageCount) do
        if SameText(pgMain.Pages[i].Name, xeTestSwitches.CheckMenusClosePage) then
          lPage := pgMain.Pages[i];
      if not Assigned(lPage) then
        raise Exception.Create('no page ' + xeTestSwitches.CheckMenusClosePage);
      TestHost.TestCheckMenusAnswer.Enabled := True;
      try
        pgMain.ActivePage := lPage;
      finally
        TestHost.TestCheckMenusAnswer.Enabled := False;
      end;
      TestHost.TestCheckMenusLines.Add('closepage' + #9 + lPage.Name + #9 + 'tab visible ' + BoolToStr(lPage.TabVisible, True) + #9 +
        'active ' + pgMain.ActivePage.Name + #9 + 'Referenced By tab visible ' + BoolToStr(tbsReferencedBy.TabVisible, True));
    except
      on E: Exception do begin
        CheckResult := 2;
        TestHost.TestCheckMenusLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
  if xeTestSwitches.CheckMenusCloseRoute <> '' then
    TestHost.TestCheckMenusLines.Add('closeroute' + #9 + xeTestSwitches.CheckMenusCloseRoute);
  try
    var lTmp := xeTestSwitches.CheckMenusFile + '.partial';
    TestHost.TestCheckMenusLines.Insert(0, '# xEdit check menus probe: ' + xeApplicationTitle);
    TestHost.TestCheckMenusLines.Add('# checkResult = ' + IntToStr(CheckResult));
    TestHost.TestCheckMenusLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.CheckMenusFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  except
    CheckResult := 2;
  end;
  FreeAndNil(TestHost.TestCheckMenusLines);
  if xeTestSwitches.CheckMenusCloseRoute <> '' then
    TestCloseRouteArm(xeTestSwitches.CheckMenusCloseRoute)
  else
    tmrShutdown.Enabled := True;
end;

type
  TPickLinkCracker = class(TCustomEditLink);

function PickEditorHandle(aLink: TObject): HWND;
begin
  Result := 0;
  if aLink is TStringEditLink then
    Result := TStringEditLink(aLink).Edit.Handle
  else if aLink is TCustomEditLink then
    Result := TPickLinkCracker(aLink).EditControl.Handle;
end;

function PickWindowText(aLink: TObject): string;
var
  lText : array[0..1023] of Char;
begin
  Result := '<unread>';
  var lWnd: HWND := 0;
  if aLink is TStringEditLink then
    lWnd := TStringEditLink(aLink).Edit.Handle
  else if aLink is TCustomEditLink then begin
    var lControl := TPickLinkCracker(aLink).EditControl;
{$IFNDEF LiteVersion}
    if lControl is TcxCustomTextEdit then
      Exit(TcxCustomTextEdit(lControl).EditingText);
{$ENDIF}
    lWnd := lControl.Handle;
  end;
  if lWnd <> 0 then
    SetString(Result, lText, GetWindowText(lWnd, lText, Length(lText)));
end;

function PickFocusWindow(aEditor: HWND): HWND;
begin
  Result := GetFocus;
  if Result = 0 then
    raise Exception.Create('no window has the focus');
  if (aEditor <> 0) and IsWindow(aEditor) and IsWindowVisible(aEditor) and (Result <> aEditor) and not IsChild(aEditor, Result) then
    raise Exception.Create('the focus is outside the editor');
end;

procedure TxeTestFormHelper.TestPickPump;
begin
  for var i := 1 to 4 do begin
    Application.ProcessMessages;
    Sleep(5);
  end;
end;

procedure TxeTestFormHelper.TestPickKey(aKey: Word);
begin
  var lWnd := PickFocusWindow(TestHost.TestCheckMenusPickEditor);
  PostMessage(lWnd, WM_KEYDOWN, aKey, 1);
  PostMessage(lWnd, WM_KEYUP, aKey, LPARAM($C0000001));
  TestPickPump;
end;

procedure TxeTestFormHelper.TestPickChars(const aText: string);
begin
  for var lChar in aText do begin
    PostMessage(PickFocusWindow(TestHost.TestCheckMenusPickEditor), WM_CHAR, Ord(lChar), 1);
    TestPickPump;
  end;
end;

function TxeTestFormHelper.TestPickOpen(const aElement: IwbElement; aEdit: Boolean): TObject;
begin
  Result := nil;
  TestHost.TestCheckMenusPickLink := nil;
  TestHost.TestCheckMenusPickEditor := 0;
  var lRecord := aElement.ContainingMainRecord;
  DoSetActiveRecord(IwbMainRecord(nil));
  DoSetActiveRecord(lRecord, True);
  TestPickPump;
  var lColumn := -1;
  for var c := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
    if lRecord.Equals(FrontView.ActiveRecords[c].Element) then
      lColumn := c;
  if lColumn < 0 then
    raise Exception.Create('no View column for ' + lRecord.Name);
  var lRow: PVirtualNode := nil;
  for var lNode in FrontView.vstView.Nodes(False) do begin
    var lCells := FrontView.ViewCells(lNode);
    if Assigned(lCells) and Assigned(lCells[lColumn].Element) and (lCells[lColumn].Element.ElementID = aElement.ElementID) then begin
      lRow := lNode;
      Break;
    end;
  end;
  if not Assigned(lRow) then
    raise Exception.Create('no View row for ' + aElement.Path);
  FrontView.vstView.FullyVisible[lRow] := True;
  FrontView.vstView.ScrollIntoView(lRow, False);
  FrontView.vstViewFocusedNode := lRow;
  FrontView.vstView.FocusedColumn := Succ(lColumn);
  if not aEdit then
    Exit;
  if not FrontView.vstView.EditNode(lRow, Succ(lColumn)) then
    raise Exception.Create('the View refused to edit ' + aElement.Path);
  TestPickPump;
  var lLink := TBaseVirtualTree(FrontView.vstView).EditLink;
  if not Assigned(lLink) then
    raise Exception.Create('no editor for ' + aElement.Path);
  TestHost.TestCheckMenusPickLink := lLink;
  Result := lLink as TObject;
  TestHost.TestCheckMenusPickEditor := PickEditorHandle(Result);
end;

function TxeTestFormHelper.TestPickList(aLink: TObject): TArray<string>;
begin
  Result := nil;
{$IFNDEF LiteVersion}
  if aLink is TcxComboEditLink then
    Exit(TcxComboEditLink(aLink).Properties.Items.ToStringArray);
  if aLink is TcxCheckComboEditLink then begin
    var lItems := TcxCheckComboEditLink(aLink).Properties.Items;
    for var i := 0 to Pred(lItems.Count) do
      Result := Result + [lItems[i].Description];
    Exit;
  end;
{$ENDIF}
  if aLink is TComboEditLink then
    Result := TComboEditLink(aLink).PickList.ToStringArray;
end;

function TxeTestFormHelper.TestPickShown(aLink: TObject): string;
begin
  if aLink is TStringEditLink then
    Result := TStringEditLink(aLink).Edit.Text
  else
    Result := TPickLinkCracker(aLink).GetEditText;
end;

procedure TxeTestFormHelper.TestCheckMenusPickNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; NewText: string);
begin
  Inc(TestHost.TestCheckMenusPickCalls);
  TestHost.TestCheckMenusPickText := NewText;
  TestHost.TestCheckMenusPickShown := '<no editor>';
  if Assigned(Sender.EditLink) then
    TestHost.TestCheckMenusPickShown := PickWindowText(Sender.EditLink as TObject);
  if Assigned(TestHost.TestCheckMenusPickOld) then
    TestHost.TestCheckMenusPickOld(Sender, Node, Column, NewText);
end;

procedure TxeTestFormHelper.TestCheckMenusPick;
const
  cReset = 'xedit_reset_value';
  cStart = 'xedit_start';
  cAny   = #0;
  c32    = 'xedit_pick_identity_of_32_bytes_';
var
  lModule      : IwbFile;
  lItem, lTwin : IwbElement;
  lAnam        : IwbElement;
  lAnamTwin    : IwbElement;
  lCp          : TEncoding;

  procedure Line(const aName, aVerdict, aDetail: string);
  begin
    TestHost.TestCheckMenusLines.Add('pick' + #9 + aName + #9 + aVerdict + #9 + aDetail);
  end;

  function Rec(const aSig, aId: string): IwbMainRecord;
  begin
    for var j := 0 to Pred(lModule.RecordCount) do
      if (string(lModule.Records[j].Signature) = aSig) and (lModule.Records[j].EditorID = aId) then
        Exit(lModule.Records[j]);
    raise Exception.Create('no ' + aSig + ' ' + aId + ' in ' + lModule.FileName);
  end;

  function FindLeaf(const aElement: IwbElement; const aSig: string; aInside: Boolean): IwbElement;
  var
    lCont : IwbContainerElementRef;
    lHas  : IwbHasSignature;
  begin
    Result := nil;
    aInside := aInside or (Supports(aElement, IwbHasSignature, lHas) and (string(lHas.Signature) = aSig));
    if aInside and Supports(aElement.ValueDef, IwbNameReferenceDef) then
      Exit(aElement);
    if Supports(aElement, IwbContainerElementRef, lCont) then
      for var i := 0 to Pred(lCont.ElementCount) do begin
        Result := FindLeaf(lCont.Elements[i], aSig, aInside);
        if Assigned(Result) then
          Exit;
      end;
  end;

  function Leaf(const aSig, aId, aField: string): IwbElement;
  begin
    Result := FindLeaf(Rec(aSig, aId), aField, False);
    if not Assigned(Result) then
      raise Exception.Create('no ' + aField + ' leaf in ' + aSig + ' ' + aId);
  end;

  function Raw(const aElement: IwbElement): string;
  var
    lData : IwbDataContainer;
  begin
    Result := '';
    if not Supports(aElement, IwbDataContainer, lData) then
      raise Exception.Create('no data container behind ' + aElement.Path);
    for var i := 0 to Pred(lData.DataSize) do
      Result := Result + IntToHex(PByte(PByte(lData.DataBasePtr) + i)^, 2);
  end;

  function Written(const aTwin: IwbElement; const aText: string): string;
  begin
    aTwin.EditValue := cReset;
    aTwin.EditValue := aText;
    Result := Raw(aTwin);
  end;

  function Oracle(const aText: string; aSize: Integer): string;
  begin
    var lBytes := lCp.GetBytes(aText);
    if aSize > 0 then begin
      var lLength := Length(lBytes);
      SetLength(lBytes, aSize);
      for var i := lLength to Pred(aSize) do
        lBytes[i] := 0;
    end else
      lBytes := lBytes + [0];
    Result := '';
    for var lByte in lBytes do
      Result := Result + IntToHex(lByte, 2);
  end;

  function Linked(const aElement: IwbElement): string;
  var
    lTarget : IwbMainRecord;
  begin
    Result := '-';
    if Supports(aElement.LinksTo, IwbMainRecord, lTarget) then
      Result := string(lTarget.Signature) + ':' + lTarget.EditorID;
  end;

  function Has(const aList: TArray<string>; const aEntry: string): Boolean;
  begin
    Result := False;
    for var lEntry in aList do
      if lEntry = aEntry then
        Exit(True);
  end;

  procedure Path(const aName: string; const aLeaf, aTwin: IwbElement; aSize: Integer; aExpect: Char; const aDrivenWant, aWant, aLink: string;
    const aDrive: TFunc<TObject, string>);
  begin
    aLeaf.EditValue := cStart;
    var lBefore := Raw(aLeaf);
    TestHost.TestCheckMenusPickCalls := 0;
    TestHost.TestCheckMenusPickText := '';
    TestHost.TestCheckMenusPickShown := '';
    TestHost.TestCheckMenusSeen := '';
    var lDriven := '';
    var lError := '';
    var lSkipped := False;
    try
      lDriven := aDrive(TestPickOpen(aLeaf));
      TestPickPump;
    except
      on E: ENotSupportedException do begin
        lSkipped := True;
        lError := E.Message;
      end;
      on E: Exception do
        lError := E.ClassName + ': ' + E.Message;
    end;
    var lStillEditing := FrontView.vstView.IsEditing;
    if lStillEditing then begin
      FrontView.vstView.CancelEditNode;
      TestPickPump;
    end;
    TestHost.TestCheckMenusPickLink := nil;
    TestHost.TestCheckMenusPickEditor := 0;
    var lAfter := Raw(aLeaf);
    var lCommitted := TestHost.TestCheckMenusPickCalls = 1;
    var lNothing := (TestHost.TestCheckMenusPickCalls = 0) and (lAfter = lBefore);
    var lWriter := '';
    var lOracle := '';
    if lCommitted then begin
      lWriter := Written(aTwin, TestHost.TestCheckMenusPickText);
      lOracle := Oracle(TestHost.TestCheckMenusPickText, aSize);
    end;
    var lValue := aLeaf.EditValue;
    var lLinked := Linked(aLeaf);
    var lHeld := lCommitted and (TestHost.TestCheckMenusPickText = TestHost.TestCheckMenusPickShown) and (lAfter = lWriter) and (lAfter = lOracle) and
      not lValue.Contains('[');
    var lOk := (lError = '') and not lStillEditing and ((aDrivenWant = cAny) or (lDriven = aDrivenWant));
    case aExpect of
      'n': lOk := lOk and lNothing;
      'c': lOk := lOk and lHeld and ((aWant = cAny) or (TestHost.TestCheckMenusPickText = aWant));
      'e': lOk := lOk and (lNothing or (lHeld and ((aWant = cAny) or (TestHost.TestCheckMenusPickText = aWant))));
    end;
    if aLink = '=' then
      lOk := lOk and lCommitted and (Copy(lLinked, Pos(':', lLinked) + 1, MaxInt) = TestHost.TestCheckMenusPickText)
    else if aLink <> '' then
      lOk := lOk and (lLinked = aLink);
    var lBytes := 'OTHER';
    if lNothing then
      lBytes := 'unchanged'
    else if lCommitted and (lAfter = lWriter) and (lAfter = lOracle) then
      lBytes := 'the writer''s and the oracle''s'
    else if lCommitted and (lAfter = lWriter) then
      lBytes := 'the writer''s, NOT the oracle''s ' + lOracle;
    var lNote := lError;
    if lStillEditing then
      lNote := 'still editing; ' + lNote;
    if TestHost.TestCheckMenusSeen <> '' then
      lNote := TestHost.TestCheckMenusSeen + '; ' + lNote;
    var lVerdict := BoolToStr(lOk, True);
    if lSkipped then
      lVerdict := 'Skipped';
    Line(aName, lVerdict, Format('calls %d'#9'driven "%s"'#9'committed "%s"'#9'at commit "%s"'#9'value "%s"'#9'link %s'#9'bytes %s'#9'%s',
      [TestHost.TestCheckMenusPickCalls, lDriven, TestHost.TestCheckMenusPickText, TestHost.TestCheckMenusPickShown, lValue, lLinked, lBytes,
       lNote]));
  end;

  procedure ListSize(const aName: string; const aLeaf: IwbElement; aOver: Boolean);
  begin
    var lLink := TestPickOpen(aLeaf);
    var lList := TestPickList(lLink);
    var lClass := lLink.ClassName;
    TestPickKey(VK_ESCAPE);
    if FrontView.vstView.IsEditing then
      FrontView.vstView.CancelEditNode;
    TestHost.TestCheckMenusPickLink := nil;
    TestHost.TestCheckMenusPickEditor := 0;
    Line(aName, BoolToStr((aLeaf.EditType = etComboBox) and ((Length(lList) > 1000) = aOver) and not Has(lList, cStart), True),
      Format('edit type %d'#9'editor %s'#9'%d entries', [Ord(aLeaf.EditType), lClass, Length(lList)]));
  end;

begin
  lModule := nil;
  for var lFile in Files do
    if SameText(lFile.FileName, xeTestSwitches.CheckMenusModule) then
      lModule := lFile;
  if not Assigned(lModule) then
    raise Exception.Create('no module ' + xeTestSwitches.CheckMenusModule);

  var SelectAllText: TProc<TObject> := procedure(aLink: TObject)
  begin
    if aLink is TStringEditLink then begin
      TStringEditLink(aLink).Edit.SelectAll;
      Exit;
    end;
    var lControl := TPickLinkCracker(aLink).EditControl;
{$IFNDEF LiteVersion}
    if lControl is TcxComboBox then begin
      TcxComboBox(lControl).SelectAll;
      Exit;
    end;
{$ENDIF}
    if lControl is Vcl.StdCtrls.TComboBox then
      Vcl.StdCtrls.TComboBox(lControl).SelectAll;
  end;

  var Dropped: TFunc<TObject, Boolean> := function(aLink: TObject): Boolean
  begin
    Result := False;
    if not (aLink is TCustomEditLink) then
      Exit;
    var lControl := TPickLinkCracker(aLink).EditControl;
{$IFNDEF LiteVersion}
    if lControl is TcxComboBox then
      Exit(TcxComboBox(lControl).DroppedDown);
{$ENDIF}
    if lControl is Vcl.StdCtrls.TComboBox then
      Result := Vcl.StdCtrls.TComboBox(lControl).DroppedDown;
  end;

  var OpenList: TProc<TObject> := procedure(aLink: TObject)
  begin
    if Dropped(aLink) then
      raise Exception.Create('the list was already open');
    TestPickKey(VK_F4);
    if not Dropped(aLink) then
      raise Exception.Create('F4 did not open the list');
  end;

  var MousePick: TFunc<TObject, string, string> := function(aLink: TObject; aIdentity: string): string
  begin
{$IFDEF LiteVersion}
    if not (aLink is TCustomEditLink) or not (TPickLinkCracker(aLink).EditControl is Vcl.StdCtrls.TComboBox) then
      raise Exception.Create('the editor is a ' + aLink.ClassName + ', not a combo box');
    var lCombo := Vcl.StdCtrls.TComboBox(TPickLinkCracker(aLink).EditControl);
    var lIndex := -1;
    for var i := 0 to Pred(lCombo.Items.Count) do
      if lCombo.Items[i] = aIdentity then
        lIndex := i;
    if lIndex < 0 then
      raise Exception.Create('the list does not hold ' + aIdentity);
    var lInfo: TComboBoxInfo;
    lInfo.cbSize := SizeOf(lInfo);
    if not GetComboBoxInfo(lCombo.Handle, lInfo) then
      RaiseLastOSError;
    if lCombo.DroppedDown then
      raise Exception.Create('the list was already open');
    var lX := (lInfo.rcButton.Left + lInfo.rcButton.Right) div 2;
    var lY := (lInfo.rcButton.Top + lInfo.rcButton.Bottom) div 2;
    PostMessage(lCombo.Handle, WM_LBUTTONDOWN, MK_LBUTTON, MakeLParam(lX, lY));
    PostMessage(lCombo.Handle, WM_LBUTTONUP, 0, MakeLParam(lX, lY));
    TestPickPump;
    if not lCombo.DroppedDown then
      raise Exception.Create('a click on the button did not open the list');
    SendMessage(lInfo.hwndList, LB_SETTOPINDEX, lIndex, 0);
    var lRect: TRect;
    if SendMessage(lInfo.hwndList, LB_GETITEMRECT, lIndex, LPARAM(@lRect)) = LB_ERR then
      raise Exception.Create('no item rectangle for ' + aIdentity);
    lX := (lRect.Left + lRect.Right) div 2;
    lY := (lRect.Top + lRect.Bottom) div 2;
    PostMessage(lInfo.hwndList, WM_MOUSEMOVE, 0, MakeLParam(lX, lY));
    PostMessage(lInfo.hwndList, WM_LBUTTONDOWN, MK_LBUTTON, MakeLParam(lX, lY));
    PostMessage(lInfo.hwndList, WM_LBUTTONUP, 0, MakeLParam(lX, lY));
    TestPickPump;
    if lCombo.DroppedDown then
      raise Exception.Create('the list stayed open after the click on its entry');
    if (lCombo.ItemIndex <> lIndex) or (lCombo.Text <> aIdentity) then
      raise Exception.Create(Format('the click selected entry %d "%s", not %d', [lCombo.ItemIndex, lCombo.Text, lIndex]));
    TestHost.TestCheckMenusSeen := 'the button opened the list, the click selected the entry and closed it';
    Result := lCombo.Text;
{$ELSE}
    raise ENotSupportedException.Create('no mouse route is driven in the DevExpress build');
{$ENDIF}
  end;

  var lEdit := xeContext.Settings.EditAllowed;
  xeContext.Settings.EditAllowed := True;
  TestHost.TestCheckMenusPickOld := FrontView.vstView.OnNewText;
  FrontView.vstView.OnNewText := TestCheckMenusPickNewText;
  lCp := TEncoding.GetEncoding(1252);
  try
    lItem := Leaf('CONT', 'xedit_pick_c', 'NPCO');
    lTwin := Leaf('CONT', 'xedit_pick_twin', 'NPCO');
    lAnam := Leaf('FACT', 'xedit_pick_fa', 'ANAM');
    lAnamTwin := Leaf('FACT', 'xedit_pick_ftwin', 'ANAM');

    ListSize('npco: a combo box over 1,000 entries', lItem, True);
    ListSize('fact anam: a combo box under 1,000 entries', lAnam, False);

    Path('unchanged edit', lItem, lTwin, 32, 'n', cStart, cAny, '',
      function(aLink: TObject): string begin Result := TestPickShown(aLink); TestPickKey(VK_RETURN); end);
    Path('typed, then Esc', lItem, lTwin, 32, 'n', 'abc', cAny, '',
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars('abc'); Result := TestPickShown(aLink); TestPickKey(VK_ESCAPE); end);
    Path('typed, then cancel', lItem, lTwin, 32, 'n', 'abc', cAny, '',
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars('abc'); Result := TestPickShown(aLink); FrontView.vstView.CancelEditNode; end);
    Path('typed naming nothing, then Enter', lItem, lTwin, 32, 'c', 'xedit_typed_none', 'xedit_typed_none', '-',
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars('xedit_typed_none'); Result := TestPickShown(aLink); TestPickKey(VK_RETURN); end);
    Path('typed, then Tab', lItem, lTwin, 32, 'e', 'xedit_tab_none', 'xedit_tab_none', '',
      function(aLink: TObject): string
      begin
        SelectAllText(aLink);
        TestPickChars('xedit_tab_none');
        Result := TestPickShown(aLink);
        TestPickKey(VK_TAB);
        if FrontView.vstView.IsEditing then begin
          if PickWindowText(aLink) <> Result then
            raise Exception.Create('Tab changed the text to "' + PickWindowText(aLink) + '"');
          TestHost.TestCheckMenusSeen := 'Tab kept the edit open, then Esc';
          TestPickKey(VK_ESCAPE);
        end else
          TestHost.TestCheckMenusSeen := 'Tab ended the edit';
      end);
    Path('typed, then the focus moves to the nav tree', lItem, lTwin, 32, 'c', 'xedit_away_none', 'xedit_away_none', '-',
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars('xedit_away_none'); Result := TestPickShown(aLink); FrontNav.vstNav.SetFocus; end);
    Path('typed with the list open, then Enter', lItem, lTwin, 32, 'c', cAny, cAny, '',
      function(aLink: TObject): string
      begin
        SelectAllText(aLink);
        OpenList(aLink);
        TestPickChars('xedit_open_none');
        if not Dropped(aLink) then
          raise Exception.Create('the list closed while typing');
        Result := TestPickShown(aLink);
        TestPickKey(VK_RETURN);
        if not FrontView.vstView.IsEditing then
          TestHost.TestCheckMenusSeen := 'the first Enter closed the list and committed'
        else begin
          if Dropped(aLink) then
            raise Exception.Create('the first Enter did not close the list');
          TestHost.TestCheckMenusSeen := 'the first Enter closed the list, the second committed';
          Result := TestPickShown(aLink);
          TestPickKey(VK_RETURN);
        end;
      end);
    Path('text cleared, then Enter', lItem, lTwin, 32, 'c', '', '', '-',
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars(#8); Result := TestPickShown(aLink); TestPickKey(VK_RETURN); end);
    Path('arrow keys, list closed', lItem, lTwin, 32, 'c', cAny, cAny, '=',
      function(aLink: TObject): string
      begin
        if Dropped(aLink) then
          raise Exception.Create('the list was open');
        TestPickKey(VK_DOWN);
        TestPickKey(VK_DOWN);
        if Dropped(aLink) then
          raise Exception.Create('the arrow keys opened the list');
        Result := TestPickShown(aLink);
        TestPickKey(VK_RETURN);
      end);
    Path('arrow keys, list open', lItem, lTwin, 32, 'c', cAny, cAny, '=',
      function(aLink: TObject): string
      begin
        OpenList(aLink);
        TestPickKey(VK_DOWN);
        TestPickKey(VK_DOWN);
        if not Dropped(aLink) then
          raise Exception.Create('the list closed under the arrow keys');
        Result := TestPickShown(aLink);
        TestPickKey(VK_RETURN);
        if not FrontView.vstView.IsEditing then
          TestHost.TestCheckMenusSeen := 'the first Enter closed the list and committed'
        else begin
          TestHost.TestCheckMenusSeen := 'the first Enter closed the list, the second committed';
          Result := TestPickShown(aLink);
          TestPickKey(VK_RETURN);
        end;
      end);
    Path('a completion of a typed prefix', lItem, lTwin, 32, 'c', 'xedit_pick_target', 'xedit_pick_target', 'MISC:xedit_pick_target',
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars('xedit_pick_tar'); Result := TestPickShown(aLink); TestPickKey(VK_RETURN); end);
    Path('the longest identity, typed', lItem, lTwin, 32, 'c', c32, c32, 'MISC:' + c32,
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars(c32); Result := TestPickShown(aLink); TestPickKey(VK_RETURN); end);
    Path('33 bytes typed into a 32-byte field', lItem, lTwin, 32, 'c', c32 + 'x', c32 + 'x', '',
      function(aLink: TObject): string begin SelectAllText(aLink); TestPickChars(c32 + 'x'); Result := TestPickShown(aLink); TestPickKey(VK_RETURN); end);
    for var lPick in TArray<string>.Create('xedit_pick_target', c32, 'coop', 'co'#$00AD'op') do begin
      var lThis := lPick;
      Path('picked with the mouse: ' + lThis.Replace(#$00AD, '<SHY>'), lItem, lTwin, 32, 'c', lThis, lThis, 'MISC:' + lThis,
        function(aLink: TObject): string begin Result := MousePick(aLink, lThis); TestPickKey(VK_RETURN); end);
    end;
    for var lPick in TArray<string>.Create('fcoop', 'fco'#$00AD'op') do begin
      var lThis := lPick;
      Path('fact anam, picked with the mouse: ' + lThis.Replace(#$00AD, '<SHY>'), lAnam, lAnamTwin, 0, 'c', lThis, lThis, 'FACT:' + lThis,
        function(aLink: TObject): string begin Result := MousePick(aLink, lThis); TestPickKey(VK_RETURN); end);
    end;
    Path('fact anam, arrow keys', lAnam, lAnamTwin, 0, 'c', cAny, cAny, '=',
      function(aLink: TObject): string begin TestPickKey(VK_DOWN); Result := TestPickShown(aLink); TestPickKey(VK_RETURN); end);

    begin
      var lCount := lItem.Container.ElementByName['Count'];
      if not Assigned(lCount) then
        raise Exception.Create('no Count beside ' + lItem.Path);
      var lBefore := Raw(lCount);
      var lShown := '';
      var lError := '';
      TestHost.TestCheckMenusSeen := '';
      var lOldException := Application.OnException;
      Application.OnException := TestCheckMenusExpectedException;
      try
        try
          var lLink := TestPickOpen(lCount);
          SelectAllText(lLink);
          TestPickChars('abc');
          lShown := TestPickShown(lLink);
          TestPickKey(VK_RETURN);
        except
          on E: Exception do
            lError := E.ClassName + ': ' + E.Message;
        end;
      finally
        Application.OnException := lOldException;
      end;
      var lRaised := TestHost.TestCheckMenusSeen;
      var lEditing := FrontView.vstView.IsEditing;
      var lLinkHeld := Assigned(TBaseVirtualTree(FrontView.vstView).EditLink);
      var lVisible := 0;
      for var i := 0 to Pred(FrontView.vstView.ControlCount) do
        if (FrontView.vstView.Controls[i] is TWinControl) and FrontView.vstView.Controls[i].Visible then
          Inc(lVisible);
      var lFocus := '<none>';
      if Assigned(Screen.ActiveControl) then
        lFocus := Screen.ActiveControl.Name + ':' + Screen.ActiveControl.ClassName;
      var lAfter := Raw(lCount);
      var lAgain := '';
      try
        TestPickOpen(lCount);
        lAgain := BoolToStr(FrontView.vstView.IsEditing, True);
        TestPickKey(VK_ESCAPE);
      except
        on E: Exception do
          lAgain := E.ClassName + ': ' + E.Message;
      end;
      if FrontView.vstView.IsEditing then begin
        FrontView.vstView.CancelEditNode;
        TestPickPump;
      end;
      TestHost.TestCheckMenusPickLink := nil;
      TestHost.TestCheckMenusPickEditor := 0;
      TestHost.TestCheckMenusSeen := '';
      Line('an invalid number, then Enter: the error shows, the edit ends and the next one opens', BoolToStr((lError = '') and
        (lShown = 'abc') and (lRaised <> '') and not lEditing and not lLinkHeld and (lVisible = 0) and (lAfter = lBefore) and
        (lAgain = 'True'), True), Format('shown "%s"'#9'raised %s'#9'editing %s'#9'link held %s'#9'editors visible %d'#9'bytes %s'#9 +
        'focus %s'#9'next edit %s'#9'%s', [lShown, lRaised, BoolToStr(lEditing, True), BoolToStr(lLinkHeld, True), lVisible,
        IfThen(lAfter = lBefore, 'unchanged', lAfter), lFocus, lAgain, lError]));
    end;

    begin
      var lRename := Rec('MISC', 'xedit_pick_rename');
      var lLink := TestPickOpen(lItem);
      var lFirst := TestPickList(lLink);
      TestPickKey(VK_ESCAPE);
      if FrontView.vstView.IsEditing then
        FrontView.vstView.CancelEditNode;
      lRename.EditorID := 'xedit_pick_renamed';
      lLink := TestPickOpen(lItem);
      var lSecond := TestPickList(lLink);
      TestPickKey(VK_ESCAPE);
      if FrontView.vstView.IsEditing then
        FrontView.vstView.CancelEditNode;
      TestHost.TestCheckMenusPickLink := nil;
      TestHost.TestCheckMenusPickEditor := 0;
      Line('a reopened list follows a renamed target', BoolToStr(Has(lFirst, 'xedit_pick_rename') and not Has(lFirst, 'xedit_pick_renamed') and
        Has(lSecond, 'xedit_pick_renamed') and not Has(lSecond, 'xedit_pick_rename'), True), Format('%d entries, then %d', [Length(lFirst), Length(lSecond)]));
    end;

    Line('a NAME field is not FormID text, so ConvertIntFormID leaves it alone', BoolToStr(not wbHoldsFormIDText(lItem), True), '');

    begin
      lItem.EditValue := cStart;
      TestPickOpen(lItem, False);
      var lConvert := xeContext.Settings.ConvertIntFormID;
      xeContext.Settings.ConvertIntFormID := True;
      TestHost.TestCheckMenusTyped := '';
      TestHost.TestCheckMenusSeen := '';
      TestHost.TestCheckMenusMemo := '1234';
      TestHost.TestCheckMenusAnswer.Enabled := True;
      try
        mniViewEditClick(nil);
      finally
        TestHost.TestCheckMenusAnswer.Enabled := False;
        TestHost.TestCheckMenusMemo := '';
        xeContext.Settings.ConvertIntFormID := lConvert;
      end;
      TestPickPump;
      var lRaw := Raw(lItem);
      Line('the Edit command''s element dialog stores 1234 as text', BoolToStr((lItem.EditValue = '1234') and (lRaw = Written(lTwin, '1234')) and
        (lRaw = Oracle('1234', 32)) and TestHost.TestCheckMenusSeen.Contains('TfrmViewElements'), True),
        Format('value "%s"'#9'dialogs%s', [lItem.EditValue, TestHost.TestCheckMenusSeen]));
    end;
  finally
    lCp.Free;
    FrontView.vstView.OnNewText := TestHost.TestCheckMenusPickOld;
    TestHost.TestCheckMenusPickOld := nil;
    xeContext.Settings.EditAllowed := lEdit;
  end;
end;

procedure TxeTestFormHelper.TestCheckMenusPickControls;
const
  cKinds : array[0..4] of string = ('formid', 'enum', 'string', 'other', 'flags');
var
  lModule  : IwbFile;
  lFound   : array[0..4] of IwbElement;
  lRecords : TArray<IwbMainRecord>;

  function Kind(const aElement: IwbElement): Integer;
  var
    lInt : IwbIntegerDef;
  begin
    Result := -1;
    if not aElement.IsEditable or aElement.Path.StartsWith('Record Header') then
      Exit;
    case aElement.EditType of
      etCheckComboBox: Result := 4;
      etComboBox: begin
        var lValue := aElement.ResolvedValueDef;
        if wbHoldsFormIDText(aElement) then
          Result := 0
        else if Supports(lValue, IwbIntegerDef, lInt) and Supports(lInt.Formater[aElement], IwbEnumDef) then
          Result := 1
        else if Supports(lValue, IwbStringDef) then
          Result := 2
        else
          Result := 3;
      end;
    end;
  end;

  function Hash(const aList: TArray<string>): string;
  begin
    Result := Copy(THashSHA2.GetHashString(string.Join(#10, aList)), 1, 16);
  end;

  function OpenList(const aElement: IwbElement; out aClass: string): TArray<string>;
  begin
    var lLink := TestPickOpen(aElement);
    Result := TestPickList(lLink);
    aClass := lLink.ClassName;
    TestPickKey(VK_ESCAPE);
    if FrontView.vstView.IsEditing then
      FrontView.vstView.CancelEditNode;
    TestPickPump;
  end;

begin
  lModule := nil;
  for var lFile in Files do
    if SameText(lFile.FileName, xeTestSwitches.CheckMenusModule) then
      lModule := lFile;
  if not Assigned(lModule) then
    raise Exception.Create('no module ' + xeTestSwitches.CheckMenusModule);

  var lSeenSignatures := TStringList.Create;
  try
    lSeenSignatures.Sorted := True;
    for var j := 0 to Pred(lModule.RecordCount) do
      if lSeenSignatures.IndexOf(string(lModule.Records[j].Signature)) < 0 then begin
        lSeenSignatures.Add(string(lModule.Records[j].Signature));
        lRecords := lRecords + [lModule.Records[j]];
      end;
  finally
    lSeenSignatures.Free;
  end;
  for var lRecord in lRecords do begin
    if Assigned(lFound[0]) and Assigned(lFound[1]) and Assigned(lFound[2]) and Assigned(lFound[3]) and Assigned(lFound[4]) then
      Break;
    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(lRecord, True);
    for var lNode in FrontView.vstView.Nodes(False) do begin
      var lCells := FrontView.ViewCells(lNode);
      if not Assigned(lCells) or not Assigned(lCells[0].Element) then
        Continue;
      var lKind := Kind(lCells[0].Element);
      if (lKind >= 0) and not Assigned(lFound[lKind]) then
        lFound[lKind] := lCells[0].Element;
    end;
  end;

  for var k := Low(lFound) to High(lFound) do begin
    if not Assigned(lFound[k]) then begin
      TestHost.TestCheckMenusLines.Add('pickcontrol' + #9 + cKinds[k] + #9 + 'none found');
      Continue;
    end;
    var lClass, lClassAgain: string;
    var lFirst := OpenList(lFound[k], lClass);
    var lAgain := OpenList(lFound[k], lClassAgain);
    TestHost.TestCheckMenusLines.Add('pickcontrol' + #9 + cKinds[k] + #9 + lFound[k].ContainingMainRecord.EditorID + '\' + lFound[k].Path + #9 +
      IntToStr(Ord(lFound[k].EditType)) + #9 + lClass + #9 + IntToStr(Length(lFirst)) + #9 + Hash(lFirst) + #9 + 'second open ' +
      BoolToStr((Hash(lAgain) = Hash(lFirst)) and (lClassAgain = lClass), True));
  end;

  if Assigned(lFound[0]) then begin
    var lOnce := Cells.EditInfo(lFound[0]);
    var lTwice := Cells.EditInfo(lFound[0]);
    TestHost.TestCheckMenusLines.Add('pickcache' + #9 + BoolToStr((Length(lOnce) > 0) and (Pointer(lOnce) = Pointer(lTwice)), True) + #9 +
      IntToStr(Length(lOnce)));
  end;

  if Assigned(lFound[4]) and Assigned(lFound[0]) then begin
    var lClass: string;
    var lBefore := OpenList(lFound[4], lClass);
    OpenList(lFound[0], lClass);
    Cells.ShowFlagEnumValue := not Cells.ShowFlagEnumValue;
    try
      var lToggled := OpenList(lFound[4], lClass);
      TestHost.TestCheckMenusLines.Add('pickcontrol' + #9 + 'flags-toggled' + #9 + lFound[4].ContainingMainRecord.EditorID + '\' + lFound[4].Path +
        #9 + IntToStr(Ord(lFound[4].EditType)) + #9 + lClass + #9 + IntToStr(Length(lToggled)) + #9 + Hash(lToggled) + #9 + 'differs ' +
        BoolToStr(Hash(lToggled) <> Hash(lBefore), True));
    finally
      Cells.ShowFlagEnumValue := not Cells.ShowFlagEnumValue;
    end;
  end;

  if Assigned(lFound[4]) then begin
    var lClass: string;
    var lBefore := OpenList(lFound[4], lClass);
    Cells.ShowFlagEnumValue := not Cells.ShowFlagEnumValue;
    try
      var lToggled := OpenList(lFound[4], lClass);
      TestHost.TestCheckMenusLines.Add('pickfresh' + #9 + 'flags, the same element reopened after ShowFlagEnumValue changes' + #9 +
        IntToStr(Length(lBefore)) + #9 + Hash(lBefore) + #9 + IntToStr(Length(lToggled)) + #9 + Hash(lToggled) + #9 + 'differs ' +
        BoolToStr(Hash(lToggled) <> Hash(lBefore), True));
    finally
      Cells.ShowFlagEnumValue := not Cells.ShowFlagEnumValue;
    end;
  end;

  if tbsWEAPSpreadsheet.TabVisible then begin
    var lTree := tbsWEAPSpreadsheet.Controls[0] as TVirtualEditTree;
    TestHost.TestCheckMenusTyped := '';
    TestHost.TestCheckMenusSeen := '';
    TestHost.TestCheckMenusAnswer.Enabled := True;
    try
      pgMain.ActivePage := tbsWEAPSpreadsheet;
    finally
      TestHost.TestCheckMenusAnswer.Enabled := False;
    end;
    TestPickPump;
    var lRow: PVirtualNode := nil;
    var lColumn: TColumnIndex := NoColumn;
    var lCell: IwbElement := nil;
    for var lNode in lTree.Nodes(False) do begin
      var lDatas := PSpreadSheetNodeDatas(lTree.GetNodeData(lNode));
      if not Assigned(lDatas) then
        Continue;
      for var c := lTree.Tag to Pred(lTree.Header.Columns.Count) do
        if Assigned(lDatas[c].Element) and lDatas[c].Element.IsEditable and wbHoldsFormIDText(lDatas[c].Element) and
           (lDatas[c].Element.EditType = etComboBox) then begin
          lRow := lNode;
          lColumn := c;
          lCell := lDatas[c].Element;
          Break;
        end;
      if Assigned(lRow) then
        Break;
    end;
    if not Assigned(lRow) then
      TestHost.TestCheckMenusLines.Add('picksheet' + #9 + 'False' + #9 + 'no editable FormID cell in the WEAP sheet')
    else begin
      var lOld := lTree.OnNewText;
      lTree.OnNewText := TestCheckMenusPickNewText;
      TestHost.TestCheckMenusPickOld := lOld;
      TestHost.TestCheckMenusPickCalls := 0;
      TestHost.TestCheckMenusPickText := '';
      TestHost.TestCheckMenusPickShown := '';
      var lBefore := lCell.EditValue;
      var lError := '';
      try
        try
          lTree.FocusedNode := lRow;
          lTree.FocusedColumn := lColumn;
          if not lTree.EditNode(lRow, lColumn) then
            raise Exception.Create('the sheet refused to edit ' + lCell.Path);
          TestPickPump;
          TestHost.TestCheckMenusPickLink := TBaseVirtualTree(lTree).EditLink;
          if not Assigned(TestHost.TestCheckMenusPickLink) then
            raise Exception.Create('no editor for ' + lCell.Path);
          TestHost.TestCheckMenusPickEditor := PickEditorHandle(TestHost.TestCheckMenusPickLink as TObject);
          TestPickKey(VK_DOWN);
          TestPickKey(VK_RETURN);
        except
          on E: Exception do
            lError := E.ClassName + ': ' + E.Message;
        end;
        if lTree.IsEditing then
          lTree.CancelEditNode;
      finally
        lTree.OnNewText := lOld;
        TestHost.TestCheckMenusPickOld := nil;
        TestHost.TestCheckMenusPickLink := nil;
        TestHost.TestCheckMenusPickEditor := 0;
      end;
      var lAfter := lCell.EditValue;
      TestHost.TestCheckMenusLines.Add('picksheet' + #9 + BoolToStr((lError = '') and (TestHost.TestCheckMenusPickCalls = 1) and
        (TestHost.TestCheckMenusPickText = TestHost.TestCheckMenusPickShown) and (lAfter = TestHost.TestCheckMenusPickText) and (lAfter <> lBefore), True) +
        #9 + Format('a WEAP sheet FormID cell, Down then Enter: calls %d, committed "%s", at commit "%s", before "%s", after "%s" %s',
        [TestHost.TestCheckMenusPickCalls, TestHost.TestCheckMenusPickText, TestHost.TestCheckMenusPickShown, lBefore, lAfter, lError]));
    end;
    pgMain.ActivePage := tbsView;
  end;
end;

procedure TxeTestFormHelper.TestCheckMenusPickCostRun;
var
  lModule : IwbFile;
  lLeaf   : IwbElement;

  function FindLeaf(const aElement: IwbElement; const aSig: string; aInside: Boolean): IwbElement;
  var
    lCont : IwbContainerElementRef;
    lHas  : IwbHasSignature;
  begin
    Result := nil;
    aInside := aInside or (Supports(aElement, IwbHasSignature, lHas) and (string(lHas.Signature) = aSig));
    if aInside and (Supports(aElement.ValueDef, IwbNameReferenceDef) or (aElement.EditType = etComboBox)) then
      Exit(aElement);
    if Supports(aElement, IwbContainerElementRef, lCont) then
      for var i := 0 to Pred(lCont.ElementCount) do begin
        Result := FindLeaf(lCont.Elements[i], aSig, aInside);
        if Assigned(Result) then
          Exit;
      end;
  end;

  function Median(aValues: TArray<Double>): Double;
  begin
    TArray.Sort<Double>(aValues);
    Result := aValues[Length(aValues) div 2];
  end;

  function Joined(const aValues: TArray<Double>): string;
  begin
    Result := '';
    for var lValue in aValues do
      Result := Result + Format(' %.1f', [lValue]);
  end;

  function Allocated: Int64;
  var
    lState : TMemoryManagerState;
  begin
    GetMemoryManagerState(lState);
    Result := Int64(lState.TotalAllocatedMediumBlockSize) + Int64(lState.TotalAllocatedLargeBlockSize);
    for var i := Low(lState.SmallBlockTypeStates) to High(lState.SmallBlockTypeStates) do
      Inc(Result, Int64(lState.SmallBlockTypeStates[i].AllocatedBlockCount) * lState.SmallBlockTypeStates[i].UseableBlockSize);
{$IFDEF CPUX64}
    Inc(Result, wbSmallBlockBytesInUse + wbLargeBlockBytesInUse);
{$ENDIF}
  end;

  function EditorHandle: HWND;
  begin
    Result := PickEditorHandle(TBaseVirtualTree(FrontView.vstView).EditLink as TObject);
  end;

begin
  var lParts := xeTestSwitches.CheckMenusPickCost.Split([',']);
  if Length(lParts) < 2 then
    raise Exception.Create('testcheckmenuspickcost takes <SIG>,<SUB>[,<rounds>]');
  var lRounds := 5;
  if Length(lParts) > 2 then
    lRounds := StrToInt(lParts[2]);
  lModule := nil;
  for var lFile in Files do
    if SameText(lFile.FileName, xeTestSwitches.CheckMenusModule) then
      lModule := lFile;
  if not Assigned(lModule) then
    raise Exception.Create('no module ' + xeTestSwitches.CheckMenusModule);
  for var j := 0 to Pred(lModule.RecordCount) do
    if string(lModule.Records[j].Signature) = lParts[0] then begin
      lLeaf := FindLeaf(lModule.Records[j], lParts[1], False);
      if Assigned(lLeaf) then
        Break;
    end;
  if not Assigned(lLeaf) then
    raise Exception.Create('no ' + lParts[0] + ' with a combo-box leaf in ' + lParts[1] + ' in ' + lModule.FileName);

  var lEdit := xeContext.Settings.EditAllowed;
  xeContext.Settings.EditAllowed := True;
  try
    var lBuild, lCreate, lOpen, lSelect: TArray<Double>;
    var lCount := 0;
    TestPickOpen(lLeaf, False);
    var lHeapControl := Allocated;
    for var r := 1 to lRounds do begin
      Cells.EditInfo(lLeaf);
      TestPickOpen(lLeaf, False);
      TestPickPump;
    end;
    TestHost.TestCheckMenusLines.Add(Format('pickheapcontrol'#9'%s %s'#9'%d rounds, no editor opened'#9'heap grew %d bytes'#9'%d bytes a round',
      [lParts[0], lParts[1], lRounds, Allocated - lHeapControl, (Allocated - lHeapControl) div lRounds]));
    for var r := 1 to lRounds do begin
      var lWatch := TStopwatch.StartNew;
      var lCreated: IVTEditLink := nil;
      Cells.CreateEditor(lLeaf, lCreated);
      lCreate := lCreate + [lWatch.Elapsed.TotalMilliseconds];
      lCreated := nil;
    end;
    TestPickOpen(lLeaf, False);
    TestPickPump;
    var lHeapBefore := Allocated;
    for var r := 1 to lRounds do begin
      var lWatch := TStopwatch.StartNew;
      var lList := Cells.EditInfo(lLeaf);
      lBuild := lBuild + [lWatch.Elapsed.TotalMilliseconds];
      lCount := Length(lList);
      TestPickOpen(lLeaf, False);
      lWatch := TStopwatch.StartNew;
      if not FrontView.vstView.EditNode(FrontView.vstViewFocusedNode, FrontView.vstView.FocusedColumn) then
        raise Exception.Create('the View refused to edit ' + lLeaf.Path);
      lOpen := lOpen + [lWatch.Elapsed.TotalMilliseconds];
      var lLink := TBaseVirtualTree(FrontView.vstView).EditLink;
      if not Assigned(lLink) then
        raise Exception.Create('no editor for ' + lLeaf.Path);
      var lPick := '';
      if Length(lList) > 0 then
        lPick := lList[Length(lList) div 2];
      lWatch := TStopwatch.StartNew;
      TPickLinkCracker(lLink as TObject).SetEditText(lPick);
      lSelect := lSelect + [lWatch.Elapsed.TotalMilliseconds];
      FrontView.vstView.CancelEditNode;
      lLink := nil;
      TestPickPump;
    end;
    TestPickPump;
    var lHeapAfter := Allocated;
    TestHost.TestCheckMenusLines.Add(Format('pickheap'#9'%s %s'#9'%d opens'#9'heap grew %d bytes'#9'%d bytes an open', [lParts[0], lParts[1], lRounds,
      lHeapAfter - lHeapBefore, (lHeapAfter - lHeapBefore) div lRounds]));
    TestPickOpen(lLeaf, False);
    TestPickPump;
    var lHeapKeys := Allocated;
    for var r := 1 to lRounds do begin
      TestPickOpen(lLeaf, False);
      if not FrontView.vstView.EditNode(FrontView.vstViewFocusedNode, FrontView.vstView.FocusedColumn) then
        raise Exception.Create('the View refused to edit ' + lLeaf.Path);
      TestPickPump;
      TestHost.TestCheckMenusPickEditor := EditorHandle;
      TestPickKey(VK_ESCAPE);
      TestHost.TestCheckMenusPickEditor := 0;
      if FrontView.vstView.IsEditing then
        raise Exception.Create('Escape left the editor open on ' + lLeaf.Path);
    end;
    TestPickPump;
    var lKeysGrew := Allocated - lHeapKeys;
    TestHost.TestCheckMenusLines.Add(Format('pickkeyheap'#9'%s %s'#9'%d opens closed by Escape'#9'heap grew %d bytes'#9'%d bytes an open',
      [lParts[0], lParts[1], lRounds, lKeysGrew, lKeysGrew div lRounds]));
    TestHost.TestCheckMenusLines.Add(Format('pickcost'#9'%s %s'#9'candidates %d'#9'build median %.1f ms'#9'create median %.1f ms'#9'open median %.1f ms'#9'reselect median %.1f ms'#9'fill and first selection ~ %.1f ms'#9'build%s'#9'create%s'#9'open%s'#9'reselect%s',
      [lParts[0], lParts[1], lCount, Median(lBuild), Median(lCreate), Median(lOpen), Median(lSelect), Median(lOpen) - Median(lCreate) - Median(lSelect),
       Joined(lBuild), Joined(lCreate), Joined(lOpen), Joined(lSelect)]));
  finally
    xeContext.Settings.EditAllowed := lEdit;
  end;
end;

type
  TxeViewMenuRow = record
    Name    : string;
    Records : TArray<string>;
    Path    : string;
    Item    : TMenuItem;
    Must    : TArray<TMenuItem>;
    MustNot : TArray<TMenuItem>;
    Typed   : string;
    Ticks   : string;
    Target  : TFunc<IwbMainRecord>;
    Act     : TProc;
    Snap    : TFunc<string>;
    Check   : TFunc<string, string, string>;
  end;

function ViewRec(const aModule: IwbFile; const aKey: string): IwbMainRecord;
begin
  for var j := 0 to Pred(aModule.RecordCount) do
    if (string(aModule.Records[j].Signature) = Copy(aKey, 1, 4)) and (aModule.Records[j].EditorID = Copy(aKey, 6, MaxInt)) then
      Exit(aModule.Records[j]);
  raise Exception.Create('no ' + aKey + ' in ' + aModule.FileName);
end;

function ViewAt(const aModule: IwbFile; const aKey, aPath: string): IwbElement;
begin
  Result := ViewRec(aModule, aKey).ElementByPath[aPath];
end;

function ViewText(const aElement: IwbElement): string;
begin
  if Assigned(aElement) then
    Result := aElement.EditValue
  else
    Result := '<absent>';
end;

function ViewLink(const aElement: IwbElement): string;
var
  lTarget : IwbMainRecord;
begin
  if not Assigned(aElement) then
    Exit('<absent>');
  Result := '-';
  if Supports(aElement.LinksTo, IwbMainRecord, lTarget) then
    Result := string(lTarget.Signature) + ':' + lTarget.EditorID;
end;

function ViewRefersTo(const aTarget, aReferrer: IwbMainRecord): Boolean;
begin
  Result := False;
  if not Assigned(aTarget) then
    Exit;
  var lMaster := aTarget.MasterOrSelf;
  for var i := 0 to Pred(lMaster.ReferencedByCount) do
    if lMaster.ReferencedBy[i].Equals(aReferrer) then
      Exit(True);
end;

function ViewEntries(const aElement: IwbElement; const aChild: string): string;
var
  lList, lEntry : IwbContainerElementRef;
begin
  if not Supports(aElement, IwbContainerElementRef, lList) then
    Exit('<absent>');
  var lParts: TArray<string> := nil;
  for var i := 0 to Pred(lList.ElementCount) do
    if not Supports(lList.Elements[i], IwbContainerElementRef, lEntry) then
      lParts := lParts + ['?']
    else if aChild = '' then
      lParts := lParts + [IntToStr(lEntry.ElementCount)]
    else
      lParts := lParts + [ViewText(lEntry.ElementByPath[aChild])];
  Result := string.Join(',', lParts);
end;

function ViewDump(const aElement: IwbElement): string;
var
  lContainer : IwbContainerElementRef;
begin
  if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
    Result := aElement.Name + '{';
    for var i := 0 to Pred(lContainer.ElementCount) do
      Result := Result + ViewDump(lContainer.Elements[i]) + ';';
    Result := Result + '}';
  end else
    Result := aElement.Name + '=' + aElement.EditValue;
end;

function ViewNames(const aElement: IwbElement): TArray<string>;
var
  lList : IwbContainerElementRef;
begin
  Result := nil;
  if Supports(aElement, IwbContainerElementRef, lList) then
    for var i := 0 to Pred(lList.ElementCount) do
      Result := Result + [lList.Elements[i].Name + ' ' + THashSHA2.GetHashString(ViewDump(lList.Elements[i])).Substring(0, 12)];
end;

function TxeTestFormHelper.TestCheckMenusViewStep: Boolean;
var
  lModule : IwbFile;
  lRows   : TArray<TxeViewMenuRow>;

  function Row(const aName: string; const aRecords: TArray<string>; const aPath: string; aItem: TMenuItem;
    const aMust, aMustNot: TArray<TMenuItem>): TxeViewMenuRow;
  begin
    Result := Default(TxeViewMenuRow);
    Result.Name := aName;
    Result.Records := aRecords;
    Result.Path := aPath;
    Result.Item := aItem;
    Result.Must := aMust;
    Result.MustNot := aMustNot;
  end;

  function Offers: string;
  begin
    Result := '';
    for var lItem in TArray<TMenuItem>.Create(mniViewEdit, mniViewSetToDefault, mniViewAdd, mniViewNextMember, mniViewPreviousMember,
      mniViewRemove, mniViewClear, mniViewMoveUp, mniViewMoveDown, mniViewRemoveFromSelected, mniViewCopyToSelectedRecords,
      mniViewCopyMultipleToSelectedRecords, mniViewCompareReferencedRow) do
      if lItem.Visible and lItem.Enabled then
        Result := Result + ' ' + lItem.Name;
    Result := Result.Trim;
  end;

  function Unlike(const aItems: TArray<TMenuItem>; aOffered: Boolean): string;
  begin
    Result := '';
    for var lItem in aItems do
      if (lItem.Visible and lItem.Enabled) <> aOffered then
        Result := Result + ' ' + lItem.Name;
    Result := Result.Trim;
  end;

  function Show(const aRow: TxeViewMenuRow): IwbMainRecord;
  begin
    var lRecords: TDynMainRecords := nil;
    for var lKey in aRow.Records do
      lRecords := lRecords + [ViewRec(lModule, lKey)];
    Result := lRecords[0];
    FrontNav.vstNav.ClearSelection;
    for var i := High(lRecords) downto Low(lRecords) do begin
      var lNode := FrontNav.FindNodeForElement(lRecords[i]);
      if not Assigned(lNode) then
        raise Exception.Create('no nav node for ' + lRecords[i].Name);
      FrontNav.vstNav.FullyVisible[lNode] := True;
      FrontNav.vstNav.FocusedNode := lNode;
      FrontNav.vstNav.Selected[lNode] := True;
    end;
    DoSetActiveRecord(IwbMainRecord(nil));
    if Length(lRecords) = 1 then
      DoSetActiveRecord(Result, True)
    else
      DoSetActiveRecord(lRecords);
    TestPickPump;
    var lElement := Result.ElementByPath[aRow.Path];
    if not Assigned(lElement) then
      raise Exception.Create('no ' + aRow.Path + ' in ' + Result.Name);
    var lColumn := -1;
    for var c := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Result.Equals(FrontView.ActiveRecords[c].Element) then
        lColumn := c;
    if lColumn < 0 then
      raise Exception.Create('no View column for ' + Result.Name);
    var lRow: PVirtualNode := nil;
    for var lNode in FrontView.vstView.Nodes(False) do begin
      var lCells := FrontView.ViewCells(lNode);
      if Assigned(lCells) and Assigned(lCells[lColumn].Element) and (lCells[lColumn].Element.ElementID = lElement.ElementID) then begin
        lRow := lNode;
        Break;
      end;
    end;
    if not Assigned(lRow) then
      raise Exception.Create('no View row for ' + lElement.Path);
    FrontView.vstView.FullyVisible[lRow] := True;
    FrontView.vstView.ScrollIntoView(lRow, False);
    FrontView.vstViewFocusedNode := lRow;
    FrontView.vstView.FocusedColumn := Succ(lColumn);
  end;

  function NavLine(const aRecord: IwbMainRecord; out aFresh: Boolean): string;
  begin
    aFresh := False;
    var lNode := FrontNav.vstNav.GetFirstInitialized;
    while Assigned(lNode) and (lNode <> TestHost.TestCheckMenusViewNode) do
      lNode := FrontNav.vstNav.GetNextInitialized(lNode);
    if not Assigned(lNode) then
      Exit('nav node gone');
    var lData := PNavNodeData(FrontNav.vstNav.GetNodeData(lNode));
    if not Assigned(lData) or not aRecord.Equals(lData.Element) then
      Exit('nav node holds another element');
    var lChecked := (FrontNav.vstNavLastCheckedForChanges = wbGlobalModifedGeneration) and (wbGlobalModifedGeneration <> TestHost.TestCheckMenusViewGlobal);
    aFresh := (lData.ElementGen = aRecord.ElementGeneration) and (aRecord.ElementGeneration <> TestHost.TestCheckMenusViewGen) and lChecked;
    Result := Format('nav record generation %d -> %d, node %d, global %d -> %d, checked by NavUpdate %s',
      [TestHost.TestCheckMenusViewGen, aRecord.ElementGeneration, lData.ElementGen, TestHost.TestCheckMenusViewGlobal, wbGlobalModifedGeneration,
       BoolToStr(lChecked, True)]);
  end;

  procedure WriteModule;
  begin
    if not xeContext.Settings.EditAllowed then begin
      TestHost.TestCheckMenusLines.Add('viewwritten' + #9 + 'none' + #9 + 'edits are not allowed');
      Exit;
    end;
    var lStream := TMemoryStream.Create;
    try
      lModule.WriteToStream(lStream, rmNo);
      lStream.SaveToFile(xeTestSwitches.CheckMenusFile + '.esp');
      TestHost.TestCheckMenusLines.Add('viewwritten' + #9 + xeTestSwitches.CheckMenusFile + '.esp' + #9 + IntToStr(lStream.Size));
    finally
      lStream.Free;
    end;
  end;

begin
  Result := False;
  lModule := nil;
  for var lFile in Files do
    if SameText(lFile.FileName, xeTestSwitches.CheckMenusModule) then
      lModule := lFile;
  if not Assigned(lModule) then
    raise Exception.Create('no module ' + xeTestSwitches.CheckMenusModule);

  if TestHost.TestCheckMenusViewRow = 0 then begin
    lModule.BuildRef;
    TestHost.TestCheckMenusLines.Add('viewmode' + #9 + 'edit allowed ' + BoolToStr(xeContext.Settings.EditAllowed, True) + #9 +
      'tool mode ' + GetEnumName(TypeInfo(TwbToolMode), Ord(xeToolMode)));
    TestHost.TestCheckMenusViewRow := 1;
    Exit;
  end;

  lRows := [
    Row('Remove: a full name', ['MISC:xedit_vm_misc'], 'FNAM - Name', mniViewRemove, [mniViewRemove, mniViewEdit], [mniViewClear, mniViewSetToDefault]),
    Row('Remove: a script link, and its reverse edge', ['MISC:xedit_vm_misc'], 'SCRI - Script', mniViewRemove, [mniViewRemove], [mniViewClear]),
    Row('not removable: a global''s type', ['GLOB:xedit_vm_glob'], 'FNAM - Variable Type', nil, [mniViewEdit], [mniViewRemove, mniViewClear]),
    Row('not removable: a global''s value', ['GLOB:xedit_vm_glob'], 'FLTV - Value', nil, [mniViewEdit], [mniViewRemove, mniViewClear]),
    Row('not removable: a leveled entry''s level', ['LEVI:xedit_vm_levi'], 'Leveled Item Entries\[0]\INTV - Player Level', nil, [mniViewEdit],
      [mniViewRemove, mniViewClear]),
    Row('Add: a leveled entry, with its level', ['LEVI:xedit_vm_levi'], 'Leveled Item Entries', mniViewAdd, [mniViewAdd, mniViewRemove], [mniViewClear]),
    Row('Add refused: a faction''s ranks at ten', ['FACT:xedit_vm_fact'], 'Ranks', nil, [mniViewRemove], [mniViewAdd, mniViewClear]),
    Row('Add offered: a faction''s ranks at nine', ['FACT:xedit_vm_fact9'], 'Ranks', nil, [mniViewAdd, mniViewRemove], [mniViewClear]),
    Row('Move Down: the first inventory item', ['CONT:xedit_vm_cont'], 'Inventory\[0]', mniViewMoveDown, [mniViewMoveDown, mniViewRemove],
      [mniViewMoveUp, mniViewClear]),
    Row('Next Member: a package', ['NPC_:xedit_vm_npc'], 'Packages\[0]', mniViewNextMember, [mniViewNextMember, mniViewPreviousMember], [mniViewClear]),
    Row('Previous Member: the package back', ['NPC_:xedit_vm_npc'], 'Packages\[0]', mniViewPreviousMember, [mniViewNextMember, mniViewPreviousMember],
      [mniViewClear]),
    Row('Set to Default: weather chances', ['REGN:xedit_vm_regn'], 'WEAT - Weather Chances', mniViewSetToDefault, [mniViewSetToDefault],
      [mniViewClear]),
    Row('Edit: a value through the dialog', ['MISC:xedit_vm_misc2'], 'MCDT - Data\Value', mniViewEdit, [mniViewEdit], [mniViewRemove, mniViewClear]),
    Row('Remove from Selected: two compared records', ['MISC:xedit_vm_misc2', 'MISC:xedit_vm_misc3'], 'ITEX - Icon Filename',
      mniViewRemoveFromSelected, [mniViewRemoveFromSelected, mniViewRemove], [mniViewClear]),
    Row('the NAME picker in place: a leveled item', ['LEVI:xedit_vm_levi2'], 'Leveled Item Entries\[0]\INAM - Item', nil, [mniViewEdit],
      [mniViewRemove, mniViewClear]),
    Row('Edit: flags through the dialog keep the bits past the named ones', ['BODY:xedit_vm_bodyflags'], 'BYDT - Data\Flags', mniViewEdit,
      [mniViewEdit], [mniViewRemove, mniViewClear]),
    Row('Edit: flags through the dialog, a value shorter than the list', ['BODY:xedit_vm_bodyflags1'], 'BYDT - Data\Flags', mniViewEdit,
      [mniViewEdit], [mniViewRemove, mniViewClear])
  ];

  lRows[0].Snap := function: string
  begin
    Result := ViewText(ViewAt(lModule, 'MISC:xedit_vm_misc', 'FNAM - Name'));
  end;
  lRows[0].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> 'vm xedit_vm_misc') or (aAfter <> '<absent>') then
      Result := 'the name was not removed';
  end;

  lRows[1].Target := function: IwbMainRecord
  begin
    Result := nil;
    var lScript := ViewAt(lModule, 'MISC:xedit_vm_misc', 'SCRI - Script');
    if Assigned(lScript) then
      Supports(lScript.LinksTo, IwbMainRecord, Result);
  end;
  lRows[1].Snap := function: string
  begin
    Result := ViewLink(ViewAt(lModule, 'MISC:xedit_vm_misc', 'SCRI - Script')) + ' | referenced by it ' +
      BoolToStr(ViewRefersTo(TestHost.TestCheckMenusViewTarget, ViewRec(lModule, 'MISC:xedit_vm_misc')), True);
  end;
  lRows[1].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if not Assigned(TestHost.TestCheckMenusViewTarget) then
      Exit('no script was linked before');
    if (aBefore <> 'SCPT:' + TestHost.TestCheckMenusViewTarget.EditorID + ' | referenced by it True') or
       (aAfter <> '<absent> | referenced by it False') then
      Result := 'the link or its reverse edge did not go';
  end;

  lRows[5].Snap := function: string
  begin
    var lList := ViewAt(lModule, 'LEVI:xedit_vm_levi', 'Leveled Item Entries');
    Result := 'entries ' + ViewEntries(lList, '') + ' | count ' + ViewText(ViewAt(lModule, 'LEVI:xedit_vm_levi', 'INDX - Entry Count')) +
      ' | levels ' + ViewEntries(lList, 'INTV - Player Level');
  end;
  lRows[5].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> 'entries 2 | count 1 | levels 3') or (aAfter <> 'entries 2,2 | count 2 | levels 0,3') then
      Result := 'the new entry or its count is not as the loader reads it';
  end;

  lRows[8].Snap := function: string
  begin
    Result := ViewEntries(ViewAt(lModule, 'CONT:xedit_vm_cont', 'Inventory'), 'Item');
  end;
  lRows[8].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> 'xedit_vm_old,xedit_vm_target') or (aAfter <> 'xedit_vm_target,xedit_vm_old') then
      Result := 'the items did not change places';
  end;

  lRows[9].Snap := function: string
  begin
    Result := string.Join(',', ViewNames(ViewAt(lModule, 'NPC_:xedit_vm_npc', 'Packages')));
  end;
  lRows[9].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    var lBefore := aBefore.Split([',']);
    var lAfter := aAfter.Split([',']);
    if (Length(lBefore) < 2) or not lBefore[0].StartsWith('AI_W - Wander ') or (Length(lAfter) <> Length(lBefore)) or
       not lAfter[0].StartsWith('AI_T - Travel ') or
       (string.Join(',', Copy(lAfter, 1, MaxInt)) <> string.Join(',', Copy(lBefore, 1, MaxInt))) then
      Result := 'not the first package alone went to the next member';
  end;
  lRows[10].Snap := lRows[9].Snap;
  lRows[10].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    var lBefore := aBefore.Split([',']);
    var lAfter := aAfter.Split([',']);
    if (Length(lBefore) < 2) or not lBefore[0].StartsWith('AI_T - Travel ') or (Length(lAfter) <> Length(lBefore)) or
       not lAfter[0].StartsWith('AI_W - Wander ') or
       (string.Join(',', Copy(lAfter, 1, MaxInt)) <> string.Join(',', Copy(lBefore, 1, MaxInt))) then
      Result := 'not the first package alone went back';
  end;

  lRows[11].Snap := function: string
  begin
    Result := '<absent>';
    var lWeather: IwbContainerElementRef;
    if Supports(ViewAt(lModule, 'REGN:xedit_vm_regn', 'WEAT - Weather Chances'), IwbContainerElementRef, lWeather) then begin
      Result := '';
      for var i := 0 to Pred(lWeather.ElementCount) do
        Result := Result + ' ' + lWeather.Elements[i].EditValue;
      Result := Result.Trim;
    end;
  end;
  lRows[11].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    var lTwin := ViewAt(lModule, 'REGN:xedit_vm_regn_twin', 'WEAT - Weather Chances');
    var lWeather: IwbContainerElementRef;
    if not Supports(lTwin, IwbContainerElementRef, lWeather) then
      Exit('no twin weather chances');
    var lBefore := '';
    for var i := 0 to Pred(lWeather.ElementCount) do
      lBefore := lBefore + ' ' + lWeather.Elements[i].EditValue;
    lTwin.SetToDefault;
    var lDefault := '';
    if Supports(ViewAt(lModule, 'REGN:xedit_vm_regn_twin', 'WEAT - Weather Chances'), IwbContainerElementRef, lWeather) then
      for var i := 0 to Pred(lWeather.ElementCount) do
        lDefault := lDefault + ' ' + lWeather.Elements[i].EditValue;
    if (lBefore.Trim <> aBefore) or (aAfter = aBefore) or (aAfter <> lDefault.Trim) then
      Result := 'not the engine''s default: the twin went from "' + lBefore.Trim + '" to "' + lDefault.Trim + '"';
  end;

  lRows[12].Typed := '77';
  lRows[12].Snap := function: string
  begin
    Result := ViewText(ViewAt(lModule, 'MISC:xedit_vm_misc2', 'MCDT - Data\Value'));
  end;
  lRows[12].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> '5') or (aAfter <> '77') or (TestHost.TestCheckMenusSeen <> ' TInputQueryForm') then
      Result := 'the typed value did not arrive through the dialog';
  end;

  lRows[13].Snap := function: string
  begin
    Result := ViewText(ViewAt(lModule, 'MISC:xedit_vm_misc2', 'ITEX - Icon Filename')) + ' | ' +
      ViewText(ViewAt(lModule, 'MISC:xedit_vm_misc3', 'ITEX - Icon Filename'));
  end;
  lRows[13].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> 'a.tga | b.tga') or (aAfter <> '<absent> | <absent>') then
      Result := 'the icon was not removed from both';
  end;

  lRows[14].Act := procedure
  begin
    var lLink := TestPickOpen(ViewAt(lModule, 'LEVI:xedit_vm_levi2', 'Leveled Item Entries\[0]\INAM - Item'));
    if lLink is TStringEditLink then
      TStringEditLink(lLink).Edit.SelectAll
    else begin
      var lControl := TPickLinkCracker(lLink).EditControl;
{$IFNDEF LiteVersion}
      if lControl is TcxComboBox then
        TcxComboBox(lControl).SelectAll;
{$ENDIF}
      if lControl is Vcl.StdCtrls.TComboBox then
        Vcl.StdCtrls.TComboBox(lControl).SelectAll;
    end;
    TestPickChars('xedit_vm_target');
    TestPickKey(VK_RETURN);
    if FrontView.vstView.IsEditing then
      TestPickKey(VK_RETURN);
    TestHost.TestCheckMenusPickLink := nil;
    TestHost.TestCheckMenusPickEditor := 0;
  end;
  lRows[14].Snap := function: string
  begin
    var lLevi := ViewRec(lModule, 'LEVI:xedit_vm_levi2');
    Result := ViewLink(ViewAt(lModule, 'LEVI:xedit_vm_levi2', 'Leveled Item Entries\[0]\INAM - Item')) +
      ' | the old item referenced by it ' + BoolToStr(ViewRefersTo(ViewRec(lModule, 'MISC:xedit_vm_old'), lLevi), True) +
      ' | the new ' + BoolToStr(ViewRefersTo(ViewRec(lModule, 'MISC:xedit_vm_target'), lLevi), True);
  end;
  lRows[14].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> 'MISC:xedit_vm_old | the old item referenced by it True | the new False') or
       (aAfter <> 'MISC:xedit_vm_target | the old item referenced by it False | the new True') then
      Result := 'the picked item, its link or its reverse edges are not as picked';
  end;

  lRows[15].Ticks := '01';
  lRows[15].Snap := function: string
  begin
    Result := IntToHex(Cardinal(ViewAt(lModule, 'BODY:xedit_vm_bodyflags', 'BYDT - Data\Flags').NativeValue), 2);
  end;
  lRows[15].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> '25') or (aAfter <> '26') or (TestHost.TestCheckMenusSeen <> ' TfrmFileSelect') then
      Result := 'the two boxes did not land on bits 0 and 1 with bits 2 and 5 kept';
  end;

  lRows[16].Ticks := '01';
  lRows[16].Snap := function: string
  begin
    Result := IntToHex(Cardinal(ViewAt(lModule, 'BODY:xedit_vm_bodyflags1', 'BYDT - Data\Flags').NativeValue), 2);
  end;
  lRows[16].Check := function(aBefore, aAfter: string): string
  begin
    Result := '';
    if (aBefore <> '01') or (aAfter <> '02') or (TestHost.TestCheckMenusSeen <> ' TfrmFileSelect') then
      Result := 'the two boxes did not land on bits 0 and 1';
  end;

  var lIndex := TestHost.TestCheckMenusViewRow;
  if lIndex > Length(lRows) then begin
    WriteModule;
    Exit(True);
  end;
  var lRow := lRows[Pred(lIndex)];

  if not TestHost.TestCheckMenusViewActed then begin
    TestHost.TestCheckMenusLines.Add('viewstep' + #9 + lRow.Name);
    TestHost.TestCheckMenusLines.SaveToFile(xeTestSwitches.CheckMenusFile + '.progress', TEncoding.UTF8);
    var lRecord := Show(lRow);
    pmuViewPopup(nil);
    TestHost.TestCheckMenusViewOffers := Offers;
    var lNote := '';
    var lUnlike := Unlike(lRow.Must, True);
    if lUnlike <> '' then
      lNote := 'not offered: ' + lUnlike;
    lUnlike := Unlike(lRow.MustNot, False);
    if lUnlike <> '' then
      lNote := (lNote + ' offered: ' + lUnlike).Trim;
    TestHost.TestCheckMenusViewTarget := nil;
    if Assigned(lRow.Target) then
      TestHost.TestCheckMenusViewTarget := lRow.Target();
    TestHost.TestCheckMenusViewBefore := '';
    if Assigned(lRow.Snap) then
      TestHost.TestCheckMenusViewBefore := lRow.Snap();
    TestHost.TestCheckMenusViewGen := lRecord.ElementGeneration;
    TestHost.TestCheckMenusViewGlobal := wbGlobalModifedGeneration;
    TestHost.TestCheckMenusViewNode := FrontNav.FindNodeForElement(lRecord);
    TestHost.TestCheckMenusViewKey := lRecord.LoadOrderFormID.ToString + ' ' + lRecord.EditorID;
    TestHost.TestCheckMenusSeen := '';
    TestHost.TestCheckMenusTyped := lRow.Typed;
    TestHost.TestCheckMenusTicks := lRow.Ticks;
    var lActed := False;
    TestHost.TestCheckMenusAnswer.Enabled := True;
    try
      try
        if Assigned(lRow.Act) then begin
          lRow.Act();
          lActed := True;
        end else if Assigned(lRow.Item) and lRow.Item.Visible and lRow.Item.Enabled then begin
          if lRow.Item.Count > 0 then
            lRow.Item.Items[0].Click
          else
            lRow.Item.Click;
          lActed := True;
        end;
      except
        on E: Exception do
          lNote := (lNote + ' ' + E.ClassName + ': ' + E.Message).Trim;
      end;
    finally
      TestHost.TestCheckMenusAnswer.Enabled := False;
      TestHost.TestCheckMenusTyped := '';
      TestHost.TestCheckMenusTicks := '';
    end;
    if FrontView.vstView.IsEditing then begin
      FrontView.vstView.CancelEditNode;
      lNote := (lNote + ' the editor stayed open').Trim;
    end;
    TestHost.TestCheckMenusViewNote := lNote;
    if lActed then begin
      TestHost.TestCheckMenusViewActed := True;
      TestHost.TestCheckMenusViewSince := GetTickCount64;
      Exit;
    end;
    var lClicks := Assigned(lRow.Item) or Assigned(lRow.Act);
    var lUnchanged := True;
    if Assigned(lRow.Snap) then
      lUnchanged := lRow.Snap() = TestHost.TestCheckMenusViewBefore;
    TestHost.TestCheckMenusLines.Add('view' + #9 + lRow.Name + #9 + BoolToStr((lNote = '') and not lClicks, True) + #9 +
      'offers ' + TestHost.TestCheckMenusViewOffers + #9 + 'acted False' + #9 + 'unchanged ' + BoolToStr(lUnchanged, True) + #9 + lNote);
    Inc(TestHost.TestCheckMenusViewRow);
    Exit;
  end;

  if (FrontNav.vstNavLastCheckedForChanges <> wbGlobalModifedGeneration) and (GetTickCount64 - TestHost.TestCheckMenusViewSince < 10000) then
    Exit;
  TestHost.TestCheckMenusViewActed := False;
  var lRecord := ViewRec(lModule, lRow.Records[0]);
  var lFresh := False;
  var lNav := NavLine(lRecord, lFresh);
  var lAfter := '';
  if Assigned(lRow.Snap) then
    lAfter := lRow.Snap();
  var lReason := '';
  if Assigned(lRow.Check) then
    lReason := lRow.Check(TestHost.TestCheckMenusViewBefore, lAfter);
  var lKey := lRecord.LoadOrderFormID.ToString + ' ' + lRecord.EditorID;
  var lNote := TestHost.TestCheckMenusViewNote;
  if lReason <> '' then
    lNote := (lNote + ' ' + lReason).Trim;
  if lKey <> TestHost.TestCheckMenusViewKey then
    lNote := (lNote + ' the key moved from ' + TestHost.TestCheckMenusViewKey + ' to ' + lKey).Trim;
  if (lRow.Typed = '') and (lRow.Ticks = '') and (TestHost.TestCheckMenusSeen <> '') then
    lNote := (lNote + ' a dialog:' + TestHost.TestCheckMenusSeen).Trim;
  if not lFresh then
    lNote := (lNote + ' the nav tree was not refreshed').Trim;
  TestHost.TestCheckMenusLines.Add('view' + #9 + lRow.Name + #9 + BoolToStr(lNote = '', True) + #9 + 'offers ' + TestHost.TestCheckMenusViewOffers + #9 +
    'acted True' + #9 + 'before "' + TestHost.TestCheckMenusViewBefore + '"' + #9 + 'after "' + lAfter + '"' + #9 + lNav + #9 + lNote);
  TestHost.TestCheckMenusViewTarget := nil;
  Inc(TestHost.TestCheckMenusViewRow);
end;

procedure TxeTestFormHelper.DoTestFormIDSearch;
var
  lKey : Word;
begin
  xeContext.Settings.DontSave := True;
  TestHost.TestFormIDSearchTarget := nil;
  try
    var lModule: IwbFile := nil;
    for var lFile in Files do
      if SameText(lFile.FileName, xeTestSwitches.FormIDSearchModule) and not (fsIsCompareLoad in lFile.FileStates) then
        lModule := lFile;
    if not Assigned(lModule) then
      raise Exception.Create('no module ' + xeTestSwitches.FormIDSearchModule);
    for var j := 0 to Pred(lModule.RecordCount) do begin
      var lRecord := lModule.Records[j];
      if (lRecord.Signature <> 'TES4') and lRecord.MasterOrSelf.Equals(lRecord) and not lRecord.IsInjected then begin
        TestHost.TestFormIDSearchTarget := lRecord;
        Break;
      end;
    end;
    if not Assigned(TestHost.TestFormIDSearchTarget) then
      raise Exception.Create('no record of its own in ' + lModule.FileName);
    DoSetActiveRecord(nil);
  except
    on E: Exception do begin
      TestHost.TestFormIDSearchTarget := nil;
      CheckResult := 2;
      TestFormIDSearchWrite('# FAILED: ' + E.ClassName + ': ' + E.Message);
      Exit;
    end;
  end;
  var lTarget := TestHost.TestFormIDSearchTarget;
  FrontNav.edFormIDSearch.Text := lTarget.LoadOrderFormID.ToString;
  lKey := VK_RETURN;
  try
    FrontNav.edFormIDSearchKeyDown(FrontNav.edFormIDSearch, lKey, []);
  except
    on E: Exception do begin
      TestHost.TestFormIDSearchTarget := nil;
      CheckResult := 1;
      TestFormIDSearchWrite(
        'target' + #9 + lTarget.Name + #9 + lTarget._File.FileName + #9 + lTarget.LoadOrderFormID.ToString + #13#10 +
        'search' + #9 + 'raised ' + E.ClassName + ': ' + E.Message);
      Exit;
    end;
  end;
  if FrontNav.edFormIDSearch.Color = wbLighter(clLime, 0.85) then
    TestHost.TestFormIDSearchResult := 'found, with a node'
  else if FrontNav.edFormIDSearch.Color = wbLighter(clYellow, 0.85) then
    TestHost.TestFormIDSearchResult := 'found, without a node'
  else if FrontNav.edFormIDSearch.Color = wbLighter(clRed, 0.85) then
    TestHost.TestFormIDSearchResult := 'not found'
  else
    TestHost.TestFormIDSearchResult := 'no result';
  TestHost.TestFormIDSearchStart := GetTickCount64;
  TestHost.TestFormIDSearchTimer := TTimer.Create(Self);
  TestHost.TestFormIDSearchTimer.Interval := 250;
  TestHost.TestFormIDSearchTimer.OnTimer := TestFormIDSearchRunTimer;
  TestHost.TestFormIDSearchTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestFormIDSearchRunTimer(Sender: TObject);
begin
  if not Assigned(FrontView.ActiveRecord) and (GetTickCount64 < TestHost.TestFormIDSearchStart + 20000) then
    Exit;
  TestHost.TestFormIDSearchTimer.Enabled := False;
  var lTarget := TestHost.TestFormIDSearchTarget;
  TestHost.TestFormIDSearchTarget := nil;
  var lActive := 'none';
  if Assigned(FrontView.ActiveRecord) then
    lActive := FrontView.ActiveRecord.Name + #9 + FrontView.ActiveRecord._File.FileName + #9 + FrontView.ActiveRecord.LoadOrderFormID.ToString;
  if Assigned(FrontView.ActiveRecord) and FrontView.ActiveRecord.Equals(lTarget) then
    CheckResult := 0
  else
    CheckResult := 1;
  TestFormIDSearchWrite(
    'target' + #9 + lTarget.Name + #9 + lTarget._File.FileName + #9 + lTarget.LoadOrderFormID.ToString + #13#10 +
    'search' + #9 + TestHost.TestFormIDSearchResult + #13#10 +
    'active' + #9 + lActive);
end;

procedure TxeTestFormHelper.TestFormIDSearchWrite(const aBody: string);
var
  lLines : TStringList;
  lTmp   : string;
begin
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit FormID search probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# module = ' + xeTestSwitches.FormIDSearchModule);
    lLines.Add('# Columns, tab separated: what / record / file / load order FormID');
    for var lFile in Files do
      lLines.Add('file' + #9 + lFile.FileName + #9 + IntToStr(lFile.LoadOrder) + #9 + TestFileIDText(lFile));
    lLines.Add(aBody);
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.FormIDSearchFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.FormIDSearchFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.DoTestSplitTreeLOD;
var
  lLines  : TStringList;
  lStage  : string;
  lTmp    : string;
begin
  xeContext.Settings.DontSave := True;
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit split-tree-LOD probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# world = ' + xeTestSwitches.SplitTreeLODWorld + ', light modules created = ' +
      IntToStr(xeTestSwitches.SplitTreeLODLight) + ', output = ' + xeContext.Settings.OutputPath);
    CheckResult := 2;
    lStage := 'setup';
    try
      for var i := 1 to xeTestSwitches.SplitTreeLODLight do
        if not Assigned(AddNewFileName(Format('xeLodProbe%.4d.esp', [i]), True, False)) then
          raise Exception.Create('no light module ' + IntToStr(i) + ' was created');
      var lMax := -1;
      for var lFile in Files do
        if lFile.LoadOrder > lMax then
          lMax := lFile.LoadOrder;
      lLines.Add('files' + #9 + IntToStr(Length(Files)) + #9 + 'highest load order ' + IntToStr(lMax));
      var lWorld := Files[0].RecordByFormID[TwbFormID.FromStr(xeTestSwitches.SplitTreeLODWorld), True, True];
      if not Assigned(lWorld) or (lWorld.Signature <> 'WRLD') then
        raise Exception.Create('no worldspace ' + xeTestSwitches.SplitTreeLODWorld + ' in ' + Files[0].FileName);
      lLines.Add('world' + #9 + lWorld.Name);
      var lFolder := xeContext.Settings.OutputPath + 'Textures\Terrain\LODGen\';
      if TDirectory.Exists(lFolder) and (Length(TDirectory.GetFiles(lFolder, '*', TSearchOption.soAllDirectories)) > 0) then
        raise Exception.Create('the output folder already holds files: ' + lFolder);
      lStage := 'split';
      wbSplitTreeLOD(lWorld, Files);
      var lWritten := 0;
      if TDirectory.Exists(lFolder) then
        lWritten := Length(TDirectory.GetFiles(lFolder, '*.dds', TSearchOption.soAllDirectories));
      lLines.Add('written' + #9 + IntToStr(lWritten) + ' billboard textures');
      if lWritten > 0 then
        CheckResult := 0
      else
        CheckResult := 1;
    except
      on E: Exception do begin
        if lStage = 'split' then
          CheckResult := 1;
        AddMessage('[Test Split Tree LOD] FAILED in ' + lStage + ': ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED in ' + lStage + ': ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.SplitTreeLODFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.SplitTreeLODFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.DoTestDropMaster;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  TestHost.TestDropMasterTimer := TTimer.Create(Self);
  TestHost.TestDropMasterTimer.Interval := 500;
  TestHost.TestDropMasterTimer.OnTimer := TestDropMasterRunTimer;
  TestHost.TestDropMasterTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestDropMasterAnswerTimer(Sender: TObject);

  procedure Detach;
  begin
    if not Assigned(TestHost.TestDropMasterDetach) then
      Exit;
    TestHost.TestDropMasterDetach.Remove;
    TestHost.TestDropMasterDetach := nil;
    TestHost.TestDropMasterSeen := TestHost.TestDropMasterSeen + '(detached)';
  end;

begin
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      TestHost.TestDropMasterSeen := TestHost.TestDropMasterSeen + ' ' + Screen.CustomForms[i].ClassName;
      Detach;
      Screen.CustomForms[i].ModalResult := mrYes;
      Exit;
    end;
  var lWnd: HWND := 0;
  repeat
    lWnd := FindWindowEx(0, lWnd, '#32770', nil);
    if (lWnd <> 0) and IsWindowVisible(lWnd) and IsWindowEnabled(lWnd) and
       (GetWindowThreadProcessId(lWnd, nil) = MainThreadID) then begin
      TestHost.TestDropMasterSeen := TestHost.TestDropMasterSeen + ' #32770';
      Detach;
      SendMessage(lWnd, WM_USER + 102, IDYES, 0);
      Exit;
    end;
  until lWnd = 0;
end;

procedure TxeTestFormHelper.TestDropMasterRunTimer(Sender: TObject);

  function ElementText(const aElement: IwbElement): string;
  var
    lContainer : IwbContainerElementRef;
  begin
    if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
      Result := '';
      for var i := 0 to Pred(lContainer.ElementCount) do begin
        if i > 0 then
          Result := Result + ' | ';
        Result := Result + ElementText(lContainer.Elements[i]);
      end;
    end else
      Result := aElement.EditValue;
  end;

  function FindRecord(const aSpec: string): IwbMainRecord;
  begin
    Result := nil;
    var lAt := Pos('@', aSpec);
    if lAt < 2 then
      raise Exception.Create('not <FormID>@<module>: ' + aSpec);
    var lFormID := TwbFormID.FromStr(Copy(aSpec, 1, Pred(lAt)));
    var lModule := Copy(aSpec, Succ(lAt), MaxInt);
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, lModule) then
        Result := Files[i].RecordByFormID[lFormID, True, True];
    if not Assigned(Result) then
      raise Exception.Create('no record ' + aSpec);
  end;

  function MasterNames(const aFile: IwbFile): string;
  begin
    Result := '';
    for var i := 0 to Pred(aFile.MasterCount[True]) do
      Result := Result + ' ' + aFile.Masters[i, True].FileName;
    Result := Trim(Result);
  end;

  function RecordState(const aRecord: IwbMainRecord): string;
  begin
    Result := aRecord.Name + #9 + 'modified=' + BoolToStr(aRecord.Modified, True) + #9 +
      'internal=' + BoolToStr(esInternalModified in aRecord.ElementStates, True);
  end;

  function FirstElement(const aRecord: IwbMainRecord; const aName: string): IwbElement;
  var
    lContainer : IwbContainerElementRef;
  begin
    if not Supports(aRecord.ElementByName[aName], IwbContainerElementRef, lContainer) or (lContainer.ElementCount < 1) then
      raise Exception.Create('no element in ' + aName + ' of ' + aRecord.Name);
    Result := lContainer.Elements[0];
  end;

  procedure TagContainer(const aRecord: IwbMainRecord; const aName: string);
  var
    lElement : IwbElement;
  begin
    lElement := aRecord.ElementByName[aName];
    if not Assigned(lElement) then
      raise Exception.Create('no ' + aName + ' in ' + aRecord.Name);
    lElement.SetElementState(esTagged);
  end;

  function ContainerTagged(const aRecord: IwbMainRecord; const aName: string): Boolean;
  var
    lElement : IwbElement;
  begin
    lElement := aRecord.ElementByName[aName];
    Result := Assigned(lElement) and (esTagged in lElement.ElementStates);
  end;

  procedure AddMastersOnly(aLines: TStrings; const aTarget, aSource: IwbMainRecord; const aName: string; aHeld: Boolean);
  var
    lSourceElement : IwbElement;
    lHeld          : IwbElement;
  begin
    if aHeld then
      DoSetActiveRecord(aTarget)
    else
      DoSetActiveRecord(aSource);
    lSourceElement := FirstElement(aSource, aName);
    aLines.Add('source' + #9 + aSource.Name + #9 + ElementText(lSourceElement));
    TagContainer(aTarget, aName);
    if aHeld then
      lHeld := aTarget.ElementByName[aName];
    aLines.Add('masters' + #9 + 'added silently' + #9 + BoolToStr(AddRequiredMasters(lSourceElement, aTarget._File, False, True), True));
    aLines.Add('masters' + #9 + 'after' + #9 + MasterNames(aTarget._File));
    aLines.Add('target' + #9 + 'after' + #9 + RecordState(aTarget));
    aLines.Add('container' + #9 + 'kept' + #9 + BoolToStr(ContainerTagged(aTarget, aName), True));
    aLines.Add('container' + #9 + 'held' + #9 + BoolToStr(Assigned(lHeld), True));
  end;

var
  lLines     : TStringList;
  lSpec      : TArray<string>;
  lTarget    : IwbMainRecord;
  lSource    : IwbMainRecord;
  lColumn    : Integer;
  lNode      : PVirtualNode;
  lContainer : IwbContainerElementRef;
  lCaptured  : IwbElement;
  lSourceElement : IwbElement;
  lTmp       : string;
begin
  TestHost.TestDropMasterTimer.Enabled := False;
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit drop-adds-master probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# spec = ' + xeTestSwitches.DropMasterSpec);
    lLines.Add('# Columns, tab separated: what / detail / value');
    CheckResult := 2;
    try
      lSpec := xeTestSwitches.DropMasterSpec.Split([',']);
      if Length(lSpec) <> 4 then
        raise Exception.Create('the spec needs four parts');
      lTarget := FindRecord(lSpec[0]);
      lSource := FindRecord(lSpec[1]);
      var lFile := lTarget._File;
      lLines.Add('masters' + #9 + 'before' + #9 + MasterNames(lFile));
      if SameText(lSpec[3], 'modified') then
        lTarget.ElementEditValues['EDID'] := lTarget.EditorID + 'X';
      lLines.Add('target' + #9 + 'before' + #9 + RecordState(lTarget));

      if SameText(lSpec[3], 'mastersonly') or SameText(lSpec[3], 'unheld') then
        AddMastersOnly(lLines, lTarget, lSource, lSpec[2], SameText(lSpec[3], 'mastersonly'))
      else begin
        DoSetActiveRecord(lTarget);
        FrontView.vstView.FullExpand;
        lColumn := -1;
        for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
          if Assigned(FrontView.ActiveRecords[i].Element) and FrontView.ActiveRecords[i].Element.Equals(lTarget) then
            lColumn := i;
        if lColumn < 0 then
          raise Exception.Create('the target is not a column of the View tab');

        if not Supports(lTarget.ElementByName[lSpec[2]], IwbContainerElementRef, lContainer) then
          raise Exception.Create('no container ' + lSpec[2] + ' in the target');
        lSourceElement := FirstElement(lSource, lSpec[2]);
        var lTargetNode: PVirtualNode := nil;
        for lNode in FrontView.vstView.Nodes(False) do begin
          var lDatas := FrontView.ViewCells(lNode);
          if Assigned(lDatas) and Assigned(lDatas[lColumn].Element) and lDatas[lColumn].Element.Equals(lContainer) then begin
            lTargetNode := lNode;
            Break;
          end;
        end;
        if not Assigned(lTargetNode) then
          raise Exception.Create('no View tab row for ' + lContainer.Path);
        lLines.Add('drop target' + #9 + IntToStr(lColumn) + #9 + lContainer.Path);
        lLines.Add('source' + #9 + lSource.Name + #9 + ElementText(lSourceElement));
        lLines.Add('before' + #9 + IntToStr(lContainer.ElementCount) + #9 + ElementText(lContainer));
        lCaptured := lContainer;
        lContainer := nil;

        if SameText(lSpec[3], 'detach') then
          TestHost.TestDropMasterDetach := lCaptured;
        TestHost.TestDropMasterSeen := '';
        TestHost.TestDropMasterAnswer := TTimer.Create(Self);
        try
          TestHost.TestDropMasterAnswer.Interval := 100;
          TestHost.TestDropMasterAnswer.OnTimer := TestDropMasterAnswerTimer;
          TestHost.TestDropMasterAnswer.Enabled := True;
          try
            lLines.Add('drop' + #9 + 'performed' + #9 + BoolToStr(FrontView.PerformDrop(FrontView.vstView, lTargetNode, Succ(lColumn), lSourceElement), True));
          except
            on E: Exception do
              lLines.Add('drop' + #9 + 'raised' + #9 + E.ClassName + ': ' + E.Message);
          end;
        finally
          FreeAndNil(TestHost.TestDropMasterAnswer);
          TestHost.TestDropMasterDetach := nil;
        end;
        lLines.Add('dialogs' + #9 + '-' + #9 + Trim(TestHost.TestDropMasterSeen));
        lLines.Add('masters' + #9 + 'after' + #9 + MasterNames(lFile));
        lLines.Add('target' + #9 + 'after' + #9 + RecordState(lTarget));

        var lInRecord := False;
        var lParent := lCaptured.Container;
        while Assigned(lParent) and not lInRecord do begin
          lInRecord := (lParent as TObject) = (lTarget as TObject);
          lParent := lParent.Container;
        end;
        lLines.Add('captured' + #9 + 'in target' + #9 + BoolToStr(lInRecord, True));
        if Supports(lTarget.ElementByName[lSpec[2]], IwbContainerElementRef, lContainer) then begin
          lLines.Add('current' + #9 + 'is captured' + #9 + BoolToStr((lContainer as TObject) = (lCaptured as TObject), True));
          lLines.Add('after' + #9 + IntToStr(lContainer.ElementCount) + #9 + ElementText(lContainer));
          var lFound := False;
          var lWanted := ElementText(lSourceElement);
          for var i := 0 to Pred(lContainer.ElementCount) do
            if ElementText(lContainer.Elements[i]) = lWanted then
              lFound := True;
          lLines.Add('copy' + #9 + 'in target' + #9 + BoolToStr(lFound, True));
        end else
          lLines.Add('copy' + #9 + 'in target' + #9 + 'False (no ' + lSpec[2] + ')');
      end;
      CheckResult := 0;
    except
      on E: Exception do begin
        AddMessage('[Test Drop Master] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.DropMasterFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.DropMasterFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.TestDeltaPatchStates(const aWhen: string);
var
  lRecord : IwbMainRecord;
begin
  for var i := Low(Files) to High(Files) do
    TestHost.TestDeltaPatchLines.Add('file' + #9 + aWhen + #9 + Files[i].FileName + #9 +
      'member=' + BoolToStr(FrontNav.ConflictView.Hidden.Contains(Files[i]), True) + #9 + 'hidden=' + BoolToStr(FrontNav.ConflictView.Hidden.IsHidden(Files[i]), True));
  if xeTestSwitches.DeltaPatchHideRecord = '' then
    Exit;
  lRecord := nil;
  if Assigned(TestHost.TestDeltaPatchMasterFile) then
    lRecord := TestHost.TestDeltaPatchMasterFile.RecordByFormID[TwbFormID.FromStr(xeTestSwitches.DeltaPatchHideRecord), True, True];
  if Assigned(lRecord) then
    TestHost.TestDeltaPatchLines.Add('record' + #9 + aWhen + #9 + lRecord.Name + #9 +
      'member=' + BoolToStr(FrontNav.ConflictView.Hidden.Contains(lRecord), True) + #9 + 'hidden=' + BoolToStr(FrontNav.ConflictView.Hidden.IsHidden(lRecord), True));
end;

procedure TxeTestFormHelper.TestDeltaPatchMenus;

  procedure Walk(aItem: TMenuItem; const aRole, aPath: string);
  begin
    for var i := 0 to Pred(aItem.Count) do begin
      var lItem := aItem.Items[i];
      if lItem.IsLine or not lItem.Visible then
        Continue;
      var lName := lItem.Name;
      if lName = '' then
        lName := '"' + StripHotkey(lItem.Caption) + '"';
      TestHost.TestDeltaPatchLines.Add('menu' + #9 + aRole + #9 + aPath + lName + #9 + 'enabled=' + BoolToStr(lItem.Enabled, True));
      if lItem.Count > 0 then
        Walk(lItem, aRole, aPath + lName + '\');
    end;
  end;

  procedure Menus(const aRole: string; const aFile: IwbFile);
  begin
    if not Assigned(aFile) then begin
      TestHost.TestDeltaPatchLines.Add('menufile' + #9 + aRole + #9 + '(none)');
      Exit;
    end;
    var lNode := FrontNav.FindNodeForElement(aFile);
    if not Assigned(lNode) then begin
      TestHost.TestDeltaPatchLines.Add('menufile' + #9 + aRole + #9 + aFile.FileName + #9 + '(no nav node)');
      Exit;
    end;
    FrontNav.vstNav.ClearSelection;
    FrontNav.vstNav.FullyVisible[lNode] := True;
    FrontNav.vstNav.FocusedNode := lNode;
    FrontNav.vstNav.Selected[lNode] := True;
    pmuNavPopup(nil);
    TestHost.TestDeltaPatchLines.Add('menufile' + #9 + aRole + #9 + aFile.FileName);
    Walk(pmuNav.Items, aRole, '');
  end;

begin
  var lModule: IwbFile := nil;
  var lCopy: IwbFile := nil;
  var lPatch: IwbFile := nil;
  for var i := Low(Files) to High(Files) do
    if fsIsDeltaPatch in Files[i].FileStates then
      lPatch := Files[i]
    else if fsIsCompareLoad in Files[i].FileStates then
      lCopy := Files[i]
    else if SameText(Files[i].FileName, xeTestSwitches.DeltaPatchMaster) then
      lModule := Files[i];
  Menus('patch', lPatch);
  TestHost.TestDeltaPatchLines.Add('menufilter' + #9 + 'applied=' + BoolToStr(FrontNav.FilterApplied, True) + #9 + 'removing');
  mniNavFilterRemoveClick(Self);
  Menus('module', lModule);
  if xeTestSwitches.DeltaPatchCompareTo <> '' then
    Menus('copy', lCopy);
  Menus('patchunfiltered', lPatch);
  for var lInfo in xeContext.ModuleList.ModulesByLoadOrder(False) do begin
    var lLine := 'buildmodule' + #9 + lInfo.miName + #9 + 'valid=' + BoolToStr(mfValid in lInfo.miFlags, True) + #9 +
      'hasfile=' + BoolToStr(mfHasFile in lInfo.miFlags, True);
    if Assigned(lInfo.miFile) then
      lLine := lLine + #9 + 'file=' + lInfo._File.FileName + #9 + 'buildoffered=' + BoolToStr(lInfo._File.ReferenceBuildOffered, True);
    TestHost.TestDeltaPatchLines.Add(lLine);
  end;
end;

function TxeTestFormHelper.TestDeltaPatchRoleFile(const aRole: string): IwbFile;
begin
  Result := nil;
  for var i := Low(Files) to High(Files) do
    if SameText(aRole, 'patch') then begin
      if fsIsDeltaPatch in Files[i].FileStates then
        Exit(Files[i]);
    end else if SameText(aRole, 'copy') then begin
      if (fsIsCompareLoad in Files[i].FileStates) and (Files[i].FileStates * [fsIsDeltaPatch, fsIsHardcoded] = []) then
        Exit(Files[i]);
    end else if SameText(aRole, 'module') then begin
      if SameText(Files[i].FileName, xeTestSwitches.DeltaPatchMaster) then
        Exit(Files[i]);
    end else if SameText(Files[i].FileName, aRole) then
      Exit(Files[i]);
end;

procedure TxeTestFormHelper.TestDeltaPatchClickStart;
begin
  TestHost.TestDeltaPatchClicks := xeTestSwitches.DeltaPatchClicks.Split([';'], TStringSplitOptions.ExcludeEmpty);
  TestHost.TestDeltaPatchClickIndex := -1;
  TestHost.TestDeltaPatchClickIdle := 0;
  TestHost.TestDeltaPatchClicking := True;
  TestHost.TestDeltaPatchLines.Add('# clicks = ' + xeTestSwitches.DeltaPatchClicks);
  Application.OnException := TestDeltaPatchClickException;
  TestHost.TestDeltaPatchClickTimer := TTimer.Create(Self);
  TestHost.TestDeltaPatchClickTimer.Interval := 250;
  TestHost.TestDeltaPatchClickTimer.OnTimer := TestDeltaPatchClickRun;
  TestHost.TestDeltaPatchClickTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestDeltaPatchClickRun(Sender: TObject);
begin
  if TestHost.TestDeltaPatchClickBusy or not Assigned(TestHost.TestDeltaPatchLines) then
    Exit;
  if not xeContext.LoaderDone or (LoadersRunning > 0) or (LongActionDepth > 0) then begin
    TestHost.TestDeltaPatchClickIdle := 0;
    Exit;
  end;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and (fsModal in Screen.CustomForms[i].FormState) then begin
      TestHost.TestDeltaPatchClickIdle := 0;
      Exit;
    end;
  Inc(TestHost.TestDeltaPatchClickIdle);
  if TestHost.TestDeltaPatchClickIdle < 2 then
    Exit;
  TestHost.TestDeltaPatchClickIdle := 0;
  TestHost.TestDeltaPatchClickBusy := True;
  try
    try
      if TestHost.TestDeltaPatchClickIndex >= 0 then
        TestDeltaPatchClickOutcome;
      Inc(TestHost.TestDeltaPatchClickIndex);
      if TestHost.TestDeltaPatchClickIndex <= High(TestHost.TestDeltaPatchClicks) then begin
        TestDeltaPatchClickOne(TestHost.TestDeltaPatchClicks[TestHost.TestDeltaPatchClickIndex]);
        Exit;
      end;
      CheckResult := 0;
    except
      on E: Exception do
        TestHost.TestDeltaPatchLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
    end;
    TestHost.TestDeltaPatchClickTimer.Enabled := False;
    TestHost.TestDeltaPatchClickAnswer.Enabled := False;
    TestHost.TestDeltaPatchClicking := False;
    TestHost.TestDeltaPatchClickRecord := nil;
    TestDeltaPatchWrite;
  finally
    TestHost.TestDeltaPatchClickBusy := False;
  end;
end;

procedure TxeTestFormHelper.TestDeltaPatchClickOne(const aSpec: string);
begin
  var lIndex := IntToStr(TestHost.TestDeltaPatchClickIndex);
  TestHost.TestDeltaPatchClickFrom := mmoMessages.Lines.Count;
  TestHost.TestDeltaPatchClickRecord := nil;
  TestHost.TestDeltaPatchClickReply := '';
  TestHost.TestDeltaPatchClickWnd := 0;
  var lTarget := aSpec;
  var lItemName := '';
  var p := Pos(':', aSpec);
  if p > 0 then begin
    lTarget := Copy(aSpec, 1, Pred(p));
    lItemName := Copy(aSpec, Succ(p), MaxInt);
  end;
  p := Pos('=', lItemName);
  if p > 0 then begin
    TestHost.TestDeltaPatchClickReply := Copy(lItemName, Succ(p), MaxInt);
    lItemName := Copy(lItemName, 1, Pred(p));
  end;
  if SameText(lItemName, 'savelist') then begin
    TestHost.TestDeltaPatchLines.Add('click' + #9 + lIndex + #9 + aSpec + #9 + 'the save dialog');
    xeContext.Settings.DontSave := False;
    try
      TestHost.TestDeltaPatchLines.Add('saveresult' + #9 + lIndex + #9 + IntToStr(Ord(SaveChanged(False))));
    finally
      xeContext.Settings.DontSave := True;
    end;
    Exit;
  end;
  var lParts := lTarget.Split(['/']);
  var lFile := TestDeltaPatchRoleFile(lParts[0]);
  if not Assigned(lFile) then begin
    TestHost.TestDeltaPatchLines.Add('click' + #9 + lIndex + #9 + aSpec + #9 + '(no file for ' + lParts[0] + ')');
    Exit;
  end;
  var lElement: IwbElement := lFile;
  if Length(lParts) = 3 then begin
    lElement := nil;
    for var i := 0 to Pred(lFile.RecordCount) do
      if SameText(string(lFile.Records[i].Signature), lParts[1]) and SameText(lFile.Records[i].EditorID, lParts[2]) then begin
        TestHost.TestDeltaPatchClickRecord := lFile.Records[i];
        lElement := lFile.Records[i];
        Break;
      end;
    if not Assigned(lElement) then begin
      TestHost.TestDeltaPatchLines.Add('click' + #9 + lIndex + #9 + aSpec + #9 + '(no record ' + lParts[1] + ' ' + lParts[2] + ' in ' + lFile.FileName + ')');
      Exit;
    end;
  end;
  if FrontNav.FilterApplied then
    mniNavFilterRemoveClick(Self);
  var lNode := FrontNav.FindNodeForElement(lElement);
  if not Assigned(lNode) then begin
    TestHost.TestDeltaPatchLines.Add('click' + #9 + lIndex + #9 + aSpec + #9 + '(no nav node for ' + lElement.Name + ')');
    Exit;
  end;
  FrontNav.vstNav.ClearSelection;
  FrontNav.vstNav.FullyVisible[lNode] := True;
  FrontNav.vstNav.FocusedNode := lNode;
  FrontNav.vstNav.Selected[lNode] := True;
  pmuNavPopup(nil);
  var lComponent := FindComponent(lItemName);
  if not (lComponent is TMenuItem) then begin
    TestHost.TestDeltaPatchLines.Add('click' + #9 + lIndex + #9 + aSpec + #9 + '(no menu item ' + lItemName + ')');
    Exit;
  end;
  var lItem := TMenuItem(lComponent);
  var lOffered := True;
  var lParent := lItem;
  while Assigned(lParent) and (lParent <> pmuNav.Items) do begin
    if not lParent.Visible or not lParent.Enabled then
      lOffered := False;
    lParent := lParent.Parent;
  end;
  TestHost.TestDeltaPatchLines.Add('click' + #9 + lIndex + #9 + aSpec + #9 + 'file=' + lFile.FileName + #9 + 'element=' + lElement.Name + #9 +
    'offered=' + BoolToStr(lOffered, True));
  if not lOffered then
    Exit;
  try
    lItem.Click;
  except
    on E: Exception do
      TestHost.TestDeltaPatchLines.Add('raised' + #9 + lIndex + #9 + E.ClassName + #9 + E.Message);
  end;
end;

procedure TxeTestFormHelper.TestDeltaPatchClickOutcome;

  function ValueText(const aElement: IwbElement): string;
  var
    lContainer : IwbContainer;
  begin
    Result := aElement.Name + '=' + aElement.EditValue;
    if Supports(aElement, IwbContainer, lContainer) then
      for var i := 0 to Pred(lContainer.ElementCount) do
        Result := Result + '|' + ValueText(lContainer.Elements[i]);
  end;

  function Digest(const aText: string): string;
  begin
    var lBytes := TEncoding.UTF8.GetBytes(aText);
    if Length(lBytes) = 0 then
      Exit('0');
    Result := IntToHex(TwbHash.XXH64(@lBytes[0], Length(lBytes)), 16);
  end;

begin
  var lIndex := IntToStr(TestHost.TestDeltaPatchClickIndex);
  var lCount := 0;
  for var i := TestHost.TestDeltaPatchClickFrom to Pred(mmoMessages.Lines.Count) do begin
    var lLine := mmoMessages.Lines[i].Trim;
    if lLine = '' then
      Continue;
    Inc(lCount);
    if lCount <= 60 then
      TestHost.TestDeltaPatchLines.Add('message' + #9 + lIndex + #9 + lLine);
  end;
  if lCount > 60 then
    TestHost.TestDeltaPatchLines.Add('message' + #9 + lIndex + #9 + '(' + IntToStr(lCount - 60) + ' more)');
  for var lFile in Files do begin
    var lStates := '';
    for var lState in [fsIsCompareLoad, fsIsDeltaPatch, fsIsTemporary, fsIsHardcoded, fsIsGameMaster, fsRefsBuild] do
      if lState in lFile.FileStates then
        lStates := lStates + IfThen(lStates = '', '', ',') + GetEnumName(TypeInfo(TwbFileState), Ord(lState));
    var lMasters := '';
    for var m := 0 to Pred(lFile.MasterCount[False]) do
      lMasters := lMasters + IfThen(lMasters = '', '', ',') + lFile.Masters[m, False].FileName;
    TestHost.TestDeltaPatchLines.Add('file' + #9 + lIndex + #9 + lFile.FileName + #9 + 'editable=' + BoolToStr(lFile.IsEditable, True) + #9 +
      'modified=' + BoolToStr(lFile.Modified, True) + #9 + 'states=' + lStates + #9 + 'records=' + IntToStr(lFile.RecordCount) + #9 +
      'masters=' + lMasters + #9 + 'exists=' + BoolToStr(FileExists(lFile.FileName) or FileExists(xeContext.Settings.DataPath + lFile.FileName), True));
    var lBig := (lFile.RecordCount > 500) or (fsIsHardcoded in lFile.FileStates);
    var lListed := 0;
    for var i := 0 to Pred(lFile.RecordCount) do begin
      var lRecord := lFile.Records[i];
      if lBig and (lRecord.ReferencedByCount = 0) then
        Continue;
      Inc(lListed);
      if lListed > 60 then
        Break;
      var lRefs := '';
      for var j := 0 to Pred(Min(lRecord.ReferencedByCount, 8)) do begin
        var lBy := lRecord.ReferencedBy[j];
        lRefs := lRefs + IfThen(lRefs = '', '', ',') + lBy._File.FileName + ':' + string(lBy.Signature) + ':' + lBy.EditorID;
      end;
      var lLine := 'rec' + #9 + lIndex + #9 + lFile.FileName + #9 + string(lRecord.Signature) + #9 + lRecord.EditorID + #9 +
        'deleted=' + BoolToStr(lRecord.IsDeleted, True) + #9 + 'modified=' + BoolToStr(lRecord.Modified, True) + #9 +
        'refby=' + IntToStr(lRecord.ReferencedByCount) + ':' + lRefs;
      if not lBig then
        lLine := lLine + #9 + 'values=' + Digest(ValueText(lRecord));
      TestHost.TestDeltaPatchLines.Add(lLine);
    end;
  end;
  var lTarget := TestHost.TestDeltaPatchClickRecord;
  if Assigned(lTarget) then
    for var lFile in Files do
      for var i := 0 to Pred(lFile.RecordCount) do
        if (string(lFile.Records[i].Signature) = string(lTarget.Signature)) and SameText(lFile.Records[i].EditorID, lTarget.EditorID) then
          TestHost.TestDeltaPatchLines.Add('target' + #9 + lIndex + #9 + lFile.FileName + #9 + Copy(ValueText(lFile.Records[i]), 1, 400));
end;

procedure TxeTestFormHelper.TestDeltaPatchClickAnswerTimer(Sender: TObject);

  function Reply(const aToken: string): Boolean;
  begin
    Result := False;
    for var lPart in TestHost.TestDeltaPatchClickReply.Split(['+']) do
      if SameText(lPart, aToken) then
        Exit(True);
  end;

  function ReplyValue(const aPrefix: string): string;
  begin
    Result := '';
    for var lPart in TestHost.TestDeltaPatchClickReply.Split(['+']) do
      if lPart.StartsWith(aPrefix + ':', True) then
        Exit(Copy(lPart, Length(aPrefix) + 2, MaxInt));
  end;

  function HasButton(aOwner: TComponent; aResult: TModalResult): Boolean;
  begin
    Result := False;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if (aOwner.Components[i] is TButton) and (TButton(aOwner.Components[i]).ModalResult = aResult) then
        Exit(True);
      if HasButton(aOwner.Components[i], aResult) then
        Exit(True);
    end;
  end;

  function FormText(aOwner: TComponent): string;
  begin
    Result := '';
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        Result := Result + ' ' + TLabel(aOwner.Components[i]).Caption
      else if aOwner.Components[i] is TEdit then
        Result := Result + ' [' + TEdit(aOwner.Components[i]).Text + ']'
      else if aOwner.Components[i] is TCheckListBox then begin
        var lList := TCheckListBox(aOwner.Components[i]);
        for var j := 0 to Pred(lList.Count) do
          Result := Result + ' {' + lList.Items[j] + '=' + BoolToStr(lList.Checked[j], True) + '}';
      end;
      Result := Result + FormText(aOwner.Components[i]);
    end;
  end;

  function Clean(const aText: string): string;
  begin
    Result := aText.Replace(#13, ' ').Replace(#10, ' ').Replace(#9, ' ').Trim;
    if Length(Result) > 400 then
      Result := Copy(Result, 1, 400) + '...';
  end;

var
  lCaption : array[0..255] of Char;
  lText    : array[0..1023] of Char;
begin
  if not Assigned(TestHost.TestDeltaPatchLines) then
    Exit;
  var lIndex := IntToStr(TestHost.TestDeltaPatchClickIndex);
  for var i := 0 to Pred(Screen.CustomFormCount) do begin
    var lForm := Screen.CustomForms[i];
    if (lForm = Self) or not lForm.Visible or not (fsModal in lForm.FormState) or (lForm.ModalResult <> mrNone) then
      Continue;
    var lResult: TModalResult := mrCancel;
    if lForm is TfrmModuleSelect then begin
      var lNames := '';
      var lChecked := '';
      for var lInfo in TfrmModuleSelect(lForm).AllModules do begin
        lNames := lNames + IfThen(lNames = '', '', ',') + lInfo.miName;
        if TfrmModuleSelect(lForm).SelectFlag in lInfo.miFlags then
          lChecked := lChecked + IfThen(lChecked = '', '', ',') + lInfo.miName;
      end;
      TestHost.TestDeltaPatchLines.Add('offered' + #9 + lIndex + #9 + lNames + #9 + 'checked=' + lChecked);
      var lPick := ReplyValue('pick');
      if lPick <> '' then begin
        var lFile := TestDeltaPatchRoleFile(lPick);
        if Assigned(lFile) then
          for var lInfo in TfrmModuleSelect(lForm).AllModules do
            if lInfo = PwbModuleInfo(lFile.ModuleInfo) then begin
              Include(lInfo.miFlags, TfrmModuleSelect(lForm).SelectFlag);
              lResult := mrOk;
            end;
      end;
    end else if Reply('cancel') then
      lResult := mrCancel
    else if lForm.ClassName = 'TMessageForm' then begin
      if Reply('no') and HasButton(lForm, mrNo) then
        lResult := mrNo
      else if HasButton(lForm, mrYesToAll) then
        lResult := mrYesToAll
      else if HasButton(lForm, mrYes) then
        lResult := mrYes
      else if HasButton(lForm, mrOk) then
        lResult := mrOk;
    end else if Reply('ok') and HasButton(lForm, mrOk) then
      lResult := mrOk
    else if ReplyValue('input') <> '' then begin
      for var j := 0 to Pred(lForm.ComponentCount) do
        if lForm.Components[j] is TEdit then
          TEdit(lForm.Components[j]).Text := ReplyValue('input');
      lResult := mrOk;
    end;
    TestHost.TestDeltaPatchLines.Add('dialog' + #9 + lIndex + #9 + lForm.ClassName + #9 + Clean(lForm.Caption) + #9 + IntToStr(Ord(lResult)) + #9 +
      Clean(FormText(lForm)));
    lForm.ModalResult := lResult;
    Exit;
  end;
  var lWnd: HWND := 0;
  repeat
    lWnd := FindWindowEx(0, lWnd, '#32770', nil);
    if lWnd = 0 then
      Break;
    if not IsWindowVisible(lWnd) or not IsWindowEnabled(lWnd) or (GetWindowThreadProcessId(lWnd, nil) <> MainThreadID) or
       (lWnd = TestHost.TestDeltaPatchClickWnd) then
      Continue;
    lCaption[0] := #0;
    GetWindowText(lWnd, lCaption, Length(lCaption));
    var lAnswer := IDCANCEL;
    var lWhat := '';
    if (GetDlgItem(lWnd, cmb13) <> 0) or (GetDlgItem(lWnd, edt1) <> 0) then begin
      var lItem := cmb13;
      if GetDlgItem(lWnd, cmb13) = 0 then
        lItem := edt1;
      var lPath := ReplyValue('file');
      lWhat := 'open dialog';
      if (lPath <> '') and not Reply('cancel') then begin
        SendMessage(lWnd, CDM_SETCONTROLTEXT, lItem, LPARAM(PChar(lPath)));
        lAnswer := IDOK;
        lWhat := lWhat + ' ' + lPath;
      end;
    end else begin
      lText[0] := #0;
      GetDlgItemText(lWnd, $FFFF, lText, Length(lText));
      lWhat := 'box ' + Clean(string(lText));
      if Reply('no') and (GetDlgItem(lWnd, IDNO) <> 0) then
        lAnswer := IDNO
      else if GetDlgItem(lWnd, IDYES) <> 0 then
        lAnswer := IDYES
      else if GetDlgItem(lWnd, IDOK) <> 0 then
        lAnswer := IDOK;
    end;
    TestHost.TestDeltaPatchClickWnd := lWnd;
    TestHost.TestDeltaPatchLines.Add('sysdialog' + #9 + lIndex + #9 + Clean(string(lCaption)) + #9 + IntToStr(lAnswer) + #9 + lWhat);
    PostMessage(lWnd, WM_COMMAND, lAnswer, 0);
    Exit;
  until False;
end;

procedure TxeTestFormHelper.TestDeltaPatchClickException(Sender: TObject; E: Exception);
begin
  if not Assigned(TestHost.TestDeltaPatchLines) then
    Exit;
  TestHost.TestDeltaPatchLines.Add('exception' + #9 + IntToStr(TestHost.TestDeltaPatchClickIndex) + #9 + E.ClassName + #9 + E.Message);
  if not TestHost.TestDeltaPatchClicking and xeContext.LoaderDone and (LoadersRunning = 0) then
    TThread.ForceQueue(nil, DoTestDeltaPatchReport);
end;

procedure TxeTestFormHelper.TestDeltaPatchWrite(aShutdown: Boolean);
var
  lTmp : string;
begin
  try
    TestHost.TestDeltaPatchLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.DeltaPatchFile + '.partial';
    TestHost.TestDeltaPatchLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.DeltaPatchFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    FreeAndNil(TestHost.TestDeltaPatchLines);
    TestHost.TestDeltaPatchMasterFile := nil;
    if xeAutoExit and aShutdown then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.TestDeltaPatchLoad(const aMaster: IwbFile);
var
  lRecord : IwbMainRecord;
  lTarget : string;
begin
  TestHost.TestDeltaPatchMasterFile := aMaster;
  TestDeltaPatchStates('loaded');
  if xeTestSwitches.DeltaPatchHide <> '' then
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, xeTestSwitches.DeltaPatchHide) then
        FrontNav.ConflictView.Hidden.Hide(Files[i]);
  if xeTestSwitches.DeltaPatchHideRecord <> '' then begin
    lRecord := aMaster.RecordByFormID[TwbFormID.FromStr(xeTestSwitches.DeltaPatchHideRecord), True, True];
    if not Assigned(lRecord) then
      raise Exception.Create('no record ' + xeTestSwitches.DeltaPatchHideRecord + ' in ' + aMaster.FileName);
    FrontNav.ConflictView.Hidden.Hide(lRecord);
  end;
  TestDeltaPatchStates('before');

  lTarget := xeContext.Settings.DataPath + xeTestSwitches.DeltaPatchName + '.esu';
  if FileExists(lTarget) then
    raise Exception.Create(lTarget + ' already exists');
  if not CopyFile(PChar(xeTestSwitches.DeltaPatchNewer), PChar(lTarget), True) then
    RaiseLastOSError;
  TestHost.TestDeltaPatchLines.Add('# delta patch file = ' + lTarget);
  TakeTextTables(xeTestSwitches.DeltaPatchNewer, lTarget, True);

  FrontNav.vstNav.PopupMenu := nil;
  bnMainMenu.Enabled := False;
  xeContext.LoaderDone := False;
  xeContext.LoaderError := False;
  DoSetActiveRecord(nil);
  mniNavFilterRemoveClick(Self);
  wbStartTime := Now;
  DoSetActiveRecord(nil);
  pgMain.ActivePage := tbsMessages;
  TLoaderThread.Create(lTarget, aMaster, [fsIsDeltaPatch]);
  if xeTestSwitches.DeltaPatchCancel then begin
    TestHost.TestDeltaPatchTimer := TTimer.Create(Self);
    TestHost.TestDeltaPatchTimer.Interval := 50;
    TestHost.TestDeltaPatchTimer.OnTimer := TestDeltaPatchCancelTimer;
    TestHost.TestDeltaPatchTimer.Enabled := True;
  end;
  if xeTestSwitches.DeltaPatchClose and (xeTestSwitches.DeltaPatchSecond = '') then
    TestDeltaPatchClose;
end;

procedure TxeTestFormHelper.TestDeltaPatchClose;
begin
  AddMessage('[Test Delta Patch] closing the editor while the delta patch loads');
  TestHost.TestDeltaPatchLines.Add('# closed while the delta patch loads');
  CheckResult := 0;
  try
    TestDeltaPatchWrite(False);
  except
    on E: Exception do
      AddMessage('[Test Delta Patch] FAILED: ' + E.ClassName + ': ' + E.Message);
  end;
  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

function TestEndSessionFindFile(const aFiles: TwbFiles; const aName: string): IwbFile;
begin
  for var i := Low(aFiles) to High(aFiles) do
    if SameText(aFiles[i].FileName, aName) then
      Exit(aFiles[i]);
  raise Exception.Create('no module ' + aName);
end;

procedure TxeTestFormHelper.DoTestEndSession;

  function Touch(const aFile: IwbFile): IwbMainRecord;
  begin
    for var i := 0 to Pred(aFile.RecordCount) do
      if aFile.Records[i].EditorID <> '' then begin
        aFile.Records[i].EditorID := aFile.Records[i].EditorID + 'ES';
        TestEndSessionAdd('changed' + #9 + aFile.FileName + #9 + aFile.Records[i].Name);
        Exit(aFile.Records[i]);
      end;
    raise Exception.Create('no record with an EditorID in ' + aFile.FileName);
  end;

begin
  TestEndSessionBegin;
  try
    var lTouched := Touch(TestEndSessionFindFile(Files, xeTestSwitches.EndSessionSave));
    var lSaved := SaveChanged(True);
    TestEndSessionAdd('save' + #9 + IntToStr(Ord(lSaved)));
    TestEndSessionAdd('renamequeue' + #9 + BoolToStr(xeContext.HasRenameQueue, True));
    if (lSaved <> srAllDone) or not xeContext.HasRenameQueue then
      raise Exception.Create('the save was not written and queued for renaming');
    if xeTestSwitches.EndSessionUnsaved <> '' then
      lTouched := Touch(TestEndSessionFindFile(Files, xeTestSwitches.EndSessionUnsaved));
    JumpTo(lTouched, False);
    TestEndSessionAdd('activerecord' + #9 + BoolToStr(Assigned(FrontView.ActiveRecord), True));
    TestEndSessionStartTimer;
  except
    on E: Exception do begin
      TestEndSessionAdd('# FAILED: ' + E.ClassName + ': ' + E.Message);
      TestEndSessionWrite;
      if xeAutoExit then
        tmrShutdown.Enabled := True;
    end;
  end;
end;

procedure TxeTestFormHelper.TestEndSessionBegin;
begin
  xeContext.Settings.DontSave := False;
  EditWarnOk := True;
  CheckResult := 2;
  TestHost.TestEndSessionLines := TStringList.Create;
  TestEndSessionAdd('# xEdit end-session probe');
  TestEndSessionAdd('# ' + xeApplicationTitle);
end;

procedure TxeTestFormHelper.TestEndSessionStartTimer;
begin
  TestHost.TestEndSessionTimer := TTimer.Create(Self);
  TestHost.TestEndSessionTimer.Interval := 50;
  TestHost.TestEndSessionTimer.OnTimer := TestEndSessionRunTimer;
  TestHost.TestEndSessionTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestEndSessionDuringLoad;
begin
  TestEndSessionBegin;
  TestEndSessionAdd('during the first load');
  TestEndSessionStartTimer;
end;

procedure TxeTestFormHelper.TestEndSessionRunTimer(Sender: TObject);
begin
  TestHost.TestEndSessionTimer.Enabled := False;
  try
    if xeTestSwitches.EndSessionLoad <> '' then
      TestEndSessionLoad(TestEndSessionFindFile(Files, xeTestSwitches.EndSessionSave));
    if xeTestSwitches.EndSessionClose then begin
      CheckResult := 0;
      TestEndSessionWrite;
      if xeTestSwitches.EndSessionAnswer <> '' then
        TestEndSessionStartAnswer;
      if xeTestSwitches.EndSessionRefused then begin
        TestHost.TestEndSessionRefusedTimer := TTimer.Create(Self);
        TestHost.TestEndSessionRefusedTimer.Interval := 200;
        TestHost.TestEndSessionRefusedTimer.OnTimer := TestEndSessionRefusedTimer;
        TestHost.TestEndSessionRefusedTimer.Enabled := True;
      end;
      PostMessage(Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    TestEndSessionStartAnswer;
    var lForm := SendMessage(Handle, WM_QUERYENDSESSION, 0, LPARAM(ENDSESSION_LOGOFF));
    var lApplication := SendMessage(Application.Handle, WM_QUERYENDSESSION, 0, LPARAM(ENDSESSION_LOGOFF));
    TestEndSessionAdd('queryendsession' + #9 + 'form' + #9 + IntToStr(lForm));
    TestEndSessionAdd('queryendsession' + #9 + 'application' + #9 + IntToStr(lApplication));
    for var lName in TDirectory.GetFiles(xeContext.Settings.DataPath) do
      TestEndSessionAdd('data' + #9 + ExtractFileName(lName));
    var lEnding := ((lForm <> 0) and (lApplication <> 0)) or (xeTestSwitches.EndSessionLoad <> '');
    TestEndSessionAdd('endsession' + #9 + BoolToStr(lEnding, True));
    CheckResult := 0;
    TestEndSessionWrite;
    AddMessage('[Test End Session] sending WM_ENDSESSION ' + BoolToStr(lEnding, True));
    SendMessage(Handle, WM_ENDSESSION, WPARAM(lEnding), LPARAM(ENDSESSION_LOGOFF));
    SendMessage(Application.Handle, WM_ENDSESSION, WPARAM(lEnding), LPARAM(ENDSESSION_LOGOFF));
    TestEndSessionAdd('running' + #9 + 'after WM_ENDSESSION ' + BoolToStr(lEnding, True));
    if lEnding then
      CheckResult := 2;
  except
    on E: Exception do begin
      TestEndSessionAdd('# FAILED: ' + E.ClassName + ': ' + E.Message);
      CheckResult := 2;
      TestEndSessionWrite;
    end;
  end;
  if xeAutoExit then
    tmrShutdown.Enabled := True;
end;

procedure TxeTestFormHelper.TestEndSessionStartAnswer;
begin
  TestHost.TestEndSessionAnswer := TTimer.Create(Self);
  TestHost.TestEndSessionAnswer.Interval := 100;
  TestHost.TestEndSessionAnswer.OnTimer := TestEndSessionAnswerTimer;
  TestHost.TestEndSessionAnswer.Enabled := True;
end;

procedure TxeTestFormHelper.TestEndSessionRefusedTimer(Sender: TObject);
begin
  if (LoadersRunning > 0) or (TestHost.TestEndSessionAnswerIndex = 0) or not Assigned(FrontNav.vstNav) then
    Exit;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if Screen.CustomForms[i] is TfrmFileSelect then
      Exit;
  TestHost.TestEndSessionRefusedTimer.Enabled := False;
  try
    TestEndSessionAdd('refused' + #9 + 'terminate ' + BoolToStr(wbForceTerminate, True) + #9 + 'loaderdone ' +
      BoolToStr(xeContext.LoaderDone, True) + #9 + 'files ' + IntToStr(Length(Files)));
    TestEndSessionAdd('caption' + #9 + Caption + #9 + 'application title ' + Application.Title);
    for var i := Low(Files) to High(Files) do
      TestEndSessionAdd('file' + #9 + Files[i].FileName + #9 + 'unsaved ' + BoolToStr(esUnsaved in Files[i].ElementStates, True) +
        #9 + 'deltapatch ' + BoolToStr(fsIsDeltaPatch in Files[i].FileStates, True) + #9 + 'records ' + IntToStr(Files[i].RecordCount));
    try
      wbProgress('[Test End Session] a progress line after the refused close');
      TestEndSessionAdd('progress' + #9 + 'returned');
    except
      on E: Exception do
        TestEndSessionAdd('progress' + #9 + E.ClassName + ': ' + E.Message);
    end;
    var lSaved := SaveChanged(True);
    TestEndSessionAdd('save' + #9 + IntToStr(Ord(lSaved)));
    for var i := Low(Files) to High(Files) do
      if esUnsaved in Files[i].ElementStates then begin
        TestEndSessionAdd('stillunsaved' + #9 + Files[i].FileName);
        xeContext.Settings.DontSave := True;
      end;
    for var lName in TDirectory.GetFiles(xeContext.Settings.DataPath) do
      TestEndSessionAdd('data' + #9 + ExtractFileName(lName));
  except
    on E: Exception do begin
      TestEndSessionAdd('# FAILED: ' + E.ClassName + ': ' + E.Message);
      xeContext.Settings.DontSave := True;
    end;
  end;
  TestEndSessionAdd('closing' + #9 + 'dontsave ' + BoolToStr(xeContext.Settings.DontSave, True));
  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

procedure TxeTestFormHelper.TestEndSessionAnswerTimer(Sender: TObject);
begin
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] is TfrmFileSelect) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      var lAnswers := xeTestSwitches.EndSessionAnswer.Split([',']);
      var lAnswer := 'cancel (unscripted)';
      if TestHost.TestEndSessionAnswerIndex < Length(lAnswers) then
        lAnswer := Trim(lAnswers[TestHost.TestEndSessionAnswerIndex]);
      Inc(TestHost.TestEndSessionAnswerIndex);
      var lList := TfrmFileSelect(Screen.CustomForms[i]).CheckListBox1;
      var lItems := '';
      for var j := 0 to Pred(lList.Count) do
        if lList.Checked[j] then
          lItems := lItems + ' ' + lList.Items[j];
      TestEndSessionAdd('dialog' + #9 + IntToStr(TestHost.TestEndSessionAnswerIndex) + #9 + Trim(lItems) + #9 + lAnswer);
      if SameText(lAnswer, 'ok') then
        Screen.CustomForms[i].ModalResult := mrOk
      else
        Screen.CustomForms[i].ModalResult := mrCancel;
      Exit;
    end;
end;

procedure TxeTestFormHelper.TestEndSessionLoad(const aMaster: IwbFile);
begin
  var lTarget := xeContext.Settings.DataPath + ChangeFileExt(aMaster.FileName, '') + 'EndSession.esu';
  if FileExists(lTarget) then
    raise Exception.Create(lTarget + ' already exists');
  if not CopyFile(PChar(xeTestSwitches.EndSessionLoad), PChar(lTarget), True) then
    RaiseLastOSError;
  TestEndSessionAdd('load' + #9 + ExtractFileName(lTarget) + IfThen(xeTestSwitches.EndSessionLoadTerminated, #9'terminated before it starts', ''));
  FrontNav.vstNav.PopupMenu := nil;
  bnMainMenu.Enabled := False;
  xeContext.LoaderError := False;
  wbStartTime := Now;
  if xeTestSwitches.EndSessionLoadTerminated then
    wbForceTerminate := True;
  TLoaderThread.Create(lTarget, aMaster, [fsIsDeltaPatch]);
end;

procedure TxeTestFormHelper.TestEndSessionAdd(const aLine: string);
begin
  if TestHost.TestEndSessionWritten then
    TFile.AppendAllText(xeTestSwitches.EndSessionFile, aLine + sLineBreak, TEncoding.UTF8)
  else
    TestHost.TestEndSessionLines.Add(aLine);
end;

procedure TxeTestFormHelper.TestEndSessionWrite;
begin
  if TestHost.TestEndSessionWritten then
    Exit;
  TestHost.TestEndSessionLines.Add('# checkResult = ' + IntToStr(CheckResult));
  TestHost.TestEndSessionLines.SaveToFile(xeTestSwitches.EndSessionFile, TEncoding.UTF8);
  FreeAndNil(TestHost.TestEndSessionLines);
  TestHost.TestEndSessionWritten := True;
end;

procedure TxeTestFormHelper.TestEndSessionLoaderDone;
begin
  if xeTestSwitches.EndSession then
    Inc(TestHost.TestEndSessionLoaderDones);
end;

procedure TxeTestFormHelper.TestEndSessionStage(const aStage: string);
begin
  if not xeTestSwitches.EndSession or not TestHost.TestEndSessionWritten then
    Exit;
  TestEndSessionAdd('stage' + #9 + aStage + #9 + 'navtree ' + BoolToStr(Assigned(FrontNav.vstNav), True) +
    #9 + 'viewtree ' + BoolToStr(Assigned(FrontView.vstView), True) + #9 + 'activerecord ' + BoolToStr(Assigned(FrontView.ActiveRecord), True) +
    #9 + 'files ' + IntToStr(Length(Files)) + #9 + 'loaderdones ' + IntToStr(TestHost.TestEndSessionLoaderDones));
end;

type
  TTestSaveState = record
    Lock         : TObject;
    Plan         : TArray<TArray<string>>;
    Next         : Integer;
    Running      : Boolean;
    Loaded       : Boolean;
    NotBefore    : UInt64;
    Sequence     : Integer;
    Stack        : TArray<Integer>;
    Caller       : string;
    Gesture      : string;
    CommitFailed : Boolean;
    Answers      : TArray<TArray<string>>;
    AfterGesture : Boolean;
    ClosingAt    : UInt64;
    CtrlDown     : Boolean;
    Lost         : Integer;
    AnsweredForm : TCustomForm;
    EditText     : string;
    Chosen       : string;
    Names        : TArray<string>;
    Quiet        : Integer;
    AtCommit     : TArray<TArray<string>>;
    Handles      : TArray<THandle>;
    Denied       : TArray<TArray<string>>;
    MovedGroup   : IwbGroupRecord;
    MovedFrom    : IwbGroupRecord;
    MovedTo      : IwbGroupRecord;
  end;

  TTestSaveOpen = class(TOpenDialog)
  public
    function Execute(aParent: HWND): Boolean; override;
  end;

var
  _TestSave: TTestSaveState;

procedure TestSaveAdd(const aLine: string);
begin
  System.TMonitor.Enter(_TestSave.Lock);
  try
    try
      if _TestSave.Lost > 0 then begin
        TFile.AppendAllText(xeTestSwitches.SaveFile, '# FAILED: ' + IntToStr(_TestSave.Lost) + ' report lines lost' + sLineBreak, TEncoding.UTF8);
        _TestSave.Lost := 0;
      end;
      TFile.AppendAllText(xeTestSwitches.SaveFile, aLine + sLineBreak, TEncoding.UTF8);
    except
      Inc(_TestSave.Lost);
    end;
  finally
    System.TMonitor.Exit(_TestSave.Lock);
  end;
end;

function TTestSaveOpen.Execute(aParent: HWND): Boolean;
begin
  TestSaveAdd('open' + #9 + Title);
  FileName := _TestSave.Chosen;
  Result := True;
end;

function TestSaveNames(aList: Vcl.CheckLst.TCheckListBox; aChecked: Boolean): string;
begin
  Result := '';
  for var i := 0 to Pred(aList.Count) do
    if aList.Checked[i] = aChecked then
      Result := Result + IfThen(Result <> '', ';') + aList.Items[i];
end;

function TestSaveTimeText(const aTime: TDateTime): string;
begin
  Result := FormatDateTime('yyyy-mm-dd hh:nn:ss.zzz', aTime);
end;

procedure TestSavePending(const aPhase: string; aSeq: Integer);
begin
  var lPending := xeContext.PendingSaves;
  TestSaveAdd('pendingcount' + #9 + IntToStr(aSeq) + #9 + aPhase + #9 + IntToStr(Length(lPending)));
  for var i := Low(lPending) to High(lPending) do
    TestSaveAdd('pending' + #9 + IntToStr(aSeq) + #9 + aPhase + #9 + IntToStr(i) + #9 + lPending[i].psTargetName + #9 +
      lPending[i].psSaveName + #9 + 'hastime=' + BoolToStr(lPending[i].psHasTime, True) + #9 +
      'time=' + IfThen(lPending[i].psHasTime, TestSaveTimeText(lPending[i].psTime)));
end;

procedure TestSaveDiskFolder(const aFolder, aPrefix: string; aSeq: Integer);
begin
  if not TDirectory.Exists(aFolder) then
    Exit;
  for var lName in TDirectory.GetFiles(aFolder, '*', TSearchOption.soAllDirectories) do begin
    var lRelative := aPrefix + lName.Substring(Length(aFolder));
    if lRelative.Contains(' Cache\') then
      Continue;
    var lHash := 'unread';
    var lSize := Int64(-1);
    var lTime := '';
    try
      lSize := TFile.GetSize(lName);
      lTime := TestSaveTimeText(wbGetLastWriteTimeUtc(lName));
      if lSize <= 16 * 1024 * 1024 then
        lHash := THashSHA2.GetHashStringFromFile(lName);
    except
      on E: Exception do
        lHash := 'unreadable ' + E.ClassName;
    end;
    TestSaveAdd('disk' + #9 + IntToStr(aSeq) + #9 + lRelative + #9 + 'size=' + IntToStr(lSize) + #9 + 'time=' + lTime + #9 + 'sha256=' + lHash);
  end;
end;

procedure TestSaveDisk(aSeq: Integer);
begin
  var lData := xeContext.Settings.DataPath;
  TestSaveDiskFolder(lData, '', aSeq);
  var lBackup := xeContext.Settings.BackupPath;
  if (lBackup <> '') and not lBackup.StartsWith(lData, True) then
    TestSaveDiskFolder(lBackup, '<backup>\', aSeq);
end;

procedure TestSaveRun(const aCommand: string);
var
  lStartup : TStartupInfo;
  lProcess : TProcessInformation;
  lLine    : string;
  lExit    : DWORD;
begin
  FillChar(lStartup, SizeOf(lStartup), 0);
  lStartup.cb := SizeOf(lStartup);
  lLine := aCommand;
  UniqueString(lLine);
  if not CreateProcess(nil, PChar(lLine), nil, nil, False, CREATE_NO_WINDOW, nil, nil, lStartup, lProcess) then
    RaiseLastOSError;
  try
    WaitForSingleObject(lProcess.hProcess, INFINITE);
    GetExitCodeProcess(lProcess.hProcess, lExit);
    if lExit <> 0 then
      raise Exception.Create('exit ' + IntToStr(lExit) + ' from ' + aCommand);
  finally
    CloseHandle(lProcess.hThread);
    CloseHandle(lProcess.hProcess);
  end;
end;

procedure TestSaveHold(const aPath: string);
begin
  var lHandle := CreateFile(PChar(aPath), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
  if lHandle = INVALID_HANDLE_VALUE then
    RaiseLastOSError;
  _TestSave.Handles := _TestSave.Handles + [lHandle];
  TestSaveAdd('held' + #9 + ExtractFileName(aPath));
end;

procedure TestSaveDeny(const aPath, aInstalled, aRights: string);
begin
  TestSaveRun('icacls "' + aPath + '" /deny *S-1-1-0:(' + aRights + ')');
  _TestSave.Denied := _TestSave.Denied + [[aPath, aInstalled]];
  TestSaveAdd('denied' + #9 + ExtractFileName(aPath) + #9 + aRights);
end;

procedure TestSaveRelease;
begin
  for var lHandle in _TestSave.Handles do
    CloseHandle(lHandle);
  _TestSave.Handles := nil;
  for var lPaths in _TestSave.Denied do
    for var lPath in lPaths do
      if FileExists(lPath) then
        TestSaveRun('icacls "' + lPath + '" /remove:d *S-1-1-0');
  _TestSave.Denied := nil;
  TestSaveAdd('released');
end;

procedure TestSaveMessageBoxes;
begin
  TThread.CreateAnonymousThread(procedure
    var
      lText : array[0..1023] of Char;
      lLast : HWND;
    begin
      lLast := 0;
      while True do begin
        var lWnd: HWND := 0;
        repeat
          lWnd := FindWindowEx(0, lWnd, '#32770', nil);
          if (lWnd <> 0) and IsWindowVisible(lWnd) and (GetWindowThreadProcessId(lWnd, nil) = MainThreadID) then begin
            if lWnd <> lLast then begin
              lLast := lWnd;
              lText[0] := #0;
              GetDlgItemText(lWnd, $FFFF, lText, Length(lText));
              TestSaveAdd('messagebox' + #9 + StringReplace(string(lText), #13#10, ' ', [rfReplaceAll]));
            end;
            PostMessage(lWnd, WM_CLOSE, 0, 0);
          end;
        until lWnd = 0;
        Sleep(100);
      end;
    end).Start;
end;

procedure TestSaveAfterRename(aAnyError: Boolean);
begin
  if not xeTestSwitches.Save then
    Exit;
  TestSaveAdd('renamed' + #9 + 'anyerror=' + BoolToStr(aAnyError, True));
  TestSavePending('shutdown', 0);
  TestSaveDisk(0);
end;

procedure TxeTestFormHelper.TestSaveStart;
const
  cFields: array[0..21] of record Verb: string; Least, Most: Integer end = (
    (Verb: 'choose';      Least: 3; Most: 4),
    (Verb: 'quiet';       Least: 0; Most: 0),
    (Verb: 'loaded';      Least: 0; Most: 0),
    (Verb: 'filespublished'; Least: 0; Most: 0),
    (Verb: 'loadstate';   Least: 0; Most: 0),
    (Verb: 'edit';        Least: 5; Most: 5),
    (Verb: 'newfile';     Least: 1; Most: 1),
    (Verb: 'addrecord';   Least: 5; Most: 5),
    (Verb: 'copyinto';    Least: 4; Most: 4),
    (Verb: 'language';    Least: 1; Most: 1),
    (Verb: 'text';        Least: 4; Most: 4),
    (Verb: 'name';        Least: 3; Most: 3),
    (Verb: 'viewedit';    Least: 5; Most: 5),
    (Verb: 'answer';      Least: 1; Most: 4),
    (Verb: 'atcommit';    Least: 2; Most: 3),
    (Verb: 'holdpending'; Least: 1; Most: 1),
    (Verb: 'release';     Least: 0; Most: 0),
    (Verb: 'misplace';    Least: 1; Most: 1),
    (Verb: 'restore';     Least: 0; Most: 0),
    (Verb: 'gesture';     Least: 1; Most: 1),
    (Verb: 'endsession';  Least: 0; Most: 0),
    (Verb: 'end';         Least: 0; Most: 0));
begin
  _TestSave.Lock := TObject.Create;
  System.SysUtils.DeleteFile(xeTestSwitches.SaveFile);
  TestSaveAdd('# xEdit save probe');
  TestSaveAdd('# ' + xeApplicationTitle);
  EditWarnOk := True;
  CheckResult := 0;
  var lWhy := '';
  var lLineNo := 0;
  for var lLine in TFile.ReadAllLines(xeTestSwitches.SavePlan, TEncoding.UTF8) do begin
    Inc(lLineNo);
    if (Trim(lLine) = '') or lLine.StartsWith('#') then
      Continue;
    var lFields := lLine.Split([#9]);
    var lKnown := False;
    for var i := Low(cFields) to High(cFields) do
      if SameText(lFields[0], cFields[i].Verb) then begin
        lKnown := True;
        if (Length(lFields) - 1 < cFields[i].Least) or (Length(lFields) - 1 > cFields[i].Most) then
          lWhy := 'line ' + IntToStr(lLineNo) + ': ' + lFields[0] + ' takes ' + IntToStr(cFields[i].Least) + ' to ' + IntToStr(cFields[i].Most) + ' fields';
      end;
    if not lKnown then
      lWhy := 'line ' + IntToStr(lLineNo) + ': unknown verb ' + lFields[0];
    if lWhy <> '' then
      Break;
    _TestSave.Plan := _TestSave.Plan + [lFields];
  end;
  if lWhy <> '' then begin
    TestSaveAdd('# FAILED: ' + lWhy);
    _TestSave.Plan := [['end']];
    xeContext.Settings.DontSave := True;
  end;
  TestSaveMessageBoxes;
  TestHost.TestSaveTimer := TTimer.Create(Self);
  TestHost.TestSaveTimer.Interval := 50;
  TestHost.TestSaveTimer.OnTimer := TestSaveStepTimer;
  TestHost.TestSaveTimer.Enabled := True;
  TestHost.TestSaveAnswer := TTimer.Create(Self);
  TestHost.TestSaveAnswer.Interval := 100;
  TestHost.TestSaveAnswer.OnTimer := TestSaveAnswerTimer;
  TestHost.TestSaveAnswer.Enabled := True;
end;

procedure TxeTestFormHelper.TestSaveLoaded;
begin
  _TestSave.Loaded := True;
end;

procedure TxeTestFormHelper.TestSaveStepTimer(Sender: TObject);
begin
  if _TestSave.Running or (Length(_TestSave.Stack) > 0) or (GetTickCount64 < _TestSave.NotBefore) then
    Exit;
  if _TestSave.AfterGesture then begin
    _TestSave.AfterGesture := False;
    if _TestSave.CtrlDown then begin
      _TestSave.CtrlDown := False;
      TestPumpSetCtrl(False);
    end;
    if Length(_TestSave.Answers) > 0 then begin
      TestSaveAdd('# FAILED: the gesture left an answer unused: ' + string.Join(' ', _TestSave.Answers[0]));
      _TestSave.Answers := nil;
    end;
  end;
  if _TestSave.Next > High(_TestSave.Plan) then begin
    if _TestSave.ClosingAt = 0 then
      _TestSave.ClosingAt := GetTickCount64 + 3000
    else if GetTickCount64 >= _TestSave.ClosingAt then begin
      TestHost.TestSaveTimer.Enabled := False;
      TestSaveAdd('# FAILED: the plan ended with the form still open');
      xeContext.Settings.DontSave := True;
      _TestSave.Answers := [['none']];
      PostMessage(Handle, WM_CLOSE, 0, 0);
    end;
    Exit;
  end;
  var lStep := _TestSave.Plan[_TestSave.Next];
  if SameText(lStep[0], 'loaded') and not _TestSave.Loaded then
    Exit;
  if SameText(lStep[0], 'filespublished') and (Length(Files) = 0) and not _TestSave.Loaded then
    Exit;
  if SameText(lStep[0], 'quiet') then begin
    Inc(_TestSave.Quiet);
    if InNestedLoop or not Enabled or not pnlClient.Enabled or not bnMainMenu.Enabled or (LoadersRunning > 0) or not xeContext.LoaderDone then
      _TestSave.Quiet := 0;
    if _TestSave.Quiet < 10 then
      Exit;
    _TestSave.Quiet := 0;
  end;
  Inc(_TestSave.Next);
  TestSaveAdd('step' + #9 + IntToStr(_TestSave.Next) + #9 + string.Join(' ', lStep));
  _TestSave.Running := True;
  try
    try
      TestSaveStep(lStep);
    except
      on E: Exception do begin
        TestSaveAdd('# FAILED: step ' + IntToStr(_TestSave.Next) + ': ' + E.ClassName + ': ' + E.Message);
        xeContext.Settings.DontSave := True;
        _TestSave.Next := Length(_TestSave.Plan);
        _TestSave.Answers := [['none']];
        PostMessage(Handle, WM_CLOSE, 0, 0);
      end;
    end;
  finally
    _TestSave.Running := False;
  end;
end;

procedure TxeTestFormHelper.TestSaveStep(const aStep: TArray<string>);

  function FindRecord(const aModule, aSignature, aName: string): IwbMainRecord;
  begin
    var lFile := TestEndSessionFindFile(Files, aModule);
    for var i := 0 to Pred(lFile.RecordCount) do
      if SameText(lFile.Records[i].Signature, aSignature) and SameText(lFile.Records[i].EditorID, aName) then
        Exit(lFile.Records[i]);
    raise Exception.Create('no ' + aSignature + ' ' + aName + ' in ' + aModule);
  end;

begin
  var lVerb := aStep[0].ToLower;
  if lVerb = 'loaded' then
    TestSaveAdd('loaded' + #9 + 'dontsave=' + BoolToStr(xeContext.Settings.DontSave, True) + #9 + 'dontbackup=' + BoolToStr(xeContext.Settings.DontBackup, True) + #9 +
      'files=' + IntToStr(Length(Files)))
  else if lVerb = 'loadstate' then
    TestSaveAdd('loadstate' + #9 + 'loaders=' + IntToStr(LoadersRunning) + #9 + 'files=' + IntToStr(Length(Files)) + #9 +
      'menubutton=' + BoolToStr(bnMainMenu.Enabled, True) + #9 + 'loaderdone=' + BoolToStr(xeContext.LoaderDone, True))
  else if lVerb = 'edit' then begin
    var lRecord := FindRecord(aStep[1], aStep[2], aStep[3]);
    lRecord.ElementBySignature[StrToSignature(aStep[4])].EditValue := aStep[5];
    TestSaveAdd('edited' + #9 + aStep[1] + #9 + lRecord.Name + #9 + aStep[4] + #9 + aStep[5] + #9 +
      'unsaved=' + BoolToStr(esUnsaved in lRecord._File.ElementStates, True));
  end else if lVerb = 'newfile' then begin
    var lNew := AddNewFileName(aStep[1], False, False);
    if not Assigned(lNew) then
      raise Exception.Create('no new file ' + aStep[1]);
    TestSaveAdd('newfile' + #9 + lNew.FileName + #9 + 'unsaved=' + BoolToStr(esUnsaved in lNew.ElementStates, True));
  end else if lVerb = 'addrecord' then begin
    var lFile := TestEndSessionFindFile(Files, aStep[1]);
    var lRecord: IwbMainRecord := nil;
    var lAdded := lFile.Add(aStep[2], True);
    if not Supports(lAdded, IwbMainRecord, lRecord) then
      lRecord := (lAdded as IwbContainer).Add(aStep[2], True) as IwbMainRecord;
    lRecord.EditorID := aStep[3];
    lRecord.Add(aStep[4], True).EditValue := aStep[5];
    TestSaveAdd('added' + #9 + aStep[1] + #9 + lRecord.Name + #9 + 'unsaved=' + BoolToStr(esUnsaved in lFile.ElementStates, True));
  end else if lVerb = 'copyinto' then begin
    var lTarget := TestEndSessionFindFile(Files, aStep[4]);
    lTarget.AddCopy(FindRecord(aStep[1], aStep[2], aStep[3]), [cfDeepCopy], wbNoCopyRules);
    TestSaveAdd('copied' + #9 + aStep[4] + #9 + aStep[3] + #9 + 'unsaved=' + BoolToStr(esUnsaved in lTarget.ElementStates, True));
  end else if lVerb = 'language' then begin
    pmuMainPopup(nil);
    var lItem: TMenuItem := nil;
    for var i := 0 to Pred(mniMainLocalizationLanguage.Count) do
      if SameText(StripHotkey(mniMainLocalizationLanguage[i].Caption), aStep[1]) then
        lItem := mniMainLocalizationLanguage[i];
    if not Assigned(lItem) then
      raise Exception.Create('no language ' + aStep[1]);
    lItem.Click;
    TestSaveAdd('language' + #9 + xeContext.Settings.Language);
  end else if lVerb = 'text' then begin
    var lText := FindRecord(aStep[1], aStep[2], aStep[3]).ElementBySignature[StrToSignature(aStep[4])];
    TestSaveAdd('text' + #9 + aStep[1] + #9 + aStep[3] + #9 + IntToStr(lText.StringID) + #9 + lText.EditValue);
  end else if lVerb = 'name' then
    TestSaveAdd('name' + #9 + aStep[1] + #9 + aStep[3] + #9 + FindRecord(aStep[1], aStep[2], aStep[3]).FullName)
  else if lVerb = 'viewedit' then
    TestSaveViewEdit(FindRecord(aStep[1], aStep[2], aStep[3]), aStep[4], aStep[5])
  else if lVerb = 'answer' then
    _TestSave.Answers := _TestSave.Answers + [Copy(aStep, 1, Length(aStep) - 1)]
  else if lVerb = 'atcommit' then begin
    if SameText(aStep[2], 'deny') <> (Length(aStep) = 4) then
      raise Exception.Create('atcommit: deny takes rights, hold takes none');
    _TestSave.AtCommit := _TestSave.AtCommit + [Copy(aStep, 1, Length(aStep) - 1)];
  end
  else if lVerb = 'holdpending' then begin
    var lHeld := 0;
    for var lEntry in xeContext.PendingSaves do
      if SameText(lEntry.psTargetName, aStep[1]) then begin
        TestSaveHold(xeContext.Settings.DataPath + lEntry.psSaveName);
        Inc(lHeld);
      end;
    if lHeld = 0 then
      raise Exception.Create('no pending entry of ' + aStep[1]);
  end else if lVerb = 'choose' then
    TestSaveChoose(aStep)
  else if lVerb = 'release' then
    TestSaveRelease
  else if lVerb = 'misplace' then
    TestSaveMisplace(aStep[1])
  else if lVerb = 'restore' then
    TestSaveRestore
  else if lVerb = 'gesture' then
    TestSaveGesture(aStep[1])
  else if lVerb = 'endsession' then
    TestSaveEndSession
  else if lVerb = 'end' then begin
    if Length(_TestSave.Answers) = 0 then
      _TestSave.Answers := [['none']];
    _TestSave.Gesture := 'end';
    PostMessage(Handle, WM_CLOSE, 0, 0);
    _TestSave.NotBefore := GetTickCount64 + 300;
  end;
end;

procedure TxeTestFormHelper.TestSaveViewEdit(const aRecord: IwbMainRecord; const aField, aText: string);
begin
  DoSetActiveRecord(aRecord);
  var lColumn := High(FrontView.ActiveRecords);
  while (lColumn >= 0) and not aRecord.Equals(FrontView.ActiveRecords[lColumn].Element) do
    Dec(lColumn);
  var lRow: PVirtualNode := nil;
  if lColumn >= 0 then
    for var lNode in FrontView.vstView.Nodes(False) do
      if (lNode.Parent = FrontView.vstView.RootNode) and Assigned(FrontView.ViewCells(lNode)[lColumn].Element) and
         FrontView.ViewCells(lNode)[lColumn].Element.Name.StartsWith(aField) then
        lRow := lNode;
  if not Assigned(lRow) then
    raise Exception.Create('no row ' + aField + ' of ' + aRecord.Name);
  FrontView.vstViewFocusedNode := lRow;
  FrontView.vstView.FocusedColumn := Succ(lColumn);
  pmuViewPopup(nil);
  TestSaveAdd('viewedit' + #9 + aRecord.EditorID + #9 + aField + #9 + 'offered=' + BoolToStr(mniViewEdit.Visible, True));
  _TestSave.EditText := aText;
  try
    mniViewEditClick(nil);
  finally
    _TestSave.EditText := '';
  end;
end;

// menu item, module, the file chosen, the names given one after the other, with a semicolon between them ("-" takes the one suggested)
procedure TxeTestFormHelper.TestSaveChoose(const aStep: TArray<string>);
begin
  var lItem := FindComponent(aStep[1]) as TMenuItem;
  var lNode := FrontNav.FindNodeForElement(TestEndSessionFindFile(Files, aStep[2]));
  FrontNav.vstNav.ClearSelection;
  FrontNav.vstNav.FullyVisible[lNode] := True;
  FrontNav.vstNav.FocusedNode := lNode;
  FrontNav.vstNav.Selected[lNode] := True;
  pmuNavPopup(nil);
  TestSaveAdd('offered' + #9 + lItem.Name + #9 + BoolToStr(lItem.Visible and lItem.Enabled, True));
  _TestSave.Chosen := aStep[3];
  _TestSave.Names := nil;
  if Length(aStep) > 4 then
    _TestSave.Names := aStep[4].Split([';']);
  var lReal := odModule;
  odModule := TTestSaveOpen.Create(nil);
  try
    lItem.Click;
  finally
    odModule.Free;
    odModule := lReal;
  end;
end;

procedure TxeTestFormHelper.TestSaveGesture(const aGesture: string);
begin
  _TestSave.Gesture := aGesture;
  if SameText(aGesture, 'menu') then
    mniMainSave.Click
  else if SameText(aGesture, 'balloon') then
    jbhSaveBalloonClick(nil)
  else if SameText(aGesture, 'ctrls') then begin
    var lFocus := GetFocus;
    if lFocus = 0 then
      lFocus := Handle;
    TestPumpSetCtrl(True);
    PostMessage(lFocus, WM_KEYDOWN, Ord('S'), 0);
    PostMessage(lFocus, WM_KEYUP, Ord('S'), LPARAM($C0000000));
    _TestSave.CtrlDown := True;
    _TestSave.NotBefore := GetTickCount64 + 300;
  end else if SameText(aGesture, 'close') then begin
    PostMessage(Handle, WM_CLOSE, 0, 0);
    _TestSave.NotBefore := GetTickCount64 + 300;
  end else
    raise Exception.Create('unknown gesture ' + aGesture);
  _TestSave.AfterGesture := True;
end;

procedure TxeTestFormHelper.TestSaveEndSession;
begin
  _TestSave.Gesture := 'endsession';
  var lForm := SendMessage(Handle, WM_QUERYENDSESSION, 0, LPARAM(ENDSESSION_LOGOFF));
  var lApplication := SendMessage(Application.Handle, WM_QUERYENDSESSION, 0, LPARAM(ENDSESSION_LOGOFF));
  TestSaveAdd('queryendsession' + #9 + 'form=' + IntToStr(lForm) + #9 + 'application=' + IntToStr(lApplication));
  var lEnding := (lForm <> 0) and (lApplication <> 0);
  SendMessage(Handle, WM_ENDSESSION, WPARAM(lEnding), LPARAM(ENDSESSION_LOGOFF));
  SendMessage(Application.Handle, WM_ENDSESSION, WPARAM(lEnding), LPARAM(ENDSESSION_LOGOFF));
  TestSaveAdd('endsession' + #9 + BoolToStr(lEnding, True));
  _TestSave.AfterGesture := True;
  if lEnding then begin
    if Length(_TestSave.Answers) > 0 then
      TestSaveAdd('# FAILED: the session end left an answer unused');
    _TestSave.Next := Length(_TestSave.Plan);
    _TestSave.ClosingAt := High(UInt64);
    _TestSave.Answers := [['none']];
    _TestSave.AfterGesture := False;
    tmrShutdown.Enabled := True;
  end else
    _TestSave.NotBefore := GetTickCount64 + 300;
end;

procedure TxeTestFormHelper.TestSaveMisplace(const aModule: string);
var
  lGroup : IwbGroupRecord;
begin
  var lFile := TestEndSessionFindFile(Files, aModule);
  var lCell: IwbMainRecord := nil;
  var lDial: IwbMainRecord := nil;
  for var i := 0 to Pred(lFile.RecordCount) do begin
    if (lFile.Records[i].Signature = 'CELL') and not Assigned(lCell) then
      lCell := lFile.Records[i];
    if (lFile.Records[i].Signature = 'DIAL') and not Assigned(lDial) then
      lDial := lFile.Records[i];
  end;
  if not Assigned(lCell) or not Assigned(lDial) or not Assigned(lCell.ChildGroup) or not Assigned(lDial.ChildGroup) then
    raise Exception.Create('no cell and topic with children in ' + aModule);
  _TestSave.MovedFrom := lCell.ChildGroup;
  _TestSave.MovedTo := lDial.ChildGroup;
  for var i := 0 to Pred(_TestSave.MovedFrom.ElementCount) do
    if Supports(_TestSave.MovedFrom.Elements[i], IwbGroupRecord, lGroup) and (lGroup.GroupType = 8) then
      _TestSave.MovedGroup := lGroup;
  if not Assigned(_TestSave.MovedGroup) or not Assigned(_TestSave.MovedFrom.RemoveElement(_TestSave.MovedGroup, True)) then
    raise Exception.Create('no persistent group in ' + aModule);
  _TestSave.MovedTo.AddElement(_TestSave.MovedGroup);
  TestSaveAdd('misplaced' + #9 + aModule + #9 + 'unsaved=' + BoolToStr(esUnsaved in lFile.ElementStates, True));
end;

procedure TxeTestFormHelper.TestSaveRestore;
begin
  if not Assigned(_TestSave.MovedGroup) or not Assigned(_TestSave.MovedTo.RemoveElement(_TestSave.MovedGroup, True)) then
    raise Exception.Create('nothing to restore');
  _TestSave.MovedFrom.AddElement(_TestSave.MovedGroup);
  _TestSave.MovedGroup := nil;
  TestSaveAdd('restored');
end;

procedure TxeTestFormHelper.TestSaveAnswerTimer(Sender: TObject);
begin
  for var i := 0 to Pred(Screen.CustomFormCount) do begin
    var lForm := Screen.CustomForms[i];
    if (lForm = Self) or not lForm.Visible or not (fsModal in lForm.FormState) or (lForm.ModalResult <> mrNone) then
      Continue;
    if lForm = _TestSave.AnsweredForm then
      Continue;
    if lForm is TfrmFileSelect then
      TestSaveAnswerFiles(lForm)
    else if (_TestSave.EditText <> '') and (lForm is TfrmLocalization) then begin
      var lStrings := TfrmLocalization(lForm);
      var lFocused := lStrings.vetStrings.FocusedNode;
      if Assigned(lFocused) and (lFocused.Parent <> lStrings.vetStrings.RootNode) then begin
        TestSaveAdd('strings' + #9 + lStrings.vetStrings.Text[lFocused, 0, False] + #9 + lStrings.vetStrings.Text[lFocused, 1, False] + #9 +
          lStrings.vetStrings.Text[lFocused.Parent, 0, False]);
        lStrings.memoText.Text := _TestSave.EditText;
        lStrings.memoText.Modified := True;
        lStrings.btnSave.Click;
      end else
        TestSaveAdd('strings' + #9 + 'no row');
      lForm.ModalResult := mrOk;
    end else if (_TestSave.EditText <> '') and (lForm is TfrmViewElements) then begin
      var lPage := TfrmViewElements(lForm).pcView.ActivePage;
      for var c := 0 to Pred(lPage.ControlCount) do
        if lPage.Controls[c] is TSynMemo then begin
          var lMemo := TSynMemo(lPage.Controls[c]);
          TestSaveAdd('editor' + #9 + lPage.Caption + #9 + IfThen(lMemo.ReadOnly, 'read only', 'editable') + #9 + lMemo.Text);
          if not lMemo.ReadOnly then begin
            lMemo.Text := _TestSave.EditText;
            lMemo.Modified := True;
          end;
        end;
      lForm.ModalResult := mrOk;
    end else if (Length(_TestSave.Names) > 0) and lForm.ClassNameIs('TInputQueryForm') then begin
      for var c := 0 to Pred(lForm.ControlCount) do
        if lForm.Controls[c] is TCustomEdit then begin
          TestSaveAdd('asked' + #9 + lForm.Caption + #9 + TCustomEdit(lForm.Controls[c]).Text + #9 + _TestSave.Names[0]);
          if _TestSave.Names[0] <> '-' then
            TCustomEdit(lForm.Controls[c]).Text := _TestSave.Names[0];
        end;
      Delete(_TestSave.Names, 0, 1);
      lForm.ModalResult := mrOk;
    end else begin
      TestSaveAdd('modal' + #9 + lForm.ClassName + #9 + lForm.Caption);
      lForm.ModalResult := mrOk;
    end;
    Exit;
  end;
end;

procedure TxeTestFormHelper.TestSaveAnswerFiles(aForm: TCustomForm);
begin
  var lDialog := TfrmFileSelect(aForm);
  var lAnswer: TArray<string> := nil;
  if Length(_TestSave.Answers) > 0 then begin
    lAnswer := _TestSave.Answers[0];
    Delete(_TestSave.Answers, 0, 1);
  end else begin
    TestSaveAdd('# FAILED: unscripted dialog');
    lAnswer := ['none'];
    xeContext.Settings.DontSave := True;
  end;
  _TestSave.AnsweredForm := aForm;
  for var i := 1 to High(lAnswer) do
    if SameText(lAnswer[i], 'backup=on') then
      lDialog.cbBackup.Checked := True
    else if SameText(lAnswer[i], 'backup=off') then
      lDialog.cbBackup.Checked := False
    else if lAnswer[i].StartsWith('uncheck=', True) then begin
      var lIndex := lDialog.CheckListBox1.Items.IndexOf(lAnswer[i].Substring(8));
      if lIndex < 0 then
        TestSaveAdd('# FAILED: not listed: ' + lAnswer[i])
      else
        lDialog.CheckListBox1.Checked[lIndex] := False;
    end else
      TestSaveAdd('# FAILED: unknown answer option ' + lAnswer[i]);
  TestSaveAdd('dialog' + #9 + string.Join(' ', lAnswer) + #9 + 'listed=' + TestSaveNames(lDialog.CheckListBox1, True) + '|' +
    TestSaveNames(lDialog.CheckListBox1, False) + #9 + 'backup=' + BoolToStr(lDialog.cbBackup.Checked, True));
  if SameText(lAnswer[0], 'ok') then
    lDialog.btnOK.Click
  else if SameText(lAnswer[0], 'none') then begin
    lDialog.SelectNone1.Click;
    lDialog.btnOK.Click;
  end else if SameText(lAnswer[0], 'escape') then begin
    lDialog.CheckListBox1.SetFocus;
    TestSaveAdd('escape' + #9 + 'listfocused=' + BoolToStr(lDialog.CheckListBox1.Focused, True));
    PostMessage(lDialog.CheckListBox1.Handle, WM_KEYDOWN, VK_ESCAPE, 0);
    PostMessage(lDialog.CheckListBox1.Handle, WM_KEYUP, VK_ESCAPE, LPARAM($C0000000));
  end else if SameText(lAnswer[0], 'closebox') then
    PostMessage(lDialog.Handle, WM_SYSCOMMAND, SC_CLOSE, 0)
  else begin
    TestSaveAdd('# FAILED: unknown answer ' + lAnswer[0]);
    lDialog.ModalResult := mrCancel;
  end;
end;

procedure TxeTestFormHelper.TestSaveCaller(const aCaller: string);
begin
  if xeTestSwitches.Save then
    _TestSave.Caller := aCaller;
end;

procedure TxeTestFormHelper.TestSaveEnter(aSilent, aShowMessageIfNothing: Boolean);
begin
  if not xeTestSwitches.Save then
    Exit;
  Inc(_TestSave.Sequence);
  _TestSave.Stack := _TestSave.Stack + [_TestSave.Sequence];
  TestSaveAdd('invocation' + #9 + IntToStr(_TestSave.Sequence) + #9 + 'depth=' + IntToStr(Length(_TestSave.Stack)) + #9 +
    'caller=' + IfThen(_TestSave.Caller <> '', _TestSave.Caller, '-') + #9 + 'gesture=' + IfThen(_TestSave.Gesture <> '', _TestSave.Gesture, '-') + #9 +
    'silent=' + BoolToStr(aSilent, True) + #9 + 'showifnothing=' + BoolToStr(aShowMessageIfNothing, True));
  _TestSave.Caller := '';
  _TestSave.Gesture := '';
end;

procedure TxeTestFormHelper.TestSaveArrival(const aWhat: string);
begin
  if xeTestSwitches.Save then
    TestSaveAdd('arrival' + #9 + aWhat + #9 + 'loaders=' + IntToStr(LoadersRunning) + #9 + 'files=' + IntToStr(Length(Files)));
end;

procedure TxeTestFormHelper.TestSaveListed(aList: Vcl.CheckLst.TCheckListBox; aBackup: Boolean);
begin
  if not xeTestSwitches.Save then
    Exit;
  TestSaveAdd('checked' + #9 + IntToStr(_TestSave.Stack[High(_TestSave.Stack)]) + #9 + TestSaveNames(aList, True) + '|' + TestSaveNames(aList, False) + #9 +
    'backup=' + BoolToStr(aBackup, True) + #9 + 'dontbackup=' + BoolToStr(xeContext.Settings.DontBackup, True));
end;

procedure TxeTestFormHelper.TestSaveWritten(const aName: string; const aWrite: TwbSaveWrite);
begin
  if not xeTestSwitches.Save then
    Exit;
  var lSeq := _TestSave.Stack[High(_TestSave.Stack)];
  TestSaveAdd('write' + #9 + IntToStr(lSeq) + #9 + aName + #9 + 'saved=' + BoolToStr(aWrite.Saved, True) + #9 + 'failed=' + BoolToStr(aWrite.Failed, True) + #9 +
    'commit=' + BoolToStr(aWrite.Commit, True) + #9 + 'needsrename=' + BoolToStr(aWrite.NeedsRename, True) + #9 + 'direct=' + BoolToStr(aWrite.TryDirectRename, True) + #9 +
    'save=' + aWrite.SaveName + #9 + 'target=' + aWrite.TargetName);
  TestSavePending('afterwrite', lSeq);
  for var i := High(_TestSave.AtCommit) downto Low(_TestSave.AtCommit) do
    if SameText(_TestSave.AtCommit[i][0], aName) then begin
      var lPath := xeContext.Settings.DataPath + aWrite.SaveName;
      if SameText(_TestSave.AtCommit[i][1], 'hold') then
        TestSaveHold(lPath)
      else if SameText(_TestSave.AtCommit[i][1], 'deny') then
        TestSaveDeny(lPath, xeContext.Settings.DataPath + aWrite.TargetName, _TestSave.AtCommit[i][2])
      else
        TestSaveAdd('# FAILED: unknown atcommit action ' + _TestSave.AtCommit[i][1]);
      Delete(_TestSave.AtCommit, i, 1);
    end;
  _TestSave.CommitFailed := False;
end;

procedure TxeTestFormHelper.TestSaveCommitFailed;
begin
  if xeTestSwitches.Save then
    _TestSave.CommitFailed := True;
end;

procedure TxeTestFormHelper.TestSaveCommitted(const aName: string; const aWrite: TwbSaveWrite);
begin
  if not xeTestSwitches.Save then
    Exit;
  var lSeq := _TestSave.Stack[High(_TestSave.Stack)];
  if aWrite.Commit then
    TestSaveAdd('commit' + #9 + IntToStr(lSeq) + #9 + aName + #9 + 'result=' + BoolToStr(not _TestSave.CommitFailed, True));
  TestSavePending('aftercommit', lSeq);
end;

procedure TxeTestFormHelper.TestSaveRaised(aError: Exception);
begin
  if xeTestSwitches.Save then
    TestSaveAdd('raised' + #9 + IntToStr(_TestSave.Stack[High(_TestSave.Stack)]) + #9 + aError.ClassName + #9 + aError.Message);
end;

procedure TxeTestFormHelper.TestSaveLeave(aResult: TwbSaveResult);
begin
  if not xeTestSwitches.Save then
    Exit;
  var lSeq := _TestSave.Stack[High(_TestSave.Stack)];
  Delete(_TestSave.Stack, High(_TestSave.Stack), 1);
  if Length(_TestSave.Stack) = 0 then
    _TestSave.AnsweredForm := nil;
  TestSaveAdd('end' + #9 + IntToStr(lSeq) + #9 + 'result=' + GetEnumName(TypeInfo(TwbSaveResult), Ord(aResult)));
  try
    for var i := Low(Files) to High(Files) do
      TestSaveAdd('unsaved' + #9 + IntToStr(lSeq) + #9 + Files[i].FileName + #9 + BoolToStr(esUnsaved in Files[i].ElementStates, True));
    TestSavePending('end', lSeq);
    TestSaveDisk(lSeq);
  except
    on E: Exception do
      TestSaveAdd('# FAILED: the end of a save: ' + E.ClassName + ': ' + E.Message);
  end;
  _TestSave.NotBefore := GetTickCount64 + 100;
end;

procedure TxeTestFormHelper.DoTestDeltaPatchStart;
var
  lMaster : IwbFile;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  CheckResult := 2;
  TestHost.TestDeltaPatchLines := TStringList.Create;
  TestHost.TestDeltaPatchLines.Add('# xEdit delta patch probe');
  TestHost.TestDeltaPatchLines.Add('# ' + xeApplicationTitle);
  TestHost.TestDeltaPatchLines.Add('# master = ' + xeTestSwitches.DeltaPatchMaster + ', newer = ' + xeTestSwitches.DeltaPatchNewer +
    ', name = ' + xeTestSwitches.DeltaPatchName + ', hide = ' + xeTestSwitches.DeltaPatchHide + ', hide record = ' + xeTestSwitches.DeltaPatchHideRecord);
  if xeTestSwitches.DeltaPatchCompareTo <> '' then
    TestHost.TestDeltaPatchLines.Add('# compare to = ' + xeTestSwitches.DeltaPatchCompareTo);
  TestHost.TestDeltaPatchLines.Add('# Columns, tab separated: what / when / name / states');
  if xeTestSwitches.DeltaPatchClicks <> '' then begin
    UseLatestCommonDialogs := False;
    Application.OnException := TestDeltaPatchClickException;
    TestHost.TestDeltaPatchClickIndex := -1;
    TestHost.TestDeltaPatchClickAnswer := TTimer.Create(Self);
    TestHost.TestDeltaPatchClickAnswer.Interval := 200;
    TestHost.TestDeltaPatchClickAnswer.OnTimer := TestDeltaPatchClickAnswerTimer;
    TestHost.TestDeltaPatchClickAnswer.Enabled := True;
  end;
  try
    lMaster := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, xeTestSwitches.DeltaPatchMaster) then
        lMaster := Files[i];
    if not Assigned(lMaster) then
      raise Exception.Create('no module ' + xeTestSwitches.DeltaPatchMaster);
    if xeTestSwitches.DeltaPatchCompareTo <> '' then begin
      TestHost.TestDeltaPatchComparing := True;
      DoCompareTo(lMaster, xeTestSwitches.DeltaPatchCompareTo);
      if xeContext.LoaderDone then begin
        TestHost.TestDeltaPatchComparing := False;
        raise Exception.Create('the compare load of ' + xeTestSwitches.DeltaPatchCompareTo + ' did not start');
      end;
      Exit;
    end;
    TestDeltaPatchLoad(lMaster);
  except
    on E: Exception do begin
      AddMessage('[Test Delta Patch] FAILED: ' + E.ClassName + ': ' + E.Message);
      TestHost.TestDeltaPatchLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      TestDeltaPatchWrite;
    end;
  end;
end;

procedure TxeTestFormHelper.TestDeltaPatchSecondTimer(Sender: TObject);
var
  lTarget : string;
begin
  TestHost.TestDeltaPatchTimer.Enabled := False;
  try
    lTarget := xeContext.Settings.DataPath + xeTestSwitches.DeltaPatchName + '2.esu';
    if FileExists(lTarget) then
      raise Exception.Create(lTarget + ' already exists');
    if not CopyFile(PChar(xeTestSwitches.DeltaPatchSecond), PChar(lTarget), True) then
      RaiseLastOSError;
    TestHost.TestDeltaPatchLines.Add('# second delta patch file = ' + lTarget);
    FrontNav.vstNav.PopupMenu := nil;
    bnMainMenu.Enabled := False;
    xeContext.LoaderDone := False;
    xeContext.LoaderError := False;
    DoSetActiveRecord(nil);
    mniNavFilterRemoveClick(Self);
    wbStartTime := Now;
    pgMain.ActivePage := tbsMessages;
    TLoaderThread.Create(lTarget, TestHost.TestDeltaPatchMasterFile, [fsIsDeltaPatch]);
    if xeTestSwitches.DeltaPatchClose then
      TestDeltaPatchClose;
  except
    on E: Exception do begin
      AddMessage('[Test Delta Patch] FAILED: ' + E.ClassName + ': ' + E.Message);
      TestHost.TestDeltaPatchLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      TestDeltaPatchWrite;
    end;
  end;
end;

procedure TxeTestFormHelper.TestDeltaPatchCancelTimer(Sender: TObject);
begin
  if not Assigned(TestHost.TestDeltaPatchLines) then begin
    TestHost.TestDeltaPatchTimer.Enabled := False;
    Exit;
  end;
  if not TestHost.TestDeltaPatchCancelled then begin
    if SameText(wbCurrentAction, 'Applying Filter') then begin
      AddMessage('[Test Delta Patch] cancelling the delta patch while "' + wbCurrentAction + '" runs');
      TestHost.TestDeltaPatchLines.Add('# cancelled while: ' + wbCurrentAction);
      TestHost.TestDeltaPatchCancelled := True;
      wbForceTerminate := True;
    end;
  end else if not SameText(wbCurrentAction, 'Applying Filter') and not SameText(wbCurrentAction, 'Creating Delta Patch') then begin
    TestHost.TestDeltaPatchTimer.Enabled := False;
    wbForceTerminate := False;
    DoTestDeltaPatchReport;
  end;
end;

procedure TxeTestFormHelper.DoTestDeltaPatchReport;

  procedure AddTree(const aContainer: IwbContainer; aDepth: Integer);
  var
    lGroup  : IwbGroupRecord;
    lRecord : IwbMainRecord;
  begin
    for var i := 0 to Pred(aContainer.ElementCount) do
      if Supports(aContainer.Elements[i], IwbGroupRecord, lGroup) then begin
        TestHost.TestDeltaPatchLines.Add('patchtree' + #9 + IntToStr(aDepth) + #9 + 'GRUP' + #9 + IntToStr(lGroup.GroupType) + #9 +
          IntToHex(lGroup.GroupLabel, 8));
        AddTree(lGroup, Succ(aDepth));
      end else if Supports(aContainer.Elements[i], IwbMainRecord, lRecord) then
        TestHost.TestDeltaPatchLines.Add('patchtree' + #9 + IntToStr(aDepth) + #9 + string(lRecord.Signature) + #9 +
          IntToHex(lRecord.LoadOrderFormID.ToCardinal, 8) + #9 + 'flags=' + IntToHex(lRecord.Flags._Flags, 8) + #9 + lRecord.EditorID);
  end;

var
  lRecord : IwbMainRecord;
  lStream : TMemoryStream;
begin
  if not Assigned(TestHost.TestDeltaPatchLines) then
    Exit;
  if TestHost.TestDeltaPatchClicking then
    Exit;
  if TestHost.TestDeltaPatchComparing then begin
    TestHost.TestDeltaPatchComparing := False;
    try
      if xeContext.LoaderError or wbForceTerminate then
        raise Exception.Create('the compare load failed or was cancelled');
      var lCopy: IwbFile := nil;
      for var i := High(Files) downto Low(Files) do
        if (fsIsCompareLoad in Files[i].FileStates) and not (fsIsDeltaPatch in Files[i].FileStates) and
           Assigned(Files[i].CompareToFile) and SameText(Files[i].CompareToFile.FileName, xeTestSwitches.DeltaPatchMaster) then begin
          lCopy := Files[i];
          Break;
        end;
      if not Assigned(lCopy) then
        raise Exception.Create('no compare copy of ' + xeTestSwitches.DeltaPatchMaster + ' is loaded');
      TestHost.TestDeltaPatchLines.Add('# the delta patch is loaded against the compare copy ' + lCopy.FileName);
      TestDeltaPatchLoad(lCopy);
    except
      on E: Exception do begin
        AddMessage('[Test Delta Patch] FAILED: ' + E.ClassName + ': ' + E.Message);
        TestHost.TestDeltaPatchLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
        TestDeltaPatchWrite;
      end;
    end;
    Exit;
  end;
  if (xeTestSwitches.DeltaPatchSecond <> '') and not TestHost.TestDeltaPatchSecondDone then begin
    TestHost.TestDeltaPatchSecondDone := True;
    TestHost.TestDeltaPatchLines.Add('# the first delta patch load failed: ' + BoolToStr(xeContext.LoaderError, True) +
      '; the second follows');
    TestHost.TestDeltaPatchTimer := TTimer.Create(Self);
    TestHost.TestDeltaPatchTimer.Interval := 50;
    TestHost.TestDeltaPatchTimer.OnTimer := TestDeltaPatchSecondTimer;
    TestHost.TestDeltaPatchTimer.Enabled := True;
    Exit;
  end;
  try
    if xeContext.LoaderError then
      raise Exception.Create('the delta patch load failed');
    TestDeltaPatchStates('after');
    var lFound := False;
    for var i := Low(Files) to High(Files) do
      if fsIsDeltaPatch in Files[i].FileStates then begin
        lFound := True;
        TestHost.TestDeltaPatchLines.Add('patch' + #9 + Files[i].FileName + #9 + 'records ' + IntToStr(Files[i].RecordCount));
        if (xeTestSwitches.DeltaPatchCompareTo <> '') and Assigned(Files[i].CompareToFile) then
          TestHost.TestDeltaPatchLines.Add('patchmaster' + #9 + Files[i].CompareToFile.FileName);
        for var j := 0 to Pred(Files[i].RecordCount) do begin
          lRecord := Files[i].Records[j];
          TestHost.TestDeltaPatchLines.Add('patchrecord' + #9 + string(lRecord.Signature) + #9 + IntToHex(lRecord.LoadOrderFormID.ToCardinal, 8) + #9 +
            'deleted=' + BoolToStr(lRecord.IsDeleted, True) + #9 + lRecord.EditorID);
        end;
        AddTree(Files[i], 0);
        for var lInfo in LOOTPluginInfos do
          TestHost.TestDeltaPatchLines.Add('loot' + #9 + lInfo.Plugin + #9 + IntToHex(lInfo.CRC32, 8) + #9 + 'itm=' + IntToStr(lInfo.ITM));
        lStream := TMemoryStream.Create;
        try
          Files[i].WriteToStream(lStream, rmNo);
          Files[i].SetElementState(esUnsaved, True);
          TestHost.TestDeltaPatchLines.Add('patchbytes' + #9 + IntToStr(lStream.Size) + #9 + IntToHex(TwbHash.XXH64(lStream.Memory, lStream.Size), 16));
          if xeTestSwitches.DeltaPatchSave <> '' then begin
            lStream.SaveToFile(xeTestSwitches.DeltaPatchSave);
            TestHost.TestDeltaPatchLines.Add('patchsaved' + #9 + xeTestSwitches.DeltaPatchSave);
          end;
        finally
          lStream.Free;
        end;
      end;
    if not lFound then
      raise Exception.Create('no delta patch file is loaded');
    if xeTestSwitches.DeltaPatchCompareTo <> '' then begin
      var lPaired := False;
      for var i := Low(Files) to High(Files) do
        if (fsIsDeltaPatch in Files[i].FileStates) and Assigned(Files[i].CompareToFile) and
           Files[i].CompareToFile.Equals(TestHost.TestDeltaPatchMasterFile) then
          lPaired := True;
      if not lPaired then
        raise Exception.Create('no delta patch is loaded against the compare copy');
    end;
    if xeTestSwitches.DeltaPatchMenus then
      TestDeltaPatchMenus;
    if xeTestSwitches.DeltaPatchClicks <> '' then begin
      TestDeltaPatchClickStart;
      Exit;
    end;
    CheckResult := 0;
  except
    on E: Exception do begin
      AddMessage('[Test Delta Patch] FAILED: ' + E.ClassName + ': ' + E.Message);
      TestHost.TestDeltaPatchLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
    end;
  end;
  TestDeltaPatchWrite;
end;

procedure TxeTestFormHelper.DoTestMerge;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := not xeTestSwitches.KeepEditWarn;
  CheckResult := 2;
  TestHost.TestMergeLines := TStringList.Create;
  TestHost.TestMergeLines.Add('# xEdit merge into master probe');
  TestHost.TestMergeLines.Add('# ' + xeApplicationTitle);
  TestHost.TestMergeLines.Add('# source = ' + xeTestSwitches.MergeSource + ', target = ' + xeTestSwitches.MergeTarget + ', out = ' + xeTestSwitches.MergeOut);
  TestHost.TestMergeLines.Add('# Columns, tab separated: what / details');
  TestHost.TestMergeTimer := TTimer.Create(Self);
  TestHost.TestMergeTimer.Interval := 500;
  TestHost.TestMergeTimer.OnTimer := TestMergeRunTimer;
  TestHost.TestMergeTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestMergeRunTimer(Sender: TObject);

  function OwnRecords(const aFile: IwbFile): Integer;
  begin
    Result := 0;
    var lLayout := xeContext.SlotLayout;
    for var i := 0 to Pred(aFile.RecordCount) do
      if aFile.Records[i].LoadOrderFormID.FileID[lLayout] = aFile.LoadOrderFileID then
        Inc(Result);
  end;

  procedure AddTree(const aContainer: IwbContainer; aDepth: Integer);
  var
    lGroup  : IwbGroupRecord;
    lRecord : IwbMainRecord;
  begin
    for var i := 0 to Pred(aContainer.ElementCount) do
      if Supports(aContainer.Elements[i], IwbGroupRecord, lGroup) then begin
        TestHost.TestMergeLines.Add('targettree' + #9 + IntToStr(aDepth) + #9 + 'GRUP' + #9 + IntToStr(lGroup.GroupType) + #9 +
          IntToHex(lGroup.GroupLabel, 8));
        AddTree(lGroup, Succ(aDepth));
      end else if Supports(aContainer.Elements[i], IwbMainRecord, lRecord) then
        TestHost.TestMergeLines.Add('targettree' + #9 + IntToStr(aDepth) + #9 + string(lRecord.Signature) + #9 +
          IntToHex(lRecord.LoadOrderFormID.ToCardinal, 8) + #9 + 'flags=' + IntToHex(lRecord.Flags._Flags, 8) + #9 + lRecord.EditorID);
  end;

var
  lSource : IwbFile;
  lTarget : IwbFile;
  lNode   : PVirtualNode;
  lBefore : Integer;
  lGroups : Integer;
  lStream : TMemoryStream;
begin
  TestHost.TestMergeTimer.Enabled := False;
  try
    lSource := nil;
    lTarget := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, xeTestSwitches.MergeSource) then
        lSource := Files[i]
      else if SameText(Files[i].FileName, xeTestSwitches.MergeTarget) then
        lTarget := Files[i];
    if not Assigned(lSource) or not Assigned(lTarget) then
      raise Exception.Create(xeTestSwitches.MergeSource + ' and ' + xeTestSwitches.MergeTarget + ' must both be loaded');
    TestHost.TestMergeTarget := lTarget;
    TestHost.TestMergeLines.Add('source' + #9 + lSource.FileName + #9 + 'records ' + IntToStr(lSource.RecordCount) + #9 +
      'own ' + IntToStr(OwnRecords(lSource)));
    TestHost.TestMergeLines.Add('target' + #9 + lTarget.FileName + #9 + 'records ' + IntToStr(lTarget.RecordCount));

    TestHost.TestMergeAnswer := TTimer.Create(Self);
    TestHost.TestMergeAnswer.Interval := 100;
    TestHost.TestMergeAnswer.OnTimer := TestMergeAnswerTimer;
    TestHost.TestMergeAnswer.Enabled := True;

    lNode := FrontNav.FindNodeForElement(lSource);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + lSource.FileName);
    FrontNav.vstNav.ClearSelection;
    FrontNav.vstNav.Selected[lNode] := True;
    FrontNav.vstNav.FocusedNode := lNode;
    lBefore := OwnRecords(lSource);
    mniNavRenumberFormIDsFromClick(mniNavRenumberFormIDsInject);
    if TestHost.TestMergeNotOffered then
      raise Exception.Create(lTarget.FileName + ' was not offered by the inject''s module picker');
    TestHost.TestMergeLines.Add('inject' + #9 + 'own records before ' + IntToStr(lBefore) + ', after ' + IntToStr(OwnRecords(lSource)));
    FrontNav.vstNav.ClearSelection;
    lGroups := 0;
    if xeContext.GameDefObj.IsMorrowind then begin
      for var i := 0 to Pred(lSource.ElementCount) do
        if Supports(lSource.Elements[i], IwbGroupRecord) then begin
          Inc(lGroups);
          TestHost.TestMergeLines.Add('selected' + #9 + lSource.Elements[i].Name);
        end;
      if lGroups = 0 then
        TestHost.TestMergeLines.Add('copy' + #9 + 'no top level group in ' + lSource.FileName + ', nothing to copy');
      lNode := FrontNav.FindNodeForElement(lSource);
      if not Assigned(lNode) then
        raise Exception.Create('no nav node for ' + lSource.FileName);
      FrontNav.vstNav.Selected[lNode] := True;
      FrontNav.vstNav.FocusedNode := lNode;
      pmuNavPopup(nil);
      if not mniNavMergeIntoMaster.Visible then
        raise Exception.Create('Merge into master is not offered on ' + lSource.FileName);
      for var lInfo in xeContext.ModuleList.ModulesByLoadOrder(False) do
        Include(lInfo.miFlags, mfTagged);
      TestHost.TestMergeLines.Add('stale' + #9 + 'every module tagged before the command');
      mniNavMergeIntoMaster.Click;
      TestHost.TestMergeAnswer.Enabled := False;
      if TestHost.TestMergeNotOffered then
        raise Exception.Create(lTarget.FileName + ' was not offered by the merge''s module picker');
    end else begin
      for var i := 0 to Pred(lSource.ElementCount) do
        if Supports(lSource.Elements[i], IwbGroupRecord) then begin
          lNode := FrontNav.FindNodeForElement(lSource.Elements[i]);
          if not Assigned(lNode) then
            raise Exception.Create('no nav node for ' + lSource.Elements[i].Name);
          FrontNav.vstNav.Selected[lNode] := True;
          if lGroups = 0 then
            FrontNav.vstNav.FocusedNode := lNode;
          Inc(lGroups);
          TestHost.TestMergeLines.Add('selected' + #9 + lSource.Elements[i].Name);
        end;
      if lGroups > 0 then
        mniNavCopyIntoClick(mniNavDeepCopyAsOverrideWithOverwriting)
      else
        TestHost.TestMergeLines.Add('copy' + #9 + 'no top level group in ' + lSource.FileName + ', nothing to copy');
      TestHost.TestMergeAnswer.Enabled := False;
      if TestHost.TestMergeNotOffered then
        raise Exception.Create(lTarget.FileName + ' was not offered by the copy''s module picker');
    end;

    TestHost.TestMergeLines.Add('target' + #9 + lTarget.FileName + #9 + 'records ' + IntToStr(lTarget.RecordCount) + #9 +
      'masters ' + IntToStr(lTarget.MasterCount[True]));
    AddTree(lTarget, 0);
    lStream := TMemoryStream.Create;
    try
      lTarget.WriteToStream(lStream, rmNo);
      lTarget.SetElementState(esUnsaved, True);
      lStream.SaveToFile(xeTestSwitches.MergeOut);
      TestHost.TestMergeLines.Add('merged' + #9 + xeTestSwitches.MergeOut + #9 + IntToStr(lStream.Size) + #9 +
        IntToHex(TwbHash.XXH64(lStream.Memory, lStream.Size), 16));
    finally
      lStream.Free;
    end;
    CheckResult := 0;
  except
    on E: Exception do begin
      AddMessage('[Test Merge] FAILED: ' + E.ClassName + ': ' + E.Message);
      TestHost.TestMergeLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
    end;
  end;
  if Assigned(TestHost.TestMergeAnswer) then
    TestHost.TestMergeAnswer.Enabled := False;
  TestMergeWrite;
end;

procedure TxeTestFormHelper.TestMergeAnswerTimer(Sender: TObject);
var
  lForm   : TCustomForm;
  lResult : TModalResult;
  lText   : string;

  function HasButton(aOwner: TComponent; aResult: TModalResult): Boolean;
  begin
    Result := False;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if (aOwner.Components[i] is TButton) and (TButton(aOwner.Components[i]).ModalResult = aResult) then
        Exit(True);
      if HasButton(aOwner.Components[i], aResult) then
        Exit(True);
    end;
  end;

  procedure CollectText(aOwner: TComponent);
  begin
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        lText := lText + ' ' + TLabel(aOwner.Components[i]).Caption;
      CollectText(aOwner.Components[i]);
    end;
  end;

begin
  if not Assigned(TestHost.TestMergeLines) then
    Exit;
  lForm := nil;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := Screen.CustomForms[i];
      Break;
    end;
  if not Assigned(lForm) then
    Exit;
  lText := '';
  CollectText(lForm);
  lResult := mrNone;
  if lForm is TfrmModuleSelect then begin
    var lOffered := False;
    var lNames := '';
    for var lInfo in TfrmModuleSelect(lForm).AllModules do begin
      if lInfo = PwbModuleInfo(TestHost.TestMergeTarget.ModuleInfo) then
        lOffered := True;
      lNames := lNames + IfThen(lNames = '', '', ',') + lInfo.miName;
    end;
    if xeContext.GameDefObj.IsMorrowind then begin
      TestHost.TestMergeLines.Add('offered' + #9 + lNames);
      var lChecked := '';
      for var lInfo in TfrmModuleSelect(lForm).AllModules do
        if TfrmModuleSelect(lForm).SelectFlag in lInfo.miFlags then
          lChecked := lChecked + IfThen(lChecked = '', '', ',') + lInfo.miName;
      TestHost.TestMergeLines.Add('prechecked' + #9 + lChecked);
    end;
    if lOffered then begin
      Include(PwbModuleInfo(TestHost.TestMergeTarget.ModuleInfo).miFlags, mfTagged);
      lResult := mrOk;
    end else begin
      TestHost.TestMergeNotOffered := True;
      lResult := mrCancel;
    end;
  end else if HasButton(lForm, mrYesToAll) then
    lResult := mrYesToAll
  else if HasButton(lForm, mrYes) then
    lResult := mrYes
  else if HasButton(lForm, mrOk) then
    lResult := mrOk;
  if lResult = mrNone then
    Exit;
  lText := lText.Replace(#13, ' ').Replace(#10, ' ');
  if Length(lText) > 300 then
    lText := Copy(lText, 1, 300) + '...';
  TestHost.TestMergeLines.Add('answer' + #9 + lForm.Caption + #9 + IntToStr(lResult) + #9 + lText.Trim);
  lForm.ModalResult := lResult;
end;

procedure TxeTestFormHelper.TestMergeWrite;
var
  lTmp : string;
begin
  try
    TestHost.TestMergeLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.MergeFile + '.partial';
    TestHost.TestMergeLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.MergeFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    FreeAndNil(TestHost.TestMergeLines);
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.DoTestMergedPatch;
begin
  xeContext.Settings.DontSave := True;
  CheckResult := 2;
  TestHost.TestMergedPatchLines := TStringList.Create;
  TestHost.TestMergedPatchLines.Add('# xEdit create merged patch probe');
  TestHost.TestMergedPatchLines.Add('# ' + xeApplicationTitle);
  TestHost.TestMergedPatchLines.Add('# name = ' + xeTestSwitches.MergedPatchName + ', out = ' + xeTestSwitches.MergedPatchOut +
    ', answer = ' + xeTestSwitches.MergedPatchAnswer);
  TestHost.TestMergedPatchLines.Add('# Columns, tab separated: what / details');
  TestHost.TestMergedPatchTimer := TTimer.Create(Self);
  TestHost.TestMergedPatchTimer.Interval := 500;
  TestHost.TestMergedPatchTimer.OnTimer := TestMergedPatchRunTimer;
  TestHost.TestMergedPatchTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestMergedPatchRunTimer(Sender: TObject);
begin
  TestHost.TestMergedPatchTimer.Enabled := False;
  try
    for var i := Low(Files) to High(Files) do
      TestHost.TestMergedPatchLines.Add('file' + #9 + IntToStr(i) + #9 + IntToStr(Files[i].LoadOrder) + #9 + Files[i].FileName);
    var lContextFiles := xeContext.Files;
    for var i := Low(lContextFiles) to High(lContextFiles) do
      TestHost.TestMergedPatchLines.Add('contextfile' + #9 + IntToStr(i) + #9 + IntToStr(lContextFiles[i].LoadOrder) + #9 +
        lContextFiles[i].FileName);
    TestHost.TestMergedPatchLines.Add('allowinternaledit' + #9 + 'before' + #9 + BoolToStr(xeContext.Settings.AllowInternalEdit, True));
    TestHost.TestMergedPatchFileCount := Length(Files);
    TestHost.TestMergedPatchMessages := mmoMessages.Lines.Count;

    TestHost.TestMergedPatchAnswer := TTimer.Create(Self);
    TestHost.TestMergedPatchAnswer.Interval := 100;
    TestHost.TestMergedPatchAnswer.OnTimer := TestMergedPatchAnswerTimer;
    TestHost.TestMergedPatchAnswer.Enabled := True;

    mniNavCreateMergedPatchClick(mniNavCreateMergedPatch);

    TestHost.TestMergedPatchAnswer.Enabled := False;
    TestHost.TestMergedPatchLines.Add('allowinternaledit' + #9 + 'after' + #9 + BoolToStr(xeContext.Settings.AllowInternalEdit, True));
    TestHost.TestMergedPatchTimer.OnTimer := TestMergedPatchReportTimer;
    TestHost.TestMergedPatchTimer.Interval := 2000;
    TestHost.TestMergedPatchTimer.Enabled := True;
  except
    on E: Exception do begin
      AddMessage('[Test Merged Patch] FAILED: ' + E.ClassName + ': ' + E.Message);
      TestHost.TestMergedPatchLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      if Assigned(TestHost.TestMergedPatchAnswer) then
        TestHost.TestMergedPatchAnswer.Enabled := False;
      TestMergedPatchWrite;
    end;
  end;
end;

procedure TxeTestFormHelper.TestMergedPatchAnswerTimer(Sender: TObject);
var
  lForm   : TCustomForm;
  lResult : TModalResult;
  lText   : string;
  lExtra  : string;

  function HasButton(aOwner: TComponent; aResult: TModalResult): Boolean;
  begin
    Result := False;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if (aOwner.Components[i] is TButton) and (TButton(aOwner.Components[i]).ModalResult = aResult) then
        Exit(True);
      if HasButton(aOwner.Components[i], aResult) then
        Exit(True);
    end;
  end;

  procedure CollectText(aOwner: TComponent);
  begin
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        lText := lText + ' ' + TLabel(aOwner.Components[i]).Caption;
      CollectText(aOwner.Components[i]);
    end;
  end;

  function FindEdit(aOwner: TComponent): TEdit;
  begin
    Result := nil;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TEdit then
        Exit(TEdit(aOwner.Components[i]));
      Result := FindEdit(aOwner.Components[i]);
      if Assigned(Result) then
        Exit;
    end;
  end;

begin
  if not Assigned(TestHost.TestMergedPatchLines) then
    Exit;
  lForm := nil;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := Screen.CustomForms[i];
      Break;
    end;
  if not Assigned(lForm) then
    Exit;
  lText := '';
  lExtra := '';
  CollectText(lForm);
  lResult := mrNone;
  Inc(TestHost.TestMergedPatchAnswers);
  if TestHost.TestMergedPatchAnswers > 10 then begin
    lResult := mrCancel;
    lExtra := 'too many dialogs, cancelled';
  end else if SameText(lForm.Caption, 'New Module File') then begin
    var lEdit := FindEdit(lForm);
    if Assigned(lEdit) then begin
      lExtra := 'offered: ' + lEdit.Text;
      lEdit.Text := xeTestSwitches.MergedPatchName;
      lExtra := lExtra + ' entered: ' + lEdit.Text;
    end;
    lResult := mrOk;
  end else if HasButton(lForm, mrYes) then begin
    if SameText(xeTestSwitches.MergedPatchAnswer, 'no') then
      lResult := mrNo
    else
      lResult := mrYes;
  end else if HasButton(lForm, mrOk) then
    lResult := mrOk;
  if lResult = mrNone then
    Exit;
  lText := lText.Replace(#13, ' ').Replace(#10, ' ');
  if Length(lText) > 300 then
    lText := Copy(lText, 1, 300) + '...';
  TestHost.TestMergedPatchLines.Add('answer' + #9 + lForm.Caption + #9 + IntToStr(lResult) + #9 + lText.Trim + #9 + lExtra);
  lForm.ModalResult := lResult;
end;

procedure TxeTestFormHelper.TestMergedPatchReportTimer(Sender: TObject);

  procedure AddElements(const aElement: IwbElement; aDepth: Integer);
  var
    lContainer : IwbContainerElementRef;
  begin
    TestHost.TestMergedPatchLines.Add('element' + #9 + IntToStr(aDepth) + #9 + aElement.Name + #9 + aElement.EditValue);
    if Supports(aElement, IwbContainerElementRef, lContainer) then
      for var i := 0 to Pred(lContainer.ElementCount) do
        AddElements(lContainer.Elements[i], Succ(aDepth));
  end;

  procedure AddTree(const aContainer: IwbContainer; aDepth: Integer);
  var
    lGroup  : IwbGroupRecord;
    lRecord : IwbMainRecord;
  begin
    for var i := 0 to Pred(aContainer.ElementCount) do
      if Supports(aContainer.Elements[i], IwbGroupRecord, lGroup) then begin
        TestHost.TestMergedPatchLines.Add('targettree' + #9 + IntToStr(aDepth) + #9 + 'GRUP' + #9 + IntToStr(lGroup.GroupType) + #9 +
          IntToHex(lGroup.GroupLabel, 8));
        AddTree(lGroup, Succ(aDepth));
      end else if Supports(aContainer.Elements[i], IwbMainRecord, lRecord) then begin
        TestHost.TestMergedPatchLines.Add('targettree' + #9 + IntToStr(aDepth) + #9 + string(lRecord.Signature) + #9 +
          IntToHex(lRecord.LoadOrderFormID.ToCardinal, 8) + #9 + 'flags=' + IntToHex(lRecord.Flags._Flags, 8) + #9 + lRecord.EditorID);
        AddElements(lRecord, Succ(aDepth));
      end;
  end;

var
  lTarget : IwbFile;
  lStream : TMemoryStream;
begin
  TestHost.TestMergedPatchTimer.Enabled := False;
  try
    for var i := TestHost.TestMergedPatchMessages to Pred(mmoMessages.Lines.Count) do
      TestHost.TestMergedPatchLines.Add('message' + #9 + mmoMessages.Lines[i]);
    lTarget := nil;
    if Length(Files) > TestHost.TestMergedPatchFileCount then
      lTarget := Files[High(Files)];
    if not Assigned(lTarget) then
      TestHost.TestMergedPatchLines.Add('target' + #9 + 'none')
    else begin
      TestHost.TestMergedPatchLines.Add('target' + #9 + lTarget.FileName + #9 + 'load order ' + IntToStr(lTarget.LoadOrder) + #9 +
        'records ' + IntToStr(lTarget.RecordCount) + #9 + 'masters ' + IntToStr(lTarget.MasterCount[True]));
      for var i := 0 to Pred(lTarget.MasterCount[True]) do
        TestHost.TestMergedPatchLines.Add('master' + #9 + IntToStr(i) + #9 + lTarget.Masters[i, True].FileName);
      AddTree(lTarget, 0);
      lStream := TMemoryStream.Create;
      try
        lTarget.WriteToStream(lStream, rmNo);
        lTarget.SetElementState(esUnsaved, True);
        lStream.SaveToFile(xeTestSwitches.MergedPatchOut);
        TestHost.TestMergedPatchLines.Add('patch' + #9 + ExtractFileName(xeTestSwitches.MergedPatchOut) + #9 + IntToStr(lStream.Size) + #9 +
          IntToHex(TwbHash.XXH64(lStream.Memory, lStream.Size), 16));
      finally
        lStream.Free;
      end;
    end;
    CheckResult := 0;
  except
    on E: Exception do begin
      AddMessage('[Test Merged Patch] FAILED: ' + E.ClassName + ': ' + E.Message);
      TestHost.TestMergedPatchLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
    end;
  end;
  TestMergedPatchWrite;
end;

procedure TxeTestFormHelper.TestMergedPatchWrite;
var
  lTmp : string;
begin
  try
    TestHost.TestMergedPatchLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.MergedPatchFile + '.partial';
    TestHost.TestMergedPatchLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.MergedPatchFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    FreeAndNil(TestHost.TestMergedPatchLines);
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

var
  _TestCopyIntoSink         : TStringList;
  _TestCopyIntoPrevProgress : TwbProgressCallback;

procedure TestCopyIntoProgress(const aStatus: string);
begin
  if Assigned(_TestCopyIntoSink) then
    _TestCopyIntoSink.Add('progress' + #9 + aStatus);
  if Assigned(_TestCopyIntoPrevProgress) then
    _TestCopyIntoPrevProgress(aStatus);
end;

procedure TxeTestFormHelper.DoTestCopyInto;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  CheckResult := 2;
  TestHost.TestCopyIntoLines := TStringList.Create;
  TestHost.TestCopyIntoLines.Add('# xEdit copy into probe');
  TestHost.TestCopyIntoLines.Add('# ' + xeApplicationTitle);
  TestHost.TestCopyIntoLines.Add('# mode = ' + xeTestSwitches.CopyIntoMode + ', source = ' + xeTestSwitches.CopyIntoSource +
    ', records = ' + xeTestSwitches.CopyIntoRecords + ', targets = ' + xeTestSwitches.CopyIntoTargets +
    ', template = ' + xeTestSwitches.CopyIntoTemplate + ', editorid = ' + xeTestSwitches.CopyIntoEditorID +
    ', affixes = ' + xeTestSwitches.CopyIntoAffixes + ', answers = ' + xeTestSwitches.CopyIntoAnswers);
  TestHost.TestCopyIntoLines.Add('# Columns, tab separated: what / details');
  TestHost.TestCopyIntoTimer := TTimer.Create(Self);
  TestHost.TestCopyIntoTimer.Interval := 500;
  TestHost.TestCopyIntoTimer.OnTimer := TestCopyIntoRunTimer;
  TestHost.TestCopyIntoTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestCopyIntoRunTimer(Sender: TObject);
var
  lLines : TStringList;

  function FindFile(const aName: string): IwbFile;
  begin
    Result := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, aName) then
        Exit(Files[i]);
  end;

  procedure AddTree(const aContainer: IwbContainer; aDepth: Integer);
  var
    lGroup  : IwbGroupRecord;
    lRecord : IwbMainRecord;
  begin
    for var i := 0 to Pred(aContainer.ElementCount) do
      if Supports(aContainer.Elements[i], IwbGroupRecord, lGroup) then begin
        lLines.Add('tree' + #9 + IntToStr(aDepth) + #9 + 'GRUP' + #9 + IntToStr(lGroup.GroupType) + #9 + IntToHex(lGroup.GroupLabel, 8));
        AddTree(lGroup, Succ(aDepth));
      end else if Supports(aContainer.Elements[i], IwbMainRecord, lRecord) then
        lLines.Add('tree' + #9 + IntToStr(aDepth) + #9 + string(lRecord.Signature) + #9 +
          IntToHex(lRecord.LoadOrderFormID.ToCardinal, 8) + #9 + 'flags=' + IntToHex(lRecord.Flags._Flags, 8) + #9 + lRecord.EditorID);
  end;

  procedure AddNested(const aContainer: IwbContainer; const aSignature: TwbSignature; var aRecords: TArray<IwbMainRecord>);
  var
    lGroup  : IwbGroupRecord;
    lRecord : IwbMainRecord;
  begin
    for var i := 0 to Pred(aContainer.ElementCount) do
      if Supports(aContainer.Elements[i], IwbGroupRecord, lGroup) then
        AddNested(lGroup, aSignature, aRecords)
      else if Supports(aContainer.Elements[i], IwbMainRecord, lRecord) and (lRecord.Signature = aSignature) then
        aRecords := aRecords + [lRecord];
  end;

var
  lMode     : string;
  lSource   : IwbFile;
  lSpec     : TArray<string>;
  lGroup    : IwbContainerElementRef;
  lRecord   : IwbMainRecord;
  lSkip     : Integer;
  lCount    : Integer;
  lSeen     : Integer;
  lElements : TDynElements;
  lResult   : TDynElements;
  lBefore   : TArray<IwbFile>;
  lWrite    : TArray<IwbFile>;
  lStream   : TMemoryStream;
begin
  TestHost.TestCopyIntoTimer.Enabled := False;
  lLines := TestHost.TestCopyIntoLines;
  try
    lMode := LowerCase(xeTestSwitches.CopyIntoMode);
    lSource := FindFile(xeTestSwitches.CopyIntoSource);
    if not Assigned(lSource) then
      raise Exception.Create(xeTestSwitches.CopyIntoSource + ' is not loaded');
    TestHost.TestCopyIntoTargets := nil;
    for var lName in xeTestSwitches.CopyIntoTargets.Split([',']) do
      if lName <> '' then begin
        var lTarget := FindFile(lName);
        if not Assigned(lTarget) then
          raise Exception.Create(lName + ' is not loaded');
        TestHost.TestCopyIntoTargets := TestHost.TestCopyIntoTargets + [lTarget];
      end;

    lSpec := xeTestSwitches.CopyIntoRecords.Split([':']);
    var lTopSig := '';
    var lNestedSig := '';
    if Length(lSpec) >= 1 then begin
      lTopSig := lSpec[0];
      var lSlash := Pos('/', lTopSig);
      if lSlash > 0 then begin
        lNestedSig := Copy(lTopSig, Succ(lSlash), MaxInt);
        lTopSig := Copy(lTopSig, 1, Pred(lSlash));
      end;
    end;
    if (Length(lTopSig) <> 4) or not (Length(lNestedSig) in [0, 4]) then
      raise Exception.Create('-testcopyintorecords needs a signature first: ' + xeTestSwitches.CopyIntoRecords);
    lSkip := 0;
    lCount := 1;
    if Length(lSpec) > 1 then
      lSkip := StrToInt(lSpec[1]);
    if Length(lSpec) > 2 then
      lCount := StrToInt(lSpec[2]);
    if not Supports(lSource.GroupBySignature[StrToSignature(lTopSig)], IwbContainerElementRef, lGroup) then
      raise Exception.Create('no ' + lTopSig + ' group in ' + lSource.FileName);
    var lCandidates: TArray<IwbMainRecord> := nil;
    if lNestedSig <> '' then
      AddNested(lGroup as IwbContainer, StrToSignature(lNestedSig), lCandidates)
    else
      for var i := 0 to Pred(lGroup.ElementCount) do
        if Supports(lGroup.Elements[i], IwbMainRecord, lRecord) then
          lCandidates := lCandidates + [lRecord];
    lSeen := 0;
    for lRecord in lCandidates do begin
      Inc(lSeen);
      if lSeen <= lSkip then
        Continue;
      if Length(lElements) >= lCount then
        Break;
      lElements := lElements + [lRecord as IwbElement];
      lLines.Add('selected' + #9 + IntToStr(High(lElements)) + #9 + lRecord.Name);
    end;
    lCandidates := nil;
    if Length(lElements) < lCount then
      raise Exception.Create(Format('%s has %d %s records after skipping %d, %d asked for',
        [lSource.FileName, Length(lElements), lSpec[0], lSkip, lCount]));

    lBefore := Copy(Files);

    TestHost.TestCopyIntoAnswer := TTimer.Create(Self);
    TestHost.TestCopyIntoAnswer.Interval := 100;
    TestHost.TestCopyIntoAnswer.OnTimer := TestCopyIntoAnswerTimer;
    TestHost.TestCopyIntoAnswer.Enabled := True;

    _TestCopyIntoSink := lLines;
    _TestCopyIntoPrevProgress := _wbProgressCallback;
    _wbProgressCallback := TestCopyIntoProgress;
    try
      try
        lResult := CopyInto(lMode = 'new', lMode = 'wrapper', lMode = 'spawn', (lMode = 'deep') or (lMode = 'deepoverwrite'),
          (lMode = 'overwrite') or (lMode = 'deepoverwrite'), lElements);
        lLines.Add('returned' + #9 + IntToStr(Length(lResult)) + ' slots');
      except
        on E: Exception do
          lLines.Add('raised' + #9 + E.ClassName + #9 + E.Message);
      end;
    finally
      _wbProgressCallback := _TestCopyIntoPrevProgress;
      _TestCopyIntoSink := nil;
      _TestCopyIntoPrevProgress := nil;
      TestHost.TestCopyIntoAnswer.Enabled := False;
    end;
    if TestHost.TestCopyIntoNotOffered <> '' then
      lLines.Add('notoffered' + #9 + TestHost.TestCopyIntoNotOffered.Trim);
    if xeTestSwitches.CopyIntoAnswers <> '' then begin
      var lListed := xeTestSwitches.CopyIntoAnswers.Split([',']);
      if TestHost.TestCopyIntoAnswerIndex < Length(lListed) then
        lLines.Add('unusedanswers' + #9 + IntToStr(Length(lListed) - TestHost.TestCopyIntoAnswerIndex) + #9 +
          string.Join(',', lListed, TestHost.TestCopyIntoAnswerIndex, Length(lListed) - TestHost.TestCopyIntoAnswerIndex));
    end;
    lLines.Add('after' + #9 + 'progress "' + wbCurrentProgress + '"');
    for var i := Low(lElements) to High(lElements) do
      if Supports(lElements[i], IwbMainRecord, lRecord) then
        lLines.Add('sourceafter' + #9 + IntToStr(i) + #9 + 'flags=' + IntToHex(lRecord.Flags._Flags, 8) + #9 + lRecord.EditorID);

    for var i := Low(lResult) to High(lResult) do
      if Assigned(lResult[i]) then begin
        var lSlotFile := lResult[i]._File;
        if Assigned(lSlotFile) then
          lLines.Add('result' + #9 + IntToStr(i) + #9 + lSlotFile.FileName + #9 + lResult[i].Name)
        else
          lLines.Add('result' + #9 + IntToStr(i) + #9 + '<no file>');
      end else
        lLines.Add('result' + #9 + IntToStr(i) + #9 + 'nil');

    lWrite := TestHost.TestCopyIntoTargets;
    for var i := Low(Files) to High(Files) do begin
      var lNew := True;
      for var j := Low(lBefore) to High(lBefore) do
        if lBefore[j].Equals(Files[i]) then
          lNew := False;
      if lNew then
        lWrite := lWrite + [Files[i]];
    end;
    ForceDirectories(xeTestSwitches.CopyIntoOut);
    for var lFile in lWrite do begin
      var lMasters := '';
      for var j := 0 to Pred(lFile.MasterCount[True]) do
        lMasters := lMasters + ' ' + lFile.Masters[j, True].FileName;
      lLines.Add('file' + #9 + lFile.FileName + #9 + 'records ' + IntToStr(lFile.RecordCount) + #9 + 'masters' + lMasters + #9 +
        'modified ' + BoolToStr(lFile.Modified, True));
      AddTree(lFile, 0);
      lStream := TMemoryStream.Create;
      try
        lFile.WriteToStream(lStream, rmNo);
        lFile.SetElementState(esUnsaved, True);
        lStream.SaveToFile(TPath.Combine(xeTestSwitches.CopyIntoOut, lFile.FileName));
        lLines.Add('written' + #9 + lFile.FileName + #9 + IntToStr(lStream.Size) + #9 +
          IntToHex(TwbHash.XXH64(lStream.Memory, lStream.Size), 16));
      finally
        lStream.Free;
      end;
    end;
    CheckResult := 0;
  except
    on E: Exception do begin
      AddMessage('[Test Copy Into] FAILED: ' + E.ClassName + ': ' + E.Message);
      lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
    end;
  end;
  if Assigned(TestHost.TestCopyIntoAnswer) then
    TestHost.TestCopyIntoAnswer.Enabled := False;
  TestCopyIntoWrite;
end;

procedure TxeTestFormHelper.TestCopyIntoAnswerTimer(Sender: TObject);
var
  lForm   : TCustomForm;
  lResult : TModalResult;
  lText   : string;
  lExtra  : string;
  lEdit   : TEdit;

  function HasButton(aOwner: TComponent; aResult: TModalResult): Boolean;
  begin
    Result := False;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if (aOwner.Components[i] is TButton) and (TButton(aOwner.Components[i]).ModalResult = aResult) then
        Exit(True);
      if HasButton(aOwner.Components[i], aResult) then
        Exit(True);
    end;
  end;

  procedure CollectText(aOwner: TComponent);
  begin
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        lText := lText + ' ' + TLabel(aOwner.Components[i]).Caption;
      CollectText(aOwner.Components[i]);
    end;
  end;

  function FindEdit(aOwner: TComponent): TEdit;
  begin
    Result := nil;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TEdit then
        Exit(TEdit(aOwner.Components[i]));
      Result := FindEdit(aOwner.Components[i]);
      if Assigned(Result) then
        Exit;
    end;
  end;

  function NextAnswer: TModalResult;
  var
    lAnswers : TArray<string>;
    lToken   : string;
  begin
    Result := mrNone;
    lAnswers := xeTestSwitches.CopyIntoAnswers.Split([',']);
    if TestHost.TestCopyIntoAnswerIndex > High(lAnswers) then
      Exit;
    lToken := LowerCase(Trim(lAnswers[TestHost.TestCopyIntoAnswerIndex]));
    Inc(TestHost.TestCopyIntoAnswerIndex);
    if lToken = 'yes' then
      Result := mrYes
    else if lToken = 'no' then
      Result := mrNo
    else if lToken = 'yesall' then
      Result := mrYesToAll
    else if lToken = 'noall' then
      Result := mrNoToAll
    else if lToken = 'cancel' then
      Result := mrCancel;
    lExtra := 'listed answer ' + lToken;
  end;

  procedure SetEdit(const aValue: string);
  begin
    lEdit := FindEdit(lForm);
    if Assigned(lEdit) then begin
      lExtra := 'offered: ' + lEdit.Text;
      lEdit.Text := aValue;
      lExtra := lExtra + ' entered: ' + lEdit.Text;
    end;
  end;

begin
  if not Assigned(TestHost.TestCopyIntoLines) then
    Exit;
  lForm := nil;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := Screen.CustomForms[i];
      Break;
    end;
  if not Assigned(lForm) then
    Exit;
  lText := '';
  lExtra := '';
  CollectText(lForm);
  lResult := mrNone;
  if lForm is TfrmModuleSelect then begin
    lExtra := 'offered: ' + string.Join(' | ', TfrmModuleSelect(lForm).AllModules.ToStrings(False));
    for var lTarget in TestHost.TestCopyIntoTargets do begin
      var lOffered := False;
      for var lInfo in TfrmModuleSelect(lForm).AllModules do
        if lInfo = PwbModuleInfo(lTarget.ModuleInfo) then
          lOffered := True;
      if lOffered then
        Include(PwbModuleInfo(lTarget.ModuleInfo).miFlags, mfTagged)
      else
        TestHost.TestCopyIntoNotOffered := TestHost.TestCopyIntoNotOffered + ' ' + lTarget.FileName;
    end;
    if xeTestSwitches.CopyIntoTemplate <> '' then begin
      var lFound := False;
      for var lInfo in TfrmModuleSelect(lForm).AllModules do
        if mfTemplate in lInfo.miFlags then begin
          Include(lInfo.miFlags, mfTagged);
          lFound := True;
          Break;
        end;
      if not lFound then
        TestHost.TestCopyIntoNotOffered := TestHost.TestCopyIntoNotOffered + ' <template>';
    end;
    if TestHost.TestCopyIntoNotOffered <> '' then
      lResult := mrCancel
    else
      lResult := mrOk;
  end else if SameText(lForm.Caption, 'New Module File') then begin
    if TestHost.TestCopyIntoNameGiven then
      lResult := mrCancel
    else begin
      SetEdit(xeTestSwitches.CopyIntoTemplate);
      TestHost.TestCopyIntoNameGiven := True;
      lResult := mrOk;
    end;
  end else if SameText(lForm.Caption, 'EditorID') then begin
    if xeTestSwitches.CopyIntoEditorID <> '' then
      SetEdit(xeTestSwitches.CopyIntoEditorID)
    else begin
      lEdit := FindEdit(lForm);
      if Assigned(lEdit) then
        SetEdit(lEdit.Text);
    end;
    lResult := mrOk;
  end else if SameText(lForm.Caption, 'EditorID Prefix') or SameText(lForm.Caption, 'EditorID Suffix') then begin
    var lParts := xeTestSwitches.CopyIntoAffixes.Split(['|']);
    var lIdx := -1;
    if lText.Contains('prefix that should be removed') then
      lIdx := 0
    else if lText.Contains('suffix that should be removed') then
      lIdx := 1
    else if lText.Contains('prefix that should be added') then
      lIdx := 2
    else if lText.Contains('suffix that should be added') then
      lIdx := 3;
    if (lIdx >= 0) and (lIdx <= High(lParts)) then
      SetEdit(lParts[lIdx])
    else
      SetEdit('');
    lResult := mrOk;
  end else if lText.Contains('need to be added') and HasButton(lForm, mrYes) then
    lResult := mrYes
  else if HasButton(lForm, mrYes) or HasButton(lForm, mrNo) then begin
    lResult := NextAnswer;
    if (lResult <> mrNone) and not HasButton(lForm, lResult) then begin
      lExtra := lExtra + ', no such button';
      lResult := mrNone;
    end;
    if lResult = mrNone then begin
      if HasButton(lForm, mrYesToAll) then
        lResult := mrYesToAll
      else if HasButton(lForm, mrYes) then
        lResult := mrYes;
      lExtra := (lExtra + ' fallback').Trim;
    end;
  end else if HasButton(lForm, mrOk) then
    lResult := mrOk;
  if lResult = mrNone then
    Exit;
  Inc(TestHost.TestCopyIntoAnswerCount);
  if TestHost.TestCopyIntoAnswerCount > 40 then begin
    lResult := mrCancel;
    lExtra := (lExtra + ' too many dialogs, cancelled').Trim;
  end;
  lText := lText.Replace(#13, ' ').Replace(#10, ' ');
  if Length(lText) > 300 then
    lText := Copy(lText, 1, 300) + '...';
  TestHost.TestCopyIntoLines.Add('answer' + #9 + lForm.Caption + #9 + IntToStr(lResult) + #9 + lText.Trim + #9 + lExtra);
  lForm.ModalResult := lResult;
end;

procedure TxeTestFormHelper.TestCopyIntoWrite;
var
  lTmp : string;
begin
  try
    TestHost.TestCopyIntoLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.CopyIntoFile + '.partial';
    TestHost.TestCopyIntoLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.CopyIntoFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    FreeAndNil(TestHost.TestCopyIntoLines);
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

var
  _TestRenumberSink         : TStringList;
  _TestRenumberPrevProgress : TwbProgressCallback;

procedure TestRenumberProgress(const aStatus: string);
begin
  if Assigned(_TestRenumberSink) then
    _TestRenumberSink.Add('progress' + #9 + aStatus);
  if Assigned(_TestRenumberPrevProgress) then
    _TestRenumberPrevProgress(aStatus);
end;

procedure TxeTestFormHelper.DoTestRenumber;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := not xeTestSwitches.KeepEditWarn;
  CheckResult := 2;
  TestHost.TestRenumberLines := TStringList.Create;
  TestHost.TestRenumberLines.Add('# xEdit renumber / inject / compact probe');
  TestHost.TestRenumberLines.Add('# ' + xeApplicationTitle);
  TestHost.TestRenumberLines.Add('# op = ' + xeTestSwitches.RenumberOp + ', source = ' + xeTestSwitches.RenumberSource +
    ', target = ' + xeTestSwitches.RenumberTarget + ', starts = ' + xeTestSwitches.RenumberStarts +
    ', answers = ' + xeTestSwitches.RenumberAnswers + ', compareto = ' + xeTestSwitches.RenumberCompareTo +
    ', filter = ' + BoolToStr(xeTestSwitches.RenumberFilter, True));
  TestHost.TestRenumberLines.Add('# Columns, tab separated: what / details');
  TestHost.TestRenumberTimer := TTimer.Create(Self);
  TestHost.TestRenumberTimer.Interval := 500;
  TestHost.TestRenumberTimer.OnTimer := TestRenumberRunTimer;
  TestHost.TestRenumberTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestRenumberRunTimer(Sender: TObject);
const
  cListLimit = 100;
var
  lLines  : TStringList;
  lLayout : TwbSlotLayout;

  function FindFile(const aName: string): IwbFile;
  begin
    Result := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, aName) then
        Exit(Files[i]);
  end;

  function FormIDText(const aFormID: TwbFormID): string;
  begin
    Result := IntToHex(aFormID.ToCardinal, 8);
  end;

  procedure AddFields(const aPrefix, aPath: string; const aElement: IwbElement);
  var
    lContainer : IwbContainerElementRef;
    lValue     : string;
  begin
    if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
      for var i := 0 to Pred(lContainer.ElementCount) do
        AddFields(aPrefix, aPath + '\' + IntToStr(i) + ' ' + lContainer.Elements[i].Name, lContainer.Elements[i]);
      Exit;
    end;
    try
      lValue := aElement.EditValue;
    except
      on E: Exception do
        lValue := '<raised ' + E.ClassName + ': ' + E.Message + '>';
    end;
    lLines.Add(aPrefix + aPath + #9 + lValue);
  end;

  procedure AddFiles(const aWhen: string);
  var
    lFile   : IwbFile;
    lRecord : IwbMainRecord;
  begin
    for var i := Low(Files) to High(Files) do begin
      lFile := Files[i];
      lLines.Add('file' + #9 + aWhen + #9 + lFile.FileName + #9 + 'records ' + IntToStr(lFile.RecordCount) + #9 +
        'next ' + IntToHex(lFile.NextObjectID, 6) + #9 + 'modified ' + BoolToStr(lFile.Modified, True) + #9 +
        'editable ' + BoolToStr(lFile.IsEditable, True) + #9 + 'compareload ' + BoolToStr(fsIsCompareLoad in lFile.FileStates, True));
      if [fsIsGameMaster, fsIsHardcoded] * lFile.FileStates <> [] then
        Continue;
      if lFile.RecordCount > cListLimit then begin
        lLines.Add('records' + #9 + aWhen + #9 + lFile.FileName + #9 + 'not listed, more than ' + IntToStr(cListLimit));
        Continue;
      end;
      for var j := 0 to Pred(lFile.RecordCount) do begin
        lRecord := lFile.Records[j];
        lLines.Add('record' + #9 + aWhen + #9 + lFile.FileName + #9 + IntToStr(j) + #9 + FormIDText(lRecord.LoadOrderFormID) + #9 +
          string(lRecord.Signature) + #9 + 'flags=' + IntToHex(lRecord.Flags._Flags, 8) + #9 + lRecord.EditorID);
        AddFields('field' + #9 + aWhen + #9 + lFile.FileName + #9 + IntToStr(j) + #9, '', lRecord);
      end;
    end;
  end;

  procedure AddOwn(const aWhen: string; const aOwn: TDynMainRecords; const aBefore: TArray<TwbFormID>);
  var
    lMaster : IwbMainRecord;
  begin
    if Length(aOwn) > cListLimit then begin
      lLines.Add('own' + #9 + aWhen + #9 + 'not listed, more than ' + IntToStr(cListLimit));
      Exit;
    end;
    for var i := Low(aOwn) to High(aOwn) do begin
      lMaster := aOwn[i].MasterOrSelf;
      lLines.Add('own' + #9 + aWhen + #9 + IntToStr(i) + #9 + FormIDText(aBefore[i]) + #9 + FormIDText(aOwn[i].LoadOrderFormID) + #9 +
        string(aOwn[i].Signature) + #9 + aOwn[i].EditorID + #9 + 'refby ' + IntToStr(lMaster.ReferencedByCount) + #9 +
        'overrides ' + IntToStr(aOwn[i].OverrideCount));
      for var j := 0 to Pred(lMaster.ReferencedByCount) do
        with lMaster.ReferencedBy[j] do
          lLines.Add('refby' + #9 + aWhen + #9 + IntToStr(i) + #9 + FormIDText(LoadOrderFormID) + #9 + string(Signature) + #9 +
            _File.FileName + #9 + 'editable ' + BoolToStr(IsEditable, True));
      for var j := 0 to Pred(aOwn[i].OverrideCount) do
        with aOwn[i].Overrides[j] do
          lLines.Add('override' + #9 + aWhen + #9 + IntToStr(i) + #9 + FormIDText(LoadOrderFormID) + #9 + _File.FileName);
    end;
  end;

  procedure AddUnused(const aWhat, aList: string; aUsed: Integer);
  var
    lListed : TArray<string>;
  begin
    if aList = '' then
      Exit;
    lListed := aList.Split([',']);
    if aUsed < Length(lListed) then
      lLines.Add('unusedanswers' + #9 + aWhat + #9 + IntToStr(Length(lListed) - aUsed) + #9 +
        string.Join(',', lListed, aUsed, Length(lListed) - aUsed));
  end;

var
  lSource : IwbFile;
  lItem   : TMenuItem;
  lNode   : PVirtualNode;
  lRecord : IwbMainRecord;
  lOwn    : TDynMainRecords;
  lBefore : TArray<TwbFormID>;
  lStream : TMemoryStream;
begin
  TestHost.TestRenumberTimer.Enabled := False;
  lLines := TestHost.TestRenumberLines;
  try
    lLayout := xeContext.SlotLayout;
    lSource := FindFile(xeTestSwitches.RenumberSource);
    if not Assigned(lSource) then
      raise Exception.Create(xeTestSwitches.RenumberSource + ' is not loaded');
    TestHost.TestRenumberTarget := nil;
    if xeTestSwitches.RenumberTarget <> '' then begin
      TestHost.TestRenumberTarget := FindFile(xeTestSwitches.RenumberTarget);
      if not Assigned(TestHost.TestRenumberTarget) then
        raise Exception.Create(xeTestSwitches.RenumberTarget + ' is not loaded');
    end;
    if SameText(xeTestSwitches.RenumberOp, 'inject') then
      lItem := mniNavRenumberFormIDsInject
    else if SameText(xeTestSwitches.RenumberOp, 'compact') then
      lItem := mniNavCompactFormIDs
    else if SameText(xeTestSwitches.RenumberOp, 'compactmedium') then
      lItem := mniNavCompactFormIDsMedium
    else
      lItem := mniNavRenumberFormIDsFrom;

    for var i := 0 to Pred(lSource.RecordCount) do begin
      lRecord := lSource.Records[i];
      if lSource.HasLoadOrderFileID and (lRecord.LoadOrderFormID.FileID[lLayout] = lSource.LoadOrderFileID) then begin
        lOwn := lOwn + [lRecord];
        lBefore := lBefore + [lRecord.LoadOrderFormID];
      end;
    end;
    lLines.Add('source' + #9 + lSource.FileName + #9 + 'records ' + IntToStr(lSource.RecordCount) + #9 + 'own ' + IntToStr(Length(lOwn)));
    AddOwn('before', lOwn, lBefore);
    AddFiles('before');

    if xeTestSwitches.RenumberFilter then begin
      mniNavFilterForCleaningClick(nil);
      lLines.Add('filter' + #9 + 'cleaning applied');
    end;

    lNode := FrontNav.FindNodeForElement(lSource);
    if not Assigned(lNode) then
      raise Exception.Create('no nav node for ' + lSource.FileName);
    FrontNav.vstNav.ClearSelection;
    FrontNav.vstNav.Selected[lNode] := True;
    FrontNav.vstNav.FocusedNode := lNode;
    FrontNav.vstNav.Expanded[lNode] := True;
    pmuNavPopup(nil);
    lLines.Add('menu' + #9 + 'renumber ' + BoolToStr(mniNavRenumberFormIDsFrom.Visible, True) + #9 +
      'compact ' + BoolToStr(mniNavCompactFormIDs.Visible, True) + #9 + 'inject ' + BoolToStr(mniNavRenumberFormIDsInject.Visible, True) +
      IfThen(mniNavMergeIntoMaster.Visible, #9 + 'merge True', ''));
    if xeContext.GameDefObj.IsLightSupported then
      lLines.Add('compactitems' + #9 + StripHotkey(mniNavCompactFormIDs.Caption) + ' ' + BoolToStr(mniNavCompactFormIDs.Visible, True) + #9 +
        StripHotkey(mniNavCompactFormIDsMedium.Caption) + ' ' + BoolToStr(mniNavCompactFormIDsMedium.Visible, True));
    lLines.Add('call' + #9 + lItem.Name + #9 + 'expanded ' + BoolToStr(FrontNav.vstNav.Expanded[lNode], True) + #9 +
      'filterhint ' + BoolToStr(FrontNav.lblFilterHint.Visible, True));

    TestHost.TestRenumberAnswer := TTimer.Create(Self);
    TestHost.TestRenumberAnswer.Interval := 100;
    TestHost.TestRenumberAnswer.OnTimer := TestRenumberAnswerTimer;
    TestHost.TestRenumberAnswer.Enabled := True;

    _TestRenumberSink := lLines;
    _TestRenumberPrevProgress := _wbProgressCallback;
    _wbProgressCallback := TestRenumberProgress;
    try
      try
        mniNavRenumberFormIDsFromClick(lItem);
        lLines.Add('returned');
      except
        on E: Exception do
          lLines.Add('raised' + #9 + E.ClassName + #9 + E.Message);
      end;
      lLines.Add('editwarn' + #9 + BoolToStr(EditWarnOk, True));
    finally
      _wbProgressCallback := _TestRenumberPrevProgress;
      _TestRenumberSink := nil;
      _TestRenumberPrevProgress := nil;
      TestHost.TestRenumberAnswer.Enabled := False;
    end;

    if TestHost.TestRenumberNotOffered then
      lLines.Add('notoffered' + #9 + xeTestSwitches.RenumberTarget);
    AddUnused('starts', xeTestSwitches.RenumberStarts, TestHost.TestRenumberStartIndex);
    AddUnused('answers', xeTestSwitches.RenumberAnswers, TestHost.TestRenumberAnswerIndex);
    if TestHost.TestRenumberFallback then
      lLines.Add('fallback' + #9 + 'a dialog was answered with no listed answer');
    lLines.Add('after' + #9 + 'expanded ' + BoolToStr(FrontNav.vstNav.Expanded[lNode], True) + #9 +
      'progress "' + wbCurrentProgress + '"' + #9 + 'page ' + pgMain.ActivePage.Name);
    AddOwn('after', lOwn, lBefore);
    AddFiles('after');

    ForceDirectories(xeTestSwitches.RenumberOut);
    for var i := Low(Files) to High(Files) do
      if [fsIsGameMaster, fsIsHardcoded] * Files[i].FileStates = [] then begin
        lStream := TMemoryStream.Create;
        try
          try
            Files[i].WriteToStream(lStream, rmNo);
            Files[i].SetElementState(esUnsaved, True);
            lStream.SaveToFile(TPath.Combine(xeTestSwitches.RenumberOut, Files[i].FileName));
            lLines.Add('written' + #9 + Files[i].FileName + #9 + IntToStr(lStream.Size) + #9 +
              IntToHex(TwbHash.XXH64(lStream.Memory, lStream.Size), 16));
          except
            on E: Exception do
              lLines.Add('notwritten' + #9 + Files[i].FileName + #9 + E.ClassName + #9 + E.Message);
          end;
        finally
          lStream.Free;
        end;
      end;
    CheckResult := 0;
  except
    on E: Exception do begin
      AddMessage('[Test Renumber] FAILED: ' + E.ClassName + ': ' + E.Message);
      lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
    end;
  end;
  if Assigned(TestHost.TestRenumberAnswer) then
    TestHost.TestRenumberAnswer.Enabled := False;
  TestRenumberWrite;
end;

procedure TxeTestFormHelper.TestRenumberAnswerTimer(Sender: TObject);
var
  lForm   : TCustomForm;
  lResult : TModalResult;
  lText   : string;
  lExtra  : string;
  lEdit   : TEdit;
  lToken  : string;

  function HasButton(aOwner: TComponent; aResult: TModalResult): Boolean;
  begin
    Result := False;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if (aOwner.Components[i] is TButton) and (TButton(aOwner.Components[i]).ModalResult = aResult) then
        Exit(True);
      if HasButton(aOwner.Components[i], aResult) then
        Exit(True);
    end;
  end;

  procedure CollectText(aOwner: TComponent);
  begin
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        lText := lText + ' ' + TLabel(aOwner.Components[i]).Caption;
      CollectText(aOwner.Components[i]);
    end;
  end;

  function FindEdit(aOwner: TComponent): TEdit;
  begin
    Result := nil;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TEdit then
        Exit(TEdit(aOwner.Components[i]));
      Result := FindEdit(aOwner.Components[i]);
      if Assigned(Result) then
        Exit;
    end;
  end;

  function NextToken(const aList: string; var aIndex: Integer): string;
  var
    lTokens : TArray<string>;
  begin
    Result := '';
    lTokens := aList.Split([',']);
    if aIndex > High(lTokens) then
      Exit;
    Result := LowerCase(Trim(lTokens[aIndex]));
    Inc(aIndex);
  end;

begin
  if not Assigned(TestHost.TestRenumberLines) then
    Exit;
  lForm := nil;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := Screen.CustomForms[i];
      Break;
    end;
  if not Assigned(lForm) then
    Exit;
  lText := '';
  lExtra := '';
  CollectText(lForm);
  lResult := mrNone;
  if lForm is TfrmModuleSelect then begin
    lExtra := 'offered: ' + string.Join(' | ', TfrmModuleSelect(lForm).AllModules.ToStrings(False));
    var lOffered := False;
    if Assigned(TestHost.TestRenumberTarget) then
      for var lInfo in TfrmModuleSelect(lForm).AllModules do
        if lInfo = PwbModuleInfo(TestHost.TestRenumberTarget.ModuleInfo) then
          lOffered := True;
    if lOffered then begin
      Include(PwbModuleInfo(TestHost.TestRenumberTarget.ModuleInfo).miFlags, mfTagged);
      lResult := mrOk;
    end else begin
      TestHost.TestRenumberNotOffered := True;
      lResult := mrCancel;
    end;
  end else if string(lForm.Caption).StartsWith('Start from') then begin
    lEdit := FindEdit(lForm);
    if Assigned(lEdit) then
      lExtra := 'offered: ' + lEdit.Text;
    lToken := NextToken(xeTestSwitches.RenumberStarts, TestHost.TestRenumberStartIndex);
    if lToken = '' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' fallback').Trim;
      TestHost.TestRenumberFallback := True;
    end else if lToken = 'cancel' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' listed answer cancel').Trim;
    end else begin
      if Assigned(lEdit) then begin
        lEdit.Text := lToken;
        lExtra := lExtra + ' entered: ' + lEdit.Text;
      end;
      lResult := mrOk;
    end;
  end else if HasButton(lForm, mrYes) or HasButton(lForm, mrNo) then begin
    lToken := NextToken(xeTestSwitches.RenumberAnswers, TestHost.TestRenumberAnswerIndex);
    if lToken = 'yes' then
      lResult := mrYes
    else if lToken = 'no' then
      lResult := mrNo
    else if lToken = 'cancel' then
      lResult := mrCancel;
    if lToken <> '' then
      lExtra := 'listed answer ' + lToken;
    if (lResult <> mrNone) and not HasButton(lForm, lResult) then begin
      lExtra := lExtra + ', no such button';
      lResult := mrNone;
    end;
    if lResult = mrNone then begin
      if HasButton(lForm, mrCancel) then
        lResult := mrCancel
      else
        lResult := mrNo;
      lExtra := (lExtra + ' fallback').Trim;
      TestHost.TestRenumberFallback := True;
    end;
  end else if HasButton(lForm, mrOk) then
    lResult := mrOk;
  if lResult = mrNone then
    Exit;
  Inc(TestHost.TestRenumberAnswerCount);
  if TestHost.TestRenumberAnswerCount > 40 then begin
    lResult := mrCancel;
    lExtra := (lExtra + ' too many dialogs, cancelled').Trim;
    TestHost.TestRenumberFallback := True;
  end;
  lText := lText.Replace(#13, ' ').Replace(#10, ' ');
  if Length(lText) > 600 then
    lText := Copy(lText, 1, 600) + '...';
  TestHost.TestRenumberLines.Add('answer' + #9 + lForm.Caption + #9 + IntToStr(lResult) + #9 + lText.Trim + #9 + lExtra);
  lForm.ModalResult := lResult;
end;

procedure TxeTestFormHelper.TestRenumberWrite;
var
  lTmp : string;
begin
  try
    TestHost.TestRenumberLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.RenumberFile + '.partial';
    TestHost.TestRenumberLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.RenumberFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    FreeAndNil(TestHost.TestRenumberLines);
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

var
  _TestChangeFormIDSink         : TStringList;
  _TestChangeFormIDPrevProgress : TwbProgressCallback;

procedure TestChangeFormIDProgress(const aStatus: string);
begin
  if Assigned(_TestChangeFormIDSink) then
    _TestChangeFormIDSink.Add('progress' + #9 + aStatus);
  if Assigned(_TestChangeFormIDPrevProgress) then
    _TestChangeFormIDPrevProgress(aStatus);
end;

function TestChangeFormIDText(const aFormID: TwbFormID): string;
begin
  Result := IntToHex(aFormID.ToCardinal, 8);
end;

function TestChangeFormIDMask(const aLine: string): string;
var
  i: Integer;
begin
  Result := aLine;
  if (Length(aLine) < 3) or (aLine[1] <> '[') then
    Exit;
  i := 2;
  while (i <= Length(aLine)) and CharInSet(aLine[i], ['0'..'9', ':', '.']) do
    Inc(i);
  if (i > 2) and (i < Length(aLine)) and (aLine[i] = ']') and (aLine[i + 1] = ' ') then
    Result := '[<t>]' + Copy(aLine, i + 1, MaxInt);
end;

procedure TestChangeFormIDFields(aLines: TStrings; const aPrefix, aPath: string; const aElement: IwbElement);
var
  lContainer : IwbContainerElementRef;
  lValue     : string;
begin
  if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
    for var i := 0 to Pred(lContainer.ElementCount) do
      TestChangeFormIDFields(aLines, aPrefix, aPath + '\' + IntToStr(i) + ' ' + lContainer.Elements[i].Name, lContainer.Elements[i]);
    Exit;
  end;
  try
    lValue := aElement.EditValue;
  except
    on E: Exception do
      lValue := '<raised ' + E.ClassName + ': ' + E.Message + '>';
  end;
  aLines.Add(aPrefix + aPath + #9 + lValue);
end;

procedure TestChangeFormIDFiles(aLines: TStrings; const aWhen: string; const aFiles: TwbFiles);
const
  cListLimit = 100;
var
  lFile    : IwbFile;
  lRecord  : IwbMainRecord;
  lMasters : string;
begin
  for var i := Low(aFiles) to High(aFiles) do begin
    lFile := aFiles[i];
    lMasters := '';
    for var j := 0 to Pred(lFile.MasterCount[True]) do
      lMasters := lMasters + ' ' + lFile.Masters[j, True].FileName;
    aLines.Add('file' + #9 + aWhen + #9 + lFile.FileName + #9 + 'records ' + IntToStr(lFile.RecordCount) + #9 +
      'next ' + IntToHex(lFile.NextObjectID, 6) + #9 + 'modified ' + BoolToStr(lFile.Modified, True) + #9 +
      'editable ' + BoolToStr(lFile.IsEditable, True) + #9 + 'compareload ' + BoolToStr(fsIsCompareLoad in lFile.FileStates, True) +
      #9 + 'masters' + lMasters);
    if [fsIsGameMaster, fsIsHardcoded] * lFile.FileStates <> [] then
      Continue;
    if lFile.RecordCount > cListLimit then begin
      aLines.Add('records' + #9 + aWhen + #9 + lFile.FileName + #9 + 'not listed, more than ' + IntToStr(cListLimit));
      Continue;
    end;
    for var j := 0 to Pred(lFile.RecordCount) do begin
      lRecord := lFile.Records[j];
      aLines.Add('record' + #9 + aWhen + #9 + lFile.FileName + #9 + IntToStr(j) + #9 + TestChangeFormIDText(lRecord.LoadOrderFormID) + #9 +
        string(lRecord.Signature) + #9 + 'flags=' + IntToHex(lRecord.Flags._Flags, 8) + #9 + lRecord.EditorID);
      TestChangeFormIDFields(aLines, 'field' + #9 + aWhen + #9 + lFile.FileName + #9 + IntToStr(j) + #9, '', lRecord);
    end;
  end;
end;

procedure TestChangeFormIDLocalization(aLines: TStrings; const aWhen: string; const aTarget: IwbFile);
var
  lHandler : TwbLocalizationHandler;
  lStrings : TwbLocalizationFile;
begin
  if Assigned(aTarget) then
    aLines.Add('localized' + #9 + aWhen + #9 + aTarget.FileName + #9 + BoolToStr(aTarget.IsLocalized, True));
  lHandler := xeContext.LocalizationHandler;
  for var i := 0 to Pred(lHandler.Count) do begin
    lStrings := lHandler[i];
    aLines.Add('strings' + #9 + aWhen + #9 + lStrings.Name + #9 + 'count ' + IntToStr(lStrings.Count) + #9 + 'modified ' +
      BoolToStr(lStrings.Modified, True) + #9 + 'next ' + IntToStr(lStrings.NextID));
    for var j := 0 to Pred(lStrings.Count) do
      aLines.Add('string' + #9 + aWhen + #9 + lStrings.Name + #9 + IntToStr(lStrings.IndexToID(j)) + #9 +
        lStrings.Items[j].Replace(#13, '\r').Replace(#10, '\n'));
  end;
end;

procedure TxeTestFormHelper.TestChangeNameOutcomeKey(Sender: TObject);
begin
  if (xeChangeNameKeyTo <> 0) and (Sender is TCustomMemo) and string(TCustomMemo(Sender).Text).StartsWith('Change NAME completed') then begin
    var lPosted := PostMessage(xeChangeNameKeyTo, WM_KEYDOWN, VK_ESCAPE, 0);
    xeChangeNameKeyTo := 0;
    TestHost.TestChangeFormIDLines.Add('outcomekey' + #9 + 'posted while the outcome text was set' + #9 + 'posted ' +
      BoolToStr(lPosted, True));
  end;
end;

procedure TestChangeNameProbe(aLines: TStrings; const aRecords: TDynMainRecords; const aIds, aOut: string);
var
  lIdentity, lText : string;
  lPlan            : TwbNameChangePlan;
  lLabels          : TxeChangeNameLabels;
  lForecast        : TArray<string>;
  lOutcome         : TArray<string>;
begin
  if Length(aRecords) <> 1 then
    Exit;
  var lRecord := aRecords[0];
  var lNew := aIds.Split([','])[0].Trim;
  if not Assigned(lRecord._File) or (lRecord.NameChangeRefusal(lIdentity, False, lText) <> ncrNone) or SameText(lIdentity, lNew) then begin
    aLines.Add('probe' + #9 + 'skipped: the record is renamed, removed or refused');
    Exit;
  end;
  xeChangeNameStamp('probeplanstart');
  lRecord._File.PlanNameChange(lRecord, lNew, True, lPlan);
  xeChangeNameStamp('probeplan');
  aLines.Add('probeplan' + #9 + 'refusal ' + IntToStr(Ord(lPlan.Refusal)) + #9 + 'renames ' + IntToStr(Length(lPlan.Renames)) + #9 +
    'left ' + IntToStr(Length(lPlan.Left)) + #9 + 'fields ' + IntToStr(Length(lPlan.Fields)) + #9 + 'values ' +
    IntToStr(Length(lPlan.Values)) + #9 + 'reports ' + IntToStr(Length(lPlan.Reports)) + #9 + 'filters ' + IntToStr(Length(lPlan.Filters)));
  if lPlan.Refusal <> ncrNone then
    Exit;
  for var lRound := 1 to 3 do begin
    lLabels := TxeChangeNameLabels.Capture(lPlan);
    xeChangeNameStamp('probelabels');
  end;
  aLines.Add('probelabels' + #9 + 'items ' + IntToStr(Length(lLabels.Items)));
  for var lRound := 1 to 3 do begin
    lForecast := xeChangeNameForecast(lPlan, lLabels);
    xeChangeNameStamp('probeforecast');
  end;
  for var lRound := 1 to 3 do begin
    lOutcome := xeChangeNameOutcomeLines(lPlan, lLabels, cnoCompleted, '');
    xeChangeNameStamp('probeoutcome');
  end;
  var lOrder: TArray<Integer>;
  SetLength(lOrder, Length(lPlan.Fields));
  for var i := 0 to High(lOrder) do
    lOrder[i] := i;
  var lFields := lPlan.Fields;
  var lSortLabels := lLabels;
  TArray.Sort<Integer>(lOrder, TComparer<Integer>.Construct(
    function(const aLeft, aRight: Integer): Integer
    begin
      Result := CompareText(lSortLabels.NameOf(lFields[aLeft].Rec), lSortLabels.NameOf(lFields[aRight].Rec));
      if Result = 0 then
        Result := CompareText(lSortLabels.FileOf(lFields[aLeft].Rec), lSortLabels.FileOf(lFields[aRight].Rec));
      if Result = 0 then
        Result := aLeft - aRight;
    end));
  xeChangeNameStamp('probesort');
  var lSorted: TArray<string>;
  SetLength(lSorted, Length(lOrder));
  for var i := 0 to High(lOrder) do
    lSorted[i] := IntToStr(Succ(lOrder[i])) + #9 + lLabels.NameOf(lFields[lOrder[i]].Rec) + #9 + lLabels.FileOf(lFields[lOrder[i]].Rec);
  aLines.Add('probetext' + #9 + 'forecast lines ' + IntToStr(Length(lForecast)) + #9 + 'outcome lines ' + IntToStr(Length(lOutcome)));
  TFile.WriteAllLines(TPath.Combine(aOut, 'probe-forecast.txt'), lForecast);
  TFile.WriteAllLines(TPath.Combine(aOut, 'probe-outcome.txt'), lOutcome);
  TFile.WriteAllLines(TPath.Combine(aOut, 'probe-sort.txt'), lSorted);
end;

procedure TestChangeFormIDRecordLines(aLines: TStrings; const aWhen: string; const aRecords: TDynMainRecords;
  const aBefore: TArray<TwbFormID>);
var
  lMaster : IwbMainRecord;
  lOther  : IwbMainRecord;
begin
  for var i := Low(aRecords) to High(aRecords) do begin
    if not Assigned(aRecords[i]._File) then begin
      aLines.Add('rec' + #9 + aWhen + #9 + IntToStr(i) + #9 + TestChangeFormIDText(aBefore[i]) + #9 + 'removed');
      Continue;
    end;
    lMaster := aRecords[i].MasterOrSelf;
    aLines.Add('rec' + #9 + aWhen + #9 + IntToStr(i) + #9 + TestChangeFormIDText(aBefore[i]) + #9 +
      TestChangeFormIDText(aRecords[i].LoadOrderFormID) + #9 + aRecords[i]._File.FileName + #9 + string(aRecords[i].Signature) + #9 +
      aRecords[i].EditorID + #9 + 'master ' + lMaster._File.FileName + #9 + 'refby ' + IntToStr(lMaster.ReferencedByCount) + #9 +
      'overrides ' + IntToStr(lMaster.OverrideCount));
    for var j := 0 to Pred(lMaster.ReferencedByCount) do begin
      lOther := lMaster.ReferencedBy[j];
      aLines.Add('refby' + #9 + aWhen + #9 + IntToStr(i) + #9 + TestChangeFormIDText(lOther.LoadOrderFormID) + #9 +
        string(lOther.Signature) + #9 + lOther._File.FileName + #9 + 'editable ' + BoolToStr(lOther.IsEditable, True));
    end;
    for var j := 0 to Pred(lMaster.OverrideCount) do begin
      lOther := lMaster.Overrides[j];
      aLines.Add('override' + #9 + aWhen + #9 + IntToStr(i) + #9 + IntToStr(j) + #9 + TestChangeFormIDText(lOther.LoadOrderFormID) + #9 +
        lOther._File.FileName);
    end;
  end;
end;

procedure TxeTestFormHelper.DoTestChangeFormID;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := not xeTestSwitches.KeepEditWarn;
  CheckResult := 2;
  TestHost.TestChangeFormIDLines := TStringList.Create;
  TestHost.TestChangeFormIDLines.Add('# xEdit change FormID probe');
  TestHost.TestChangeFormIDLines.Add('# ' + xeApplicationTitle);
  TestHost.TestChangeFormIDLines.Add('# records = ' + xeTestSwitches.ChangeFormIDRecords + ', shift = ' +
    BoolToStr(xeTestSwitches.ChangeFormIDShift, True) + ', target = ' + xeTestSwitches.ChangeFormIDTarget + ', ids = ' +
    xeTestSwitches.ChangeFormIDIds + ', answers = ' + xeTestSwitches.ChangeFormIDAnswers + ', refs = ' +
    xeTestSwitches.ChangeFormIDRefs + ', compareto = ' + xeTestSwitches.ChangeFormIDCompareTo + ', op = ' +
    xeTestSwitches.ChangeFormIDOp + ', csv = ' + ExtractFileName(xeTestSwitches.ChangeFormIDCsv) + ', view = ' +
    xeTestSwitches.ChangeFormIDView);
  TestHost.TestChangeFormIDLines.Add('# Columns, tab separated: what / details');
  TestHost.TestChangeFormIDTimer := TTimer.Create(Self);
  TestHost.TestChangeFormIDTimer.Interval := 500;
  TestHost.TestChangeFormIDTimer.OnTimer := TestChangeFormIDRunTimer;
  TestHost.TestChangeFormIDTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestChangeFormIDRunTimer(Sender: TObject);

  function FindFile(const aName: string): IwbFile;
  begin
    Result := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, aName) then
        Exit(Files[i]);
  end;

  procedure AddUnused(aLines: TStrings; const aWhat, aList: string; aUsed: Integer);
  var
    lListed : TArray<string>;
  begin
    if aList = '' then
      Exit;
    lListed := aList.Split([',']);
    if aUsed < Length(lListed) then
      aLines.Add('unusedanswers' + #9 + aWhat + #9 + IntToStr(Length(lListed) - aUsed) + #9 +
        string.Join(',', lListed, aUsed, Length(lListed) - aUsed));
  end;

  function FindRecord(const aSpec: string): IwbMainRecord;
  var
    lAt   : Integer;
    lFile : IwbFile;
  begin
    lAt := aSpec.LastIndexOf('@');
    if lAt < 1 then
      raise Exception.Create('not <EditorID>@<module>: ' + aSpec);
    lFile := FindFile(aSpec.Substring(lAt + 1));
    if not Assigned(lFile) then
      raise Exception.Create(aSpec.Substring(lAt + 1) + ' is not loaded');
    for var j := 0 to Pred(lFile.RecordCount) do
      if SameText(lFile.Records[j].EditorID, aSpec.Substring(0, lAt)) then
        Exit(lFile.Records[j]);
    raise Exception.Create('no record ' + aSpec.Substring(0, lAt) + ' in ' + lFile.FileName);
  end;

var
  lLines  : TStringList;
  lRecord : IwbMainRecord;
  lNode   : PVirtualNode;
  lFirst  : PVirtualNode;
  lState  : TKeyboardState;
  lShift  : Byte;
  lMenuItem : TMenuItem;
  lShowView : Boolean;
  lSelFiles : TArray<IwbFile>;
  lSelFile  : IwbFile;
begin
  TestHost.TestChangeFormIDTimer.Enabled := False;
  lLines := TestHost.TestChangeFormIDLines;
  try
    var lRefBy := xeTestSwitches.ChangeFormIDOp.StartsWith('refby', True);
    TestHost.TestChangeFormIDTarget := nil;
    if (xeTestSwitches.ChangeFormIDTarget <> '') and not SameText(xeTestSwitches.ChangeFormIDTarget, 'new') then begin
      TestHost.TestChangeFormIDTarget := FindFile(xeTestSwitches.ChangeFormIDTarget);
      if not Assigned(TestHost.TestChangeFormIDTarget) then
        raise Exception.Create(xeTestSwitches.ChangeFormIDTarget + ' is not loaded');
    end;
    TestHost.TestChangeFormIDRecords := nil;
    TestHost.TestChangeFormIDBefore := nil;
    lSelFiles := nil;
    for var lSpec in xeTestSwitches.ChangeFormIDRecords.Split([',']) do begin
      if lSpec.StartsWith('@') and (SameText(xeTestSwitches.ChangeFormIDOp, 'setvwd') or
         SameText(xeTestSwitches.ChangeFormIDOp, 'setvwdinto') or SameText(xeTestSwitches.ChangeFormIDOp, 'createseq')) then begin
        lSelFile := FindFile(lSpec.Substring(1));
        if not Assigned(lSelFile) then
          raise Exception.Create(lSpec.Substring(1) + ' is not loaded');
        lSelFiles := lSelFiles + [lSelFile];
        lLines.Add('selectedfile' + #9 + IntToStr(High(lSelFiles)) + #9 + lSelFile.FileName + #9 + 'editable ' +
          BoolToStr(lSelFile.IsEditable, True));
        Continue;
      end;
      lRecord := FindRecord(lSpec);
      TestHost.TestChangeFormIDRecords := TestHost.TestChangeFormIDRecords + [lRecord];
      TestHost.TestChangeFormIDBefore := TestHost.TestChangeFormIDBefore + [lRecord.LoadOrderFormID];
      lLines.Add('selected' + #9 + IntToStr(High(TestHost.TestChangeFormIDRecords)) + #9 + lRecord._File.FileName + #9 +
        lSpec.Substring(0, lSpec.LastIndexOf('@')) + #9 + TestChangeFormIDText(lRecord.LoadOrderFormID) + #9 +
        string(lRecord.Signature) + #9 + 'editable ' + BoolToStr(lRecord.IsEditable, True));
    end;
    if xeTestSwitches.ChangeFormIDBuild <> '' then
      for var lBuildFile in xeContext.Files do begin
        var lBuild := SameText(xeTestSwitches.ChangeFormIDBuild, 'all') and lBuildFile.ReferenceBuildOffered;
        for var lBuildName in xeTestSwitches.ChangeFormIDBuild.Split([',']) do
          if SameText(lBuildName, lBuildFile.FileName) then
            lBuild := True;
        if lBuild then begin
          lBuildFile.BuildRef;
          lLines.Add('built' + #9 + lBuildFile.FileName + #9 + 'complete ' + BoolToStr(lBuildFile.ReferencesComplete, True));
        end;
      end;
    TestChangeFormIDRecordLines(lLines, 'before', TestHost.TestChangeFormIDRecords, TestHost.TestChangeFormIDBefore);
    TestChangeFormIDFiles(lLines, 'before', Files);

    lShowView := SameText(xeTestSwitches.ChangeFormIDOp, 'changerefs') and (xeTestSwitches.ChangeFormIDView = '');
    if SameText(xeTestSwitches.ChangeFormIDOp, 'changerefs') and (xeTestSwitches.ChangeFormIDView <> '') and
       not SameText(xeTestSwitches.ChangeFormIDView, 'none') then begin
      lNode := FrontNav.FindNodeForElement(FindRecord(xeTestSwitches.ChangeFormIDView));
      if not Assigned(lNode) then
        raise Exception.Create('no nav node for ' + xeTestSwitches.ChangeFormIDView);
      FrontNav.vstNav.ClearSelection;
      FrontNav.vstNav.FocusedNode := lNode;
      FrontNav.vstNav.Selected[lNode] := True;
      if FrontView.tmrPendingSetActive.Enabled then
        FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
    end;

    if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamedeep') then begin
      QueryPerformanceCounter(xeChangeNameStampBase);
      xeChangeNameStampLines := lLines;
      xeChangeNameStamp('expandstart');
      FrontNav.vstNav.FullExpand;
      var lInitialized := 0;
      var lCounted := FrontNav.vstNav.GetFirstInitialized;
      while Assigned(lCounted) do begin
        Inc(lInitialized);
        lCounted := FrontNav.vstNav.GetNextInitialized(lCounted);
      end;
      xeChangeNameStamp('expanded');
      lLines.Add('navdeep' + #9 + 'initialized ' + IntToStr(lInitialized));
    end;
    lFirst := nil;
    FrontNav.vstNav.ClearSelection;
    if SameText(xeTestSwitches.ChangeFormIDOp, 'batchrefs') or SameText(xeTestSwitches.ChangeFormIDOp, 'localize') then begin
      lFirst := FrontNav.FindNodeForElement(TestHost.TestChangeFormIDTarget);
      if not Assigned(lFirst) then
        raise Exception.Create('no nav node for ' + TestHost.TestChangeFormIDTarget.FileName);
      FrontNav.vstNav.FocusedNode := lFirst;
      FrontNav.vstNav.Selected[lFirst] := True;
    end else if lRefBy then begin
      lFirst := FrontNav.FindNodeForElement(FindRecord(xeTestSwitches.ChangeFormIDView));
      if not Assigned(lFirst) then
        raise Exception.Create('no nav node for ' + xeTestSwitches.ChangeFormIDView);
      FrontNav.vstNav.FocusedNode := lFirst;
      FrontNav.vstNav.Selected[lFirst] := True;
    end else
      for lRecord in TestHost.TestChangeFormIDRecords do begin
        lNode := FrontNav.FindNodeForElement(lRecord);
        if not Assigned(lNode) then
          raise Exception.Create('no nav node for ' + lRecord.Name);
        if not Assigned(lFirst) then begin
          lFirst := lNode;
          FrontNav.vstNav.FocusedNode := lNode;
        end;
        FrontNav.vstNav.Selected[lNode] := True;
      end;
    for lSelFile in lSelFiles do begin
      lNode := FrontNav.FindNodeForElement(lSelFile);
      if not Assigned(lNode) then
        raise Exception.Create('no nav node for ' + lSelFile.FileName);
      if not Assigned(lFirst) then begin
        lFirst := lNode;
        FrontNav.vstNav.FocusedNode := lNode;
      end;
      FrontNav.vstNav.Selected[lNode] := True;
    end;
    pmuNavPopup(nil);
    if lRefBy then
      TestRefByShow(lLines);
    if SameText(xeTestSwitches.ChangeFormIDOp, 'copyrows') then begin
      var lViewSpec := xeTestSwitches.ChangeFormIDView;
      var lNavRoute := lViewSpec.StartsWith('nav:', True);
      if lNavRoute then
        lViewSpec := lViewSpec.Substring(4);
      if xeTestSwitches.ChangeFormIDPinned <> '' then begin
        FrontNav.vstNav.ClearSelection;
        lFirst := nil;
        for var lSpec in xeTestSwitches.ChangeFormIDPinned.Split([',']) do begin
          lNode := FrontNav.FindNodeForElement(FindRecord(lSpec));
          if not Assigned(lNode) then
            raise Exception.Create('no nav node for ' + lSpec);
          if not Assigned(lFirst) then begin
            lFirst := lNode;
            FrontNav.vstNav.FocusedNode := lNode;
          end;
          FrontNav.vstNav.Selected[lNode] := True;
        end;
        FrontNav.vstNavChange(FrontNav.vstNav, FrontNav.vstNav.FocusedNode);
        if FrontView.tmrPendingSetActive.Enabled then
          FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
        FrontView.bnPinned.Down := True;
        FrontView.bnPinnedClick(FrontView.bnPinned);
        FrontNav.vstNav.ClearSelection;
        lFirst := nil;
        for var lSelected in TestHost.TestChangeFormIDRecords do begin
          lNode := FrontNav.FindNodeForElement(lSelected);
          if not Assigned(lNode) then
            raise Exception.Create('no nav node for ' + lSelected.Name);
          if not Assigned(lFirst) then begin
            lFirst := lNode;
            FrontNav.vstNav.FocusedNode := lNode;
          end;
          FrontNav.vstNav.Selected[lNode] := True;
        end;
        FrontNav.vstNavChange(FrontNav.vstNav, FrontNav.vstNav.FocusedNode);
      end else if lNavRoute then
        FrontNav.vstNavChange(FrontNav.vstNav, FrontNav.vstNav.FocusedNode)
      else
        FrontView.SetActiveRecord(TestHost.TestChangeFormIDRecords);
      if FrontView.tmrPendingSetActive.Enabled then
        FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
      if lNavRoute or (xeTestSwitches.ChangeFormIDPinned <> '') then begin
        var lShown := '';
        var lShownRecord: IwbMainRecord;
        for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do begin
          if lShown <> '' then
            lShown := lShown + ',';
          if Supports(FrontView.ActiveRecords[i].Element, IwbMainRecord, lShownRecord) then
            lShown := lShown + lShownRecord.EditorID + '@' + lShownRecord._File.FileName;
        end;
        lLines.Add('viewrecords' + #9 + lShown + #9 + 'pinned ' + BoolToStr(FrontView.IsPinned, True) + #9 + 'nav selected ' +
          IntToStr(FrontNav.vstNav.SelectedCount));
      end;
      var lSource := FindRecord(lViewSpec);
      var lColumn := -1;
      for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
        if Assigned(FrontView.ActiveRecords[i].Element) and FrontView.ActiveRecords[i].Element.Equals(lSource) then
          lColumn := i;
      FrontView.vstView.FocusedColumn := Succ(lColumn);
      FrontView.vstViewFocusedNode := FrontView.vstView.GetFirst;
      pmuViewPopup(nil);
      lLines.Add('view' + #9 + 'columns ' + IntToStr(Length(FrontView.ActiveRecords)) + #9 + 'source ' + lSource.EditorID + ' column ' +
        IntToStr(lColumn));
    end;
    if SameText(xeTestSwitches.ChangeFormIDOp, 'changerefs') then
      lMenuItem := mniNavChangeReferencingRecords
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'batchrefs') then
      lMenuItem := mniNavBatchChangeReferencingRecords
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'cleanupinjected') then
      lMenuItem := mniNavCleanupInjected
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'localize') then
      lMenuItem := mniNavLocalizationSwitch
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'locview') or SameText(xeTestSwitches.ChangeFormIDOp, 'viewadd') then
      lMenuItem := nil
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'setvwd') then
      lMenuItem := mniNavSetVWDAuto
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'setvwdinto') then
      lMenuItem := mniNavSetVWDAutoInto
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'copyidle') then
      lMenuItem := mniNavCopyIdle
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'copyspawnrate') then
      lMenuItem := mniNavCopyAsSpawnRateOverride
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'copyrows') then
      lMenuItem := mniViewCopyMultipleToSelectedRecords
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'createseq') then
      lMenuItem := mniNavCreateSEQFile
    else if SameText(xeTestSwitches.ChangeFormIDOp, 'savemessages') then
      lMenuItem := mniMessagesSaveSelected
    else if xeTestSwitches.ChangeFormIDOp.StartsWith('changename', True) then
      lMenuItem := mniNavChangeName
    else if lRefBy then
      lMenuItem := TestRefByMenuItem
    else
      lMenuItem := mniNavChangeFormID;
    if Assigned(lMenuItem) then
      lLines.Add('menu' + #9 + LowerCase(xeTestSwitches.ChangeFormIDOp) + ' ' + BoolToStr(lMenuItem.Visible, True) + #9 + 'selected ' +
        IntToStr(FrontNav.vstNav.SelectedCount) + #9 + 'focused first ' + BoolToStr(FrontNav.vstNav.FocusedNode = lFirst, True));
    if lMenuItem = mniNavLocalizationSwitch then begin
      lLines.Add('caption' + #9 + StripHotkey(lMenuItem.Caption) + #9 + 'submenu ' + BoolToStr(mniNavLocalization.Visible, True));
      TestChangeFormIDLocalization(lLines, 'before', TestHost.TestChangeFormIDTarget);
    end;
    if lShowView and FrontView.tmrPendingSetActive.Enabled then
      FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
    if SameText(xeTestSwitches.ChangeFormIDOp, 'changerefs') then
      if Assigned(FrontView.ActiveRecord) then
        lLines.Add('view' + #9 + FrontView.ActiveRecord.Name + #9 + FrontView.ActiveRecord._File.FileName + #9 + 'master ' +
          FrontView.ActiveRecord.MasterOrSelf._File.FileName + #9 + 'refby ' + IntToStr(FrontView.ActiveRecord.MasterOrSelf.ReferencedByCount))
      else
        lLines.Add('view' + #9 + 'none');

    lShift := 0;
    if xeTestSwitches.ChangeFormIDShift then begin
      GetKeyboardState(lState);
      lShift := lState[VK_SHIFT];
      lState[VK_SHIFT] := lState[VK_SHIFT] or $80;
      SetKeyboardState(lState);
    end;
    lLines.Add('call' + #9 + 'shift ' + BoolToStr(GetKeyState(VK_SHIFT) < 0, True));
    if xeTestSwitches.FileLists <> '' then
      TestWriteFileLists;
    TestHost.TestChangeFormIDMessages := mmoMessages.Lines.Count;

    TestHost.TestChangeFormIDAnswer := TTimer.Create(Self);
    TestHost.TestChangeFormIDAnswer.Interval := 100;
    TestHost.TestChangeFormIDAnswer.OnTimer := TestChangeFormIDAnswerTimer;
    TestHost.TestChangeFormIDAnswer.Enabled := True;

    var lWasLoaderDone := xeContext.LoaderDone;
    if xeTestSwitches.ChangeFormIDLoading then begin
      xeContext.LoaderDone := False;
      lLines.Add('loading' + #9 + 'True');
    end;
    _TestChangeFormIDSink := lLines;
    _TestChangeFormIDPrevProgress := _wbProgressCallback;
    _wbProgressCallback := TestChangeFormIDProgress;
    try
      try
        if xeTestSwitches.ChangeFormIDClick and Assigned(lMenuItem) then begin
          lLines.Add('click' + #9 + lMenuItem.Name + #9 + 'enabled ' + BoolToStr(lMenuItem.Enabled, True));
          lMenuItem.Click;
        end else if lMenuItem = mniNavChangeReferencingRecords then
          mniNavChangeReferencingRecordsClick(lMenuItem)
        else if lMenuItem = mniNavBatchChangeReferencingRecords then
          mniNavBatchChangeReferencingRecordsClick(lMenuItem)
        else if lMenuItem = mniNavCleanupInjected then
          mniNavCleanupInjectedClick(lMenuItem)
        else if lMenuItem = mniNavLocalizationSwitch then
          mniNavLocalizationSwitchClick(lMenuItem)
        else if lMenuItem = mniNavSetVWDAuto then
          mniNavSetVWDAutoClick(lMenuItem)
        else if lMenuItem = mniNavSetVWDAutoInto then
          mniNavSetVWDAutoIntoClick(lMenuItem)
        else if lMenuItem = mniNavCopyIdle then
          mniNavCopyIdleClick(lMenuItem)
        else if lMenuItem = mniNavCopyAsSpawnRateOverride then
          mniNavCopyIntoClick(lMenuItem)
        else if lMenuItem = mniViewCopyMultipleToSelectedRecords then
          mniViewCopyMultipleToSelectedRecordsClick(lMenuItem)
        else if lMenuItem = mniNavCreateSEQFile then
          mniNavCreateSEQFileClick(lMenuItem)
        else if lMenuItem = mniNavChangeName then begin
          pgMain.ActivePage := tbsView;
          var lPinnedOp := SameText(xeTestSwitches.ChangeFormIDOp, 'changenamepinned');
          var lPinnedState: TFunc<string, string> := function(aWhen: string): string
            begin
              var lShownRecs := '';
              var lPinRec: IwbMainRecord;
              for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do begin
                if lShownRecs <> '' then
                  lShownRecs := lShownRecs + ',';
                if Supports(FrontView.ActiveRecords[i].Element, IwbMainRecord, lPinRec) and Assigned(lPinRec._File) then
                  lShownRecs := lShownRecs + lPinRec.EditorID + '@' + lPinRec._File.FileName;
              end;
              var lHeads := '';
              for var i := 1 to Pred(FrontView.vstView.Header.Columns.Count) do
                lHeads := lHeads + #9 + FrontView.vstView.Header.Columns[i].Text;
              Result := 'pinnedview' + #9 + aWhen + #9 + 'pinned ' + BoolToStr(FrontView.IsPinned, True) + #9 + 'records ' +
                lShownRecs + #9 + 'path ' + lblPath.Text + lHeads;
            end;
          if lPinnedOp then begin
            var lPinTarget := FrontNav.vstNav.FocusedNode;
            FrontNav.vstNav.ClearSelection;
            var lFirstPin: PVirtualNode := nil;
            for var lPinSpec in xeTestSwitches.ChangeFormIDPinned.Split([',']) do begin
              var lPinNode := FrontNav.FindNodeForElement(FindRecord(lPinSpec));
              if not Assigned(lPinNode) then
                raise Exception.Create('Change NAME test: no nav node for ' + lPinSpec);
              if not Assigned(lFirstPin) then begin
                lFirstPin := lPinNode;
                FrontNav.vstNav.FocusedNode := lPinNode;
              end;
              FrontNav.vstNav.Selected[lPinNode] := True;
            end;
            FrontNav.vstNavChange(FrontNav.vstNav, FrontNav.vstNav.FocusedNode);
            if FrontView.tmrPendingSetActive.Enabled then
              FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
            FrontView.bnPinned.Down := True;
            FrontView.bnPinnedClick(FrontView.bnPinned);
            FrontNav.vstNav.ClearSelection;
            FrontNav.vstNav.FocusedNode := lPinTarget;
            FrontNav.vstNav.Selected[lPinTarget] := True;
            FrontNav.vstNavChange(FrontNav.vstNav, lPinTarget);
            if FrontView.tmrPendingSetActive.Enabled then
              FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
            lLines.Add(lPinnedState('before'));
          end;
          var lExpandOp := SameText(xeTestSwitches.ChangeFormIDOp, 'changenameexpand');
          var lExpandNode: PVirtualNode := nil;
          var lExpandState: TFunc<string, string> := function(aWhen: string): string
            begin
              var lAll := 0;
              var lInit := 0;
              var lKid := FrontNav.vstNav.GetFirstChildNoInit(lExpandNode);
              while Assigned(lKid) do begin
                Inc(lAll);
                if vsInitialized in lKid.States then
                  Inc(lInit);
                lKid := FrontNav.vstNav.GetNextSiblingNoInit(lKid);
              end;
              Result := 'expandgroup' + #9 + aWhen + #9 + 'children ' + IntToStr(lAll) + #9 + 'initialized ' + IntToStr(lInit) +
                #9 + 'expanded ' + BoolToStr(FrontNav.vstNav.Expanded[lExpandNode], True) + #9 + 'sortcolumn ' +
                IntToStr(FrontNav.vstNav.Header.SortColumn);
            end;
          var lGroupOrder: TFunc<string> := function: string
            begin
              Result := '';
              var lKid := FrontNav.vstNav.GetFirstChild(lExpandNode);
              while Assigned(lKid) do begin
                var lKidData: PNavNodeData := FrontNav.vstNav.GetNodeData(lKid);
                var lKidRec: IwbMainRecord;
                if Result <> '' then
                  Result := Result + ',';
                if Assigned(lKidData) and Supports(lKidData.Element, IwbMainRecord, lKidRec) then
                  Result := Result + lKidRec.EditorID
                else
                  Result := Result + '?';
                lKid := FrontNav.vstNav.GetNextSibling(lKid);
              end;
            end;
          if lExpandOp then begin
            var lExpandRec := FindRecord(xeTestSwitches.ChangeFormIDView);
            lExpandNode := FrontNav.FindNodeForElement(lExpandRec.Container);
            if not Assigned(lExpandNode) then
              raise Exception.Create('Change NAME test: no nav node for the group of ' + xeTestSwitches.ChangeFormIDView);
            FrontNav.vstNav.Header.SortColumn := 1;
            FrontNav.vstNav.Header.SortDirection := sdAscending;
            FrontNav.vstNav.FullyVisible[lExpandNode] := True;
            FrontNav.vstNav.Expanded[lExpandNode] := True;
            lLines.Add(lExpandState('before'));
          end;
          if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamelastnil') or
             SameText(xeTestSwitches.ChangeFormIDOp, 'changenamelastnilmsg') then begin
            FrontNav.vstNavChange(FrontNav.vstNav, FrontNav.vstNav.FocusedNode);
            if FrontView.tmrPendingSetActive.Enabled then
              FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
          end;
          var lRefByNoteOp := SameText(xeTestSwitches.ChangeFormIDOp, 'changenamerefbynote');
          var lRefByOp := lRefByNoteOp or SameText(xeTestSwitches.ChangeFormIDOp, 'changenamerefby');
          var lRefByRows: TFunc<string> := function: string
            begin
              Result := IntToStr(vstReferencedBy.RootNodeCount) + ':';
              vstReferencedBy.SelectAll(False);
              for var lRefBy in GetRefBySelectionAsMainRecords do
                Result := Result + ' ' + lRefBy.EditorID + '@' + lRefBy._File.FileName;
              vstReferencedBy.ClearSelection;
            end;
          var lRefByText: TFunc<string> := function: string
            begin
              Result := IntToStr(vstReferencedBy.RootNodeCount) + ':';
              var lRefByNode := vstReferencedBy.GetFirst;
              while Assigned(lRefByNode) do begin
                Result := Result + ' ' + vstReferencedBy.Text[lRefByNode, 0, False] + ' | ' + vstReferencedBy.Text[lRefByNode, 3, False] + ';';
                lRefByNode := vstReferencedBy.GetNext(lRefByNode);
              end;
            end;
          var lRefByState: TFunc<string, string> := function(aWhen: string): string
            begin
              var lRefByActive := '<none>';
              if Assigned(FrontView.ActiveRecord) then
                lRefByActive := FrontView.ActiveRecord.EditorID + ' referenced by ' + IntToStr(FrontView.ActiveRecord.MasterOrSelf.ReferencedByCount);
              Result := 'refbystate' + #9 + aWhen + #9 + 'active ' + lRefByActive + #9 + 'timer ' +
                BoolToStr(FrontView.tmrPendingSetActive.Enabled, True) + #9 + 'tab visible ' + BoolToStr(tbsReferencedBy.TabVisible, True) +
                #9 + 'page ' + pgMain.ActivePage.Name;
            end;
          var lRefByNote: TFunc<string, string> := function(aWhen: string): string
            begin
              var lNoteActive := '<none>';
              if Assigned(FrontView.ActiveRecord) then
                lNoteActive := FrontView.ActiveRecord.EditorID;
              var lNoteShown := Assigned(lblReferencedByNote) and lblReferencedByNote.Visible;
              var lNoteText := '';
              if lNoteShown then
                lNoteText := lblReferencedByNote.Caption;
              Result := 'refbynote' + #9 + aWhen + #9 + 'active ' + lNoteActive + #9 + 'note ' + BoolToStr(lNoteShown, True) +
                #9 + 'tab visible ' + BoolToStr(tbsReferencedBy.TabVisible, True) + #9 + 'stop ' + xeContext.NameReferencesStop +
                #9 + lNoteText;
            end;
          if lRefByOp then begin
            if not lRefByNoteOp then
              for var lRefFile in xeContext.Files do
                if lRefFile.ReferenceBuildOffered then
                  lRefFile.BuildRef;
            if FrontView.tmrPendingSetActive.Enabled then
              FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
            var lRefByShown := TestHost.TestChangeFormIDRecords[0];
            if xeTestSwitches.ChangeFormIDView <> '' then
              lRefByShown := FindRecord(xeTestSwitches.ChangeFormIDView);
            DoSetActiveRecord(IwbMainRecord(nil));
            DoSetActiveRecord(lRefByShown);
            Application.ProcessMessages;
            pgMain.ActivePage := tbsReferencedBy;
            pgMainChange(pgMain);
            Application.ProcessMessages;
            lLines.Add(lRefByState('before'));
            lLines.Add('refbyrows' + #9 + 'before' + #9 + lRefByRows());
            lLines.Add('refbytext' + #9 + 'before' + #9 + lRefByText());
            if lRefByNoteOp then
              lLines.Add(lRefByNote('before'));
            pgMain.ActivePage := tbsView;
            pgMainChange(pgMain);
            Application.ProcessMessages;
          end;
          if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamelastnilmsg') then
            pgMain.ActivePage := tbsMessages;
          lLines.Add('pagestart' + #9 + pgMain.ActivePage.Name);
          lLines.Add('viewstart' + #9 + 'nodes ' + IntToStr(FrontView.vstView.RootNodeCount));
          var lNavChanges := FrontNav.TestNavChangeCount;
          if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamelastnil') or
             SameText(xeTestSwitches.ChangeFormIDOp, 'changenamelastnilmsg') then
            FrontNav.vstNavLastChangeNode := nil
          else if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamenofocus') then
            FrontNav.vstNav.FocusedNode := nil;
          lLines.Add('pathstart' + #9 + 'visible ' + BoolToStr(lblPath.Visible, True) + #9 + 'focus ' +
            BoolToStr(Assigned(FrontNav.vstNav.FocusedNode), True) + #9 + 'selected ' + IntToStr(FrontNav.vstNav.SelectedCount));
          var lActiveName: TFunc<string> := function: string
            begin
              if Assigned(FrontView.ActiveRecord) then
                Result := FrontView.ActiveRecord.EditorID
              else
                Result := '<none>';
            end;
          var lPending := xeTestSwitches.ChangeFormIDOp.StartsWith('changenamepending', True);
          if lPending then begin
            var lTargetNode := FrontNav.vstNav.FocusedNode;
            var lShownNode := FrontNav.FindNodeForElement(FindRecord(xeTestSwitches.ChangeFormIDView));
            if not Assigned(lShownNode) or not Assigned(lTargetNode) then
              raise Exception.Create('Change NAME test: no nav node for ' + xeTestSwitches.ChangeFormIDView);
            FrontNav.vstNav.ClearSelection;
            FrontNav.vstNav.FocusedNode := lShownNode;
            FrontNav.vstNav.Selected[lShownNode] := True;
            FrontNav.vstNavChange(FrontNav.vstNav, lShownNode);
            if FrontView.tmrPendingSetActive.Enabled then
              FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
            lLines.Add('pending' + #9 + 'shown' + #9 + 'active ' + lActiveName());
            FrontNav.vstNav.ClearSelection;
            FrontNav.vstNav.FocusedNode := lTargetNode;
            FrontNav.vstNav.Selected[lTargetNode] := True;
            FrontNav.vstNavChange(FrontNav.vstNav, lTargetNode);
            if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamependingmsg') then
              pgMain.ActivePage := tbsMessages;
            lLines.Add('pending' + #9 + 'before' + #9 + 'timer ' + BoolToStr(FrontView.tmrPendingSetActive.Enabled, True) + #9 + 'active ' +
              lActiveName() + #9 + 'page ' + pgMain.ActivePage.Name);
          end;
          if SameText(xeTestSwitches.ChangeFormIDOp, 'changenameclosing') then begin
            CloseDeferred := True;
            pmuNavPopup(nil);
            lLines.Add('closinggate' + #9 + 'popup visible ' + BoolToStr(mniNavChangeName.Visible, True));
            mniNavChangeNameClick(lMenuItem);
            lLines.Add('closinggate' + #9 + 'returned');
            var lF2Key: Word := VK_F2;
            FrontNav.vstNavKeyDown(FrontNav.vstNav, lF2Key, []);
            CloseDeferred := False;
            lLines.Add('closinggate' + #9 + 'f2 returned');
          end else if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamef2') then begin
            var lKey: Word := VK_F2;
            FrontNav.vstNavKeyDown(FrontNav.vstNav, lKey, []);
          end else if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamedeep') and lMenuItem.Visible then begin
            var lStampHook: TProc := nil;
            lStampHook := procedure
              begin
                xeChangeNameStamp('planstart');
                TestHost.TestChangeNamePlanHook := lStampHook;
              end;
            TestHost.TestChangeNamePlanHook := lStampHook;
            xeChangeNameStamp('click');
            mniNavChangeNameClick(lMenuItem);
            xeChangeNameStamp('returned');
            TestHost.TestChangeNamePlanHook := nil;
            lStampHook := nil;
            TestChangeNameProbe(lLines, TestHost.TestChangeFormIDRecords, xeTestSwitches.ChangeFormIDIds, xeTestSwitches.ChangeFormIDOut);
            xeChangeNameStampLines := nil;
          end else if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamedirect') or lMenuItem.Visible then
            mniNavChangeNameClick(lMenuItem)
          else
            lLines.Add('notclicked' + #9 + 'the menu item is hidden');
          for var lXLine in lLines.ToStringArray do
            if lXLine.StartsWith('xbutton' + #9) and lXLine.Contains(#9 + 'before' + #9) then begin
              var lXToken := lXLine.Split([#9])[1];
              var lXState: TFunc<string> := function: string
              begin
                var lBack := 0;
                if Assigned(FrontView.BackHistory) then
                  lBack := FrontView.BackHistory.Count;
                var lFwd := 0;
                if Assigned(FrontView.ForwardHistory) then
                  lFwd := FrontView.ForwardHistory.Count;
                var lActive := '<none>';
                if Assigned(FrontView.ActiveRecord) then
                  lActive := FrontView.ActiveRecord.EditorID;
                var lPage := '<none>';
                if Assigned(pgMain.ActivePage) then
                  lPage := pgMain.ActivePage.Name;
                Result := 'back ' + IntToStr(lBack) + #9 + 'forward ' + IntToStr(lFwd) + #9 + 'page ' + lPage + #9 + 'active ' + lActive +
                  #9 + 'nested ' + BoolToStr(InNestedLoop, True);
              end;
              lLines.Add('xbutton' + #9 + lXToken + #9 + 'controlbefore' + #9 + lXState());
              var lXButton: NativeUInt := 1;
              if lXToken.StartsWith('xfwd:') then
                lXButton := 2;
              var lXPosted: Boolean := PostMessage(Handle, 524 {WM_XBUTTONUP}, lXButton shl 16, 0);
              lLines.Add('xbutton' + #9 + lXToken + #9 + 'controlposted ' + BoolToStr(lXPosted, True));
              Application.ProcessMessages;
              lLines.Add('xbutton' + #9 + lXToken + #9 + 'controlafter' + #9 + lXState());
              Break;
            end;
          for var lRefsFile in xeChangeNameRefsFiles do
            lLines.Add('refsbuild' + #9 + 'after' + #9 + lRefsFile.FileName + #9 + BoolToStr(fsRefsBuild in lRefsFile.FileStates, True));
          xeChangeNameRefsFiles := nil;
          lLines.Add('lastchange' + #9 + 'after' + #9 + 'nil ' + BoolToStr(not Assigned(FrontNav.vstNavLastChangeNode), True) + #9 +
            'focus ' + BoolToStr(Assigned(FrontNav.vstNavLastChangeNode) and (FrontNav.vstNavLastChangeNode = FrontNav.vstNav.FocusedNode), True));
          if lPending then begin
            lLines.Add('pending' + #9 + 'returned' + #9 + 'timer ' + BoolToStr(FrontView.tmrPendingSetActive.Enabled, True) + #9 + 'active ' +
              lActiveName());
            if FrontView.tmrPendingSetActive.Enabled then
              FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
            var lFocusName := '<none>';
            var lFocusData: PNavNodeData := nil;
            if Assigned(FrontNav.vstNav.FocusedNode) then
              lFocusData := FrontNav.vstNav.GetNodeData(FrontNav.vstNav.FocusedNode);
            var lFocusRecord: IwbMainRecord;
            if Assigned(lFocusData) and Supports(lFocusData.Element, IwbMainRecord, lFocusRecord) then
              lFocusName := lFocusRecord.EditorID;
            lLines.Add('pending' + #9 + 'settled' + #9 + 'active ' + lActiveName() + #9 + 'focus ' + lFocusName);
          end;
          lLines.Add('navchange' + #9 + 'during' + #9 + IntToStr(FrontNav.TestNavChangeCount - lNavChanges));
          if SameText(xeTestSwitches.ChangeFormIDOp, 'changenamelastnil') or
             SameText(xeTestSwitches.ChangeFormIDOp, 'changenamelastnilmsg') then begin
            lLines.Add('postcommand' + #9 + 'timer ' + BoolToStr(FrontView.tmrPendingSetActive.Enabled, True) + #9 + 'resetdeferred ' +
              BoolToStr(FrontView.PendingResetActiveTree, True) + #9 + 'page ' + pgMain.ActivePage.Name + #9 + 'active ' + lActiveName());
            if FrontView.tmrPendingSetActive.Enabled then
              FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
            Application.ProcessMessages;
            lLines.Add('postcommand' + #9 + 'settled' + #9 + 'navchange ' + IntToStr(FrontNav.TestNavChangeCount - lNavChanges) + #9 +
              'page ' + pgMain.ActivePage.Name + #9 + 'active ' + lActiveName());
          end;
          if lPinnedOp then
            lLines.Add(lPinnedState('after'));
          if lExpandOp then begin
            lLines.Add(lExpandState('after'));
            lLines.Add('grouporder' + #9 + 'after' + #9 + lGroupOrder());
            FrontNav.vstNav.Sort(lExpandNode, FrontNav.vstNav.Header.SortColumn, FrontNav.vstNav.Header.SortDirection, True);
            lLines.Add('grouporder' + #9 + 'resorted' + #9 + lGroupOrder());
          end;
          if lRefByNoteOp then
            lLines.Add(lRefByNote('after'));
          if lRefByOp and (tbsReferencedBy.TabVisible or not lRefByNoteOp) then begin
            pgMain.ActivePage := tbsReferencedBy;
            pgMainChange(pgMain);
            Application.ProcessMessages;
            lLines.Add(lRefByState('after'));
            lLines.Add('refbyrows' + #9 + 'after' + #9 + lRefByRows());
            lLines.Add('refbytext' + #9 + 'after' + #9 + lRefByText());
          end;
          lLines.Add('pageend' + #9 + pgMain.ActivePage.Name);
          lLines.Add('path' + #9 + 'after' + #9 + 'visible ' + BoolToStr(lblPath.Visible, True) + #9 + lblPath.Text);
          if xeChangeNameTerminatedAt <> '' then
            lLines.Add('terminate' + #9 + xeChangeNameTerminatedAt);
          begin
            var lOrderNode := FrontNav.vstNav.GetFirstInitialized;
            while Assigned(lOrderNode) do begin
              var lOrderData: PNavNodeData := FrontNav.vstNav.GetNodeData(lOrderNode);
              var lOrderRec: IwbMainRecord;
              if Assigned(lOrderData) and Supports(lOrderData.Element, IwbMainRecord, lOrderRec) and Assigned(lOrderRec._File) and
                 (SameText(lOrderRec._File.FileName, 'M.esm') or SameText(lOrderRec._File.FileName, 'P.esp')) then
                lLines.Add('navorder' + #9 + 'after' + #9 + lOrderRec._File.FileName + #9 + string(lOrderRec.Signature) + #9 +
                  lOrderRec.EditorID + #9 + FrontNav.vstNav.Text[lOrderNode, 0, False] + #9 + FrontNav.vstNav.Text[lOrderNode, 1, False]);
              lOrderNode := FrontNav.vstNav.GetNextInitialized(lOrderNode);
            end;
            var lFocusRec: IwbMainRecord;
            if Assigned(FrontNav.vstNav.FocusedNode) and Assigned(FrontNav.vstNav.GetNodeData(FrontNav.vstNav.FocusedNode)) and
               Supports(PNavNodeData(FrontNav.vstNav.GetNodeData(FrontNav.vstNav.FocusedNode)).Element, IwbMainRecord, lFocusRec) then
              lLines.Add('navfocus' + #9 + 'after' + #9 + lFocusRec.EditorID + #9 + 'selected ' + IntToStr(FrontNav.vstNav.SelectedCount))
            else
              lLines.Add('navfocus' + #9 + 'after' + #9 + '(none)' + #9 + 'selected ' + IntToStr(FrontNav.vstNav.SelectedCount));
          end;
          if Assigned(xeChangeNameSavedProgress) then begin
            _wbProgressCallback := xeChangeNameSavedProgress;
            xeChangeNameSavedProgress := nil;
          end;
          for var lRenamed in TestHost.TestChangeFormIDRecords do
            if Assigned(lRenamed._File) then
              lLines.Add('renamed' + #9 + lRenamed._File.FileName + #9 + lRenamed.EditorID + #9 + 'attached ' +
                BoolToStr(Assigned(lRenamed.Container), True))
            else
              lLines.Add('renamed' + #9 + '(no file)' + #9 + lRenamed.EditorID + #9 + 'attached ' +
                BoolToStr(Assigned(lRenamed.Container), True));
        end
        else if lRefBy then begin
          if lMenuItem.Visible then
            lMenuItem.Click
          else
            lLines.Add('notclicked' + #9 + 'the menu item is hidden');
        end else if SameText(xeTestSwitches.ChangeFormIDOp, 'savemessages') then begin
          mmoMessages.Lines.Add('saved line one');
          mmoMessages.Lines.Add('saved line two');
          mmoMessages.SelectAll;
          lLines.Add('savemessages' + #9 + 'selected ' + IntToStr(Length(Trim(mmoMessages.SelText))));
          mniMessagesSaveSelectedClick(mniMessagesSaveSelected);
          var lSavedBare := xeTestSwitches.ChangeFormIDCsv;
          var lSavedTxt := lSavedBare + '.txt';
          lLines.Add('savedfile' + #9 + lSavedBare + #9 + 'exists ' + BoolToStr(FileExists(lSavedBare), True));
          lLines.Add('savedfile' + #9 + lSavedTxt + #9 + 'exists ' + BoolToStr(FileExists(lSavedTxt), True));
        end else if SameText(xeTestSwitches.ChangeFormIDOp, 'viewadd') then
          TestChangeFormIDViewAdd(lLines)
        else if not Assigned(lMenuItem) then
          TestChangeFormIDLocView(lLines)
        else begin
          mniNavChangeFormIDClick(lMenuItem);
          if xeTestSwitches.ChangeFormIDTwice then begin
            lLines.Add('returned');
            FrontNav.vstNav.ClearSelection;
            for var lSecondRecord in TestHost.TestChangeFormIDRecords do begin
              var lSecondNode := FrontNav.FindNodeForElement(lSecondRecord);
              if Assigned(lSecondNode) then
                FrontNav.vstNav.Selected[lSecondNode] := True;
            end;
            lLines.Add('second' + #9 + 'selected ' + IntToStr(FrontNav.vstNav.SelectedCount));
            if FrontNav.vstNav.SelectedCount > 0 then
              mniNavChangeFormIDClick(lMenuItem);
          end;
        end;
        lLines.Add('returned');
      except
        on E: Exception do
          lLines.Add('raised' + #9 + E.ClassName + #9 + E.Message);
      end;
      lLines.Add('editwarn' + #9 + BoolToStr(EditWarnOk, True));
    finally
      _wbProgressCallback := _TestChangeFormIDPrevProgress;
      if xeTestSwitches.ChangeFormIDLoading then begin
        lLines.Add('loaderdone' + #9 + 'after' + #9 + BoolToStr(xeContext.LoaderDone, True));
        xeContext.LoaderDone := lWasLoaderDone;
      end;
      _TestChangeFormIDSink := nil;
      _TestChangeFormIDPrevProgress := nil;
      TestHost.TestChangeFormIDAnswer.Enabled := False;
      if xeTestSwitches.ChangeFormIDShift then begin
        GetKeyboardState(lState);
        lState[VK_SHIFT] := lShift;
        SetKeyboardState(lState);
      end;
    end;

    if TestHost.TestChangeFormIDClosed then begin
      _wbProgressCallback := nil;
      FreeAndNil(TestHost.TestChangeFormIDLines);
      TestHost.TestChangeFormIDRecords := nil;
      TestHost.TestChangeFormIDTarget := nil;
      Exit;
    end;

    if TestHost.TestChangeFormIDNotOffered then
      lLines.Add('notoffered' + #9 + xeTestSwitches.ChangeFormIDTarget);
    AddUnused(lLines, 'ids', xeTestSwitches.ChangeFormIDIds, TestHost.TestChangeFormIDIdIndex);
    AddUnused(lLines, 'answers', xeTestSwitches.ChangeFormIDAnswers, TestHost.TestChangeFormIDAnswerIndex);
    AddUnused(lLines, 'refs', xeTestSwitches.ChangeFormIDRefs, TestHost.TestChangeFormIDRefIndex);
    if (xeTestSwitches.ChangeFormIDCsv <> '') and not TestHost.TestChangeFormIDCsvAnswered then
      lLines.Add('unusedanswers' + #9 + 'csv' + #9 + '1' + #9 + ExtractFileName(xeTestSwitches.ChangeFormIDCsv));
    if (xeTestSwitches.ChangeFormIDOverwrite <> '') and not TestHost.TestChangeFormIDOverwriteAnswered then
      lLines.Add('unusedanswers' + #9 + 'overwrite' + #9 + '1' + #9 + xeTestSwitches.ChangeFormIDOverwrite);
    if TestHost.TestChangeFormIDFallback then
      lLines.Add('fallback' + #9 + 'a dialog was answered with no listed answer');
    lLines.Add('after' + #9 + 'progress "' + wbCurrentProgress + '"' + #9 + 'page ' + pgMain.ActivePage.Name);
    if lRefBy then
      TestRefByRows(lLines, 'after');
    TestChangeFormIDNodes(lLines);

    TestHost.TestChangeFormIDTimer.OnTimer := TestChangeFormIDReportTimer;
    TestHost.TestChangeFormIDTimer.Interval := 1000;
    TestHost.TestChangeFormIDTimer.Enabled := True;
  except
    on E: Exception do begin
      AddMessage('[Test Change FormID] FAILED: ' + E.ClassName + ': ' + E.Message);
      lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      if Assigned(TestHost.TestChangeFormIDAnswer) then
        TestHost.TestChangeFormIDAnswer.Enabled := False;
      TestChangeFormIDWrite;
    end;
  end;
end;

procedure TxeTestFormHelper.TestChangeFormIDNodes(aLines: TStrings);
var
  lNode     : PVirtualNode;
  lNodeData : PNavNodeData;
  lFlags    : string;
begin
  for var i := Low(TestHost.TestChangeFormIDRecords) to High(TestHost.TestChangeFormIDRecords) do begin
    lNode := FrontNav.FindNodeForElement(TestHost.TestChangeFormIDRecords[i]);
    lNodeData := FrontNav.vstNav.GetNodeData(lNode);
    if not Assigned(lNodeData) then begin
      aLines.Add('node' + #9 + IntToStr(i) + #9 + 'none');
      Continue;
    end;
    lFlags := '';
    for var lFlag := Low(TNavNodeFlag) to High(TNavNodeFlag) do
      if lFlag in lNodeData.Flags + FrontNav.MarksOf(lNodeData) then
        lFlags := lFlags + ' ' + GetEnumName(TypeInfo(TNavNodeFlag), Ord(lFlag));
    aLines.Add('node' + #9 + IntToStr(i) + #9 + GetEnumName(TypeInfo(TConflictAll), Ord(lNodeData.ConflictAll)) + #9 +
      GetEnumName(TypeInfo(TConflictThis), Ord(lNodeData.ConflictThis)) + #9 + 'flags' + lFlags + #9 +
      'focused ' + BoolToStr(lNode = FrontNav.vstNav.FocusedNode, True) + #9 + 'selected ' + BoolToStr(FrontNav.vstNav.Selected[lNode], True));
  end;
end;

procedure TxeTestFormHelper.TestChangeFormIDLocView(aLines: TStrings);
var
  lRows    : TArray<PVirtualNode>;
  lColumn  : Integer;
  lElement : IwbElement;
begin
  for var lRecord in TestHost.TestChangeFormIDRecords do begin
    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(lRecord, True);
    FrontView.vstView.FullExpand;
    lColumn := -1;
    for var c := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Assigned(FrontView.ActiveRecords[c].Element) and FrontView.ActiveRecords[c].Element.Equals(lRecord) then
        lColumn := c;
    if lColumn < 0 then begin
      aLines.Add('locview' + #9 + lRecord.EditorID + #9 + 'no column');
      Continue;
    end;
    lRows := nil;
    for var lNode in FrontView.vstView.Nodes(False) do begin
      lElement := FrontView.ViewCells(lNode)[lColumn].Element;
      if Assigned(lElement) and Assigned(lElement.ValueDef) and (lElement.ValueDef.DefType = dtLString) then
        lRows := lRows + [lNode];
    end;
    for var lRow in lRows do begin
      lElement := FrontView.ViewCells(lRow)[lColumn].Element;
      aLines.Add('locview' + #9 + lRecord.EditorID + #9 + lElement.Name + #9 + 'value ' + lElement.EditValue);
      FrontView.vstViewFocusedNode := lRow;
      FrontView.vstView.FocusedColumn := Succ(lColumn);
      try
        mniViewEditClick(nil);
        aLines.Add('locview' + #9 + lRecord.EditorID + #9 + lElement.Name + #9 + 'returned');
      except
        on E: Exception do
          aLines.Add('locview' + #9 + lRecord.EditorID + #9 + lElement.Name + #9 + 'raised' + #9 + E.ClassName + #9 + E.Message);
      end;
    end;
  end;
end;

procedure TxeTestFormHelper.TestChangeFormIDViewAdd(aLines: TStrings);
var
  lColumn : Integer;
  lRow    : PVirtualNode;
  lRows   : Integer;
  lTarget : IwbMainRecord;
  lCell   : IwbMainRecord;
  lBefore : IwbElement;
  lAdded  : IwbElement;
  lPath   : TArray<string>;

  function NodeNamed(aNode: PVirtualNode; const aName: string): Boolean;
  begin
    for var c := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Assigned(FrontView.ViewCells(aNode)[c].Element) and SameText(FrontView.ViewCells(aNode)[c].Element.Name, aName) then
        Exit(True);
    Result := False;
  end;

  function NodeAtPath(aNode: PVirtualNode): Boolean;
  begin
    if Integer(FrontView.vstView.GetNodeLevel(aNode)) <> High(lPath) then
      Exit(False);
    for var i := High(lPath) downto Low(lPath) do begin
      if not NodeNamed(aNode, lPath[i]) then
        Exit(False);
      aNode := aNode.Parent;
    end;
    Result := True;
  end;

begin
  lPath := xeTestSwitches.ChangeFormIDRow.Split(['\']);
  for var i := Low(lPath) to High(lPath) do
    lPath[i] := lPath[i].Trim;
  for var lRecord in TestHost.TestChangeFormIDRecords do begin
    DoSetActiveRecord(IwbMainRecord(nil));
    DoSetActiveRecord(lRecord, True);
    FrontView.vstView.FullExpand;
    lColumn := -1;
    lTarget := nil;
    for var c := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Supports(FrontView.ActiveRecords[c].Element, IwbMainRecord, lCell) and lCell._File.Equals(TestHost.TestChangeFormIDTarget) then begin
        lColumn := c;
        lTarget := lCell;
      end;
    if lColumn < 0 then begin
      aLines.Add('viewadd' + #9 + lRecord.EditorID + #9 + 'no column for ' + xeTestSwitches.ChangeFormIDTarget);
      Continue;
    end;
    lRow := nil;
    lRows := 0;
    for var lNode in FrontView.vstView.Nodes(False) do
      if NodeAtPath(lNode) then begin
        lRow := lNode;
        Inc(lRows);
      end;
    if lRows <> 1 then begin
      aLines.Add('viewadd' + #9 + lRecord.EditorID + #9 + IntToStr(lRows) + ' rows at ' + xeTestSwitches.ChangeFormIDRow);
      Continue;
    end;
    lBefore := lTarget.ElementByPath[xeTestSwitches.ChangeFormIDRow];
    aLines.Add('viewadd' + #9 + lRecord.EditorID + #9 + 'column ' + IntToStr(lColumn) + ' of ' + IntToStr(Length(FrontView.ActiveRecords)) + #9 +
      'partial ' + BoolToStr(lTarget.IsPartialForm, True) + #9 + 'cell ' + IfThen(Assigned(FrontView.ViewCells(lRow)[lColumn].Element), 'E', '-') +
      #9 + 'had ' + BoolToStr(Assigned(lBefore), True));
    FrontView.vstViewFocusedNode := lRow;
    FrontView.vstView.FocusedColumn := Succ(lColumn);
    pmuViewPopup(nil);
    aLines.Add('viewadd' + #9 + lRecord.EditorID + #9 + 'offered ' + BoolToStr(mniViewAdd.Visible and mniViewAdd.Enabled, True) + #9 +
      'caption ' + StripHotkey(mniViewAdd.Caption) + #9 + 'choices ' + IntToStr(mniViewAdd.Count));
    if mniViewAdd.Visible and mniViewAdd.Enabled then
      if mniViewAdd.Count > 0 then
        mniViewAdd.Items[0].Click
      else
        mniViewAdd.Click;
    lAdded := lTarget.ElementByPath[xeTestSwitches.ChangeFormIDRow];
    aLines.Add('viewadd' + #9 + lRecord.EditorID + #9 + 'after' + #9 + 'has ' + BoolToStr(Assigned(lAdded), True) + #9 + 'new ' +
      BoolToStr(Assigned(lAdded) and not (Assigned(lBefore) and lBefore.Equals(lAdded)), True) + #9 + 'partial ' +
      BoolToStr(lTarget.IsPartialForm, True) + #9 + 'modified ' + BoolToStr(lTarget.Modified, True) + #9 + 'elements ' +
      IntToStr(lTarget.ElementCount));
  end;
end;

function TxeTestFormHelper.TestRefByMenuItem: TMenuItem;
var
  lOp : string;
begin
  lOp := LowerCase(xeTestSwitches.ChangeFormIDOp);
  if lOp = 'refbyvwd' then
    Result := mniRefByVWD
  else if lOp = 'refbynotvwd' then
    Result := mniRefByNotVWD
  else if lOp = 'refbymarkmodified' then
    Result := mniRefByMarkModified
  else if lOp = 'refbyremove' then
    Result := mniRefByRemove
  else if lOp = 'refbycopyinto' then
    Result := mniRefByCopyOverrideInto
  else if lOp = 'refbycopyintooverwrite' then
    Result := mniRefByCopyOverrideIntoWithOverwriting
  else if lOp = 'refbydeepcopyinto' then
    Result := mniRefByDeepCopyOverrideInto
  else if lOp = 'refbydeepcopyintooverwrite' then
    Result := mniRefByDeepCopyOverrideIntoWithOverwriting
  else if lOp = 'refbycopyasnew' then
    Result := mniRefByCopyAsNewInto
  else if lOp = 'refbydisabledinto' then
    Result := mniRefByCopyDisabledOverrideInto
  else if lOp = 'refbycompare' then
    Result := mniRefByCompareSelected
  else
    raise Exception.Create('no Referenced By menu item for -testchangeformidop:' + xeTestSwitches.ChangeFormIDOp);
end;

procedure TxeTestFormHelper.TestRefByShow(aLines: TStrings);
var
  lRecord : IwbMainRecord;
begin
  FrontNav.vstNavChange(FrontNav.vstNav, FrontNav.vstNav.FocusedNode);
  if FrontView.tmrPendingSetActive.Enabled then
    FrontView.tmrPendingSetActiveTimer(FrontView.tmrPendingSetActive);
  pgMain.ActivePage := tbsReferencedBy;
  pgMainChange(pgMain);
  vstReferencedBy.ClearSelection;
  var lNode := vstReferencedBy.GetFirst;
  while Assigned(lNode) do begin
    var lItem := ReferencedByItems[lNode.Index];
    if Assigned(lItem.Rec) then begin
      lRecord := lItem.Rec;
      for var lWanted in TestHost.TestChangeFormIDRecords do
        if lWanted.Equals(lRecord) then begin
          vstReferencedBy.Selected[lNode] := True;
          Break;
        end;
    end;
    lNode := vstReferencedBy.GetNext(lNode);
  end;
  TestRefByRows(aLines, 'before');
  var lFilterText := '';
  if FindCmdLineSwitch('testrefbyfilter', lFilterText) then begin
    edReferencedByFilterName.Text := lFilterText;
    tmrReferencedByFilterApplyTimer(tmrReferencedByFilterApply);
    TestRefByRows(aLines, 'filtered');
    aLines.Add('refbyfocus' + #9 + 'filtered' + #9 + BoolToStr(Assigned(vstReferencedBy.FocusedNode), True));
  end;
  var lShotFile := '';
  if FindCmdLineSwitch('testrefbyshot', lShotFile) then begin
    Application.ProcessMessages;
    var lBitmap := Vcl.Graphics.TBitmap.Create;
    try
      lBitmap.PixelFormat := pf32bit;
      lBitmap.SetSize(vstReferencedBy.Width, vstReferencedBy.Height);
      vstReferencedBy.PaintTo(lBitmap.Canvas, 0, 0);
      lBitmap.SaveToFile(lShotFile);
    finally
      lBitmap.Free;
    end;
  end;
  pmuRefByPopup(nil);
end;

procedure TxeTestFormHelper.TestRefByRows(aLines: TStrings; const aWhen: string);
var
  lRecord : IwbMainRecord;
  lActive : string;
begin
  lActive := 'none';
  if Assigned(FrontView.ActiveRecord) then
    lActive := FrontView.ActiveRecord.EditorID + '@' + FrontView.ActiveRecord._File.FileName;
  aLines.Add('refbylist' + #9 + aWhen + #9 + 'active ' + lActive + #9 + 'page ' + pgMain.ActivePage.Name + #9 + 'rows ' +
    IntToStr(vstReferencedBy.RootNodeCount) + #9 + 'selected ' + IntToStr(vstReferencedBy.SelectedCount));
  var lColumns := '';
  for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
    if Supports(FrontView.ActiveRecords[i].Element, IwbMainRecord, lRecord) then
      lColumns := lColumns + ' ' + lRecord.EditorID + '@' + lRecord._File.FileName;
  aLines.Add('refbyview' + #9 + aWhen + #9 + 'columns' + lColumns);
  var lNode := vstReferencedBy.GetFirst;
  while Assigned(lNode) do begin
    var lItem := ReferencedByItems[lNode.Index];
    if Assigned(lItem.Rec) then begin
      lRecord := lItem.Rec;
      aLines.Add('refbyrow' + #9 + aWhen + #9 + IntToStr(lNode.Index) + #9 + TestChangeFormIDText(lRecord.LoadOrderFormID) + #9 +
        string(lRecord.Signature) + #9 + lRecord.EditorID + #9 + lItem.FileName + #9 + 'selected ' + BoolToStr(vstReferencedBy.Selected[lNode], True));
    end else
      aLines.Add('refbyrow' + #9 + aWhen + #9 + IntToStr(lNode.Index) + #9 + 'no record');
    lNode := vstReferencedBy.GetNext(lNode);
  end;
end;

procedure TxeTestFormHelper.TestChangeFormIDAnswerTimer(Sender: TObject);
var
  lForm   : TCustomForm;
  lResult : TModalResult;
  lText   : string;
  lExtra  : string;
  lEdit   : TEdit;
  lToken  : string;
  lList   : TCheckListBox;

  function TestRefsRecord(const aSpec: string): IwbMainRecord;
  begin
    Result := nil;
    var lAt := aSpec.LastIndexOf('@');
    if lAt < 1 then
      Exit;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, aSpec.Substring(lAt + 1)) then
        for var j := 0 to Pred(Files[i].RecordCount) do
          if SameText(Files[i].Records[j].EditorID, aSpec.Substring(0, lAt)) then
            Exit(Files[i].Records[j]);
  end;

  function TestRefsRetarget(const aElement: IwbElement; const aFrom, aTo: string): Boolean;
  var
    lContainer : IwbContainerElementRef;
  begin
    Result := False;
    if Supports(aElement, IwbContainerElementRef, lContainer) and (lContainer.ElementCount > 0) then begin
      for var i := 0 to Pred(lContainer.ElementCount) do
        if TestRefsRetarget(lContainer.Elements[i], aFrom, aTo) then
          Exit(True);
    end else if SameText(aElement.EditValue, aFrom) then begin
      aElement.EditValue := aTo;
      Result := True;
    end;
  end;

  procedure TestRefsAddReferrer;
  begin
    var lRecord := TestRefsRecord('l2@M.esm');
    var lDone := Assigned(lRecord) and TestRefsRetarget(lRecord, 'z', 'b');
    var lB := TestRefsRecord('b@M.esm');
    var lRefBy := -1;
    if Assigned(lB) then
      lRefBy := lB.ReferencedByCount;
    TestHost.TestChangeFormIDLines.Add('addref' + #9 + BoolToStr(lDone, True) + #9 + 'refby ' + IntToStr(lRefBy));
  end;

  procedure TestRefsRemove(const aSpec: string);
  begin
    var lRecord := TestRefsRecord(aSpec);
    if Assigned(lRecord) then
      lRecord.Remove;
    TestHost.TestChangeFormIDLines.Add('removed' + #9 + aSpec + #9 + BoolToStr(Assigned(lRecord), True));
  end;

  function HasButton(aOwner: TComponent; aResult: TModalResult): Boolean;
  begin
    Result := False;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if (aOwner.Components[i] is TButton) and (TButton(aOwner.Components[i]).ModalResult = aResult) then
        Exit(True);
      if HasButton(aOwner.Components[i], aResult) then
        Exit(True);
    end;
  end;

  procedure CollectText(aOwner: TComponent);
  begin
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        lText := lText + ' ' + TLabel(aOwner.Components[i]).Caption;
      CollectText(aOwner.Components[i]);
    end;
  end;

  function FindEdit(aOwner: TComponent): TEdit;
  begin
    Result := nil;
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TEdit then
        Exit(TEdit(aOwner.Components[i]));
      Result := FindEdit(aOwner.Components[i]);
      if Assigned(Result) then
        Exit;
    end;
  end;

  function NextToken(const aList: string; var aIndex: Integer): string;
  var
    lTokens : TArray<string>;
  begin
    Result := '';
    lTokens := aList.Split([',']);
    if aIndex > High(lTokens) then
      Exit;
    Result := LowerCase(Trim(lTokens[aIndex]));
    Inc(aIndex);
  end;

  function ListItems: string;
  begin
    Result := '';
    for var i := 0 to Pred(lList.Count) do begin
      Result := Result + ' | ' + lList.Items[i];
      if not lList.ItemEnabled[i] then
        Result := Result + ' (disabled)';
      if lList.Checked[i] then
        Result := Result + ' [checked]';
    end;
    Result := 'items:' + Result;
  end;

  function FindButtonByText(aParent: HWND; const aText: string): HWND;
  var
    lChild : HWND;
    lText  : string;
  begin
    Result := 0;
    lChild := FindWindowEx(aParent, 0, nil, nil);
    while lChild <> 0 do begin
      lText := StringOfChar(#0, 64);
      SetLength(lText, GetWindowText(lChild, PChar(lText), 64));
      if lText = aText then
        Exit(lChild);
      Result := FindButtonByText(lChild, aText);
      if Result <> 0 then
        Exit;
      lChild := FindWindowEx(aParent, lChild, nil, nil);
    end;
  end;

  procedure AnswerOverwriteBox;
  var
    lWnd     : HWND;
    lDialog  : HWND;
    lButton  : HWND;
    lAnswer  : Integer;
    lCaption : array[0..255] of Char;
  begin
    lDialog := HWND(TestHost.TestChangeFormIDOverwriteOwner);
    if not IsWindow(lDialog) then
      Exit;
    if TestHost.TestChangeFormIDCancelAfterNo then begin
      if not IsWindowVisible(lDialog) or not IsWindowEnabled(lDialog) then
        Exit;
      lCaption[0] := #0;
      GetWindowText(lDialog, lCaption, Length(lCaption));
      TestHost.TestChangeFormIDCancelAfterNo := False;
      TestHost.TestChangeFormIDLines.Add('answer' + #9 + string(lCaption) + #9 + IntToStr(IDCANCEL) + #9 + 'open dialog after no');
      PostMessage(lDialog, WM_COMMAND, IDCANCEL, 0);
      Exit;
    end;
    if TestHost.TestChangeFormIDOverwriteAnswered or IsWindowEnabled(lDialog) then
      Exit;
    if SameText(xeTestSwitches.ChangeFormIDOverwrite, 'yes') then
      lAnswer := IDYES
    else if SameText(xeTestSwitches.ChangeFormIDOverwrite, 'no') then
      lAnswer := IDNO
    else
      Exit;
    lWnd := 0;
    repeat
      lWnd := FindWindowEx(0, lWnd, '#32770', nil);
      if (lWnd = 0) or (lWnd = lDialog) or not IsWindowVisible(lWnd) or (GetWindowThreadProcessId(lWnd, nil) <> MainThreadID) or
         (FindButtonByText(lWnd, '&Yes') = 0) or (FindButtonByText(lWnd, '&No') = 0) then
        Continue;
      if lAnswer = IDYES then
        lButton := FindButtonByText(lWnd, '&Yes')
      else
        lButton := FindButtonByText(lWnd, '&No');
      lCaption[0] := #0;
      GetWindowText(lWnd, lCaption, Length(lCaption));
      TestHost.TestChangeFormIDOverwriteAnswered := True;
      TestHost.TestChangeFormIDCancelAfterNo := lAnswer = IDNO;
      TestHost.TestChangeFormIDLines.Add('answer' + #9 + string(lCaption) + #9 + IntToStr(lAnswer) + #9 + 'overwrite box' + #9 +
        'owned by the dialog ' + BoolToStr(GetWindow(lWnd, GW_OWNER) = lDialog, True));
      PostMessage(lButton, BM_CLICK, 0, 0);
      Exit;
    until lWnd = 0;
  end;

  procedure AnswerOpenDialog;
  var
    lWnd     : HWND;
    lItem    : Integer;
    lAnswer  : Integer;
    lCaption : array[0..255] of Char;
  begin
    if (xeTestSwitches.ChangeFormIDCsv <> '') and TestHost.TestChangeFormIDCsvAnswered and
       (xeTestSwitches.ChangeFormIDOverwrite <> '') then
      AnswerOverwriteBox;
    if (xeTestSwitches.ChangeFormIDCsv = '') or TestHost.TestChangeFormIDCsvAnswered then
      Exit;
    lWnd := 0;
    repeat
      lWnd := FindWindowEx(0, lWnd, '#32770', nil);
      if (lWnd = 0) or not IsWindowVisible(lWnd) or (GetWindowThreadProcessId(lWnd, nil) <> MainThreadID) then
        Continue;
      if GetDlgItem(lWnd, cmb13) <> 0 then
        lItem := cmb13
      else if GetDlgItem(lWnd, edt1) <> 0 then
        lItem := edt1
      else
        Continue;
      TestHost.TestChangeFormIDCsvAnswered := True;
      TestHost.TestChangeFormIDOverwriteOwner := NativeUInt(lWnd);
      GetWindowText(lWnd, lCaption, Length(lCaption));
      if SameText(xeTestSwitches.ChangeFormIDCsv, 'cancel') then
        lAnswer := IDCANCEL
      else begin
        SendMessage(lWnd, CDM_SETCONTROLTEXT, lItem, LPARAM(PChar(xeTestSwitches.ChangeFormIDCsv)));
        lAnswer := IDOK;
      end;
      TestHost.TestChangeFormIDLines.Add('answer' + #9 + string(lCaption) + #9 + IntToStr(lAnswer) + #9 + 'open dialog' + #9 +
        'listed csv ' + ExtractFileName(xeTestSwitches.ChangeFormIDCsv));
      PostMessage(lWnd, WM_COMMAND, lAnswer, 0);
      Exit;
    until lWnd = 0;
  end;

  procedure AnswerChangeName(aDialog: TfrmChangeName; const aEntry: string);
  var
    lLines : TStrings;
    lQuiet : Boolean;

    procedure Rows(const aWhen: string);
    begin
      if lQuiet then begin
        lLines.Add('namerows' + #9 + aWhen + #9 + 'fields ' + IntToStr(aDialog.vstFields.RootNodeCount) + #9 + 'shown lines ' +
          IntToStr(Length(aDialog.ShownLines)));
        Exit;
      end;
      var lNode := aDialog.vstFields.GetFirst;
      while Assigned(lNode) do begin
        var lRow := '';
        for var lColumn := 0 to Pred(aDialog.vstFields.Header.Columns.Count) do
          lRow := lRow + #9 + aDialog.vstFields.Text[lNode, lColumn, False];
        lLines.Add('namerow' + #9 + aWhen + #9 + 'checked ' + BoolToStr(aDialog.vstFields.CheckState[lNode] = csCheckedNormal, True) +
          #9 + 'disabled ' + BoolToStr(aDialog.vstFields.IsDisabled[lNode], True) + lRow);
        lNode := aDialog.vstFields.GetNext(lNode);
      end;
      var lShown: string := aDialog.mmoText.Text;
      lLines.Add('nametextsize' + #9 + aWhen + #9 + 'lines ' + IntToStr(aDialog.mmoText.Lines.Count) + #9 + 'chars ' + IntToStr(Length(lShown)) +
        #9 + 'handle ' + BoolToStr(aDialog.mmoText.HandleAllocated, True));
      var lClassBuf: array[0..255] of Char;
      GetClassName(aDialog.mmoText.Handle, lClassBuf, 256);
      lLines.Add('namememo' + #9 + aWhen + #9 + 'vcl ' + aDialog.mmoText.ClassName + #9 + 'window class ' + string(lClassBuf) + #9 +
        'WM_GETTEXTLENGTH ' + IntToStr(SendMessage(aDialog.mmoText.Handle, WM_GETTEXTLENGTH, 0, 0)) + #9 + 'EM_GETLINECOUNT ' +
        IntToStr(SendMessage(aDialog.mmoText.Handle, EM_GETLINECOUNT, 0, 0)) + #9 + 'visible ' + BoolToStr(aDialog.mmoText.Visible, True) +
        #9 + 'parent ' + BoolToStr(Assigned(aDialog.mmoText.Parent), True));
      for var lShownLine in lShown.Split([#13#10]) do
        lLines.Add('nametext' + #9 + aWhen + #9 + lShownLine);
      for var lFormLine in aDialog.ShownLines do
        lLines.Add('nameshown' + #9 + aWhen + #9 + lFormLine);
    end;

    function FindNamed(const aSpec: string): IwbMainRecord;
    begin
      Result := nil;
      var lAt := aSpec.LastIndexOf('@');
      if lAt < 1 then
        Exit;
      var lName := aSpec.Substring(0, lAt);
      var lSig := '';
      if (lName.Length > 5) and (lName.Chars[4] = ':') then begin
        lSig := lName.Substring(0, 4);
        lName := lName.Substring(5);
      end;
      for var lFile in Files do
        if SameText(lFile.FileName, aSpec.Substring(lAt + 1)) then
          for var k := 0 to Pred(lFile.RecordCount) do
            if SameText(lFile.Records[k].EditorID, lName) and ((lSig = '') or SameText(string(lFile.Records[k].Signature), lSig)) then
              Exit(lFile.Records[k]);
    end;

  begin
    lLines := TestHost.TestChangeFormIDLines;
    lQuiet := (';' + aEntry + ';').Contains(';quiet;');
    xeChangeNameStamp('dialog');
    lLines.Add('namedialog' + #9 + aDialog.lblHeading.Caption + #9 + 'entry ' + aEntry + #9 + 'state ' + IntToStr(Ord(aDialog.State)));
    Rows('shown');
    for var lToken in aEntry.Split([';']) do
      if lToken.StartsWith('toggle:') then begin
        var lNode := aDialog.vstFields.GetFirst;
        while Assigned(lNode) do begin
          if aDialog.vstFields.Text[lNode, 0, False] = lToken.Substring(7) then
            if aDialog.vstFields.CheckState[lNode] = csCheckedNormal then
              aDialog.vstFields.CheckState[lNode] := csUncheckedNormal
            else
              aDialog.vstFields.CheckState[lNode] := csCheckedNormal;
          lNode := aDialog.vstFields.GetNext(lNode);
        end;
        xeChangeNameStamp(lToken);
        Rows(lToken);
      end else if lToken.StartsWith('sort:') then begin
        aDialog.vstFields.Header.SortColumn := StrToIntDef(lToken.Substring(5), 0);
        aDialog.vstFields.SortTree(aDialog.vstFields.Header.SortColumn, aDialog.vstFields.Header.SortDirection);
        Rows(lToken);
      end else if lToken = 'applyprogress' then begin
        TestHost.TestChangeNameApplyHook := procedure begin Sleep(600); wbProgress('Change NAME test: progress during the apply'); end;
      end else if lToken = 'applyjoinraise' then begin
        TestHost.TestChangeNameApplyHook := procedure
          begin
            xeChangeNameJoinRaised := 0;
            xeChangeNameJoinPrev := _wbProgressCallback;
            _wbProgressCallback := xeChangeNameJoinRaiseProgress;
            xeChangeNameJoinArmed := True;
          end;
      end else if lToken = 'applyraise' then begin
        TestHost.TestChangeNameApplyHook := procedure begin raise Exception.Create('Change NAME test: an injected failure'); end;
      end else if lToken = 'applyraiseempty' then begin
        TestHost.TestChangeNameApplyHook := procedure begin raise Exception.Create(''); end;
      end else if lToken = 'applyescape' then begin
        var lEscapeTo := aDialog.Handle;
        TestHost.TestChangeNameApplyHook := procedure begin PostMessage(lEscapeTo, WM_KEYDOWN, VK_ESCAPE, 0); end;
      end else if lToken = 'applysysclose' then begin
        var lSysTo := aDialog.Handle;
        TestHost.TestChangeNameApplyHook := procedure begin PostMessage(lSysTo, WM_SYSCOMMAND, SC_CLOSE, 0); end;
      end else if lToken.StartsWith('xback:') or lToken.StartsWith('xfwd:') then begin
        var lForward := lToken.StartsWith('xfwd:');
        var lTarget := FindNamed(lToken.Substring(lToken.IndexOf(':') + 1));
        if not Assigned(lTarget) then
          raise Exception.Create('Change NAME test: no record ' + lToken);
        JumpTo(lTarget, False);
        JumpTo(lTarget, False);
        if lForward then
          acBack.Execute;
        var lState: TFunc<string> := function: string
          begin
            var lBack := 0;
            if Assigned(FrontView.BackHistory) then
              lBack := FrontView.BackHistory.Count;
            var lFwd := 0;
            if Assigned(FrontView.ForwardHistory) then
              lFwd := FrontView.ForwardHistory.Count;
            var lActive := '<none>';
            if Assigned(FrontView.ActiveRecord) then
              lActive := FrontView.ActiveRecord.EditorID;
            var lPage := '<none>';
            if Assigned(pgMain.ActivePage) then
              lPage := pgMain.ActivePage.Name;
            Result := 'back ' + IntToStr(lBack) + #9 + 'forward ' + IntToStr(lFwd) + #9 + 'page ' + lPage + #9 + 'active ' + lActive +
              #9 + 'nested ' + BoolToStr(InNestedLoop, True);
          end;
        lLines.Add('xbutton' + #9 + lToken + #9 + 'before' + #9 + lState());
        var lButton: NativeUInt := 1;
        if lForward then
          lButton := 2;
        var lPosted: Boolean := PostMessage(aDialog.Handle, 524 {WM_XBUTTONUP}, lButton shl 16, 0);
        lLines.Add('xbutton' + #9 + lToken + #9 + 'posted ' + BoolToStr(lPosted, True));
        Application.ProcessMessages;
        lLines.Add('xbutton' + #9 + lToken + #9 + 'after' + #9 + lState());
      end else if lToken = 'outcomekey' then begin
        xeChangeNameKeyTo := aDialog.Handle;
        aDialog.mmoText.OnChange := TestChangeNameOutcomeKey;
      end else if lToken = 'applysendclose' then begin
        var lSendTo := aDialog.Handle;
        TestHost.TestChangeNameApplyHook := procedure begin SendMessage(lSendTo, WM_CLOSE, 0, 0); end;
      end else if lToken = 'applymainclose' then begin
        var lMainTo := Handle;
        TestHost.TestChangeNameApplyHook := procedure begin SendMessage(lMainTo, WM_CLOSE, 0, 0); end;
      end else if lToken = 'applypaint' then begin
        var lPaintOf := aDialog;
        TestHost.TestChangeNameApplyHook := procedure
          begin
            lLines.Add('busypaint' + #9 + 'apply pending ' + BoolToStr(GetUpdateRect(lPaintOf.btnApply.Handle, nil, False), True) + #9 +
              'cancel pending ' + BoolToStr(GetUpdateRect(lPaintOf.btnCancel.Handle, nil, False), True) + #9 + 'fields pending ' +
              BoolToStr(GetUpdateRect(lPaintOf.vstFields.Handle, nil, False), True) + #9 + 'text pending ' +
              BoolToStr(GetUpdateRect(lPaintOf.mmoText.Handle, nil, False), True) + #9 + 'apply enabled ' +
              BoolToStr(lPaintOf.btnApply.Enabled, True));
          end;
      end else if lToken.StartsWith('headerclick:') then begin
        var lHit: TVTHeaderHitInfo := Default(TVTHeaderHitInfo);
        lHit.Button := TMouseButton.mbLeft;
        lHit.Column := StrToIntDef(lToken.Substring(12), 0);
        aDialog.vstFieldsHeaderClick(aDialog.vstFields.Header, lHit);
        xeChangeNameStamp(lToken);
        lLines.Add('headersort' + #9 + lToken + #9 + 'column ' + IntToStr(aDialog.vstFields.Header.SortColumn) + #9 + 'direction ' +
          IntToStr(Ord(aDialog.vstFields.Header.SortDirection)));
        Rows(lToken);
      end else if lToken = 'reenter' then begin
        pmuNavPopup(nil);
        lLines.Add('reenter' + #9 + 'popup visible ' + BoolToStr(mniNavChangeName.Visible, True));
        mniNavChangeNameClick(mniNavChangeName);
        lLines.Add('reenter' + #9 + 'click returned');
      end else if lToken.StartsWith('navsort:') then begin
        var lSortParts := lToken.Substring(8).Split([':']);
        FrontNav.vstNav.Header.SortColumn := StrToIntDef(lSortParts[0], 0);
        if (Length(lSortParts) > 1) and (lSortParts[1] = 'd') then
          FrontNav.vstNav.Header.SortDirection := sdDescending
        else
          FrontNav.vstNav.Header.SortDirection := sdAscending;
        FrontNav.vstNav.SortTree(FrontNav.vstNav.Header.SortColumn, FrontNav.vstNav.Header.SortDirection);
        lLines.Add('navsort' + #9 + 'before' + #9 + 'column ' + IntToStr(FrontNav.vstNav.Header.SortColumn) + #9 + 'direction ' +
          IntToStr(Ord(FrontNav.vstNav.Header.SortDirection)));
        var lOrderNode := FrontNav.vstNav.GetFirstInitialized;
        while Assigned(lOrderNode) do begin
          var lOrderData: PNavNodeData := FrontNav.vstNav.GetNodeData(lOrderNode);
          var lOrderRec: IwbMainRecord;
          if Assigned(lOrderData) and Supports(lOrderData.Element, IwbMainRecord, lOrderRec) and Assigned(lOrderRec._File) and
             (SameText(lOrderRec._File.FileName, 'M.esm') or SameText(lOrderRec._File.FileName, 'P.esp')) then
            lLines.Add('navorder' + #9 + 'before' + #9 + lOrderRec._File.FileName + #9 + string(lOrderRec.Signature) + #9 +
              lOrderRec.EditorID + #9 + FrontNav.vstNav.Text[lOrderNode, 0, False] + #9 + FrontNav.vstNav.Text[lOrderNode, 1, False]);
          lOrderNode := FrontNav.vstNav.GetNextInitialized(lOrderNode);
        end;
      end else if lToken.StartsWith('remove:') then begin
        var lGone := FindNamed(lToken.Substring(7));
        if Assigned(lGone) then begin
          lGone.Remove;
          lLines.Add('removed' + #9 + lToken.Substring(7) + #9 + 'attached ' + BoolToStr(Assigned(lGone.Container), True));
        end else
          lLines.Add('removed' + #9 + lToken.Substring(7) + #9 + 'not found');
      end else if lToken = 'apply' then begin
        var lPumped := False;
        TThread.ForceQueue(nil, procedure begin lPumped := True; end);
        xeChangeNameStamp('applystart');
        aDialog.btnApply.Click;
        xeChangeNameStamp('outcome');
        TestHost.TestChangeNameApplyHook := nil;
        xeChangeNameJoinDisarm(lLines);
        lLines.Add('applypumped' + #9 + BoolToStr(lPumped, True));
        var lQueuedMsg: TMsg;
        lLines.Add('queuedinput' + #9 + BoolToStr(PeekMessage(lQueuedMsg, 0, WM_KEYFIRST, WM_KEYLAST, PM_REMOVE), True));
        lLines.Add('queuedsyscommand' + #9 + BoolToStr(PeekMessage(lQueuedMsg, aDialog.Handle, WM_SYSCOMMAND, WM_SYSCOMMAND, PM_REMOVE),
          True));        if aDialog.ModalResult <> mrNone then begin
          lLines.Add('nameended' + #9 + 'modal result ' + IntToStr(aDialog.ModalResult));
          Exit;
        end;
        Rows('outcome');
        xeChangeNameStamp('close');
        aDialog.ModalResult := mrCancel;
        Exit;
      end else if lToken = 'applyreal' then begin
        var lRealPumped := False;
        TThread.ForceQueue(nil, procedure begin lRealPumped := True; end);
        xeChangeNameStamp('applystart');
        aDialog.btnApply.Click;
        xeChangeNameStamp('outcome');
        TestHost.TestChangeNameApplyHook := nil;
        xeChangeNameJoinDisarm(lLines);
        lLines.Add('applypumped' + #9 + BoolToStr(lRealPumped, True));
        lLines.Add('applyreal' + #9 + 'returned' + #9 + 'modal result ' + IntToStr(aDialog.ModalResult) + #9 + 'state ' +
          IntToStr(Ord(aDialog.State)));
        Rows('outcome');
        var lLoopLines := lLines;
        var lLoopStart := GetTickCount64;
        var lLoopTick: TThreadProcedure;
        lLoopTick := procedure
          begin
            var lOpen: TfrmChangeName := nil;
            for var k := 0 to Pred(Screen.CustomFormCount) do
              if Screen.CustomForms[k] is TfrmChangeName then
                lOpen := TfrmChangeName(Screen.CustomForms[k]);
            if not Assigned(lOpen) then begin
              lLoopTick := nil;
              Exit;
            end;
            if GetTickCount64 - lLoopStart < 400 then begin
              TThread.ForceQueue(nil, lLoopTick);
              Exit;
            end;
            lLoopLines.Add('applyloop' + #9 + 'open True' + #9 + 'visible ' + BoolToStr(lOpen.Visible, True) + #9 +
              'modal result ' + IntToStr(lOpen.ModalResult) + #9 + 'state ' + IntToStr(Ord(lOpen.State)));
            xeChangeNameStamp('close');
            lLoopTick := nil;
            lOpen.btnCancel.Click;
          end;
        TThread.ForceQueue(nil, lLoopTick);
        Exit;
      end else if lToken = 'cancel' then begin
        lLines.Add('namecancel');
        xeChangeNameStamp('close');
        aDialog.ModalResult := mrCancel;
        Exit;
      end;
    lLines.Add('fallback' + #9 + 'the Change NAME dialog had no apply or cancel');
    TestHost.TestChangeFormIDFallback := True;
    aDialog.ModalResult := mrCancel;
  end;

begin
  if not Assigned(TestHost.TestChangeFormIDLines) then
    Exit;
  lForm := nil;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := Screen.CustomForms[i];
      Break;
    end;
  if not Assigned(lForm) then begin
    AnswerOpenDialog;
    Exit;
  end;
  lText := '';
  lExtra := '';
  CollectText(lForm);
  lResult := mrNone;
  if lForm is TfrmChangeName then begin
    AnswerChangeName(TfrmChangeName(lForm), NextToken(xeTestSwitches.ChangeFormIDRefs, TestHost.TestChangeFormIDRefIndex));
    Exit;
  end;
  if lForm is TfrmModuleSelect then begin
    lExtra := 'offered: ' + string.Join(' | ', TfrmModuleSelect(lForm).AllModules.ToStrings(False));
    if xeTestSwitches.ChangeFormIDTwice then begin
      var lFocused := 'none';
      var lTree := TfrmModuleSelect(lForm).vstModules;
      if Assigned(lTree.FocusedNode) then begin
        var lData := PModuleNodeData(lTree.GetNodeData(lTree.FocusedNode));
        if Assigned(lData) and Assigned(lData.mndModule) then
          lFocused := lData.mndModule.miName;
      end;
      lExtra := lExtra + '; focused: ' + lFocused;
    end;
    var lOffered: PwbModuleInfo := nil;
    for var lInfo in TfrmModuleSelect(lForm).AllModules do
      if Assigned(TestHost.TestChangeFormIDTarget) then begin
        if lInfo = PwbModuleInfo(TestHost.TestChangeFormIDTarget.ModuleInfo) then
          lOffered := lInfo;
      end else if SameText(xeTestSwitches.ChangeFormIDTarget, 'new') and (mfTemplate in lInfo.miFlags) and not Assigned(lOffered) then
        lOffered := lInfo;
    if Assigned(lOffered) then begin
      Include(lOffered.miFlags, mfTagged);
      lResult := mrOk;
    end else begin
      TestHost.TestChangeFormIDNotOffered := True;
      lResult := mrCancel;
    end;
  end else if lForm is TfrmFileSelect then begin
    lList := TfrmFileSelect(lForm).CheckListBox1;
    if SameText(lForm.Caption, 'Please select records to update') or SameText(lForm.Caption, 'What subrecords do you want to copy?') or
       SameText(lForm.Caption, 'Which records should this value be copied to?') then begin
      lExtra := ListItems;
      lToken := NextToken(xeTestSwitches.ChangeFormIDRefs, TestHost.TestChangeFormIDRefIndex);
      if lToken = '' then begin
        lResult := mrCancel;
        lExtra := lExtra + ' fallback';
        TestHost.TestChangeFormIDFallback := True;
      end else if lToken = 'cancel' then begin
        lResult := mrCancel;
        lExtra := lExtra + ' listed answer cancel';
      end else begin
        for var i := 0 to Pred(lList.Count) do
          lList.Checked[i] := False;
        if (lToken = 'all') or (lToken = 'alladdref') or lToken.StartsWith('allremove:') then begin
          for var i := 0 to Pred(lList.Count) do
            if lList.ItemEnabled[i] then
              lList.Checked[i] := True;
          if lToken = 'alladdref' then
            TestRefsAddReferrer
          else if lToken.StartsWith('allremove:') then
            TestRefsRemove(lToken.Substring(Length('allremove:')));
        end else if lToken <> 'none' then
          for var lIndex in lToken.Split([';']) do begin
            var i := StrToIntDef(lIndex, -1);
            if (i >= 0) and (i < lList.Count) and lList.ItemEnabled[i] then
              lList.Checked[i] := True
            else
              lExtra := lExtra + ' index ' + lIndex + ' not checkable';
          end;
        lExtra := lExtra + ' listed answer ' + lToken;
        lResult := mrOk;
      end;
    end else if SameText(lForm.Caption, 'Which Idles do you want to copy?') then begin
      lExtra := 'items ' + IntToStr(lList.Count);
      lToken := NextToken(xeTestSwitches.ChangeFormIDRefs, TestHost.TestChangeFormIDRefIndex);
      if lToken = '' then begin
        lResult := mrCancel;
        lExtra := lExtra + ' fallback';
        TestHost.TestChangeFormIDFallback := True;
      end else if lToken = 'cancel' then begin
        lResult := mrCancel;
        lExtra := lExtra + ' listed answer cancel';
      end else begin
        lList.ItemIndex := -1;
        if lToken <> 'none' then
          for var lFolder in lToken.Split([';']) do begin
            var lListed := False;
            for var i := 0 to Pred(lList.Count) do
              if SameText(lList.Items[i], lFolder) then begin
                lList.Checked[i] := True;
                lList.Selected[i] := True;
                lListed := True;
              end;
            if not lListed then
              lExtra := lExtra + ' ' + lFolder + ' not listed';
          end;
        lExtra := lExtra + ' listed answer ' + lToken + ' selected ' + IntToStr(lList.ItemIndex);
        lResult := mrOk;
      end;
    end else begin
      lExtra := ListItems;
      lResult := mrOk;
    end;
  end else if lForm is TfrmLocalizePlugin then begin
    var lLocalize := TfrmLocalizePlugin(lForm);
    lExtra := 'offered: ' + string.Join(' | ', lLocalize.clbFrom.Items.ToStringArray);
    lToken := NextToken(xeTestSwitches.ChangeFormIDAnswers, TestHost.TestChangeFormIDAnswerIndex);
    if lToken = 'ok' then
      lResult := mrOk
    else if lToken = 'cancel' then
      lResult := mrCancel
    else if lToken.StartsWith('translate:') then begin
      var lParts := lToken.Split([':']);
      lLocalize.cbTranslation.Checked := True;
      for var i := 0 to Pred(lLocalize.clbFrom.Count) do begin
        lLocalize.clbFrom.Checked[i] := (Length(lParts) > 1) and SameText(lLocalize.clbFrom.Items[i], lParts[1]);
        lLocalize.clbTo.Checked[i] := (Length(lParts) > 2) and SameText(lLocalize.clbTo.Items[i], lParts[2]);
      end;
      lResult := mrOk;
    end;
    if lToken <> '' then
      lExtra := lExtra + ' listed answer ' + lToken;
    if lResult = mrNone then begin
      lResult := mrCancel;
      lExtra := lExtra + ' fallback';
      TestHost.TestChangeFormIDFallback := True;
    end;
  end else if lForm is TfrmLocalization then begin
    var lStrings := TfrmLocalization(lForm).vetStrings;
    var lFocused := lStrings.FocusedNode;
    if Assigned(lFocused) and (lFocused.Parent <> lStrings.RootNode) then
      lExtra := 'focused ' + lStrings.Text[lFocused, 0, False] + ' | ' + lStrings.Text[lFocused, 1, False] + ' | file ' +
        lStrings.Text[lFocused.Parent, 0, False]
    else
      lExtra := 'focused none';
    lResult := mrOk;
  end else if SameText(lForm.Caption, 'Model Prefix') or SameText(lForm.Caption, 'New Module File') then begin
    lEdit := FindEdit(lForm);
    if Assigned(lEdit) then
      lExtra := 'offered: ' + lEdit.Text;
    lToken := NextToken(xeTestSwitches.ChangeFormIDIds, TestHost.TestChangeFormIDIdIndex);
    if lToken = '' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' fallback').Trim;
      TestHost.TestChangeFormIDFallback := True;
    end else if lToken = 'cancel' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' listed answer cancel').Trim;
    end else begin
      if Assigned(lEdit) and (lToken <> 'offered') then
        lEdit.Text := lToken;
      if Assigned(lEdit) then
        lExtra := lExtra + ' entered: ' + lEdit.Text;
      lResult := mrOk;
    end;
  end else if SameText(xeTestSwitches.ChangeFormIDOp, 'copyidle') and string(lForm.Caption).StartsWith('EditorID ') then begin
    lEdit := FindEdit(lForm);
    if Assigned(lEdit) then
      lExtra := 'offered: ' + lEdit.Text;
    lToken := NextToken(xeTestSwitches.ChangeFormIDAnswers, TestHost.TestChangeFormIDAnswerIndex);
    if lToken = '' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' fallback').Trim;
      TestHost.TestChangeFormIDFallback := True;
    end else if lToken = 'cancel' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' listed answer cancel').Trim;
    end else begin
      if Assigned(lEdit) and (lToken <> 'ok') then
        lEdit.Text := lToken;
      if Assigned(lEdit) then
        lExtra := lExtra + ' entered: ' + lEdit.Text;
      lResult := mrOk;
    end;
  end else if string(lForm.Caption).StartsWith('New FormID') or SameText(lForm.Caption, 'Change NAME') then begin
    lEdit := FindEdit(lForm);
    if Assigned(lEdit) then
      lExtra := 'offered: ' + lEdit.Text;
    lToken := NextToken(xeTestSwitches.ChangeFormIDIds, TestHost.TestChangeFormIDIdIndex);
    if lToken = '' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' fallback').Trim;
      TestHost.TestChangeFormIDFallback := True;
    end else if lToken = 'cancel' then begin
      lResult := mrCancel;
      lExtra := (lExtra + ' listed answer cancel').Trim;
    end else begin
      if Assigned(lEdit) then begin
        if lToken = 'empty' then
          lEdit.Text := ''
        else if lToken.StartsWith('raw:') then
          lEdit.Text := Trim(xeTestSwitches.ChangeFormIDIds.Split([','])[Pred(TestHost.TestChangeFormIDIdIndex)]).Substring(4)
        else if lToken.StartsWith('plan') and (lToken.IndexOf(':') > 0) then begin
          var lPlanTo := Handle;
          var lPlanOp := lToken.Substring(0, lToken.IndexOf(':'));
          lEdit.Text := lToken.Substring(Succ(lToken.IndexOf(':')));
          if lPlanOp = 'planclose' then
            TestHost.TestChangeNamePlanHook := procedure begin PostMessage(lPlanTo, WM_CLOSE, 0, 0); end
          else if lPlanOp = 'plansysclose' then
            TestHost.TestChangeNamePlanHook := procedure begin PostMessage(lPlanTo, WM_SYSCOMMAND, SC_CLOSE, 0); end
          else if lPlanOp = 'planraise' then
            TestHost.TestChangeNamePlanHook := procedure begin raise Exception.Create('Change NAME test: an injected plan failure'); end
          else if lPlanOp = 'planraiseempty' then
            TestHost.TestChangeNamePlanHook := procedure begin raise Exception.Create(''); end;
        end else if lToken.StartsWith('key:') or lToken.StartsWith('keyaddref:') then begin
          var lKeyRecord := TestRefsRecord(lToken.Substring(Succ(lToken.IndexOf(':'))));
          if Assigned(lKeyRecord) then
            lEdit.Text := IntToHex(lKeyRecord.LoadOrderFormID.ToCardinal, 8)
          else
            lEdit.Text := 'nokey';
          if lToken.StartsWith('keyaddref:') then
            TestRefsAddReferrer;
        end else if lToken <> 'offered' then
          lEdit.Text := lToken;
        lExtra := lExtra + ' entered: ' + lEdit.Text;
      end;
      lResult := mrOk;
    end;
  end else if HasButton(lForm, mrYes) or HasButton(lForm, mrNo) or HasButton(lForm, mrYesToAll) then begin
    if xeChangeNameRecloseArmed then begin
      xeChangeNameRecloseArmed := False;
      var lRecloseMsg: TMsg;
      TestHost.TestChangeFormIDLines.Add('reclose' + #9 + 'queued' + #9 +
        BoolToStr(PeekMessage(lRecloseMsg, Handle, WM_CLOSE, WM_CLOSE, PM_NOREMOVE), True));
    end;
    lToken := NextToken(xeTestSwitches.ChangeFormIDAnswers, TestHost.TestChangeFormIDAnswerIndex);
    if lToken = 'reclosedirect' then begin
      var lCloseSelf: TForm := Self;
      TestHost.TestChangeFormIDLines.Add('reclose' + #9 + 'queuedcall' + #9 + lForm.Caption);
      TThread.ForceQueue(nil, procedure
        begin
          var lModal := Assigned(Screen.ActiveForm) and (fsModal in Screen.ActiveForm.FormState);
          lCloseSelf.Close;
          if Assigned(TestHost.TestChangeFormIDLines) then
            TestHost.TestChangeFormIDLines.Add('reclose' + #9 + 'called' + #9 + 'modal ' + BoolToStr(lModal, True));
        end);
      Exit;
    end;
    if lToken = 'reclose' then begin
      xeChangeNameRecloseArmed := True;
      TestHost.TestChangeFormIDLines.Add('reclose' + #9 + 'posted' + #9 + lForm.Caption + #9 +
        BoolToStr(PostMessage(Handle, WM_CLOSE, 0, 0), True));
      Exit;
    end;
    if (lToken = 'yesterminate') or (lToken = 'yesraise') or (lToken = 'yesraiseempty') or (lToken = 'yesclose') or
       (lToken = 'yescloseraise') or (lToken = 'yesprogclose') or (lToken = 'yesclosetail') or (lToken = 'yesprogclose2') then begin
      lResult := mrYes;
      xeChangeNameTerminateArmed := lToken = 'yesterminate';
      xeChangeNameRaiseArmed := lToken = 'yesraise';
      xeChangeNameRaiseEmptyArmed := lToken = 'yesraiseempty';
      xeChangeNameCloseArmed := lToken = 'yesclose';
      xeChangeNameCloseRaiseArmed := lToken = 'yescloseraise';
      xeChangeNameProgCloseArmed := lToken = 'yesprogclose';
      xeChangeNameCloseTailSeen := 0;
      xeChangeNameCloseTailAt := 0;
      xeChangeNameProgCloseSeen := 0;
      xeChangeNameProgCloseAt := 0;
      if lToken = 'yesprogclose2' then
        xeChangeNameProgCloseAt := 2;
      if ((lToken = 'yesprogclose') or (lToken = 'yesprogclose2')) and Assigned(TestHost.TestChangeFormIDLines) then begin
        xeChangeNameRefsFiles := xeContext.NameReferencesIncomplete;
        for var lRefsFile in xeChangeNameRefsFiles do
          TestHost.TestChangeFormIDLines.Add('refsbuild' + #9 + 'before' + #9 + lRefsFile.FileName + #9 +
            BoolToStr(fsRefsBuild in lRefsFile.FileStates, True));
      end;
      if lToken = 'yesclosetail' then
        for var lOne in xeContext.NameReferencesIncomplete do
          if lOne.ReferenceBuildOffered then
            Inc(xeChangeNameCloseTailAt);
      if (lToken = 'yescloseraise') or (lToken = 'yesclosetail') or (lToken = 'yesprogclose2') then
        TestHost.TestChangeNamePlanHook := procedure
          begin
            if Assigned(TestHost.TestChangeFormIDLines) then
              TestHost.TestChangeFormIDLines.Add('replan' + #9 + 'entered');
          end;
      xeChangeNameCloseTo := Handle;
      xeChangeNameCloseForm := Self;
      xeChangeNameSavedProgress := _wbProgressCallback;
      _wbProgressCallback := xeChangeNameTerminateProgress;
    end else if lToken = 'noreclose' then begin
      lResult := mrNo;
      xeChangeNameCloseArmed := True;
    end else if lToken = 'yes' then
      lResult := mrYes
    else if lToken = 'no' then
      lResult := mrNo
    else if lToken = 'yesall' then
      lResult := mrYesToAll
    else if lToken = 'cancel' then
      lResult := mrCancel;
    if lToken <> '' then
      lExtra := 'listed answer ' + lToken;
    if (lResult <> mrNone) and not HasButton(lForm, lResult) then begin
      lExtra := lExtra + ', no such button';
      lResult := mrNone;
    end;
    if lResult = mrNone then begin
      if HasButton(lForm, mrCancel) then
        lResult := mrCancel
      else
        lResult := mrNo;
      lExtra := (lExtra + ' fallback').Trim;
      TestHost.TestChangeFormIDFallback := True;
    end;
  end else if HasButton(lForm, mrOk) then
    lResult := mrOk;
  if lResult = mrNone then
    Exit;
  Inc(TestHost.TestChangeFormIDAnswerCount);
  if TestHost.TestChangeFormIDAnswerCount > 40 then begin
    lResult := mrCancel;
    lExtra := (lExtra + ' too many dialogs, cancelled').Trim;
    TestHost.TestChangeFormIDFallback := True;
  end;
  lText := lText.Replace(#13, ' ').Replace(#10, ' ');
  if Length(lText) > 600 then
    lText := Copy(lText, 1, 600) + '...';
  TestHost.TestChangeFormIDLines.Add('answer' + #9 + lForm.Caption + #9 + IntToStr(lResult) + #9 + lText.Trim + #9 + lExtra);
  lForm.ModalResult := lResult;
end;

procedure TxeTestFormHelper.TestChangeFormIDReportTimer(Sender: TObject);
begin
  TestHost.TestChangeFormIDTimer.Enabled := False;
  TestChangeFormIDAfter(TestHost.TestChangeFormIDLines);
  TestChangeFormIDWrite;
end;

procedure TxeTestFormHelper.TestChangeFormIDAfter(aLines: TStrings);

  function LeveledText(const aRecord: IwbMainRecord): string;
  var
    lEntries : IwbContainerElementRef;
    lEntry   : IwbContainerElementRef;
    lData    : IwbContainerElementRef;
    lCounter : IwbElement;
  begin
    if not Assigned(aRecord) then
      Exit('none');
    Result := 'entries 0';
    if Supports(aRecord.ElementByName['Leveled List Entries'], IwbContainerElementRef, lEntries) then begin
      Result := 'entries ' + IntToStr(lEntries.ElementCount);
      for var i := 0 to Pred(lEntries.ElementCount) do
        if Supports(lEntries.Elements[i], IwbContainerElementRef, lEntry) then begin
          if not Supports(lEntry.ElementBySignature['LVLO'], IwbContainerElementRef, lData) then
            lData := lEntry;
          Result := Result + ' ' + lData.ElementEditValues['Level'] + '/' + lData.ElementEditValues['Count'];
        end;
    end;
    lCounter := aRecord.ElementBySignature['LLCT'];
    if Assigned(lCounter) then
      Result := Result + #9 + 'LLCT ' + lCounter.EditValue
    else
      Result := Result + #9 + 'LLCT none';
  end;

var
  lLines    : TStrings;
  lStream   : TMemoryStream;
  lPosted   : TDictionary<string, Integer>;
  lText     : string;
  lCount    : Integer;
  lLocalize : Boolean;
  lHandler  : TwbLocalizationHandler;
begin
  lLines := aLines;
  lLocalize := SameText(xeTestSwitches.ChangeFormIDOp, 'localize');
  try
    lPosted := TDictionary<string, Integer>.Create;
    try
      for var lLine in lLines do
        if lLine.StartsWith('progress' + #9) and (Length(lLine) > 9) then begin
          lText := lLine.Substring(9);
          if lPosted.TryGetValue(lText, lCount) then
            lPosted[lText] := lCount + 1
          else
            lPosted.Add(lText, 1);
        end;
      for var i := TestHost.TestChangeFormIDMessages to Pred(mmoMessages.Lines.Count) do begin
        lText := TestChangeFormIDMask(mmoMessages.Lines[i]);
        if lText.StartsWith('[<t>] ') and lPosted.TryGetValue(lText.Substring(6), lCount) and (lCount > 0) then
          lPosted[lText.Substring(6)] := lCount - 1
        else if lPosted.TryGetValue(lText, lCount) and (lCount > 0) then
          lPosted[lText] := lCount - 1
        else
          lLines.Add('message' + #9 + lText);
      end;
    finally
      lPosted.Free;
    end;
    TestChangeFormIDRecordLines(lLines, 'after', TestHost.TestChangeFormIDRecords, TestHost.TestChangeFormIDBefore);
    TestChangeFormIDFiles(lLines, 'after', Files);
    if lLocalize then
      TestChangeFormIDLocalization(lLines, 'after', TestHost.TestChangeFormIDTarget);
    if SameText(xeTestSwitches.ChangeFormIDOp, 'copyspawnrate') then
      for var lSource in TestHost.TestChangeFormIDRecords do begin
        var lCopy: IwbMainRecord := nil;
        if Assigned(TestHost.TestChangeFormIDTarget) then
          lCopy := TestHost.TestChangeFormIDTarget.ContainedRecordByLoadOrderFormID[lSource.LoadOrderFormID, False];
        lLines.Add('leveled' + #9 + 'source ' + lSource.EditorID + '@' + lSource._File.FileName + #9 + LeveledText(lSource));
        lLines.Add('leveled' + #9 + 'copy in ' + xeTestSwitches.ChangeFormIDTarget + #9 + LeveledText(lCopy));
      end;

    ForceDirectories(xeTestSwitches.ChangeFormIDOut);
    for var i := Low(Files) to High(Files) do
      if [fsIsGameMaster, fsIsHardcoded] * Files[i].FileStates = [] then begin
        lStream := TMemoryStream.Create;
        try
          try
            Files[i].WriteToStream(lStream, rmNo);
            Files[i].SetElementState(esUnsaved, True);
            lStream.SaveToFile(TPath.Combine(xeTestSwitches.ChangeFormIDOut, Files[i].FileName));
            lLines.Add('written' + #9 + Files[i].FileName + #9 + IntToStr(lStream.Size) + #9 +
              IntToHex(TwbHash.XXH64(lStream.Memory, lStream.Size), 16));
          except
            on E: Exception do
              lLines.Add('notwritten' + #9 + Files[i].FileName + #9 + E.ClassName + #9 + E.Message);
          end;
        finally
          lStream.Free;
        end;
      end;
    if lLocalize then begin
      lHandler := xeContext.LocalizationHandler;
      ForceDirectories(TPath.Combine(xeTestSwitches.ChangeFormIDOut, 'Strings'));
      for var i := 0 to Pred(lHandler.Count) do
        if lHandler[i].Modified then begin
          lStream := TMemoryStream.Create;
          try
            lHandler[i].WriteToStream(lStream);
            lStream.SaveToFile(TPath.Combine(TPath.Combine(xeTestSwitches.ChangeFormIDOut, 'Strings'), lHandler[i].Name));
            lLines.Add('written' + #9 + 'Strings\' + lHandler[i].Name + #9 + IntToStr(lStream.Size) + #9 +
              IntToHex(TwbHash.XXH64(lStream.Memory, lStream.Size), 16));
          finally
            lStream.Free;
          end;
        end;
    end;
    CheckResult := 0;
  except
    on E: Exception do begin
      AddMessage('[Test Change FormID] FAILED: ' + E.ClassName + ': ' + E.Message);
      lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
    end;
  end;
end;

procedure TxeTestFormHelper.TestChangeFormIDSave;
var
  lTmp : string;
begin
  TestHost.TestChangeFormIDLines.Add('# checkResult = ' + IntToStr(CheckResult));
  lTmp := xeTestSwitches.ChangeFormIDFile + '.partial';
  TestHost.TestChangeFormIDLines.SaveToFile(lTmp, TEncoding.UTF8);
  if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.ChangeFormIDFile), MOVEFILE_REPLACE_EXISTING) then
    RaiseLastOSError;
end;

procedure TxeTestFormHelper.TestChangeFormIDWrite;
begin
  try
    TestChangeFormIDSave;
  finally
    FreeAndNil(TestHost.TestChangeFormIDLines);
    TestHost.TestChangeFormIDRecords := nil;
    TestHost.TestChangeFormIDTarget := nil;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.TestChangeFormIDOnClose;
begin
  if not Assigned(TestHost.TestChangeFormIDLines) or TestHost.TestChangeFormIDClosed then
    Exit;
  TestHost.TestChangeFormIDClosed := True;
  TestHost.TestChangeFormIDLines.Add('close');
  xeChangeNameRefsFiles := nil;
  TestChangeFormIDAfter(TestHost.TestChangeFormIDLines);
  try
    TestChangeFormIDSave;
  except
    on E: Exception do
      AddMessage('[Test Change FormID] the report could not be written: ' + E.ClassName + ': ' + E.Message);
  end;
end;

procedure TxeTestFormHelper.DoTestHide;
begin
  xeContext.Settings.DontSave := True;
  TestHost.TestHideTimer := TTimer.Create(Self);
  TestHost.TestHideTimer.Interval := 500;
  TestHost.TestHideTimer.OnTimer := TestHideRunTimer;
  TestHost.TestHideTimer.Enabled := True;
end;

procedure TxeTestFormHelper.TestHideRunTimer(Sender: TObject);
var
  lLines    : TStringList;
  lMaster   : IwbMainRecord;
  lOverride : IwbMainRecord;
  lModule   : IwbFile;
  lTmp      : string;

  procedure Verdict(const aArm, aWhen: string);
  var
    lCA      : TConflictAll;
    lCT      : TConflictThis;
    lColumns : string;
  begin
    DoSetActiveRecord(lMaster, True);
    lColumns := '';
    for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Assigned(FrontView.ActiveRecords[i].Element) then
        lColumns := lColumns + ' ' + FrontView.ActiveRecords[i].Element._File.FileName;
    FrontNav.ConflictLevelForMainRecord(lMaster, lCA, lCT);
    lLines.Add(string.Join(#9, [aArm, aWhen, 'view', IntToStr(Length(FrontView.ActiveRecords)) + ' columns:' + lColumns,
      wbNameConflictAll[lCA] + ' / ' + wbNameConflictThis[lCT]]));
  end;

  procedure NavFocus(const aElement: IwbElement);
  var
    lNode : PVirtualNode;
  begin
    lNode := FrontNav.FindNodeForElement(aElement);
    if not Assigned(lNode) then
      raise Exception.Create('no navigation node for ' + aElement.Name);
    FrontNav.vstNav.ClearSelection;
    FrontNav.vstNav.FocusedNode := lNode;
    FrontNav.vstNav.Selected[lNode] := True;
    pmuNavPopup(nil);
  end;

  procedure NavMenu(const aArm, aWhen: string; const aElement: IwbElement);
  begin
    NavFocus(aElement);
    lLines.Add(string.Join(#9, [aArm, aWhen, 'nav Hidden', 'visible ' + BoolToStr(mniNavHidden.Visible, True) + ', checked ' +
      BoolToStr(mniNavHidden.Checked, True)]));
  end;

  procedure NavToggle(const aElement: IwbElement);
  begin
    NavFocus(aElement);
    mniNavHidden.Click;
  end;

  procedure HeaderMenu(const aArm, aWhen: string; const aRecord: IwbMainRecord);
  var
    lColumn : Integer;
  begin
    DoSetActiveRecord(lMaster, True);
    lColumn := -1;
    for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Assigned(FrontView.ActiveRecords[i].Element) and FrontView.ActiveRecords[i].Element.Equals(aRecord) then
        lColumn := i;
    if lColumn < 0 then
      raise Exception.Create(aRecord.Name + ' is not a column of the View tab');
    var lRtti := TRttiContext.Create;
    lRtti.GetType(FrontView.vstView.Header.Columns.ClassType).GetField('FPopupIndex').SetValue(FrontView.vstView.Header.Columns, lColumn + 1);
    pmuViewHeaderPopup(nil);
    lLines.Add(string.Join(#9, [aArm, aWhen, 'header column ' + IntToStr(lColumn), 'Hide visible ' +
      BoolToStr(mniViewHeaderHidden.Visible, True) + ', checked ' + BoolToStr(mniViewHeaderHidden.Checked, True) +
      ', Unhide all visible ' + BoolToStr(mniViewHeaderUnhideAll.Visible, True)]));
  end;

  procedure Search(const aArm, aWhen: string);
  var
    lKey  : Word;
    lData : PNavNodeData;
  begin
    FrontNav.edEditorIDSearch.Text := lMaster.EditorID;
    FrontNav.vstNav.ClearSelection;
    FrontNav.vstNav.FocusedNode := FrontNav.vstNav.GetFirst;
    lKey := VK_RETURN;
    FrontNav.edEditorIDSearchKeyDown(nil, lKey, []);
    lData := FrontNav.vstNav.GetNodeData(FrontNav.vstNav.FocusedNode);
    if Assigned(lData) and Assigned(lData.Element) then
      lLines.Add(string.Join(#9, [aArm, aWhen, 'EditorID search', 'found ' + lData.Element.Name + ' in ' + lData.Element._File.FileName]))
    else
      lLines.Add(string.Join(#9, [aArm, aWhen, 'EditorID search', 'found nothing']));
  end;

begin
  TestHost.TestHideTimer.Enabled := False;
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit hide probe');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# record = ' + xeTestSwitches.HideRecord + ' of ' + xeTestSwitches.HideMaster + ', module = ' + xeTestSwitches.HideModule);
    lLines.Add('# Columns, tab separated: arm / when / what / state');
    CheckResult := 2;
    try
      lMaster := nil;
      lModule := nil;
      for var i := Low(Files) to High(Files) do begin
        if SameText(Files[i].FileName, xeTestSwitches.HideMaster) then
          lMaster := Files[i].RecordByFormID[TwbFormID.FromStr(xeTestSwitches.HideRecord), True, True];
        if SameText(Files[i].FileName, xeTestSwitches.HideModule) then
          lModule := Files[i];
      end;
      if not Assigned(lMaster) then
        raise Exception.Create('no record ' + xeTestSwitches.HideRecord + ' in ' + xeTestSwitches.HideMaster);
      if not Assigned(lModule) then
        raise Exception.Create('no module ' + xeTestSwitches.HideModule);
      lMaster := lMaster.MasterOrSelf;
      lOverride := nil;
      for var i := 0 to Pred(lMaster.OverrideCount) do
        if lMaster.Overrides[i]._File.Equals(lModule) then
          lOverride := lMaster.Overrides[i];
      if not Assigned(lOverride) then
        raise Exception.Create(lMaster.Name + ' has no override in ' + xeTestSwitches.HideModule);
      if lMaster.EditorID = '' then
        raise Exception.Create(lMaster.Name + ' has no EditorID to search for');
      lLines.Add('# master = ' + lMaster.Name + ' in ' + lMaster._File.FileName + ', override in ' + lModule.FileName);

      Verdict('base', 'before');

      NavMenu('navRecord', 'before', lOverride);
      NavToggle(lOverride);
      NavMenu('navRecord', 'hidden', lOverride);
      Verdict('navRecord', 'hidden');
      NavToggle(lOverride);
      NavMenu('navRecord', 'shown', lOverride);
      Verdict('navRecord', 'shown');

      HeaderMenu('header', 'before', lOverride);
      mniViewHeaderHidden.Click;
      Verdict('header', 'hidden');
      HeaderMenu('header', 'master column', lMaster);
      mniViewHeaderUnhideAll.Click;
      Verdict('header', 'unhidden');
      HeaderMenu('header', 'after', lOverride);

      NavMenu('navFile', 'before', lModule);
      NavToggle(lModule);
      NavMenu('navFile', 'hidden', lModule);
      Verdict('navFile', 'hidden');
      NavToggle(lModule);
      Verdict('navFile', 'shown');

      Search('search', 'nothing hidden');
      NavToggle(lMaster);
      Search('search', 'master hidden');
      NavToggle(lMaster);
      Search('search', 'master shown');

      NavToggle(lModule);
      HeaderMenu('unhideAll', 'file hidden', lMaster);
      mniViewHeaderUnhideAll.Click;
      NavMenu('unhideAll', 'clicked', lModule);
      Verdict('unhideAll', 'clicked');
      HeaderMenu('unhideAll', 'clicked', lMaster);
      NavToggle(lModule);
      Verdict('unhideAll', 'file shown');

      CheckResult := 0;
    except
      on E: Exception do begin
        AddMessage('[Test Hide] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.HideFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.HideFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.DoTestFilter;
var
  lLines : TStringList;
  lTmp   : string;
  lNode  : PVirtualNode;
  lData  : PNavNodeData;
  lCount : Integer;
begin
  if xeTestSwitches.FilterArms <> '' then begin
    DoTestFilterArms;
    Exit;
  end;
  lLines := TStringList.Create;
  try
    lLines.Add('# xEdit filter probe');
    lLines.Add('# ' + xeApplicationTitle);
    if (xeTestSwitches.FilterBaseEditorID <> '') or (xeTestSwitches.FilterBaseName <> '') then
      lLines.Add('# filter = by base Editor ID regex "' + xeTestSwitches.FilterBaseEditorID + '" / base name regex "' +
        xeTestSwitches.FilterBaseName + '", everything else off')
    else if xeTestSwitches.FilterHasVWDMesh <> '' then
      lLines.Add('# filter = by has visible when distant mesh = ' + xeTestSwitches.FilterHasVWDMesh + ', everything else off')
    else if xeTestSwitches.FilterScaledActors then
      lLines.Add('# filter = scaled actors, everything else off')
    else if xeTestSwitches.FilterPreset = '' then
      lLines.Add('# filter = by persistent, everything else off')
    else
      lLines.Add('# filter = the "' + xeTestSwitches.FilterPreset + '" preset');
    if xeTestSwitches.FilterByValue <> '' then
      lLines.Add('# before the filter: FilterByElementValue = True, FilterElementValue = ' + xeTestSwitches.FilterByValue +
        ' (what the filter dialog''s apply leaves after a filter by element value)');
    lLines.Add('# Columns, tab separated: record left in the tree / file');
    CheckResult := 2;
    try
      if xeTestSwitches.FilterByValue <> '' then
        FrontNav.RecordFilter.Ask(rcElementValue, True, xeTestSwitches.FilterByValue);
      if SameText(xeTestSwitches.FilterPreset, 'cleaning') then
        mniNavFilterForCleaningClick(nil)
      else if SameText(xeTestSwitches.FilterPreset, 'conflicts') then
        mniNavFilterConflictsClick(nil)
      else begin
        FrontNav.RecordFilter.Clear;
        FrontNav.FlattenBlocks := True;
        FrontNav.FlattenCellChilds := True;
        FrontNav.AssignPersWrldChild := True;
        FrontNav.InheritConflictByParent := True;
        if (xeTestSwitches.FilterBaseEditorID <> '') or (xeTestSwitches.FilterBaseName <> '') then begin
          FrontNav.RecordFilter.UseRegex := True;
          FrontNav.RecordFilter.Ask(rcBaseEditorID, xeTestSwitches.FilterBaseEditorID <> '', xeTestSwitches.FilterBaseEditorID);
          FrontNav.RecordFilter.Ask(rcBaseName, xeTestSwitches.FilterBaseName <> '', xeTestSwitches.FilterBaseName);
        end else if xeTestSwitches.FilterHasVWDMesh <> '' then
          FrontNav.RecordFilter.Ask(rcHasVWDMesh, True, SameText(xeTestSwitches.FilterHasVWDMesh, 'true'))
        else if xeTestSwitches.FilterScaledActors then
          FrontNav.RecordFilter.Ask(rcScaledActor)
        else
          FrontNav.RecordFilter.Ask(rcPersistent, True, True);
        FrontNav.FilterPreset := True;
        try
          mniNavFilterApplyClick(nil);
        finally
          FrontNav.FilterPreset := False;
        end;
      end;
      lLines.Add('# after the filter: FilterByElementValue = ' + BoolToStr(rcElementValue in FrontNav.RecordFilter.Criteria, True));
      lCount := 0;
      lNode := FrontNav.vstNav.GetFirst;
      while Assigned(lNode) do begin
        lData := FrontNav.vstNav.GetNodeData(lNode);
        if Assigned(lData) and Supports(lData.Element, IwbMainRecord) then begin
          Inc(lCount);
          if xeTestSwitches.FilterPreset = '' then
            lLines.Add(lData.Element.Name + #9 + lData.Element._File.FileName);
        end;
        lNode := FrontNav.vstNav.GetNext(lNode);
      end;
      lLines.Add('# records left: ' + IntToStr(lCount));
      if xeTestSwitches.FilterImages > 0 then
        TestFilterImages(lLines);
      if xeTestSwitches.FilterRemove <> '' then
        TestFilterRemove(lLines);
      CheckResult := 0;
    except
      on E: Exception do begin
        AddMessage('[Test Filter] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.FilterFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.FilterFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.DoTestFilterArms;
var
  lLines : TStringList;
  lArms  : TStringList;
  lParts : TStringList;
  lTmp   : string;
  lNode  : PVirtualNode;
  lData  : PNavNodeData;
  lCount : Integer;
begin
  lLines := TStringList.Create;
  lArms := TStringList.Create;
  lParts := TStringList.Create;
  try
    lLines.Add('# xEdit filter arms');
    lLines.Add('# ' + xeApplicationTitle);
    lLines.Add('# Columns, tab separated: record left in the tree / file; each arm opens with "# arm <arm>"');
    CheckResult := 2;
    try
      lArms.Delimiter := ';';
      lArms.StrictDelimiter := True;
      lArms.DelimitedText := xeTestSwitches.FilterArms;
      lParts.Delimiter := '+';
      lParts.StrictDelimiter := True;
      for var lArm in lArms do begin
        FrontNav.RecordFilter.Clear;
        FrontNav.FlattenBlocks := True;
        FrontNav.FlattenCellChilds := True;
        FrontNav.AssignPersWrldChild := True;
        FrontNav.InheritConflictByParent := True;
        lParts.DelimitedText := lArm;
        for var lPart in lParts do
          if lPart = 'persistent' then
            FrontNav.RecordFilter.Ask(rcPersistent, True, True)
          else if lPart = 'temporary' then
            FrontNav.RecordFilter.Ask(rcPersistent, True, False)
          else if lPart = 'unnecessary' then
            FrontNav.RecordFilter.Ask(rcUnnecessaryPersistent)
          else if lPart = 'mastertemporary' then
            FrontNav.RecordFilter.Ask(rcMasterIsTemporary)
          else if lPart = 'ismaster' then
            FrontNav.RecordFilter.Ask(rcOrIsMaster)
          else if lPart = 'poschanged' then
            FrontNav.RecordFilter.Ask(rcPositionChanged)
          else if lPart = 'deleted' then
            FrontNav.RecordFilter.Ask(rcDeleted)
          else if lPart = 'nested' then begin
            FrontNav.FlattenBlocks := False;
            FrontNav.FlattenCellChilds := False;
            FrontNav.AssignPersWrldChild := False;
          end else if lPart = 'regex' then
            FrontNav.RecordFilter.UseRegex := True
          else if lPart.StartsWith('value=') then
            FrontNav.RecordFilter.Ask(rcElementValue, True, lPart.Substring(6))
          else if lPart.StartsWith('editorid=') then
            FrontNav.RecordFilter.Ask(rcEditorID, True, lPart.Substring(9))
          else if lPart.StartsWith('name=') then
            FrontNav.RecordFilter.Ask(rcName, True, lPart.Substring(5))
          else if lPart.StartsWith('base=') then
            FrontNav.RecordFilter.Ask(rcBaseEditorID, True, lPart.Substring(5))
          else if lPart.StartsWith('basename=') then
            FrontNav.RecordFilter.Ask(rcBaseName, True, lPart.Substring(9))
          else if lPart.StartsWith('hide=') then begin
            var lHid := False;
            for var lHideFile in Files do
              for var i := 0 to Pred(lHideFile.RecordCount) do
                if lHideFile.Records[i].LoadOrderFormID.ToString + '@' + lHideFile.FileName = lPart.Substring(5) then begin
                  FrontNav.ConflictView.Hidden.Hide(lHideFile.Records[i]);
                  lHid := True;
                end;
            if not lHid then
              raise Exception.Create('no record to hide: ' + lPart);
          end else if lPart = 'scaled' then
            FrontNav.RecordFilter.Ask(rcScaledActor)
          else if (lPart = 'injected') or (lPart = 'notinjected') then
            FrontNav.RecordFilter.Ask(rcInjected, True, lPart = 'injected')
          else if (lPart = 'refinjected') or (lPart = 'notrefinjected') then
            FrontNav.RecordFilter.Ask(rcReferencesInjected, True, lPart = 'refinjected')
          else if (lPart = 'vwd') or (lPart = 'notvwd') then
            FrontNav.RecordFilter.Ask(rcVisibleWhenDistant, True, lPart = 'vwd')
          else if (lPart = 'vwdmesh') or (lPart = 'notvwdmesh') then
            FrontNav.RecordFilter.Ask(rcHasVWDMesh, True, lPart = 'vwdmesh')
          else if lPart = 'conflicts' then begin
            FrontNav.RecordFilter.Ask(rcConflictThis);
            FrontNav.RecordFilter.ConflictThis := [ctIdenticalToMasterWinsConflict, ctConflictWins, ctConflictLoses];
          end else if lPart = 'overrides' then begin
            FrontNav.RecordFilter.Ask(rcConflictAll);
            FrontNav.RecordFilter.ConflictAll := [caOverride, caConflict, caConflictCritical];
          end else if lPart.StartsWith('basesig=') then
            FrontNav.RecordFilter.Ask(rcBaseSignature, True, lPart.Substring(8).Replace('/', ','))
          else if lPart.StartsWith('sig=') then
            FrontNav.RecordFilter.Ask(rcSignature, True, lPart.Substring(4).Replace('/', ','))
          else
            raise Exception.Create('unknown filter arm part: ' + lPart);
        FrontNav.FilterPreset := True;
        var lApplyWatch := TStopwatch.StartNew;
        try
          mniNavFilterApplyClick(nil);
        finally
          FrontNav.FilterPreset := False;
        end;
        lLines.Add('# arm ' + lArm);
        if xeTestSwitches.FilterRefold then
          lLines.Add('# refold: the filter''s apply took ' + IntToStr(lApplyWatch.ElapsedMilliseconds) + ' ms');
        lCount := 0;
        lNode := FrontNav.vstNav.GetFirst;
        while Assigned(lNode) do begin
          lData := FrontNav.vstNav.GetNodeData(lNode);
          if Assigned(lData) and Supports(lData.Element, IwbMainRecord) then begin
            Inc(lCount);
            lLines.Add(lData.Element.Name + #9 + lData.Element._File.FileName);
          end;
          lNode := FrontNav.vstNav.GetNext(lNode);
        end;
        lLines.Add('# arm ' + lArm + ' records left: ' + IntToStr(lCount));
      end;
      if xeTestSwitches.FilterEdits <> '' then
        TestFilterEdits(lLines)
      else if xeTestSwitches.FilterRefold then
        TestFilterRefold(lLines);
      if xeTestSwitches.FilterRemove <> '' then
        TestFilterRemove(lLines);
      CheckResult := 0;
    except
      on E: Exception do begin
        AddMessage('[Test Filter] FAILED: ' + E.ClassName + ': ' + E.Message);
        lLines.Add('# FAILED: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
    lLines.Add('# checkResult = ' + IntToStr(CheckResult));
    lTmp := xeTestSwitches.FilterFile + '.partial';
    lLines.SaveToFile(lTmp, TEncoding.UTF8);
    if not MoveFileEx(PChar(lTmp), PChar(xeTestSwitches.FilterFile), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
  finally
    lParts.Free;
    lArms.Free;
    lLines.Free;
    if xeAutoExit then
      tmrShutdown.Enabled := True;
  end;
end;

procedure TxeTestFormHelper.TestFilterImages(aLines: TStrings);
var
  lNode  : PVirtualNode;
  lData  : PNavNodeData;
  lRow   : TRect;
  lBelow : TRect;
  lAsIs  : Vcl.Graphics.TBitmap;

  function Grab: Vcl.Graphics.TBitmap;
  begin
    Result := Vcl.Graphics.TBitmap.Create;
    Result.PixelFormat := pf32bit;
    Result.SetSize(FrontNav.vstNav.ClientWidth, FrontNav.vstNav.ClientHeight);
    var lDC := GetDC(FrontNav.vstNav.Handle);
    try
      BitBlt(Result.Canvas.Handle, 0, 0, Result.Width, Result.Height, lDC, 0, 0, SRCCOPY);
    finally
      ReleaseDC(FrontNav.vstNav.Handle, lDC);
    end;
  end;

  function Pixel(aImage: Vcl.Graphics.TBitmap; x, y: Integer): Cardinal;
  begin
    Result := PCardinal(PByte(aImage.ScanLine[y]) + x * 4)^ and $FFFFFF;
  end;

  procedure Step(const aTag: string);
  begin
    DoProcessMessages;
    Sleep(100);
    DoProcessMessages;
    var lImage := Grab;
    try
      lImage.SaveToFile(ChangeFileExt(xeTestSwitches.FilterFile, '.' + aTag + '.bmp'));
      if not Assigned(lAsIs) then begin
        lAsIs := lImage;
        lImage := nil;
        var lMarks := 0;
        for var y := 0 to Pred(lRow.Height) do
          for var x := 0 to Pred(lAsIs.Width) do
            if Pixel(lAsIs, x, lRow.Top + y) <> Pixel(lAsIs, x, lBelow.Top + y) then
              Inc(lMarks);
        aLines.Add(Format('# image %s: the last row differs from the empty row below it on %d pixels', [aTag, lMarks]));
      end else begin
        var lMarks := 0;
        var lCopied := 0;
        var lChanged := 0;
        for var y := 0 to Pred(lRow.Height) do
          for var x := 0 to Pred(lAsIs.Width) do begin
            var lMark := Pixel(lAsIs, x, lRow.Top + y);
            var lEmpty := Pixel(lAsIs, x, lBelow.Top + y);
            var lNow := Pixel(lImage, x, lBelow.Top + y);
            if lNow <> lEmpty then
              Inc(lChanged);
            if lMark <> lEmpty then begin
              Inc(lMarks);
              if lNow = lMark then
                Inc(lCopied);
            end;
          end;
        aLines.Add(Format('# image %s: the row below the last node changed on %d pixels; it copies the last row on %d of its %d marks',
          [aTag, lChanged, lCopied, lMarks]));
      end;
    finally
      lImage.Free;
    end;
  end;

begin
  lAsIs := nil;
  try
    lNode := FrontNav.vstNav.GetLastVisible;
    if not Assigned(lNode) then begin
      aLines.Add('# image: no visible node');
      Exit;
    end;
    FrontNav.vstNav.ScrollIntoView(lNode, False);
    DoProcessMessages;
    lRow := FrontNav.vstNav.GetDisplayRect(lNode, NoColumn, False);
    lBelow := lRow;
    OffsetRect(lBelow, 0, lRow.Height);
    lBelow.Left := 0;
    lBelow.Right := FrontNav.vstNav.ClientWidth;
    aLines.Add(Format('# image: last row %d..%d, client %d x %d, style %s', [lRow.Top, lRow.Bottom, FrontNav.vstNav.ClientWidth,
      FrontNav.vstNav.ClientHeight, TStyleManager.ActiveStyle.Name]));
    if lBelow.Bottom > FrontNav.vstNav.ClientHeight then begin
      aLines.Add('# image: no empty row below the last node');
      Exit;
    end;
    Step('asis');

    InvalidateRect(FrontNav.vstNav.Handle, @lBelow, False);
    UpdateWindow(FrontNav.vstNav.Handle);
    Step('invalidrow');

    var lStrip := lBelow;
    lStrip.Left := lStrip.Right - lStrip.Width div 4;
    InvalidateRect(FrontNav.vstNav.Handle, @lStrip, False);
    UpdateWindow(FrontNav.vstNav.Handle);
    Step('invalidstrip');

    for var i := 0 to 40 do begin
      var lY := lBelow.Top + lBelow.Height div 2 + (i mod 3) * lRow.Height;
      SendMessage(FrontNav.vstNav.Handle, WM_MOUSEMOVE, 0, MakeLParam(10 + i * (FrontNav.vstNav.ClientWidth - 20) div 40, lY));
      DoProcessMessages;
    end;
    Step('mousebelow');

    for var i := 0 to 40 do begin
      var lY := lRow.Top + lRow.Height div 2;
      if Odd(i) then
        lY := lBelow.Top + lBelow.Height div 2;
      SendMessage(FrontNav.vstNav.Handle, WM_MOUSEMOVE, 0, MakeLParam(20 + i * 10, lY));
      DoProcessMessages;
    end;
    Step('mouseacross');

    for var c := 0 to Pred(FrontNav.vstNav.Header.Columns.Count) do begin
      FrontNav.vstNav.InvalidateColumn(c);
      UpdateWindow(FrontNav.vstNav.Handle);
      Step('column' + IntToStr(c));
    end;

    FrontNav.vstNav.Invalidate;
    UpdateWindow(FrontNav.vstNav.Handle);
    Step('whole');
  finally
    lAsIs.Free;
  end;

  while Assigned(lNode) do begin
    lData := FrontNav.vstNav.GetNodeData(lNode);
    if Assigned(lData) and Assigned(lData.Element) then
      aLines.Add(Format('# last visible: %s (level %d, index %d, verdict %s / %s)', [lData.Element.Name,
        FrontNav.vstNav.GetNodeLevel(lNode), lNode.Index, wbNameConflictAll[lData.ConflictAll], wbNameConflictThis[lData.ConflictThis]]))
    else
      aLines.Add(Format('# last visible: (no element) (level %d, index %d)', [FrontNav.vstNav.GetNodeLevel(lNode), lNode.Index]));
    lNode := lNode.Parent;
    if lNode = FrontNav.vstNav.RootNode then
      Break;
  end;
end;

procedure TxeTestFormHelper.TestFilterRemove(aLines: TStrings);
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  var lFile : IwbFile := nil;
  for var i := Low(Files) to High(Files) do
    if SameText(Files[i].FileName, xeTestSwitches.FilterRemove) then
      lFile := Files[i];
  if not Assigned(lFile) then
    raise Exception.Create('no module ' + xeTestSwitches.FilterRemove);
  var lNode := FrontNav.FindNodeForElement(lFile);
  if not Assigned(lNode) then
    raise Exception.Create('no nav node for ' + lFile.FileName);
  var lBefore := lFile.RecordCount;
  FrontNav.vstNav.ClearSelection;
  FrontNav.vstNav.Selected[lNode] := True;
  FrontNav.vstNav.FocusedNode := lNode;
  if not xeTestSwitches.FilterBaseline then begin
    TestHost.TestFilterAnswered := '';
    TestHost.TestFilterAnswer := TTimer.Create(Self);
    TestHost.TestFilterAnswer.Interval := 100;
    TestHost.TestFilterAnswer.OnTimer := TestFilterAnswerTimer;
    TestHost.TestFilterAnswer.Enabled := True;
    try
      mniNavRemoveIdenticalToMasterClick(nil);
    finally
      TestHost.TestFilterAnswer.Enabled := False;
    end;
    if TestHost.TestFilterAnswered <> '' then
      aLines.Add('# remove: a dialog was answered: ' + TestHost.TestFilterAnswered);
  end;
  aLines.Add('# remove: ' + lFile.FileName + ' records before ' + IntToStr(lBefore) + ', after ' + IntToStr(lFile.RecordCount));
  if xeTestSwitches.FilterSaveTo <> '' then begin
    var lPartial := xeTestSwitches.FilterSaveTo + '.partial';
    var lStream := TFileStream.Create(lPartial, fmCreate);
    try
      lFile.WriteToStream(lStream, rmNo);
    finally
      lStream.Free;
    end;
    if not MoveFileEx(PChar(lPartial), PChar(xeTestSwitches.FilterSaveTo), MOVEFILE_REPLACE_EXISTING) then
      RaiseLastOSError;
    aLines.Add('# remove: written to ' + xeTestSwitches.FilterSaveTo);
  end;
  if lFile.RecordCount <= 200 then
    for var i := 0 to Pred(lFile.RecordCount) do
      aLines.Add('# still in the plugin: ' + lFile.Records[i].Name);
end;

procedure TxeTestFormHelper.TestFilterEdits(aLines: TStrings);

  function Fresh(aNode: PVirtualNode): TConflictAll;
  var
    lData   : PNavNodeData;
    lRecord : IwbMainRecord;
    lThis   : TConflictThis;
    lChild  : PVirtualNode;
    lValue  : TConflictAll;
  begin
    Result := caUnknown;
    lData := FrontNav.vstNav.GetNodeData(aNode);
    if Assigned(lData) and Supports(lData.Element, IwbMainRecord, lRecord) then
      FrontNav.ConflictLevelForMainRecord(lRecord, Result, lThis);
    lChild := FrontNav.vstNav.GetFirstChild(aNode);
    while Assigned(lChild) do begin
      lValue := Fresh(lChild);
      if lValue > Result then
        Result := lValue;
      lChild := FrontNav.vstNav.GetNextSibling(lChild);
    end;
  end;

  procedure Report(const aTag: string);
  var
    lNode : PVirtualNode;
    lData : PNavNodeData;
    lKind : string;
  begin
    lNode := FrontNav.vstNav.GetFirst;
    while Assigned(lNode) do begin
      lData := FrontNav.vstNav.GetNodeData(lNode);
      if Assigned(lData) and Assigned(lData.Element) then begin
        if Supports(lData.Element, IwbMainRecord) then
          lKind := 'record'
        else if lData.Element.ElementType = etFile then
          lKind := 'file'
        else
          lKind := 'group';
        if (lKind <> 'record') or not (fsIsGameMaster in lData.Element._File.FileStates) then
          aLines.Add('# node' + #9 + aTag + #9 + IntToStr(FrontNav.vstNav.GetNodeLevel(lNode)) + #9 + lKind + #9 +
            lData.Element._File.FileName + #9 + lData.Element.Name + #9 + 'stored ' + wbNameConflictAll[lData.ConflictAll] + #9 +
            'fresh ' + wbNameConflictAll[Fresh(lNode)]);
      end;
      lNode := FrontNav.vstNav.GetNext(lNode);
    end;
  end;

var
  lSpec    : string;
  lParts   : TArray<string>;
  lFile    : IwbFile;
  lRecord  : IwbMainRecord;
  lColumn  : Integer;
  lRow     : PVirtualNode;
  lDatas   : PViewNodeDatas;
begin
  xeContext.Settings.DontSave := True;
  EditWarnOk := True;
  aLines.Add('# edits: autofree ' + BoolToStr(toAutoFreeOnCollapse in FrontNav.vstNav.TreeOptions.AutoOptions, True) + ', inherit ' +
    BoolToStr(FrontNav.InheritConflictByParent, True) + ', edit allowed ' + BoolToStr(xeContext.Settings.EditAllowed, True));
  Report('before');
  for lSpec in xeTestSwitches.FilterEdits.Split([';']) do begin
    lParts := lSpec.Split(['|']);
    if Length(lParts) <> 4 then
      raise Exception.Create('bad edit: ' + lSpec);
    lFile := nil;
    for var i := Low(Files) to High(Files) do
      if SameText(Files[i].FileName, lParts[0]) then
        lFile := Files[i];
    if not Assigned(lFile) then
      raise Exception.Create('no module ' + lParts[0]);
    lRecord := nil;
    for var i := 0 to Pred(lFile.RecordCount) do
      if SameText(lFile.Records[i].EditorID, lParts[1]) then
        lRecord := lFile.Records[i];
    if not Assigned(lRecord) then
      raise Exception.Create('no record ' + lParts[1] + ' in ' + lParts[0]);
    DoSetActiveRecord(lRecord, True);
    DoProcessMessages;
    lColumn := -1;
    for var i := Low(FrontView.ActiveRecords) to High(FrontView.ActiveRecords) do
      if Assigned(FrontView.ActiveRecords[i].Element) and SameText(FrontView.ActiveRecords[i].Element._File.FileName, lParts[0]) then
        lColumn := i;
    if lColumn < 0 then
      raise Exception.Create('no View column for ' + lParts[0]);
    lRow := nil;
    for var lNode in FrontView.vstView.Nodes(False) do begin
      lDatas := FrontView.ViewCells(lNode);
      if Assigned(lDatas) and Assigned(lDatas[lColumn].Element) and lDatas[lColumn].Element.Name.StartsWith(lParts[2]) then
        lRow := lNode;
    end;
    if not Assigned(lRow) then
      raise Exception.Create('no View row ' + lParts[2] + ' in column ' + IntToStr(lColumn));
    FrontView.vstView.FocusedColumn := lColumn + 1;
    FrontView.vstViewNewText(FrontView.vstView, lRow, lColumn + 1, lParts[3]);
    DoProcessMessages;
    aLines.Add('# edit' + #9 + lSpec + #9 + 'column ' + IntToStr(lColumn) + #9 + 'now ' + lRecord.ElementEditValues[lParts[2]]);
  end;
  FrontNav.vstNav.Invalidate;
  UpdateWindow(FrontNav.vstNav.Handle);
  DoProcessMessages;
  Report('after');
  FrontNav.NavUpdate(True);
  DoProcessMessages;
  Report('afternavupdate');
  if xeTestSwitches.FilterRefold then begin
    TestFilterRefold(aLines);
    Report('afterrefold');
  end;
end;

procedure TxeTestFormHelper.TestFilterRefold(aLines: TStrings);
var
  lNodes     : Integer;
  lRecords   : Integer;
  lRecomputed: Integer;
  lChanged   : Integer;

  procedure Refold;
  var
    lNode  : PVirtualNode;
    lData  : PNavNodeData;
    lChild : PVirtualNode;
    lKid   : PNavNodeData;
    lRecord: IwbMainRecord;
    lAll   : TConflictAll;
    lThis  : TConflictThis;
  begin
    lNode := FrontNav.vstNav.GetLastInitialized;
    while Assigned(lNode) do begin
      lData := FrontNav.vstNav.GetNodeData(lNode);
      if Assigned(lData) then begin
        if Supports(lData.Element, IwbMainRecord, lRecord) then begin
          if (lData.OrgConflictAll = caUnknown) or (lRecord.ElementGeneration <> lData.ElementGen) or
             (lData.ViewEpoch <> FrontNav.ConflictView.Epoch) then begin
            FrontNav.ConflictLevelForMainRecord(lRecord, lData.OrgConflictAll, lData.OrgConflictThis);
            lData.ElementGen := lRecord.ElementGeneration;
            lData.ViewEpoch := FrontNav.ConflictView.Epoch;
            Inc(lRecomputed);
          end;
          lAll := lData.OrgConflictAll;
          lThis := lData.OrgConflictThis;
        end else begin
          lAll := caUnknown;
          lThis := ctUnknown;
        end;
        lChild := lNode.FirstChild;
        while Assigned(lChild) do begin
          lKid := FrontNav.vstNav.GetNodeData(lChild);
          if Assigned(lKid) then begin
            if lKid.ConflictAll > lAll then
              lAll := lKid.ConflictAll;
            if lKid.ConflictThis > lThis then
              lThis := lKid.ConflictThis;
          end;
          lChild := lChild.NextSibling;
        end;
        if (lData.ConflictAll <> lAll) or (lData.ConflictThis <> lThis) then begin
          lData.ConflictAll := lAll;
          lData.ConflictThis := lThis;
          FrontNav.vstNav.InvalidateNode(lNode);
          Inc(lChanged);
        end;
      end;
      lNode := FrontNav.vstNav.GetPreviousInitialized(lNode);
    end;
  end;

begin
  lNodes := 0;
  lRecords := 0;
  var lNode := FrontNav.vstNav.GetFirstInitialized;
  while Assigned(lNode) do begin
    Inc(lNodes);
    var lData: PNavNodeData := FrontNav.vstNav.GetNodeData(lNode);
    if Assigned(lData) and Supports(lData.Element, IwbMainRecord) then
      Inc(lRecords);
    lNode := FrontNav.vstNav.GetNextInitialized(lNode);
  end;
  for var lPass := 1 to 3 do begin
    lRecomputed := 0;
    lChanged := 0;
    var lWatch := TStopwatch.StartNew;
    Refold;
    lWatch.Stop;
    aLines.Add(Format('# refold pass %d: %d initialised rows (%d records), %d records recomputed, %d rows changed, %.3f ms',
      [lPass, lNodes, lRecords, lRecomputed, lChanged, lWatch.Elapsed.TotalMilliseconds]));
  end;
end;

procedure TxeTestFormHelper.TestFilterAnswerTimer(Sender: TObject);
var
  lForm : TCustomForm;
  lText : string;

  procedure CollectText(aOwner: TComponent);
  begin
    for var i := 0 to Pred(aOwner.ComponentCount) do begin
      if aOwner.Components[i] is TLabel then
        lText := lText + ' ' + TLabel(aOwner.Components[i]).Caption;
      CollectText(aOwner.Components[i]);
    end;
  end;

begin
  lForm := nil;
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      lForm := Screen.CustomForms[i];
      Break;
    end;
  if not Assigned(lForm) then
    Exit;
  lText := '';
  CollectText(lForm);
  TestHost.TestFilterAnswered := TestHost.TestFilterAnswered + '[' + lForm.Caption + ']' + lText.Replace(#13, ' ').Replace(#10, ' ');
  lForm.ModalResult := mrOk;
end;

function TxeTestFormHelper.TestPumpInside: Boolean;
begin
  if xeTestSwitches.PumpDuringLoad <> '' then
    Result := LoaderStarted and not xeContext.LoaderDone and
      (SameText(xeTestSwitches.PumpDuringLoad, 'any') or xeContext.BuildingRefsParallel)
  else if xeTestSwitches.PumpBeforeGenerator then
    Result := tmrGenerator.Enabled and not GeneratorStarted
  else if xeTestSwitches.PumpGenerator then
    Result := GeneratorStarted and not GeneratorDone
  else if xeTestSwitches.PumpModal then
    Result := (ProcessMessagesLockCount < 1) and HandleAllocated and not IsWindowEnabled(Handle)
  else
    Result := ProcessMessagesLockCount > 0;
end;

procedure TxeTestFormHelper.TestPumpShortCutExecute(Sender: TObject);
begin
  TestPumpNote('the shortcut action ran ' + IfThen(TestPumpInside, 'inside the nested loop', 'outside any nested loop'));
end;

procedure TxeTestFormHelper.TestPumpNote(const aText: string; aDropRepeat: Boolean);
begin
  if aDropRepeat and (aText = TestHost.TestPumpLastNote) then
    Exit;
  TestHost.TestPumpLastNote := aText;
  TFile.AppendAllText(xeTestSwitches.PumpFile, aText + sLineBreak);
end;

procedure TxeTestFormHelper.TestPumpSetCtrl(aDown: Boolean);
var
  lState: TKeyboardState;
begin
  GetKeyboardState(lState);
  if aDown then
    lState[VK_CONTROL] := lState[VK_CONTROL] or $80
  else
    lState[VK_CONTROL] := lState[VK_CONTROL] and not $80;
  SetKeyboardState(lState);
  TestHost.TestPumpCtrlDown := aDown;
end;

procedure TxeTestFormHelper.TestPumpStart;
begin
  System.SysUtils.DeleteFile(xeTestSwitches.PumpFile);
  TestPumpNote('# xEdit pump probe: arrival "' + xeTestSwitches.Pump + '"');
  if SameText(xeTestSwitches.Pump, 'xback') then begin
    FrontView.TestRemember(Files[High(Files)].Header);
    TestPumpNote('back history: ' + Files[High(Files)].Header.Name);
  end;
  if SameText(xeTestSwitches.Pump, 'cancelshortcut') then begin
    TestHost.TestPumpShortCut := TAction.Create(Self);
    TestHost.TestPumpShortCut.ActionList := ActionList1;
    TestHost.TestPumpShortCut.ShortCut := ShortCut(VK_F12, [ssCtrl]);
    TestHost.TestPumpShortCut.OnExecute := TestPumpShortCutExecute;
  end;
  TestHost.TestPumpDelivered := False;
  TestHost.TestPumpEnded := False;
  TestHost.TestPumpStartTick := GetTickCount64;
  TestHost.TestPumpBrowseNode := nil;
  TestHost.TestPumpBrowseCount := 0;
  TestHost.TestPumpClosePosted := False;
  TestHost.TestPumpCloseEntered := False;
  TestHost.TestPumpWalkFile := 0;
  TestHost.TestPumpWalkIndex := 0;
  TestHost.TestPumpWalkReads := 0;
  TestHost.TestPumpWalkChars := 0;
  TestHost.TestPumpWalkFaults := 0;
  TestHost.TestPumpWalkFirstFault := '';
  TestHost.TestPumpSeen := '';
  TestHost.TestPumpModalBase := nil;
  TestHost.TestPumpFocus := 0;
  TestHost.TestPumpTimer := TTimer.Create(Self);
  TestHost.TestPumpTimer.Interval := 1;
  TestHost.TestPumpTimer.OnTimer := TestPumpTimerTimer;
end;

procedure TxeTestFormHelper.TestPumpEndSessionWait(const aMode: string);

  procedure Pump;
  begin
    TestPumpNote('pumping 1500 ms, as while other programs answer; generator started ' + BoolToStr(GeneratorStarted, True));
    var lUntil := GetTickCount64 + 1500;
    while GetTickCount64 < lUntil do begin
      Application.ProcessMessages;
      Sleep(10);
    end;
  end;

  function Query(aWnd: HWND; const aName: string): Boolean;
  begin
    Result := SendMessage(aWnd, WM_QUERYENDSESSION, 0, LPARAM(ENDSESSION_LOGOFF)) <> 0;
    TestPumpNote('WM_QUERYENDSESSION to the ' + aName + ' answered ' + BoolToStr(Result, True));
  end;

  procedure EndSession(aWnd: HWND; const aName: string; aEnding: Boolean);
  begin
    TestPumpNote('sending WM_ENDSESSION ' + BoolToStr(aEnding, True) + ' to the ' + aName + '; generator started ' +
      BoolToStr(GeneratorStarted, True) + ', files ' + IntToStr(Length(Files)));
    SendMessage(aWnd, WM_ENDSESSION, WPARAM(aEnding), LPARAM(ENDSESSION_LOGOFF));
  end;

begin
  if SameText(aMode, 'endsessionappfirst') then begin
    if not Query(Application.Handle, 'application window') then begin
      EndSession(Application.Handle, 'application window', False);
      Exit;
    end;
    Pump;
    var lForm := Query(Handle, 'form');
    EndSession(Handle, 'form', lForm);
    EndSession(Application.Handle, 'application window', lForm);
  end else begin
    if not Query(Handle, 'form') then begin
      EndSession(Handle, 'form', False);
      Exit;
    end;
    if SameText(aMode, 'endsessioncancelform') then begin
      Pump;
      EndSession(Handle, 'form', False);
    end else begin
      var lApplication := Query(Application.Handle, 'application window');
      Pump;
      var lEnding := SameText(aMode, 'endsessionwait') and lApplication;
      EndSession(Handle, 'form', lEnding);
      EndSession(Application.Handle, 'application window', lEnding);
    end;
  end;
  TestPumpNote('the session end messages are sent');
end;

procedure TxeTestFormHelper.TestPumpCloseDeferred;
begin
  PostMessage(Handle, WM_CLOSE, 0, 0);
  TestPumpNote('WM_CLOSE posted; pumping 1500 ms through DoProcessMessages, as a nested pump does');
  var lUntil := GetTickCount64 + 1500;
  while GetTickCount64 < lUntil do begin
    DoProcessMessages;
    Sleep(10);
  end;
  TestPumpNote('the nested pump ended; close deferred ' + BoolToStr(CloseDeferred, True) + ', generator started ' +
    BoolToStr(GeneratorStarted, True));
end;

procedure TxeTestFormHelper.TestPumpBrowseStep;
begin
  var lNode := TestHost.TestPumpBrowseNode;
  if Assigned(lNode) then
    lNode := FrontNav.vstNav.GetNext(lNode)
  else
    lNode := FrontNav.vstNav.GetFirst;
  while Assigned(lNode) do begin
    var lData := PNavNodeData(FrontNav.vstNav.GetNodeData(lNode));
    if Assigned(lData) and Supports(lData.Element, IwbMainRecord) then
      Break;
    lNode := FrontNav.vstNav.GetNext(lNode);
  end;
  TestHost.TestPumpBrowseNode := lNode;
  if not Assigned(lNode) then
    Exit;
  FrontNav.vstNav.ClearSelection;
  FrontNav.vstNav.FocusedNode := lNode;
  FrontNav.vstNav.Selected[lNode] := True;
  Inc(TestHost.TestPumpBrowseCount);
end;

procedure TxeTestFormHelper.TestPumpEdidWalkStep;
begin
  var lUntil := GetTickCount64 + 200;
  while (GetTickCount64 < lUntil) and (Length(Files) > 0) do begin
    if TestHost.TestPumpWalkFile > High(Files) then
      TestHost.TestPumpWalkFile := 0;
    var lFile := Files[TestHost.TestPumpWalkFile];
    if TestHost.TestPumpWalkIndex >= lFile.RecordCount then begin
      TestHost.TestPumpWalkIndex := 0;
      Inc(TestHost.TestPumpWalkFile);
      Continue;
    end;
    try
      var lRec := lFile.Records[TestHost.TestPumpWalkIndex];
      if Assigned(lRec) then
        Inc(TestHost.TestPumpWalkChars, Length(lRec.EditorID));
      Inc(TestHost.TestPumpWalkReads);
    except
      on E: Exception do begin
        Inc(TestHost.TestPumpWalkFaults);
        if TestHost.TestPumpWalkFirstFault = '' then
          TestHost.TestPumpWalkFirstFault := E.ClassName + ': ' + E.Message;
      end;
    end;
    Inc(TestHost.TestPumpWalkIndex);
  end;
end;

procedure TxeTestFormHelper.TestPumpInitWalkStep;
begin
  var lUntil := GetTickCount64 + 200;
  while (GetTickCount64 < lUntil) and (Length(Files) > 0) do begin
    var lTop := High(TestHost.TestPumpWalkStack);
    if lTop < 0 then begin
      if TestHost.TestPumpWalkFile > High(Files) then
        TestHost.TestPumpWalkFile := 0;
      TestHost.TestPumpWalkStack := [Files[TestHost.TestPumpWalkFile] as IwbContainer];
      TestHost.TestPumpWalkPos := [0];
      Inc(TestHost.TestPumpWalkFile);
      Continue;
    end;
    try
      var lContainer := TestHost.TestPumpWalkStack[lTop];
      if TestHost.TestPumpWalkPos[lTop] >= lContainer.ElementCount then begin
        lContainer := nil;
        SetLength(TestHost.TestPumpWalkStack, lTop);
        SetLength(TestHost.TestPumpWalkPos, lTop);
        Continue;
      end;
      var lElement := lContainer.Elements[TestHost.TestPumpWalkPos[lTop]];
      Inc(TestHost.TestPumpWalkPos[lTop]);
      var lRec: IwbMainRecord;
      var lGroup: IwbGroupRecord;
      if Supports(lElement, IwbMainRecord, lRec) then begin
        Inc(TestHost.TestPumpWalkChars, (lRec as IwbContainer).ElementCount);
        Inc(TestHost.TestPumpWalkReads);
      end else if Supports(lElement, IwbGroupRecord, lGroup) then begin
        TestHost.TestPumpWalkStack := TestHost.TestPumpWalkStack + [lGroup as IwbContainer];
        TestHost.TestPumpWalkPos := TestHost.TestPumpWalkPos + [0];
      end;
    except
      on E: Exception do begin
        Inc(TestHost.TestPumpWalkFaults);
        if TestHost.TestPumpWalkFirstFault = '' then
          TestHost.TestPumpWalkFirstFault := E.ClassName + ': ' + E.Message;
        TestHost.TestPumpWalkStack := nil;
        TestHost.TestPumpWalkPos := nil;
      end;
    end;
  end;
end;

function TxeTestFormHelper.TestPumpRefDigest: string;
var
  lHash    : THashSHA2;
  lMasters : Int64;
  lRefs    : Int64;
begin
  lMasters := 0;
  lRefs := 0;
  lHash := THashSHA2.Create;
  for var lFile in Files do
    for var lIndex := 0 to Pred(lFile.RecordCount) do begin
      var lRec := lFile.Records[lIndex];
      if not Assigned(lRec) or not lRec.MasterOrSelf.Equals(lRec) then
        Continue;
      Inc(lMasters);
      var lLine := IntToHex(lRec.LoadOrderFormID.ToCardinal, 8) + '@' + IntToStr(lFile.LoadOrder) + ':';
      for var lRefIndex := 0 to Pred(lRec.ReferencedByCount) do begin
        var lRef := lRec.ReferencedBy[lRefIndex];
        lLine := lLine + ' ' + IntToHex(lRef.LoadOrderFormID.ToCardinal, 8) + '@' + IntToStr(lRef._File.LoadOrder);
        Inc(lRefs);
      end;
      lHash.Update(TEncoding.UTF8.GetBytes(lLine + #10));
    end;
  Result := 'masters ' + IntToStr(lMasters) + ', references ' + IntToStr(lRefs) + ', referenced-by sha256 ' + lHash.HashAsString;
end;

procedure TxeTestFormHelper.TestPumpTimerTimer(Sender: TObject);
var
  lFocus : HWND;
  lCtrl  : TWinControl;
  lWhere : string;
begin
  if not TestHost.TestPumpDelivered then begin
    if not TestPumpInside then
      Exit;
    if xeTestSwitches.PumpDirect and (ProcessMessagesLockCount > 0) then
      Exit;
    if SameText(xeTestSwitches.PumpClient, 'enabled') and not pnlClient.Enabled then
      Exit;
    if SameText(xeTestSwitches.PumpClient, 'disabled') and pnlClient.Enabled then
      Exit;
    if (xeTestSwitches.PumpAction <> '') and not ContainsText(wbCurrentAction + '|' + Caption, xeTestSwitches.PumpAction) then
      Exit;
    TestHost.TestPumpDelivered := True;
    if xeTestSwitches.PumpModal then begin
      for var i := 0 to Pred(Screen.CustomFormCount) do
        if (Screen.CustomForms[i] <> Self) and Screen.CustomForms[i].Visible and (fsModal in Screen.CustomForms[i].FormState) then
          TestHost.TestPumpModalBase := Screen.CustomForms[i];
      var lBase: HWND := 0;
      repeat
        lBase := FindWindowEx(0, lBase, '#32770', nil);
        if (lBase <> 0) and IsWindowVisible(lBase) and (GetWindowThreadProcessId(lBase, nil) = MainThreadID) then
          TestHost.TestPumpLastDialog := lBase;
      until lBase = 0;
    end;
    if Assigned(FrontView.ActiveRecord) then
      TestHost.TestPumpSeen := FrontView.ActiveRecord.Name
    else
      TestHost.TestPumpSeen := '-';
    if SameText(xeTestSwitches.Pump, 'cancelctrlo') or SameText(xeTestSwitches.Pump, 'cancelshortcut') then
      if btnCancel.CanFocus then
        btnCancel.SetFocus;
    lFocus := GetFocus;
    TestHost.TestPumpFocus := lFocus;
    lCtrl := FindControl(lFocus);
    if Assigned(lCtrl) then
      lWhere := lCtrl.Name + ' (' + lCtrl.ClassName + ', enabled ' + BoolToStr(IsWindowEnabled(lFocus), True) + ')'
    else
      lWhere := '$' + IntToHex(lFocus, 8);
    var lModalName: string := '-';
    if Assigned(TestHost.TestPumpModalBase) then
      lModalName := TestHost.TestPumpModalBase.ClassName;
    var lDelivery := 'inside a nested pump';
    if xeTestSwitches.PumpBeforeGenerator then begin
      while GetTickCount64 < TestHost.TestPumpStartTick + UInt64(xeTestSwitches.PumpBeforeGeneratorHold) do
        Sleep(10);
      lDelivery := 'before the generator starts, ' + IntToStr(GetTickCount64 - TestHost.TestPumpStartTick) + ' ms after it was armed';
    end else if xeTestSwitches.PumpDuringLoad <> '' then
      lDelivery := 'while the loader runs'
    else if xeTestSwitches.PumpModal then
      lDelivery := 'inside a modal loop outside any pump';
    TestPumpNote('delivered ' + xeTestSwitches.Pump + ' ' + lDelivery +
      ' during: "' + wbCurrentAction + '", caption "' + Caption +
      '"; client panel enabled ' + BoolToStr(pnlClient.Enabled, True) + '; pump depth ' + IntToStr(NestedPumpDepth) +
      ', lock count ' + IntToStr(ProcessMessagesLockCount) + ', form enabled ' + BoolToStr(Enabled, True) +
      ', window enabled ' + BoolToStr(IsWindowEnabled(Handle), True) + ', modal ' + lModalName + '; focus ' + lWhere +
      '; the View tab shows ' + TestHost.TestPumpSeen +
      IfThen(xeTestSwitches.PumpDuringLoad <> '', '; loader done ' + BoolToStr(xeContext.LoaderDone, True) + ', building references ' +
        BoolToStr(xeContext.BuildingRefsParallel, True) + ', files in the nav tree ' + IntToStr(Length(Files)), ''));
    if SameText(xeTestSwitches.Pump, 'tab') then begin
      if lFocus = 0 then
        lFocus := Handle;
      PostMessage(lFocus, WM_KEYDOWN, VK_TAB, 0);
      PostMessage(lFocus, WM_KEYUP, VK_TAB, LPARAM($C0000000));
    end else if SameText(xeTestSwitches.Pump, 'cancelctrlo') or SameText(xeTestSwitches.Pump, 'cancelshortcut') then begin
      if lFocus = 0 then
        lFocus := Handle;
      TestPumpSetCtrl(True);
      if SameText(xeTestSwitches.Pump, 'cancelctrlo') then begin
        PostMessage(lFocus, WM_KEYDOWN, Ord('O'), 0);
        PostMessage(lFocus, WM_KEYUP, Ord('O'), LPARAM($C0000000));
      end else begin
        PostMessage(lFocus, WM_KEYDOWN, VK_F12, 0);
        PostMessage(lFocus, WM_KEYUP, VK_F12, LPARAM($C0000000));
      end;
    end else if SameText(xeTestSwitches.Pump, 'endsession') then
      TestPumpNote('WM_QUERYENDSESSION answered ' + IntToStr(SendMessage(Handle, WM_QUERYENDSESSION, 0, 0)) +
        '; close deferred ' + BoolToStr(CloseDeferred, True))
    else if SameText(xeTestSwitches.Pump, 'endsessionwait') or SameText(xeTestSwitches.Pump, 'endsessioncancel') or
            SameText(xeTestSwitches.Pump, 'endsessioncancelform') or SameText(xeTestSwitches.Pump, 'endsessionappfirst') then
      TestPumpEndSessionWait(xeTestSwitches.Pump)
    else if SameText(xeTestSwitches.Pump, 'closedeferred') then
      TestPumpCloseDeferred
    else if SameText(xeTestSwitches.Pump, 'hotkey') then begin
      if not Assigned(ScriptHotkeys) then
        ScriptHotkeys := TStringList.Create;
      ScriptHotkeys.AddObject(xeTestSwitches.PumpHotkey, TObject(ShortCut(VK_F12, [ssCtrl])));
      TestHost.TestPumpShortCut := TAction.Create(Self);
      TestHost.TestPumpShortCut.ActionList := ActionList1;
      TestHost.TestPumpShortCut.ShortCut := ShortCut(VK_F12, [ssCtrl]);
      TestHost.TestPumpShortCut.Tag := ScriptHotkeys.Count;
      TestHost.TestPumpShortCut.OnExecute := acScriptExecute;
      if lFocus = 0 then
        lFocus := Handle;
      TestPumpSetCtrl(True);
      PostMessage(lFocus, WM_KEYDOWN, VK_F12, 0);
      PostMessage(lFocus, WM_KEYUP, VK_F12, LPARAM($C0000000));
    end else if SameText(xeTestSwitches.Pump, 'edidsearch') then begin
      FrontNav.edEditorIDSearch.Text := xeTestSwitches.PumpSearch;
      PostMessage(FrontNav.edEditorIDSearch.Handle, WM_KEYDOWN, VK_RETURN, 0);
      PostMessage(FrontNav.edEditorIDSearch.Handle, WM_KEYUP, VK_RETURN, LPARAM($C0000000));
    end else if SameText(xeTestSwitches.Pump, 'close') then
      PostMessage(Handle, WM_CLOSE, 0, 0)
    else if SameText(xeTestSwitches.Pump, 'ctrlo') then begin
      if lFocus = 0 then
        lFocus := Handle;
      TestPumpSetCtrl(True);
      PostMessage(lFocus, WM_KEYDOWN, Ord('O'), 0);
      PostMessage(lFocus, WM_KEYUP, Ord('O'), LPARAM($C0000000));
    end else if SameText(xeTestSwitches.Pump, 'xback') then
      PostMessage(Handle, WM_XBUTTONUP, MakeWParam(0, 1), 0)
    else if SameText(xeTestSwitches.Pump, 'pendingset') then begin
      FrontView.PendingContainer := nil;
      FrontView.PendingMainRecords := [Files[High(Files)].Header];
      FrontView.tmrPendingSetActive.Enabled := False;
      FrontView.tmrPendingSetActive.Enabled := True;
    end;
    Exit;
  end;

  if TestHost.TestPumpEnded and (GetTickCount64 > TestHost.TestPumpEndTick) then begin
    TestHost.TestPumpTimer.Enabled := False;
    TestHost.TestPumpWalkStack := nil;
    TestHost.TestPumpWalkPos := nil;
    if xeTestSwitches.PumpDuringLoad <> '' then
      TestPumpNote('after loading: ' + TestPumpRefDigest);
    if not TestHost.TestPumpCloseEntered then
      TestPumpNote('observation ended');
    if xeTestSwitches.PumpDuringLoad <> '' then
      tmrShutdown.Enabled := True;
    Exit;
  end;

  if xeTestSwitches.PumpDuringLoad <> '' then
    lWhere := IfThen(TestPumpInside, 'while the loader runs', 'after the loader')
  else if xeTestSwitches.PumpBeforeGenerator then
    lWhere := IfThen(TestPumpInside, 'while the generator waits', 'after the generator wait')
  else if xeTestSwitches.PumpModal then
    lWhere := IfThen(TestPumpInside, 'inside the modal loop', 'outside any modal loop')
  else
    lWhere := IfThen(TestPumpInside, 'inside the nested pump', 'outside any nested pump');

  if TestHost.TestPumpFocus <> GetFocus then begin
    TestHost.TestPumpFocus := GetFocus;
    lCtrl := FindControl(TestHost.TestPumpFocus);
    if Assigned(lCtrl) then
      TestPumpNote('focus now ' + lCtrl.Name + ' (' + lCtrl.ClassName + ') ' + lWhere, True)
    else
      TestPumpNote('focus now $' + IntToHex(TestHost.TestPumpFocus, 8) + ' ' + lWhere, True);
  end;

  if TestPumpInside then
  for var i := 0 to Pred(Screen.CustomFormCount) do
    if (Screen.CustomForms[i] <> Self) and (Screen.CustomForms[i] <> TestHost.TestPumpModalBase) and Screen.CustomForms[i].Visible and
       (fsModal in Screen.CustomForms[i].FormState) and (Screen.CustomForms[i].ModalResult = mrNone) then begin
      if SameText(xeTestSwitches.PumpAnswer, 'yes') then
        Screen.CustomForms[i].ModalResult := mrYes
      else if SameText(xeTestSwitches.PumpAnswer, 'no') then
        Screen.CustomForms[i].ModalResult := mrNo
      else
        Screen.CustomForms[i].ModalResult := mrCancel;
      TestPumpNote('a dialog opened ' + lWhere + ': ' + Screen.CustomForms[i].ClassName + ' "' + Screen.CustomForms[i].Caption +
        '", answered ' + IfThen(xeTestSwitches.PumpAnswer = '', 'cancel', xeTestSwitches.PumpAnswer));
      if TestHost.TestPumpCtrlDown then
        TestPumpSetCtrl(False);
      Break;
    end;

  var lWnd: HWND := 0;
  if TestPumpInside then
  repeat
    lWnd := FindWindowEx(0, lWnd, '#32770', nil);
    if (lWnd <> 0) and IsWindowVisible(lWnd) and IsWindowEnabled(lWnd) and
       (GetWindowThreadProcessId(lWnd, nil) = MainThreadID) then begin
      if lWnd <> TestHost.TestPumpLastDialog then begin
        TestHost.TestPumpLastDialog := lWnd;
        var lCaption: array[0..255] of Char;
        GetWindowText(lWnd, lCaption, Length(lCaption));
        var lText := '';
        var lChild: HWND := 0;
        repeat
          lChild := FindWindowEx(lWnd, lChild, nil, nil);
          if lChild <> 0 then begin
            var lPart: array[0..1023] of Char;
            if GetWindowText(lChild, lPart, Length(lPart)) > 0 then
              lText := lText + ' [' + string(lPart) + ']';
          end;
        until lChild = 0;
        TestPumpNote('a task dialog opened ' + lWhere + ': "' + string(lCaption) + '"' + lText + ', answered ' +
          IfThen(SameText(xeTestSwitches.PumpAnswer, 'yes'), 'yes', 'no'));
        if SameText(xeTestSwitches.PumpAnswer, 'yes') then
          SendMessage(lWnd, WM_USER + 102, IDYES, 0)
        else
          SendMessage(lWnd, WM_USER + 102, IDNO, 0);
      end;
      Break;
    end;
  until lWnd = 0;

  var lBrowsing := (SameText(xeTestSwitches.Pump, 'browse') or SameText(xeTestSwitches.Pump, 'browseclose')) and TestPumpInside;
  if lBrowsing then begin
    if not SameText(xeTestSwitches.Pump, 'browseclose') or (TestHost.TestPumpBrowseCount < 20) then
      TestPumpBrowseStep
    else if Assigned(FrontView.ActiveRecord) and not TestHost.TestPumpClosePosted then begin
      TestHost.TestPumpClosePosted := True;
      TestPumpNote('closing the editor after browsing ' + IntToStr(TestHost.TestPumpBrowseCount) +
        ' records while the loader runs; the View tab shows ' + FrontView.ActiveRecord.Name);
      PostMessage(Handle, WM_CLOSE, 0, 0);
    end;
  end;
  if SameText(xeTestSwitches.Pump, 'edidwalk') and TestPumpInside then
    TestPumpEdidWalkStep;
  if SameText(xeTestSwitches.Pump, 'initwalk') and TestPumpInside then
    TestPumpInitWalkStep;

  var lShown: string := '-';
  if Assigned(FrontView.ActiveRecord) then
    lShown := FrontView.ActiveRecord.Name;
  if not lBrowsing and (lShown <> TestHost.TestPumpSeen) then begin
    TestHost.TestPumpSeen := lShown;
    var lInFile := '';
    if Assigned(FrontView.ActiveRecord) then
      lInFile := ' (in a file ' + BoolToStr(Assigned(FrontView.ActiveRecord._File), True) + ')';
    TestPumpNote('the View tab shows ' + TestHost.TestPumpSeen + lInFile + ' ' + lWhere +
      IfThen(TestPumpInside, ', during "' + wbCurrentAction + '"', ''));
  end;

  if not TestPumpInside and not TestHost.TestPumpEnded then begin
    TestHost.TestPumpEnded := True;
    TestHost.TestPumpEndTick := GetTickCount64 + 2000;
    if TestHost.TestPumpCtrlDown then
      TestPumpSetCtrl(False);
    if xeTestSwitches.PumpDuringLoad <> '' then
      TestPumpNote('the loader phase has ended (loader done ' + BoolToStr(xeContext.LoaderDone, True) + '); records browsed ' +
        IntToStr(TestHost.TestPumpBrowseCount) + '; records walked ' + IntToStr(TestHost.TestPumpWalkReads) + ' (' + IntToStr(TestHost.TestPumpWalkChars) +
        ' EditorID characters or elements), faults ' + IntToStr(TestHost.TestPumpWalkFaults) + IfThen(TestHost.TestPumpWalkFirstFault <> '', ', first ' +
        TestHost.TestPumpWalkFirstFault, '') + '; the View tab shows ' + lShown +
        '; close deferred ' + BoolToStr(CloseDeferred, True) + '; observing for 2 s')
    else if xeTestSwitches.PumpModal then
      TestPumpNote('the modal loop has ended; close deferred ' + BoolToStr(CloseDeferred, True) + '; observing for 2 s')
    else if xeTestSwitches.PumpBeforeGenerator then
      TestPumpNote('the generator no longer waits (started ' + BoolToStr(GeneratorStarted, True) + ', armed ' +
        BoolToStr(tmrGenerator.Enabled, True) + '); close deferred ' + BoolToStr(CloseDeferred, True) +
        '; observing for 2 s, dialogs no longer answered')
    else
      TestPumpNote('back in the outermost message loop; close deferred ' + BoolToStr(CloseDeferred, True) + '; observing for 2 s');
  end;
end;

procedure TxeTestFormHelper.TestWriteStateManifest(const aTarget: IwbFile);
var
  lLines : TStringList;
begin
  lLines := TStringList.Create;
  try
    WriteStateManifest(lLines, xeContext, FrontNav.ConflictView);
    AddRuntime(lLines, xeContext);
    lLines.Add('runtime.target=' + aTarget.FileName);
    lLines.Add('runtime.version=' + VersionString.ToString);
    lLines.Add('runtime.nexusurl=' + xeNexusModsUrl);
    lLines.Add('runtime.qac.quickclean=' + BoolToStr(xeQuickClean, True));
    lLines.Add('runtime.qac.autosave=' + BoolToStr(xeQuickCleanAutoSave, True));
    lLines.Add('runtime.navsort.infosort=' + BoolToStr(xeContext.Settings.SortINFO and mniNavHeaderINFObyPreviousINFO.Checked, True));
    lLines.SaveToFile(xeTestSwitches.StateManifest, TEncoding.UTF8);
  finally
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.TestWriteStateManifestEnd;
var
  lLines : TStringList;
begin
  if not FileExists(xeTestSwitches.StateManifest) then
    Exit;
  lLines := TStringList.Create;
  try
    lLines.LoadFromFile(xeTestSwitches.StateManifest, TEncoding.UTF8);
    AddRuntimeEnd(lLines, xeContext);
    lLines.SaveToFile(xeTestSwitches.StateManifest, TEncoding.UTF8);
  finally
    lLines.Free;
  end;
end;

procedure TxeTestFormHelper.TestWriteFileLists;

  function Describe(const aFile: IwbFile): string;
  var
    lStates : string;
  begin
    lStates := '';
    for var lState := Low(TwbFileState) to High(TwbFileState) do
      if lState in aFile.FileStates then begin
        if lStates <> '' then
          lStates := lStates + ',';
        lStates := lStates + GetEnumName(TypeInfo(TwbFileState), Ord(lState));
      end;
    Result := aFile.FileName + ' | lo ' + IntToStr(aFile.LoadOrder) + ' | esm ' + BoolToStr(aFile.IsESM, True) +
      ' | editable ' + BoolToStr(aFile.IsEditable, True) + ' | masters ' + IntToStr(aFile.MasterCount[True]) +
      ' | states [' + lStates + ']';
  end;

var
  lLines   : TStringList;
  lContext : TwbFiles;
  lSame    : Boolean;
begin
  lContext := xeContext.Files;
  lLines := TStringList.Create;
  try
    lLines.Add('toolmode=' + GetEnumName(TypeInfo(TwbToolMode), Ord(xeToolMode)));
    lLines.Add('editor.Count=' + IntToStr(Length(Files)));
    for var i := Low(Files) to High(Files) do
      lLines.Add('editor[' + IntToStr(i) + ']=' + Describe(Files[i]));
    lLines.Add('context.Count=' + IntToStr(Length(lContext)));
    for var i := Low(lContext) to High(lContext) do
      lLines.Add('context[' + IntToStr(i) + ']=' + Describe(lContext[i]));
    lSame := Length(Files) = Length(lContext);
    if lSame then
      for var i := Low(Files) to High(Files) do
        if not Files[i].Equals(lContext[i]) then begin
          lLines.Add('differs at ' + IntToStr(i));
          lSame := False;
        end;
    lLines.Add('same=' + BoolToStr(lSame, True));
    lLines.SaveToFile(xeTestSwitches.FileLists, TEncoding.UTF8);
  finally
    lLines.Free;
  end;
end;

var
  _TestLoaderHoldReleased: THandle;

procedure TxeTestFormHelper.TestLoaderHoldAfterDone;
begin
  if xeTestSwitches.LoaderHold then
    WaitForSingleObject(_TestLoaderHoldReleased, 30000);
end;

procedure TxeTestFormHelper.TestLoaderHoldRelease;
begin
  if xeTestSwitches.LoaderHold then
    SetEvent(_TestLoaderHoldReleased);
end;

initialization
  _TestLoaderHoldReleased := CreateEvent(nil, True, False, nil);
end.
