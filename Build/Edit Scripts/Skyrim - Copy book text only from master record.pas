{
  Script to copy only book's content from the last overridden record.
  Other fields are unchanged.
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
  if Signature(e) <> 'BOOK' then Exit;
  m := VersionBefore(e);
  if not Assigned(m) then Exit;
  SetElementEditValues(e, 'DESC', GetElementEditValues(m, 'DESC'));
end;

end.
