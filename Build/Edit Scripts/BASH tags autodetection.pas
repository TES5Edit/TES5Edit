{
  Detect needed BASH tags for selected records (or whole plugin).
  Only plugin in question and its dependencies must be loaded (same as for cleaning).
  Tags information: http://tesfans.org/guides/wrye bash/docs/Wrye Bash Advanced Readme.html#patch-tags
  Currently supported tags:
    Delev, Relev
    Factions
    Invent
    Names
  
  Version: 1.0
}
unit BashTagsDetector;

var
  slTags: TStringList;
  
function IsOblivion: Boolean;
begin
  Result := (wbGameMode = gmTES4) or (wbGameMode = gmTES4R);
end;

function Initialize: integer;
begin
  Result := 0;
  slTags := TStringList.Create; // list of tags
  slTags.Delimiter := ','; // separated by comma
end;

// tag already exists?
function TagExists(t: string): boolean;
begin
  Result := (slTags.IndexOf(t) <> -1);
end;

// add tag
procedure AddTag(t: string);
begin
  if not TagExists(t) then
    slTags.Add(t);
end;

{==================================================================}
// the name of an entry's object in a leveled list
function LeveledObject(e: IInterface): string;
begin
  if Signature(e) = 'LVLN' then
    Result := 'NPC'
  else if Signature(e) = 'LVLC' then
    Result := 'Creature'
  else if Signature(e) = 'LVSP' then
    Result := 'Spell'
  else
    Result := 'Item';
end;

// the entries of a leveled list, a line for each object: its FormID = level, count, chance and extra data of all its entries
function LeveledEntries(entries: IInterface; base, objectname: string): TStringList;
var
  i: integer;
  ent, coed: IInterface;
  s, previous: string;
  sl: TStringList;
  o: IInterface;
begin
  sl := TStringList.Create;
  sl.Duplicates := dupAccept;
  sl.Sorted := True;
  for i := 0 to ElementCount(entries) - 1 do begin
    ent := ElementByIndex(entries, i);
    if GetElementNativeValues(ent, base + objectname) = 0 then
      Continue;
    o := LinksTo(ElementByPath(ent, base + objectname));
    if Assigned(o) then
      s := IntToHex(GetLoadOrderFormID(o), 8)
    else
      s := StringReplace(GetElementEditValues(ent, base + objectname), '=', '-', [rfReplaceAll]);
    s := s + '=' + GetElementEditValues(ent, base + 'Level') + ' ' + GetElementEditValues(ent, base + 'Count') + ' ';
    // an older entry has none
    if GetElementEditValues(ent, base + 'Chance None') = '' then
      s := s + '0'
    else
      s := s + GetElementEditValues(ent, base + 'Chance None');
    coed := ElementByName(ent, 'COED - Extra Data');
    // sortkey is a compact text representation of element's values
    if Assigned(coed) then
      s := s + ' ' + SortKey(coed, True);
    sl.Add(s);
  end;
  Result := TStringList.Create;
  for i := 0 to sl.Count - 1 do begin
    s := Copy(sl[i], 1, Pos('=', sl[i]));
    if s = previous then
      Result[Result.Count - 1] := Result[Result.Count - 1] + ' | ' + Copy(sl[i], Length(s) + 1, Length(sl[i]))
    else
      Result.Add(sl[i]);
    previous := s;
  end;
  sl.Free;
end;

// Delev, Relev
function CheckDelevRelev(e, m: IInterface): integer;
var
  i, idx: integer;
  entries, entriesmaster: IInterface; // leveled list entries
  base: string; // path to an entry's data
  sl, slmaster: TStringList;
begin
  Result := 0;

  // nothing to do if already tagged
  if TagExists('Delev') and TagExists('Relev') then
    Exit;
  
  // get Leveled List Entries
  entries := ElementByName(e, 'Leveled List Entries');
  entriesmaster := ElementByName(m, 'Leveled List Entries');
  
  if not Assigned(entriesmaster) then
    Exit;
  
  // an Oblivion entry is the LVLO member itself
  if IsOblivion then
    base := ''
  else
    base := 'LVLO\';

  // Wrye Bash goes by the object: Delev takes out those without an entry, Relev brings along all entries of one whose entries differ
  sl := LeveledEntries(entries, base, LeveledObject(e));
  slmaster := LeveledEntries(entriesmaster, base, LeveledObject(e));
  for i := 0 to slmaster.Count - 1 do begin
    idx := sl.IndexOfName(slmaster.Names[i]);
    if idx = -1 then
      AddTag('Delev')
    else if sl[idx] <> slmaster[i] then
      AddTag('Relev');
  end;
  sl.Free;
  slmaster.Free;
