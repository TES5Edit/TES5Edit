{
  Change FormID load order of selected records.
  Built-in xEdit function "Change FormID" available in menu assigns
  new formid, this script only changes load order part of formid.
}
unit UserScript;

var
  NewLoadOrder: Cardinal;

function RefusedForMorrowind: Boolean;
begin
  Result := wbGameMode = gmTES3;
  if Result then
    AddMessage('This script does not work for Morrowind: a Morrowind record''s FormID is derived from the record and can not be set');
end;

function Initialize: integer;
var
  s: string;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  // set this to predefined value if you don't want the script to prompt you
  NewLoadOrder := -1;
  
  if NewLoadOrder = -1 then begin
    Result := 1;
    if not InputQuery('Enter', 'New hexadecimal load order', s) then 
      Exit;
    if s = '' then
      Exit;
    NewLoadOrder := StrToInt64('$' + s);
  end;

  Result := 0;
end;
  
// the FormIDs of a light or medium plugin have more digits of its place than the two this script changes
function IsSmall(aLoadOrder: Cardinal): Boolean;
begin
  Result := (aLoadOrder >= $FE) or ((aLoadOrder = $FD) and (wbGameMode = gmSF1));
end;

// whether a record can be changed, and its plugin can hold the new FormID
function CanFollow(aRecord: IInterface; aFormID: Cardinal): Boolean;
var
  m: IInterface;
begin
  Result := IsEditable(aRecord);
  if not Result then begin
    AddMessage(Name(aRecord) + ' can not be changed');
    Exit;
  end;

  try
    // RecordByFormID takes the number the record has in the file
    m := RecordByFormID(GetFile(aRecord), LoadOrderFormIDtoFileFormID(GetFile(aRecord), aFormID), True);
    if Assigned(m) then begin
      Result := False;
      AddMessage(Format('FormID [%s] is in use by %s', [IntToHex64(aFormID, 8), Name(m)]));
    end;
  except
    on X: Exception do begin
      Result := False;
      AddMessage(Name(aRecord) + ' can not have it: ' + X.Message);
    end;
  end;
end;

// what refers to a record is known only where the reference information of the plugins that can is built
var
  sKnown: string;

function ReferencesKnown(aFile: IInterface): Boolean;
var
  i: integer;
  f: IInterface;
begin
  Result := True;
  if sKnown = GetFileName(aFile) then
    Exit;
  for i := 0 to Pred(FileCount) do begin
    f := FileByIndex(i);
    if not Equals(f, aFile) and not HasMaster(f, GetFileName(aFile)) then
      Continue;
    if ContainerStates(f) and (1 shl csRefsBuild) = 0 then begin
      AddMessage('Reference information is not built for ' + GetFileName(f) + '. Use Right click \ Other \ Build Reference Info and try again.');
      Result := False;
    end;
  end;
  if Result then
    sKnown := GetFileName(aFile);
end;

// gives a record another FormID, and with it its overrides and all that refers to it; nothing is changed unless all of them can be
function MoveToFormID(aRecord: IInterface; aOld, aNew: Cardinal): Boolean;
var
  lstRecords, lstRefs: TList;
  i: integer;
begin
  lstRecords := TList.Create;
  lstRefs := TList.Create;
  lstRecords.Add(aRecord);
  for i := 0 to Pred(OverrideCount(aRecord)) do
    lstRecords.Add(OverrideByIndex(aRecord, i));
  for i := 0 to Pred(ReferencedByCount(aRecord)) do
    lstRefs.Add(ReferencedByIndex(aRecord, i));

  Result := True;
  for i := 0 to Pred(lstRecords.Count) do
    if Result then
      Result := CanFollow(ObjectToElement(lstRecords[i]), aNew);
  if Result then
    Result := ReferencesKnown(GetFile(aRecord));
  for i := 0 to Pred(lstRefs.Count) do
    if Result then
      Result := CanFollow(ObjectToElement(lstRefs[i]), aNew);

  if Result then begin
    for i := 0 to Pred(lstRecords.Count) do
      SetLoadOrderFormID(ObjectToElement(lstRecords[i]), aNew);
    for i := 0 to Pred(lstRefs.Count) do
      CompareExchangeFormID(ObjectToElement(lstRefs[i]), aOld, aNew);
  end;

  lstRefs.Free;
  lstRecords.Free;
end;

function Process(e: IInterface): integer;
var
  OldFormID, NewFormID: Cardinal;
  m: IInterface;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  Result := 0;
  
  // file header doesn't have formid
  if Signature(e) = 'TES4' then
    Exit;
  
  OldFormID := GetLoadOrderFormID(e);
  
  // clear load order byte in oldformid and set new load order in high byte (shifted left by 24 bits)
  NewFormID := (OldFormID and $00FFFFFF) + (NewLoadOrder shl 24);
  
  if NewFormID = OldFormID then
    Exit;
  
  //AddMessage(Format('Changing FormID from [%s] to [%s] on %s', [IntToHex64(OldFormID, 8), IntToHex64(NewFormID, 8), Name(e)]));
  
  // the record in question might originate from master file
  m := MasterOrSelf(e);
  
  // skip overridden records, they follow their master
  if not Equals(m, e) then
    Exit;

  if IsSmall(OldFormID shr 24) or IsSmall(NewLoadOrder) then begin
    AddMessage(Name(e) + ': use "Renumber FormID" for records of light and medium plugins');
    Result := 1;
    Exit;
  end;
  
  if not MoveToFormID(e, OldFormID, NewFormID) then begin
    Result := 1;
    Exit;
  end;
 
end;

end.
