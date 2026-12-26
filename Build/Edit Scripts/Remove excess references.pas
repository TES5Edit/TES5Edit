{
  Remove random temporary references from cells if there are more than iMinRefs of them
  in a cell.
  Uncomment NAME check to process only references of specific base object.
}
unit RemoveExcessRefs;

const
  iMinRefs = 3;
  sRefSignatures = 'REFR,ACHR,ACRE,PGRE,PMIS,PHZD,PARW,PBAR,PBEA,PCON,PFLA';

var
  lst: TList;
  LastCell: string;

function Initialize: Integer;
begin
  lst := TList.Create;
  Randomize;
end;

// remove what the cell visited last has too many of
procedure RemoveExcess;
var
  i: Integer;
begin
  while lst.Count > iMinRefs do begin
    i := Random(lst.Count);
    RemoveNode(ObjectToElement(lst[i]));
    lst.Delete(i);
  end;
  lst.Clear;
end;

function Process(e: IInterface): Integer;
var
  c: string;
begin
  if Pos(Signature(e), sRefSignatures) > 0 then begin
    //if GetElementEditValues(e, 'NAME') = 'IronArrow "Iron Arrow" [AMMO:0001397D]' then
    if not GetIsPersistent(e) then begin
      c := GetFileName(GetFile(e)) + IntToHex(GetLoadOrderFormID(LinksTo(ElementByName(e, 'Cell'))), 8);
      if c <> LastCell then
        RemoveExcess;
      LastCell := c;
      lst.Add(e);
    end;
  end;
end;

function Finalize: Integer;
begin
  RemoveExcess;
  lst.Free;
end;

end.