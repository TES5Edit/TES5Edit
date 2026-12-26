{
  Export selected quest dialogues for Skyrim and Skyrim SE
  Apply to quest record(s)
}
unit ExportDialogue;

const
  fDebug = False;

var
  slExport: TStringList;
  lstRecursion: TList;
  slAliases: TStringList;
  ExportFileName, InfoNPCID, InfoSPEAKER, InfoRACEID, InfoCONDITION: string;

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
  // check against a list of processed FormIDs
  if lstRecursion.IndexOf(GetLoadOrderFormID(e)) <> -1 then Exit
    else lstRecursion.Add(GetLoadOrderFormID(e));
  
  e := WinningOverride(e);
  AddDebug('GetRecordVoiceType '+Name(e));

  sig := Signature(e);
  if (sig = 'REFR') or (sig = 'ACHR') then begin
    e := WinningOverride(BaseRecord(e));
    sig := Signature(e);
  end;
    
  // Voice type record
  if sig = 'VTYP' then begin
    lstVoice.AddObject(EditorID(e), e);
  end
  // NPC record
  else if sig = 'NPC_' then begin
    // if has voice then get it
    if ElementExists(e, 'VTCK - Voice') then begin
      InfoNPCID := Name(e);
      InfoRACEID := GetElementEditValues(e, 'RNAM - Race');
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
  else if sig = 'LVLN' then begin
    ents := ElementByName(e, 'Leveled List Entries');
    for i := 0 to Pred(ElementCount(ents)) do begin
      ent := ElementByIndex(ents, i);
      ent := LinksTo(ElementByPath(ent, 'LVLO\NPC'));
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
      if Signature(ent) = 'NPC_' then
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
// take the voices out that a condition rules out
procedure RemoveVoices(lstVoice, lstNot: TStringList);
var
  i: integer;
begin
  for i := Pred(lstVoice.Count) downto 0 do
    if lstNot.IndexOf(lstVoice[i]) <> -1 then
      lstVoice.Delete(i);
end;

//============================================================================
// get voice types from quest alias
procedure GetAliasVoiceTypes(Quest: IInterface; aAlias: integer; lstVoice: TStringList);
var
  Aliases, Alias: IInterface;
  i, j: integer;
  lstLimit, lstNot: TStringList;
  sAlias: string;
begin
  // the conditions of an alias can name an alias, also itself
  sAlias := IntToHex(GetLoadOrderFormID(Quest), 8) + ':' + IntToStr(aAlias);
  if not Assigned(slAliases) then
    slAliases := TStringList.Create;
  if slAliases.IndexOf(sAlias) <> -1 then
    Exit;
  slAliases.Add(sAlias);

  Quest := WinningOverride(Quest);
  AddDebug('GetAliasVoiceTypes ' + Name(Quest) + ' -- ' + IntToStr(aAlias));
  
  Aliases := ElementByName(Quest, 'Aliases');
  for i := 0 to Pred(ElementCount(Aliases)) do begin
    Alias := ElementByIndex(Aliases, i);
    if GetNativeValue(ElementByIndex(Alias, 0)) <> aAlias then
      Continue;

    if ElementExists(Alias, 'Specific Reference') then
      GetRecordVoiceTypes(LinksTo(ElementByPath(Alias, 'Specific Reference\ALFR')), lstVoice)
    else if ElementExists(Alias, 'Unique Actor') then
      GetRecordVoiceTypes(LinksTo(ElementByPath(Alias, 'Unique Actor\ALUA')), lstVoice)
    else if ElementExists(Alias, 'External Alias Reference') then
      GetAliasVoiceTypes(
        LinksTo(ElementByPath(Alias, 'External Alias Reference\ALEQ - Quest')),
        GetElementNativeValues(Alias, 'External Alias Reference\ALEA - Alias'),
        lstVoice
      )
    else if ElementExists(Alias, 'Match Conditions\Conditions') then begin
      lstNot := TStringList.Create; lstNot.Duplicates := dupIgnore; lstNot.Sorted := True;
      GetConditionsVoiceTypes(ElementByPath(Alias, 'Match Conditions\Conditions'), lstVoice, lstNot);
      RemoveVoices(lstVoice, lstNot);
      lstNot.Free;
    end;
    
    // from CK Wiki "... list of voice types which the editor uses to limit any dialogue assigned to this alias"
    // so remove everything that is not in list
    if GetElementNativeValues(Alias, 'VTCK - Voice Types') <> 0 then begin
      // if we already have voices, then use it as a limit
      if lstVoice.Count <> 0 then begin
        lstLimit := TStringList.Create;
        GetRecordVoiceTypes(LinksTo(ElementByName(Alias, 'VTCK - Voice Types')), lstLimit);
        for j := Pred(lstVoice.Count) downto 0 do
          if lstLimit.IndexOf(lstVoice[j]) = -1 then
            lstVoice.Delete(j);
        lstLimit.Free;
      end
      // otherwise use it as voices list
      else
        GetRecordVoiceTypes(LinksTo(ElementByName(Alias, 'VTCK - Voice Types')), lstVoice);
    end;

    // stop processing other aliases
    Break;
  end;

  slAliases.Delete(slAliases.IndexOf(sAlias));
