{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbResourceTree;

{$I wbDefines.inc}

interface

uses
  System.Generics.Collections,

  wbInterface,
  wbModOrganizer;

type
  TwbResourceRootKind = (
    rrArchive,
    rrFolder,
    rrMod
  );

  TwbResourceRoot = class
  private
    rrKind       : TwbResourceRootKind;
    rrName       : string;
    rrContainers : TArray<IwbResourceContainer>;
  public
    property Kind: TwbResourceRootKind read rrKind;
    property Name: string read rrName;
    property Containers: TArray<IwbResourceContainer> read rrContainers;
  end;

  TwbModFolder = record
  private
    mfContainer : IwbResourceContainer;
    mfTop       : TwbResourceFolder;
    function MayHave(const aName: string): Boolean;
  end;

  TwbResourceTree = class
  private
    rtRoots      : TObjectList<TwbResourceRoot>;
    rtOrder      : TArray<IwbResourceContainer>;
    rtModFolders : TArray<TwbModFolder>;
    rtRootOf     : TDictionary<string, TwbResourceRoot>;
    function GetRoots: TArray<TwbResourceRoot>;
    function AddRoot(aKind: TwbResourceRootKind; const aName: string): TwbResourceRoot;
    procedure AddContainer(aRoot: TwbResourceRoot; const aContainer: IwbResourceContainer);
  public
    constructor Create(aContext: TwbGameContext; const aMods: TArray<TwbActiveMod> = nil);
    destructor Destroy; override; final;
    function Versions(const aName: string): TDynResources;
    function RootOf(const aContainer: IwbResourceContainer): TwbResourceRoot;
    function OriginOf(const aContainer: IwbResourceContainer): string;
    property Roots: TArray<TwbResourceRoot> read GetRoots;
  end;

implementation

uses
  System.Classes,
  System.StrUtils,
  System.SysUtils,
  System.Threading,

  wbBSA;

{ TwbModFolder }

function TwbModFolder.MayHave(const aName: string): Boolean;
begin
  var lDelimiter := Pos('\', aName);
  if lDelimiter > 0 then
    Result := MatchStr(Copy(aName, 1, Pred(lDelimiter)).ToLowerInvariant, mfTop.Folders)
  else
    Result := MatchStr(aName.ToLowerInvariant, mfTop.Files);
end;

{ TwbResourceTree }

procedure ToLowerCase(var aNames: TArray<string>);
begin
  for var i := Low(aNames) to High(aNames) do
    aNames[i] := aNames[i].ToLowerInvariant;
end;

{ one after the other, hundreds of folders on a network drive take seconds }
function ReadModFolders(const aMods: TArray<TwbActiveMod>): TArray<TwbModFolder>;
var
  lFolders : TArray<TwbModFolder>;
begin
  SetLength(lFolders, Length(aMods));
  TParallel.&For(Low(lFolders), High(lFolders), procedure(aIndex: Integer)
    begin
      lFolders[aIndex].mfContainer := wbCreateFolderContainer(aMods[aIndex].Folder);
      lFolders[aIndex].mfTop := lFolders[aIndex].mfContainer.ReadFolder('');
      ToLowerCase(lFolders[aIndex].mfTop.Folders);
      ToLowerCase(lFolders[aIndex].mfTop.Files);
    end);
  Result := lFolders;
end;

function OpenInFolders(const aFolders: TArray<IwbResourceContainer>; const aName: string): TDynResources;
var
  lResources : TDynResources;
begin
  SetLength(lResources, Length(aFolders));
  TParallel.&For(Low(lResources), High(lResources), procedure(aIndex: Integer)
    begin
      lResources[aIndex] := aFolders[aIndex].OpenResource(aName);
    end);
  Result := nil;
  for var lResource in lResources do
    if Assigned(lResource) then
      Result := Result + [lResource];
end;

constructor TwbResourceTree.Create(aContext: TwbGameContext; const aMods: TArray<TwbActiveMod>);
var
  lContainer : IwbResourceContainer;
begin
  inherited Create;
  rtRoots := TObjectList<TwbResourceRoot>.Create;
  rtRootOf := TDictionary<string, TwbResourceRoot>.Create;

  var lHandler := aContext.ContainerHandler;
  if not Assigned(lHandler) then
    Exit;

  var lNames := TStringList.Create;
  try
    lHandler.ContainerList(lNames);
    var lFolders: TArray<IwbResourceContainer> := nil;
    var lArchives: TArray<IwbResourceContainer> := nil;
    for var lName in lNames do
      if lHandler.ContainerExists(lName, lContainer) then
        if Supports(lContainer, IwbFolder) then
          lFolders := lFolders + [lContainer]
        else
          lArchives := lArchives + [lContainer];

    var lModOf: TArray<Integer>;
    SetLength(lModOf, Length(lArchives));
    for var i := Low(lModOf) to High(lModOf) do
      lModOf[i] := -1;
    rtModFolders := ReadModFolders(aMods);
    for var m := Low(rtModFolders) to High(rtModFolders) do
      for var i := Low(lArchives) to High(lArchives) do
        if rtModFolders[m].MayHave(ExtractFileName(lArchives[i].Name)) then
          lModOf[i] := m;

    for var i := Low(lArchives) to High(lArchives) do
      if lModOf[i] < 0 then
        AddContainer(AddRoot(rrArchive, ExtractFileName(lArchives[i].Name)), lArchives[i]);

    for var m := Low(aMods) to High(aMods) do begin
      var lRoot := AddRoot(rrMod, aMods[m].Name);
      for var i := Low(lArchives) to High(lArchives) do
        if lModOf[i] = m then
          AddContainer(lRoot, lArchives[i]);
      AddContainer(lRoot, rtModFolders[m].mfContainer);
    end;

    for lContainer in lFolders do
      AddContainer(AddRoot(rrFolder, ExtractFileName(ExcludeTrailingPathDelimiter(lContainer.Name))), lContainer);

    rtOrder := lArchives + lFolders;
  finally
    lNames.Free;
  end;
end;

destructor TwbResourceTree.Destroy;
begin
  rtRootOf.Free;
  rtRoots.Free;
  inherited;
end;

function TwbResourceTree.AddRoot(aKind: TwbResourceRootKind; const aName: string): TwbResourceRoot;
begin
  Result := TwbResourceRoot.Create;
  Result.rrKind := aKind;
  Result.rrName := aName;
  rtRoots.Add(Result);
end;

procedure TwbResourceTree.AddContainer(aRoot: TwbResourceRoot; const aContainer: IwbResourceContainer);
begin
  aRoot.rrContainers := aRoot.rrContainers + [aContainer];
  rtRootOf.AddOrSetValue(aContainer.Name.ToLowerInvariant, aRoot);
end;

function TwbResourceTree.GetRoots: TArray<TwbResourceRoot>;
begin
  Result := rtRoots.ToArray;
end;

function TwbResourceTree.RootOf(const aContainer: IwbResourceContainer): TwbResourceRoot;
begin
  if not rtRootOf.TryGetValue(aContainer.Name.ToLowerInvariant, Result) then
    Result := nil;
end;

function TwbResourceTree.OriginOf(const aContainer: IwbResourceContainer): string;
begin
  var lRoot := RootOf(aContainer);
  if not Assigned(lRoot) then
    Exit(aContainer.Name);
  Result := lRoot.Name;
  if (lRoot.Kind = rrMod) and not Supports(aContainer, IwbFolder) then
    Result := Result + '\' + ExtractFileName(aContainer.Name);
end;

function SameFile(const aLeft, aRight: IwbResource): Boolean;
begin
  Result := (aLeft.StoredSize = aRight.StoredSize) and (aLeft.Modified = aRight.Modified);
end;

function TwbResourceTree.Versions(const aName: string): TDynResources;
var
  lName : string;

  function OpenIn(aFolders: Boolean): TDynResources;
  begin
    SetLength(Result, Length(rtOrder));
    var lCount := 0;
    for var lContainer in rtOrder do
      if Supports(lContainer, IwbFolder) = aFolders then begin
        Result[lCount] := lContainer.OpenResource(lName);
        if Assigned(Result[lCount]) then
          Inc(lCount);
      end;
    SetLength(Result, lCount);
  end;

begin
  lName := aName.Replace('/', '\');
  var lAsked: TArray<IwbResourceContainer> := nil;
  for var i := Low(rtModFolders) to High(rtModFolders) do
    if rtModFolders[i].MayHave(lName) then
      lAsked := lAsked + [rtModFolders[i].mfContainer];
  var lLoose := OpenInFolders(lAsked, lName);
  var lData := OpenIn(True);
  if Assigned(lLoose) and Assigned(lData) and SameFile(lLoose[High(lLoose)], lData[High(lData)]) then
    SetLength(lData, High(lData));
  Result := OpenIn(False) + lLoose + lData;
end;

end.
