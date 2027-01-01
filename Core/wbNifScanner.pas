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
  TNiFloat = Single;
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

  TNiFile = class
  public
    Header: TNiHeader;
    Nodes: array of TBaseNiNode;
    constructor Create;
    destructor Destroy; override; final;
    function Load(aStream: TStream): Boolean;
  end;

function NifBlockList(const aNifData: TBytes; aBlocks: TStrings): Boolean;
function NifTextures(const aNifData: TBytes; aTextures: TStrings): Boolean;
function NifTexturesUVRange(const aNifData: TBytes; UVRange: Single; aTextures: TStrings): Boolean;

var
  wbWarningCallback: procedure(aCheck: TNifCheck; aNode: TBaseNiNode; aMessage: string);


implementation

uses
  System.Math,
  wbDataFormat,
  wbDataFormatNif,
  wbNifMath;

const
  // Fallout 76: from here on a shader property starts with its name, and names a material or holds textures of its own
  cLaterShaders = 155;
  cFallout3     = 11;
  cVersion20207 = $14020007;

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
    else if (NodeType = 'NiTriShape') or (NodeType = 'NiTriStrips') or (NodeType = 'BSLODTriShape') or
      (NodeType = 'BSTriShape') or (NodeType = 'BSSubIndexTriShape') or (NodeType = 'BSMeshLODTriShape') or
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
    else if sl[i] <> s then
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
      if (lNif.NifVersion <= nfFO3) or (lAsset.Parent.Name = 'Textures') or Trim(lAsset.EditValue).EndsWith('.dds', True) then
        if lAsset.Parent.Name = 'Textures' then
          aTextures.AddObject(lAsset.EditValue, Pointer(lAsset.Index))
        else
          aTextures.Add(lAsset.EditValue);
  finally
    lNif.Free;
  end;
end;

//===========================================================================
// a mesh that can not be read has none
function AllTextures(const aNifData: TBytes; aTextures: TStrings): Boolean;
begin
  try
    AddLaterTextures(aNifData, aTextures);
    Result := True;
  except
    on Exception do begin
      aTextures.Clear;
      Result := False;
    end;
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

  // Morrowind's and Oblivion's meshes have neither these shaders nor the sizes of their blocks
  var lHead := TEncoding.ASCII.GetString(aNifData, 0, Min(Length(aNifData), 10));
  var lLine := 0;
  while (lLine < Length(aNifData)) and (aNifData[lLine] <> 10) do
    Inc(lLine);
  if (lHead.StartsWith('NetImmerse') or lHead.StartsWith('Gamebryo')) and (lLine + 4 < Length(aNifData)) and (PCardinal(@aNifData[Succ(lLine)])^ <> cVersion20207) then begin
    Result := AllTextures(aNifData, aTextures);
    StringsRemoveEmptyAndTrim(aTextures);
    Exit;
  end;

  bs := TBytesStream.Create(aNifData);
  nif := TNiFile.Create;
  try
    if not nif.Load(bs) then
      Exit;
    if nif.Header.UserVersion2 >= cLaterShaders then
      AddLaterTextures(aNifData, aTextures)
    else if (nif.Header.UserVersion <> cFallout3) or not AllTextures(aNifData, aTextures) then for i := Low(nif.Nodes) to High(nif.Nodes) do begin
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

  function CoordsOf(aShape: TwbNifBlock): TVector2Array;
  begin
    Result := nil;
    if aShape.IsNiObject('BSTriShape', True) then begin
      Result := aShape.GetTexCoord;
      var lSkin := aShape.GetSkin;
      if (Length(Result) = 0) and Assigned(lSkin) then begin
        var lPartition := lSkin.Elements['Skin Partition'];
        if Assigned(lPartition) then
          lPartition := lPartition.LinksTo;
        if Assigned(lPartition) then
          Result := TwbNifBlock(lPartition).GetTexCoord;
      end;
    end else if aShape.IsNiObject('NiTriBasedGeom', True) then begin
      var lData := aShape.Elements['Data'];
      if Assigned(lData) then
        lData := lData.LinksTo;
      if Assigned(lData) then
        Result := TwbNifBlock(lData).GetTexCoord;
    end;
  end;

  function Tiled(const aCoords: TVector2Array): Boolean;
  begin
    for var lCoord in aCoords do
      if not (IsNan(lCoord.x) or IsNan(lCoord.y)) then
        if (Abs(lCoord.x) > UVRange) or (Abs(lCoord.y) > UVRange) then
          Exit(True);
    Result := False;
  end;

  function TexturesOf(aShape: TwbNifBlock): TdfElement;
  begin
    Result := nil;
    var lShader := aShape.PropertyByType('BSLightingShaderProperty');
    if not Assigned(lShader) then
      lShader := aShape.PropertyByType('BSShaderPPLightingProperty');
    if not Assigned(lShader) then
      Exit;
    var lSet := lShader.Elements['Texture Set'];
    if Assigned(lSet) then
      lSet := lSet.LinksTo;
    if Assigned(lSet) then
      Result := lSet.Elements['Textures'];
  end;

var
  bs: TBytesStream;
  nif: TNiFile;
  lNif: TwbNifFile;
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
  lNif := TwbNifFile.Create;
  try
    if not nif.Load(bs) then
      Exit;
    lNif.LaterGames := True;
    lNif.LoadFromData(aNifData);
    for var i := 0 to Pred(lNif.BlocksCount) do begin
      var lCoords := CoordsOf(lNif.Blocks[i]);
      if (Length(lCoords) = 0) or Tiled(lCoords) then
        Continue;
      var lTextures := TexturesOf(lNif.Blocks[i]);
      if Assigned(lTextures) then
        for var j := 0 to Pred(lTextures.Count) do
          aTextures.AddObject(lTextures[j].EditValue, Pointer(j));
    end;
    StringsRemoveEmptyAndTrim(aTextures);
    Result := True;
  finally
    lNif.Free;
    nif.Free;
    bs.Free;
  end;
end;

end.
