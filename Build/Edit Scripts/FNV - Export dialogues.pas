{
  Export selected quest dialogues for Fallout 3 and Fallout New Vegas
  Apply to quest record(s)
}
unit FNVExportDialogue;

const
  fDebug = False;

var
  slExport: TStringList;
  lstRecursion: TList;
  ExportFileName, InfoNPCID, InfoSPEAKER: string;

//============================================================================
// uncomment to check debug messages
procedure AddDebug(aMsg: string);
begin
  if fDebug then
    AddMessage('DEBUG: ' + aMsg);
end;

//============================================================================
function Initialize: integer;
begin
  slExport := TStringList.Create;
  lstRecursion := TList.Create;
end;

//============================================================================
function InfoFileName(QuestID, DialID: string; InfoFormID, RespNum: integer): string;
var
  qlen, dlen: integer;
begin
  qlen := Length(QuestID);
  dlen := Length(DialID);
  if qlen + dlen > 25 then begin
    if qlen > 10 then begin
      qlen := 10;
      dlen := 15;
    end else
      dlen := 10 - qlen + 15;
  end;
  Result := Format('%s_%s_%s_%d', [
    Copy(QuestID, 1, qlen),
    Copy(DialID, 1, dlen),
    IntToHex(InfoFormID and $FFFFFF, 8),
    RespNum
  ]);
end;

//============================================================================
// get voice types from record or reference of record (not to be called directly)
procedure GetRecordVoiceTypes2(e: IInterface; lstVoice: TStringList);
var
  sig: string;
  i: integer;
  ent, ents: IInterface;
begin
  // recursive function, prevent calling itself in loop
  // check against the list of processed FormIDs
  if lstRecursion.IndexOf(GetLoadOrderFormID(e)) <> -1 then Exit
    else lstRecursion.Add(GetLoadOrderFormID(e));
  
  e := WinningOverride(e);
  AddDebug('GetRecordVoiceType '+Name(e));

  sig := Signature(e);
  if (sig = 'REFR') or (sig = 'ACHR') or (sig = 'ACRE') then begin
    e := WinningOverride(BaseRecord(e));
    sig := Signature(e);
  end;
    
  // Voice type record
  if sig = 'VTYP' then begin
    lstVoice.AddObject(EditorID(e), e);
  end
  // NPC_ or CREA record
  else if (sig = 'NPC_') or (sig = 'CREA') then begin
    // if has voice then get it
    // its own voice, unless the template gives it its traits
    if ElementExists(e, 'VTCK - Voice') and not (ElementExists(e, 'TPLT - Template') and (GetElementNativeValues(e, 'ACBS\Template Flags') and 1 <> 0)) then begin
      InfoNPCID := Name(e);
      //InfoRACEID := GetElementEditValues(e, 'RNAM - Race');
      ent := LinksTo(ElementByName(e, 'VTCK - Voice'));
      GetRecordVoiceTypes2(ent, lstVoice);
    end
    // otherwise get voice from template
    else if ElementExists(e, 'TPLT - Template') then begin
      ent := LinksTo(ElementByName(e, 'TPLT - Template'));
      GetRecordVoiceTypes2(ent, lstVoice);
    end;
  end
  // npc leveled list
  else if (sig = 'LVLN') or (sig = 'LVLC') then begin
    ents := ElementByName(e, 'Leveled List Entries');
    for i := 0 to Pred(ElementCount(ents)) do begin
      ent := ElementByIndex(ents, i);
      if sig = 'LVLN' then
        ent := LinksTo(ElementByPath(ent, 'LVLO\NPC'))
      else
        ent := LinksTo(ElementByPath(ent, 'LVLO\Creature'));
      GetRecordVoiceTypes2(ent, lstVoice);
    end;
  end
  // Talking activator record
  else if sig = 'TACT' then begin
    ent := WinningOverride(LinksTo(ElementByName(e, 'VNAM - Voice Type')));
    if Signature(ent) = 'VTYP' then lstVoice.AddObject(EditorID(ent), ent);
  end
  // Form List record
  else if sig = 'FLST' then begin
    ents := ElementByName(e, 'FormIDs');
    for i := 0 to Pred(ElementCount(ents)) do begin
      ent := LinksTo(ElementByIndex(ents, i));
      GetRecordVoiceTypes2(ent, lstVoice);
    end;
  end
  // Faction/class record
  else if (sig = 'FACT') or (sig = 'CLAS') then begin
    for i := 0 to Pred(ReferencedByCount(e)) do begin
      ent := ReferencedByIndex(e, i);
      if (Signature(ent) = 'NPC_') or (Signature(ent) = 'CREA') then
        GetRecordVoiceTypes2(ent, lstVoice);
    end;
  end;
