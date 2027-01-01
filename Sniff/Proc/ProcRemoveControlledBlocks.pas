{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit ProcRemoveControlledBlocks;

interface

uses
  System.Classes,
  System.SysUtils,

  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.Mask,

  SniffProcessor;

type
  TFrameRemoveControlledBlocks = class(TFrame)
    StaticText1: TStaticText;
    edNames: TLabeledEdit;
    chkNotMatching: TCheckBox;
    chkExactMatch: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TProcRemoveControlledBlocks = class(TProcBase)
  private
    Frame: TFrameRemoveControlledBlocks;
    fNames: array of string;
    fExactMatch: Boolean;
    fNotMatching: Boolean;
  public
    constructor Create(aManager: TProcManager); override;
    function GetFrame(aOwner: TComponent): TFrame; override;
    procedure OnShow; override;
    procedure OnHide; override;
    procedure OnStart; override;

    function ProcessFile(aFile: TProcFileObject): TBytes; override;
  end;


implementation

{$R *.dfm}

uses
  System.StrUtils,

  wbDataFormat,
  wbDataFormatNif;

constructor TProcRemoveControlledBlocks.Create(aManager: TProcManager);
begin
  inherited;

  fTitle := 'Remove controlled blocks';
  fSupportedGames := [gtTES4, gtFO3, gtFNV];
  fExtensions := ['nif', 'kf'];
end;

function TProcRemoveControlledBlocks.GetFrame(aOwner: TComponent): TFrame;
begin
  Frame := TFrameRemoveControlledBlocks.Create(aOwner);
  Result := Frame;
end;

procedure TProcRemoveControlledBlocks.OnShow;
begin
  Frame.edNames.Text := StorageGetString('sNames', Frame.edNames.Text);
  Frame.chkExactMatch.Checked := StorageGetBool('bExactMatch', Frame.chkExactMatch.Checked);
  Frame.chkNotMatching.Checked := StorageGetBool('bNotMatching', Frame.chkNotMatching.Checked);
end;

procedure TProcRemoveControlledBlocks.OnHide;
begin
  StorageSetString('sNames', Frame.edNames.Text);
  StorageSetBool('bExactMatch', Frame.chkExactMatch.Checked);
  StorageSetBool('bNotMatching', Frame.chkNotMatching.Checked);
end;

procedure TProcRemoveControlledBlocks.OnStart;
begin
  with TStringList.Create do try
    Delimiter := ',';
    StrictDelimiter := True;
    DelimitedText := Frame.edNames.Text;
    SetLength(fNames, Count);
    for var i: Integer := 0 to Pred(Count) do
      fNames[i] := Trim(Strings[i]);
  finally
    Free;
  end;

  if Length(fNames) = 0 then
    raise Exception.Create('Names field can not be empty');

  fExactMatch := Frame.chkExactMatch.Checked;
  fNotMatching := Frame.chkNotMatching.Checked;
end;

function TProcRemoveControlledBlocks.ProcessFile(aFile: TProcFileObject): TBytes;
var
  nif: TwbNifFile;
  entries, entry: TdfElement;
  Interpolator, Controller: TwbNifBlock;
  i: Integer;
  name: string;
  bMatched, bChanged: Boolean;
begin
  bChanged := False;
  nif := TwbNifFile.Create;
  try
    nif.LoadFromData(aFile.GetData);

    for var block in nif.BlocksByType('NiSequence', True) do begin
      entries := block.Elements['Controlled Blocks'];

      if not Assigned(entries) then
        Continue;

      for i := Pred(entries.Count) downto 0 do begin
        entry := entries[i];

        bMatched := False;
        name := GetControlledBlockName(entry, 'Node Name');
        for var s: String in fNames do
          if ( fExactMatch and SameText(name, s) ) or ( not fExactMatch and ContainsText(name, s) ) then
            bMatched := True;

        bMatched := bMatched xor fNotMatching;

        if bMatched then begin

          Interpolator := TwbNifBlock(entry.Elements['Interpolator'].LinksTo);
          Controller := TwbNifBlock(entry.Elements['Controller'].LinksTo);

          // removing controlled block
          entry.Remove;

          // removing linked blocks branches in kf
          if nif.RootNode.BlockType = 'NiControllerSequence' then begin
            if Assigned(Interpolator) then Interpolator.RemoveBranch;
            if Assigned(Controller) then Controller.RemoveBranch;
          end;

          bChanged := True;
        end;

        block.NativeValues['Num Controlled Blocks'] := entries.Count
      end;

    end;

    if bChanged then
      nif.SaveToData(Result);

  finally
    nif.Free;
  end;

end;



end.
