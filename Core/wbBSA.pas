{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbBSA;

{$I wbDefines.inc}

interface

uses
  wbInterface;

function wbCreateContainerHandler(aGameDef: TwbGameDef): IwbContainerHandler;
function wbCreateFolderContainer(const aPath: string): IwbResourceContainer;

function wbIsLocalizedModule(aContext: TwbGameContext; const aFileName: string): Boolean;
procedure wbTakeTextTables(aContext: TwbGameContext; const aModule, aFolder, aCopy: string; aSave: Boolean);

implementation

uses
  Winapi.Windows,

  System.Classes,
  System.Generics.Collections,
  System.Generics.Defaults,
  System.IOUtils,
  System.SyncObjs,
  System.SysUtils,

  wbBSArchive,
  wbHash;

type
  TwbHashToStringDict = TDictionary<Int64, string>;

  TwbContainerCache = class
  private
    ccFileHashes   : TwbHashToStringDict;
    ccFolderHashes : TwbHashToStringDict;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Build(const aContainers: TArray<IwbResourceContainer>; const aCapabilities: TwbGameCapabilities; const aGameName: string);

    function ResolveFolderHash(const aHash: Int64): string;
    function ResolveFileHash(const aHash: Int64): string;
  end;

  TwbContainerCacheBuilder = class(TThread)
  private
    cbContainers   : TArray<IwbResourceContainer>;
    cbCapabilities : TwbGameCapabilities;
    cbGameName     : string;
    cbCache        : TwbContainerCache;
    cbError        : TObject;
  protected
    procedure Execute; override;
  public
    constructor Create(const aContainers: TArray<IwbResourceContainer>; const aCapabilities: TwbGameCapabilities; const aGameName: string);
    destructor Destroy; override;
  end;

  TwbContainerHandler = class(TInterfacedObject, IwbContainerHandler)
  private
    chContainers   : TArray<IwbResourceContainer>;
    chLock         : TLightweightMREW;
    chCache        : TwbContainerCache;
    chCacheBuilder : TwbContainerCacheBuilder;
    chGameDef      : TwbGameDef;
  public
    constructor Create(aGameDef: TwbGameDef);
    destructor Destroy; override;
  protected
    function AddContainer(aContainer: IwbResourceContainer): IwbResourceContainer;
    function Containers: TArray<IwbResourceContainer>;

    procedure InvalidateCache;

    procedure StartCache;
    procedure EnsureCache;

    {---IwbContainerHandler---}
    function AddFolder(const aPath: string): IwbResourceContainer;
    function AddBSA(const aFileName: string): IwbResourceContainer;
    function AddBA2(const aFileName: string): IwbResourceContainer;

    function OpenResource(const aFileName: string): TDynResources;
    function OpenResourceData(const aContainerName, aFileName: string): TBytes;

    function ContainerExists(const aContainerName: string): Boolean; overload;
    function ContainerExists(const aContainerName: string; out aContainer: IwbResourceContainer): Boolean; overload;
    procedure ContainerList(const aList: TStrings);
    procedure ContainerResourceList(const aContainerName: string; const aList: TStrings; const aFolder: string = '');
    procedure ContainerResourceDict(const aContainerName: string; const aDict: TwbResourceDict; const aFolder: string = '');

    function ResourceExists(const aFileName: string): Boolean;
    function ResourceCount(const aFileName: string; aContainers: TStrings = nil): Integer;
    procedure ResourceCopy(const aContainerName, aFileName, aPathOut: string);

    function ResolveFolderHash(const aHash: Int64): string;
    function ResolveFileHash(const aHash: Int64): string;
  end;

  IwbBSAFileInternal = interface(IwbBSAFile)
    ['{A360B348-8F6B-4FC1-A869-9D5B833DCA5F}']
    function GetData(aFileEntry: TwbBSFileEntry): TBytes;
  end;

  TwbBSAFile = class(TInterfacedObject, IwbResourceContainer, IwbBSAFile, IwbBSAFileInternal)
  private
    bfFileName: string;
    bfArchive: TwbBSArchive;
    bfQuestions: Integer;
    bfEntries: TDictionary<TwbLookupHash, TwbBSFileEntry>;
    bfSorted: TArray<string>;
    procedure IndexEntries;
    function EntryOf(const aFileName: string): TwbBSFileEntry;
    function FindFile(const aFileName: string): TwbBSFileEntry;
    procedure SortNames;
    function FirstNotBefore(const aText: string; aFrom: Integer): Integer;
    function FirstBehind(const aPrefix: string; aFrom: Integer): Integer;
  protected
    {---IwbResourceContainer---}
    function GetName: string;
    function OpenResource(const aFileName: string): IwbResource;
    function ResourceExists(const aFileName: string): Boolean;
    procedure ResourceList(const aList: TStrings; aFolder: string = '');
    procedure ResourceDict(const aDict: TwbResourceDict; aFolder: string = '');
    function ReadFolder(const aFolder: string): TwbResourceFolder;

    {---IwbBSAFile---}
    function GetFileName: string;

    {---IwbBSAFileInternal---}
    function GetData(aFileEntry: TwbBSFileEntry): TBytes;
  public
    constructor Create(const aFileName: string);
    destructor Destroy; override; final;
  end;

  TwbBA2File = class(TwbBSAFile, IwbBA2File)
  protected
    {---IwbBA2File---}
    function GetVersion: Cardinal;
  end;

  TwbBSAResource = class(TInterfacedObject, IwbResource)
  protected {private}
    brFile       : IwbBSAFileInternal;
    brFileRecord : Pointer;
  protected
    {---IwbResource---}
    function GetContainer: IwbResourceContainer;
    function GetData: TBytes;
    function GetStoredSize: Int64;
    function GetModified: TDateTime;
  public
    constructor Create(aFile: TwbBSAFile; aFileRecord: Pointer);
  end;

  IwbFolderInternal = interface(IwbFolder)
    ['{6DF2B964-5AF7-4732-BD28-CD7600407A83}']
  end;

  TwbFolder = class(TInterfacedObject, IwbResourceContainer, IwbFolder, IwbFolderInternal)
  private
    fPath : string;
    procedure AddFiles(const aRelPath: string; aList: TStrings; aDict: TwbResourceDict);
    procedure ListFiles(aFolder: string; aList: TStrings; aDict: TwbResourceDict);
  protected
    {---IwbResourceContainer---}
    function GetName: string;
    function OpenResource(const aFileName: string): IwbResource;
    function ResourceExists(const aFileName: string): Boolean;
    procedure ResourceList(const aList: TStrings; aFolder: string = '');
    procedure ResourceDict(const aDict: TwbResourceDict; aFolder: string = '');
    function ReadFolder(const aFolder: string): TwbResourceFolder;
    procedure ResolveHash(const aHash: Int64; var Results: TDynStrings);

    {---IwbFolder---}
    function GetPathName: string;
  public
    constructor Create(const aPath: string);
    destructor Destroy; override; final;
  end;

  TwbFolderResource = class(TInterfacedObject, IwbResource)
  protected {private}
    frFolder   : IwbFolderInternal;
    frFileName : string;
  protected
    {---IwbResource---}
    function GetContainer: IwbResourceContainer;
    function GetData: TBytes;
    function GetStoredSize: Int64;
    function GetModified: TDateTime;
  public
    constructor Create(aFolder: IwbFolderInternal; const aFileName: string);
    destructor Destroy; override; final;
  end;


const
  cQuestionsBeforeIndex = 16;
  cSkippedFolder = '.git';

function wbCreateContainerHandler(aGameDef: TwbGameDef): IwbContainerHandler;
begin
  Result := TwbContainerHandler.Create(aGameDef);
end;

function wbCreateFolderContainer(const aPath: string): IwbResourceContainer;
begin
  Result := TwbFolder.Create(aPath);
end;

function wbIsLocalizedModule(aContext: TwbGameContext; const aFileName: string): Boolean;
begin
  Result := False;
  try
    aContext.MastersForFile(aFileName, TStrings(nil), nil, nil, @Result);
  except
    Result := False; // the loader says what is wrong with the file
  end;
end;

procedure wbTakeTextTables(aContext: TwbGameContext; const aModule, aFolder, aCopy: string; aSave: Boolean);
var
  lFrom     : TArray<IwbResourceContainer>;
  lLacking  : set of TwbLStringType;
  lArchives : TStringList;
  lMissing  : TStringList;
  lArchive  : IwbResourceContainer;
  lHandler  : TwbLocalizationHandler;

  procedure Look(const aContainer: IwbResourceContainer);
  begin
    var lWas := lLacking;
    for var lType in lWas do
      if aContainer.ResourceExists(lHandler.GetLocalizationFileNameByType(aModule, lType)) then
        Exclude(lLacking, lType);
    if lLacking <> lWas then
      lFrom := lFrom + [aContainer];
  end;

begin
  if not Assigned(aContext.ContainerHandler) or not wbIsLocalizedModule(aContext, aCopy) then
    Exit;

  lHandler := aContext.LocalizationHandler;
  var lGameDef := aContext.GameDefObj;
  var lFolder := IncludeTrailingPathDelimiter(aFolder);
  if lHandler.NameIsTaken(ExtractFileName(aCopy), not aSave) then begin
    wbProgress('[%s] The string tables of this name are those of another module, so those of "%s" are not read.', [ExtractFileName(aCopy), aModule]);
    Exit;
  end;
  lLacking := [Low(TwbLStringType)..High(TwbLStringType)];
  lMissing := nil;
  lArchives := TStringList.Create;
  try
    lMissing := TStringList.Create;
    lArchive := wbCreateFolderContainer(lFolder);
    Look(lArchive);
    lFrom := [lArchive]; // for another language as well
    if aContext.Settings.LoadBSAs and (lLacking <> []) then begin
      if FileExists(aContext.Settings.TheGameIniFileName) then
        if FileExists(aContext.Settings.CustomIniFileName) then
          aContext.FindBSAs(aContext.Settings.TheGameIniFileName, aContext.Settings.CustomIniFileName, lFolder, lArchives, lMissing)
        else
          aContext.FindBSAs(aContext.Settings.TheGameIniFileName, lFolder, lArchives, lMissing);
      aContext.HasBSAs(ChangeFileExt(aModule, ''), lFolder, gcArchiveExactNameMatch in lGameDef.Capabilities, gcArchivePrivateIni in lGameDef.Capabilities, lArchives, lMissing);
      for var i := Pred(lArchives.Count) downto 0 do
        if (lLacking <> []) and FileExists(lFolder + ExtractFileName(lArchives[i])) then try
          if lGameDef.ArchiveExtension = '.ba2' then
            lArchive := TwbBA2File.Create(lFolder + ExtractFileName(lArchives[i]))
          else
            lArchive := TwbBSAFile.Create(lFolder + ExtractFileName(lArchives[i]));
          Look(lArchive);
        except
          on E: Exception do
            wbProgress('[%s] Could not be loaded. <Error: [%s] %s>', [lArchives[i], E.ClassName, E.Message]);
        end;
    end;
    lArchives.Clear;
    aContext.ContainerHandler.ContainerList(lArchives); // those that are open were left out above
    for var i := Pred(lArchives.Count) downto 0 do
      if (lLacking <> []) and SameText(ExtractFilePath(lArchives[i]), lFolder) and aContext.ContainerHandler.ContainerExists(lArchives[i], lArchive) then
        Look(lArchive);
  finally
    lMissing.Free;
    lArchives.Free;
  end;

  lHandler.ReadTablesOf(ExtractFileName(aCopy), aModule, lFrom, aSave);
  for var lType in lLacking do
    if not aContext.ContainerHandler.ResourceExists(lHandler.GetLocalizationFileNameByType(ExtractFileName(aCopy), lType)) then
      wbProgress('[%s] "%s" is not beside "%s": texts that stand there can not be read.', [ExtractFileName(aCopy), ExtractFileName(lHandler.GetLocalizationFileNameByType(aModule, lType)), aModule]);
  if aSave and (lLacking <> []) then
    wbProgress('[%s] Merging this delta patch would leave such texts empty.', [ExtractFileName(aCopy)]);
end;

function CompareNames(const aLeft, aRight: string): Integer;
begin
  Result := CompareStringOrdinal(PChar(aLeft), Length(aLeft), PChar(aRight), Length(aRight), 1) - CSTR_EQUAL;
end;

procedure SortByName(var aNames: TArray<string>);
begin
  TArray.Sort<string>(aNames, TComparer<string>.Construct(
    function(const aLeft, aRight: string): Integer
    begin
      Result := CompareNames(aLeft, aRight);
    end));
end;

type
  TwbNameBuffer = record
  private
    nbNames : TArray<string>;
    nbCount : Integer;
  public
    procedure Add(const aName: string);
    function ToSorted: TArray<string>;
  end;

procedure TwbNameBuffer.Add(const aName: string);
begin
  if nbCount = Length(nbNames) then
    SetLength(nbNames, 2 * nbCount + 16);
  nbNames[nbCount] := aName;
  Inc(nbCount);
end;

function TwbNameBuffer.ToSorted: TArray<string>;
begin
  SetLength(nbNames, nbCount);
  SortByName(nbNames);
  Result := nbNames;
end;

function FolderPrefix(const aFolder: string): string;
begin
  Result := aFolder.Replace('/', '\').Trim(['\']);
  if Result <> '' then
    Result := Result + '\';
end;

{ TwbContainerHandler }

constructor TwbContainerHandler.Create(aGameDef: TwbGameDef);
begin
  inherited Create;
  chGameDef := aGameDef;
end;

destructor TwbContainerHandler.Destroy;
begin
  InvalidateCache;
  inherited;
end;

function TwbContainerHandler.AddContainer(aContainer: IwbResourceContainer): IwbResourceContainer;
begin
  Result := aContainer;
  chLock.BeginWrite;
  try
    SetLength(chContainers, Succ(Length(chContainers)));
    chContainers[High(chContainers)] := aContainer;
  finally
    chLock.EndWrite;
  end;
end;

function TwbContainerHandler.Containers: TArray<IwbResourceContainer>;
begin
  chLock.BeginRead;
  try
    Result := chContainers;
  finally
    chLock.EndRead;
  end;
end;

function TwbContainerHandler.ContainerExists(const aContainerName: string): Boolean;
var
  i: Integer;
begin
  var lContainers := Containers;
  Result := True;
  for i := Low(lContainers) to High(lContainers) do
    if SameText(lContainers[i].Name, aContainerName) then
      Exit;
  Result := False;
end;

function TwbContainerHandler.ContainerExists(const aContainerName: string; out aContainer: IwbResourceContainer): Boolean;
var
  i: Integer;
begin
  var lContainers := Containers;
  aContainer := nil;
  for i := Low(lContainers) to High(lContainers) do
    if SameText(lContainers[i].Name, aContainerName) then begin
      aContainer := lContainers[i];
      Exit(True);
    end;
  Result := False;
end;

function TwbContainerHandler.AddBSA(const aFileName: string): IwbResourceContainer;
begin
  if not ContainerExists(aFileName, Result) then
    Result := AddContainer(TwbBSAFile.Create(aFileName));
  InvalidateCache;
end;

function TwbContainerHandler.AddBA2(const aFileName: string): IwbResourceContainer;
begin
  if not ContainerExists(aFileName, Result) then
    Result := AddContainer(TwbBA2File.Create(aFileName));
  InvalidateCache;
end;

function TwbContainerHandler.AddFolder(const aPath: string): IwbResourceContainer;
begin
  var lPath := IncludeTrailingPathDelimiter(aPath.TrimRight(['\', '/']));
  if not ContainerExists(lPath, Result) then
    Result := AddContainer(TwbFolder.Create(lPath));
  InvalidateCache;
end;

procedure TwbContainerHandler.StartCache;
begin
  TMonitor.Enter(Self);
  try
    if not Assigned(chCache) and not Assigned(chCacheBuilder) then
      chCacheBuilder := TwbContainerCacheBuilder.Create(Containers, chGameDef.Capabilities, chGameDef.GameName);
  finally
    TMonitor.Exit(Self);
  end;
end;

function TwbContainerHandler.OpenResource(const aFileName: string): TDynResources;
var
  i, j: Integer;
begin
  var lContainers := Containers;
  SetLength(Result, Length(lContainers));
  j := 0;
  for i := Low(lContainers) to High(lContainers) do begin
    Result[j] := lContainers[i].OpenResource(aFileName);
    if Assigned(Result[j]) then
      Inc(j);
  end;
  SetLength(Result, j);
end;

function TwbContainerHandler.OpenResourceData(const aContainerName, aFileName: string): TBytes;
var
  Res : TDynResources;
  i   : Integer;
begin
  Result := nil;
  Res := OpenResource(aFileName);

  if Length(Res) = 0 then
    Exit;

  for i := High(Res) downto Low(Res) do
    if (aContainerName = '') or SameText(Res[i].Container.Name, aContainerName) then begin
      Result := Res[i].GetData;
      Break;
    end;
end;

procedure TwbContainerHandler.ContainerList(const aList: TStrings);
var
  i: Integer;
begin
  var lContainers := Containers;
  if not Assigned(aList) then
    Exit;

  for i := Low(lContainers) to High(lContainers) do
    aList.Add(lContainers[i].Name);
end;

procedure TwbContainerHandler.ContainerResourceDict(const aContainerName: string; const aDict: TwbResourceDict; const aFolder: string);
begin
  var lContainers := Containers;
  for var i := Low(lContainers) to High(lContainers) do
    if (aContainerName = '') or SameText(lContainers[i].Name, aContainerName) then begin
      lContainers[i].ResourceDict(aDict, aFolder);
      if aContainerName <> '' then
        Break;
    end;
end;

procedure TwbContainerHandler.ContainerResourceList(const aContainerName: string; const aList: TStrings; const aFolder: string = '');
begin
  var lContainers := Containers;
  for var i := Low(lContainers) to High(lContainers) do
    if (aContainerName = '') or SameText(lContainers[i].Name, aContainerName) then begin
      lContainers[i].ResourceList(aList, aFolder);
      if aContainerName <> '' then
        Break;
    end;
end;

procedure TwbContainerHandler.EnsureCache;
begin
  if Assigned(chCache) then
    Exit;
  TMonitor.Enter(Self);
  try
    if Assigned(chCache) then
      Exit;
    if Assigned(chCacheBuilder) then begin
      WaitForSingleObject(chCacheBuilder.Handle, INFINITE);
      if not Assigned(chCacheBuilder.cbCache) then
        chCacheBuilder.cbCache := TwbContainerCache.Create;
      var lError := chCacheBuilder.cbError;
      chCacheBuilder.cbError := nil;
      chCache := chCacheBuilder.cbCache;
      chCacheBuilder.cbCache := nil;
      FreeAndNil(chCacheBuilder);
      if Assigned(lError) then
        raise lError;
    end else begin
      var lCache := TwbContainerCache.Create;
      try
        lCache.Build(Containers, chGameDef.Capabilities, chGameDef.GameName);
      finally
        chCache := lCache;
      end;
    end;
  finally
    TMonitor.Exit(Self);
  end;
end;

procedure TwbContainerHandler.InvalidateCache;
begin
  TMonitor.Enter(Self);
  try
    if Assigned(chCacheBuilder) then begin
      WaitForSingleObject(chCacheBuilder.Handle, INFINITE);
      FreeAndNil(chCacheBuilder);
    end;
    FreeAndNil(chCache);
  finally
    TMonitor.Exit(Self);
  end;
end;

function TwbContainerHandler.ResourceExists(const aFileName: string): Boolean;
var
  i: Integer;
begin
  var lContainers := Containers;
  Result := False;
  for i := Low(lContainers) to High(lContainers) do
    if lContainers[i].ResourceExists(aFileName) then begin
      Result := True;
      Exit;
    end;
end;

function TwbContainerHandler.ResourceCount(const aFileName: string; aContainers: TStrings = nil): Integer;
var
  i: Integer;
begin
  var lContainers := Containers;
  Result := 0;
  for i := Low(lContainers) to High(lContainers) do
    if lContainers[i].ResourceExists(aFileName) then begin
      Inc(Result);
      if Assigned(aContainers) then
        aContainers.Add(lContainers[i].Name);
    end;
end;

function TwbContainerHandler.ResolveFileHash(const aHash: Int64): string;
begin
  EnsureCache;
  Result := chCache.ResolveFileHash(aHash);
end;

function TwbContainerHandler.ResolveFolderHash(const aHash: Int64): string;
begin
  EnsureCache;
  Result := chCache.ResolveFolderHash(aHash);
end;

procedure TwbContainerHandler.ResourceCopy(const aContainerName, aFileName, aPathOut: string);
var
  fn, dir    : string;
  aData      : TBytes;
  res        : TDynResources;
  i, residx  : integer;
begin
  if aPathOut = '' then
    raise Exception.Create('Destination path is not specified');

  res := OpenResource(aFileName);

  if Length(res) = 0 then
    raise Exception.Create('Resource doesn''t exist');

  residx := -1;
  for i := High(res) downto Low(res) do
    if (aContainerName = '') or SameText(res[i].Container.Name, aContainerName) then begin
      residx := i;
      Break;
    end;

  if residx < 0 then
    raise Exception.Create('Resource doesn''t exist in ' + aContainerName);

  // file name is provided instead of path
  if TPath.HasExtension(aPathOut) and not DirectoryExists(aPathOut) then
    fn := aPathOut
  // destination path is provided
  else
    fn := IncludeTrailingPathDelimiter(aPathOut) + aFileName;

  // create distination directory
  dir := ExtractFilePath(fn);
  if not DirectoryExists(dir) then
    if not ForceDirectories(dir) then
      raise Exception.Create('Unable to create destination directory ' + dir);

  // direct copy if file is loose, with overwriting
  if ExtractFileExt(res[residx].Container.Name) = '' then begin
    TFile.Copy(res[residx].Container.Name + aFileName, fn, True);
  end
  // otherwise extract from BSA
  else begin
    aData := res[residx].GetData;
    // exception handled outside
    with TFileStream.Create(fn, fmCreate) do try
      WriteBuffer(aData[0], Length(aData));
    finally
      Free;
    end;
  end;
end;


{ TwbBSAFile }

constructor TwbBSAFile.Create(const aFileName: string);
begin
  bfFileName := aFileName;
  bfArchive := TwbBSArchive.Create;
  bfArchive.LoadFromFile(aFileName);
end;

destructor TwbBSAFile.Destroy;
begin
  FreeAndNil(bfEntries);
  FreeAndNil(bfArchive);
  inherited;
end;

procedure TwbBSAFile.IndexEntries;
begin
  TMonitor.Enter(bfArchive);
  try
    if Assigned(bfEntries) then
      Exit;
    var lEntries := TDictionary<TwbLookupHash, TwbBSFileEntry>.Create(bfArchive.Count);
    try
      for var lEntry in bfArchive do
        lEntries.TryAdd(lEntry.LookupHash, lEntry);
    except
      lEntries.Free;
      raise;
    end;
    bfEntries := lEntries;
  finally
    TMonitor.Exit(bfArchive);
  end;
end;

function TwbBSAFile.EntryOf(const aFileName: string): TwbBSFileEntry;
begin
  if not Assigned(bfEntries) then begin
    if AtomicIncrement(bfQuestions) <= cQuestionsBeforeIndex then
      Exit(bfArchive.FileByName(aFileName));
    try
      IndexEntries;
    except
      on EOutOfMemory do
        Exit(bfArchive.FileByName(aFileName));
    end;
  end;
  if not bfEntries.TryGetValue(TwbHash.LookupHash(aFileName, True), Result) then
    Result := nil;
end;

{ a file in no folder is stored with a delimiter in front of its name }
function TwbBSAFile.FindFile(const aFileName: string): TwbBSFileEntry;
begin
  Result := EntryOf(aFileName);
  if not Assigned(Result) and (Pos('\', aFileName) = 0) then
    Result := EntryOf('\' + aFileName);
end;

function TwbBSAFile.GetData(aFileEntry: TwbBSFileEntry): TBytes;
begin
  Result := nil;
  if Assigned(aFileEntry) then begin
    TMonitor.Enter(bfArchive);
    try
      Result := bfArchive.Unpack(aFileEntry);
    finally
      TMonitor.Exit(bfArchive);
    end;
  end;
end;

procedure TwbBSAFile.SortNames;
begin
  if Assigned(bfSorted) then
    Exit;
  var lNames: TArray<string>;
  SetLength(lNames, bfArchive.Count);
  for var i := Low(lNames) to High(lNames) do
    lNames[i] := bfArchive[i].Name.TrimLeft(['\']);
  SortByName(lNames);
  bfSorted := lNames;
end;

function TwbBSAFile.FirstNotBefore(const aText: string; aFrom: Integer): Integer;
begin
  Result := aFrom;
  var lEnd := Length(bfSorted);
  while Result < lEnd do begin
    var lMiddle := Result + (lEnd - Result) div 2;
    if CompareNames(bfSorted[lMiddle], aText) < 0 then
      Result := Succ(lMiddle)
    else
      lEnd := lMiddle;
  end;
end;

function TwbBSAFile.FirstBehind(const aPrefix: string; aFrom: Integer): Integer;
begin
  Result := aFrom;
  var lEnd := Length(bfSorted);
  while Result < lEnd do begin
    var lMiddle := Result + (lEnd - Result) div 2;
    if CompareNames(Copy(bfSorted[lMiddle], 1, Length(aPrefix)), aPrefix) <= 0 then
      Result := Succ(lMiddle)
    else
      lEnd := lMiddle;
  end;
end;

function TwbBSAFile.ReadFolder(const aFolder: string): TwbResourceFolder;
var
  lFolders : TwbNameBuffer;
  lFiles   : TwbNameBuffer;
begin
  lFolders := Default(TwbNameBuffer);
  lFiles := Default(TwbNameBuffer);
  SortNames;
  var lPrefix := FolderPrefix(aFolder);
  var lIdx := FirstNotBefore(lPrefix, 0);
  var lEnd := FirstBehind(lPrefix, lIdx);
  while lIdx < lEnd do begin
    var lName := Copy(bfSorted[lIdx], Succ(Length(lPrefix)));
    var lDelimiter := Pos('\', lName);
    if lDelimiter > 0 then begin
      SetLength(lName, Pred(lDelimiter));
      lFolders.Add(lName);
      lIdx := FirstBehind(lPrefix + lName + '\', lIdx);
    end else begin
      lFiles.Add(lName);
      Inc(lIdx);
    end;
  end;
  Result.Folders := lFolders.ToSorted;
  Result.Files := lFiles.ToSorted;
end;

function TwbBSAFile.GetFileName: string;
begin
  Result := bfFileName;
end;

function TwbBSAFile.GetName: string;
begin
  Result := GetFileName;
end;

function TwbBSAFile.OpenResource(const aFileName: string): IwbResource;
begin
  Result := nil;
  var lEntry := FindFile(aFileName);
  if Assigned(lEntry) then
    Result := TwbBSAResource.Create(Self, lEntry);
end;

procedure TwbBSAFile.ResourceDict(const aDict: TwbResourceDict; aFolder: string);
begin
  if Assigned(aDict) then
    for var f in bfArchive.FilesByFolder(aFolder) do
      aDict.TryAdd(f.Name, wbNothing);
end;

function TwbBSAFile.ResourceExists(const aFileName: string): Boolean;
begin
  Result := Assigned(FindFile(aFileName));
end;

procedure TwbBSAFile.ResourceList(const aList: TStrings; aFolder: string = '');
begin
  if Assigned(aList) then
    for var f in bfArchive.FilesByFolder(aFolder) do
      aList.Add(f.Name);
end;

{ TwbBSAResource }

constructor TwbBSAResource.Create(aFile: TwbBSAFile; aFileRecord: Pointer);
begin
  brFile := aFile;
  brFileRecord := aFileRecord;
end;

function TwbBSAResource.GetContainer: IwbResourceContainer;
begin
  Result := brFile;
end;

function TwbBSAResource.GetData: TBytes;
begin
  Result := brFile.GetData(brFileRecord);
end;

function TwbBSAResource.GetStoredSize: Int64;

  function Stored(aChunk: TwbBSFileChunk): Int64;
  begin
    if aChunk.PackedSize > 0 then
      Result := aChunk.PackedSize
    else
      Result := aChunk.Size;
  end;

begin
  var lEntry := TwbBSFileEntry(brFileRecord);
  if Length(lEntry.TexChunks) = 0 then
    Exit(Stored(lEntry));
  Result := 0;
  for var lChunk in lEntry.TexChunks do
    Inc(Result, Stored(lChunk));
end;

function TwbBSAResource.GetModified: TDateTime;
begin
  Result := 0;
end;

{ TwbFolder }

constructor TwbFolder.Create(const aPath: string);
begin
  fPath := IncludeTrailingPathDelimiter(aPath);
end;

destructor TwbFolder.Destroy;
begin

  inherited;
end;

function TwbFolder.GetPathName: string;
begin
  Result := fPath;
end;

function TwbFolder.GetName: string;
begin
  Result := GetPathName;
end;

function TwbFolder.OpenResource(const aFileName: string): IwbResource;
var
  s: string;
begin
  Result := nil;
  s := fPath + aFileName;
  if FileExists(s) then
    Result := TwbFolderResource.Create(Self, s);
end;

const
  FIND_FIRST_EX_LARGE_FETCH = 2;

procedure TwbFolder.AddFiles(const aRelPath: string; aList: TStrings; aDict: TwbResourceDict);
var
  lData: TWin32FindData;
begin
  var lHandle := FindFirstFileEx(PChar(fPath + aRelPath + '*'), FindExInfoBasic, @lData, FindExSearchNameMatch, nil,
    FIND_FIRST_EX_LARGE_FETCH);
  if lHandle = INVALID_HANDLE_VALUE then
    Exit;
  try
    repeat
      var lName := string(PChar(@lData.cFileName[0]));
      if lData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY <> 0 then begin
        if (lName <> '.') and (lName <> '..') and not SameText(lName, cSkippedFolder) then
          AddFiles(aRelPath + lName + '\', aList, aDict);
      end else begin
        var lFileName := LowerCase(aRelPath + lName);
        if Assigned(aDict) then
          aDict.TryAdd(lFileName, wbNothing);
        if Assigned(aList) then
          aList.Add(lFileName);
      end;
    until not FindNextFile(lHandle, lData);
  finally
    Winapi.Windows.FindClose(lHandle);
  end;
end;

procedure TwbFolder.ListFiles(aFolder: string; aList: TStrings; aDict: TwbResourceDict);
begin
  aFolder := aFolder.Replace('/', '\').TrimRight(['\']);
  if aFolder <> '' then
    aFolder := aFolder + '\';
  for var lPart in aFolder.Split(['\']) do
    if SameText(lPart, cSkippedFolder) then
      Exit;
  AddFiles(aFolder, aList, aDict);
end;

procedure TwbFolder.ResourceDict(const aDict: TwbResourceDict; aFolder: string);
begin
  if Assigned(aDict) then
    ListFiles(aFolder, nil, aDict);
end;

function TwbFolder.ResourceExists(const aFileName: string): Boolean;
begin
  Result := FileExists(fPath + aFileName);
end;

procedure TwbFolder.ResourceList(const aList: TStrings; aFolder: string = '');
begin
  if Assigned(aList) then
    ListFiles(aFolder, aList, nil);
end;

function TwbFolder.ReadFolder(const aFolder: string): TwbResourceFolder;
var
  lData    : TWin32FindData;
  lFolders : TwbNameBuffer;
  lFiles   : TwbNameBuffer;
begin
  Result := Default(TwbResourceFolder);
  lFolders := Default(TwbNameBuffer);
  lFiles := Default(TwbNameBuffer);
  var lHandle := FindFirstFileEx(PChar(fPath + FolderPrefix(aFolder) + '*'), FindExInfoBasic, @lData, FindExSearchNameMatch, nil,
    FIND_FIRST_EX_LARGE_FETCH);
  if lHandle = INVALID_HANDLE_VALUE then
    Exit;
  try
    repeat
      var lName := string(PChar(@lData.cFileName[0]));
      if lData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY = 0 then
        lFiles.Add(lName)
      else if (lName <> '.') and (lName <> '..') and not SameText(lName, cSkippedFolder) then
        lFolders.Add(lName);
    until not FindNextFile(lHandle, lData);
  finally
    Winapi.Windows.FindClose(lHandle);
  end;
  Result.Folders := lFolders.ToSorted;
  Result.Files := lFiles.ToSorted;
end;

procedure TwbFolder.ResolveHash(const aHash: Int64; var Results: TDynStrings);
begin
  //...
end;

{ TwbFolderResource }

constructor TwbFolderResource.Create(aFolder: IwbFolderInternal; const aFileName: string);
begin
  frFolder := aFolder;
  frFileName := aFileName;
end;

destructor TwbFolderResource.Destroy;
begin

  inherited;
end;

function TwbFolderResource.GetContainer: IwbResourceContainer;
begin
  Result := frFolder;
end;

function TwbFolderResource.GetStoredSize: Int64;
begin
  Result := TFile.GetSize(frFileName);
end;

function TwbFolderResource.GetModified: TDateTime;
begin
  if not FileAge(frFileName, Result) then
    Result := 0;
end;

function TwbFolderResource.GetData: TBytes;
begin
  with TFileStream.Create(frFileName, fmOpenRead or fmShareDenyWrite) do try
    SetLength(Result, Size);
    if Length(Result) > 0 then
      ReadBuffer(Result[0], Length(Result));
  finally
    Free;
  end;
end;

{ TwbContainerCache }

const
  _AllCount = 1000000;
  _OtherCount = 500000;

constructor TwbContainerCache.Create;
begin
  inherited Create;
  ccFileHashes := TwbHashToStringDict.Create(_OtherCount);
  ccFolderHashes := TwbHashToStringDict.Create(_OtherCount);
end;

destructor TwbContainerCache.Destroy;
begin
  ccFolderHashes.Free;
  ccFileHashes.Free;
  inherited;
end;

procedure TwbContainerCache.Build(const aContainers: TArray<IwbResourceContainer>; const aCapabilities: TwbGameCapabilities; const aGameName: string);
  function CalcHash(const aStr: string; aIsFolder: Boolean): Int64;
  begin
    if gcResourceKeyCRC32NoExtension in aCapabilities then
      Result := TwbHash.BSCRC32(aStr)
    else
      Result := TwbHash.TES4(aStr, not aIsFolder);
  end;

begin
  var lAll: TwbResourceDict := nil;
  var lFiles: TwbResourceDict := nil;
  var lFolders: TwbResourceDict := nil;
  try
    lAll := TwbResourceDict.Create(_AllCount);
    lFiles := TwbResourceDict.Create(_OtherCount);
    lFolders := TwbResourceDict.Create(_OtherCount);

    for var lContainer in aContainers do
      lContainer.ResourceDict(lAll, '');

    var lPath :=  IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
    var lHashSeedName := lPath + aGameName + '.HashSeed.txt';

    if FileExists(lHashSeedName) then
    with TStringList.Create do try
      try
        LoadFromFile(lHashSeedName);
        for var lHashSeedIdx := Pred(Count) downto 0 do begin
          var lHashSeed := Strings[lHashSeedIdx].ToLowerInvariant.Replace('/', '\');
          if not lAll.TryAdd(lHashSeed, wbNothing) then
            Delete(lHashSeedIdx);
        end;
        SaveToFile(lHashSeedName + '2');
      except
        on EStreamError do ;
      end;
    finally
      Free;
    end;

    for var lFullName in lAll.Keys do begin
      var lFolder := ExcludeTrailingBackslash(ExtractFilePath(lFullName)).ToLowerInvariant.Replace('/', '\');
      if lFolders.TryAdd(lFolder, wbNothing) then begin
        ccFolderHashes.TryAdd(CalcHash(lFolder, True), lFolder);
      end;

      var lFile := ExtractFileName(lFullName).ToLowerInvariant;
      if gcResourceKeyCRC32NoExtension in aCapabilities then
        lFile := ChangeFileExt(lFile, '');

      if lFiles.TryAdd(lFile, wbNothing) then begin
        ccFileHashes.TryAdd(CalcHash(lFile, False), lFile);

        if gcTextureDDXAlias in aCapabilities then
          if ExtractFileExt(lFile) = '.dds' then
            lFile := ChangeFileExt(lFile, '.ddx');
            if lFiles.TryAdd(lFile, wbNothing) then begin
              ccFileHashes.TryAdd(CalcHash(lFile, False), lFile);
            end;
      end;
    end;
  finally
    lFolders.Free;
    lFiles.Free;
    lAll.Free;
  end;
end;

function TwbContainerCache.ResolveFileHash(const aHash: Int64): string;
begin
  if not ccFileHashes.TryGetValue(aHash, Result) then
    Result := '';
end;

function TwbContainerCache.ResolveFolderHash(const aHash: Int64): string;
begin
  if not ccFolderHashes.TryGetValue(aHash, Result) then
    Result := '';
end;

{ TwbContainerCacheBuilder }

constructor TwbContainerCacheBuilder.Create(const aContainers: TArray<IwbResourceContainer>; const aCapabilities: TwbGameCapabilities;
  const aGameName: string);
begin
  cbContainers := aContainers;
  cbCapabilities := aCapabilities;
  cbGameName := aGameName;
  inherited Create(False);
end;

destructor TwbContainerCacheBuilder.Destroy;
begin
  inherited;
  cbError.Free;
  cbCache.Free;
end;

procedure TwbContainerCacheBuilder.Execute;
begin
  try
    cbCache := TwbContainerCache.Create;
    cbCache.Build(cbContainers, cbCapabilities, cbGameName);
  except
    cbError := AcquireExceptionObject;
  end;
  cbContainers := nil;
end;

{ TwbBA2File }

function TwbBA2File.GetVersion: Cardinal;
begin
  Result := bfArchive.Version;
end;

end.