end;

//============================================================================
// what a condition asks of the speaker: 1 = that its function is true, -1 = that it is not, 0 = nothing
function ConditionAsks(Condition: IInterface): integer;
var
  kind, asked: integer;
  value: double;
  bTrue, bFalse: Boolean;
begin
  Result := 0;
  kind := GetElementNativeValues(Condition, 'CTDA\Type');
  // subject and target can be swapped
  asked := GetElementNativeValues(Condition, 'CTDA\Run On');
  if (kind and $10 <> 0) and (asked < 2) then
    asked := 1 - asked;
  // it is asked of somebody else, or compared with a global variable
  if (asked <> 0) or (kind and $04 <> 0) then
    Exit;
  value := GetElementNativeValues(Condition, 'CTDA\Comparison Value - Float');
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
procedure GetConditionVoiceTypes(Condition, Owner: IInterface; lstVoice: TStringList);
var
  Elem, Quest: IInterface;
  ConditionFunction: string;
begin
  ConditionFunction := GetElementEditValues(Condition, 'CTDA\Function');
  // NPC
  if ConditionFunction = 'GetIsID' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'CTDA\Base Object')), lstVoice)
  // Voice type of FLST list of voice types
  else if ConditionFunction = 'GetIsVoiceType' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'CTDA\Voice Type')), lstVoice)
  // Quest alias
  else if ConditionFunction = 'GetIsAliasRef' then begin
    if Signature(Owner) = 'INFO' then begin
      Elem := LinksTo(ElementByName(Owner, 'Topic'));
      Quest := LinksTo(ElementByName(Elem, 'QNAM - Quest'));
    end
    else if Signature(Owner) = 'QUST' then
      Quest := Owner;
    GetAliasVoiceTypes(Quest, GetElementNativeValues(Condition, 'CTDA\Alias'), lstVoice);
  end
  else if ConditionFunction = 'GetInFaction' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'CTDA\Faction')), lstVoice)
  else if ConditionFunction = 'GetIsClass' then
    GetRecordVoiceTypes(LinksTo(ElementByPath(Condition, 'CTDA\Class')), lstVoice);
  if lstVoice.Count <> 0 then
    InfoCONDITION := ConditionFunction;
end;

//============================================================================
// get voice types from conditions: those joined by OR allow the voices of each of them, and all such groups have to allow a voice;
// a voice type that a condition of its own rules out goes into lstNot
procedure GetConditionsVoiceTypes(Conditions: IInterface; lstVoice, lstNot: TStringList);
var
  Condition: IInterface;
  lstCondition, lstGroup: TStringList;
  i, j, asks: integer;
  bLimited, bAnyVoice: Boolean;
