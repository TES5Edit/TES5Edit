{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit ProcMergeShapes;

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
  TFrameMergeShapes = class(TFrame)
    StaticText1: TStaticText;
    edNames: TLabeledEdit;
    chkExactMatch: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TProcMergeShapes = class(TProcBase)
  private
    Frame: TFrameMergeShapes;
    fNames: array of string;
    fExactMatch: Boolean;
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

constructor TProcMergeShapes.Create(aManager: TProcManager);
begin
  inherited;

  fTitle := 'Merge shapes';
  fSupportedGames := [gtTES3, gtTES4, gtFO3, gtFNV, gtTES5, gtSSE, gtFO4];
  fExtensions := ['nif'];
end;

function TProcMergeShapes.GetFrame(aOwner: TComponent): TFrame;
begin
  Frame := TFrameMergeShapes.Create(aOwner);
  Result := Frame;
end;

procedure TProcMergeShapes.OnShow;
begin
  Frame.edNames.Text := StorageGetString('sNames', Frame.edNames.Text);
  Frame.chkExactMatch.Checked := StorageGetBool('bExactMatch', Frame.chkExactMatch.Checked);
end;

procedure TProcMergeShapes.OnHide;
begin
  StorageSetString('sNames', Frame.edNames.Text);
  StorageSetBool('bExactMatch', Frame.chkExactMatch.Checked);
end;

procedure TProcMergeShapes.OnStart;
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
end;

function TProcMergeShapes.ProcessFile(aFile: TProcFileObject): TBytes;
const
  cColors = ' with colors';

  // the block with the vertices, nil for everything that is no plain shape
  function GetGeometry(aShape: TwbNifBlock): TwbNifBlock;
  begin
    Result := nil;
    if aShape.BlockType = 'BSTriShape' then
      Result := aShape
    else if (aShape.BlockType = 'NiTriShape') or (aShape.BlockType = 'NiTriStrips') then
      Result := TwbNifBlock(aShape.Elements['Data'].LinksTo);
  end;

  // a shape that is linked more than once, or its vertices, is shown with each link; one with a skin, a controller, a collision, particles or additional data is more than its vertices
  function CanMerge(aShape: TwbNifBlock): Boolean;
  begin
    if not Assigned(aShape) or (aShape.GetSkin <> nil) or (aShape.GetController <> nil) or (aShape.GetCollision <> nil) or aShape.IsShared then
      Exit(False);

    var geometry := GetGeometry(aShape);
    if not Assigned(geometry) or (geometry.NativeValues['Num Vertices'] = 0) or (geometry.NativeValues['Num Triangles'] = 0) then
      Exit(False);

    if geometry <> aShape then begin
      var additional := geometry.Elements['Additional Data'];
      Exit(not geometry.IsShared and (not Assigned(additional) or (additional.LinksTo = nil)));
    end;

    var particles := aShape.Elements['Particle Data Size'];
    Result := not Assigned(particles) or (particles.NativeValue = 0);
  end;

  // shapes become one only if they have the same vertex data, and the same transform where it could not be applied
  function GetLayout(aShape, aGeometry: TwbNifBlock): string;
  begin
    Result := BoolToStr(aShape.Hidden);

    // by its numbers, the text of a mirrored rotation is that of another one
    var transform := aShape.Elements['Transform'];
    for var s in ['Scale', 'Translation\X', 'Translation\Y', 'Translation\Z', 'Rotation\m11', 'Rotation\m12', 'Rotation\m13', 'Rotation\m21', 'Rotation\m22', 'Rotation\m23', 'Rotation\m31', 'Rotation\m32', 'Rotation\m33'] do begin
      var v: Double := transform.NativeValues[s];
      if Abs(v) < 0.00005 then
        v := 0;
      Result := Result + Format(' %.4f', [v]);
    end;

    if aGeometry = aShape then
      for var s in ['VF_UV', 'VF_UV_2', 'VF_NORMAL', 'VF_TANGENT', 'VF_LANDDATA', 'VF_EYEDATA', 'VF_FULLPREC'] do
        Result := Result + aGeometry.EditValues['VertexDesc\VF\' + s]
    else begin
      for var s in ['Normals', 'Tangents'] do
        Result := Result + BoolToStr(Assigned(aGeometry.Elements[s]));
      Result := Result + aGeometry.Elements['UV Sets'].Count.ToString;
      // Oblivion has the tangents beside the vertices
      Result := Result + BoolToStr(aShape.ExtraDataByName(sTES4TangentsExtraDataName) <> nil);
    end;
  end;

  function HasColors(aShape, aGeometry: TwbNifBlock): Boolean;
  begin
    if aGeometry = aShape then
      Result := aGeometry.NativeValues['VertexDesc\VF\VF_COLORS'] <> 0
    else
      Result := Assigned(aGeometry.Elements['Vertex Colors']);
  end;

  function HasRoom(dst, src: TwbNifBlock): Boolean;
  begin
    for var s in ['Num Vertices', 'Num Triangles'] do
      if dst.NativeValues[s] + src.NativeValues[s] > High(Word) then
        Exit(False);
    Result := True;
  end;

  procedure merge_arrays(dst, src: TdfElement; aCount: Integer);
  begin
    if not Assigned(dst) then
      Exit;

    // what the source does not have gets default values
    var v := dst.Count;
    dst.Count := v + aCount;
    if Assigned(src) then
      for var i := 0 to Pred(aCount) do
        dst[v + i].Assign(src[i]);
  end;

  procedure merge_tris(dst, src: TdfElement; v: Integer);
  begin
    if not Assigned(src) or not Assigned(dst) then
      Exit;

    var t := dst.Count;
    dst.Count := t + src.Count;
    for var i := 0 to Pred(src.Count) do
      for var s in ['[0]', '[1]', '[2]'] do
        dst[t + i].NativeValues[s] := src[i].NativeValues[s] + v;
  end;

  procedure merge(dst, src: TwbNifBlock);
  begin
    var v: Integer := dst.NativeValues['Num Vertices'];
    var n: Integer := src.NativeValues['Num Vertices'];
    for var s in ['Vertex Data', 'Vertices', 'Normals', 'Tangents', 'Bitangents', 'Vertex Colors'] do
      merge_arrays(dst.Elements[s], src.Elements[s], n);

    var dst_uv := dst.Elements['UV Sets'];
    var src_uv := src.Elements['UV Sets'];
    if Assigned(dst_uv) and Assigned(src_uv) then
      for var i := 0 to Pred(dst_uv.Count) do
        merge_arrays(dst_uv[i], src_uv[i], n);

    merge_tris(dst.Elements['Triangles'], src.Elements['Triangles'], v);
    dst.NativeValues['Num Vertices'] := v + n;
    dst.NativeValues['Num Triangles'] := dst.NativeValues['Num Triangles'] + src.NativeValues['Num Triangles'];
  end;

var
  nif: TwbNifFile;
  n, shape, geometry, first: TwbNifBlock;
  merged: TwbNifBlocks;
  firsts: TStringList;
  children: TdfElement;
  i, j: Integer;
  bMatched: Boolean;
begin
  merged := nil;
  firsts := TStringList.Create;
  nif := TwbNifFile.Create;
  nif.Options := [nfoCollapseLinkArrays, nfoRemoveUnusedStrings];

  try
    nif.LoadFromData(aFile.GetData);

    var nodes := nif.BlocksByType('NiNode', True);

    for n in nodes do begin

      bMatched := False;
      var name: String := n.EditValues['Name'];
      for var s: String in fNames do
        if ( fExactMatch and SameText(name, s) ) or ( not fExactMatch and ContainsText(name, s) ) then
          bMatched := True;

      // the children of a switch or LOD node are alternatives
      if not bMatched or n.IsNiObject('NiSwitchNode') then
        Continue;

      children := n.Elements['Children'];
      if not Assigned(children) then
        Continue;

      firsts.Clear;
      for i := 0 to Pred(children.Count) do begin
        shape := TwbNifBlock(children[i].LinksTo);
        if not CanMerge(shape) then
          Continue;

        // triangulate if strips
        if shape.BlockType = 'NiTriStrips' then begin
          j := shape.Index;
          nif.ConvertBlock(j, 'NiTriShape');
          shape := nif.Blocks[j];
        end;

        shape.ApplyTransform;

        geometry := GetGeometry(shape);
        if geometry.BlockType = 'NiTriStripsData' then begin
          j := geometry.Index;
          nif.ConvertBlock(j, 'NiTriShapeData');
          geometry := nif.Blocks[j];
        end;

        // a shape without colors is white, so it can go to one with colors, not the other way round
        var layout := GetLayout(shape, geometry);
        var idx := firsts.IndexOf(layout + cColors);
        if HasColors(shape, geometry) then
          layout := layout + cColors
        else if idx = -1 then
          idx := firsts.IndexOf(layout);

        // the first one of its kind, or one the last has no room for
        if (idx = -1) or not HasRoom(GetGeometry(TwbNifBlock(firsts.Objects[idx])), geometry) then begin
          idx := firsts.IndexOf(layout);
          if idx <> -1 then
            firsts.Delete(idx);
          firsts.AddObject(layout, shape);
          Continue;
        end;

        first := TwbNifBlock(firsts.Objects[idx]);
        merge(GetGeometry(first), geometry);
        if (Length(merged) = 0) or (merged[High(merged)] <> first) then
          merged := merged + [first];

        children[i].NativeValue := -1;
        shape.RemoveBranch;
      end;
    end;

    for shape in merged do begin
      GetGeometry(shape).UpdateBounds;
      if nif.NifVersion = nfTES4 then
        shape.UpdateTangents(False);
    end;

    if Length(merged) > 0 then
      nif.SaveToData(Result);

  finally
    nif.Free;
    firsts.Free;
  end;

end;

end.
