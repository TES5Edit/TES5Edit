{
  Changes height of exterior worldspace cells in specified range, both references and landscape.
  Water level, WRLD properties, navmeshes and doors teleport coordinates are not affected! Tweak manually.
  Works for all games but Morrowind, apply to worldspace in xEdit.
  ShiftZ must be divisible by 8
  Min/Max constants set the range of cells to update
}
unit WorldspaceChangeHeight;

const
  ShiftZ = 888;
  MinX = -10;
  MinY = -10;
  MaxX = 10;
  MaxY = 10;
  sRefSignatures = 'REFR,ACHR,ACRE,PGRE,PMIS,PHZD,PARW,PBAR,PBEA,PCON,PFLA';
 
//===========================================================================
function RefusedForMorrowind: Boolean;
begin
  Result := wbGameMode = gmTES3;
  if Result then
    AddMessage('This script does not work for Morrowind: it reads a cell''s grid from XCLC and takes a cell to be 4096 units, and a Morrowind cell holds its grid in DATA and is 8192 units');
end;

//===========================================================================
function Initialize: integer;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  if wbSimpleRecords then begin
    MessageDlg('Simple records must be unchecked in xEdit options', mtInformation, [mbOk], 0);
    Result := 1;
    Exit;
  end;
end;

//===========================================================================
function Process(e: IInterface): integer;
var
  Sig: string;
  cell: IInterface;
  c: TwbGridCell;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  Sig := Signature(e);

  if Sig = 'LAND' then begin
    cell := LinksTo(ElementByName(e, 'Cell'));
    if not Assigned(cell) then
      Exit;
    if (GetElementNativeValues(cell, 'XCLC\X') >= MinX) and
       (GetElementNativeValues(cell, 'XCLC\X') <= MaxX) and
       (GetElementNativeValues(cell, 'XCLC\Y') >= MinY) and
       (GetElementNativeValues(cell, 'XCLC\Y') <= MaxY)
    then
      SetElementNativeValues(e, 'VHGT\Offset', GetElementNativeValues(e, 'VHGT\Offset') + ShiftZ/8);
  end
  // update position of reference records
  else if Pos(Sig, sRefSignatures) <> 0 then begin
    // skip references without position data, such as deleted ones, and those in interior cells
    cell := LinksTo(ElementByName(e, 'Cell'));
    if not ElementExists(e, 'DATA') or not Assigned(ElementByName(cell, 'Worldspace')) then
      Exit;
    c := wbPositionToGridCell(GetPosition(e));
    if (c.X >= MinX) and (c.X <= MaxX) and (c.Y >= MinY) and (c.Y <= MaxY) then
      SetElementNativeValues(e, 'DATA\Position\Z', GetElementNativeValues(e, 'DATA\Position\Z') + ShiftZ);
  end;
end;

end.