{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeTestFlow;

{$I xeDefines.inc}

interface

procedure TestFlowStart;

implementation

uses
  System.Classes,
  System.Hash,
  System.IOUtils,
  System.Rtti,
  System.StrUtils,
  System.SysUtils,
  System.Types,
  System.UITypes,

  Vcl.ActnList,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Imaging.pngimage,
  Vcl.Menus,
  Vcl.StdCtrls,
  Vcl.Themes,

  VirtualTrees,
  VirtualTrees.BaseTree,
  VirtualTrees.EditLink,
  VirtualTrees.Types,
  VirtualEditTree,

  SynMemo,

  Winapi.Messages,
  Winapi.PsAPI,
  Winapi.Windows,

  wbInterface,
  wbModOrganizer,
  wbRecordFilter,

  xeFileSelectForm,
  xeFilesFrame,
  xeInit,
  xeLocalizePluginForm,
  xeNavFrame,
  xeMainForm,
  xeModuleSelectForm,
  xeTestControlPoints,
  xeTestHost,
  xeViewElementsForm,
  xeViewFrame;

type
  TxeTestFlow = class(TComponent)
  private
    flPlan     : TArray<TArray<string>>;
    flNext     : Integer;
    flQuiet    : Integer;
    flReport   : Boolean;
    flRunning  : Boolean;
    flGeneration : Cardinal;
    flBegan    : UInt64;
    flBefore   : UInt64;
    flKeys     : TArray<Byte>;
    flAnswer   : TModalResult;
    flPick     : string;
    flInput    : string;
    flAnswered : TCustomForm;
    flRaised   : Integer;
    flCompare  : string;
    flStop     : Boolean;
    flPickEach : Boolean;
    flInputs   : TArray<string>;
    flTick     : TArray<string>;
    flPairs    : TArray<string>;
    flStep     : TTimer;
    flDialogs  : TTimer;
    procedure StepTimer(Sender: TObject);
    procedure DialogTimer(Sender: TObject);
    procedure Raised(Sender: TObject; E: Exception);
    procedure CompareTexts(aForm: TfrmViewElements);
    procedure KeysDown(const aKeys: TArray<Byte>);
    procedure Add(const aFields: array of string);
  end;

  TxeTestFlowHelper = class helper (TxeTestFormHelper) for TfrmMain
  private
    procedure FlowBegin;
    procedure FlowEnd(aResult: Integer);
    function FlowRecord(const aName: string): IwbMainRecord;
    function FlowViewNode(const aPath: string): PVirtualNode;
    function FlowViewPath(aNode: PVirtualNode): string;
    function FlowNavText(aNode: PVirtualNode): string;
    function FlowNavNode(const aPath: TArray<string>): PVirtualNode;
    function FlowViewColumn(const aText: string): Integer;
    function FlowQuiet: Boolean;
    procedure FlowSelect(const aNodes: TArray<PVirtualNode>);
    procedure FlowHot(aNode: PVirtualNode; aColumn: TColumnIndex; aHot: Boolean);
    procedure FlowHeaderMenu(aColumn: Integer);
    procedure FlowStep(aFlow: TxeTestFlow; const aStep: TArray<string>);
    procedure FlowReport(aFlow: TxeTestFlow);
    procedure FlowRows(aFlow: TxeTestFlow);
    procedure FlowNavRows(aFlow: TxeTestFlow; aParent: PVirtualNode; aLevel, aLevels: Integer);
    procedure FlowNavStates(aFlow: TxeTestFlow);
    procedure FlowNavMarks(aFlow: TxeTestFlow);
    function FlowFiles: TxeFilesFrame;
    procedure FlowMods(const aFolder: string);
    function FlowFilesNode(const aPath: TArray<string>): PVirtualNode;
    procedure FlowFilesRows(aFlow: TxeTestFlow; aParent: PVirtualNode; aLevel, aLevels: Integer);
    procedure FlowPicture(aFlow: TxeTestFlow; const aName: string);
  end;

  TxeFlowOpen = class(TOpenDialog)
  public
    foFlow : TxeTestFlow;
    function Execute(aParent: HWND): Boolean; override;
  end;

const
  cQuietTicks = 3;
  cMostRaised = 20;

procedure TestFlowStart;
begin
  var lFlow := TxeTestFlow.Create(frmMain);
  System.SysUtils.DeleteFile(xeTestSwitches.FlowFile);
  lFlow.Add(['# xEdit flow probe']);
  lFlow.Add(['# ' + xeApplicationTitle]);
  lFlow.Add(['# edits ' + BoolToStr(xeContext.Settings.EditAllowed, True) + ', saves ' + BoolToStr(not xeContext.Settings.DontSave, True)]);
  frmMain.FlowBegin;
  xeContext.Settings.DontSave := True;
  for var lLine in TFile.ReadAllLines(xeTestSwitches.FlowPlan, TEncoding.UTF8) do
    if (Trim(lLine) <> '') and not lLine.StartsWith('#') then
      lFlow.flPlan := lFlow.flPlan + [lLine.Split([#9])];
  lFlow.flAnswer := mrYes;
  Application.OnException := lFlow.Raised;
  lFlow.flStep := TTimer.Create(lFlow);
  lFlow.flStep.Interval := 60;
  lFlow.flStep.OnTimer := lFlow.StepTimer;
  lFlow.flDialogs := TTimer.Create(lFlow);
  lFlow.flDialogs.Interval := 80;
  lFlow.flDialogs.OnTimer := lFlow.DialogTimer;
end;

{ TxeTestFlow }

procedure TxeTestFlow.Add(const aFields: array of string);
begin
  TFile.AppendAllText(xeTestSwitches.FlowFile, string.Join(#9, aFields) + sLineBreak, TEncoding.UTF8);
end;

procedure TxeTestFlow.KeysDown(const aKeys: TArray<Byte>);
var
  lState: TKeyboardState;
begin
  GetKeyboardState(lState);
  for var lKey in flKeys do
    lState[lKey] := lState[lKey] and not $80;
  for var lKey in aKeys do
    lState[lKey] := lState[lKey] or $80;
  SetKeyboardState(lState);
  flKeys := aKeys;
end;

procedure TxeTestFlow.StepTimer(Sender: TObject);
begin
  if flRunning then
    Exit;
  if not frmMain.FlowQuiet then begin
    flQuiet := 0;
    Exit;
  end;
  Inc(flQuiet);
  if flQuiet < cQuietTicks then
    Exit;
  flQuiet := 0;
  flRunning := True;
  try
    try
      if flReport then begin
        flReport := False;
        KeysDown(nil);
        frmMain.FlowReport(Self);
      end;
      if flNext > High(flPlan) then begin
        flStep.Enabled := False;
        Add(['# end']);
        frmMain.FlowEnd(0);
        Exit;
      end;
      var lStep := flPlan[flNext];
      if lStep[0] = '+' then
        lStep := Copy(lStep, 1);
      Inc(flNext);
      flBefore := flBegan;
      flBegan := GetTickCount64;
      Add(['step', IntToStr(flNext), string.Join(' ', lStep)]);
      flReport := True;
      frmMain.FlowStep(Self, lStep);
      while (flNext <= High(flPlan)) and (flPlan[flNext][0] = '+') do begin
        lStep := Copy(flPlan[flNext], 1);
        Inc(flNext);
        Add(['with', string.Join(' ', lStep)]);
        frmMain.FlowStep(Self, lStep);
      end;
    except
      on E: Exception do begin
        Add(['# FAILED', IntToStr(flNext), E.ClassName, E.Message]);
        KeysDown(nil);
        Inc(flRaised);
        if flRaised >= cMostRaised then begin
          flStep.Enabled := False;
          frmMain.FlowEnd(2);
        end;
      end;
    end;
  finally
    flRunning := False;
  end;
end;

procedure TxeTestFlow.Raised(Sender: TObject; E: Exception);
begin
  Inc(flRaised);
  if flRaised > cMostRaised then
    Exit;
  Add(['# RAISED', IntToStr(flNext), E.ClassName, E.Message]);
  if flRaised < cMostRaised then
    Exit;
  flStep.Enabled := False;
  Add(['# FAILED', IntToStr(flNext), 'too many exceptions']);
  frmMain.FlowEnd(2);
end;

procedure TxeTestFlow.CompareTexts(aForm: TfrmViewElements);
begin
  aForm.CompareCmdLine := GetEnvironmentVariable('SystemRoot') + '\System32\fc.exe %1 %2';
  if flCompare <> 'leave' then begin
    var lTool := TPath.GetTempPath + 'xEditFlow.cmd';
    TFile.WriteAllText(TPath.GetTempPath + 'xEditFlow.new', 'changed by the tool');
    TFile.WriteAllLines(lTool, ['@echo off', 'dir /b "%~dp1" >"%~dp0xEditFlow.txt"', 'copy /y "%~dp0xEditFlow.new" %2 >nul']);
    aForm.CompareCmdLine := 'cmd.exe /c ' + lTool + ' %1 %2';
    if flCompare = 'delete' then begin
      ForceDirectories(TPath.GetTempPath + 'x Edit');
      TFile.Copy(GetEnvironmentVariable('SystemRoot') + '\System32\cmd.exe', TPath.GetTempPath + 'x Edit\tool.exe', True);
      TFile.AppendAllText(lTool, 'del %1' + sLineBreak + 'copy %2 "%~dp2left.bak" >nul' + sLineBreak);
      aForm.CompareCmdLine := TPath.GetTempPath + 'x Edit\tool.exe /c ' + lTool + ' "%1" "%2"';
    end;
  end;
  aForm.LiteCompareButton.Click;
  if flCompare <> 'leave' then
    Add(['files', TFile.ReadAllText(TPath.GetTempPath + 'xEditFlow.txt').Trim.Replace(#13#10, ' / ')]);
  var lLeft := 0;
  if TDirectory.Exists(xeContext.Settings.TempPath) then
    lLeft := Length(TDirectory.GetDirectories(xeContext.Settings.TempPath));
  Add(['left behind', IntToStr(lLeft)]);
  for var i := 0 to Pred(aForm.pcView.PageCount) do
    Add(['text', aForm.pcView.Pages[i].Caption, TSynMemo(aForm.pcView.Pages[i].Controls[0]).Text.Replace(#13#10, ' / ')]);
end;

procedure TxeTestFlow.DialogTimer(Sender: TObject);
begin
  if flStop and frmMain.pnlCancel.Visible and (Length(wbCurrentProgress) > Length('[Pass 1] Processed Records: 1000')) then begin
    flStop := False;
    wbForceTerminate := True;
  end;
  for var i := 0 to Pred(Screen.CustomFormCount) do begin
    var lForm := Screen.CustomForms[i];
    if (lForm = frmMain) or (lForm = flAnswered) or not lForm.Visible or not (fsModal in lForm.FormState) or (lForm.ModalResult <> mrNone) then
      Continue;
    flAnswered := lForm;
    Add(['modal', lForm.ClassName, lForm.Caption]);
    if (flCompare <> '') and (lForm is TfrmViewElements) then
      CompareTexts(TfrmViewElements(lForm));
    if (flPick <> '') and (lForm is TfrmModuleSelect) then begin
      for var lInfo in TfrmModuleSelect(lForm).AllModules do
        if MatchText(lInfo.miName, flPick.Split([';'])) then
          Include(lInfo.miFlags, TfrmModuleSelect(lForm).SelectFlag);
      if not flPickEach then
        flPick := '';
      lForm.ModalResult := mrOk;
    end else if (Length(flTick) > 0) and (lForm is TfrmFileSelect) then begin
      var lList := TfrmFileSelect(lForm).CheckListBox1;
      for var j := 0 to Pred(lList.Count) do begin
        lList.Checked[j] := False;
        lList.Selected[j] := False;
      end;
      for var lName in flTick do
        for var j := 0 to Pred(lList.Count) do
          if lList.Items[j].Contains(lName) then begin
            lList.Checked[j] := True;
            for var k := 0 to Pred(lList.Count) do
              lList.Selected[k] := k = j;
          end;
      flTick := nil;
      lForm.ModalResult := mrOk;
    end else if (Length(flPairs) > 0) and (lForm is TfrmLocalizePlugin) then begin
      var lOffered := TfrmLocalizePlugin(lForm);
      lOffered.cbTranslation.Checked := True;
      for var j := 0 to Pred(lOffered.clbFrom.Count) do begin
        lOffered.clbFrom.Checked[j] := MatchText(lOffered.clbFrom.Items[j], flPairs[0].Split([';']));
        lOffered.clbTo.Checked[j] := MatchText(lOffered.clbTo.Items[j], flPairs[1].Split([';']));
      end;
      Add(['offered', lOffered.clbFrom.Items.CommaText]);
      flPairs := nil;
      lForm.ModalResult := mrOk;
    end else if (Length(flInputs) > 0) and lForm.ClassNameIs('TInputQueryForm') then begin
      for var j := 0 to Pred(lForm.ControlCount) do
        if lForm.Controls[j] is TCustomEdit then
          TCustomEdit(lForm.Controls[j]).Text := flInputs[0];
      Delete(flInputs, 0, 1);
      lForm.ModalResult := mrOk;
    end else if (flInput <> '') and (lForm is TfrmViewElements) then begin
      var lMemo := TfrmViewElements(lForm).pcView.ActivePage.Controls[0] as TSynMemo;
      lMemo.Text := flInput;
      lMemo.Modified := True;
      flInput := '';
      lForm.ModalResult := mrOk;
    end else if (flInput <> '') and lForm.ClassNameIs('TInputQueryForm') then begin
      for var j := 0 to Pred(lForm.ControlCount) do
        if lForm.Controls[j] is TCustomEdit then
          TCustomEdit(lForm.Controls[j]).Text := flInput;
      flInput := '';
      lForm.ModalResult := mrOk;
    end else
      lForm.ModalResult := flAnswer;
    Exit;
  end;
  flAnswered := nil;
end;

{ TxeFlowOpen }

function TxeFlowOpen.Execute(aParent: HWND): Boolean;
begin
  foFlow.Add(['file asked', Title]);
  Result := False;
end;

{ TxeTestFlowHelper }

procedure TxeTestFlowHelper.FlowBegin;
begin
  EditWarnOk := True;
  CheckResult := 2;
end;

procedure TxeTestFlowHelper.FlowEnd(aResult: Integer);
begin
  CheckResult := aResult;
  tmrShutdown.Enabled := True;
end;

function TxeTestFlowHelper.FlowQuiet: Boolean;
begin
  Result := not InNestedLoop and Enabled and pnlClient.Enabled and not tmrReferencedByFilterApply.Enabled and (LoadersRunning = 0);
  for var lView in AllViews do
    if lView.tmrPendingSetActive.Enabled or lView.tmrUpdateColumnWidths.Enabled or lView.tmrViewFilterApply.Enabled then
      Result := False;
end;

function TxeTestFlowHelper.FlowRecord(const aName: string): IwbMainRecord;
begin
  var lParts := aName.Split(['@']);
  for var lFile in Files do
    if (Length(lParts) < 2) or SameText(lFile.FileName, lParts[1]) then
      for var i := 0 to Pred(lFile.RecordCount) do
        if SameText(lFile.Records[i].EditorID, lParts[0]) or SameText(lFile.Records[i].LoadOrderFormID.ToString, lParts[0]) then
          Exit(lFile.Records[i]);
  raise Exception.Create('no record ' + aName);
end;

function TxeTestFlowHelper.FlowViewPath(aNode: PVirtualNode): string;
begin
  Result := '';
  while Assigned(aNode) and (aNode <> FrontView.vstView.RootNode) do begin
    Result := '\' + FrontView.vstView.Text[aNode, 0, False] + Result;
    aNode := aNode.Parent;
  end;
end;

function TxeTestFlowHelper.FlowViewNode(const aPath: string): PVirtualNode;
begin
  for var lNode in FrontView.vstView.Nodes(False) do
    if FlowViewPath(lNode).StartsWith(aPath, True) then
      Exit(lNode);
  raise Exception.Create('no View row ' + aPath);
end;

function TxeTestFlowHelper.FlowNavText(aNode: PVirtualNode): string;
begin
  if not Assigned(aNode) then
    Exit('-');
  Result := FrontNav.vstNav.Text[aNode, 0, False];
  var lData: PNavNodeData := FrontNav.vstNav.GetNodeData(aNode);
  if Assigned(lData) and Assigned(lData.Element) then begin
    Result := lData.Element.Name;
    if Assigned(lData.Element._File) then
      Result := Result + ' @ ' + lData.Element._File.FileName;
  end;
end;

function TxeTestFlowHelper.FlowNavNode(const aPath: TArray<string>): PVirtualNode;
begin
  Result := nil;
  for var lName in aPath do begin
    var lNode := FrontNav.vstNav.GetFirstChild(Result);
    while Assigned(lNode) and not FlowNavText(lNode).Contains(lName) do
      lNode := FrontNav.vstNav.GetNextSibling(lNode);
    if not Assigned(lNode) then
      raise Exception.Create('no node ' + lName + ' in the navigation tree');
    Result := lNode;
  end;
end;

function TxeTestFlowHelper.FlowViewColumn(const aText: string): Integer;
begin
  for var i := 1 to Pred(FrontView.vstView.Header.Columns.Count) do
    if FrontView.vstView.Header.Columns[i].Text.Contains(aText) then
      Exit(i);
  raise Exception.Create('no View column ' + aText);
end;

procedure TxeTestFlowHelper.FlowSelect(const aNodes: TArray<PVirtualNode>);
begin
  FrontNav.vstNav.ClearSelection;
  for var lNode in aNodes do begin
    if not Assigned(lNode) then
      raise Exception.Create('no node in the navigation tree');
    FrontNav.vstNav.FullyVisible[lNode] := True;
    FrontNav.vstNav.FocusedNode := lNode;
    FrontNav.vstNav.Selected[lNode] := True;
  end;
end;

procedure TxeTestFlowHelper.FlowHot(aNode: PVirtualNode; aColumn: TColumnIndex; aHot: Boolean);
var
  lRtti : TRttiContext;
begin
  var lType := lRtti.GetType(TBaseVirtualTree);
  lType.GetField('FCurrentHotNode').SetValue(FrontView.vstView, TValue.From<PVirtualNode>(aNode));
  lType.GetField('FCurrentHotColumn').SetValue(FrontView.vstView, TValue.From<TColumnIndex>(aColumn));
  lType.GetField('FCurrentHotTrack').SetValue(FrontView.vstView, aHot);
end;

procedure TxeTestFlowHelper.FlowHeaderMenu(aColumn: Integer);
begin
  var lRtti := TRttiContext.Create;
  lRtti.GetType(FrontView.vstView.Header.Columns.ClassType).GetField('FPopupIndex').SetValue(FrontView.vstView.Header.Columns, aColumn);
  MenuView := FrontView;
  pmuViewHeaderPopup(nil);
end;

procedure TxeTestFlowHelper.FlowStep(aFlow: TxeTestFlow; const aStep: TArray<string>);

  procedure ClickItem(aItem: TMenuItem);
  begin
    aFlow.Add(['item', aItem.Name, 'visible=' + BoolToStr(aItem.Visible, True), 'enabled=' + BoolToStr(aItem.Enabled, True)]);
    if aItem.Visible and aItem.Enabled then
      aItem.Click;
  end;

  procedure ShowPage(aPage: TTabSheet);
  begin
    pgMain.ActivePage := aPage;
    pgMainChange(pgMain);
  end;

  procedure FocusCell(const aPath: string; aColumn: Integer);
  begin
    var lNode := FlowViewNode(aPath);
    FrontView.vstView.FullyVisible[lNode] := True;
    FrontView.vstView.ScrollIntoView(lNode, False);
    FrontView.vstViewFocusedNode := lNode;
    FrontView.vstView.FocusedColumn := aColumn;
    FrontView.vstView.ClearSelection;
    FrontView.vstView.Selected[lNode] := True;
  end;

var
  lNodes  : TArray<PVirtualNode>;
  lKeys   : TArray<Byte>;
  lMemory : TProcessMemoryCounters;
begin
  var lVerb := aStep[0].ToLower;
  if lVerb = 'delay' then
    ViewOptions.ShowDelay := StrToInt(aStep[1])
  else if lVerb = 'answer' then
    aFlow.flAnswer := IfThen(SameText(aStep[1], 'ok'), IntToStr(mrOk), IfThen(SameText(aStep[1], 'yes'), IntToStr(mrYes), IntToStr(mrNo))).ToInteger
  else if lVerb = 'select' then begin
    for var i := 1 to High(aStep) do
      lNodes := lNodes + [FrontNav.FindNodeForElement(FlowRecord(aStep[i]))];
    FlowSelect(lNodes);
  end else if lVerb = 'burst' then begin
    for var i := 1 to High(aStep) do
      FlowSelect([FrontNav.FindNodeForElement(FlowRecord(aStep[i]))]);
  end else if lVerb = 'selectfile' then begin
    for var lFile in Files do
      if SameText(lFile.FileName, aStep[1]) then
        FlowSelect([FrontNav.FindNodeForElement(lFile)]);
  end else if lVerb = 'selectgroup' then begin
    for var lFile in Files do
      if SameText(lFile.FileName, aStep[1]) then
        FlowSelect([FrontNav.FindNodeForElement(lFile.GroupBySignature[StrToSignature(aStep[2])])]);
  end else if lVerb = 'selectpath' then
    FlowSelect([FlowNavNode(Copy(aStep, 1))])
  else if lVerb = 'jump' then
    JumpTo(FlowRecord(aStep[1]), False)
  else if lVerb = 'back' then
    acBack.Execute
  else if lVerb = 'forward' then
    acForward.Execute
  else if lVerb = 'page' then begin
    var lFound := False;
    for var i := 0 to Pred(pgMain.PageCount) do
      if pgMain.Pages[i].TabVisible and StartsText(aStep[1], pgMain.Pages[i].Caption) then begin
        ShowPage(pgMain.Pages[i]);
        lFound := True;
        Break;
      end;
    aFlow.Add(['page', aStep[1], IfThen(lFound, 'shown', 'no such tab')]);
  end else if lVerb = 'pin' then begin
    if FrontView.bnPinned.Enabled then begin
      FrontView.bnPinned.Down := SameText(aStep[1], 'on');
      FrontView.bnPinnedClick(FrontView.bnPinned);
    end;
  end else if lVerb = 'compare' then begin
    pmuNavPopup(nil);
    ClickItem(mniNavCompareSelected);
  end else if lVerb = 'newtab' then begin
    pmuNavPopup(nil);
    ClickItem(mniNavOpenInNewView);
  end else if lVerb = 'files' then begin
    pmuMainPopup(nil);
    ClickItem(mniMainGameFiles);
  end else if lVerb = 'mods' then
    FlowMods(aStep[1])
  else if lVerb = 'shortcut' then begin
    FrontView.vstView.Perform(CN_KEYDOWN, Byte(TextToShortCut(aStep[1])), 0);
  end else if lVerb = 'saidfrom' then begin
    var lLast := Pred(mmoMessages.Lines.Count);
    while (lLast > 0) and not mmoMessages.Lines[lLast].Contains(aStep[1]) do
      Dec(lLast);
    for var i := lLast to Pred(mmoMessages.Lines.Count) do
      aFlow.Add(['  said', Copy(mmoMessages.Lines[i], Succ(Pos('] ', mmoMessages.Lines[i])))]);
  end else if lVerb = 'navkey' then begin
    FrontTree.Tree.SetFocus;
    if High(aStep) > 1 then
      aFlow.KeysDown([VK_SHIFT]);
    FrontTree.Tree.Perform(WM_KEYDOWN, Byte(TextToShortCut(aStep[1])), 0);
    aFlow.KeysDown(nil);
  end else if lVerb = 'viewkey' then begin
    if MatchText('shift', aStep) then
      aFlow.KeysDown([VK_SHIFT])
    else if High(aStep) > 1 then
      aFlow.KeysDown([VK_CONTROL]);
    FrontView.vstView.Perform(WM_KEYDOWN, Byte(TextToShortCut(aStep[1])), 0);
    aFlow.KeysDown(nil);
  end else if lVerb = 'filepath' then begin
    FlowFiles.edFilePath.Text := aStep[1].Replace('<data>', xeContext.Settings.DataPath);
    var lReturn: Word := VK_RETURN;
    FlowFiles.edFilePathKeyDown(FlowFiles.edFilePath, lReturn, []);
    aFlow.Add(['file path', IntToHex(Integer(FlowFiles.edFilePath.Color), 8)]);
  end else if lVerb = 'refresh' then
    ClickItem(mniFilesRefresh)
  else if lVerb = 'putfile' then begin
    var lName := xeContext.Settings.DataPath + aStep[1];
    ForceDirectories(ExtractFilePath(lName));
    TFile.WriteAllText(lName, aStep[2]);
    TFile.SetLastWriteTime(lName, EncodeDate(2026, 1, 2));
  end else if lVerb = 'dropfile' then
    TFile.Delete(xeContext.Settings.DataPath + aStep[1])
  else if lVerb = 'compareedit' then begin
    var lBeside := ExtractFilePath(Application.ExeName) + aStep[3];
    TFile.WriteAllText(lBeside, 'the user''s own');
    FocusCell(aStep[1], StrToInt(aStep[2]));
    var lAnswer := aFlow.flAnswer;
    aFlow.flAnswer := mrOk;
    aFlow.flCompare := IfThen(High(aStep) > 3, aStep[High(aStep)], 'leave');
    try
      FrontView.vstViewDblClick(FrontView.vstView);
    finally
      aFlow.flCompare := '';
      aFlow.flAnswer := lAnswer;
    end;
    aFlow.Add(['beside the program', BoolToStr(TFile.Exists(lBeside), True)]);
    System.SysUtils.DeleteFile(lBeside);
  end else if lVerb = 'file' then begin
    var lNode := FlowFilesNode(Copy(aStep, 1));
    FlowFiles.vstFiles.FullyVisible[lNode] := True;
    FlowFiles.vstFiles.FocusedNode := lNode;
    FlowFiles.vstFiles.ClearSelection;
    FlowFiles.vstFiles.Selected[lNode] := True;
  end else if lVerb = 'filesrows' then
    FlowFilesRows(aFlow, nil, 0, StrToInt(aStep[1]))
  else if lVerb = 'message' then begin
    AddMessage('[' + aStep[1] + ']');
    mmoMessages.SelStart := mmoMessages.Text.LastIndexOf('[' + aStep[1] + ']');
    mmoMessages.SelLength := Length(aStep[1]) + 2;
    aFlow.KeysDown([VK_CONTROL]);
    mmoMessagesDblClick(mmoMessages);
    aFlow.KeysDown(nil);
  end else if lVerb = 'hotkey' then begin
    var lScript := TPath.Combine(TPath.GetTempPath, 'xEditFlow.pas');
    TFile.WriteAllText(lScript, 'unit u; function Process(e: IInterface): integer; begin AddMessage(''met '' + Name(e)); end; end.');
    if not Assigned(ScriptHotkeys) then
      ScriptHotkeys := TStringList.Create;
    ScriptHotkeys.Add(lScript);
    var lAction := TAction.Create(aFlow);
    lAction.Tag := ScriptHotkeys.Count;
    mmoMessages.Clear;
    acScriptExecute(lAction);
    var lUntil := GetTickCount64 + 1500;
    repeat
      Application.ProcessMessages;
      Sleep(20);
    until GetTickCount64 > lUntil;
    var lMet := 0;
    for var i := 0 to Pred(mmoMessages.Lines.Count) do
      if mmoMessages.Lines[i].Contains('met ') then
        Inc(lMet);
    aFlow.Add(['hotkey', 'records met ' + IntToStr(lMet)]);
  end else if lVerb = 'options' then begin
    var lAnswer := aFlow.flAnswer;
    aFlow.flAnswer := mrOk;
    try
      mniNavOptionsClick(nil);
    finally
      aFlow.flAnswer := lAnswer;
    end;
    aFlow.Add(['options', 'path ' + IntToHex(ColorToRGB(lblPath.Color), 6) + ' ' + IntToHex(ColorToRGB(lblPath.Font.Color), 6), 'tree ' + IntToHex(ColorToRGB(FrontTree.Tree.Color), 6)]);
  end else if lVerb = 'columns' then begin
    var lRecords: TDynMainRecords := nil;
    for var i := 1 to High(aStep) do
      lRecords := lRecords + [FlowRecord(aStep[i])];
    FrontView.DoSetActiveRecord(lRecords);
  end else if lVerb = 'header' then begin
    FrontView.vstViewHeaderMouseMove(FrontView.vstView.Header, [], FrontView.vstView.Header.Columns[StrToInt(aStep[1])].GetRect.CenterPoint.X, 4);
    aFlow.Add(['header menu', BoolToStr(Assigned(FrontView.vstView.Header.PopupMenu), True)]);
  end else if lVerb = 'dragallowed' then begin
    var lAllowed := True;
    FrontView.vstViewDragAllowed(FrontView.vstView, FrontView.vstViewFocusedNode, FrontView.vstView.FocusedColumn, lAllowed);
    aFlow.Add(['drag allowed', BoolToStr(lAllowed, True)]);
  end else if lVerb = 'tab' then
    ShowPage(PageOf(FrontTree.Views[Pred(StrToInt(aStep[1]))]))
  else if lVerb = 'closetab' then begin
    var lPage := PageOf(FrontTree.Views[Pred(StrToInt(aStep[1]))]);
    var lTab := pgMain.TabRect(lPage.TabIndex);
    aFlow.Add(['tab at', BoolToStr(pgMain.IndexOfTabAt(lTab.CenterPoint.X, lTab.CenterPoint.Y) = lPage.TabIndex, True)]);
    pgMainMouseUp(pgMain, mbMiddle, [], lTab.CenterPoint.X, lTab.CenterPoint.Y);
  end else if lVerb = 'tree' then begin
    tcNavs.TabIndex := Pred(StrToInt(aStep[1]));
    tcNavsChange(tcNavs);
  end else if lVerb = 'closetree' then begin
    var lTab := tcNavs.TabRect(Pred(StrToInt(aStep[1])));
    tcNavsMouseUp(tcNavs, mbMiddle, [], lTab.CenterPoint.X, lTab.CenterPoint.Y);
  end else if lVerb = 'remove' then begin
    pmuNavPopup(nil);
    ClickItem(mniNavRemove);
  end else if (lVerb = 'nextchanged') or (lVerb = 'previouschanged') then begin
    pmuNavPopup(nil);
    ClickItem(FindComponent('mniNav' + lVerb.Replace('changed', 'Changed')) as TMenuItem);
  end else if lVerb = 'headerremove' then begin
    FlowHeaderMenu(FlowViewColumn(aStep[1]));
    ClickItem(mniViewHeaderRemove);
  end else if lVerb = 'headerhide' then begin
    FlowHeaderMenu(FlowViewColumn(aStep[1]));
    ClickItem(mniViewHeaderHidden);
  end else if lVerb = 'headerhideplugin' then begin
    FlowHeaderMenu(FlowViewColumn(aStep[1]));
    ClickItem(mniViewHeaderHidePlugin);
  end else if lVerb = 'headerunhideplugin' then begin
    FlowHeaderMenu(1);
    for var i := 0 to Pred(mniViewHeaderUnhidePlugin.Count) do begin
      aFlow.Add(['hidden', mniViewHeaderUnhidePlugin[i].Caption]);
      if mniViewHeaderUnhidePlugin[i].Caption = aStep[1] then begin
        mniViewHeaderUnhidePlugin[i].Click;
        Break;
      end;
    end;
  end else if lVerb = 'headerunhide' then begin
    FlowHeaderMenu(IfThen(Length(aStep) > 1, aStep[High(aStep)], '1').ToInteger);
    ClickItem(mniViewHeaderUnhideAll);
  end else if lVerb = 'headerjump' then begin
    FlowHeaderMenu(FlowViewColumn(aStep[1]));
    ClickItem(mniViewHeaderJumpTo);
  end else if (lVerb = 'refbyopen') or (lVerb = 'refbyremove') or (lVerb = 'refbycompare') or (lVerb = 'refbynewtab') or (lVerb = 'refbyselect') then begin
    vstReferencedBy.ClearSelection;
    for var i := 1 to High(aStep) do
      for var lNode in vstReferencedBy.Nodes(False) do
        if vstReferencedBy.Text[lNode, 0, False].Contains(aStep[i]) then begin
          vstReferencedBy.FocusedNode := lNode;
          vstReferencedBy.Selected[lNode] := True;
        end;
    aFlow.Add(['refbyselected', IntToStr(vstReferencedBy.SelectedCount)]);
    if lVerb = 'refbyopen' then
      vstReferencedByDblClick(vstReferencedBy)
    else if lVerb <> 'refbyselect' then begin
      pmuRefByPopup(nil);
      if lVerb = 'refbyremove' then
        ClickItem(mniRefByRemove)
      else if lVerb = 'refbynewtab' then
        ClickItem(mniRefByOpenInNewView)
      else
        ClickItem(mniRefByCompareSelected);
    end;
  end else if lVerb = 'scriptremove' then
    FlowRecord(aStep[1]).Remove
  else if lVerb = 'cell' then
    FocusCell(aStep[1], StrToInt(aStep[2]))
  else if lVerb = 'link' then begin
    FocusCell(aStep[1], StrToInt(aStep[2]));
    FrontView.vstView.Update;
    var lNode := FlowViewNode(aStep[1]);
    var lHot := False;
    aFlow.KeysDown([VK_CONTROL]);
    FrontView.vstView.OnCheckHotTrack(FrontView.vstView, lNode, StrToInt(aStep[2]), lHot);
    aFlow.Add(['hot', BoolToStr(lHot, True), 'text=' + FrontView.vstView.Text[lNode, StrToInt(aStep[2]), False], 'expanded=' + BoolToStr(FrontView.vstView.Expanded[lNode], True)]);
    FlowHot(lNode, StrToInt(aStep[2]), lHot);
    FrontView.vstView.OnClick(FrontView.vstView);
    FlowHot(nil, NoColumn, False);
  end else if lVerb = 'drop' then begin
    var lTarget := FlowViewNode(aStep[1]);
    FocusCell(aStep[1], StrToInt(aStep[2]));
    var lSource: TBaseVirtualTree := FrontView.vstView;
    var lDragged: TNodeArray := nil;
    if High(aStep) > 3 then
      lDragged := [FlowViewNode(aStep[3])]
    else begin
      lSource := FrontNav.vstNav;
      for var lName in aStep[3].Split([';']) do
        lDragged := lDragged + [FrontNav.FindNodeForElement(FlowRecord(lName))];
    end;
    var lRtti := TRttiContext.Create;
    var lType := lRtti.GetType(TBaseVirtualTree);
    lType.GetField('FDragSelection').SetValue(lSource, TValue.From<TNodeArray>(lDragged));
    if High(aStep) > 3 then
      lType.GetField('FDragColumn').SetValue(lSource, TValue.From<TColumnIndex>(StrToInt(aStep[4])));
    lType.GetField('FDropTargetNode').SetValue(FrontView.vstView, TValue.From<PVirtualNode>(lTarget));
    lType.GetField('FDropTargetColumn').SetValue(FrontView.vstView, TValue.From<TColumnIndex>(StrToInt(aStep[2])));
    var lEffect := 0;
    var lAccept := False;
    FrontView.vstView.OnDragOver(FrontView.vstView, lSource, [], dsDragMove, Point(0, 0), dmOnNode, lEffect, lAccept);
    aFlow.Add(['drop', 'taken=' + BoolToStr(lAccept, True)]);
    if lAccept then
      FrontView.vstView.OnDragDrop(FrontView.vstView, lSource, nil, nil, [], Point(0, 0), lEffect, dmOnNode);
    lType.GetField('FDropTargetNode').SetValue(FrontView.vstView, TValue.From<PVirtualNode>(nil));
    lType.GetField('FDragSelection').SetValue(lSource, TValue.From<TNodeArray>(nil));
  end else if lVerb = 'dblclick' then begin
    FocusCell(aStep[1], StrToInt(aStep[2]));
    FrontView.vstViewDblClick(FrontView.vstView);
  end else if (lVerb = 'collapse') or (lVerb = 'expand') then
    FrontView.vstView.Expanded[FlowViewNode(aStep[1])] := lVerb = 'expand'
  else if lVerb = 'viewsearch' then begin
    if High(aStep) > 1 then
      FrontView.edViewFilterValue.Text := aStep[1].Replace('<none>', '')
    else
      FrontView.edViewFilterName.Text := aStep[1].Replace('<none>', '');
  end else if lVerb = 'viewkeepall' then
    FrontView.cbViewFilterKeepAll.Checked := aStep[1] = '1'
  else if lVerb = 'viewboxkey' then begin
    FrontView.edViewFilterName.SetFocus;
    if High(aStep) > 1 then
      aFlow.KeysDown([VK_SHIFT]);
    FrontView.edViewFilterName.Perform(WM_KEYDOWN, Byte(TextToShortCut(aStep[1])), 0);
    aFlow.KeysDown(nil);
    aFlow.Add(['view box', IntToHex(ColorToRGB(FrontView.edViewFilterName.Color), 6)]);
  end else if lVerb = 'viewfilter' then
    FrontView.edViewFilterName.Text := IfThen(Length(aStep) > 1, aStep[High(aStep)])
  else if (lVerb = 'edit') or (lVerb = 'editopen') then begin
    aFlow.Add(['editing', BoolToStr(FrontView.vstView.EditNode(FrontView.vstViewFocusedNode, FrontView.vstView.FocusedColumn), True)]);
    if lVerb = 'edit' then begin
      var lLink := TBaseVirtualTree(FrontView.vstView).EditLink;
      if Assigned(lLink) and ((lLink as TObject) is TStringEditLink) then begin
        TStringEditLink(lLink as TObject).Edit.Text := aStep[1];
        TStringEditLink(lLink as TObject).Edit.Modified := True;
      end else begin
        var lEdit: TCustomEdit := nil;
        for var i := 0 to Pred(FrontView.vstView.ControlCount) do
          if FrontView.vstView.Controls[i] is TWinControl then begin
            var lOuter := TWinControl(FrontView.vstView.Controls[i]);
            for var j := 0 to Pred(lOuter.ControlCount) do
              if lOuter.Controls[j] is TCustomEdit then
                lEdit := TCustomEdit(lOuter.Controls[j]);
          end;
        if not Assigned(lEdit) then
          raise Exception.Create('no text editor');
        lEdit.SelectAll;
        for var lChar in aStep[1] do
          lEdit.Perform(WM_CHAR, Ord(lChar), 0);
      end;
      FrontView.vstView.EndEditNode;
    end;
  end else if lVerb = 'editend' then
    FrontView.vstView.EndEditNode
  else if lVerb = 'editcancel' then
    FrontView.vstView.CancelEditNode
  else if lVerb = 'viewmenu' then begin
    MenuView := FrontView;
    pmuViewPopup(nil);
    var lItem := FindComponent(aStep[1]);
    if not (lItem is TMenuItem) then
      raise Exception.Create('no menu item ' + aStep[1]);
    ClickItem(TMenuItem(lItem));
  end else if lVerb = 'navmenu' then begin
    pmuNavPopup(nil);
    ClickItem(FindComponent(aStep[1]) as TMenuItem);
  end else if lVerb = 'filter' then begin
    FrontNav.RecordFilter.Clear;
    FrontNav.FlattenBlocks := False;
    FrontNav.FlattenCellChilds := False;
    FrontNav.AssignPersWrldChild := False;
    FrontNav.InheritConflictByParent := True;
    FrontNav.RecordFilter.Ask(rcSignature, True, aStep[1]);
    FrontNav.FilterPreset := True;
    try
      mniNavFilterApplyClick(nil);
    finally
      FrontNav.FilterPreset := False;
    end;
  end else if lVerb = 'stopfilter' then begin
    aFlow.flStop := True;
    var lEnd := 'done';
    FrontNav.RecordFilter.Clear;
    FrontNav.RecordFilter.Ask(rcSignature, True, aStep[1]);
    try
      FrontNav.ApplyFilterPreset(False, False);
    except
      on EAbort do
        lEnd := 'broken off';
    end;
    aFlow.flStop := False;
    aFlow.Add(['filter', lEnd, 'nodes ' + IntToStr(FrontNav.vstNav.TotalCount), 'filtered ' + BoolToStr(FrontNav.IsFiltered, True), 'name ' + FrontNav.ShortCaption]);
  end else if lVerb = 'loading' then
    xeContext.LoaderDone := not SameText(aStep[1], 'on')
  else if lVerb = 'valuefilter' then begin
    FrontNav.RecordFilter.Clear;
    FrontNav.RecordFilter.Ask(rcElementValue, True, aStep[1]);
    FrontNav.ApplyFilterPreset(False, False);
  end else if lVerb = 'name' then
    FrontNav.edFileNameFilter.Text := IfThen(Length(aStep) > 1, aStep[High(aStep)], '')
  else if lVerb = 'andfile' then begin
    for var lFile in Files do
      if SameText(lFile.FileName, aStep[1]) then
        FrontNav.vstNav.Selected[FrontNav.FindNodeForElement(lFile)] := True;
  end else if lVerb = 'insight' then begin
    var lNames := '';
    for var lNode in FrontNav.SelectedInSight do
      lNames := lNames + ' [' + FrontNav.vstNav.Text[lNode, 0, False] + ']';
    var lFocused: string := '-';
    var lFocusedNode := FrontNav.FocusedInSight;
    if Assigned(lFocusedNode) then
      lFocused := FrontNav.vstNav.Text[lFocusedNode, 0, False];
    aFlow.Add(['insight', 'selected ' + IntToStr(FrontNav.vstNav.SelectedCount), 'taken' + lNames, 'focus ' + lFocused]);
  end else if lVerb = 'cleanfilter' then
    FrontNav.FilterCleaning(False)
  else if lVerb = 'flatfilter' then begin
    FrontNav.RecordFilter.Clear;
    FrontNav.ApplyFilterPreset(False, True);
  end else if lVerb = 'manual' then
    wbManualCleaningAllow := True
  else if (lVerb = 'pick') or (lVerb = 'pickeach') then begin
    aFlow.flPick := string.Join(';', Copy(aStep, 1));
    aFlow.flPickEach := lVerb = 'pickeach';
  end else if lVerb = 'input' then
    aFlow.flInputs := Copy(aStep, 1)
  else if lVerb = 'type' then
    aFlow.flInput := aStep[1]
  else if lVerb = 'unwarned' then
    EditWarnOk := False
  else if lVerb = 'gamelink' then begin
    var lPointed := FlowRecord(aStep[1]).LoadOrderFormID;
    with Self do begin
      PluggyFormID := lPointed;
      PluggyLinkState := plsReference;
      UpdateActiveFromPluggyLink;
      PluggyLinkState := plsNone;
    end;
  end else if lVerb = 'newpatch' then begin
    var lReal := odModule;
    var lOpen := TxeFlowOpen.Create(aFlow);
    lOpen.foFlow := aFlow;
    odModule := lOpen;
    try
      pmuNavPopup(nil);
      ClickItem(mniNavCreateDeltaPatch);
    finally
      odModule := lReal;
      lOpen.Free;
    end;
  end else if lVerb = 'nothing' then begin
    FrontNav.RecordFilter.Clear;
    FrontNav.RecordFilter.Ask(rcConflictThis);
    FrontNav.RecordFilter.ConflictThis := [];
    FrontNav.ApplyFilterPreset(False, False);
    aFlow.Add(['filter', 'nodes ' + IntToStr(FrontNav.vstNav.TotalCount), 'filtered ' + BoolToStr(FrontNav.IsFiltered, True), 'name ' + FrontNav.ShortCaption]);
  end else if lVerb = 'tick' then
    aFlow.flTick := Copy(aStep, 1)
  else if lVerb = 'offers' then begin
    if SameText(aStep[1], 'nav') then
      pmuNavPopup(nil)
    else if SameText(aStep[1], 'refby') then
      pmuRefByPopup(nil)
    else if SameText(aStep[1], 'view') then begin
      MenuView := FrontView;
      pmuViewPopup(nil);
    end else
      FlowHeaderMenu(FlowViewColumn(aStep[1]));
    for var i := 2 to High(aStep) do begin
      var lItem := FindComponent(aStep[i]) as TMenuItem;
      aFlow.Add(['offers', aStep[1], lItem.Name, BoolToStr(lItem.Visible, True), lItem.Caption]);
    end;
  end else if lVerb = 'andpath' then begin
    var lNode := FlowNavNode(Copy(aStep, 1));
    FrontNav.vstNav.FullyVisible[lNode] := True;
    FrontNav.vstNav.FocusedNode := lNode;
    FrontNav.vstNav.Selected[lNode] := True;
  end else if lVerb = 'said' then begin
    var lUntil := GetTickCount64 + 1500;
    repeat
      Application.ProcessMessages;
      Sleep(20);
    until GetTickCount64 > lUntil;
    for var i := 0 to Pred(mmoMessages.Lines.Count) do
      for var j := 1 to High(aStep) do
        if mmoMessages.Lines[i].Contains(aStep[j]) and not mmoMessages.Lines[i].Contains('Elapsed') then begin
          aFlow.Add(['said', mmoMessages.Lines[i]]);
          Break;
        end;
    mmoMessages.Clear;
  end else if lVerb = 'sheet' then begin
    var lPage := FindComponent('tbs' + aStep[1] + 'Spreadsheet') as TTabSheet;
    ShowPage(tbsMessages);
    ShowPage(lPage);
    var lSheet := lPage.Controls[0] as TVirtualEditTree;
    lSheet.Update;
    aFlow.Add(['sheet', aStep[1], 'rows ' + IntToStr(lSheet.RootNodeCount)]);
    for var lNode in lSheet.Nodes(False) do
      aFlow.Add(['sheet', lSheet.Text[lNode, 0, False] + ' | ' + lSheet.Text[lNode, 1, False] + ' | ' + lSheet.Text[lNode, 2, False]]);
  end else if lVerb = 'sheetdrag' then begin
    var lSheet := (FindComponent('tbs' + aStep[1] + 'Spreadsheet') as TTabSheet).Controls[0] as TVirtualEditTree;
    var lRtti := TRttiContext.Create;
    lRtti.GetType(TBaseVirtualTree).GetField('FDropTargetColumn').SetValue(lSheet, TValue.From<TColumnIndex>(4));
    var lEffect := 0;
    var lAccept := False;
    vstSpreadSheetDragOver(lSheet, lSheet, [], dsDragMove, Point(5, 5), dmNowhere, lEffect, lAccept);
    aFlow.Add(['sheet drag', 'taken ' + BoolToStr(lAccept, True)]);
  end else if lVerb = 'localize' then begin
    aFlow.flPairs := Copy(aStep, 1);
    var lLines := mmoMessages.Lines.Count;
    pmuNavPopup(nil);
    Inc(NestedPumpDepth);
    try
      ClickItem(mniNavLocalizationSwitch);
    finally
      Dec(NestedPumpDepth);
    end;
    FlushPostedMessages;
    for var i := lLines to Pred(mmoMessages.Lines.Count) do
      if Pos('Elapsed Time', mmoMessages.Lines[i]) = 0 then
        aFlow.Add(['said', mmoMessages.Lines[i]]);
    var lData: PNavNodeData := FrontNav.vstNav.GetNodeData(FrontNav.FocusedInSight);
    var lFile := lData.Element as IwbFile;
    for var i := 0 to Pred(lFile.RecordCount) do
      aFlow.Add(['name', lFile.Records[i].EditorID, lFile.Records[i].FullName]);
  end else if lVerb = 'refbyfilter' then begin
    edReferencedByFilterName.Text := IfThen(aStep[1] <> '-', aStep[1]);
    edReferencedByFilterSignature.Text := IfThen(aStep[2] <> '-', aStep[2]);
    cobReferencedByFilter.ItemIndex := IfThen(SameText(aStep[3], 'or'), '1', '0').ToInteger;
    tmrReferencedByFilterApply.Enabled := True;
  end else if lVerb = 'compareto' then begin
    for var lFile in Files do
      if SameText(lFile.FileName, aStep[1]) then
        DoCompareTo(lFile, xeContext.Settings.DataPath + aStep[2]);
  end else if lVerb = 'script' then
    ApplyScript('xEditFlow.pas', '{ ' + aStep[1] + ' }' + sLineBreak + 'unit u; function Initialize: integer; begin AddMessage(''flow begins''); end; function Process(e: IInterface): integer; begin AddMessage(''flow meets ''' +
      ' + Name(e)); end; function Finalize: integer; begin AddMessage(''flow ends''); end; end.', False)
  else if lVerb = 'setscript' then
    ApplyScript('xEditFlowSet.pas', 'unit u; function Process(e: IInterface): integer; begin SetElementEditValues(e, ''' + aStep[1] + ''', ''' + aStep[2] + '''); end; end.', False)
  else if lVerb = 'process' then begin
    RedrawWindow(Handle, nil, 0, RDW_UPDATENOW or RDW_ALLCHILDREN);
    ApplyScript('xEditFlowProcess.pas', 'unit u; function Process(e: IInterface): integer; begin ' + aStep[1] + ' end; end.', False);
    aFlow.Add(['paint', 'due ' + BoolToStr(GetUpdateRect(FrontNav.vstNav.Handle, nil, False), True), 'nodes ' + IntToStr(FrontNav.vstNav.TotalCount)]);
  end else if lVerb = 'mayedit' then
    aFlow.Add(['may edit', BoolToStr(EditWarn, True), 'load failed ' + BoolToStr(xeContext.LoaderError, True)])
  else if lVerb = 'treetabs' then begin
    var lTabs := '';
    for var i := 0 to Pred(tcNavs.Tabs.Count) do
      lTabs := lTabs + '[' + tcNavs.Tabs[i] + ']';
    aFlow.Add(['treetabs', lTabs]);
  end
  else if lVerb = 'deltapatch' then begin
    var lTarget := xeContext.Settings.DataPath + aStep[3] + '.esu';
    if not CopyFile(PChar(xeContext.Settings.DataPath + aStep[2]), PChar(lTarget), False) then
      RaiseLastOSError;
    for var lFile in Files do
      if SameText(lFile.FileName, aStep[1]) then
        LoadForDeltaPatch(xeContext.Settings.DataPath + aStep[2], lTarget, lFile);
  end
  else if lVerb = 'renumber' then begin
    aFlow.flInput := aStep[1];
    pmuNavPopup(nil);
    ClickItem(mniNavRenumberFormIDsFrom);
  end
  else if lVerb = 'removeitm' then begin
    aFlow.Add(['removeitm', 'allowed ' + BoolToStr(FrontNav.FilterForCleaning, True), 'hidden ' + IntToStr(FrontNav.ConflictView.Hidden.Count)]);
    mniNavRemoveIdenticalToMasterClick(nil);
  end
  else if lVerb = 'find' then begin
    FrontNav.edEditorIDSearch.Text := aStep[1];
    Application.ProcessMessages;
    var lLines := mmoMessages.Lines.Count;
    if Length(aStep) > 2 then
      PostMessage(FrontNav.edEditorIDSearch.Handle, WM_KEYDOWN, VK_ESCAPE, 0);
    var lReturn: Word := VK_RETURN;
    FrontNav.edEditorIDSearchKeyDown(FrontNav.edEditorIDSearch, lReturn, []);
    Application.ProcessMessages;
    var lEnd := 'as it was';
    if FrontNav.edEditorIDSearch.Color = wbLighter(clLime, 0.85) then
      lEnd := 'found'
    else if FrontNav.edEditorIDSearch.Color = wbLighter(clYellow, 0.85) then
      lEnd := 'no other'
    else if FrontNav.edEditorIDSearch.Color = wbLighter(clRed, 0.85) then
      lEnd := 'none';
    var lSaid := '';
    for var i := lLines to Pred(mmoMessages.Lines.Count) do
      if Pos('Searching for Editor ID', mmoMessages.Lines[i]) > 0 then
        lSaid := lSaid + IfThen(Pos('Start: ', mmoMessages.Lines[i]) > 0, 'start ', '') + IfThen(Pos('Aborted: ', mmoMessages.Lines[i]) > 0, 'aborted ', '') + IfThen(Pos('Done: ', mmoMessages.Lines[i]) > 0, 'done ', '');
    aFlow.Add(['find', lEnd, 'long action: ' + IfThen(lSaid = '', '-', lSaid.Trim), 'panel ' + BoolToStr(pnlCancel.Visible, True), 'enabled ' + BoolToStr(pnlClient.Enabled, True)]);
  end else if lVerb = 'unfilter' then
    mniNavFilterRemoveClick(nil)
  else if lVerb = 'key' then begin
    for var i := 2 to High(aStep) do
      if SameText(aStep[i], 'alt') then
        lKeys := lKeys + [VK_MENU]
      else if SameText(aStep[i], 'shift') then
        lKeys := lKeys + [VK_SHIFT]
      else
        lKeys := lKeys + [VK_CONTROL];
    var lAlt := MatchText('alt', aStep);
    var lKey := TextToShortCut(aStep[1]);
    var lFocus := GetFocus;
    if lFocus = 0 then
      lFocus := FrontTree.Tree.Handle;
    aFlow.KeysDown(lKeys);
    SendMessage(lFocus, IfThen(lAlt, IntToStr(WM_SYSKEYDOWN), IntToStr(WM_KEYDOWN)).ToInteger, Byte(lKey), IfThen(lAlt, '536870912', '0').ToInteger);
  end else if lVerb = 'rows' then
    FlowRows(aFlow)
  else if lVerb = 'navrows' then
    FlowNavRows(aFlow, nil, 0, StrToInt(aStep[1]))
  else if lVerb = 'navmarks' then
    FlowNavMarks(aFlow)
  else if lVerb = 'navstates' then
    FlowNavStates(aFlow)
  else if lVerb = 'idsearch' then begin
    FrontNav.edFormIDSearch.Text := aStep[1];
    var lReturn: Word := VK_RETURN;
    FrontNav.edFormIDSearchKeyDown(FrontNav.edFormIDSearch, lReturn, []);
    aFlow.Add(['id search', IntToHex(ColorToRGB(FrontNav.edFormIDSearch.Color), 6)]);
  end else if lVerb = 'namereturn' then begin
    var lReturn: Word := VK_RETURN;
    FrontNav.edFileNameFilterKeyDown(FrontNav.edFileNameFilter, lReturn, []);
  end
  else if lVerb = 'widen' then begin
    for var i := 0 to Pred(FrontView.vstView.Header.Columns.Count) do
      FrontView.vstView.Header.Columns[i].Width := StrToInt(aStep[1]);
  end else if lVerb = 'scroll' then
    FrontView.vstView.OffsetXY := Point(-StrToInt(aStep[1]), 0)
  else if lVerb = 'metrics' then
    aFlow.Add(['metrics', Format('row %d header %d font %s %d %d indent %d margin %d', [FrontView.vstView.DefaultNodeHeight, FrontView.vstView.Header.Height, FrontView.vstView.Font.Name, FrontView.vstView.Font.Height, FrontView.vstView.Font.Color, FrontView.vstView.Indent, FrontView.vstView.TextMargin]),
      Format('panel %d pin %d x %d name %d %d %d %d keep %d %d %d legend %d', [FrontView.pnlViewTop.Height, FrontView.bnPinned.Width, FrontView.bnPinned.Height, FrontView.edViewFilterName.Left, FrontView.edViewFilterName.Top, FrontView.edViewFilterName.Width,
      FrontView.edViewFilterName.Height, FrontView.fpnlViewFilterKeep.Left, FrontView.fpnlViewFilterKeep.Width, FrontView.fpnlViewFilterKeep.Height, FrontView.bnLegend.Width]),
      Format('tree %d %d %d %d client %d %d page %d %d', [FrontView.vstView.Left, FrontView.vstView.Top, FrontView.vstView.Width, FrontView.vstView.Height, FrontView.vstView.ClientWidth, FrontView.vstView.ClientHeight, PageOf(FrontView).Width, PageOf(FrontView).Height]),
      Format('buffered %s hint %d colour %d lines %d ppi %d', [BoolToStr(FrontView.vstView.DoubleBuffered, True), Ord(FrontView.vstView.HintMode), FrontView.vstView.Color, FrontView.vstView.Colors.TreeLineColor, CurrentPPI])])
  else if lVerb = 'rebuild' then
    PostResetActiveTree
  else if lVerb = 'translate' then begin
    xeContext.Settings.TranslationMode := True;
    xeContext.Settings.HideIgnored := True;
    xeContext.Settings.HideNeverShow := True;
    wbHideUnused := True;
  end else if lVerb = 'ctrlcollapse' then begin
    aFlow.KeysDown([VK_CONTROL]);
    FrontView.vstView.Expanded[FlowViewNode(aStep[1])] := False;
    aFlow.KeysDown(nil);
  end else if lVerb = 'size' then begin
    WindowState := wsNormal;
    SetBounds(0, 0, StrToInt(aStep[1]), StrToInt(aStep[2]));
  end else if lVerb = 'style' then
    aFlow.Add(['style', BoolToStr(TStyleManager.TrySetStyle(aStep[1], False), True), TStyleManager.ActiveStyle.Name])
  else if lVerb = 'cost' then begin
    lMemory.cb := SizeOf(lMemory);
    if not GetProcessMemoryInfo(GetCurrentProcess, @lMemory, SizeOf(lMemory)) then
      RaiseLastOSError;
    aFlow.Add(['cost', Format('%.0n ms', [aFlow.flBegan - aFlow.flBefore + 0.0]), Format('%.0n MB', [lMemory.PagefileUsage / 1048576])]);
  end else if lVerb = 'picture' then
    FlowPicture(aFlow, aStep[1])
  else if lVerb = 'now' then begin
    Application.ProcessMessages;
    var lShown := '';
    if Assigned(FrontView.ActiveRecord) then
      lShown := FrontView.ActiveRecord.Name;
    aFlow.Add(['now', lShown, 'made anew ' + BoolToStr(FrontView.ViewTreeGeneration <> aFlow.flGeneration, True), 'waiting ' + BoolToStr(FrontView.tmrPendingSetActive.Enabled, True)]);
    aFlow.flGeneration := FrontView.ViewTreeGeneration;
  end
  else if lVerb <> 'report' then
    raise Exception.Create('unknown verb ' + aStep[0]);
end;

procedure TxeTestFlowHelper.FlowRows(aFlow: TxeTestFlow);
begin
  for var lNode in FrontView.vstView.Nodes(False) do begin
    var lLine := StringOfChar(' ', 2 * Integer(FrontView.vstView.GetNodeLevel(lNode))) + IfThen(FrontView.vstView.Expanded[lNode], '-', IfThen(lNode.ChildCount > 0, '+', ' '));
    for var i := 0 to Pred(FrontView.vstView.Header.Columns.Count) do
      lLine := lLine + FrontView.vstView.Text[lNode, i, False] + ' | ';
    aFlow.Add(['row', lLine]);
  end;
end;

procedure TxeTestFlowHelper.FlowNavRows(aFlow: TxeTestFlow; aParent: PVirtualNode; aLevel, aLevels: Integer);
begin
  var lNode := FrontNav.vstNav.GetFirstChild(aParent);
  var lCount := 0;
  while Assigned(lNode) and (lCount < 40) do begin
    aFlow.Add(['nav', StringOfChar(' ', 2 * aLevel) + FlowNavText(lNode)]);
    if aLevel + 1 < aLevels then
      FlowNavRows(aFlow, lNode, aLevel + 1, aLevels);
    lNode := FrontNav.vstNav.GetNextSibling(lNode);
    Inc(lCount);
  end;
end;

procedure TxeTestFlowHelper.FlowNavStates(aFlow: TxeTestFlow);
begin
  with FrontNav.ConflictView do
    aFlow.Add(['modes', 'mod groups ' + BoolToStr(ModGroupsEnabled, True), 'master and leafs ' + BoolToStr(OnlyMasterAndLeafs, True), 'quick ' + BoolToStr(QuickShowConflicts, True)]);
  var lNode := FrontNav.vstNav.GetFirstVisible;
  while Assigned(lNode) do begin
    var lData: PNavNodeData := FrontNav.vstNav.GetNodeData(lNode);
    aFlow.Add(['state', StringOfChar(' ', 2 * Integer(FrontNav.vstNav.GetNodeLevel(lNode))) + FlowNavText(lNode), 'all ' + IntToStr(Ord(lData.ConflictAll)), 'this ' + IntToStr(Ord(lData.ConflictThis)),
      IfThen(FrontNav.vstNav.Selected[lNode], 'selected') + IfThen(FrontNav.vstNav.FocusedNode = lNode, ' focused')]);
    lNode := FrontNav.vstNav.GetNextVisible(lNode);
  end;
end;

procedure TxeTestFlowHelper.FlowNavMarks(aFlow: TxeTestFlow);
begin
  var lTree := FrontNav.vstNav;
  lTree.Update;
  var lBitmap := Vcl.Graphics.TBitmap.Create;
  try
    var lNode := lTree.GetFirstVisible;
    while Assigned(lNode) do begin
      lBitmap.Canvas.Font := lTree.Font;
      lTree.OnPaintText(lTree, lBitmap.Canvas, lNode, 0, ttNormal);
      var lStyle := lBitmap.Canvas.Font.Style;
      aFlow.Add(['marks', StringOfChar(' ', 2 * Integer(lTree.GetNodeLevel(lNode))) + FlowNavText(lNode),
        (IfThen(fsBold in lStyle, 'bold ') + IfThen(fsItalic in lStyle, 'italic ') + IfThen(fsUnderline in lStyle, 'underlined ') + IfThen(fsStrikeOut in lStyle, 'struck out')).Trim]);
      lNode := lTree.GetNextVisible(lNode);
    end;
  finally
    lBitmap.Free;
  end;
end;

procedure TxeTestFlowHelper.FlowPicture(aFlow: TxeTestFlow; const aName: string);
var
  lBitmap : Vcl.Graphics.TBitmap;

  procedure PaintTrees(aParent: TWinControl);
  begin
    for var i := 0 to Pred(aParent.ControlCount) do
      if aParent.Controls[i].Visible and (aParent.Controls[i] is TWinControl) then
        if aParent.Controls[i] is TVirtualEditTree then begin
          var lTree := TVirtualEditTree(aParent.Controls[i]);
          var lWindow := lTree.ClientRect;
          OffsetRect(lWindow, -lTree.OffsetXY.X, -lTree.OffsetXY.Y);
          lTree.PaintTree(lBitmap.Canvas, lWindow, ScreenToClient(lTree.ClientToScreen(Point(0, 0))), [poBackground, poColumnColor, poDrawFocusRect, poDrawSelection, poGridLines]);
        end else
          PaintTrees(TWinControl(aParent.Controls[i]));
  end;

begin
  RedrawWindow(Handle, nil, 0, RDW_UPDATENOW or RDW_ALLCHILDREN);
  lBitmap := Vcl.Graphics.TBitmap.Create;
  try
    lBitmap.PixelFormat := pf24bit;
    lBitmap.SetSize(ClientWidth, ClientHeight);
    PaintTo(lBitmap.Canvas, 0, 0);
    PaintTrees(Self);
    var lPicture := TPngImage.Create;
    try
      lPicture.Assign(lBitmap);
      lPicture.SaveToFile(ChangeFileExt(xeTestSwitches.FlowFile, '') + '-' + aName + '.png');
    finally
      lPicture.Free;
    end;
    aFlow.Add(['picture', aName, Format('%d x %d', [lBitmap.Width, lBitmap.Height])]);
  finally
    lBitmap.Free;
  end;
end;

function TxeTestFlowHelper.FlowFiles: TxeFilesFrame;
begin
  for var lTree in Trees do
    if lTree is TxeFilesFrame then
      Exit(TxeFilesFrame(lTree));
  raise Exception.Create('there is no tree of files');
end;

procedure TxeTestFlowHelper.FlowMods(const aFolder: string);
begin
  var lMods := Default(TwbActiveMods);
  lMods.Problem := 'mods of the test';
  for var lFolder in TDirectory.GetDirectories(xeContext.Settings.DataPath + aFolder) do begin
    var lMod: TwbActiveMod;
    lMod.Name := ExtractFileName(lFolder);
    lMod.Folder := IncludeTrailingPathDelimiter(lFolder);
    lMods.Mods := lMods.Mods + [lMod];
  end;
  FlowFiles.ShowRoots(lMods);
end;

function TxeTestFlowHelper.FlowFilesNode(const aPath: TArray<string>): PVirtualNode;
begin
  Result := nil;
  var lTree := FlowFiles.vstFiles;
  for var lName in aPath do begin
    if Assigned(Result) then
      lTree.Expanded[Result] := True;
    var lNode := lTree.GetFirstChild(Result);
    while Assigned(lNode) and not SameText(lTree.Text[lNode, 0, False], lName) do
      lNode := lTree.GetNextSibling(lNode);
    if not Assigned(lNode) then
      raise Exception.Create('no node ' + lName + ' in the tree of files');
    Result := lNode;
  end;
end;

procedure TxeTestFlowHelper.FlowFilesRows(aFlow: TxeTestFlow; aParent: PVirtualNode; aLevel, aLevels: Integer);
begin
  var lTree := FlowFiles.vstFiles;
  if Assigned(aParent) then
    lTree.Expanded[aParent] := True;
  aFlow.Add(['files', StringOfChar(' ', 2 * aLevel) + IntToStr(lTree.ChildCount[aParent]) + ' below']);
  var lNode := lTree.GetFirstChild(aParent);
  var lCount := 0;
  while Assigned(lNode) and (lCount < 12) do begin
    aFlow.Add(['files', StringOfChar(' ', 2 * aLevel) + IfThen(lTree.HasChildren[lNode], '+ ', '  ') + lTree.Text[lNode, 0, False]]);
    if (aLevel + 1 < aLevels) and lTree.HasChildren[lNode] then
      FlowFilesRows(aFlow, lNode, aLevel + 1, aLevels);
    lNode := lTree.GetNextSibling(lNode);
    Inc(lCount);
  end;
end;

procedure TxeTestFlowHelper.FlowReport(aFlow: TxeTestFlow);
begin
  for var lTree in Trees do
    if lTree is TxeFilesFrame then begin
      var lStrip := '';
      for var i := 0 to Pred(tcNavs.Tabs.Count) do
        lStrip := lStrip + IfThen(i = tcNavs.TabIndex, '[' + tcNavs.Tabs[i] + ']', ' ' + tcNavs.Tabs[i] + ' ');
      var lFiles := TxeFilesFrame(lTree).vstFiles;
      var lOpen := '';
      var lNode := lFiles.GetFirstInitialized;
      while Assigned(lNode) do begin
        if lFiles.Expanded[lNode] then
          lOpen := lOpen + IfThen(lOpen <> '', '; ') + lFiles.Text[lNode, 0, False];
        lNode := lFiles.GetNextInitialized(lNode);
      end;
      var lFocused: string := '-';
      if Assigned(lFiles.FocusedNode) then
        lFocused := lFiles.Text[lFiles.FocusedNode, 0, False];
      aFlow.Add(['  files', 'strip=' + lStrip, 'panel=' + BoolToStr(pnlNav.Visible, True), 'visible=' + BoolToStr(lTree.Visible, True), 'focused=' + lFocused,
        'selected=' + IntToStr(lFiles.SelectedCount), 'open=' + lOpen]);
    end;

  var lPages := '';
  for var i := 0 to Pred(pgMain.PageCount) do
    if pgMain.Pages[i].TabVisible then
      lPages := lPages + IfThen(lPages <> '', ';') + pgMain.Pages[i].Caption;
  var lActive: string := '-';
  if Assigned(pgMain.ActivePage) then
    lActive := pgMain.ActivePage.Caption;
  aFlow.Add(['  page', lActive, 'tabs=' + lPages, 'title=' + Caption]);

  var lHeader := '';
  for var i := 0 to Pred(FrontView.vstView.Header.Columns.Count) do
    lHeader := lHeader + '[' + FrontView.vstView.Header.Columns[i].Text + ']';
  var lShown := 0;
  var lAll := 0;
  var lText := TStringBuilder.Create;
  try
    for var lNode in FrontView.vstView.Nodes(False) do begin
      Inc(lAll);
      if FrontView.vstView.FullyVisible[lNode] and not FrontView.vstView.IsFiltered[lNode] then
        Inc(lShown);
      lText.Append(FrontView.vstView.GetNodeLevel(lNode)).Append(Ord(FrontView.vstView.Expanded[lNode])).Append(Ord(FrontView.vstView.IsVisible[lNode])).Append(Ord(FrontView.vstView.IsFiltered[lNode]));
      for var i := 0 to Pred(FrontView.vstView.Header.Columns.Count) do
        lText.Append(FrontView.vstView.Text[lNode, i, False]).Append(#9);
      lText.Append(#10);
    end;
    var lRecords := '';
    for var lData in FrontView.ActiveRecords do
      if Assigned(lData.Element) then begin
        lRecords := lRecords + IfThen(lRecords <> '', '; ') + lData.Element.Name;
        if Assigned(lData.Element._File) then
          lRecords := lRecords + ' @ ' + lData.Element._File.FileName
        else
          lRecords := lRecords + ' @ NO FILE';
      end;
    var lOne: string := '-';
    if Assigned(FrontView.ActiveRecord) then
      lOne := FrontView.ActiveRecord.Name + ' @ ' + IfThen(Assigned(FrontView.ActiveRecord._File), 'a file', 'NO FILE');
    aFlow.Add(['  view', 'columns=' + lHeader, 'records=' + lRecords, 'active=' + lOne, 'rows=' + IntToStr(lShown) + '/' + IntToStr(lAll),
      'text=' + THashSHA2.GetHashString(lText.ToString).Substring(0, 12)]);
  finally
    lText.Free;
  end;
  aFlow.Add(['  cell', FlowViewPath(FrontView.vstViewFocusedNode), 'column=' + IntToStr(FrontView.vstView.FocusedColumn), 'top=' + FlowViewPath(FrontView.vstView.TopNode),
    'editing=' + BoolToStr(FrontView.vstView.IsEditing, True), 'pin=' + IfThen(FrontView.bnPinned.Enabled, IfThen(FrontView.bnPinned.Down, 'down', 'up'), 'disabled'),
    'filter=' + FrontView.edViewFilterName.Text, 'across=' + IntToStr(FrontView.vstView.OffsetXY.X)]);

  var lSelected := '';
  for var lNode in FrontNav.vstNav.GetSortedSelection(False) do
    lSelected := lSelected + IfThen(lSelected <> '', '; ') + FlowNavText(lNode);
  aFlow.Add(['  nav', 'focused=' + FlowNavText(FrontNav.vstNav.FocusedNode), 'selected=' + lSelected, 'path=' + IfThen(lblPath.Visible, lblPath.Text, 'hidden'),
    'hint=' + IfThen(FrontNav.lblFilterHint.Visible, FrontNav.lblFilterHint.Caption, 'hidden')]);

  var lRows := '';
  for var lNode in vstReferencedBy.Nodes(False) do
    lRows := lRows + IfThen(lRows <> '', '; ') + vstReferencedBy.Text[lNode, 0, False] + ' @ ' + vstReferencedBy.Text[lNode, 2, False];
  aFlow.Add(['  refby', 'tab=' + BoolToStr(tbsReferencedBy.TabVisible, True), tbsReferencedBy.Caption, 'rows=' + lRows]);

  var lBack := TxeViewFrame.TestCanShow(FrontView.BackHistory);
  var lForward := TxeViewFrame.TestCanShow(FrontView.ForwardHistory);
  aFlow.Add(['  history', 'back=' + IntToStr(lBack), 'forward=' + IntToStr(lForward)]);

  if Length(FrontNav.Views) < 2 then
    Exit;
  for var lView in AllViews do begin
    var lRecords := '';
    for var lData in lView.ActiveRecords do
      if Assigned(lData.Element) then begin
        var lFile := 'NO FILE';
        if Assigned(lData.Element._File) then
          lFile := lData.Element._File.FileName;
        lRecords := lRecords + IfThen(lRecords <> '', '; ') + lData.Element.Name + ' @ ' + lFile;
      end;
    lBack := TxeViewFrame.TestCanShow(lView.BackHistory);
    lForward := TxeViewFrame.TestCanShow(lView.ForwardHistory);
    aFlow.Add(['  tab', PageOf(lView).Caption, IfThen(lView = FrontView, 'front', 'behind'), 'page=' + IntToStr(PageOf(lView).PageIndex), 'records=' + lRecords,
      'rows=' + IntToStr(lView.vstView.TotalCount), 'owed=' + BoolToStr(lView.PendingResetActiveTree, True), 'back=' + IntToStr(lBack), 'forward=' + IntToStr(lForward)]);
  end;
end;

end.