end;

//============================================================================
// get voice types from record or reference of record
procedure GetRecordVoiceTypes(e: IInterface; lstVoice: TStringList);
begin
  // clear recursion list
  lstRecursion.Clear;
  GetRecordVoiceTypes2(e, lstVoice);
end;

//============================================================================
// what a condition asks of the speaker: 1 = that its function is true, -1 = that it is not, 0 = nothing
function ConditionAsks(Condition: IInterface): integer;
var
  kind: integer;
  value: double;
  bTrue, bFalse: Boolean;
begin
  Result := 0;
  kind := GetElementNativeValues(Condition, 'Type');
  // it is asked of the target or of somebody else, or compared with a global variable
  if (kind and $06 <> 0) or (GetElementNativeValues(Condition, 'Run On') <> 0) then
    Exit;
  value := GetElementNativeValues(Condition, 'Comparison Value - Float');
  // a whole number can come back a little off
  if Abs(value - Round(value)) < 0.0001 then
    value := Round(value);
  case kind shr 5 of
    0: begin bTrue := value = 1; bFalse := value = 0; end;
    1: begin bTrue := value <> 1; bFalse := value <> 0; end;
    2: begin bTrue := 1 > value; bFalse := 0 > value; end;
    3: begin bTrue := 1 >= value; bFalse := 0 >= value; end;
    4: begin bTrue := 1 < value; bFalse := 0 < value; end;
    5: begin bTrue := 1 <= value; bFalse := 0 <= value; end;
  end;
  if bTrue and not bFalse then Result := 1;
  if bFalse and not bTrue then Result := -1;
end;

//============================================================================
// get the voice types a condition names
procedure GetConditionVoiceTypes(Condition: IInterface; lstVoice: TStringList);
var
  ConditionFunction: string;
begin
  ConditionFunction := GetElementEditValues(Condition, 'Function');
  // NPC
  if ConditionFunction = 'GetIsID' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'Base Object')), lstVoice)
  // Voice type of FLST list of voice types
  else if ConditionFunction = 'GetIsVoiceType' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'Voice Type')), lstVoice)
  // voices of all members of a faction
  else if ConditionFunction = 'GetInFaction' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'Faction')), lstVoice)
  // voices of all NPCs of a class
  else if ConditionFunction = 'GetIsClass' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'Class')), lstVoice);
end;

//============================================================================
// get voice types from conditions: those joined by OR allow the voices of each of them, and all such groups have to allow a voice;
// a voice type that a condition of its own rules out goes into lstNot
procedure GetConditionsVoiceTypes(Conditions: IInterface; lstVoice, lstNot: TStringList);
var
  Condition: IInterface;
  lstCondition, lstGroup: TStringList;
  i, j, asks: integer;
  bLimited, bAnyVoice, bAfterOR: Boolean;
begin
  AddDebug('GetConditionsVoiceTypes ' + FullPath(Conditions));

  lstCondition := TStringList.Create; lstCondition.Duplicates := dupIgnore; lstCondition.Sorted := True;
  lstGroup := TStringList.Create; lstGroup.Duplicates := dupIgnore; lstGroup.Sorted := True;
  bLimited := False;
  bAnyVoice := False;
  bAfterOR := False;

  for i := 0 to Pred(ElementCount(Conditions)) do begin
    Condition := ElementByIndex(Conditions, i);
    lstCondition.Clear;
    asks := ConditionAsks(Condition);
    if asks = 1 then
      GetConditionVoiceTypes(Condition, lstCondition);
    if lstCondition.Count = 0 then
      bAnyVoice := True
    else
      lstGroup.AddStrings(lstCondition);

    // the next condition is joined by OR
    if (GetElementNativeValues(Condition, 'Type') and 1 <> 0) and (i < Pred(ElementCount(Conditions))) then begin
      bAfterOR := True;
      Continue;
    end;

    if (asks = -1) and not bAfterOR and (GetElementEditValues(Condition, 'Function') = 'GetIsVoiceType') then
      GetConditionVoiceTypes(Condition, lstNot);

    if not bAnyVoice then begin
      if not bLimited then
        lstVoice.AddStrings(lstGroup)
      else
        for j := Pred(lstVoice.Count) downto 0 do
          if lstGroup.IndexOf(lstVoice[j]) = -1 then
            lstVoice.Delete(j);
      bLimited := True;
    end;
    lstGroup.Clear;
    bAnyVoice := False;
    bAfterOR := False;
  end;

  lstGroup.Free;
  lstCondition.Free;