end;

{==================================================================}
// Invent
function CheckInvent(e, m: IInterface): integer;
var
  items, itemsmaster: IInterface;
begin
  Result := 0;
  
  if TagExists('Invent') then
    Exit;

  items := ElementByName(e, 'Items');
  itemsmaster := ElementByName(m, 'Items');
  
  if Assigned(items) <> Assigned(itemsmaster) then begin
    AddTag('Invent');
    Exit;
  end;
  
  if not Assigned(items) then
    Exit;
  
  // Items are sorted, so we don't need to compare by individual item
  // SortKey combines all the items data
  if SortKey(items, True) <> SortKey(itemsmaster, True) then
    AddTag('Invent');
end;

{==================================================================}
// Factions
function CheckFactions(e, m: IInterface): integer;
var
  f, fm: IInterface;
  ent, entmaster: IInterface;
  i: integer;
begin
  Result := 0;
  
  if TagExists('Factions') then
    Exit;

  f := ElementByName(e, 'Factions');
  fm := ElementByName(m, 'Factions');
  
  if Assigned(f) <> Assigned(fm) then begin
    AddTag('Factions');
    Exit;
  end;

  if not Assigned(f) then
    Exit;
  
  if ElementCount(f) <> ElementCount(fm) then begin
    AddTag('Factions');
    Exit;
  end;
  
  for i := 0 to ElementCount(f) - 1 do begin
    ent := ElementByIndex(f, i);
    entmaster := ElementByIndex(fm, i);
    if (GetElementEditValues(ent, 'Faction') <> GetElementEditValues(entmaster, 'Faction')) or
       (GetElementEditValues(ent, 'Rank') <> GetElementEditValues(entmaster, 'Rank')) then
      AddTag('Factions');
  end;
end;

{==================================================================}
// Names
function CheckNames(e, m: IInterface): integer;
begin
  Result := 0;
  
  if TagExists('Names') then
    Exit;

  if GetElementEditValues(e, 'FULL - Name') <> GetElementEditValues(m, 'FULL - Name') then
    AddTag('Names');
end;

{==================================================================}
// the version of the record that e changes: the last one loaded before it
function VersionBefore(e: IInterface): IInterface;
var
  m: IInterface;
  i: integer;
begin
  m := Master(e);
  Result := m;
  if not Assigned(m) then
    Exit;
  for i := 0 to Pred(OverrideCount(m)) do begin
    if Equals(OverrideByIndex(m, i), e) then
      Exit;
    Result := OverrideByIndex(m, i);
  end;
end;

{==================================================================}
function Process(e: IInterface): integer;
var
  m: IInterface; // master record
  sig: string;
begin
  Result := 0;
  
  // get the version before this one
  m := VersionBefore(e);
  
  // no master - nothing to detect
  if not Assigned(m) then
    Exit;
  
  // debug messages
  //AddMessage(FullPath(e));
  //AddMessage(FullPath(m));
  //AddMessage('overridecount: ' + IntToStr(OverrideCount(m)));
  
  // debug messages
  //AddMessage(FullPath(m));

  sig := Signature(e);
  
  if (sig = 'LVLI') or (sig = 'LVLC') or (sig = 'LVLN') or (sig = 'LVSP') then
    Result := CheckDelevRelev(e, m);
  if (sig = 'NPC_') or (sig = 'CREA') or (sig = 'CONT') then
    Result := CheckInvent(e, m);
  if (sig = 'NPC_') or (sig = 'CREA') then
    Result := CheckFactions(e, m);
  if (sig <> 'CELL') and (sig <> 'REFR') and (sig <> 'ACHR') and (sig <> 'NAVM') then
    Result := CheckNames(e, m);
    
end;

function Finalize: integer;
begin
  Result := 0;
  
  if not Assigned(slTags) then
    Exit;
  
  slTags.Sort;
  
  if slTags.Count > 0 then
    AddMessage(Format('{{BASH:%s}}', [slTags.DelimitedText]))
  else
    AddMessage('No tags suggested');
  
  slTags.Free;
end;



end.
