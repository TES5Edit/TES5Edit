{
  Find and update records with Form Version less than FV_Check.
  FV_Set is a new value to set.
  The numbers are Skyrim's: set both for another game, and add it to Initialize.
}
unit UserScript;

const
  FV_Check = 40;
  FV_Set = 43;

function Initialize: integer;
begin
  if (wbGameMode <> gmTES5) and (wbGameMode <> gmEnderal) and (wbGameMode <> gmSSE) and (wbGameMode <> gmTES5VR) and (wbGameMode <> gmEnderalSE) then begin
    AddMessage(Format('The form versions in this script are not those of %s, nothing was changed', [wbGameName2]));
    Result := 1;
  end;
end;

function Process(Rec: IInterface): integer;
var
  fv: integer;
begin
  Result := 0;
  
  fv := GetFormVersion(Rec);
  
  if (fv > 0) and (fv < FV_Check) then begin
    AddMessage(Format('Found form version %d on %s', [fv, Name(Rec)]));
    SetFormVersion(Rec, FV_Set);
  end;
  
end;

end.
