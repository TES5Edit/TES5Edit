{
  Export and import weapons stats from *.csv files.
  Right click and apply script to selected weapons, weapon group,
  plugin or several selected plugins.
}
unit UserScript;

var
  slWeap, slValues, slLookup, slVersions: TStringList;
  DoExport: boolean;

// what an import finds a weapon by: the plugin it is from and its number there, which are the same for each of its overrides
function WeaponKey(aPlugin, aFormID: string): string;
begin
  Result := aPlugin + ' ' + Copy(aFormID, 3, 6);
end;

// create lookup lists (just to speed up the import process)
procedure FillLookup;
var
  i: integer;
  s: string;
begin
  for i := 0 to Pred(slWeap.Count) do begin
    slValues.DelimitedText := slWeap[i];
    s := '';
    if slValues.Count > 0 then
      s := Copy(slValues[0], 2, 8);
    // a file without the columns of the plugins has the number alone
    if slValues.Count = 11 then begin
      s := WeaponKey(slValues[9], s);
      slVersions.Add(s + ' ' + slValues[10]);
    end else
      slVersions.Add('');
    slLookup.Add(s);
  end;
end;

function Initialize: integer;
var
  i: integer;
  dlgOpen: TOpenDialog;
begin
  Result := 0;
  
  // select Export or Import mode
  i := MessageDlg('Export [YES] or import [NO] weapons stats from file?', mtConfirmation, [mbYes, mbNo, mbCancel], 0);
  if i = mrYes then DoExport := true else
    if i = mrNo then DoExport := false else begin
      Result := 1;
      Exit;
    end;

  // strings list with weapons data
  slWeap := TStringList.Create;

  // list used to divide imported values
  slValues := TStringList.Create;
  slValues.Delimiter := ';';
  slValues.StrictDelimiter := true; // don't treat space as a delimiter

  // lookup list to find formids when importing
  slLookup := TStringList.Create;
  slVersions := TStringList.Create;
  
  if DoExport then begin
    // Export: add columns headers line
    slWeap.Add('FormID;Name;Value;Weight;Damage;Speed;Reach;Crit.Damage;Crit.Mult;Plugin;Exported from');
  end else begin
    // Import: select file name to import from
    dlgOpen := TOpenDialog.Create(nil);
    dlgOpen.Filter := 'Spreadsheet files (*.csv)|*.csv';
    if dlgOpen.Execute then begin
      slWeap.LoadFromFile(dlgOpen.FileName);
      // remove the first header line
      if slWeap.Count > 0 then slWeap.Delete(0);
      FillLookup;
    end;
    dlgOpen.Free;
    // nothing to import
    if slWeap.Count = 0 then begin
      slWeap.Free;
      slValues.Free;
      Result := 1;
      Exit;
    end;
  end;
  
end;

function Process(e: IInterface): integer;
var
  i: integer;
  s: string;
begin
  Result := 0;
  
  // process only weapons, skip other records
  if Signature(e) <> 'WEAP' then
    Exit;
  
  if DoExport then begin
    // use square brackets [] on formid to prevent Excel from treating them as a numbers
    slWeap.Add(Format('[%s];%s;%s;%s;%s;%s;%s;%s;%s;%s;%s', [
      // FixedFormID depends only on explicit masters and not affected by plugin's load order
      IntToHex(FixedFormID(e), 8),
      // it would be two columns
      StringReplace(GetElementEditValues(e, 'FULL - Name'), ';', ',', [rfReplaceAll]),
      GetElementEditValues(e, 'DATA\Value'),
      GetElementEditValues(e, 'DATA\Weight'),
      GetElementEditValues(e, 'DATA\Damage'),
      GetElementEditValues(e, 'DNAM\Speed'),
      GetElementEditValues(e, 'DNAM\Reach'),
      GetElementEditValues(e, 'CRDT\Damage'),
      GetElementEditValues(e, 'CRDT\% Mult'),
      GetFileName(MasterOrSelf(e)),
      GetFileName(e)
    ]));
  end else begin
    // the line of this plugin's version of the weapon, of any other version, or one with the number alone
    s := WeaponKey(GetFileName(MasterOrSelf(e)), IntToHex(FixedFormID(e), 8));
    i := slVersions.IndexOf(s + ' ' + GetFileName(e));
    if i = -1 then
      i := slLookup.IndexOf(s);
    if i = -1 then
      i := slLookup.IndexOf(IntToHex(FixedFormID(e), 8));
    // we have a values to import
    if i <> -1 then begin
      // split string by ";" char
      slValues.DelimitedText := slWeap[i];
      // there should be 11 columns in each line, or 9 without the plugins
      if (slValues.Count = 9) or (slValues.Count = 11) then begin
        // uncomment if you want to import names
        //SetElementEditValues(e, 'FULL - Name', slValues[1]);
        SetElementEditValues(e, 'DATA\Value',  slValues[2]);
        SetElementEditValues(e, 'DATA\Weight', slValues[3]);
        SetElementEditValues(e, 'DATA\Damage', slValues[4]);
        SetElementEditValues(e, 'DNAM\Speed',  slValues[5]);
        SetElementEditValues(e, 'DNAM\Reach',  slValues[6]);
        SetElementEditValues(e, 'CRDT\Damage', slValues[7]);
        SetElementEditValues(e, 'CRDT\% Mult', slValues[8]);
      end else
        AddMessage(Format('Line %d doesn''t have 11 columns', [i+1]));
    end;
  end;
end;

function Finalize: integer;
var
  dlgSave: TSaveDialog;
begin
  Result := 0;
  
  if not Assigned(slWeap) then
    Exit;
    
  // save export file only if we have any data besides header line
  if DoExport and (slWeap.Count > 1) then begin
    // ask for file to export to
    dlgSave := TSaveDialog.Create(nil);
    dlgSave.Options := dlgSave.Options + [ofOverwritePrompt];
    dlgSave.Filter := 'Spreadsheet files (*.csv)|*.csv';
    dlgSave.InitialDir := ProgramPath;
    dlgSave.FileName := 'weapons.csv';
    if dlgSave.Execute then
      slWeap.SaveToFile(dlgSave.FileName);
    dlgSave.Free;
  end;

  slWeap.Free;
  slValues.Free;
  slLookup.Free;
  slVersions.Free;
  
 end;

end.