{
  Replace substring in model file names of records that have models.
  If model already contains sReplaceWith part, it will be skipped.
}
unit ReplaceLtex;

const
  sReplaceWhat = '\dungeons\'; // replace what substring
  sReplaceWith = '\dwemer\'; // replace with substring
  sModelElements = 'Model\MODL,Male World Model,Female World Model,Male\Biped Model\MODL,Male\World Model\MOD2,Female\Biped Model\MOD3,Female\World Model\MOD4,Biped Model\Male\MOD2,Biped Model\Female\MOD3,1st Person\Male\MOD4,1st Person\Female\MOD5';

var
  slModel: TStringList;
 
function Initialize: integer;
begin
  slModel := TStringList.Create;
  slModel.Delimiter := ',';
  slModel.StrictDelimiter := True;
  slModel.DelimitedText := sModelElements;
end;  

function Process(e: IInterface): integer;
var
  i: integer;
  model: IInterface;
  s, r: string;
begin
  for i := 0 to slModel.Count - 1 do begin
    model := ElementByPath(e, slModel[i]);
    if not Assigned(model) then
      Continue;
    s := GetEditValue(model);
    // skip models that already contain sReplaceWith, comment this line out to replace everywhere
    if Pos(LowerCase(sReplaceWith), LowerCase(s)) > 0 then Continue;
    r := StringReplace(s, sReplaceWhat, sReplaceWith, [rfIgnoreCase]);
    if r <> s then
      SetEditValue(model, r);
  end;
end;

function Finalize: integer;
begin
  slModel.Free;
end;  

end.
