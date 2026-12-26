{
  Shows a list of FormIDs < 800h from selected references
}
unit userscript;

var
  sl: TStringList;

function Initialize: integer;
begin
  sl := TStringList.Create;
end;

function Process(e: IInterface): integer;
var
  s: string;
  formid: Cardinal;
begin
  s := Signature(e);
  
  if Pos(s, 'REFR ACHR ACRE PGRE PMIS PHZD PARW PBAR PBEA PCON PFLA') = 0 then
    Exit;

  formid := GetElementNativeValues(e, 'NAME');
  
  if (formid = 0 ) or (formid >= $800) then
    Exit;
  
  s := IntToHex(formid, 8) + ';' + GetElementEditValues(e, 'NAME');
  
  if sl.IndexOf(s) = -1 then
    sl.Add(s);
end;

function Finalize: integer;
begin
  sl.Sort;
  AddMessage(sl.Text);
  sl.Free;
end;

end.