begin
  AddDebug('GetConditionsVoiceTypes ' + FullPath(Conditions));

  lstCondition := TStringList.Create; lstCondition.Duplicates := dupIgnore; lstCondition.Sorted := True;
  lstGroup := TStringList.Create; lstGroup.Duplicates := dupIgnore; lstGroup.Sorted := True;
  bLimited := False;
  bAnyVoice := False;

  for i := 0 to Pred(ElementCount(Conditions)) do begin
    Condition := ElementByIndex(Conditions, i);
    lstCondition.Clear;
    asks := ConditionAsks(Condition);
    if asks = 1 then
      GetConditionVoiceTypes(Condition, ContainingMainRecord(Conditions), lstCondition);
    if lstCondition.Count = 0 then
      bAnyVoice := True
    else
      lstGroup.AddStrings(lstCondition);

    // the next condition is joined by OR
    if (GetElementNativeValues(Condition, 'CTDA\Type') and 1 <> 0) and (i < Pred(ElementCount(Conditions))) then
      Continue;

    if (asks = -1) and (lstGroup.Count = 0) and (GetElementEditValues(Condition, 'CTDA\Function') = 'GetIsVoiceType') then begin
      if i = 0 then
        GetConditionVoiceTypes(Condition, nil, lstNot)
      else if GetElementNativeValues(ElementByIndex(Conditions, Pred(i)), 'CTDA\Type') and 1 = 0 then
        GetConditionVoiceTypes(Condition, nil, lstNot);
    end;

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
  end;

  lstGroup.Free;
  lstCondition.Free;
end;

//============================================================================
// get a list of voice types for INFO record
procedure InfoVoiceTypes(Info: IInterface; lstVoice: TStringList; QuestConditions: IInterface);
var
  Elem, Dialogue: IInterface;
  Conditions: IInterface;
  Scene, Actions, Action: IInterface;
  i, j, Alias: integer;
  bAliasFound: Boolean;
  lstVoiceQuestConditions, lstNot: TStringList;
begin
  if not Assigned(lstVoice) then
    Exit; 
    
  lstVoice.Clear;
  InfoNPCID := '';
  InfoSPEAKER := '';
  InfoRACEID := '';
  InfoCONDITION := '';
  
  // check Speaker
  Elem := ElementByName(Info, 'ANAM - Speaker');
  if Assigned(Elem) then begin
    Elem := LinksTo(Elem);
    GetRecordVoiceTypes(Elem, lstVoice);
    InfoSPEAKER := Name(Elem);
    Exit;
  end;
  
  // check Conditions
  lstVoiceQuestConditions := TStringList.Create; 
  lstVoiceQuestConditions.Duplicates := dupIgnore; 
  lstVoiceQuestConditions.Sorted := True;
  lstNot := TStringList.Create; lstNot.Duplicates := dupIgnore; lstNot.Sorted := True;
  if QuestConditions <> nil then
    GetConditionsVoiceTypes(QuestConditions, lstVoiceQuestConditions, lstNot);
  if ElementExists(Info, 'Conditions') then
    GetConditionsVoiceTypes(ElementByName(Info, 'Conditions'), lstVoice, lstNot);
  if (lstVoice.Count = 0) and (lstVoiceQuestConditions.Count <> 0) then
    // Info has no conditions, but quest does, defer to those.
    lstVoice.AddStrings(lstVoiceQuestConditions);
  if (lstVoice.Count <> 0) and (lstVoiceQuestConditions.Count <> 0) then
    // Take the intersection of voices from the Info and Quest Conditions.
    begin
      for i := Pred(lstVoice.Count) downto 0 do
        if lstVoiceQuestConditions.IndexOf(lstVoice[i]) = -1 then
          lstVoice.Delete(i);
      if lstVoice.Count = 0 then
        AddMessage('Warning: Info conditions conflict with quest conditions: ' + Name(Info));   
    end;  
  
  lstVoiceQuestConditions.Free;
  RemoveVoices(lstVoice, lstNot);

  // check Scene aliases if above has no result
  if lstVoice.Count <> 0 then begin
    lstNot.Free;
    Exit;
  end;

  bAliasFound := False;
  Dialogue := LinksTo(ElementByName(Info, 'Topic'));

  if GetElementEditValues(Dialogue, 'DATA\Category') = 'Scene' then begin
    for i := Pred(ReferencedByCount(Dialogue)) downto 0 do begin
      Scene := WinningOverride(ReferencedByIndex(Dialogue, i));
      if Signature(Scene) <> 'SCEN' then Continue;
      
      AddDebug('Searching for alias and dialog in scene ' + Name(Scene));
      Actions := ElementByName(Scene, 'Actions');
      for j := 0 to Pred(ElementCount(Actions)) do begin
        Action := ElementByIndex(Actions, j);
        if (GetElementEditValues(Action, 'ANAM - Type') = 'Dialogue') and
           (GetLoadOrderFormID(LinksTo(ElementByPath(Action, 'Dialogue\DATA'))) = GetLoadOrderFormID(Dialogue))
        then begin
          Alias := GetElementNativeValues(Action, 'ALID - Actor ID');
          GetAliasVoiceTypes(LinksTo(ElementByName(Scene, 'PNAM - Parent Quest')), Alias, lstVoice);
          bAliasFound := lstVoice.Count <> 0;
          if bAliasFound then
            Break;
        end;
      end;
      if bAliasFound then
        Break;
    end;
  end;

  RemoveVoices(lstVoice, lstNot);
  lstNot.Free;

  // if still can't determine voices, then use all of them
  if lstVoice.Count = 0 then begin
    AddMessage('Warning: No voice types found for ' + Name(Info));
    //GetRecordVoiceTypes(RecordByFormID(FileByIndex(0), $0003B4A5, False), lstVoice); // DefaultNPCVoiceTypes [FLST:0003B4A5]
  end;
  
