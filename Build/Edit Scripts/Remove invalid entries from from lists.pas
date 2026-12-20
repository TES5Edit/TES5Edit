{
  Remove invalid entries from from the following list records:
    - forms list FLST
    - leveled lists LVLN, LVLI, LVSP, LVLC
    - region REGN (weathers and sounds)
    - outfit OTFT
    - non-player character NPC_ (inventory, factions, packages, head parts)
    - keywords in all records if supported
    - papyrus script properties if supported (Skyrim and later games)
  
  Supports all games starting from Oblivion
}
unit RemoveInvalidEntriesFromLists;

function RefusedForMorrowind: Boolean;
begin
  Result := wbGameMode = gmTES3;
  if Result then
    AddMessage('This script does not work for Morrowind: it removes entries that link to no record, and a Morrowind AI package links to none');
end;

function Initialize: integer;
begin
  if RefusedForMorrowind then
    Result := 1;
end;

function IsOblivion: Boolean;
begin
  Result := (wbGameMode = gmTES4) or (wbGameMode = gmTES4R);
end;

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

procedure SanitizeList(entries: IInterface; refpath: string);
var
  entry: IInterface;
  i: integer;
begin
  for i := Pred(ElementCount(entries)) downto 0 do begin
    entry := ElementByIndex(entries, i);
    if refpath <> '' then
      entry := ElementByPath(entry, refpath);
    // an entry without a link, such as a script property that is a number, stays
    if not Assigned(entry) then
      Continue;
    // remove invalid (reported in Check for Errors) or NULL entries
    if (Check(entry) <> '') or not Assigned(LinksTo(entry)) then begin
      AddMessage('Removing ' + FullPath(entry));
      RemoveByIndex(entries, i, True);
    end;
  end;
end;

function Process(e: IInterface): integer;
var
  entries, entry: IInterface;
  i: integer;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  if Signature(e) = 'FLST' then
    SanitizeList(ElementByName(e, 'FormIDs'), '')
  
  else if Pos(Signature(e), 'LVLI LVLN LVLC LVSP') > 0 then begin
    entries := ElementByName(e, 'Leveled List Entries');
    if not IsOblivion then
      SanitizeList(entries, 'LVLO\' + LeveledObject(e))
    else
      SanitizeList(entries, LeveledObject(e));
  end
  
  else if Signature(e) = 'REGN' then begin
    entries := ElementByName(e, 'Region Data Entries');
    for i := 0 to Pred(ElementCount(entries)) do begin
      entry := ElementByIndex(entries, i);
      SanitizeList(ElementBySignature(entry, 'RDWT'), 'Weather');
      if IsOblivion or (wbGameMode = gmFO3) or (wbGameMode = gmFNV) then
        SanitizeList(ElementBySignature(entry, 'RDSD'), 'Sound')
      else
        SanitizeList(ElementBySignature(entry, 'RDSA'), 'Sound');
    end;
  end
  
  else if Signature(e) = 'OTFT' then
    SanitizeList(ElementBySignature(e, 'INAM'), '')
  
  else if Signature(e) = 'NPC_' then begin
    if not IsOblivion then
      SanitizeList(ElementByName(e, 'Items'), 'CNTO\Item')
    else
      SanitizeList(ElementByName(e, 'Items'), 'Item');
    SanitizeList(ElementByName(e, 'Factions'), 'Faction');
    if not IsOblivion then
      SanitizeList(ElementByName(e, 'Packages'), '')
    else
      SanitizeList(ElementByName(e, 'AI Packages'), '');
    SanitizeList(ElementByName(e, 'Head Parts'), '');
  end;
  
  if ElementExists(e, 'Keywords\KWDA') then
    SanitizeList(ElementByPath(e, 'Keywords\KWDA'), '');
  
  if ElementExists(e, 'VMAD') then begin
    entries := ElementByPath(e, 'VMAD\Scripts');
    for i := 0 to Pred(ElementCount(entries)) do begin
      entry := ElementByIndex(entries, i);
      SanitizeList(ElementByName(entry, 'Properties'), 'Value\Object Union\Object v2\FormID');
    end;
  end;
end;

end.