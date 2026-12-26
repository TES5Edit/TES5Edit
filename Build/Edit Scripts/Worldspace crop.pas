{
  Crop worldspace by removing cells and child references
}
unit userscript;

const
  NWCellX = -64;
  NWCellY = 64;
  SECellX = 63;
  SECellY = -63;

function Process(e: IInterface): integer;
var
  Sig: string;
  x, y: integer;
  c: TwbGridCell;
begin
  Sig := Signature(e);
  
  // remove out of bounds cells, skip 0,0 persistent cell
  if (Sig = 'CELL') and not GetIsPersistent(e) then begin
    x := GetElementNativeValues(e, 'XCLC\X');
    y := GetElementNativeValues(e, 'XCLC\Y');
    if (x < NWCellX) or (x > SECellX) or (y > NWCellY) or (y < SECellY) then
      RemoveNode(e);
  end else

  // remove out of bounds references
  if (Sig = 'REFR') or (Sig = 'PGRE') or (Sig = 'PMIS') or (Sig = 'ACHR') or (Sig = 'ACRE') or
     (Sig = 'PARW') or (Sig = 'PBAR') or (Sig = 'PBEA') or (Sig = 'PCON') or (Sig = 'PFLA') or
     (Sig = 'PHZD')
  then begin
    // skip references without position data, such as deleted ones
    if not ElementExists(e, 'DATA') then
      Exit;
    c := wbPositionToGridCell(GetPosition(e));
    if (c.X < NWCellX) or (c.X > SECellX) or (c.Y > NWCellY) or (c.Y < SECellY) then
      RemoveNode(e);
  end;
end;

end.