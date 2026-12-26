{
  Renumber FormIDs of selected records starting from provided value
}
unit UserScript;

var
  NewFormID: Cardinal;

function RefusedForMorrowind: Boolean;
begin
  Result := wbGameMode = gmTES3;
  if Result then
    AddMessage('This script does not work for Morrowind: a Morrowind record''s FormID is derived from the record and can not be set');
end;

function Initialize: integer;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  NewFormID := 0;
end;
  
function Process(e: IInterface): integer;
var
  OldFormID: Cardinal;
  m: IInterface;
  s: string;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  // file header doesn't have formid
  if Signature(e) = 'TES4' then
    Exit;

  OldFormID := GetLoadOrderFormID(e);

  if NewFormID = 0 then begin
    Result := 1;
    s := InputBox('Enter', 'New starting FormID', IntToHex64(OldFormID, 8));
    if s = '' then
      Exit;
    NewFormID := StrToInt64('$' + s);
  end;

  Result := 0;
 
  // the record in question might originate from master file
  m := MasterOrSelf(e);
  
  // skip overridden records
  if not Equals(m, e) then
    Exit;

  // it has that number already
  if NewFormID = OldFormID then begin
    Inc(NewFormID);
    Exit;
  end;

  // RecordByFormID takes the number the record has in the file
  m := RecordByFormID(GetFile(e), LoadOrderFormIDtoFileFormID(GetFile(e), NewFormID), True);
  if Assigned(m) then begin
    AddMessage(Format('FormID [%s] is in use by %s', [IntToHex64(NewFormID, 8), Name(m)]));
    Result := 1;
    Exit;
  end;
  m := e;

  AddMessage(Format('Changing FormID from [%s] to [%s] on %s', [IntToHex64(OldFormID, 8), IntToHex64(NewFormID, 8), Name(e)]));

  // first change formid of references
  while ReferencedByCount(m) > 0 do
    CompareExchangeFormID(ReferencedByIndex(m, 0), OldFormID, NewFormID);

  // change formid of record
  SetLoadOrderFormID(e, NewFormID);
  
  // increment formid
  Inc(NewFormID);

end;

end.
