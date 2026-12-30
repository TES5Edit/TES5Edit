{
  Find and update records with Form Version less than FV_Check.
  FV_Set is a new value to set.
  The form version also says how the data of a record is laid out, and a new number does not
  change the data. A record that would be read differently with the new one keeps the old one,
  unless xEdit finds an error in it now that is gone with the new one, and no other error.
  The numbers are Skyrim's: set both for another game, and add it to Initialize.
}
unit UserScript;

const
  FV_Check = 40;
  FV_Set = 43;

var
  slBefore, slAfter, slWrongBefore, slWrongAfter: TStringList;
  iUpdated, iLeft: integer;

function Initialize: integer;
begin
  if (wbGameMode <> gmTES5) and (wbGameMode <> gmEnderal) and (wbGameMode <> gmSSE) and (wbGameMode <> gmTES5VR) and (wbGameMode <> gmEnderalSE) then begin
    AddMessage(Format('The form versions in this script are not those of %s, nothing was changed', [wbGameName2]));
    Result := 1;
    Exit;
  end;
  if not wbDecodeTextureHashes then begin
    AddMessage('This script needs the option "Decode Texture Hashes", nothing was changed');
    Result := 1;
    Exit;
  end;
  slBefore := TStringList.Create;
  slAfter := TStringList.Create;
  slWrongBefore := TStringList.Create;
  slWrongAfter := TStringList.Create;
end;

// a line for each element in it, with its path in front, and the path of each error
procedure AddLines(e: IInterface; aPath: string; aLines, aWrong: TStringList);
var
  i: integer;
begin
  aLines.Add(aPath + #9 + GetEditValue(e));
  if Check(e) <> '' then
    aWrong.Add(aPath);
  for i := 0 to Pred(ElementCount(e)) do
    AddLines(ElementByIndex(e, i), aPath + '\' + Name(ElementByIndex(e, i)), aLines, aWrong);
end;

// what a record says, without its header, which holds the version
procedure ReadRecord(Rec: IInterface; aLines, aWrong: TStringList);
var
  i: integer;
  e: IInterface;
begin
  aLines.Clear;
  aWrong.Clear;
  for i := 0 to Pred(ElementCount(Rec)) do begin
    e := ElementByIndex(Rec, i);
    if Name(e) <> 'Record Header' then
      AddLines(e, Name(e), aLines, aWrong);
  end;
end;

// the path of the first element that is not the same before and after
function ChangedField: string;
var
  i: integer;
  s: string;
begin
  Result := '';
  for i := 0 to Pred(slBefore.Count) do begin
    s := slBefore[i];
    if i < slAfter.Count then
      if s = slAfter[i] then
        Continue;
    Result := Copy(s, 1, Pos(#9, s) - 1);
    Exit;
  end;
  if slAfter.Count > slBefore.Count then begin
    s := slAfter[slBefore.Count];
    Result := Copy(s, 1, Pos(#9, s) - 1);
  end;
end;

// an error is gone and there is none where there was none
function IsMended: boolean;
var
  i: integer;
begin
  Result := slWrongAfter.Count < slWrongBefore.Count;
  for i := 0 to Pred(slWrongAfter.Count) do
    if slWrongBefore.IndexOf(slWrongAfter[i]) < 0 then
      Result := False;
end;

function Process(Rec: IInterface): integer;
var
  fv: integer;
  s: string;
begin
  Result := 0;
  
  fv := GetFormVersion(Rec);
  
  if (fv > 0) and (fv < FV_Check) then begin
    ReadRecord(Rec, slBefore, slWrongBefore);
    SetFormVersion(Rec, FV_Set);
    ReadRecord(Rec, slAfter, slWrongAfter);
    if IsMended or ((slAfter.Text = slBefore.Text) and (slWrongAfter.Text = slWrongBefore.Text)) then begin
      AddMessage(Format('Form version %d updated on %s', [fv, Name(Rec)]));
      iUpdated := iUpdated + 1;
    end else begin
      s := ChangedField;
      SetFormVersion(Rec, fv);
      AddMessage(Format('Form version %d left on %s: "%s" would be read differently with %d', [fv, Name(Rec), s, FV_Set]));
      iLeft := iLeft + 1;
    end;
  end;
  
end;

function Finalize: integer;
begin
  AddMessage(Format('%d records updated, %d left as they are', [iUpdated, iLeft]));
  slBefore.Free;
  slAfter.Free;
  slWrongBefore.Free;
  slWrongAfter.Free;
end;

end.
