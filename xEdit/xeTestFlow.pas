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

  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Menus,

  VirtualTrees,
  VirtualTrees.BaseTree,
  VirtualTrees.EditLink,
  VirtualTrees.Types,
  VirtualEditTree,

  Winapi.Messages,
  Winapi.Windows,

  wbInterface,
  wbRecordFilter,

  xeInit,
  xeMainForm,
  xeTestControlPoints,
  xeTestHost;

type
  TxeTestFlow = class(TComponent)
  private
    flPlan     : TArray<TArray<string>>;
    flNext     : Integer;
    flQuiet    : Integer;
    flReport   : Boolean;
    flRunning  : Boolean;
    flGeneration : Cardinal;
    flKeys     : TArray<Byte>;
    flAnswer   : TModalResult;
    flAnswered : TCustomForm;
    flStep     : TTimer;
    flDialogs  : TTimer;
    procedure StepTimer(Sender: TObject);
    procedure DialogTimer(Sender: TObject);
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
  end;

const
  cQuietTicks = 3;

procedure TestFlowStart;
begin
  var lFlow := TxeTestFlow.Create(frmMain);
  System.SysUtils.DeleteFile(xeTestSwitches.FlowFile);
  lFlow.Add(['# xEdit flow probe']);
  lFlow.Add(['# ' + xeApplicationTitle]);
  frmMain.FlowBegin;
  xeContext.Settings.DontSave := True;
  for var lLine in TFile.ReadAllLines(xeTestSwitches.FlowPlan, TEncoding.UTF8) do
    if (Trim(lLine) <> '') and not lLine.StartsWith('#') then
      lFlow.flPlan := lFlow.flPlan + [lLine.Split([#9])];
  lFlow.flAnswer := mrYes;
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
      Inc(flNext);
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
        flStep.Enabled := False;
        KeysDown(nil);
        frmMain.FlowEnd(2);
      end;
    end;
  finally
    flRunning := False;
  end;
end;

procedure TxeTestFlow.DialogTimer(Sender: TObject);
begin
  for var i := 0 to Pred(Screen.CustomFormCount) do begin
    var lForm := Screen.CustomForms[i];
    if (lForm = frmMain) or (lForm = flAnswered) or not lForm.Visible or not (fsModal in lForm.FormState) or (lForm.ModalResult <> mrNone) then
      Continue;
    flAnswered := lForm;
    Add(['modal', lForm.ClassName, lForm.Caption]);
    lForm.ModalResult := flAnswer;
    Exit;
  end;
  flAnswered := nil;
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
  Result := not InNestedLoop and Enabled and pnlClient.Enabled and not tmrPendingSetActive.Enabled and not tmrUpdateColumnWidths.Enabled and
    not tmrViewFilterApply.Enabled and not tmrReferencedByFilterApply.Enabled;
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
  while Assigned(aNode) and (aNode <> vstView.RootNode) do begin
    Result := '\' + vstView.Text[aNode, 0, False] + Result;
    aNode := aNode.Parent;
  end;
end;

function TxeTestFlowHelper.FlowViewNode(const aPath: string): PVirtualNode;
begin
  for var lNode in vstView.Nodes(False) do
    if FlowViewPath(lNode).StartsWith(aPath, True) then
      Exit(lNode);
  raise Exception.Create('no View row ' + aPath);
end;

function TxeTestFlowHelper.FlowNavText(aNode: PVirtualNode): string;
begin
  if not Assigned(aNode) then
    Exit('-');
  Result := vstNav.Text[aNode, 0, False];
  var lData: PNavNodeData := vstNav.GetNodeData(aNode);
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
    var lNode := vstNav.GetFirstChild(Result);
    while Assigned(lNode) and not FlowNavText(lNode).Contains(lName) do
      lNode := vstNav.GetNextSibling(lNode);
    if not Assigned(lNode) then
      raise Exception.Create('no node ' + lName + ' in the navigation tree');
    Result := lNode;
  end;
end;

function TxeTestFlowHelper.FlowViewColumn(const aText: string): Integer;
begin
  for var i := 1 to Pred(vstView.Header.Columns.Count) do
    if vstView.Header.Columns[i].Text.Contains(aText) then
      Exit(i);
  raise Exception.Create('no View column ' + aText);
end;

procedure TxeTestFlowHelper.FlowSelect(const aNodes: TArray<PVirtualNode>);
begin
  vstNav.ClearSelection;
  for var lNode in aNodes do begin
    if not Assigned(lNode) then
      raise Exception.Create('no node in the navigation tree');
    vstNav.FullyVisible[lNode] := True;
    vstNav.FocusedNode := lNode;
    vstNav.Selected[lNode] := True;
  end;
end;

procedure TxeTestFlowHelper.FlowHot(aNode: PVirtualNode; aColumn: TColumnIndex; aHot: Boolean);
var
  lRtti : TRttiContext;
begin
  var lType := lRtti.GetType(TBaseVirtualTree);
  lType.GetField('FCurrentHotNode').SetValue(vstView, TValue.From<PVirtualNode>(aNode));
  lType.GetField('FCurrentHotColumn').SetValue(vstView, TValue.From<TColumnIndex>(aColumn));
  lType.GetField('FCurrentHotTrack').SetValue(vstView, aHot);
end;

procedure TxeTestFlowHelper.FlowHeaderMenu(aColumn: Integer);
begin
  var lRtti := TRttiContext.Create;
  lRtti.GetType(vstView.Header.Columns.ClassType).GetField('FPopupIndex').SetValue(vstView.Header.Columns, aColumn);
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
    vstView.FullyVisible[lNode] := True;
    vstView.ScrollIntoView(lNode, False);
    vstViewFocusedNode := lNode;
    vstView.FocusedColumn := aColumn;
    vstView.ClearSelection;
    vstView.Selected[lNode] := True;
  end;

var
  lNodes : TArray<PVirtualNode>;
  lKeys  : TArray<Byte>;
begin
  var lVerb := aStep[0].ToLower;
  if lVerb = 'delay' then
    tmrPendingSetActive.Interval := StrToInt(aStep[1])
  else if lVerb = 'answer' then
    aFlow.flAnswer := IfThen(SameText(aStep[1], 'yes'), IntToStr(mrYes), IntToStr(mrNo)).ToInteger
  else if lVerb = 'select' then begin
    for var i := 1 to High(aStep) do
      lNodes := lNodes + [FindNodeForElement(FlowRecord(aStep[i]))];
    FlowSelect(lNodes);
  end else if lVerb = 'burst' then begin
    for var i := 1 to High(aStep) do
      FlowSelect([FindNodeForElement(FlowRecord(aStep[i]))]);
  end else if lVerb = 'selectfile' then begin
    for var lFile in Files do
      if SameText(lFile.FileName, aStep[1]) then
        FlowSelect([FindNodeForElement(lFile)]);
  end else if lVerb = 'selectgroup' then begin
    for var lFile in Files do
      if SameText(lFile.FileName, aStep[1]) then
        FlowSelect([FindNodeForElement(lFile.GroupBySignature[StrToSignature(aStep[2])])]);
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
    if bnPinned.Enabled then begin
      bnPinned.Down := SameText(aStep[1], 'on');
      bnPinnedClick(bnPinned);
    end;
  end else if lVerb = 'compare' then begin
    pmuNavPopup(nil);
    ClickItem(mniNavCompareSelected);
  end else if lVerb = 'remove' then begin
    pmuNavPopup(nil);
    ClickItem(mniNavRemove);
  end else if lVerb = 'headerremove' then begin
    FlowHeaderMenu(FlowViewColumn(aStep[1]));
    ClickItem(mniViewHeaderRemove);
  end else if lVerb = 'headerhide' then begin
    FlowHeaderMenu(FlowViewColumn(aStep[1]));
    ClickItem(mniViewHeaderHidden);
  end else if lVerb = 'headerunhide' then begin
    FlowHeaderMenu(1);
    ClickItem(mniViewHeaderUnhideAll);
  end else if lVerb = 'headerjump' then begin
    FlowHeaderMenu(FlowViewColumn(aStep[1]));
    ClickItem(mniViewHeaderJumpTo);
  end else if (lVerb = 'refbyopen') or (lVerb = 'refbyremove') or (lVerb = 'refbycompare') then begin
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
    else begin
      pmuRefByPopup(nil);
      if lVerb = 'refbyremove' then
        ClickItem(mniRefByRemove)
      else
        ClickItem(mniRefByCompareSelected);
    end;
  end else if lVerb = 'scriptremove' then
    FlowRecord(aStep[1]).Remove
  else if lVerb = 'cell' then
    FocusCell(aStep[1], StrToInt(aStep[2]))
  else if lVerb = 'link' then begin
    FocusCell(aStep[1], StrToInt(aStep[2]));
    vstView.Update;
    var lNode := FlowViewNode(aStep[1]);
    var lHot := False;
    aFlow.KeysDown([VK_CONTROL]);
    vstView.OnCheckHotTrack(vstView, lNode, StrToInt(aStep[2]), lHot);
    aFlow.Add(['hot', BoolToStr(lHot, True), 'text=' + vstView.Text[lNode, StrToInt(aStep[2]), False], 'expanded=' + BoolToStr(vstView.Expanded[lNode], True)]);
    FlowHot(lNode, StrToInt(aStep[2]), lHot);
    vstView.OnClick(vstView);
    FlowHot(nil, NoColumn, False);
  end else if lVerb = 'dblclick' then begin
    FocusCell(aStep[1], StrToInt(aStep[2]));
    vstViewDblClick(vstView);
  end else if (lVerb = 'collapse') or (lVerb = 'expand') then
    vstView.Expanded[FlowViewNode(aStep[1])] := lVerb = 'expand'
  else if lVerb = 'viewfilter' then
    edViewFilterName.Text := IfThen(Length(aStep) > 1, aStep[High(aStep)])
  else if (lVerb = 'edit') or (lVerb = 'editopen') then begin
    aFlow.Add(['editing', BoolToStr(vstView.EditNode(vstViewFocusedNode, vstView.FocusedColumn), True)]);
    if lVerb = 'edit' then begin
      var lLink := TBaseVirtualTree(vstView).EditLink;
      if not Assigned(lLink) or not ((lLink as TObject) is TStringEditLink) then
        raise Exception.Create('no text editor');
      TStringEditLink(lLink as TObject).Edit.Text := aStep[1];
      TStringEditLink(lLink as TObject).Edit.Modified := True;
      vstView.EndEditNode;
    end;
  end else if lVerb = 'editend' then
    vstView.EndEditNode
  else if lVerb = 'editcancel' then
    vstView.CancelEditNode
  else if lVerb = 'viewmenu' then begin
    pmuViewPopup(nil);
    var lItem := FindComponent(aStep[1]);
    if not (lItem is TMenuItem) then
      raise Exception.Create('no menu item ' + aStep[1]);
    ClickItem(TMenuItem(lItem));
  end else if lVerb = 'filter' then begin
    RecordFilter.Clear;
    FlattenBlocks := False;
    FlattenCellChilds := False;
    AssignPersWrldChild := False;
    InheritConflictByParent := True;
    RecordFilter.Ask(rcSignature, True, aStep[1]);
    FilterPreset := True;
    try
      mniNavFilterApplyClick(nil);
    finally
      FilterPreset := False;
    end;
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
      lFocus := vstNav.Handle;
    aFlow.KeysDown(lKeys);
    SendMessage(lFocus, IfThen(lAlt, IntToStr(WM_SYSKEYDOWN), IntToStr(WM_KEYDOWN)).ToInteger, Byte(lKey), IfThen(lAlt, '536870912', '0').ToInteger);
  end else if lVerb = 'rows' then
    FlowRows(aFlow)
  else if lVerb = 'navrows' then
    FlowNavRows(aFlow, nil, 0, StrToInt(aStep[1]))
  else if lVerb = 'widen' then begin
    for var i := 0 to Pred(vstView.Header.Columns.Count) do
      vstView.Header.Columns[i].Width := StrToInt(aStep[1]);
  end else if lVerb = 'scroll' then
    vstView.OffsetXY := Point(-StrToInt(aStep[1]), 0)
  else if lVerb = 'metrics' then
    aFlow.Add(['metrics', Format('row %d header %d font %s %d %d indent %d margin %d', [vstView.DefaultNodeHeight, vstView.Header.Height, vstView.Font.Name, vstView.Font.Height, vstView.Font.Color, vstView.Indent, vstView.TextMargin]),
      Format('panel %d pin %d x %d name %d %d %d %d keep %d %d %d legend %d', [pnlViewTop.Height, bnPinned.Width, bnPinned.Height, edViewFilterName.Left, edViewFilterName.Top, edViewFilterName.Width,
      edViewFilterName.Height, fpnlViewFilterKeep.Left, fpnlViewFilterKeep.Width, fpnlViewFilterKeep.Height, bnLegend.Width]),
      Format('tree %d %d %d %d client %d %d page %d %d', [vstView.Left, vstView.Top, vstView.Width, vstView.Height, vstView.ClientWidth, vstView.ClientHeight, tbsView.Width, tbsView.Height]),
      Format('buffered %s hint %d colour %d lines %d ppi %d', [BoolToStr(vstView.DoubleBuffered, True), Ord(vstView.HintMode), vstView.Color, vstView.Colors.TreeLineColor, CurrentPPI])])
  else if lVerb = 'rebuild' then
    PostResetActiveTree
  else if lVerb = 'ctrlcollapse' then begin
    aFlow.KeysDown([VK_CONTROL]);
    vstView.Expanded[FlowViewNode(aStep[1])] := False;
    aFlow.KeysDown(nil);
  end else if lVerb = 'now' then begin
    Application.ProcessMessages;
    var lShown := '';
    if Assigned(ActiveRecord) then
      lShown := ActiveRecord.Name;
    aFlow.Add(['now', lShown, 'made anew ' + BoolToStr(ViewTreeGeneration <> aFlow.flGeneration, True), 'waiting ' + BoolToStr(tmrPendingSetActive.Enabled, True)]);
    aFlow.flGeneration := ViewTreeGeneration;
  end
  else if lVerb <> 'report' then
    raise Exception.Create('unknown verb ' + aStep[0]);
end;

procedure TxeTestFlowHelper.FlowRows(aFlow: TxeTestFlow);
begin
  for var lNode in vstView.Nodes(False) do begin
    var lLine := StringOfChar(' ', 2 * Integer(vstView.GetNodeLevel(lNode))) + IfThen(vstView.Expanded[lNode], '-', IfThen(lNode.ChildCount > 0, '+', ' '));
    for var i := 0 to Pred(vstView.Header.Columns.Count) do
      lLine := lLine + vstView.Text[lNode, i, False] + ' | ';
    aFlow.Add(['row', lLine]);
  end;
end;

procedure TxeTestFlowHelper.FlowNavRows(aFlow: TxeTestFlow; aParent: PVirtualNode; aLevel, aLevels: Integer);
begin
  var lNode := vstNav.GetFirstChild(aParent);
  var lCount := 0;
  while Assigned(lNode) and (lCount < 40) do begin
    aFlow.Add(['nav', StringOfChar(' ', 2 * aLevel) + FlowNavText(lNode)]);
    if aLevel + 1 < aLevels then
      FlowNavRows(aFlow, lNode, aLevel + 1, aLevels);
    lNode := vstNav.GetNextSibling(lNode);
    Inc(lCount);
  end;
end;

procedure TxeTestFlowHelper.FlowReport(aFlow: TxeTestFlow);
begin
  var lPages := '';
  for var i := 0 to Pred(pgMain.PageCount) do
    if pgMain.Pages[i].TabVisible then
      lPages := lPages + IfThen(lPages <> '', ';') + pgMain.Pages[i].Caption;
  var lActive: string := '-';
  if Assigned(pgMain.ActivePage) then
    lActive := pgMain.ActivePage.Caption;
  aFlow.Add(['  page', lActive, 'tabs=' + lPages, 'title=' + Caption]);

  var lHeader := '';
  for var i := 0 to Pred(vstView.Header.Columns.Count) do
    lHeader := lHeader + '[' + vstView.Header.Columns[i].Text + ']';
  var lShown := 0;
  var lAll := 0;
  var lText := TStringBuilder.Create;
  try
    for var lNode in vstView.Nodes(False) do begin
      Inc(lAll);
      if vstView.FullyVisible[lNode] and not vstView.IsFiltered[lNode] then
        Inc(lShown);
      lText.Append(vstView.GetNodeLevel(lNode)).Append(Ord(vstView.Expanded[lNode])).Append(Ord(vstView.IsVisible[lNode])).Append(Ord(vstView.IsFiltered[lNode]));
      for var i := 0 to Pred(vstView.Header.Columns.Count) do
        lText.Append(vstView.Text[lNode, i, False]).Append(#9);
      lText.Append(#10);
    end;
    var lRecords := '';
    for var lData in ActiveRecords do
      if Assigned(lData.Element) then begin
        lRecords := lRecords + IfThen(lRecords <> '', '; ') + lData.Element.Name;
        if Assigned(lData.Element._File) then
          lRecords := lRecords + ' @ ' + lData.Element._File.FileName
        else
          lRecords := lRecords + ' @ NO FILE';
      end;
    var lOne: string := '-';
    if Assigned(ActiveRecord) then
      lOne := ActiveRecord.Name + ' @ ' + IfThen(Assigned(ActiveRecord._File), 'a file', 'NO FILE');
    aFlow.Add(['  view', 'columns=' + lHeader, 'records=' + lRecords, 'active=' + lOne, 'rows=' + IntToStr(lShown) + '/' + IntToStr(lAll),
      'text=' + THashSHA2.GetHashString(lText.ToString).Substring(0, 12)]);
  finally
    lText.Free;
  end;
  aFlow.Add(['  cell', FlowViewPath(vstViewFocusedNode), 'column=' + IntToStr(vstView.FocusedColumn), 'top=' + FlowViewPath(vstView.TopNode),
    'editing=' + BoolToStr(vstView.IsEditing, True), 'pin=' + IfThen(bnPinned.Enabled, IfThen(bnPinned.Down, 'down', 'up'), 'disabled'),
    'filter=' + edViewFilterName.Text, 'across=' + IntToStr(vstView.OffsetXY.X)]);

  var lSelected := '';
  for var lNode in vstNav.GetSortedSelection(False) do
    lSelected := lSelected + IfThen(lSelected <> '', '; ') + FlowNavText(lNode);
  aFlow.Add(['  nav', 'focused=' + FlowNavText(vstNav.FocusedNode), 'selected=' + lSelected, 'path=' + IfThen(lblPath.Visible, lblPath.Text, 'hidden'),
    'hint=' + IfThen(lblFilterHint.Visible, lblFilterHint.Caption, 'hidden')]);

  var lRows := '';
  for var lNode in vstReferencedBy.Nodes(False) do
    lRows := lRows + IfThen(lRows <> '', '; ') + vstReferencedBy.Text[lNode, 0, False] + ' @ ' + vstReferencedBy.Text[lNode, 2, False];
  aFlow.Add(['  refby', 'tab=' + BoolToStr(tbsReferencedBy.TabVisible, True), tbsReferencedBy.Caption, 'rows=' + lRows]);

  var lBack := 0;
  if Assigned(BackHistory) then
    lBack := BackHistory.Count;
  var lForward := 0;
  if Assigned(ForwardHistory) then
    lForward := ForwardHistory.Count;
  aFlow.Add(['  history', 'back=' + IntToStr(lBack), 'forward=' + IntToStr(lForward)]);
end;

end.
