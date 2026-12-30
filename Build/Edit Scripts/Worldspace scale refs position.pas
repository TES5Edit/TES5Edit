{
  Scale references position relative to (CenterX, CenterY) point by ScaleXY factor.
  Script must be applied to worldspace.
}
unit userscript;

const
  CenterX = 28672; // center X point to scale from
  CenterY = 63424; // center Y point to scale from
  ScaleXY = 1.25;  // scale factor

var
  slCELL, slRefs: TStringList;

function RefusedForMorrowind: Boolean;
begin
  Result := wbGameMode = gmTES3;
  if Result then
    AddMessage('This script does not work for Morrowind: it reads a cell''s grid from XCLC and takes a cell to be 4096 units, and a Morrowind cell holds its grid in DATA and is 8192 units');
end;

function Initialize: integer;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  slCELL := TStringList.Create;
  slRefs := TStringList.Create;
end;

function Process(e: IInterface): integer;
var
  Sig, s: string;
begin
  if RefusedForMorrowind then begin
    Result := 1;
    Exit;
  end;
  Sig := Signature(e);
  
  // build a list of temporary cells, to name references that leave them
  if (Sig = 'CELL') and not GetIsPersistent(e) then begin
    s := Format('%d,%d', [
      Integer(GetElementNativeValues(e, 'XCLC\X')),
      Integer(GetElementNativeValues(e, 'XCLC\Y'))
    ]);
    if slCELL.IndexOf(s) = -1 then
      slCELL.Add(s)
    else
      AddMessage('Duplicate cell ' + s);
  end

  else

  // build a list of all references
  if (Sig = 'REFR') or (Sig = 'PGRE') or (Sig = 'PMIS') or (Sig = 'ACHR') or (Sig = 'ACRE') or
     (Sig = 'PARW') or (Sig = 'PBAR') or (Sig = 'PBEA') or (Sig = 'PCON') or (Sig = 'PFLA') or
     (Sig = 'PHZD')
  then begin
    slRefs.AddObject('', e);
  end

  else

  // remove pathgrids and navmeshes
  if (Sig = 'PGRD') or (Sig = 'NAVM') then begin
    RemoveNode(e);
  end;
end;

function Finalize: integer;
var
  i: integer;
  c: TwbGridCell;
  s: string;
  ref, data: IInterface;
begin
  // for each reference
  for i := 0 to slRefs.Count - 1 do begin
    ref := ObjectToElement(slRefs.Objects[i]);
    // skip references without position data, such as deleted ones
    if not ElementExists(ref, 'DATA') then
      Continue;
    // update position, in one step: a temporary reference goes to the cell its position lies in, a persistent one stays in the persistent cell
    data := ElementBySignature(ref, 'DATA');
    BeginUpdate(data);
    try
      SetElementNativeValues(ref, 'DATA\Position\X', (GetElementNativeValues(ref, 'DATA\Position\X') - CenterX)*ScaleXY + CenterX);
      SetElementNativeValues(ref, 'DATA\Position\Y', (GetElementNativeValues(ref, 'DATA\Position\Y') - CenterY)*ScaleXY + CenterY);
    finally
      EndUpdate(data);
    end;
    if not GetIsPersistent(ref) then begin
      c := wbPositionToGridCell(GetPosition(ref));
      s := Format('%d,%d', [c.X, c.Y]);
      if slCELL.IndexOf(s) = -1 then begin
        slCELL.Add(s);
        AddMessage(Format('Outside of the selected cells: %s stands in %s now', [Name(ref), GetElementEditValues(ref, 'Cell')]));
      end;
    end;
  end;
  
  slRefs.Free;
  slCELL.Free;
end;



end.