end;

//============================================================================
// adds child INFOs of DIAL record to list
procedure AddInfosFromDial(Dialogue: IInterface; lst: TStringList);
var
  i: integer;
  InfoGroup, Info: IInterface;
begin
  InfoGroup := ChildGroup(Dialogue);
  for i := 0 to Pred(ElementCount(InfoGroup)) do begin
    Info := ElementByIndex(InfoGroup, i);
    lst.AddObject(IntToHex(GetLoadOrderFormID(Info), 8), Info);
  end;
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
  lstDial, lstInfo, lstVoice: TStringList;
  Dialogue, DialogueOvr: IInterface;
  InfoGroup, Info: IInterface;
  Responses, Response: IInterface;
  ResponseNumber: integer;
  VoiceFileName, VoiceFilePath: string;
  Conditions: IInterface;
begin
  lstDial := TStringList.Create;
  lstDial.Duplicates := dupIgnore;
  lstDial.Sorted := True;
  // Conditions on quest itself
  Conditions := ElementByPath(WinningOverride(Quest), 'Quest Dialogue Conditions\Conditions'); 

  // scan for all DIAL references of quest
  for i := 0 to Pred(ReferencedByCount(Quest)) do begin
    Dialogue := ReferencedByIndex(Quest, i);
    if Signature(Dialogue) <> 'DIAL' then
      Continue;
    lstDial.AddObject(IntToHex(GetLoadOrderFormID(Dialogue), 8), MasterOrSelf(Dialogue));
  end;
  
  AddDebug('DIAL Topics found: ' + IntToStr(lstDial.Count));

  // TODO: sort the list of quest topics
  
  lstInfo := TStringList.Create; lstInfo.Duplicates := dupIgnore; lstInfo.Sorted := True;
  lstVoice := TStringList.Create; lstVoice.Duplicates := dupIgnore; lstVoice.Sorted := True;

  // processing topics DIAL of quest
  for i := 0 to Pred(lstDial.Count) do begin
    Dialogue := ObjectToElement(lstDial.Objects[i]);
    if GetIsDeleted(WinningOverride(Dialogue)) then Continue;

    // building a list of all INFOs from all plugins that override quest topics
    // and from topic record masters afterwards
    lstInfo.Clear;
    for j := Pred(OverrideCount(Dialogue)) downto 0 do begin
      DialogueOvr := OverrideByIndex(Dialogue, j);
      AddInfosFromDial(DialogueOvr, lstInfo);
    end;
    AddInfosFromDial(Dialogue, lstInfo);
    Dialogue := WinningOverride(Dialogue);
    
    // processing INFOs of quest topic
    for j := 0 to Pred(lstInfo.Count) do begin
      Info := ObjectToElement(lstInfo.Objects[j]);
      //if FormID(Info) <> $000D9513 then Continue;

      if GetIsDeleted(Info) then
        Continue;

      AddDebug(Name(Info));

      Responses := ElementByName(Info, 'Responses');
      if not Assigned(Responses) then
        Continue;

      // list of voice types for INFO
      InfoVoiceTypes(Info, lstVoice, Conditions);
      AddDebug('Voices: ' + Trim(lstVoice.CommaText));
      
      for r := 0 to Pred(ElementCount(Responses)) do begin
        Response := ElementByIndex(Responses, r);
        ResponseNumber := GetElementNativeValues(Response, 'TRDT\Response number');
        if lstVoice.Count > 0 then
          for v := 0 to Pred(lstVoice.Count) do begin
            VoiceFileName := InfoFileName(EditorID(Quest), EditorID(Dialogue), FormID(Info), ResponseNumber);
            VoiceFilePath := Format('Data\Sound\Voice\%s\%s\', [GetFileName(MasterOrSelf(Info)), lstVoice[v]]);
            slExport.Add(Format('%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s', [
              GetFileName(Quest),
              Name(Quest),
              InfoNPCID,
              InfoSPEAKER,
              InfoRACEID,
              lstVoice[v],
              InfoCONDITION,
              EditorID(LinksTo(ElementByName(Dialogue, 'BNAM - Branch'))),
              GetElementEditValues(Dialogue, 'DATA\Category'),
              GetElementEditValues(Dialogue, 'SNAM'),
              GetElementEditValues(Dialogue, 'DATA\Subtype'),
              Trim(EditorID(Info) + ' [INFO:' + IntToHex(FormID(Info), 8) + ']'),
              IntToStr(ResponseNumber),
              VoiceFileName,
              VoiceFilePath + VoiceFileName + '.xwm',
              OneLine(GetElementEditValues(Dialogue, 'FULL')),
              OneLine(GetElementEditValues(INFO, 'RNAM - Prompt')),
              OneLine(GetElementEditValues(Response, 'NAM1 - Response Text')),
              GetElementEditValues(Response, 'TRDT\Emotion Type') + ' ' + GetElementEditValues(Response, 'TRDT\Emotion Value'),
              OneLine(GetElementEditValues(Response, 'NAM2 - Script Notes'))
            ]));
          end
        else begin
          VoiceFileName := '"no voice"';
          VoiceFilePath := '';
          slExport.Add(Format('%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s'#9'%s', [
            GetFileName(Quest),
            Name(Quest),
            InfoNPCID,
            InfoSPEAKER,
            InfoRACEID,
            VoiceFileName,
            InfoCONDITION,
            EditorID(LinksTo(ElementByName(Dialogue, 'BNAM - Branch'))),
            GetElementEditValues(Dialogue, 'DATA\Category'),
            GetElementEditValues(Dialogue, 'SNAM'),
            GetElementEditValues(Dialogue, 'DATA\Subtype'),
            Trim(EditorID(Info) + ' [INFO:' + IntToHex(FormID(Info), 8) + ']'),
            IntToStr(ResponseNumber),
            VoiceFileName,
            VoiceFilePath + VoiceFileName + '.xwm',
            OneLine(GetElementEditValues(Dialogue, 'FULL')),
            OneLine(GetElementEditValues(INFO, 'RNAM - Prompt')),
            OneLine(GetElementEditValues(Response, 'NAM1 - Response Text')),
            GetElementEditValues(Response, 'TRDT\Emotion Type') + ' ' + GetElementEditValues(Response, 'TRDT\Emotion Value'),
            OneLine(GetElementEditValues(Response, 'NAM2 - Script Notes'))
          ]));
        end;
      end;
    end;
    
  end;
  
  lstInfo.Free;
  lstDial.Free;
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
        slExport.Insert(0, 'PLUGIN'#9'QUEST'#9'NPCID'#9'SPEAKER'#9'RACEID'#9'VOICE TYPE'#9'CONDITION'#9'BRANCH'#9'CATEGORY'#9'TYPE'#9'SUBTYPE'#9'TOPIC'#9'RESPONSE INDEX'#9'FILENAME'#9'FULLPATH'#9'TOPIC TEXT'#9'PROMPT'#9'RESPONSE TEXT'#9'EMOTION'#9'SCRIPT NOTES');
        slExport.SaveToFile(ExportFileName);
      end;
    finally
      dlgSave.Free;
    end;
  end;
  slExport.Free;
  lstRecursion.Free;
  if Assigned(slAliases) then
    slAliases.Free;
end;

end.
