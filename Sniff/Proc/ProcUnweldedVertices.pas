{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit ProcUnweldedVertices;

interface

uses
  System.Classes,
  System.SysUtils,

  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Mask,
  Vcl.StdCtrls,

  SniffProcessor;

type
  TFrameUnweldedVertices = class(TFrame)
    StaticText1: TStaticText;
    edDistance: TLabeledEdit;
    chkSkipSame: TCheckBox;
    chkReportVertices: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TVertex = packed record X, Y, Z: Single end;
  TVertices = array of TVertex;
  PVertex = ^TVertex;

  TProcUnweldedVertices = class(TProcBase)
  private
    Frame: TFrameUnweldedVertices;
    fDistance: Single;
    fSkipSame: Boolean;
    fReportVertices: Boolean;

    function UnweldedVerticesCount(const aVertices: TVertices; Log: TStrings): Integer;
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
  wbDataFormat,
  wbDataFormatNif;

constructor TProcUnweldedVertices.Create(aManager: TProcManager);
begin
  inherited;

  fTitle := 'Find unwelded vertices';
  fSupportedGames := [gtTES3, gtTES4, gtFO3, gtFNV, gtTES5, gtSSE, gtFO4];
  fExtensions := ['nif'];
  fNoOutput := True;
end;

function TProcUnweldedVertices.GetFrame(aOwner: TComponent): TFrame;
begin
  Frame := TFrameUnweldedVertices.Create(aOwner);
  Result := Frame;
end;

procedure TProcUnweldedVertices.OnShow;
begin
  Frame.edDistance.Text := StorageGetString('sDistance', Frame.edDistance.Text);
  Frame.chkSkipSame.Checked := StorageGetBool('bSkipSame', Frame.chkSkipSame.Checked);
  Frame.chkReportVertices.Checked := StorageGetBool('bReportVertices', Frame.chkReportVertices.Checked);
end;

procedure TProcUnweldedVertices.OnHide;
begin
  StorageSetString('sDistance', Frame.edDistance.Text);
  StorageSetBool('bSkipSame', Frame.chkSkipSame.Checked);
  StorageSetBool('bReportVertices', Frame.chkReportVertices.Checked);
end;

procedure TProcUnweldedVertices.OnStart;
begin
  fSkipSame := Frame.chkSkipSame.Checked;
  fReportVertices := Frame.chkReportVertices.Checked;

  fDistance := StrToFloatDef(Frame.edDistance.Text, 0);
  if fDistance <= 0 then
    raise Exception.Create('Distance is not a float value or zero');
end;

function TProcUnweldedVertices.UnweldedVerticesCount(const aVertices: TVertices; Log: TStrings): Integer;
var
  i, j: Integer;
begin
  Result := 0;
  var lMaxSquared := fDistance * fDistance;
  for i := Low(aVertices) to Pred(High(aVertices)) do
    for j := Succ(i) to High(aVertices) do begin
      var lX := aVertices[j].X - aVertices[i].X;
      if Abs(lX) > fDistance then
        Continue;

      var lY := aVertices[j].Y - aVertices[i].Y;
      var lZ := aVertices[j].Z - aVertices[i].Z;
      if lX * lX + lY * lY + lZ * lZ > lMaxSquared then
        Continue;

      if not (fSkipSame and CompareMem(@aVertices[i], @aVertices[j], SizeOf(TVertex))) then begin

        if fReportVertices then
          Log.Add(Format(#9'[%d] (%s, %s, %s) <-> [%d] (%s, %s, %s)', [
            i,
            dfFloatToStr(aVertices[i].X),
            dfFloatToStr(aVertices[i].Y),
            dfFloatToStr(aVertices[i].Z),
            j,
            dfFloatToStr(aVertices[j].X),
            dfFloatToStr(aVertices[j].Y),
            dfFloatToStr(aVertices[j].Z)
          ]));

        Inc(Result);
      end;

    end;
end;

function TProcUnweldedVertices.ProcessFile(aFile: TProcFileObject): TBytes;
var
  nif: TwbNifFile;
  Log: TStringList;
  i, j: Integer;
  block: TwbNifBlock;
  entries, entry: TdfElement;
  verts: TVertices;
  data: TBytes;
begin
  Log := TStringList.Create;
  nif := TwbNifFile.Create;
  try
    nif.LoadFromData(aFile.GetData);

    for i := 0 to Pred(nif.BlocksCount) do begin
      block := nif.Blocks[i];

      if block.IsNiObject('NiTriBasedGeomData') then begin
        entries := block.Elements['Vertices'];
        if not Assigned(entries) then
          Continue;

        SetLength(verts, entries.Count);
        entries.SaveToData(data);
        System.Move(data[0], verts[0], Length(data));
      end

      else if block.IsNiObject('BSTriShape') then begin
        entries := block.Elements['Vertex Data'];
        if not Assigned(entries) then
          entries := block.Elements['Vertices'];

        if not Assigned(entries) then
          Continue;

        if (entries.Count = 0) or not Assigned(entries[0].Elements['Vertex']) then
          Continue;

        SetLength(verts, entries.Count);
        for j := Low(verts) to High(verts) do begin
          entry := entries[j].Elements['Vertex'];
          verts[j].X := entry.NativeValues['X'];
          verts[j].Y := entry.NativeValues['Y'];
          verts[j].Z := entry.NativeValues['Z'];
        end;

      end else
        Continue;

      {SetLength(verts, 2);
      with verts[0] do begin X := 1; Y:= 1; Z := 1; end;
      with verts[1] do begin X := 1.1; Y:= 1.1; Z := 1.1; end;}

      j := UnweldedVerticesCount(verts, Log);
      if j > 0 then begin
        Log.Add(#9 + IntToStr(j) + ' unwelded vertices [' + IntToStr(Round(j/Length(verts)*100)) + '%] in ' + Block.Name);
        if fReportVertices then
          Log.Add('');
      end;

    end;

    if Log.Count > 0 then begin
      Log.Insert(0, aFile.FileName);
      Log.Add('');
      fManager.AddMessages(Log);
    end;

  finally
    nif.Free;
    Log.Free;
  end;

end;


end.
