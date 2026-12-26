{
  Sometime mods are released for another language, or author accidently
  edited some records and they got saved with a different language.
  This script will copy FULL and DESC subrecords from master to restore original names.
}
unit UserScript;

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

function Process(e: IInterface): integer;
var
  m: IInterface;
begin
  if not ElementExists(e, 'FULL') and not ElementExists(e, 'DESC') then
    Exit;

  // get the version before this one
  m := VersionBefore(e);
  
  // no master - nothing to restore
  if not Assigned(m) then
    Exit;

  if not SameText(GetElementEditValues(e, 'FULL'), GetElementEditValues(m, 'FULL')) then
    SetElementEditValues(e, 'FULL', GetElementEditValues(m, 'FULL'));
  if not SameText(GetElementEditValues(e, 'DESC'), GetElementEditValues(m, 'DESC')) then
    SetElementEditValues(e, 'DESC', GetElementEditValues(m, 'DESC'));
end;

end.