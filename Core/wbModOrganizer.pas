{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbModOrganizer;

{$I wbDefines.inc}

interface

uses
  wbInterface;

type
  TwbActiveMod = record
    Name   : string;
    Folder : string;
  end;

  { nothing at all where Mod Organizer did not start the program; Mods has the lowest priority first and Overwrite last; Problem says
    what was not found }
  TwbActiveMods = record
    Profile : string;
    Mods    : TArray<TwbActiveMod>;
    Problem : string;
  end;

function wbActiveMods(aContext: TwbGameContext): TwbActiveMods;

implementation

uses
  Winapi.PsAPI,
  Winapi.Windows,

  System.Classes,
  System.IOUtils,
  System.SysUtils,
  System.Threading;

function MappedDeviceName(const aFileName: string): string;
var
  lBuffer : array[0..32767] of Char;
begin
  Result := '';
  var lFile := CreateFile(PChar(aFileName), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE, nil, OPEN_EXISTING, 0, 0);
  if lFile = INVALID_HANDLE_VALUE then
    Exit;
  try
    var lMapping := CreateFileMapping(lFile, nil, PAGE_READONLY, 0, 0, nil);
    if lMapping = 0 then
      Exit;
    try
      var lView := MapViewOfFile(lMapping, FILE_MAP_READ, 0, 0, 1);
      if not Assigned(lView) then
        Exit;
      try
        SetString(Result, lBuffer, GetMappedFileName(GetCurrentProcess, lView, lBuffer, Length(lBuffer)));
      finally
        UnmapViewOfFile(lView);
      end;
    finally
      CloseHandle(lMapping);
    end;
  finally
    CloseHandle(lFile);
  end;
end;

{ Mod Organizer's file system is a library in every program it starts }
function StartedByModOrganizer: Boolean;
begin
  Result := (GetModuleHandle('usvfs_x64.dll') <> 0) or (GetModuleHandle('usvfs_x86.dll') <> 0);
end;

{ in it opening a file can open another, and only the name of a mapped view tells which }
function RealFileName(const aFileName: string): string;
const
  cNetworkDevice = '\Device\Mup\';
var
  lTarget : array[0..1023] of Char;
begin
  Result := '';
  var lName := MappedDeviceName(aFileName);
  if lName.StartsWith(cNetworkDevice, True) then
    Result := '\\' + Copy(lName, Succ(Length(cNetworkDevice)))
  else if lName <> '' then
    for var lDrive := 'A' to 'Z' do
      if QueryDosDevice(PChar(lDrive + ':'), lTarget, Length(lTarget)) > 0 then begin
        var lDevice := string(PChar(@lTarget[0])) + '\';
        if lName.StartsWith(lDevice, True) then
          Exit(lDrive + ':\' + Copy(lName, Succ(Length(lDevice))));
      end;
end;

function FindProfile(aContext: TwbGameContext): string;
begin
  for var lLinked in [
    aContext.Settings.PluginsFileName,
    ExtractFilePath(aContext.Settings.PluginsFileName) + 'loadorder.txt',
    aContext.Settings.TheGameIniFileName]
  do begin
    Result := ExtractFilePath(RealFileName(lLinked));
    if (Result <> '') and FileExists(Result + 'modlist.txt') then
      Exit;
  end;
  Result := '';
end;

function ReadActiveNames(const aModListFileName: string): TStringList;
begin
  Result := TStringList.Create;
  try
    Result.CaseSensitive := False;
    for var lLine in TFile.ReadAllLines(aModListFileName, TEncoding.UTF8) do
      if lLine.StartsWith('+') then
        Result.Insert(0, Copy(lLine, 2));
  except
    Result.Free;
    raise;
  end;
end;

{ asked at the same time: one after the other, hundreds of folders on a network drive take seconds }
function ModsIn(const aParent: string; aNames: TStrings; out aMissing: string): TArray<TwbActiveMod>;
var
  lExist : TArray<Boolean>;
begin
  var lNames := aNames.ToStringArray;
  SetLength(lExist, Length(lNames));
  TParallel.&For(Low(lNames), High(lNames), procedure(aIndex: Integer)
    begin
      lExist[aIndex] := DirectoryExists(aParent + lNames[aIndex]);
    end);

  Result := nil;
  aMissing := '';
  for var i := Low(lNames) to High(lNames) do
    if lExist[i] then begin
      SetLength(Result, Succ(Length(Result)));
      Result[High(Result)].Name := lNames[i];
      Result[High(Result)].Folder := aParent + lNames[i];
    end else
      aMissing := aMissing + ', ' + lNames[i];
end;

function FindModsFolder(aContext: TwbGameContext; const aProfile: string; aNames: TStrings): string;
begin
  var lData := ExcludeTrailingPathDelimiter(aContext.Settings.DataPath);
  for var i := Low(aContext.Files) to High(aContext.Files) do begin
    var lFolder := ExcludeTrailingPathDelimiter(ExtractFilePath(RealFileName(aContext.Files[i].FullFileNameOnDisk)));
    if (lFolder <> '') and not SameText(lFolder, lData) and (aNames.IndexOf(ExtractFileName(lFolder)) >= 0) then
      Exit(ExtractFilePath(lFolder));
  end;
  Result := ExpandFileName(aProfile + '..\..\mods\');
end;

function wbActiveMods(aContext: TwbGameContext): TwbActiveMods;
var
  lMissing   : string;
  lOverwrite : TwbActiveMod;
begin
  Result := Default(TwbActiveMods);
  if not StartedByModOrganizer then
    Exit;
  Result.Profile := FindProfile(aContext);
  if Result.Profile = '' then begin
    Result.Problem := 'The profile of Mod Organizer was not found.';
    Exit;
  end;

  var lNames: TStringList;
  try
    lNames := ReadActiveNames(Result.Profile + 'modlist.txt');
  except
    on E: Exception do begin
      Result.Problem := E.Message;
      Exit;
    end;
  end;
  try
    Result.Mods := ModsIn(FindModsFolder(aContext, Result.Profile, lNames), lNames, lMissing);
    if not Assigned(Result.Mods) and (lNames.Count > 0) then begin
      Result.Problem := 'The folder of the mods was not found. ';
      lMissing := '';
    end;
  finally
    lNames.Free;
  end;

  lOverwrite.Name := 'Overwrite';
  lOverwrite.Folder := ExpandFileName(Result.Profile + '..\..\overwrite');
  if DirectoryExists(lOverwrite.Folder) then
    Result.Mods := Result.Mods + [lOverwrite]
  else
    lMissing := lMissing + ', ' + lOverwrite.Name;
  if lMissing <> '' then
    Result.Problem := Result.Problem + 'No folder: ' + Copy(lMissing, 3);
end;

end.