end;

//============================================================================
// get a list of voice types for INFO record
procedure InfoVoiceTypes(Info: IInterface; lstVoice: TStringList);
var
  Elem, Quest: IInterface;
  lstQuest, lstNot: TStringList;
  i: integer;
  s: string;
begin
  InfoNPCID := '';
  InfoSPEAKER := '';
  lstVoice.Clear;
  
  // check Speaker
  Elem := ElementByName(Info, 'ANAM - Speaker');
  if Assigned(Elem) then begin
    Elem := LinksTo(Elem);
    GetRecordVoiceTypes(Elem, lstVoice);
    InfoSPEAKER := Name(Elem);
    Exit;
  end

  // check Conditions
  else begin
    lstNot := TStringList.Create; lstNot.Duplicates := dupIgnore; lstNot.Sorted := True;
    if ElementExists(Info, 'Conditions') then
      GetConditionsVoiceTypes(ElementByName(Info, 'Conditions'), lstVoice, lstNot);

    // the conditions of the quest hold for each of its lines
    Quest := WinningOverride(LinksTo(ElementBySignature(Info, 'QSTI')));
    if ElementExists(Quest, 'Conditions') then begin
      lstQuest := TStringList.Create; lstQuest.Duplicates := dupIgnore; lstQuest.Sorted := True;
      s := InfoNPCID;
      GetConditionsVoiceTypes(ElementByName(Quest, 'Conditions'), lstQuest, lstNot);
      // the one the line itself names stands in the table
      if lstVoice.Count <> 0 then
        InfoNPCID := s;
      if lstVoice.Count = 0 then
        lstVoice.AddStrings(lstQuest)
      else if lstQuest.Count <> 0 then
        for i := Pred(lstVoice.Count) downto 0 do
          if lstQuest.IndexOf(lstVoice[i]) = -1 then
            lstVoice.Delete(i);
      lstQuest.Free;
    end;

    // neither do the voices speak it that a condition of either rules out
    for i := Pred(lstVoice.Count) downto 0 do
      if lstNot.IndexOf(lstVoice[i]) <> -1 then
        lstVoice.Delete(i);
    lstNot.Free;
  end;
  
  // if still can't determine voices, then use all of them?
  {if lstVoice.Count = 0 then begin
    AddMessage('Warning: No voice types found for ' + Name(Info));
  end;}
end;

