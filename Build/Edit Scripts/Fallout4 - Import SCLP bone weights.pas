{
  Import *.sclp bone scales into Armor Addon record
  Apply to ARMA record
}
unit FO4ImportSCLP;

const
  bUseDataPath = 0; // 0 - use Edit Scripts folder by default, 1 - use Data folder

// the value of a number written with a decimal point, whatever the system's separator is
function PointToFloat(s: string): double;
var
  i: integer;
  digit: double;
begin
  i := Pos('.', s);
  if i = 0 then
    i := Length(s) + 1;
  Result := StrToInt(Copy(s, 1, i - 1));
  digit := 1;
  for i := i + 1 to Length(s) do begin
    digit := digit / 10;
    Result := Result + StrToInt(Copy(s, i, 1)) * digit;
  end;
end;

procedure ImportSCLP(e: IInterface; aGender, aFileName: string);
var
  BoneData, GenderEntry, Bones, Bone: IInterface;
  sl, slBones: TStringList;
  regexp: TPerlRegEx;
  i: integer;
  x, y, z: double;
  bFound: Boolean;
begin
  sl := TStringList.Create;
  slBones := TStringList.Create;
  regexp := TPerlRegEx.Create;
  try
    // reading the bones first, a file without any leaves the record as it is
    sl.LoadFromFile(aFileName);
    regexp.Subject := sl.Text;
    regexp.RegEx := '"Name"[:\s]*"(\w+)".+?"x"[:\s]*([0-9\.]+).+?"y"[:\s]*([0-9\.]+).+?"z"[:\s]*([0-9\.]+)';
    regexp.Options := [preCaseLess, preMultiLine, preSingleLine];
    while regexp.MatchAgain do begin
      // skip unchanged 1.0 bone weights
      x := PointToFloat(regexp.Groups[2]);
      y := PointToFloat(regexp.Groups[3]);
      z := PointToFloat(regexp.Groups[4]);
      if SameValue(x, 1.0) and SameValue(y, 1.0) and SameValue(z, 1.0) then begin
        AddMessage('Skipping "' + regexp.Groups[1] + '" because of unchanged weights');
        Continue;
      end;
      for i := 1 to 4 do
        slBones.Add(regexp.Groups[i]);
    end;

    if slBones.Count = 0 then begin
      AddMessage('No bones to import in ' + aFileName);
      Exit;
    end;

    // if not bone scales present, then create
    if not ElementExists(e, 'Sculpt Data') then begin
      BoneData := Add(e, 'Sculpt Data', True);
      // gender entry is created automatically
      GenderEntry := ElementByIndex(BoneData, 0);
    end
    // otherwise find existing one for our gender
    else begin
      BoneData := ElementByName(e, 'Sculpt Data');
      for i := 0 to Pred(ElementCount(BoneData)) do begin
        GenderEntry := ElementByIndex(BoneData, i);
        if GetElementEditValues(GenderEntry, 'BSMP') = aGender then begin
          // if found, remove current bones
          RemoveElement(GenderEntry, 'Bone Scale Modifiers');
          bFound := True;
          Break;
        end;
      end;
      // if gender entry not found, then add a new one
      if not bFound then
        GenderEntry := ElementAssign(BoneData, HighInteger, nil, False);
    end;

    // setting gender
    SetElementEditValues(GenderEntry, 'BSMP', aGender);
    // adding bone scales
    Bones := ElementAssign(GenderEntry, 1, nil, False);

    for i := 0 to Pred(slBones.Count div 4) do begin
      // first entry is created automatically
      if i = 0 then
        Bone := ElementByIndex(Bones, 0)
      else
        Bone := ElementAssign(Bones, HighInteger, nil, False);

      // setting values, normalized around 0.0
      SetElementEditValues(Bone, 'BSMB', slBones[i * 4]);
      SetElementNativeValues(Bone, 'BSMS\X', PointToFloat(slBones[i * 4 + 1]) - 1.0);
      SetElementNativeValues(Bone, 'BSMS\Y', PointToFloat(slBones[i * 4 + 2]) - 1.0);
      SetElementNativeValues(Bone, 'BSMS\Z', PointToFloat(slBones[i * 4 + 3]) - 1.0);
    end;
    AddMessage(Format('Done. Imported %d bones.', [slBones.Count div 4]));
  finally
    regexp.Free;
    slBones.Free;
    sl.Free;
  end;
end;

function Process(e: IInterface): Integer;
var
  dlg: TOpenDialog;
  fname, gender: string;
begin
  if Signature(e) <> 'ARMA' then
    Exit;
  
  dlg := TOpenDialog.Create(nil);
  try
    dlg.Filter := 'SCLP files (*.sclp)|*.sclp';
    if bUseDataPath = 1 then
      dlg.InitialDir := wbDataPath
    else
      dlg.InitialDir := wbScriptsPath;
    dlg.FileName := EditorID(e) + '.sclp';
    if dlg.Execute then
      fname := dlg.FileName
    else
      Exit;
  finally
    dlg.Free;
  end;

  if MessageDlg('Import as Male [YES] or Female [NO] bones?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    gender := 'Male'
  else
    gender := 'Female';
  
  ImportSCLP(e, gender, fname);
end;

end.
