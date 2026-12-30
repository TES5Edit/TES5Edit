{
  Displace worldspace cells and references by ShiftX, ShiftY (measured in cells).
  Should be applied to desired regions and wordspaces separately.
  Teleport data on doors is not updated.
}
unit userscript;

const
  ShiftX = 2;
  ShiftY = -3;

var
  slCells, slReferences: TStringList;

// the size of a cell in the units of a position
function CellSize: integer;
begin
  if wbGameMode = gmSF1 then
    Result := 100
  else
    Result := 4096;
end;

function RefusedForMorrowind: Boolean;
begin
  Result := wbGameMode = gmTES3;
  if Result then
    AddMessage('This script does not work for Morrowind: it reads a cell''s grid from XCLC and takes a cell to be 4096 units, and a Morrowind cell holds its grid in DATA and is 8192 units');
end;

// both coordinates in one step, so that a cell or reference moves once
procedure Shift(e: IInterface; x, y: string; dx, dy: Integer);
var
  subrecord: IInterface;
begin
  subrecord := ElementByPath(e, Copy(x, 1, 4));
  if not Assigned(subrecord) then
    Exit;
  BeginUpdate(subrecord);
  try
    SetElementNativeValues(e, x, GetElementNativeValues(e, x) + dx);
    SetElementNativeValues(e, y, GetElementNativeValues(e, y) + dy);
  finally
    EndUpdate(subrecord);
  end;
end;

function Initialize: integer;
begin
  if RefusedForMorrowind then
    Result := 1
  else begin
    slCells := TStringList.Create;
    slReferences := TStringList.Create;
  end;
end;

function Process(e: IInterface): integer;
var
  Sig: string;
  ent, ents, point: IInterface;
  i, j: integer;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  Sig := Signature(e);

  // update regions
  if Sig = 'REGN' then begin
    ents := ElementByName(e, 'Region Areas');
    for i := 0 to ElementCount(ents) - 1 do begin
      ent := ElementByIndex(ents, i); // get Region Area
      ent := ElementBySignature(ent, 'RPLD'); // points list
      for j := 0 to ElementCount(ent) - 1 do begin
        point := ElementByIndex(ent, j);
        SetElementNativeValues(point, 'X', GetElementNativeValues(point, 'X') + ShiftX*CellSize);
        SetElementNativeValues(point, 'Y', GetElementNativeValues(point, 'Y') + ShiftY*CellSize);
      end;
    end;
  end else

  // update worldspace bounds
  if Sig = 'WRLD' then begin
    SetElementNativeValues(e, 'Worldspace Bounds\NAM0\X', GetElementNativeValues(e, 'Worldspace Bounds\NAM0\X') + ShiftX);
    SetElementNativeValues(e, 'Worldspace Bounds\NAM0\Y', GetElementNativeValues(e, 'Worldspace Bounds\NAM0\Y') + ShiftY);
    SetElementNativeValues(e, 'Worldspace Bounds\NAM9\X', GetElementNativeValues(e, 'Worldspace Bounds\NAM9\X') + ShiftX);
    SetElementNativeValues(e, 'Worldspace Bounds\NAM9\Y', GetElementNativeValues(e, 'Worldspace Bounds\NAM9\Y') + ShiftY);
  end else

  // update CELL grid coords except persistent cell
  if (Sig = 'CELL') and not GetIsPersistent(e) then begin
    slCells.AddObject('', e);
  end else

  // delete pathgrids and navmeshes, must be recreated
  if (Sig = 'NAVM') or (Sig = 'PGRD') then begin
    RemoveNode(e);
  end else

  // update position of references; other records are skipped (should be the LAND only for worldspace group)
  if (Sig = 'REFR') or (Sig = 'PGRE') or (Sig = 'PMIS') or (Sig = 'ACHR') or (Sig = 'ACRE') or
     (Sig = 'PARW') or (Sig = 'PBAR') or (Sig = 'PBEA') or (Sig = 'PCON') or (Sig = 'PFLA') or
     (Sig = 'PHZD')
  then
    slReferences.AddObject('', e);
end;

// a reference goes to the cell its position lies in, so the cells are moved first
function Finalize: integer;
var
  i: integer;
begin
  if not Assigned(slCells) then
    Exit;
  for i := 0 to Pred(slCells.Count) do
    Shift(ObjectToElement(slCells.Objects[i]), 'XCLC\X', 'XCLC\Y', ShiftX, ShiftY);
  for i := 0 to Pred(slReferences.Count) do
    Shift(ObjectToElement(slReferences.Objects[i]), 'DATA\Position\X', 'DATA\Position\Y', ShiftX*CellSize, ShiftY*CellSize);
  slCells.Free;
  slReferences.Free;
end;

end.