//============================================================================
// a text as one cell of the table
function OneLine(aText: string): string;
begin
  Result := StringReplace(aText, #13#10, ' ', [rfReplaceAll]);
  Result := StringReplace(Result, #13, ' ', [rfReplaceAll]);
  Result := StringReplace(Result, #10, ' ', [rfReplaceAll]);
  Result := StringReplace(Result, #9, ' ', [rfReplaceAll]);
end;

//============================================================================
procedure ExportQuest(Quest: IInterface);
var
  i, j, r, v: integer;
  lstInfo, lstVoice: TStringList;
  Dialogue, Info: IInterface;
  Responses, Response: IInterface;
  ResponseNumber: integer;
  Voice, VoiceFileName, VoiceFilePath: string;
begin
  lstInfo := TStringList.Create; lstInfo.Duplicates := dupIgnore; lstInfo.Sorted := True;
  lstVoice := TStringList.Create; lstVoice.Duplicates := dupIgnore; lstVoice.Sorted := True;

  // scan for all INFO references of quest
  for i := 0 to Pred(ReferencedByCount(Quest)) do begin
    Info := WinningOverride(ReferencedByIndex(Quest, i));
    if Signature(Info) <> 'INFO' then
      Continue;
    if GetLoadOrderFormID(LinksTo(ElementBySignature(Info, 'QSTI'))) <> GetLoadOrderFormID(Quest) then
      Continue;
    
    lstInfo.AddObject(IntToHex(GetLoadOrderFormID(Info), 8), Info);
  end;
  
  AddDebug('Infos found: ' + IntToStr(lstInfo.Count));

  // TODO: sort the list of quest topics
  
  // processing quest INFOs
  for i := 0 to Pred(lstInfo.Count) do begin
    Info := ObjectToElement(lstInfo.Objects[i]);
    //if FormID(Info) <> $000E88FA then Continue;
    
    if GetIsDeleted(Info) then
      Continue;

    AddDebug(Name(Info));

    Responses := ElementByName(Info, 'Responses');
    if not Assigned(Responses) then
      Continue;

    Dialogue := WinningOverride(LinksTo(ElementByIndex(Info, 0)));
    if GetIsDeleted(Dialogue) then
      Continue;

    // list of voice types for INFO
    InfoVoiceTypes(Info, lstVoice);
    AddDebug('Voices: ' + Trim(lstVoice.CommaText));
    
    for r := 0 to Pred(ElementCount(Responses)) do begin
      Response := ElementByIndex(Responses, r);
      ResponseNumber := GetElementNativeValues(Response, 'TRDT\Response number');
      
      for v := -1 to Pred(lstVoice.Count) do begin
        // -1 index is when no voices were detected
        if (v = -1) and (lstVoice.Count <> 0) then
          Continue;

        // use * instead of voice when no voices were determined
        if (v = -1) and (lstVoice.Count = 0) then
          Voice := '*'
        else
          Voice := lstVoice[v];

        VoiceFileName := InfoFileName(EditorID(Quest), EditorID(Dialogue), FormID(Info), ResponseNumber);
        VoiceFilePath := Format('Data\Sound\Voice\%s\%s\', [GetFileName(MasterOrSelf(Info)), Voice]);
        
        slExport.Add(Format('%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s', [
          GetFileName(Quest),
          Name(Quest),
          InfoNPCID,
          InfoSPEAKER,
          Voice,
          GetElementEditValues(Dialogue, 'DATA\Type'),
          Trim(EditorID(Info) + ' [INFO:' + IntToHex(FormID(Info), 8) + ']'),
          IntToStr(ResponseNumber),
          VoiceFilePath + VoiceFileName + '.ogg',
          OneLine(GetElementEditValues(Dialogue, 'FULL')),
          OneLine(GetElementEditValues(INFO, 'RNAM - Prompt')),
          OneLine(GetElementEditValues(Response, 'NAM1 - Response Text')),
          GetElementEditValues(Response, 'TRDT\Emotion Type') + ' ' + GetElementEditValues(Response, 'TRDT\Emotion Value'),
          OneLine(GetElementEditValues(Response, 'NAM2 - Script Notes'))
        ]));
        //AddMessage(slExport[Pred(slExport.Count)]);
      end
    end;
  end;
  
  lstInfo.Free;
  lstVoice.Free;

  ExportFileName := 'dialogueExport' + EditorID(Quest) + '.csv';
end;

//============================================================================
function Process(e: IInterface): integer;
var
  s: string;
  sl: TStringList;
begin
  if Signature(e) <> 'QUST' then
    Exit;

  AddMessage('=== EXPORTING: ' + Name(e));

  e := MasterOrSelf(e);
  
  if ContainerStates(GetFile(e)) and (1 shl csRefsBuild) = 0 then begin
    AddMessage('Skipping quest, references are not built for file ' + GetFileName(e));
    AddMessage('Use Right click \ Other \ Build Reference Info menu and try again.');
    Exit;
  end;

  ExportQuest(e);
end;

//============================================================================
function Finalize: integer;
var
  dlgSave: TSaveDialog;
begin
  if slExport.Count <> 0 then begin
    dlgSave := TSaveDialog.Create(nil);
    try
      dlgSave.Options := dlgSave.Options + [ofOverwritePrompt];
      dlgSave.Filter := 'Excel (*.csv)|*.csv';
      dlgSave.InitialDir := ScriptsPath;
      dlgSave.FileName := ExportFileName;
      if dlgSave.Execute then begin
        ExportFileName := dlgSave.FileName;
        AddMessage('Saving ' + ExportFileName);
        slExport.Insert(0, 'PLUGIN'#9'QUEST'#9'NPCID'#9'SPEAKER'#9'VOICE TYPE'#9'TYPE'#9'TOPIC'#9'RESPONSE INDEX'#9'FILENAME'#9'TOPIC TEXT'#9'PROMPT'#9'RESPONSE TEXT'#9'EMOTION'#9'SCRIPT NOTES');
        slExport.SaveToFile(ExportFileName);
      end;
    finally
      dlgSave.Free;
    end;
  end;
  slExport.Free;
  lstRecursion.Free;
end;

end.
