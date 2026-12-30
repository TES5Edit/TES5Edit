{
  Put master references in the same cell as overriding references.
  Must be applied to overriding references, not to master!
  To correct cell placements after merging with FNVPlugin.
}
unit UserScript;

function Process(e: IInterface): integer;
var
  s, cellfile: string;
  m, cell: IInterface;
begin
  s := Signature(e);
  if Pos(s, 'REFR ACHR ACRE PGRE PMIS PHZD PARW PBAR PBEA PCON PFLA') = 0 then
    Exit;
  
  m := Master(e);
  if not Assigned(m) then
    Exit;
  
  cell := MasterOrSelf(LinksTo(ElementByName(e, 'Cell')));
  if not Assigned(cell) or Equals(MasterOrSelf(LinksTo(ElementByName(m, 'Cell'))), cell) then
    Exit;

  cellfile := GetFileName(GetFile(cell));
  if Equals(GetFile(cell), GetFile(m)) or HasMaster(GetFile(m), cellfile) then
    SetElementNativeValues(m, 'Cell', LoadOrderFormIDtoFileFormID(GetFile(m), GetLoadOrderFormID(cell)))
  else
    AddMessage(Format('%s stays in its cell: %s belongs to "%s", which "%s" does not have as a master', [Name(m), Name(cell), cellfile, GetFileName(GetFile(m))]));
end;

end.
