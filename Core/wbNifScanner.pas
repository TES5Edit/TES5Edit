{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbNifScanner;

interface

uses
  System.Classes,
  System.SysUtils;

const
  SLSF1_Environment_Mapping = 1 shl 7;
  SLSF2_Vertex_Colors = 1 shl 5;

type
  TNifCheck = (ncBSX, ncStringIndex, ncMultiName, ncShader, ncVertexColor);
  TNifCheckSet = set of TNifCheck;

  TNodeRef = Integer;
  TNiFlags = ShortInt;
  TNiFloat = Single;
  TNiVector3 = packed record
    X, Y, Z: TNiFloat;
  end;
  TNiMatrix33 = array [0..2, 0..2] of TNiFloat;
  TNiColor4 = packed record
    R, G, B, A: TNiFloat;
  end;
  TNiTexCoord = packed record
    X, Y: TNiFloat;
  end;

  TNiFile = class;

  TBaseNiNode = class
  protected
    NiFile: TNiFile;
    data: TBinaryReader;
    // read string terminated by $0A
    function ReadLineString: string;
    // read null terminated string, 1 byte prefix with length including null
    function ReadShortString: string;
    // read string with 4 byte prefix
    function ReadSizedString: string;
    // read string or string by index
    function ReadString: string;
    // read 4 byte number of entries of at least aEntrySize bytes each
    function ReadCount(aEntrySize: Integer): Integer;
  public
    Index: Integer;
    Name: string;
    constructor Create(aNiFile: TNiFile; aIndex: Integer); virtual;
    destructor Destroy; override; final;
    procedure Load(aStream: TStream); virtual;
  end;

  TNiHeader = class(TBaseNiNode)
  public
    Version: Cardinal;
    UserVersion, UserVersion2: Cardinal;
    Endianness: Byte;
    Creator, ExportInfo1, ExportInfo2: string;
    NodeCount: Integer;
    NodeTypes: array of string;
    NodeTypeIndex: array of word;
    NodeSizes: array of Cardinal;
    NodeStrings: array of string;
    NodeOffsets: array of integer;
    constructor Create(aNiFile: TNiFile; aIndex: Integer); override; final;
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeNiNode = class(TBaseNiNode)
  public
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeBSFadeNode = class(TBaseNiNode)
  public
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeBSXFlags = class(TBaseNiNode)
  public
    Flags: Cardinal;
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeNiAlphaProperty = class(TBaseNiNode)
  public
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeNamed = class(TBaseNiNode)
  public
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeBSShaderTextureSet = class(TBaseNiNode)
  public
    Textures: array of string;
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeBSLightingShaderProperty = class(TBaseNiNode)
  public
    SkyrimShaderType: Cardinal;
    ExtraData: array of TNodeRef;
    Controller: TNodeRef;
    ShaderFlags1: Cardinal;
    ShaderFlags2: Cardinal;
    UVOffset: TNiTexCoord;
    UVScale: TNiTexCoord;
    TextureSet: TNodeRef;
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeBSEffectShaderProperty = class(TBaseNiNode)
  public
    SourceTexture: string;
    GreyScaleTexture: string;
    EnvMapTexture: string;
    NormalTexture: string;
    EnvMaskTexture: string;
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeNiTriShape = class(TBaseNiNode)
  public
    ExtraData: array of TNodeRef;
    Controller: TNodeRef;
    Flags: TNiFlags;
    UnknownShort1: word;
    Translation: TNiVector3;
    Rotation: TNiMatrix33;
    Scale: TNiFloat;
    Properties: array of TNodeRef;
    CollisionObject: TNodeRef;
    ShapeData: TNodeRef;
    SkinInstance: TNodeRef;
    MaterialName: array of string;
    MaterialExtraData: array of integer;
    ActiveMaterial: integer;
    DirtyFlag: Boolean;
    BSProperties: array of TNodeRef;
    procedure Load(aStream: TStream); override;
  end;

  TNodeNiTriShapeData = class(TBaseNiNode)
  public
    NumVertices: word;
    KeepFlags: Byte;
    CompressFlags: Byte;
    HasVertices: Boolean;
    Vertices: array of TNiVector3;
    BSNumUVSets: word;
    SkyrimMaterial: Cardinal;
    HasNormals: Boolean;
    Normals: array of TNiVector3;
    Tangents: array of TNiVector3;
    Bitangents: array of TNiVector3;
    Center: TNiVector3;
    Radius: TNiFloat;
    HasVertexColors: Boolean;
    VertexColors: array of TNiColor4;
    UVSets: array of array of TNiTexCoord;
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeNiTriStrips = class(TNodeNiTriShape)
  public
    procedure Load(aStream: TStream); override; final;
  end;

  TNodeBSLODTriShape = class(TNodeNiTriShape)
  public
    procedure Load(aStream: TStream); override; final;
  end;

  TNiFile = class
  public
    Header: TNiHeader;
    Nodes: array of TBaseNiNode;
    constructor Create;
    destructor Destroy; override; final;
    function Load(aStream: TStream): Boolean;
    function GetNode(aRef: TNodeRef): TBaseNiNode;
  end;

function NifBlockList(const aNifData: TBytes; aBlocks: TStrings): Boolean;
function NifTextures(const aNifData: TBytes; aTextures: TStrings): Boolean;
function NifTexturesUVRange(const aNifData: TBytes; UVRange: Single; aTextures: TStrings): Boolean;

var
  wbWarningCallback: procedure(aCheck: TNifCheck; aNode: TBaseNiNode; aMessage: string);


implementation

uses
  wbDataFormat,
  wbDataFormatNif;

const
  // Fallout 76: from here on a shader property starts with its name, and names a material or holds textures of its own
  cLaterShaders = 155;

//===========================================================================
function TBaseNiNode.ReadLineString: string;
var
  c: Char;
begin
  Result := '';
  repeat
    c := Char(data.ReadByte);
    if c <> #$0A then
      Result := Result + c;
  until c = #$0A;
end;

//===========================================================================
function TBaseNiNode.ReadShortString: string;
var
  i: byte;
begin
  i := data.ReadByte;
  if i > 0 then begin
    Result := TEncoding.ASCII.GetString(data.ReadBytes(i - 1));
    data.ReadByte; // skip null
  end else
    Result := '';
end;

//===========================================================================
function TBaseNiNode.ReadSizedString: string;
var
  i: integer;
begin
  i := data.ReadInt32;
  if (i < 0) or (i > 4000) then
    raise Exception.Create('Probably invalid Nif file, SizedString length > 4000');

  Result := TEncoding.ASCII.GetString(data.ReadBytes(i));
end;

//===========================================================================
function TBaseNiNode.ReadString: string;
var
  i: Integer;
begin
  // string is an index into strings table if version >= 20.1.0.3
  if NiFile.Header.Version >= $14010003 then begin
    i := data.ReadInt32;
    if (Length(NiFile.Header.NodeStrings) <> 0) and (i >= Low(NiFile.Header.NodeStrings)) and (i <= High(NiFile.Header.NodeStrings)) then
      Result := NiFile.Header.NodeStrings[i]
    else begin
      if Assigned(wbWarningCallback) and (i <> -1) then
        wbWarningCallback(ncStringIndex, Self, 'String index ' + IntToStr(i) + ' out of range in NiHeader strings table');
      Result := '';
    end;
  end else
    Result := ReadSizedString;
end;

//===========================================================================
function TBaseNiNode.ReadCount(aEntrySize: Integer): Integer;
var
  n: Cardinal;
begin
  n := data.ReadUInt32;
  if Int64(n) * aEntrySize > data.BaseStream.Size - data.BaseStream.Position then
    raise Exception.Create('Invalid Nif file, ' + UIntToStr(n) + ' entries are more than it holds');
  Result := n;
end;

//===========================================================================
procedure TBaseNiNode.Load(aStream: TStream);
begin
  if not Assigned(aStream) then
    raise Exception.Create('Invalid data stream');

  data := TBinaryReader.Create(aStream);
end;

//===========================================================================
constructor TBaseNiNode.Create(aNiFile: TNiFile; aIndex: Integer);
begin
  NiFile := aNiFile;
  Index := aIndex;
end;

//===========================================================================
destructor TBaseNiNode.Destroy;
begin
  if Assigned(data) then
    data.Free;
end;

//===========================================================================
constructor TNiHeader.Create(aNiFile: TNiFile; aIndex: Integer);
begin
  inherited;
end;

//===========================================================================
procedure TNiHeader.Load(aStream: TStream);
const
  NifMagic = 'Gamebryo File Format';
var
  i: Integer;
  j, n: Cardinal;
begin
  inherited;

  if TEncoding.ASCII.GetString(data.ReadBytes(Length(NifMagic))) <> NifMagic then
    raise Exception.Create('Invalid nif file signature');

  // skip the rest of header
  ReadLineString;

  // Version, Skyrim is $14020007
  Version := data.ReadUInt32;
  if Version < $14000000 then
    raise Exception.Create('Unsupported Nif file version');

  // Endianness
  if Version >= $14000004 then
    Endianness := data.ReadByte;

  // User version
  UserVersion := data.ReadUInt32;

  // Number of nodes
  NodeCount := data.ReadInt32;
  if (NodeCount < 0) or (NodeCount > 5000) then
    raise Exception.Create('Probably invalid Nif file, NifNumBlocks > 5000');

  // User version 2
  UserVersion2 := data.ReadUInt32;

  // Export Info \ Author
  Creator := ReadShortString;
  // Export Info \ Unknown Int
  if UserVersion2 > 130 then
    data.ReadUInt32;
  // Export Info \ Process Script
  if UserVersion2 < 131 then
    ReadShortString;
  // Export Info \ Export Script
  ReadShortString;
  // Export Info \ Max Filepath
  if UserVersion2 >= 103 then
    ReadShortString;

  // Num Block Types
  n := data.ReadUInt16;
  if n > 1000 then
    raise Exception.Create('Probably invalid Nif file, NifNumBlockTypes > 1000');

  if n > 0 then begin
    SetLength(NodeTypes, n);
    for i := Low(NodeTypes) to High(NodeTypes) do
      NodeTypes[i] := ReadSizedString;
  end;

  // block type index
  SetLength(NodeTypeIndex, NodeCount);
  for i := Low(NodeTypeIndex) to High(NodeTypeIndex) do
    NodeTypeIndex[i] := data.ReadUInt16;

  // Block sizes
  if Version >= $14020007 then begin
    SetLength(NodeSizes, NodeCount);
    for i := Low(NodeSizes) to High(NodeSizes) do
      NodeSizes[i] := data.ReadUInt32;
  end;

  // Oblivion meshes
  if Length(NodeSizes) = 0 then
    //raise Exception.Create('Unsupported Nif version, no block sizes data');
    Exit;

  // strings in header
  if Version >= $14010003 then begin
    n := ReadCount(4);
    data.ReadUInt32; // skip max string length
    if n > 0 then begin
      SetLength(NodeStrings, n);
      for i := Low(NodeStrings) to High(NodeStrings) do
        NodeStrings[i] := ReadSizedString;
    end;
  end;
  n := ReadCount(4);
  for i := 1 to n do
    data.ReadUInt32;

  // calculate blocks offsets
  SetLength(NodeOffsets, NodeCount);
  j := aStream.Position;
  for i := Low(NodeOffsets) to High(NodeOffsets) do begin
    NodeOffsets[i] := j;
    j := j + NodeSizes[i];
  end;
end;

//===========================================================================
procedure TNodeNiNode.Load(aStream: TStream);
begin
  inherited;
  Name := ReadString;
end;

//===========================================================================
procedure TNodeBSFadeNode.Load(aStream: TStream);
begin
  inherited;
  Name := ReadString;
end;

//===========================================================================
procedure TNodeBSXFlags.Load(aStream: TStream);
begin
  inherited;
  Name := ReadString;
  Flags := data.ReadUInt32;
end;

//===========================================================================
procedure TNodeNiAlphaProperty.Load(aStream: TStream);
begin
  inherited;
  Name := ReadString;
end;

//===========================================================================
procedure TNodeNamed.Load(aStream: TStream);
begin
  inherited;
  Name := ReadString;
end;

//===========================================================================
procedure TNodeBSShaderTextureSet.Load(aStream: TStream);
var
  i: Integer;
  n: Cardinal;
begin
  inherited;
  n := ReadCount(4);
  SetLength(Textures, n);
  for i := Low(Textures) to High(Textures) do
    Textures[i] := ReadSizedString;
end;

//===========================================================================
procedure TNodeBSLightingShaderProperty.Load(aStream: TStream);
var
  i: Integer;
  n: Cardinal;
begin
  inherited;
  SkyrimShaderType := data.ReadUInt32;
  Name := ReadString;
  n := ReadCount(4); // Num Extra Data List
  if n > 0 then begin
    SetLength(ExtraData, n);
    for i := Low(ExtraData) to High(ExtraData) do
      ExtraData[i] := data.ReadInt32;
  end;
  Controller := data.ReadInt32;
  if NiFile.Header.UserVersion = 12 then begin
    ShaderFlags1 := data.ReadInt32;
    ShaderFlags2 := data.ReadInt32;
  end;
  aStream.Read(UVOffset, SizeOf(UVOffset));
  aStream.Read(UVScale, SizeOf(UVScale));
  TextureSet := data.ReadInt32;
  // don't need the rest
end;


//===========================================================================
procedure TNodeBSEffectShaderProperty.Load(aStream: TStream);
var
  n: Cardinal;
begin
  inherited;
  Name := ReadString;
  n := ReadCount(4); // Num Extra Data List
  data.ReadBytes(SizeOf(Integer) * n); // Extra Data List
  data.ReadInt32; // Controller
  data.ReadInt32; // Shader Flags 1
  data.ReadInt32; // Shader Flags 2
  data.ReadBytes(8); // UV Offset
  data.ReadBytes(8); // UV Scale
  SourceTexture := ReadSizedString;
  data.ReadInt32; // Texture clamp mode
  data.ReadBytes(SizeOf(Single) * 10); // different falloff and emissive data
  GreyScaleTexture := ReadSizedString;
  if (NiFile.Header.Version = $14020007) and (NiFile.Header.UserVersion2 = 130) then begin
    EnvMapTexture := ReadSizedString;
    NormalTexture := ReadSizedString;
    EnvMaskTexture := ReadSizedString;
  end;
end;

//===========================================================================
procedure TNodeNiTriShape.Load(aStream: TStream);
var
  i: Integer;
  n: Cardinal;
begin
  inherited;
  Name := ReadString;
  n := ReadCount(4); // Num Extra Data List
  if n > 0 then begin
    SetLength(ExtraData, n);
    for i := Low(ExtraData) to High(ExtraData) do
      ExtraData[i] := data.ReadInt32;
  end;
  Controller := data.ReadInt32;
  Flags := data.ReadUInt16;
  if (NiFile.Header.Version >= $14020007) and (NiFile.Header.UserVersion >= 11) and (NiFile.Header.UserVersion2 >= 26) then
    UnknownShort1 := data.ReadUInt16;
  aStream.Read(Translation, SizeOf(Translation));
  aStream.Read(Rotation, SizeOf(Rotation));
  Scale := data.ReadSingle;
  if (NiFile.Header.Version < $14020007) or (NiFile.Header.UserVersion <= 11) then begin
    n := ReadCount(4); // Num Properties
    if n > 0 then begin
      SetLength(Properties, n);
      for i := Low(Properties) to High(Properties) do
        Properties[i] := data.ReadInt32;
    end;
  end;
  CollisionObject := data.ReadInt32;
  ShapeData := data.ReadInt32;
  SkinInstance := data.ReadInt32;
  if NiFile.Header.Version >= $14020007 then begin
    n := ReadCount(8); // Num Materials
    if n > 0 then begin
      SetLength(MaterialName, n);
      for i := Low(MaterialName) to High(MaterialName) do
        MaterialName[i] := ReadString;
      SetLength(MaterialExtraData, n);
      for i := Low(MaterialExtraData) to High(MaterialExtraData) do
        MaterialExtraData[i] := data.ReadInt32;
    end;
    ActiveMaterial := data.ReadInt32;
    DirtyFlag := data.ReadBoolean;
    SetLength(BSProperties, 2);
    for i := Low(BSProperties) to High(BSProperties) do
      BSProperties[i] := data.ReadInt32;
  end;
end;

//===========================================================================
procedure TNodeNiTriShapeData.Load(aStream: TStream);
var
  i: Integer;
  n: Cardinal;
begin
  inherited;
  data.ReadInt32;
  NumVertices := data.ReadUInt16;
  KeepFlags := data.ReadByte;
  CompressFlags := data.ReadByte;
  HasVertices := data.ReadBoolean;
  if HasVertices then begin
    SetLength(Vertices, NumVertices);
    aStream.Read(Vertices[0], SizeOf(TNiVector3) * NumVertices);
  end;
  if (NiFile.Header.Version >= $14020007) and (NiFile.Header.UserVersion >= 11) then
    BSNumUVSets := data.ReadUInt16;
  if (NiFile.Header.Version >= $14020007) and (NiFile.Header.UserVersion = 12) then
    SkyrimMaterial := data.ReadUInt32;
  HasNormals := data.ReadBoolean;
  if HasNormals then begin
    SetLength(Normals, NumVertices);
    aStream.Read(Normals[0], SizeOf(TNiVector3) * NumVertices);
    if BSNumUVSets and 61440 <> 0 then begin
      SetLength(Tangents, NumVertices);
      aStream.Read(Tangents[0], SizeOf(TNiVector3) * NumVertices);
    end;
    if BSNumUVSets and 61440 <> 0 then begin
      SetLength(Bitangents, NumVertices);
      aStream.Read(Bitangents[0], SizeOf(TNiVector3) * NumVertices);
    end;
  end;
  aStream.Read(Center, SizeOf(Center));
  Radius := data.ReadSingle;
  HasVertexColors := data.ReadBoolean;
  if HasVertexColors then begin
    SetLength(VertexColors, NumVertices);
    aStream.Read(VertexColors[0], SizeOf(TNiColor4) * NumVertices);
  end;
  // number of uv sets
  n := BSNumUVSets and 1;
  if n > 0 then begin
    SetLength(UVSets, n);
    for i := Low(UVSets) to High(UVSets) do begin
      SetLength(UVSets[i], NumVertices);
      aStream.Read(UVSets[i][0], SizeOf(TNiTexCoord) * NumVertices);
    end;
  end;
  // don't need the rest
end;

//===========================================================================
procedure TNodeNiTriStrips.Load(aStream: TStream);
begin
  // same as NiTriShape loader
  inherited;
end;

//===========================================================================
procedure TNodeBSLODTriShape.Load(aStream: TStream);
begin
  // same as NiTriShape loader
  inherited;
end;

//===========================================================================
constructor TNiFile.Create;
begin
  //
end;

//===========================================================================
destructor TNiFile.Destroy;
var
  i: integer;
begin
  Header.Free;
  if Length(Nodes) > 0 then
    for i := Low(Nodes) to High(Nodes) do
      if Assigned(Nodes[i]) then
        Nodes[i].Free;
end;

//===========================================================================
function TNiFile.GetNode(aRef: TNodeRef): TBaseNiNode;
var
  i: integer;
begin
  Result := nil;
  for i := Low(Nodes) to High(Nodes) do
    if Assigned(Nodes[i]) and (Nodes[i].Index = aRef) then begin
      Result := Nodes[i];
      Break;
    end;
end;

//===========================================================================
function TNiFile.Load(aStream: TStream): Boolean;
var
  i: integer;
  NodeType: string;
begin
  Header := TNiHeader.Create(Self, Low(Integer));
  Header.Load(aStream);

  Result := Length(Header.NodeSizes) > 0;
  if not Result then
    Exit;

  SetLength(Nodes, Header.NodeCount);
  for i := Low(Nodes) to High(Nodes) do begin
    if Header.NodeTypeIndex[i] >= Length(Header.NodeTypes) then
      raise Exception.Create('Invalid Nif file, a block of an unknown type');
    NodeType := Header.NodeTypes[Header.NodeTypeIndex[i]];
    aStream.Position := Header.NodeOffsets[i];
    if NodeType = 'NiNode' then
      Nodes[i] := TNodeNiNode.Create(Self, i)
    else if NodeType = 'BSXFlags' then
      Nodes[i] := TNodeBSXFlags.Create(Self, i)
    else if NodeType = 'NiTriShape' then
      Nodes[i] := TNodeNiTriShape.Create(Self, i)
    else if NodeType = 'NiTriShapeData' then
      Nodes[i] := TNodeNiTriShapeData.Create(Self, i)
    else if NodeType = 'BSLODTriShape' then
      Nodes[i] := TNodeBSLODTriShape.Create(Self, i)
    else if NodeType = 'NiTriStrips' then
      Nodes[i] := TNodeNiTriStrips.Create(Self, i)
    else if NodeType = 'BSFadeNode' then
      Nodes[i] := TNodeBSFadeNode.Create(Self, i)
    else if NodeType = 'BSShaderTextureSet' then
      Nodes[i] := TNodeBSShaderTextureSet.Create(Self, i)
    else if (Header.UserVersion2 >= cLaterShaders) and ((NodeType = 'BSLightingShaderProperty') or (NodeType = 'BSEffectShaderProperty')) then
      Nodes[i] := TNodeNamed.Create(Self, i)
    else if NodeType = 'BSLightingShaderProperty' then
      Nodes[i] := TNodeBSLightingShaderProperty.Create(Self, i)
    else if NodeType = 'BSEffectShaderProperty' then
      Nodes[i] := TNodeBSEffectShaderProperty.Create(Self, i)
    else if NodeType = 'NiAlphaProperty' then
      Nodes[i] := TNodeNiAlphaProperty.Create(Self, i)
    else if (NodeType = 'BSTriShape') or (NodeType = 'BSSubIndexTriShape') or (NodeType = 'BSMeshLODTriShape') or
      (NodeType = 'BSDynamicTriShape') or (NodeType = 'BSSegmentedTriShape') or (NodeType = 'BSGeometry') then
      Nodes[i] := TNodeNamed.Create(Self, i)
    else
      Nodes[i] := TBaseNiNode.Create(Self, i);

    if Assigned(Nodes[i]) then
      Nodes[i].Load(aStream);
  end;
end;

//===========================================================================
procedure StringsRemoveEmptyAndTrim(sl: TStrings);
var
  i: integer;
  s: string;
begin
  // remove empty lines, trim others
  for i := Pred(sl.Count) downto 0 do begin
    s := Trim(sl[i]);
    if s = '' then
      sl.Delete(i)
    else
      sl[i] := s;
  end;
end;

//===========================================================================
// Get the list of all blocks: index, name and type
function NifBlockList(const aNifData: TBytes; aBlocks: TStrings): Boolean;
var
  bs: TBytesStream;
  nif: TNiFile;
  n: TBaseNiNode;
  i: integer;
begin
  Result := False;
  if Assigned(aBlocks) then
    aBlocks.Clear
  else
    Exit;

  bs := TBytesStream.Create(aNifData);
  nif := TNiFile.Create;
  try
    if not nif.Load(bs) then
      Exit;
    for i := Low(nif.Nodes) to High(nif.Nodes) do begin
      n := nif.Nodes[i];
      if not Assigned(n) then
        Continue;
      aBlocks.AddObject(n.Name + '=' + nif.Header.NodeTypes[nif.Header.NodeTypeIndex[i]], Pointer(n.Index));
    end;
    StringsRemoveEmptyAndTrim(aBlocks);
    Result := True;
  finally
    nif.Free;
    bs.Free;
  end;
end;

//===========================================================================
procedure AddLaterTextures(const aNifData: TBytes; aTextures: TStrings);
begin
  var lNif := TwbNifFile.Create;
  try
    lNif.LaterGames := True;
    lNif.LoadFromData(aNifData);
    for var lAsset in lNif.GetAssets do
      if lAsset.EditValue.EndsWith('.dds', True) then
        if lAsset.Parent.Name = 'Textures' then
          aTextures.AddObject(lAsset.EditValue, Pointer(lAsset.Index))
        else
          aTextures.Add(lAsset.EditValue);
  finally
    lNif.Free;
  end;
end;

//===========================================================================
// Get the list of all textures from Nif data into aTextures
// from all nif nodes that can contain texture file names
function NifTextures(const aNifData: TBytes; aTextures: TStrings): Boolean;
var
  bs: TBytesStream;
  nif: TNiFile;
  n: TBaseNiNode;
  i, j: integer;
begin
  Result := False;

  if Length(aNifData) = 0 then
    Exit;

  if Assigned(aTextures) then
    aTextures.Clear
  else
    Exit;

  bs := TBytesStream.Create(aNifData);
  nif := TNiFile.Create;
  try
    if not nif.Load(bs) then
      Exit;
    if nif.Header.UserVersion2 >= cLaterShaders then
      AddLaterTextures(aNifData, aTextures)
    else for i := Low(nif.Nodes) to High(nif.Nodes) do begin
      n := nif.Nodes[i];
      if not Assigned(n) then
        Continue;
      if n is TNodeBSShaderTextureSet then begin
        for j := Low(TNodeBSShaderTextureSet(n).Textures) to High(TNodeBSShaderTextureSet(n).Textures) do
          aTextures.AddObject(TNodeBSShaderTextureSet(n).Textures[j], Pointer(j));
      end
      else if n is TNodeBSEffectShaderProperty then begin
        aTextures.Add(TNodeBSEffectShaderProperty(n).SourceTexture);
        aTextures.Add(TNodeBSEffectShaderProperty(n).GreyScaleTexture);
        aTextures.Add(TNodeBSEffectShaderProperty(n).EnvMapTexture);
        aTextures.Add(TNodeBSEffectShaderProperty(n).NormalTexture);
        aTextures.Add(TNodeBSEffectShaderProperty(n).EnvMaskTexture);
      end;
    end;
    StringsRemoveEmptyAndTrim(aTextures);
    Result := True;
  finally
    nif.Free;
    bs.Free;
  end;
end;

//===========================================================================
// Get the list of textures within UV range from Nif data into aTextures
function NifTexturesUVRange(const aNifData: TBytes; UVRange: Single; aTextures: TStrings): Boolean;
var
  bs: TBytesStream;
  nif: TNiFile;
  n: TBaseNiNode;
  TriShape: TNodeNiTriShape;
  TriShapeData: TNodeNiTriShapeData;
  BSShader: TNodeBSLightingShaderProperty;
  BSTexture: TNodeBSShaderTextureSet;
  i, j, k: integer;
  tiled: Boolean;
begin
  Result := False;

  if Length(aNifData) = 0 then
    Exit;

  if Assigned(aTextures) then
    aTextures.Clear
  else
    Exit;

  bs := TBytesStream.Create(aNifData);
  nif := TNiFile.Create;
  try
    if not nif.Load(bs) then
      Exit;
    for i := Low(nif.Nodes) to High(nif.Nodes) do begin
      n := nif.Nodes[i];
      if not Assigned(n) then
        Continue;

      if n is TNodeNiTriShape then begin
        TriShape := TNodeNiTriShape(n);
        n := nif.GetNode(TriShape.ShapeData);
        if not (n is TNodeNiTriShapeData) then
          Continue;
        TriShapeData := TNodeNiTriShapeData(n);
        if Length(TriShape.BSProperties) = 0 then
          Continue;
        // check UVs
        if (TriShapeData.NumVertices = 0) or (Length(TriShapeData.UVSets) = 0) then
          Continue;
        tiled := False;
        for j := Low(TriShapeData.UVSets) to High(TriShapeData.UVSets) do
          if not tiled then
            for k := Low(TriShapeData.UVSets[j]) to High(TriShapeData.UVSets[j]) do
              if (TriShapeData.UVSets[j][k].X < -UVRange) or
                 (TriShapeData.UVSets[j][k].X > UVRange) or
                 (TriShapeData.UVSets[j][k].Y < -UVRange) or
                 (TriShapeData.UVSets[j][k].Y > UVRange)
              then begin
                tiled := True;
                Break;
              end;

        // skip tiled textures
        if tiled then
          Continue;

        BSShader := nil;
        for j := Low(TriShape.BSProperties) to High(TriShape.BSProperties) do begin
          n := nif.GetNode(TriShape.BSProperties[j]);
          if n is TNodeBSLightingShaderProperty then begin
            BSShader := TNodeBSLightingShaderProperty(n);
            Break;
          end;
        end;

        if not Assigned(BSShader) then
          Continue;

        n := nif.GetNode(BSShader.TextureSet);
        if n is TNodeBSShaderTextureSet then begin
          BSTexture := TNodeBSShaderTextureSet(n);
          if Length(BSTexture.Textures) > 0 then
            for j := Low(BSTexture.Textures) to High(BSTexture.Textures) do
              aTextures.AddObject(BSTexture.Textures[j], Pointer(j));
        end;
      end;
    end;
    StringsRemoveEmptyAndTrim(aTextures);
    Result := True;
  finally
    nif.Free;
    bs.Free;
  end;
end;




end.
