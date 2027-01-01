{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit ProcCopyGeometryBlocks;

interface

uses
  System.SysUtils,
  System.Classes,

  Vcl.Controls,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Mask,
  Vcl.StdCtrls,

  wbDataFormatNif,

  SniffProcessor;

type
  TFrameCopyGeometryBlocks = class(TFrame)
    StaticText1: TStaticText;
    edSourceDirectory: TLabeledEdit;
    btnBrowse: TButton;
    chkCopyGeom: TCheckBox;
    chkCopyTransform: TCheckBox;
    rbMatchingFiles: TRadioButton;
    rbSingleFile: TRadioButton;
    chkCopyShader: TCheckBox;
    chkCopyTextureSet: TCheckBox;
    procedure btnBrowseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TProcCopyGeometryBlocks = class(TProcBase)
  private
    Frame: TFrameCopyGeometryBlocks;
    fSourceDirectory: string;
    fCopyTransform: Boolean;
    fCopyShader: Boolean;
    fCopyTextureSet: Boolean;
    fCopyGeom: Boolean;
    fSourceData: TBytes;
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
  System.Generics.Collections,
  System.IOUtils,
  System.StrUtils,

  Vcl.Dialogs,

  wbDataFormat;

procedure TFrameCopyGeometryBlocks.btnBrowseClick(Sender: TObject);
var
  path: string;
begin
  path := edSourceDirectory.Text;

  if path = '' then
    path := ExtractFilePath(Application.ExeName);

  if rbMatchingFiles.Checked then begin
    if SelectFolder(path) then
      edSourceDirectory.Text := Path;
  end
  else begin
    with TFileOpenDialog.Create(Application.MainForm) do begin
      Options := [fdoFileMustExist];
      with FileTypes.Add do begin DisplayName := 'NIF Files'; FileMask := '*.nif'; end;
      with FileTypes.Add do begin DisplayName := 'All Files'; FileMask := '*.*'; end;
      FileName := path;
      if Execute then
        edSourceDirectory.Text := FileName;
    end;
  end;
end;

constructor TProcCopyGeometryBlocks.Create(aManager: TProcManager);
begin
  inherited;

  fTitle := 'Copy geometry blocks';
  fSupportedGames := [gtTES3, gtTES4, gtFO3, gtFNV, gtTES5, gtSSE, gtFO4];
  fExtensions := ['nif'];
end;

function TProcCopyGeometryBlocks.GetFrame(aOwner: TComponent): TFrame;
begin
  Frame := TFrameCopyGeometryBlocks.Create(aOwner);
  Result := Frame;
end;

procedure TProcCopyGeometryBlocks.OnShow;
begin
  Frame.rbMatchingFiles.Checked := StorageGetBool('bMatchingFiles', Frame.rbMatchingFiles.Checked);
  Frame.rbSingleFile.Checked := not Frame.rbMatchingFiles.Checked;
  Frame.edSourceDirectory.Text := StorageGetString('sSourceDirectory', Frame.edSourceDirectory.Text);
  Frame.chkCopyGeom.Checked := StorageGetBool('bCopyGeom', Frame.chkCopyGeom.Checked);
  Frame.chkCopyTransform.Checked := StorageGetBool('bCopyTransform', Frame.chkCopyTransform.Checked);
  Frame.chkCopyShader.Checked := StorageGetBool('bCopyShader', Frame.chkCopyShader.Checked);
  Frame.chkCopyTextureSet.Checked := StorageGetBool('bCopyTextureSet', Frame.chkCopyTextureSet.Checked);
end;

procedure TProcCopyGeometryBlocks.OnHide;
begin
  StorageSetBool('bMatchingFiles', Frame.rbMatchingFiles.Checked);
  StorageSetString('sSourceDirectory', Frame.edSourceDirectory.Text);
  StorageSetBool('bCopyGeom', Frame.chkCopyGeom.Checked);
  StorageSetBool('bCopyTransform', Frame.chkCopyTransform.Checked);
  StorageSetBool('bCopyShader', Frame.chkCopyShader.Checked);
  StorageSetBool('bCopyTextureSet', Frame.chkCopyTextureSet.Checked);
  fSourceData := nil;
end;

procedure TProcCopyGeometryBlocks.OnStart;
begin
  fCopyGeom := Frame.chkCopyGeom.Checked;
  fCopyTransform := Frame.chkCopyTransform.Checked;
  fCopyShader := Frame.chkCopyShader.Checked;
  fCopyTextureSet := Frame.chkCopyTextureSet.Checked;

  if not fCopyGeom and not fCopyTransform and not fCopyShader then
    raise Exception.Create('Nothing to copy');

  fSourceDirectory := Frame.edSourceDirectory.Text;

  if Frame.rbMatchingFiles.Checked and ( (fSourceDirectory = '') or not DirectoryExists(fSourceDirectory) ) then
    raise Exception.Create('Source directory not found');

  if Frame.rbSingleFile.Checked and ( (fSourceDirectory = '') or not FileExists(fSourceDirectory) ) then
    raise Exception.Create('Source file not found');

  fSourceData := nil;
  if Frame.rbMatchingFiles.Checked then
    fSourceDirectory := IncludeTrailingPathDelimiter(fSourceDirectory)
  else begin
    var lSource := TwbNifFile.Create;
    try
      lSource.LoadFromFile(fSourceDirectory);
    finally
      lSource.Free;
    end;
    fSourceData := TFile.ReadAllBytes(fSourceDirectory);
  end;
end;

function TProcCopyGeometryBlocks.ProcessFile(aFile: TProcFileObject): TBytes;
var
  Nif, SrcNif: TwbNifFile;
  Block, SrcBlock: TwbNifBlock;
  bChanged: Boolean;

  function KeyOf(const aBlock: TwbNifBlock): string;
  begin
    Result := aBlock.BlockType + #0 + aBlock.EditValues['Name'];
  end;

  function LinkOf(const aBlock: TwbNifBlock; const aName: string): TwbNifBlock;
  begin
    Result := nil;
    if Assigned(aBlock) and Assigned(aBlock.Elements[aName]) then
      Result := TwbNifBlock(aBlock.Elements[aName].LinksTo);
  end;

  function PartitionOf(const aSkin: TwbNifBlock): TwbNifBlock;
  begin
    Result := LinkOf(aSkin, 'Skin Partition');
    if not Assigned(Result) then
      Result := LinkOf(LinkOf(aSkin, 'Data'), 'Skin Partition');
  end;

  function CopySkin(const aSkin, aSource: TwbNifBlock): string;
  begin
    if aSkin.BlockType <> aSource.BlockType then
      Exit('the skins are of different types');

    var lData := LinkOf(aSkin, 'Data');
    var lSourceData := LinkOf(aSource, 'Data');
    var lPartition := PartitionOf(aSkin);
    var lSourcePartition := PartitionOf(aSource);
    if not Assigned(lData) or not Assigned(lSourceData) or (Assigned(lPartition) <> Assigned(lSourcePartition)) then
      Exit('one of the skins is not complete');

    if aSkin.IsShared or lData.IsShared or (Assigned(lPartition) and lPartition.IsShared) then
      Exit('another shape uses its skin');

    var lNodes: TArray<Integer> := nil;
    for var lBone in aSource.Elements['Bones'] do begin
      var lNode := TwbNifBlock(lBone.LinksTo);
      if Assigned(lNode) then begin
        var lName := lNode.EditValues['Name'];
        lNode := nil;
        if lName <> '' then
          lNode := Nif.BlockByName(lName, 'NiNode');
        if not Assigned(lNode) then
          Exit('bone "' + lName + '" is missing');
        lNodes := lNodes + [lNode.Index];
      end else
        lNodes := lNodes + [-1];
    end;

    var lBones := aSkin.Elements['Bones'];
    lBones.Count := Length(lNodes);
    for var i := 0 to High(lNodes) do
      lBones[i].NativeValue := lNodes[i];

    for var lElement in aSkin do
      if IndexText(lElement.Name, ['Data', 'Skin Partition', 'Skeleton Root', 'Bones']) = -1 then
        lElement.Assign(aSource.Elements[lElement.Name]);
    for var lElement in lData do
      if lElement.Name <> 'Skin Partition' then
        lElement.Assign(lSourceData.Elements[lElement.Name]);
    if Assigned(lPartition) then
      lPartition.Assign(lSourcePartition);
  end;

  function FitsSkin(const aShape, aSource: TwbNifBlock): Boolean;
  begin
    var lWhy := '';
    var lSkin := aShape.GetSkin;
    var lSourceSkin := aSource.GetSkin;
    var lData := LinkOf(aShape, 'Data');
    if Assigned(lSkin) and Assigned(lData) and lData.IsShared then
      lWhy := 'another shape uses its vertices'
    else if Assigned(lSkin) and Assigned(lSourceSkin) then
      lWhy := CopySkin(lSkin, lSourceSkin)
    else if aShape.IsNiObject('BSTriShape') then begin
      if Assigned(lSkin) <> Assigned(lSourceSkin) then
        lWhy := 'only one of the two is skinned'
    end
    else if Assigned(lSkin) and (lData.NativeValues['Num Vertices'] <> LinkOf(aSource, 'Data').NativeValues['Num Vertices']) then
      lWhy := 'the source has no skin and another number of vertices';

    Result := lWhy = '';
    if not Result then
      AddMessage(Format('%s: geometry of "%s" not copied: %s', [aFile.FileName, aShape.EditValues['Name'], lWhy]));
  end;

begin
  if not Assigned(fSourceData) and not FileExists(fSourceDirectory + aFile.FileName) then
    Exit;

  Nif := TwbNifFile.Create;
  SrcNif := TwbNifFile.Create;
  var lSources := TDictionary<string, TwbNifBlocks>.Create;
  var lPlaces := TDictionary<string, Integer>.Create;
  bChanged := False;

  try
    nif.LoadFromData(aFile.GetData);
    if Assigned(fSourceData) then
      SrcNif.LoadFromData(fSourceData)
    else
      SrcNif.LoadFromFile(fSourceDirectory + aFile.FileName);

    for SrcBlock in SrcNif.BlocksByType('NiAVObject', True) do begin
      var lBlocks: TwbNifBlocks := nil;
      var lKey := KeyOf(SrcBlock);
      lSources.TryGetValue(lKey, lBlocks);
      lSources.AddOrSetValue(lKey, lBlocks + [SrcBlock]);
    end;

    for Block in Nif.BlocksByType('NiAVObject', True) do begin
      if Block.EditValues['Name'] = '' then
        Continue;

      // find the same block to copy from, the n-th of its name and type
      var lBlocks: TwbNifBlocks;
      var lKey := KeyOf(Block);
      if not lSources.TryGetValue(lKey, lBlocks) then
        Continue;

      var lPlace := 0;
      lPlaces.TryGetValue(lKey, lPlace);
      lPlaces.AddOrSetValue(lKey, Succ(lPlace));
      if Length(lBlocks) = 1 then
        lPlace := 0;
      if lPlace > High(lBlocks) then
        Continue;
      SrcBlock := lBlocks[lPlace];

      // copy Transform
      if fCopyTransform then begin
        Block.Elements['Transform'].Assign(SrcBlock.Elements['Transform']);
        // always force copy
        bChanged := True;
      end;

      // copy Shader and Texture Set
      if fCopyShader and (Block.IsNiObject('NiGeometry', True) or Block.IsNiObject('BSTriShape')) then begin
        var SrcShader := SrcBlock.PropertyByType('BSShaderProperty', True);
        var DstShader := Block.PropertyByType('BSShaderProperty', True);
        if Assigned(SrcShader) and Assigned(DstShader) and (SrcShader.BlockType = DstShader.BlockType) then begin
          for var el in DstShader do
            if not el.Name.StartsWith('Extra Data') and (el.Name <> 'Name') and (el.Name <> 'Controller') and (el.Name <> 'Texture Set') then
              el.Assign(SrcShader.Elements[el.Name]);

          if fCopyTextureSet then begin
            var SrcSet := SrcShader.Elements['Texture Set'];
            var DstSet := DstShader.Elements['Texture Set'];
            if Assigned(SrcSet) and Assigned(DstSet) then begin
              SrcSet := SrcSet.LinksTo;
              DstSet := DstSet.LinksTo;
              if Assigned(SrcSet) and Assigned(DstSet) then
                DstSet.Assign(SrcSet);
            end;
          end;

          // always force copy
          bChanged := True;
        end;
      end;

      // copy geometry
      if fCopyGeom then
      if Block.IsNiObject('NiTriBasedGeom') then begin
        // get the Data
        var SrcData := TwbNifBlock(SrcBlock.Elements['Data'].LinksTo);
        var DstData := TwbNifBlock(Block.Elements['Data'].LinksTo);

        if not Assigned(SrcData) or not Assigned(DstData) or not FitsSkin(Block, SrcBlock) then
          Continue;

        var lAdditionalData: Integer := DstData.NativeValues['Additional Data'];
        DstData.Assign(SrcData);
        DstData.NativeValues['Additional Data'] := lAdditionalData;

        for var lElement in Block do
          if IndexText(lElement.Name, ['Segment', 'LOD0 Size', 'LOD1 Size', 'LOD2 Size']) <> -1 then
            lElement.Assign(SrcBlock.Elements[lElement.Name]);

        // copy Oblivion tangents in extra data block
        if Nif.NifVersion = nfTES4 then begin
          var SrcTan := SrcBlock.ExtraDataByName(sTES4TangentsExtraDataName);
          var DstTan := Block.ExtraDataByName(sTES4TangentsExtraDataName);
          if Assigned(SrcTan) then begin
            if not Assigned(DstTan) then begin
              DstTan := Block.AddExtraData('NiBinaryExtraData');
              DstTan.EditValues['Name'] := sTES4TangentsExtraDataName;
            end;
            DstTan.Assign(SrcTan);
          end

          else if Assigned(DstTan) then begin
            DstTan.RemoveBranch(True);
            Nif.Options := [nfoCollapseLinkArrays];
          end;
        end;

        bChanged := True;
      end

      else if Block.IsNiObject('BSTriShape') then begin
        if not FitsSkin(Block, SrcBlock) then
          Continue;

        for var el in Block do
          if IndexText(el.Name, ['Name', 'Extra Data List', 'Controller', 'Flags', 'Transform',
                                 'Collision Object', 'Skin', 'Shader Property', 'Alpha Property']) = -1 then
            el.Assign(SrcBlock.Elements[el.Name]);

        bChanged := True;
      end;

    end;

    if bChanged then
      Nif.SaveToData(Result);

  finally
    lPlaces.Free;
    lSources.Free;
    Nif.Free;
    SrcNif.Free;
  end;

end;


end.
