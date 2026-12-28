{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeHost;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.IniFiles,
  System.SysUtils,
  System.Types,

  Vcl.Forms,

  VirtualEditTree,

  wbConflict,
  wbInterface,

  xeCells;

type
  TxeColumnFit = (cfStandard, cfAll, cfText, cfSmart);
  TxePage = (xpView, xpReferencedBy, xpOther);
  TxeViewCommand = (vcAdd, vcRemoveOrClear, vcCreateModGroup);
  TxeNavCommand = (ncAdd, ncRemove, ncChangeIdentity, ncCreateModGroup);
  TxeFilesBy = (fbColumn, fbLoadOrder, fbFileName);

  TxeViewOptions = class
  public
    ColumnWidth    : Integer;
    ColumnFit      : TxeColumnFit;
    ShowDelay      : Integer;
    HideNoConflict : Boolean;
    StickTo        : string;
    constructor Create;
  end;

  TxeFrame = class;

  IxeNavigation = interface
    ['{5F2B9D0B-6C0E-4C63-9B39-6E8E1F0A7E11}']
    function GetConflictView: TwbConflictView;
    procedure SelectRecords(const aRecords: TDynMainRecords);
    procedure ShowSelection;
    function DraggedElement(aSource: TObject; out aElement: IwbElement): Boolean;
    function IsDragging: Boolean;
    property ConflictView: TwbConflictView read GetConflictView;
  end;

  IxeHost = interface
    ['{0C0E0F55-9F0D-4B0C-8B1F-3B7E3C7A5D22}']
    function GetFiles: TwbFiles;
    function GetSettings: TMemIniFile;
    function GetViewOptions: TxeViewOptions;
    function GetCells: TxeCells;

    function InNestedLoop: Boolean;
    function IsFree: Boolean;
    procedure UserActed;
    procedure PostAddMessage(const s: string);
    procedure HoldMessages;
    procedure ReleaseMessages;
    procedure AskForTurn;
    function ScaleSize(aSize: Integer): Integer;

    function EditWarn: Boolean;
    function TranslationAllows(const aElement: IwbElement): Boolean;
    function TranslationAllowsDrop(const aTarget: IwbElement; aTargetIndex: Integer; const aSource: IwbElement): Boolean;
    function AddRequiredMasters(const aTarget: IwbElement; aIndex: Integer; const aSource: IwbElement): Boolean;

    function GetMonospaceFontName: string;
    function FilesBy: TxeFilesBy;
    function InfosByPrevious: Boolean;

    function HasScript: Boolean;
    function ScriptAccepts(const aMainRecord: IwbMainRecord): Boolean;
    function ReachableIsBuilt: Boolean;
    procedure BuildAllRef;
    procedure PerformLongAction(const aDesc, aProgress: string; const aAction: TProc; aCancelable: Boolean = False);
    procedure PerformSearch(const aDesc: string; const aAction: TProc);

    procedure RunNavCommand(aNavigation: TxeFrame; aCommand: TxeNavCommand);
    procedure NameTree(aNavigation: TxeFrame);
    procedure ShowPath(aNavigation: TxeFrame; const aPath: string);
    procedure ColorPath(aNavigation: TxeFrame; aConflictAll: TConflictAll; aConflictThis: TConflictThis);

    function RunViewCommand(aView: TxeFrame; aCommand: TxeViewCommand; aEvenWithChoices: Boolean): Boolean;
    procedure ShowLegend(aShow: Boolean);

    function ViewIsChanging: Boolean;
    procedure ViewChanging(aView: TxeFrame; aShows: Boolean);
    procedure ViewShown(aView: TxeFrame; aKeepPage: Boolean);
    procedure ViewChanged(aView: TxeFrame);
    procedure ViewWanted(aView: TxeFrame);
    procedure NameView(aView: TxeFrame; const aName: string);

    function IsInFront(aView: TxeFrame): Boolean;
    function PageInFront(aView: TxeFrame; out aOther: TObject): TxePage;
    procedure ShowPage(aView: TxeFrame; aPage: TxePage; aOther: TObject = nil);

    property Files: TwbFiles read GetFiles;
    property Settings: TMemIniFile read GetSettings;
    property ViewOptions: TxeViewOptions read GetViewOptions;
    property Cells: TxeCells read GetCells;
    property MonospaceFontName: string read GetMonospaceFontName;
  end;

  TxeFrame = class(TFrame)
  private
    frHost   : IxeHost;
    frScales : TArray<TPoint>;
  protected
    procedure ChangeScale(M, D: Integer; isDpiChange: Boolean); override;
    procedure TakeTreeHeight(aTree: TVirtualEditTree; aHeight: Integer; aScaleNodes: Boolean);
    property Host: IxeHost read frHost;
  public
    constructor CreateFor(aOwner: TComponent; const aHost: IxeHost);
    procedure TakeScale(aOther: TxeFrame);
  end;

implementation

{ TxeViewOptions }

constructor TxeViewOptions.Create;
begin
  inherited Create;
  ColumnWidth := 200;
  ShowDelay := 50;
end;

{ TxeFrame }

constructor TxeFrame.CreateFor(aOwner: TComponent; const aHost: IxeHost);
begin
  frHost := aHost;
  inherited Create(aOwner);
end;

procedure TxeFrame.ChangeScale(M, D: Integer; isDpiChange: Boolean);
begin
  if not isDpiChange then
    frScales := frScales + [Point(M, D)];
  inherited;
end;

procedure TxeFrame.TakeScale(aOther: TxeFrame);
begin
  for var lScale in aOther.frScales do
    ScaleBy(lScale.X, lScale.Y);
end;

procedure TxeFrame.TakeTreeHeight(aTree: TVirtualEditTree; aHeight: Integer; aScaleNodes: Boolean);
begin
  aTree.HandleNeeded;
  if aScaleNodes and (aHeight > 0) and (aTree.DefaultNodeHeight <> aHeight) then
    aTree.ScaleNodeHeights(aHeight, aTree.DefaultNodeHeight);
  aTree.DefaultNodeHeight := aHeight;
  aTree.Header.Height := aHeight + 3;
end;

end.
