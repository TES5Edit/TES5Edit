{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeTreeFrame;

{$I xeDefines.inc}

interface

uses
  Vcl.Controls,
  Vcl.Graphics,

  Winapi.Windows,

  VirtualTrees.BaseTree,
  VirtualTrees.Types,
  VirtualEditTree,

  wbConflict,
  wbInterface,

  xeHost,
  xeViewFrame;

type
  TxeTreeFrame = class(TxeFrame, IxeNavigation)
  protected
    {--- IxeNavigation ---}
    function GetConflictView: TwbConflictView; virtual; abstract;
  public
    Views: TArray<TxeViewFrame>;
    FrontView: TxeViewFrame;

    function Tree: TVirtualEditTree; virtual; abstract;
    function MessageControls: TArray<TControl>; virtual; abstract;
    function ShortCaption: string; virtual; abstract;
    procedure Refresh; virtual;
    procedure ShowPathNow; virtual; abstract;
    procedure ApplyPathColor; virtual; abstract;

    procedure TakeLook(aOther: TxeTreeFrame);
    procedure TakeFont(aFont: TFont);
    procedure TakeHeight(aHeight: Integer; aScaleNodes: Boolean);
    procedure TakeColors(aTreeLines: TColor; aSelectionBlend: Byte);
    procedure CloseDown;

    function FollowingView: TxeViewFrame;
    function MoveFocus(aKey: Word): Boolean;

    {--- IxeNavigation ---}
    procedure SelectRecords(const aRecords: TDynMainRecords); virtual; abstract;
    procedure ShowSelection; virtual; abstract;
    function DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean; virtual; abstract;
    function IsDragging: Boolean;
  end;

implementation

{ TxeTreeFrame }

procedure TxeTreeFrame.Refresh;
begin
end;

procedure TxeTreeFrame.TakeLook(aOther: TxeTreeFrame);
begin
  TakeScale(aOther);
  TakeFont(aOther.Tree.Font);
  Tree.Indent := aOther.Tree.Indent;
  Tree.Margin := aOther.Tree.Margin;
  Tree.TextMargin := aOther.Tree.TextMargin;
  TakeColors(aOther.Tree.Colors.TreeLineColor, aOther.Tree.SelectionBlendFactor);
  TakeHeight(aOther.Tree.DefaultNodeHeight, False);
  Tree.Header.Height := aOther.Tree.Header.Height;
end;

procedure TxeTreeFrame.TakeFont(aFont: TFont);
begin
  Tree.Font := aFont;
end;

procedure TxeTreeFrame.TakeHeight(aHeight: Integer; aScaleNodes: Boolean);
begin
  TakeTreeHeight(Tree, aHeight, aScaleNodes);
end;

procedure TxeTreeFrame.TakeColors(aTreeLines: TColor; aSelectionBlend: Byte);
begin
  Tree.Colors.TreeLineColor := aTreeLines;
  Tree.SelectionBlendFactor := aSelectionBlend;
end;

procedure TxeTreeFrame.CloseDown;
begin
  var lTree := Tree;
  if not Assigned(lTree) then
    Exit;
  lTree.OnChange := nil;
  lTree.OnFocusChanged := nil;
  lTree.Clear;
end;

function TxeTreeFrame.FollowingView: TxeViewFrame;
begin
  Result := Views[0];
end;

function TxeTreeFrame.MoveFocus(aKey: Word): Boolean;
begin
  var lNode := Tree.FocusedNode;
  case aKey of
    VK_UP:
      if Assigned(lNode) then
        lNode := Tree.GetPreviousVisible(lNode)
      else
        lNode := Tree.GetLastVisible;
    VK_DOWN:
      if Assigned(lNode) then
        lNode := Tree.GetNextVisible(lNode)
      else
        lNode := Tree.GetFirstVisible;
    VK_LEFT:
      if Assigned(lNode) then
        lNode := Tree.NodeParent[lNode];
    VK_RIGHT:
      if Assigned(lNode) then begin
        Tree.Expanded[lNode] := True;
        lNode := Tree.GetFirstVisibleChild(lNode);
      end;
  end;
  Result := Assigned(lNode);
  if not Result then
    Exit;
  Tree.ClearSelection;
  Tree.FocusedNode := lNode;
  Tree.Selected[Tree.FocusedNode] := True;
  if aKey = VK_LEFT then
    Tree.Expanded[Tree.FocusedNode] := False;
end;

function TxeTreeFrame.IsDragging: Boolean;
begin
  Result := [tsOLEDragging, tsOLEDragPending, tsVCLDragging, tsVCLDragPending] * Tree.TreeStates <> [];
end;

end.
