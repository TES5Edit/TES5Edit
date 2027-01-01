{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbDefinitionsTES3;

{$I wbDefines.inc}

interface

uses
  wbDefinitionsCommon,
  wbInterface;

type
  TwbGameDefTES3 = class(TwbGameDefCommon)
  protected
    function wbAIData: IwbRecordMemberDef;
    function wbBipedObjects: IwbRecordMemberDef;
    function wbEnchantment: IwbRecordMemberDef;
    function wbInventory: IwbRecordMemberDef;
    function wbPackages: IwbRecordMemberDef;
    function wbTravelServices: IwbRecordMemberDef;

    procedure Define; override; final;
  end;

  TwbSaveDefTES3 = class(TwbSaveDef)
  public
    class function IsRecordStream: Boolean; override;
    procedure Define; override;
  end;

implementation

uses
  System.SysUtils,
  System.Generics.Collections,

  wbDefinitionsSignatures,
  wbHelpers;

const
  wbKnownSubRecordSignaturesNoFNAM : TwbKnownSubRecordSignatures = (
    'NAME',
    '____',
    '____',
    '____',
    '____',
    'DELE'
  );

  wbKnownSubRecordSignaturesNone : TwbKnownSubRecordSignatures = (
    '____',
    '____',
    '____',
    '____',
    '____',
    '____'
  );

  wbKnownSubRecordSignaturesLAND : TwbKnownSubRecordSignatures = (
    '____',
    '____',
    '____',
    'INTV',
    '____',
    'DELE'
  );

  wbKnownSubRecordSignaturesREFR : TwbKnownSubRecordSignatures = (
    '____',
    '____',
    'NAME',
    '____',
    '____',
    'DELE'
  );

  wbKnownSubRecordSignaturesINFO : TwbKnownSubRecordSignatures = (
    'INAM',
    'NAME',
    '____',
    '____',
    '____',
    'DELE'
  );

  wbKnownSubRecordSignaturesINDX : TwbKnownSubRecordSignatures = (
    'INDX',
    'DESC',
    '____',
    '____',
    '____',
    'DELE'
  );

  wbKnownSubRecordSignaturesSCPT : TwbKnownSubRecordSignatures = (
    'SCHD',
    '____',
    '____',
    '____',
    '____',
    'DELE'
  );

  wbKnownSubRecordSignaturesSSCR : TwbKnownSubRecordSignatures = (
    'DATA',
    'NAME',
    '____',
    '____',
    '____',
    'DELE'
  );

  wbKeptWhenDeleted: array[0..7] of string = (
    'CELL NAME DATA',
    'LAND INTV DATA',
    'PGRD NAME DATA',
    'INFO INAM PNAM NNAM',
    'LTEX NAME INTV DATA',
    'SCPT SCHD',
    'SSCR DATA NAME',
    'REFR FRMR NAME CNDT'
  );

function wbNotRemovable(const aElement: IwbElement): Boolean;
begin
  Result := False;
end;

function wbCalcPGRCSize(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
  function ExtractCountFromLabel(const aElement: IwbElement; aCount: Integer): Integer;
  begin
    var i := Pos('#', aElement.Name);
    if i = 0 then
      Result := aCount
    else try
      Result := StrToInt(Trim(Copy(aElement.Name, i+1, Length(aElement.Name))))+1;
    except
      Result := aCount;
    end;
  end;
begin
  var Index := ExtractCountFromLabel(aElement, aElement.Container.ElementCount);
  var lPoints := (aElement.Container.Container as IwbMainRecord).RecordBySignature['PGRP'];
  if Assigned(lPoints) and (Pred(Index) < lPoints.ElementCount) then
    Exit((lPoints.Elements[Pred(Index)] as IwbContainer).Elements[2].NativeValue);
  // connections no point claims: one list takes what is left, so the array around it ends
  Result := 0;
  if NativeUInt(aEndPtr) > NativeUInt(aBasePtr) then
    Result := (NativeUInt(aEndPtr) - NativeUInt(aBasePtr) + 3) div SizeOf(Cardinal);
end;

procedure wbCELLAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if (Container.ElementNativeValues['DATA\Flags'] and 1) <> 0 then begin
      if not Assigned(MainRecord.ElementBySignature['WHGT']) and Assigned(MainRecord.ElementBySignature['INTV']) then begin
        var lHeight := Container.ElementNativeValues['INTV'];
        Container.RemoveElement('INTV');
        Container.ElementNativeValues['WHGT'] := lHeight;
      end;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbDeletedToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if aType = ctToSortKey then
    aValue := 'Deleted';
end;

function wbEffectAreaDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  case Integer(aElement.Container.ElementNativeValues['Range']) of
    1,2: Result := True;
  end;
  if aElement.ContainingMainRecord.Signature = ALCH then
    Result := True;
end;

function wbEffectAttributeDontShow(const aElement: IwbElement): Boolean;
begin
  Result := True;
  case Integer(aElement.Container.ElementNativeValues['Magic Effect']) of
    17,22,74,79,85: Result := False;
  end;
end;

function wbEffectDurationDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  case Integer(aElement.Container.ElementNativeValues['Magic Effect']) of
    12,13,57,60,61,62,63,69,70,71,72,73,133: Result := True;
  end;
end;

function wbEffectSkillDontShow(const aElement: IwbElement): Boolean;
begin
  Result := True;
  case Integer(aElement.Container.ElementNativeValues['Magic Effect']) of
    21,26,78,83,89: Result := False;
  end;
end;

procedure wbEffectRangeAfterLoad(const aElement: IwbElement);
var
  Container: IwbContainer;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Supports (aElement, IwbContainer, Container) then
      Exit;

    if Container.ElementEditValues['Range'] = '0' then
      Container.ElementNativeValues['Range'] := 1;

  finally
    wbEndInternalEdit;
  end;
end;

procedure wbEffectRangeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  aElement.Container.ElementByName['Range'].SetToDefault;
end;

function wbConditionFunctionDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container : IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  case Integer(Container.ElementNativeValues['Type']) of
    50,51,67: Result := 1;
    52: Result := 2;
    53: Result := 3;
    54: Result := 4;
    55: Result := 5;
    56: Result := 6;
    57: Result := 7;
    65: Result := 8;
    66: Result := 9;
  end;
end;

function wbEffectRangeDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container  : IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  case Integer(Container.ElementNativeValues['Magic Effect']) of
    12,13,44,49,50,51,52,53,54,55,56,58,85,86,87,88,89,101,118,119,126: Result :=1;
  end;
end;

function wbEffectRangeDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  case Integer(aElement.Container.ElementNativeValues['Magic Effect']) of
    59,60,61,62,63,64,65,66,102,103,104,105,106,107,108,109,110,111,112,113,
    114,115,116,120,121,122,123,124,125,127,128,129,130,131,132,133,134,135,
    137,138,139,140,141,142: Result := True;
  end;
  if aElement.ContainingMainRecord.Signature = ALCH then
    Result := True;
end;

function wbEffectMagnitudeDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  case Integer(aElement.Container.ElementNativeValues['Magic Effect']) of
    0,2,39,45,46,58,60,61,62,63,69,70,71,72,73,102,103,104,105,106,107,108,
    109,110,111,112,113,114,115,116,120,121,122,123,124,125,126,127,128,129,
    130,131,132,133,134,136,137,138,139,140,141,142: Result := True;
  end;
end;

procedure wbFactionReactionToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container: IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var Faction := Container.Elements[0];
  var Reaction := Container.Elements[1].NativeValue;
  aValue := IntToStr(Reaction) + ' ' + Faction.Value;
  if Reaction >= 0 then
    aValue := '+' + aValue;
end;

function wbFRMRToString(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if aType in [ctToStr, ctToSummary, ctToSortKey, ctToEditValue] then begin
    Result := IntToHex(aInt, 8);
    if aType = ctToEditValue then
      Result := '$' + Result;
  end;
end;

procedure wbGlobalAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if Assigned(MainRecord.ElementBySignature['FLTV']) and Assigned(MainRecord.ElementBySignature['FNAM']) then
      if MainRecord.ElementBySignature['FNAM'].Value = 'Short' then //Only occurs on shorts.
        if (MainRecord.ElementBySignature['FLTV'].NativeValue = Single(-92233720368547758.1)) or
           (MainRecord.ElementBySignature['FLTV'].NativeValue = 0.04) or
           (MainRecord.ElementBySignature['FLTV'].Value = 'NaN') then
          Container.ElementNativeValues['FLTV'] := 0; //All errors are zero in the CS.
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbInfoNewRecord(const aMainRecord: IwbMainRecord);
begin
  var lTopic := (aMainRecord.Container as IwbGroupRecord).ChildrenOf;
  var lFile := aMainRecord._File;
  var lNext := aMainRecord.ElementBySignature['NNAM'];
  if not Assigned(lNext) then
    lNext := aMainRecord.Add('NNAM', True);
  if Assigned(lNext) and (lNext.EditValue <> '') then
    lNext.EditValue := '';
  var lPrevious := aMainRecord.ElementBySignature['PNAM'];
  if not Assigned(lPrevious) then
    lPrevious := aMainRecord.Add('PNAM', True);
  if Assigned(lPrevious) and (lPrevious.EditValue <> '') then
    lPrevious.EditValue := '';
  var lOrder := TwbInfoOrder.Create;
  try
    var lMasters := lFile.AllMasters;
    for var i := High(lMasters) downto Low(lMasters) do
      lOrder.InsertTopic(lMasters[i], lMasters[i].ContainedRecordByLoadOrderFormID[lTopic.LoadOrderFormID, False], aMainRecord);
    lOrder.InsertTopic(lFile, lTopic, aMainRecord);
    var lLast := lOrder.LastLive;
    if (lLast <> '') and Assigned(lPrevious) then
      lPrevious.EditValue := lLast;
  finally
    lOrder.Free;
  end;
end;

procedure wbReferenceNewRecord(const aMainRecord: IwbMainRecord);
begin
  aMainRecord.ElementNativeValues['FRMR'] := aMainRecord._File.NextReferenceNumber;
end;

procedure wbLandNewRecord(const aMainRecord: IwbMainRecord);
var
  lGrid : TwbGridCell;
begin
  if not (aMainRecord.Container as IwbGroupRecord).ChildrenOf.GetGridCell(lGrid) then
    raise Exception.Create('LAND - Landscape can only be added to an exterior cell');
  var lIntv := aMainRecord.ElementBySignature['INTV'] as IwbContainerElementRef;
  lIntv.ElementNativeValues['X'] := lGrid.x;
  lIntv.ElementNativeValues['Y'] := lGrid.y;
end;

procedure wbPathgridNewRecord(const aMainRecord: IwbMainRecord);
var
  lGrid : TwbGridCell;
begin
  var lCell := (aMainRecord.Container as IwbGroupRecord).ChildrenOf;
  var lHasGrid := lCell.GetGridCell(lGrid);
  var lName := lCell.EditorID;
  if lHasGrid then begin
    var lData := aMainRecord.ElementBySignature['DATA'] as IwbContainerElementRef;
    lData.ElementNativeValues['Grid\X'] := lGrid.x;
    lData.ElementNativeValues['Grid\Y'] := lGrid.y;
    if lName = '' then begin
      var lRegion := lCell.ElementBySignature['RGNN'];
      if Assigned(lRegion) then
        lName := lRegion.EditValue;
    end;
  end;
  if lName <> '' then
    aMainRecord.EditorID := lName
  else if not (lHasGrid and ((lGrid.x <> 0) or (lGrid.y <> 0))) then
    raise Exception.Create('PGRD - Path Grid can not be added to a cell with no name: it is identified by its cell''s name');
end;

const
  wbCellGridFormIDBase     = $A0;
  wbLandGridFormIDBase     = $C0;
  wbPathgridGridFormIDBase = $E0;


procedure wbIngredientAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;

  procedure ClearValue(const aPath: string);
  begin
    if Container.ElementNativeValues[aPath] <> -1 then
      Container.ElementNativeValues[aPath] := -1;
  end;

begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    var i : integer;
    for i := 0 to 3 do begin
      case Container.ElementNativeValues['IRDT\Effects\Magic Effects\Magic Effect #' + IntToStr(i)] of
        17, 22, 74, 79, 85: ClearValue('IRDT\Effects\Skills\Skill #' + IntToStr(i));
        21, 26, 78, 83, 89: ClearValue('IRDT\Effects\Attributes\Attribute #' + IntToStr(i));
      else
        ClearValue('IRDT\Effects\Skills\Skill #' + IntToStr(i));
        ClearValue('IRDT\Effects\Attributes\Attribute #' + IntToStr(i));
      end;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbGameSettingStringGetCP(const aElement: IwbElement; var aConflictPriority: TwbConflictPriority);
begin
  if not Assigned(aElement) then
    Exit;
  var lContext := aElement.ContextObj;
  if not Assigned(lContext) or not lContext.Settings.TranslationMode then
    Exit;
  var lRecord := aElement.ContainingMainRecord;
  if not Assigned(lRecord) then
    Exit;
  var lName := lRecord.EditorID.ToLowerInvariant;
  if (lName.StartsWith('smagic') and lName.EndsWith('id')) or (lName = 'sdefaultcellname') or (lName = 'sstartcell') then
    aConflictPriority := cpIgnore;
end;

function wbNPCDataDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;
  if Assigned(aElement) then
    if aElement.DataSize = 12 then
      Result := 1;
end;

function wbSkillDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container : IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Container := Container.Container;
  if not Assigned(Container) then
    Exit;

  var INDX := Container.ElementBySignature['INDX'];
  if not Assigned(INDX) then
    Exit;

  var i := INDX.NativeValue;
  case i of
    1: Result := 1;
    2,3,17,21: Result := 2;
    4,5,6,7,22,23,26: Result := 3;
    8: Result := 4;
    9: Result := 5;
    10,11,12,13,14,15: Result := 6;
    16: Result := 7;
    18: Result := 8;
    19: Result := 9;
    20: Result := 10;
    24: Result := 11;
    25: Result := 12;
  end;
end;

function wbAttributeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0} 'Strength',
    {1} 'Intelligence',
    {2} 'Willpower',
    {3} 'Agility',
    {4} 'Speed',
    {5} 'Endurance',
    {6} 'Personality',
    {7} 'Luck'
    ], [
    -1, 'None'
    ]);
end;

function wbDialogTypeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0} 'Regular Topic',
    {1} 'Voice',
    {2} 'Greeting',
    {3} 'Persuasion',
    {4} 'Journal'
    ]);
end;

function wbMagicEffectEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0}   'Water Breathing',
    {1}   'Swift Swim',
    {2}   'Water Walking',
    {3}   'Shield',
    {4}   'Fire Shield',
    {5}   'Lightning Shield',
    {6}   'Frost Shield',
    {7}   'Burden',
    {8}   'Feather',
    {9}   'Jump',
    {10}  'Levitate',
    {11}  'Slow Fall',
    {12}  'Lock',
    {13}  'Open',
    {14}  'Fire Damage',
    {15}  'Shock Damage',
    {16}  'Frost Damage',
    {17}  'Drain Attribute',
    {18}  'Drain Health',
    {19}  'Drain Magicka',
    {20}  'Drain Fatigue',
    {21}  'Drain Skill',
    {22}  'Damage Attribute',
    {23}  'Damage Health',
    {24}  'Damage Magicka',
    {25}  'Damage Fatigue',
    {26}  'Damage Skill',
    {27}  'Poison',
    {28}  'Weakness To Fire',
    {29}  'Weakness To Frost',
    {30}  'Weakness To Shock',
    {31}  'Weakness To Magicka',
    {32}  'Weakness To Common Disease',
    {33}  'Weakness To Blight Disease',
    {34}  'Weakness To Corprus Disease',
    {35}  'Weakness To Poison',
    {36}  'Weakness To Normal Weapons',
    {37}  'Disintegrate Weapon',
    {38}  'Disintegrate Armor',
    {39}  'Invisibility',
    {40}  'Chameleon',
    {41}  'Light',
    {42}  'Sanctuary',
    {43}  'Night Eye',
    {44}  'Charm',
    {45}  'Paralyze',
    {46}  'Silence',
    {47}  'Blind',
    {48}  'Sound',
    {49}  'Calm Humanoid',
    {50}  'Calm Creature',
    {51}  'Frenzy Humanoid',
    {52}  'Frenzy Creature',
    {53}  'Demoralize Humanoid',
    {54}  'Demoralize Creature',
    {55}  'Rally Humanoid',
    {56}  'Rally Creature',
    {57}  'Dispel',
    {58}  'Soultrap',
    {59}  'Telekinesis',
    {60}  'Mark',
    {61}  'Recall',
    {62}  'Divine Intervention',
    {63}  'Almsivi Intervention',
    {64}  'Detect Animal',
    {65}  'Detect Enchantment',
    {66}  'Detect Key',
    {67}  'Spell Absorption',
    {68}  'Reflect',
    {69}  'Cure Common Disease',
    {70}  'Cure Blight Disease',
    {71}  'Cure Corprus Disease',
    {72}  'Cure Poison',
    {73}  'Cure Paralyzation',
    {74}  'Restore Attribute',
    {75}  'Restore Health',
    {76}  'Restore Magicka',
    {77}  'Restore Fatigue',
    {78}  'Restore Skill',
    {79}  'Fortify Attribute',
    {80}  'Fortify Health',
    {81}  'Fortify Magicka',
    {82}  'Fortify Fatigue',
    {83}  'Fortify Skill',
    {84}  'Fortify Maximum Magicka',
    {85}  'Absorb Attribute',
    {86}  'Absorb Health',
    {87}  'Absorb Magicka',
    {88}  'Absorb Fatigue',
    {89}  'Absorb Skill',
    {90}  'Resist Fire',
    {91}  'Resist Frost',
    {92}  'Resist Shock',
    {93}  'Resist Magicka',
    {94}  'Resist Common Disease',
    {95}  'Resist Blight Disease',
    {96}  'Resist Corprus Disease',
    {97}  'Resist Poison',
    {98}  'Resist Normal Weapons',
    {99}  'Resist Paralysis',
    {100} 'Remove Curse',
    {101} 'Turn Undead',
    {102} 'Summon Scamp',
    {103} 'Summon Clannfear',
    {104} 'Summon Daedroth',
    {105} 'Summon Dremora',
    {106} 'Summon Ancestral Ghost',
    {107} 'Summon Skeletal Minion',
    {108} 'Summon Bonewalker',
    {109} 'Summon Greater Bonewalker',
    {110} 'Summon Bonelord',
    {111} 'Summon Winged Twilight',
    {112} 'Summon Hunger',
    {113} 'Summon Golden Saint',
    {114} 'Summon Flame Atronach',
    {115} 'Summon Frost Atronach',
    {116} 'Summon Storm Atronach',
    {117} 'Fortify Attack',
    {118} 'Command Creature',
    {119} 'Command Humanoid',
    {120} 'Bound Dagger',
    {121} 'Bound Longsword',
    {122} 'Bound Mace',
    {123} 'Bound Battle Axe',
    {124} 'Bound Spear',
    {125} 'Bound Longbow',
    {126} 'EXTRA SPELL',
    {127} 'Bound Cuirass',
    {128} 'Bound Helm',
    {129} 'Bound Boots',
    {130} 'Bound Shield',
    {131} 'Bound Gloves',
    {132} 'Corpus',
    {133} 'Vampirism',
    {134} 'Summon Centurion Sphere',
    {135} 'Sun Damage',
    {136} 'Stunted Magicka',
    {137} 'Summon Fabricant',
    {138} 'sEffectSummonCreature01',
    {139} 'sEffectSummonCreature02',
    {140} 'sEffectSummonCreature03',
    {141} 'sEffectSummonCreature04',
    {142} 'sEffectSummonCreature05'
    ], [
    -1, 'None'
    ]);
end;

function wbSkillEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0}  'Block',
    {1}  'Armorer',
    {2}  'Medium Armor',
    {3}  'Heavy Armor',
    {4}  'Blunt Weapon',
    {5}  'Long Blade',
    {6}  'Axe',
    {7}  'Spear',
    {8}  'Athletics',
    {9}  'Enchant',
    {10} 'Destruction',
    {11} 'Alteration',
    {12} 'Illusion',
    {13} 'Conjuration',
    {14} 'Mysticism',
    {15} 'Restoration',
    {16} 'Alchemy',
    {17} 'Unarmored',
    {18} 'Security',
    {19} 'Sneak',
    {20} 'Acrobatics',
    {21} 'Light Armor',
    {22} 'Short Blade',
    {23} 'Marksman',
    {24} 'Mercantile',
    {25} 'Speechcraft',
    {26} 'Hand-To-Hand'
    ], [
    -1, 'None'
    ]);
end;

function wbSpecializationEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0} 'Combat',
    {1} 'Magic',
    {2} 'Stealth'
    ]);
end;


function wbLeveledFlags: IwbFlagsDef;
begin
  Result :=
    wbFlags([
    {0} 'Calculate from all levels <= player''s level',
    {1} 'Calculate for each item in count'
    ]);
end;


function TwbGameDefTES3.wbAIData: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(AIDT, 'AI Data', [
      wbInteger('Hello', itU16).SetDefaultNativeValue(30),
      wbInteger('Fight', itU8).SetDefaultNativeValue(30),
      wbInteger('Flee', itU8).SetDefaultNativeValue(30),
      wbInteger('Alarm', itU8),
      wbUnused(3),
      wbInteger('Service Flags', itU32, wbServiceFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).IncludeFlag(dfInNewRecord);
end;

function TwbGameDefTES3.wbBipedObjects: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Biped Objects',
      wbRStruct('Biped Object', [
        wbInteger(INDX, 'Body Part', itU8,
          wbEnum ([
          {0}  'Head',
          {1}  'Hair',
          {2}  'Neck',
          {3}  'Chest',
          {4}  'Groin',
          {5}  'Skirt',
          {6}  'Right Hand',
          {7}  'Left Hand',
          {8}  'Right Wrist',
          {9}  'Left Wrist',
          {10} 'Shield',
          {11} 'Right Forearm',
          {12} 'Left Forearm',
          {13} 'Right Upper Arm',
          {14} 'Left Upper Arm',
          {15} 'Right Foot',
          {16} 'Left Foot',
          {17} 'Right Ankle',
          {18} 'Left Ankle',
          {19} 'Right Knee',
          {20} 'Left Knee',
          {21} 'Right Upper Leg',
          {22} 'Left Upper Leg',
          {23} 'Right Pauldron',
          {24} 'Left Pauldron',
          {25} 'Weapon',
          {26} 'Tail'
          ])),
        wbNameReference(BNAM, 'Male', [BODY]),
        wbNameReference(CNAM, 'Female', [BODY])
      ]).SetSummaryKey([0,1,2])
        .SetSummaryMemberPrefixSuffix(0, 'Part: ', ',')
        .SetSummaryMemberPrefixSuffix(1, 'Male: ', ',')
        .SetSummaryMemberPrefixSuffix(2, 'Female: ', ',')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse));
end;

function wbDeleted: IwbRecordMemberDef;
begin
  Result := wbByteArray(DELE, 'Deleted', 0, cpNormal).SetToStr(wbDeletedToStr);
  Result.IncludeFlag(dfNoReport);
end;

function wbDescription: IwbRecordMemberDef;
begin
  Result := wbString(DESC, 'Description', 0, cpTranslate).IncludeFlagOnValue(dfNoZeroTerminator);
end;

function wbEditorID: IwbRecordMemberDef;
begin
  Result :=
    wbStringForward(NAME, 'Editor ID')
      .SetRequired
      .IncludeFlag(dfSummarySelfAsShortName);
end;

function wbEffects: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Effects',
      wbStructSK(ENAM, [0], 'Effect', [
        wbInteger('Magic Effect', itS16, wbMagicEffectEnum)
          .SetAfterSet(wbEffectRangeAfterSet)
          .SetDefaultNativeValue(-1),
        wbInteger('Skill', itS8, wbSkillEnum)
          .SetDefaultNativeValue(-1)
          .SetDontShow(wbEffectSkillDontShow),
        wbInteger('Attribute', itS8, wbAttributeEnum)
          .SetDefaultNativeValue(-1)
          .SetDontShow(wbEffectAttributeDontShow),
        wbUnion('Range', wbEffectRangeDecider, [
          wbInteger('Range', itU32,
            wbEnum([
            {0} 'Self',
            {1} 'Touch',
            {2} 'Target'
            ])),
          wbInteger('Range', itU32,
            wbEnum([], [
            1, 'Touch',
            2, 'Target'
            ])).SetDefaultNativeValue(1)
          ]).SetDontShow(wbEffectRangeDontShow),
        wbInteger('Area', itU32).SetDontShow(wbEffectAreaDontShow),
        wbInteger('Duration', itU32).SetDontShow(wbEffectDurationDontShow),
        wbInteger('Magnitude Minimum', itU32).SetDontShow(wbEffectMagnitudeDontShow),
        wbInteger('Magnitude Maximum', itU32).SetDontShow(wbEffectMagnitudeDontShow)
      ]).SetSummaryKeyOnValue([0,3,1,2])
        .SetSummaryPrefixSuffixOnValue(0, 'Effect: ', ',')
        .SetSummaryPrefixSuffixOnValue(3, 'Range: ', ',')
        .SetSummaryPrefixSuffixOnValue(1, 'Skill: ', ',')
        .SetSummaryPrefixSuffixOnValue(2, 'Attribute: ', '')
        .SetAfterLoad(wbEffectRangeAfterLoad)
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey));
end;

function TwbGameDefTES3.wbEnchantment: IwbRecordMemberDef;
begin
  Result := wbNameReference(ENAM, 'Enchantment', [ENCH]);
end;

function wbFullName: IwbRecordMemberDef;
begin
  Result := wbStringForward(FNAM, 'Name', 0, cpTranslate);
end;

function wbIcon: IwbRecordMemberDef;
begin
  Result := wbStringForward(ITEX, 'Icon Filename');
end;

function TwbGameDefTES3.wbInventory: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Inventory',
      wbStruct(NPCO, 'Item Entry', [
        wbInteger('Count', itU32),
        wbNameReference('Item', [ALCH, APPA, ARMO, BOOK, CLOT, INGR, LEVI, LIGH, LOCK, MISC, PROB, REPA, WEAP], [], 32, True)
      ]).SetSummaryKeyOnValue([1,0])
        .SetSummaryPrefixSuffixOnValue(0, 'x', '}')
        .SetSummaryPrefixSuffixOnValue(1, '{', '')
        .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse)).SetSummaryName('Items');
end;

function wbModel: IwbRecordMemberDef;
begin
  Result := wbStringForward(MODL, 'Model').SetDefaultEditValue('Add Art File');
end;

function TwbGameDefTES3.wbPackages: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Packages',
      wbRUnion('Packages', [
        wbStruct(AI_W, 'Wander', [
          wbInteger('Distance', itU16).SetDefaultNativeValue(512),
          wbInteger('Duration In Hours', itU16).SetDefaultNativeValue(5),
          wbInteger('Time of Day', itU8),
          wbStruct('Idle Chances', [
            wbInteger('Idle 2', itU8).SetDefaultNativeValue(60),
            wbInteger('Idle 3', itU8).SetDefaultNativeValue(20),
            wbInteger('Idle 4', itU8).SetDefaultNativeValue(10),
            wbInteger('Idle 5', itU8),
            wbInteger('Idle 6', itU8),
            wbInteger('Idle 7', itU8),
            wbInteger('Idle 8', itU8),
            wbInteger('Idle 9', itU8)
          ]),
          wbInteger('Reset', itU8, wbBoolEnum).SetDefaultNativeValue(1)
        ]).SetRequired,
        wbStruct(AI_T, 'Travel', [
          wbVec3('Position'),
          wbInteger('Reset', itU8, wbBoolEnum).SetDefaultNativeValue(1),
          wbUnused(3)
        ]),
        wbRStruct('Follow', [
          wbStruct(AI_F, 'Follow', [
            wbVec3('Position'),
            wbInteger('Duration In Hours', itU16),
            wbNameReference('Target', [CREA, NPC_], 32),
            wbInteger('Reset', itU16, wbBoolEnum).SetDefaultNativeValue(1)
          ]).SetRequired,
          wbNameReference(CNDT, 'Follow To Cell', [CELL], [], 0, False, nuPackageCell)
        ]),
        wbRStruct('Escort', [
          wbStruct(AI_E, 'Escort', [
            wbVec3('Position'),
            wbInteger('Duration In Hours', itU16),
            wbNameReference('Target', [CREA, NPC_], 32),
            wbInteger('Reset', itU16, wbBoolEnum).SetDefaultNativeValue(1)
          ]).SetRequired,
          wbNameReference(CNDT, 'Escort To Cell', [CELL], [], 0, False, nuPackageCell)
        ]),
        wbStruct(AI_A, 'Activate', [
          wbNameReference('Target', [ACTI, ALCH, APPA, ARMO, BODY, BOOK, CLOT, CONT, CREA, DOOR, INGR, LIGH, LEVC, LEVI, LOCK, MISC, NPC_, PROB, REPA, STAT, WEAP], 32),
          wbInteger('Reset', itU8, wbBoolEnum).SetDefaultNativeValue(1)
        ])
      ]));
end;

function wbScript: IwbRecordMemberDef;
begin
  Result := wbNameReference(SCRI, 'Script', [SCPT]);
end;

function wbSpells: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Spells',
      wbNameReference(NPCS, 'Spell', [SPEL], [], 32, True)
    );
end;

function TwbGameDefTES3.wbTravelServices: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Travel Services',
      wbRStruct('Travel Service', [
        wbVec3PosRot(DODT, 'Destination').SetRequired,
        wbNameReference(DNAM, 'Cell', [CELL], [], 0, False, nuTravelCell)
      ]));
end;


function wbReferenceBaseObject(const aNotFoundFallback: TwbNameNotFoundFallback): IwbSubRecordWithBaseStringDef;
begin
  Result := wbNameReference(NAME, 'Base Object', [ACTI, ALCH, APPA, ARMO, BODY, BOOK, CLOT, CONT, CREA, DOOR, INGR, LEVC, LEVI, LIGH, LOCK,
    MISC, NPC_, PROB, REPA, STAT, WEAP], [], 0, True, nuError, cpNormal, False, aNotFoundFallback);
end;

// Morrowind.esm stores the water height as INTV, a whole number, later versions of the kit as WHGT
function wbCellWaterHeight: IwbRecordMemberDef;
begin
  var lHeight := wbFloat('Water Height');
  Result :=
    wbRUnion('Water Height', [
      wbFloat(WHGT, 'Water Height').SetDontShow(wbCellExteriorDontShow),
      wbInteger(INTV, 'Water Height', itS32,
        function(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string
        begin
          var lValue: Single := aInt;
          var lEnd := PByte(@lValue) + SizeOf(lValue);
          case aType of
            ctToStr, ctToSummary: Result := lHeight.ToString(@lValue, lEnd, aElement);
            ctToSortKey: Result := lHeight.ToSortKey(@lValue, lEnd, aElement, False);
          else
            Result := '';
          end;
        end,
        function(const aString: string; const aElement: IwbElement): Int64
        begin
          var lValue := StrToFloat(aString.Trim);
          if (Frac(lValue) <> 0) or (lValue < Low(Integer)) or (lValue > High(Integer)) then
            raise Exception.Create('Water Height: this cell stores it in the old form (INTV), which holds whole numbers only. Remove it and add it again to enter ' + aString);
          Result := Trunc(lValue);
        end).SetDontShow(wbCellExteriorDontShow)
    ]).SetDontShow(wbCellExteriorDontShow);
end;

function wbCellDataDef(aCollapsed, aSave: Boolean): IwbRecordMemberDef;
var
  lFlags: IwbFlagsDef;
begin
  if aSave then
    lFlags := wbFlags(wbSparseFlags([
      0, 'Is Interior Cell',
      1, 'Has Water',
      2, 'Illegal To Sleep Here',
      3, 'Unknown 3',
      4, 'Unknown 4',
      5, 'Unknown 5',
      6, 'Has Map Color',
      7, 'Behave Like Exterior'
      ], False, 8))
  else
    lFlags := wbFlags(wbSparseFlags([
      0, 'Is Interior Cell',
      1, 'Has Water',
      2, 'Illegal To Sleep Here',
      6, 'Has Map Color',
      7, 'Behave Like Exterior'
      ], False, 8));
  Result :=
    wbStruct(DATA, 'Data', [
      wbInteger('Flags', itU32, lFlags).IncludeFlag(dfCollapsed, aCollapsed),
      wbStruct('Grid', [
        wbInteger('X', itS32),
        wbInteger('Y', itS32)
      ]).SetSummaryKey([0,1])
        .SetSummaryMemberPrefixSuffix(0, '(', ')')
        .SetSummaryMemberPrefixSuffix(1, '', ')')
        .SetSummaryDelimiter(', ')
        .SetDontShow(wbCellInteriorDontShow)
    ]).SetRequired;
end;

function wbSavedActorBase(const aValue: string; out aRetry: string): Boolean;
begin
  aRetry := '';
  if aValue = 'PlayerSaveGame' then
    aRetry := 'player'
  else if Length(aValue) > 8 then begin
    var lAllDigits := True;
    for var lChar in aValue do
      if not CharInSet(lChar, ['0'..'9']) then begin
        lAllDigits := False;
        Break;
      end;
    if not lAllDigits then begin
      var lIndexIsHex := True;
      for var lChar in Copy(aValue, Length(aValue) - 7, 8) do
        if not CharInSet(lChar, ['0'..'9', 'A'..'F']) then begin
          lIndexIsHex := False;
          Break;
        end;
      if lIndexIsHex then
        aRetry := Copy(aValue, 1, Length(aValue) - 8);
    end;
  end;
  Result := aRetry <> '';
end;

procedure TwbGameDefTES3.Define;
begin
  gdHeaderSignature := 'TES3';
  gdCellSizeFactor := 8192;

  gdRecordFlags := wbInteger('Record Flags', itU32, wbFlags(wbFlagsList([])));

  gdMainRecordHeader := wbStruct('Record Header', [
    wbString('Signature', 4, cpCritical),
    wbInteger('Data Size', itU32, nil, cpIgnore),
    wbByteArray('Version Control Info', 4, cpIgnore).SetToStr(wbVCI1ToStrBeforeFO4),
    RecordFlags
  ]);

  gdSizeOfMainRecordStruct := 16;

  gdKnownSubRecordSignatures[ksrEditorID] := 'NAME';
  gdKnownSubRecordSignatures[ksrFullName] := 'FNAM';
  gdKnownSubRecordSignatures[ksrBaseRecord] := '____';
  gdKnownSubRecordSignatures[ksrGridCell] := 'DATA';
  gdKnownSubRecordSignatures[ksrDeleted] := 'DELE';

  {>>> Records <<<}

  RegisterRecordDef(TES3, 'Main File Header', [
    wbStruct(HEDR, 'Header', [
      wbFloat('Version', cpNormal, False, 1, 2).IncludeFlag(dfInternalEditOnly, not DefineOptions.AllowEditHEDRVersion),
      wbInteger('Record Flags', itU32,
        wbFlags([
        {0} 'ESM'
        ])),
      wbStringForward('Author', 32),
      wbString('Description', 256),
      wbInteger('Number of Records', itU32)
    ]).SetRequired,
    wbRArray('Master Files',
      wbRStruct('Master File', [
        wbStringForward(MAST, 'Filename').SetRequired,
        wbInteger(DATA, 'Master Size', itU64, nil, cpIgnore, True)
    ])).IncludeFlag(dfInternalEditOnly, not DefineOptions.AllowMasterFilesEdit)
  ], cpNormal, True)
    .SetGetFormIDCallback(function(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean begin
       Result := True;
       aFormID := TwbFormID.Null;
     end);

  RegisterRecordDef(ACTI, 'Activator',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName.IncludeFlag(dfInNewRecord),
    wbScript //[SCPT]
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(ALCH, 'Alchemy',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel,
    wbStringForward(TEXT, 'Icon Filename'),
    wbScript, //[SCPT]
    wbFullName,
    wbStruct(ALDT, 'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2),
      wbInteger('Potion Value', itU32),
      wbInteger('Auto Calculate Value', itU32, wbBoolEnum).SetDefaultNativeValue(1)
    ]).SetRequired,
    wbEffects
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(APPA, 'Apparatus',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName.IncludeFlag(dfInNewRecord),
    wbScript, //[SCPT]
    wbStruct(AADT, 'Data', [
      wbInteger('Type', itU32,
        wbEnum([
        {0} 'Mortar & Pestle',
        {1} 'Alembic',
        {2} 'Calcinator',
        {3} 'Retort'
        ])).SetDefaultNativeValue(1),
      wbFloat('Quality', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1)
    ]).SetRequired,
    wbIcon
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(ARMO, 'Armor',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName.IncludeFlag(dfInNewRecord),
    wbScript, //[SCPT]
    wbStruct(AODT, 'Data', [
      wbInteger('Type', itU32,
        wbEnum([
        {0}  'Helmet',
        {1}  'Cuirass',
        {2}  'Left Pauldron',
        {3}  'Right Pauldron',
        {4}  'Greaves',
        {5}  'Boots',
        {6}  'Left Gauntlet',
        {7}  'Right Gauntlet',
        {8}  'Shield',
        {9}  'Left Bracer',
        {10} 'Right Bracer'
        ])).SetDefaultNativeValue(5),
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      wbInteger('Health', itU32).SetDefaultNativeValue(100),
      wbInteger('Enchanting Charge', itU32).SetDefaultNativeValue(100),
      wbInteger('Armor Rating', itU32).SetDefaultNativeValue(1)
    ]).SetRequired,
    wbIcon,
    wbBipedObjects,
    wbEnchantment //[ENCH]
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(BODY, 'Body Part', @wbKnownSubRecordSignaturesNoFNAM,
    wbFlags(wbFlagsList([
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbNameReference(FNAM, 'Skin Race', [RACE])
      .SetDefaultNativeValue('Argonian')
      .IncludeFlag(dfInNewRecord),
    wbStruct(BYDT, 'Data', [
      wbInteger('Body Part', itU8,
        wbEnum([
        {0}  'Head',
        {1}  'Hair',
        {2}  'Neck',
        {3}  'Chest',
        {4}  'Groin',
        {5}  'Hand',
        {6}  'Wrist',
        {7}  'Forearm',
        {8}  'Upperarm',
        {9}  'Foot',
        {10} 'Ankle',
        {11} 'Knee',
        {12} 'Upperleg',
        {13} 'Clavicle',
        {14} 'Tail'
        ])).SetDefaultNativeValue(10),
      wbInteger('Skin Type', itU8,
        wbEnum([
        {0} 'Normal',
        {1} 'Vampire'
        ])),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'Female',
        {1} 'Not Playable'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Part Type', itU8,
        wbEnum([
        {0} 'Skin',
        {1} 'Clothing',
        {2} 'Armor'
        ]))
    ]).SetRequired
  ]).SetUnordered
    .SetFormIDBase($20)
    .SetSummaryKey([2]);

  RegisterRecordDef(BOOK, 'Book',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(BKDT, 'Book Data', [
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      wbInteger('Is Scroll', itU32, wbBoolEnum),
      wbInteger('Teaches', itS32, wbSkillEnum).SetDefaultNativeValue(-1), //[SKIL]
      wbInteger('Enchantment Charge', itU32).SetDefaultNativeValue(100)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon,
    wbLStringKC(TEXT, 'Book Text', 0, cpTranslate).IncludeFlagOnValue(dfNoZeroTerminator),
    wbEnchantment //[ENCH]
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(BSGN, 'Birthsign', [
    wbDeleted,
    wbEditorID,
    wbFullName,
    wbStringForward(TNAM, 'Constellation Filename'),
    wbString(DESC, 'Description', 0, cpTranslate),
    wbSpells
  ]).SetUnordered
    .SetFormIDBase($10);

  RegisterRecordDef(CELL, 'Cell', [
    wbStringForward(NAME, 'Location').SetRequired,
    wbDeleted,
    wbCellDataDef(clpFlags in DefineOptions.Collapse, False),
    wbCellWaterHeight,
    wbNameReference(RGNN, 'Region', [REGN]),
    wbByteColors(NAM5, 'Region Map Color').SetDontShow(wbCellInteriorDontShow),
    wbStruct(AMBI, 'Ambience', [
      wbByteColors('Ambient Color'),
      wbByteColors('Sunlight Color'),
      wbByteColors('Fog Color'),
      wbFloat('Fog Density', cpNormal, False, 1, 2).SetDefaultNativeValue(1)
    ]).SetDontShow(wbCellExteriorDontShow)
  ]).SetFormIDBase($B0)
    .SetGridFormIDBase(wbCellGridFormIDBase)
    .SetGetGridCellCallback(function(const aSubRecord: IwbSubRecord; out aGridCell: TwbGridCell): Boolean begin
      with aGridCell, aSubRecord do begin
        Result := not (ElementNativeValues['Flags\Is Interior Cell'] = True);
        if Result then begin
          X := ElementNativeValues['Grid\X'];
          Y := ElementNativeValues['Grid\Y'];
        end;
      end;
    end)
    .SetGetFormIDCallback(function(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean begin
      var GridCell: TwbGridCell;
      Result := aMainRecord.GetGridCell(GridCell) and GridCell.ToGridKey(wbCellGridFormIDBase, aFormID);
    end)
    .SetIdentityCallback(function(aHasGrid: Boolean; const aGrid: TwbGridCell; aHasEditorID: Boolean; const aEditorID: string;
      out aIdentity: string): Boolean begin
      Result := True;
      if aHasGrid then
        aIdentity := '<Exterior>' + aGrid.SortKey
      else if aHasEditorID then
        aIdentity := aEditorID
      else
        Result := False;
    end)
    .SetAfterLoad(wbCELLAfterLoad);

  RegisterRecordDef(CLAS, 'Class', [
    wbEditorID,
    wbDeleted,
    wbFullName.IncludeFlag(dfInNewRecord),
    wbStruct(CLDT, 'Data', [
      wbArray('Primary Attributes',
        wbInteger('Attribute', itS32, wbAttributeEnum),
      2),
      wbInteger('Specialization', itU32, wbSpecializationEnum),
      wbArray('Major & Minor Skill Sets',
        wbStruct('Skill Set', [
          wbInteger('Minor Skill', itS32, wbSkillEnum), //[SKIL]
          wbInteger('Major Skill', itS32, wbSkillEnum) //[SKIL]
        ]),
      5),
      wbInteger('Playable', itU32, wbBoolEnum),
      wbInteger('Service Flags', itU32, wbServiceFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetRequired,
    wbDescription
  ]).SetUnordered
    .SetFormIDBase($18);

  RegisterRecordDef(CLOT, 'Clothing',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(CTDT, 'Data', [
      wbInteger('Type', itU32, wbEnum([
      {0} 'Pants',
      {1} 'Shoes',
      {2} 'Shirt',
      {3} 'Belt',
      {4} 'Robe',
      {5} 'Right Glove',
      {6} 'Left Glove',
      {7} 'Skirt',
      {8} 'Ring',
      {9} 'Amulet'
      ])).SetDefaultNativeValue(9),
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU16).SetDefaultNativeValue(1),
      wbInteger('Enchantment Charge', itU16).SetDefaultNativeValue(100)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon,
    wbBipedObjects,
    wbEnchantment //[ENCH]
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(CONT, 'Container',
    wbFlags(wbFlagsList([
    10, 'Corpses Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbFloat(CNDT, 'Weight', cpNormal, False, 1, 2).SetRequired,
    wbInteger(FLAG, 'Flags', itU32,
      wbFlags(wbSparseFlags([
      0, 'Organic',
      1, 'Respawns',
      3, 'Can Hold Items'
      ], False, 4))
    ).SetDefaultNativeValue(8)
     .SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbScript, //[SCPT]
    wbInventory
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(CREA, 'Creature',
    wbFlags(wbFlagsList([
    10, 'Corpses Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbNameReference(CNAM, 'Sound Generator Creature', [CREA]),
    wbFullName,
    wbScript, //[SCPT]
    wbStruct(NPDT, 'Data', [
      wbInteger('Type', itU32,
        wbEnum([
        {0} 'Creature',
        {1} 'Daedra',
        {2} 'Undead',
        {3} 'Humanoid'
        ])),
      wbInteger('Level', itU32).SetDefaultNativeValue(1),
      wbStruct('Attributes', [
        wbInteger('Strength', itU32).SetDefaultNativeValue(50),
        wbInteger('Intelligence', itU32).SetDefaultNativeValue(50),
        wbInteger('Willpower', itU32).SetDefaultNativeValue(50),
        wbInteger('Agility', itU32).SetDefaultNativeValue(50),
        wbInteger('Speed', itU32).SetDefaultNativeValue(50),
        wbInteger('Endurance', itU32).SetDefaultNativeValue(50),
        wbInteger('Personality', itU32).SetDefaultNativeValue(50),
        wbInteger('Luck', itU32).SetDefaultNativeValue(50)
      ]),
      wbInteger('Health', itU32).SetDefaultNativeValue(50),
      wbInteger('Magicka', itU32).SetDefaultNativeValue(50),
      wbInteger('Fatigue', itU32).SetDefaultNativeValue(50),
      wbInteger('Soul', itU32).SetDefaultNativeValue(50),
      wbStruct('Skills', [
        wbInteger('Combat', itU32).SetDefaultNativeValue(50),
        wbInteger('Magic', itU32).SetDefaultNativeValue(50),
        wbInteger('Stealth', itU32).SetDefaultNativeValue(50)
      ]),
      wbArray('Attack Sets',
        wbStruct('Attack Set', [
          wbInteger('Minimum', itS32).SetDefaultNativeValue(1),
          wbInteger('Maximum', itS32).SetDefaultNativeValue(5)
        ]),
      3),
      wbInteger('Barter Gold', itU32)
    ]).SetRequired,
    wbInteger(FLAG, 'Flags', itU32,
      wbFlags(wbSparseFlags([
      0,  'Biped',
      1,  'Respawn',
      2,  'Weapon & Shield',
      3,  'Can Hold Items',
      4,  'Swims',
      5,  'Flies',
      6,  'Walks',
      7,  'Essential',
      10, 'Skeleton Blood',
      11, 'Metal Blood'
      ], False, 12))
    ).SetDefaultNativeValue(72)
     .SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFloat(XSCL, 'Scale', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
    wbInventory,
    wbSpells,
    wbAIData,
    wbTravelServices,
    wbPackages
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(DIAL, 'Dialog Topic', [
    wbEditorID,
    wbStruct(DATA, 'Data', [
      wbInteger('Dialog Type', itU8, wbDialogTypeEnum),
      wbUnused(0)
    ]).SetRequired.IncludeFlag(dfFastAssign),
    wbDeleted
  ]).SetFormIDBase($80)
    .SetSummaryKey([1]);

  RegisterRecordDef(DOOR, 'Door',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel,
    wbFullName,
    wbScript, //[SCPT]
    wbNameReference(SNAM, 'Open Sound', [SOUN]),
    wbNameReference(ANAM, 'Close Sound', [SOUN])
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(ENCH, 'Enchantment',
    wbFlags(wbFlagsList([
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbStruct(ENDT, 'Data', [
      wbInteger('Cast Type', itU32,
        wbEnum([
        {0} 'Cast Once',
        {1} 'Cast Strikes',
        {2} 'Cast When Used',
        {3} 'Constant Effect'
        ])),
      wbInteger('Enchantment Cost', itU32),
      wbInteger('Charge Amount', itU32),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'Auto Calculate'
        ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ]).SetRequired,
    wbEffects
  ]).SetUnordered
    .SetFormIDBase($04)
    .SetSummaryKey([3]);

  RegisterRecordDef(FACT, 'Faction', [
    wbEditorID,
    wbDeleted,
    wbFullName.IncludeFlag(dfInNewRecord),
    wbRArray('Ranks', wbStringForward(RNAM, 'Rank', 32, cpTranslate)).SetMaxCount(10).IncludeFlag(dfNoMove),
    wbStruct(FADT, 'Data', [
      wbArray('Favored Attributes', wbInteger('Attribute', itS32, wbAttributeEnum), 2),
      wbArray('Rank Requirements',
        wbStruct('Rank', [
          wbInteger('Attribute 1', itS32),
          wbInteger('Attribute 2', itS32),
          wbInteger('Primary Skills', itS32),
          wbInteger('Favored Skills', its32),
          wbInteger('Faction Reputation', itU32)
        ]).SetSummaryKey([0,1,2,3,4])
          .SetSummaryMemberPrefixSuffix(0, 'Attribute 1: ', ',')
          .SetSummaryMemberPrefixSuffix(1, 'Attribute 2: ', ',')
          .SetSummaryMemberPrefixSuffix(2, 'Primary Skills: ', ',')
          .SetSummaryMemberPrefixSuffix(3, 'Favored Skills: ', ',')
          .SetSummaryMemberPrefixSuffix(4, 'Faction Reputation: ', '')
          .IncludeFlag(dfCollapsed, clpFactionRanks in DefineOptions.Collapse)
          .IncludeFlag(dfSummaryMembersNoName),
      10),
      wbArray('Favored Skills', wbInteger('Skill', itS32, wbSkillEnum), 7),
      wbInteger('Hidden From Player', itU32, wbBoolEnum)
    ]).SetRequired,
    wbRArrayS('Relations',
      wbRStructSK([0], 'Relation', [
        wbNameReference(ANAM, 'Faction', [FACT]),
        wbInteger(INTV, 'Reaction', itS32).SetRequired
      ]).SetToStr(wbFactionReactionToStr))
  ]).SetUnordered
    .SetFormIDBase($1C);

  RegisterRecordDef(GLOB, 'Global', @wbKnownSubRecordSignaturesNoFNAM,  [
    wbEditorID,
    wbDeleted,
    wbInteger(FNAM, 'Variable Type', itU8,
      wbEnum([], [
      102, 'Float',
      108, 'Long',
      115, 'Short'
      ])).SetDefaultNativeValue(115)
         .SetIsRemovable(wbNotRemovable)
         .IncludeFlag(dfInNewRecord),
    wbFloat(FLTV, 'Value', cpNormal, False, 1, 2).SetIsRemovable(wbNotRemovable).IncludeFlag(dfInNewRecord)
  ]).SetFormIDBase($58)
    .SetSummaryKey([3])
    .SetAfterLoad(wbGlobalAfterLoad);

  RegisterRecordDef(GMST, 'Game Setting', [
    wbStringForward(NAME, 'Editor ID')
      .IncludeFlagOnValue(dfNoZeroTerminator)
      .SetRequired
      .IncludeFlag(dfSummarySelfAsShortName),
    wbRUnion('Value', [
      wbStringForward(STRV, 'String Value', 0, cpTranslate)
        .IncludeFlagOnValue(dfNoZeroTerminator)
        .SetGetCP(wbGameSettingStringGetCP),
      wbInteger(INTV, 'Integer Value', itS32),
      wbFloat(FLTV, 'Float Value', cpNormal, False, 1, 4)
    ])
  ]).SetFormIDBase($50)
    .SetSummaryKey([1])
    .IncludeFlag(dfIndexEditorID);

  RegisterRecordDef(INFO, 'Dialog Response', @wbKnownSubRecordSignaturesINFO, [
    wbStringForward(INAM, 'Response ID').SetRequired,
    wbStringForward(PNAM, 'Previous Response ID').SetRequired.IncludeFlag(dfKeptOnAssign),
    wbStringForward(NNAM, 'Next Response ID').SetRequired.IncludeFlag(dfKeptOnAssign),
    wbStruct(DATA, 'Data', [
      wbInteger('Dialog Type', itU32, wbDialogTypeEnum),
      wbInteger('Disposition/Index', itU32),
      wbInteger('Speaker Faction Rank', itS8).SetDefaultNativeValue(-1),
      wbInteger('Sex', itS8, wbSexEnum).SetDefaultNativeValue(-1),
      wbInteger('Player Faction Rank', itS8).SetDefaultNativeValue(-1),
      wbUnused(1)
    ]).SetRequired,
    wbNameReference(ONAM, 'Speaker', [NPC_, CREA]),
    wbNameReference(RNAM, 'Speaker Race', [RACE]),
    wbNameReference(CNAM, 'Speaker Class', [CLAS]),
    wbNameReference(FNAM, 'Speaker Faction', [FACT], ['FFFF']),
    wbStringForward(ANAM, 'Speaker Cell'),
    wbNameReference(DNAM, 'Player Faction', [FACT]),
    wbStringForward(SNAM, 'Sound Filename'),
    wbString(NAME, 'Response', 0, cpTranslate).IncludeFlagOnValue(dfNoZeroTerminator),
    wbDeleted,
    wbRArray('Conditions',
      wbRStruct('Condition', [
        wbStruct(SCVR, 'Condition', [
          wbInteger('Position', itU8,
            wbEnum([], [
            48, '1st',
            49, '2nd',
            50, '3rd',
            51, '4th',
            52, '5th',
            53, '6th'
            ])),
          wbInteger('Type', itU8,
            wbEnum([], [
            49, 'Function',
            50, 'Global',
            51, 'Local',
            52, 'Journal',
            53, 'Item',
            54, 'Dead',
            55, 'Not ID',
            56, 'Not Faction',
            57, 'Not Class',
            65, 'Not Race',
            66, 'Not Cell',
            67, 'Not Local'
            ])),
          wbUnion('Function', wbConditionFunctionDecider, [
            wbInteger('Function', itU16,
              wbEnum([], [
              12336, 'Reaction Low',
              12337, 'PC Strength',
              12338, 'PC Enchant',
              12339, 'PC Sneak',
              12340, 'PC Common Disease',
              12341, 'Choice',
              12342, 'PC Vampire',
              12343, 'Flee',
              12592, 'Reaction High',
              12593, 'PC Block',
              12594, 'PC Destruction',
              12595, 'PC Acrobatics',
              12596, 'PC Blight Disease',
              12597, 'PC Intelligence',
              12598, 'Level',
              12599, 'Should Attack',
              12848, 'Rank Requirement',
              12849, 'PC Armorer',
              12850, 'PC Alteration',
              12851, 'PC Light Armor',
              12852, 'PC Clothing Modifier',
              12853, 'PC Willpower',
              12854, 'Attacked',
              12855, 'Werewolf',
              13104, 'Reputation',
              13105, 'PC Medium Armor',
              13106, 'PC Illusion',
              13107, 'PC Short Blade',
              13108, 'PC Crime Level',
              13109, 'PC Agility',
              13110, 'Talked To PC',
              13111, 'PC Werewolf Kills',
              13360, 'Health Percent',
              13361, 'PC Heavy Armor',
              13362, 'PC Conjuration',
              13363, 'PC Marksman',
              13364, 'Same Sex',
              13365, 'PC Speed',
              13366, 'PC Health',
              13616, 'PC Reputation',
              13617, 'PC Blunt Weapon',
              13619, 'PC Mysticism',
              13619, 'PC Mercantile',
              13620, 'Same Race',
              13621, 'PC Endurance',
              13622, 'Creature Target',
              13872, 'PC Level',
              13873, 'PC Long Blade',
              13874, 'PC Restoration',
              13875, 'PC Speechcraft',
              13876, 'Same Faction',
              13877, 'PC Personality',
              13878, 'Friend Hit',
              14128, 'PC Health Percent',
              14129, 'PC Axe',
              14130, 'PC Alchemy',
              14131, 'PC Hand To Hand',
              14132, 'Faction Rank Difference',
              14133, 'PC Luck',
              14134, 'Fight',
              14384, 'PC Magicka',
              14385, 'PC Spear',
              14386, 'PC Unarmored',
              14387, 'PC Sex',
              14388, 'Detected',
              14389, 'PC Corpus',
              14390, 'Hello',
              14640, 'PC Fatigue',
              14641, 'PC Athletics',
              16462, 'PC Security',
              14643, 'PC Expelled',
              14644, 'Alarmed',
              14645, 'Weather',
              14646, 'Alarm'
              ])).SetDefaultNativeValue(14646),
            wbInteger('Function', itU16,
              wbEnum([], [
              22630, 'Float',
              22636, 'Long',
              22643, 'Short'
              ])).SetDefaultNativeValue(22630),
            wbInteger('Function', itU16,
              wbEnum([], [
              22602, 'Journal'
              ])).SetDefaultNativeValue(22602),
            wbInteger('Function', itU16,
              wbEnum([], [
              22601, 'Item'
              ])).SetDefaultNativeValue(22601),
            wbInteger('Function', itU16,
              wbEnum([], [
              22596, 'Dead'
              ])).SetDefaultNativeValue(22596),
            wbInteger('Function', itU16,
              wbEnum([], [
              22616, 'Not ID'
              ])).SetDefaultNativeValue(22616),
            wbInteger('Function', itU16,
              wbEnum([], [
              22598, 'Not Faction'
              ])).SetDefaultNativeValue(22598),
            wbInteger('Function', itU16,
              wbEnum([], [
              22595, 'Not Class'
              ])).SetDefaultNativeValue(22595),
            wbInteger('Function', itU16,
              wbEnum([], [
              22610, 'Not Race'
              ])).SetDefaultNativeValue(22610),
            wbInteger('Function', itU16,
              wbEnum([], [
              22604, 'Not Cell'
              ])).SetDefaultNativeValue(22604)
            ]),
          wbInteger('Operator', itU8,
            wbEnum([], [
            48, 'Equal To',
            49, 'Not Equal To',
            50, 'Greater Than',
            51, 'Greater Than Or Equal To',
            52, 'Less Than',
            53, 'Less Than Or Equal To'
            ])),
          wbStringForward('Variable/Object').IncludeFlag(dfNoZeroTerminator)
        ]),
        wbRUnion('Value', [
          wbInteger(INTV, 'Value', itS32),
          wbFloat(FLTV, 'Value')
        ]).SetRequired
      ])),
    wbRStruct('Quest Data', [
      wbInteger(QSTN, 'Quest Named', itU8, wbBoolEnum).SetDefaultNativeValue(1),
      wbInteger(QSTF, 'Quest Finished', itU8, wbBoolEnum).SetDefaultNativeValue(1),
      wbInteger(QSTR, 'Quest Restarted', itU8, wbBoolEnum).SetDefaultNativeValue(1)
    ]).SetUnordered,
    wbString(BNAM, 'Result').IncludeFlagOnValue(dfNoZeroTerminator)
  ]).SetUnordered
    .SetFormIDBase($90)
    .SetNewRecordCallback(wbInfoNewRecord)
    .IncludeFlag(dfIdentityQualifiedByTopic)
    .IncludeFlag(dfChildRecordOnly);

  RegisterRecordDef(INGR, 'Ingredient',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(IRDT, 'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      wbStruct('Effects', [
        wbArray('Magic Effects',
          wbInteger('Magic Effect', itS32, wbMagicEffectEnum).SetDefaultNativeValue(-1),
        4),
        wbArray('Skills',
          wbInteger('Skill', itS32, wbSkillEnum).SetDefaultNativeValue(-1),
        4),
        wbArray('Attributes',
          wbInteger('Attribute', itS32, wbAttributeEnum).SetDefaultNativeValue(-1),
        4)
      ])
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon
  ]).SetUnordered
    .SetFormIDBase($40)
    .SetAfterLoad(wbIngredientAfterLoad);

  RegisterRecordDef(LAND, 'Landscape', @wbKnownSubRecordSignaturesLAND, [
    wbStruct(INTV, 'Grid', [
      wbInteger('X', itS32),
      wbInteger('Y', itS32)
    ], cpCritical).SetSummaryKeyOnValue([0,1])
                  .SetSummaryPrefixSuffixOnValue(0, '(', '')
                  .SetSummaryPrefixSuffixOnValue(1, '', ')')
                  .SetRequired,
    wbInteger(DATA, 'Flags', itU32,
      wbFlags([
      {0} 'Has Vertex Normals/Height Map',
      {1} 'Has Vertex Colors',
      {2} 'Has Landscape Textures',
      {3} 'User Created/Edited'
      ])).SetDefaultNativeValue(8)
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbDeleted,
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(VNML, 'Vertex Normals'),
      wbArray(VNML, 'Vertex Normals',
        wbArray('Row',
          wbStruct('Column', [
            wbInteger('X', itS8, nil, cpBenign).SetGetCP(wbLandNormalsGetCP),
            wbInteger('Y', itS8, nil, cpBenign).SetGetCP(wbLandNormalsGetCP),
            wbInteger('Z', itS8, nil, cpBenign).SetGetCP(wbLandNormalsGetCP)
          ]).SetSummaryKey([0,1,2])
            .SetSummaryMemberPrefixSuffix(0, '(', '')
            .SetSummaryMemberPrefixSuffix(2, '', ')')
            .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse)
            .IncludeFlag(dfFastCompare)
            .IncludeFlag(dfSummaryMembersNoName),
        65).SetSummaryName('Columns')
           .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
           .IncludeFlag(dfFastCompare)
           .IncludeFlag(dfNoMove),
      65).SetSummaryName('Rows')
         .IncludeFlag(dfFastCompare)
         .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
         .IncludeFlag(dfNoMove)),
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(VHGT, 'Vertex Height Map'),
      wbStruct(VHGT, 'Vertex Height Map', [
        wbFloat('Offset').SetAfterSet(wbLandOffsetAfterSet),
        wbArray('Height Map',
          wbArray('Row',
            wbFloat('Column').SetAfterSet(wbLandHeightAfterSet),
          65).SetSummaryName('Columns')
             .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
             .IncludeFlag(dfFastCompare)
             .IncludeFlag(dfNoMove),
        65).SetSummaryName('Rows')
           .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
           .IncludeFlag(dfFastCompare)
           .IncludeFlag(dfNoMove),
        wbUnused(3)
      ]).SetCodec(wbLandHeightsCodec(65))
        .IncludeFlag(dfFastCompare)),
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(WNAM, 'World Map Colors'),
      wbArray(WNAM, 'World Map Colors',
        wbArray('Row',
          wbInteger('Column', itS8),
        9).SetSummaryName('Columns')
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
          .IncludeFlag(dfNoMove),
      9).SetSummaryName('Rows')
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        .IncludeFlag(dfNoMove)),
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(VCLR, 'Vertex Colors'),
      wbArray(VCLR, 'Vertex Colors',
        wbArray('Row',
          wbStruct('Column', [
            wbInteger('Red', itU8),
            wbInteger('Green', itU8),
            wbInteger('Blue', itU8)
          ]).SetToStr(wbRGBAToStr)
            .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse)
            .IncludeFlag(dfFastCompare),
        65).SetSummaryName('Columns')
           .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
           .IncludeFlag(dfFastCompare)
           .IncludeFlag(dfNoMove),
      65).SetSummaryName('Rows')
         .IncludeFlag(dfFastCompare)
         .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
         .IncludeFlag(dfNoMove)),
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(VTEX, 'Textures').IncludeFlag(dfLandTextureIndices),
      wbArray(VTEX, 'Textures',
        wbArray('Row',
          wbInteger('Column', itU16), //[LTEX]
        16).SetSummaryName('Columns')
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
           .IncludeFlag(dfNoMove),
      16).SetSummaryName('Rows')
         .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
         .IncludeFlag(dfNoMove)
         .IncludeFlag(dfLandTextureIndices))
  ]).SetFormIDBase($D0)
    .SetFormIDNameBase($B0)
    .SetGridFormIDBase(wbLandGridFormIDBase)
    .SetGetFormIDCallback(function(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean begin
      var GridCell: TwbGridCell;
      Result := aMainRecord.GetGridCell(GridCell) and GridCell.ToGridKey(wbLandGridFormIDBase, aFormID);
    end)
    .SetIdentityCallback(function(aHasGrid: Boolean; const aGrid: TwbGridCell; aHasEditorID: Boolean; const aEditorID: string;
      out aIdentity: string): Boolean begin
      Result := aHasGrid;
      if Result then
        aIdentity := aGrid.SortKey;
    end)
    .SetNewRecordCallback(wbLandNewRecord)
    .IncludeFlag(dfChildRecordOnly);

  RegisterRecordDef(LEVC, 'Leveled Creature',
    wbFlags(wbFlagsList([
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbInteger(DATA, 'Leveled Flags', itU32, wbLeveledFlags)
      .IncludeFlag(dfInNewRecord)
      .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(NNAM, 'Chance None', itU8).IncludeFlag(dfInNewRecord),
    wbInteger(INDX, 'Entry Count', itU32).IncludeFlag(dfSkipImplicitEdit).SetIsRemovable(wbNotRemovable),
    wbRArrayS('Leveled Creature Entries',
      wbRStructSK([1], 'Leveled Creature Entry', [
        wbNameReference(CNAM, 'Creature', [CREA, NPC_, LEVC]),
        wbInteger(INTV, 'Level', itU16).SetRequired
      ]).SetSummaryKey([1,0])
        .SetSummaryMemberPrefixSuffix(1, '[Level: ', ']')
        .SetSummaryMemberPrefixSuffix(0, '', ' x1')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(INDX)
  ]).SetUnordered
    .SetFormIDBase($40)
    .SetSummaryKey([5]);

  RegisterRecordDef(LEVI, 'Leveled Item',
    wbFlags(wbFlagsList([
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbInteger(DATA, 'Leveled Flags', itU32, wbLeveledFlags)
      .IncludeFlag(dfInNewRecord)
      .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(NNAM, 'Chance None', itU8).IncludeFlag(dfInNewRecord),
    wbInteger(INDX, 'Entry Count', itU32).IncludeFlag(dfSkipImplicitEdit).SetIsRemovable(wbNotRemovable),
    wbRArrayS('Leveled Item Entries',
      wbRStructSK([1], 'Leveled Item Entry', [
        wbNameReference(INAM, 'Item', [ALCH, APPA, ARMO, BOOK, CLOT, INGR, LEVI, LIGH, LOCK, MISC, PROB, REPA, WEAP]),
        wbInteger(INTV, 'Player Level', itU16).SetRequired
      ]).SetSummaryKey([1,0])
        .SetSummaryMemberPrefixSuffix(1, '[Level: ', ']')
        .SetSummaryMemberPrefixSuffix(0, '', ' x1')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(INDX)
  ]).SetUnordered
    .SetFormIDBase($40)
    .SetSummaryKey([5]);

  RegisterRecordDef(LIGH, 'Light',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbIcon,
    wbStruct(LHDT, 'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2),
      wbInteger('Value', itU32),
      wbInteger('Time', itS32).SetDefaultNativeValue(-1),
      wbInteger('Radius', itU32).SetDefaultNativeValue(1000),
      wbByteColors,
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Dynamic',
        {1} 'Can Carry',
        {2} 'Negative',
        {3} 'Flicker',
        {4} 'Fire',
        {5} 'Off By Default',
        {6} 'Flicker Slow',
        {7} 'Pulse',
        {8} 'Pulse Slow'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbNameReference(SNAM, 'Looping Sound', [SOUN])
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(LOCK, 'Lockpick',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(LKDT, 'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      wbFloat('Quality', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Uses', itU32).SetDefaultNativeValue(10)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(LTEX, 'Landscape Texture', [
    wbDeleted,
    wbEditorID,
    wbInteger(INTV, 'Texture ID', itU32).SetRequired.IncludeFlag(dfUniqueInFile),
    wbStringForward(DATA, 'Texture Filename').IncludeFlag(dfInNewRecord)
  ]).SetUnordered
    .SetFormIDBase($60)
    .SetSummaryKey([3]);

  RegisterRecordDef(MGEF, 'Magic Effect', @wbKnownSubRecordSignaturesINDX, [
    wbInteger(INDX, 'Effect', itU32, wbMagicEffectEnum).SetIsRemovable(wbNotRemovable).IncludeFlag(dfInNewRecord),
    wbStruct(MEDT, 'Data', [
      wbInteger('School', itU32,
        wbEnum([
        {0} 'Alteration',
        {1} 'Conjuration',
        {2} 'Destruction',
        {3} 'Illusion',
        {4} 'Mysticism',
        {5} 'Restoration'
        ])),
      wbFloat('Base Cost', cpNormal, False, 1, 2),
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
        9,  'Spellmaking',
        10, 'Enchanting',
        11, 'Negative'
        ], False, 12))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbStruct('Lighting Effect', [
        wbInteger('Red', itU32),
        wbInteger('Green', itU32),
        wbInteger('Blue', itU32)
      ]).SetToStr(wbRGBAToStr)
        .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse),
      wbFloat('Size Multiplier', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbFloat('Speed Multiplier', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbFloat('Size Cap', cpNormal, False, 1, 2)
    ]).SetRequired,
    wbStringForward(ITEX, 'Effect Texture Filename'),
    wbStringForward(PTEX, 'Particle Texture Filename'),
    wbNameReference(BSND, 'Bolt Sound', [SOUN]),
    wbNameReference(CSND, 'Cast Sound', [SOUN]),
    wbNameReference(HSND, 'Hit Sound', [SOUN]),
    wbNameReference(ASND, 'Area Sound', [SOUN]),
    wbNameReference(CVFX, 'Casting Visual', [STAT]),
    wbNameReference(BVFX, 'Bolt Visual', [WEAP]),
    wbNameReference(HVFX, 'Hit Visual', [STAT]),
    wbNameReference(AVFX, 'Area Visual', [STAT]),
    wbDescription
  ]).SetUnordered
    .SetFormIDBase($02);

  RegisterRecordDef(MISC, 'Misc. Item',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(MCDT,'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      //This bool is only set true if the object is used in a KNAM on a REFR.
      wbInteger('Is Key', itU32, wbBoolEnum)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(NPC_, 'Non-Player Character',
    wbFlags(wbFlagsList([
    10, 'Corpses Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel,
    wbFullName,
    wbNameReference(RNAM, 'Race', [RACE], [], 0, True)
      .SetDefaultEditValue('Argonian')
      .IncludeFlag(dfInNewRecord),
    wbNameReference(CNAM, 'Class', [CLAS], [], 0, True)
      .SetDefaultEditValue('Acrobat')
      .IncludeFlag(dfInNewRecord),
    wbNameReference(ANAM, 'Faction', [FACT]).IncludeFlag(dfInNewRecord),
    wbNameReference(BNAM, 'Head Body Part', [BODY])
      .SetDefaultEditValue('b_n_argonian_m_head_02')
      .IncludeFlag(dfInNewRecord),
    wbNameReference(KNAM, 'Hair Body Part', [BODY])
      .SetDefaultEditValue('b_n_argonian_m_hair01')
      .IncludeFlag(dfInNewRecord),
    wbScript, //[SCPT]
    wbUnion(NPDT, 'Data', wbNPCDataDecider, [
        wbStruct('Non-Auto', [
          wbInteger('Level', itU16),
          wbStruct('Attributes', [
            wbInteger('Strength', itU8).SetDefaultNativeValue(50),
            wbInteger('Intelligence', itU8).SetDefaultNativeValue(50),
            wbInteger('Willpower', itU8).SetDefaultNativeValue(50),
            wbInteger('Agility', itU8).SetDefaultNativeValue(50),
            wbInteger('Speed', itU8).SetDefaultNativeValue(50),
            wbInteger('Endurance', itU8).SetDefaultNativeValue(50),
            wbInteger('Personality', itU8).SetDefaultNativeValue(50),
            wbInteger('Luck', itU8).SetDefaultNativeValue(50)
          ]),
          wbStruct('Skills', [
            wbInteger('Block', itU8).SetDefaultNativeValue(5),
            wbInteger('Armorer', itU8).SetDefaultNativeValue(5),
            wbInteger('Medium Armor', itU8).SetDefaultNativeValue(5),
            wbInteger('Heavy Armor', itU8).SetDefaultNativeValue(5),
            wbInteger('Blunt Weapon', itU8).SetDefaultNativeValue(5),
            wbInteger('Long Blade', itU8).SetDefaultNativeValue(5),
            wbInteger('Axe', itU8).SetDefaultNativeValue(5),
            wbInteger('Spear', itU8).SetDefaultNativeValue(5),
            wbInteger('Athletics', itU8).SetDefaultNativeValue(5),
            wbInteger('Enchant', itU8).SetDefaultNativeValue(5),
            wbInteger('Destruction', itU8).SetDefaultNativeValue(5),
            wbInteger('Alteration', itU8).SetDefaultNativeValue(5),
            wbInteger('Illusion', itU8).SetDefaultNativeValue(5),
            wbInteger('Conjuration', itU8).SetDefaultNativeValue(5),
            wbInteger('Mysticism', itU8).SetDefaultNativeValue(5),
            wbInteger('Restoration', itU8).SetDefaultNativeValue(5),
            wbInteger('Alchemy', itU8).SetDefaultNativeValue(5),
            wbInteger('Unarmored', itU8).SetDefaultNativeValue(5),
            wbInteger('Security', itU8).SetDefaultNativeValue(5),
            wbInteger('Sneak', itU8).SetDefaultNativeValue(5),
            wbInteger('Acrobatics', itU8).SetDefaultNativeValue(5),
            wbInteger('Light Armor', itU8).SetDefaultNativeValue(5),
            wbInteger('Short Blade', itU8).SetDefaultNativeValue(5),
            wbInteger('Marksman', itU8).SetDefaultNativeValue(5),
            wbInteger('Speechcraft', itU8).SetDefaultNativeValue(5),
            wbInteger('Mercantile', itU8).SetDefaultNativeValue(5),
            wbInteger('Hand-to-Hand', itU8).SetDefaultNativeValue(5)
          ]),
          wbUnused(1),
          wbInteger('Health', itU16).SetDefaultNativeValue(50),
          wbInteger('Magicka', itU16).SetDefaultNativeValue(100),
          wbInteger('Fatigue', itU16).SetDefaultNativeValue(200),
          wbInteger('Disposition', itU8).SetDefaultNativeValue(50),
          wbInteger('Reputation', itU8),
          wbInteger('Rank', itU8),
          wbUnused(1),
          wbInteger('Gold', itU32)
        ]),
        wbStruct('Auto', [
          wbInteger('Level', itU16).SetDefaultNativeValue(1),
          wbInteger('Disposition', itU8).SetDefaultNativeValue(50),
          wbInteger('Reputation', itU8),
          wbInteger('Rank', itU8),
          wbUnused(3),
          wbInteger('Gold', itU32)
        ])
    ]).SetRequired.IncludeFlag(dfFastAssign),
    wbInteger(FLAG, 'Flags', itU32,
      wbFlags(wbSparseFlags([
      0, 'Female',
      1, 'Essential',
      2, 'Respawn',
      3, 'Can Hold Items',
      4, 'Auto Calculate Stats',
      10, 'Skeleton Blood',
      11, 'Metal Blood'
      ], False, 12))
    ).SetDefaultNativeValue(8)
     .SetIsRemovable(wbNotRemovable)
     .IncludeFlag(dfInNewRecord)
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInventory,
    wbSpells,
    wbAIData,
    wbTravelServices,
    wbPackages.IncludeFlag(dfInNewRecord),
    wbFloat(XSCL, 'Scale', cpNormal, False, 1, 2).SetDefaultNativeValue(1)
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(PGRD, 'Path Grid', [
    wbStruct(DATA, 'Data', [
      wbStruct('Grid', [
        wbInteger('X', itS32),
        wbInteger('Y', itS32)
      ], cpCritical).SetSummaryKey([0,1])
                    .SetSummaryMemberPrefixSuffix(0, '(', '')
                    .SetSummaryMemberPrefixSuffix(1, '', ')')
                    .SetSummaryDelimiter(', '),
      wbInteger('Granularity', itU16).SetDefaultNativeValue(1024),
      wbInteger('Point Count', itU16)
    ]).SetRequired,
    wbPathgridName(NAME, 'Location ID', CELL, 0, cpIgnore).SetRequired,
    IfThen(DefineOptions.SimpleRecords,
      wbArray(PGRP, 'Points',
        wbByteArray('Point', 16)
      ).SetCountPathOnValue('DATA\Point Count', False)
       .IncludeFlagOnValue(dfElementsFixed),
      wbArray(PGRP, 'Points',
        wbStruct('Point', [
          wbStruct('Position', [
            wbInteger('X', itS32),
            wbInteger('Y', itS32),
            wbInteger('Z', itS32)
          ]).IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse),
          wbInteger('User Created', itU8, wbBoolEnum),
          wbInteger('Connection Count', itU8).IncludeFlag(dfInternalEditOnly),
          wbUnused(2)
        ]).SetSummaryKey([0,2])
          .SetSummaryMemberPrefixSuffix(0, '', '')
          .SetSummaryMemberPrefixSuffix(2, 'Connections: ', '')
          .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
      ).SetCountPathOnValue('DATA\Point Count', False)
       .IncludeFlagOnValue(dfElementsFixed)
       .IncludeFlag(dfFastAssign)),
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(PGRC, 'Point Connections'),
      wbArray(PGRC, 'Point Connections',
        wbArrayS('Point Connection',
          wbInteger('Point', itU32),
        wbCalcPGRCSize).IncludeFlag(dfElementsFixed).SetSummaryName('Connections')).IncludeFlagOnValue(dfElementsFixed).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)),
    wbDeleted
  ]).SetUnordered
    .SetFormIDBase($F0)
    .SetFormIDNameBase($B0)
    .SetGridFormIDBase(wbPathgridGridFormIDBase)
    .SetGetGridCellCallback(function(const aSubRecord: IwbSubRecord; out aGridCell: TwbGridCell): Boolean begin
      with aGridCell, aSubRecord do begin
        X := ElementNativeValues['Grid\X'];
        Y := ElementNativeValues['Grid\Y'];
        Result := not ((X = 0) and (Y = 0));
      end;
    end)
    .SetGetFormIDCallback(function(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean begin
      var GridCell: TwbGridCell;
      Result := aMainRecord.GetGridCell(GridCell) and GridCell.ToGridKey(wbPathgridGridFormIDBase, aFormID);
    end)
    .SetIdentityCallback(function(aHasGrid: Boolean; const aGrid: TwbGridCell; aHasEditorID: Boolean; const aEditorID: string;
      out aIdentity: string): Boolean begin
      Result := True;
      if aHasGrid then
        aIdentity := '<Exterior>' + aGrid.SortKey
      else if aHasEditorID then
        aIdentity := aEditorID
      else
        Result := False;
    end)
    .SetNewRecordCallback(wbPathgridNewRecord)
    .IncludeFlag(dfChildRecordOnly);

  RegisterRecordDef(PROB, 'Probe',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(PBDT, 'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      wbFloat('Quality', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Uses', itU32).SetDefaultNativeValue(10)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(RACE, 'Race', [
    wbEditorID,
    wbDeleted,
    wbFullName.IncludeFlag(dfInNewRecord),
    wbStruct(RADT, 'Data', [
      wbArrayS('Skill Bonuses',
        wbStructSK([0], 'Skill Bonus', [
          wbInteger('Skill', itS32, wbSkillEnum).SetDefaultNativeValue(-1),
          wbInteger('Bonus', itU32)
        ]).SetSummaryKey([1,0])
          .SetSummaryMemberPrefixSuffix(1, '+', '')
          .SetSummaryMemberPrefixSuffix(0, '', '')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfSummaryNoSortKey)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      7),
      wbStruct('Base Attributes', [
        wbStruct('Strength', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ]),
        wbStruct('Intelligence', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ]),
        wbStruct('Willpower', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ]),
        wbStruct('Agility', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ]),
        wbStruct('Speed', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ]),
        wbStruct('Endurance', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ]),
        wbStruct('Personality', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ]),
        wbStruct('Luck', [
          wbInteger('Male', itU32).SetDefaultNativeValue(50),
          wbInteger('Female', itU32).SetDefaultNativeValue(50)
        ])
      ]),
      wbStruct('Height', [
        wbFloat('Male', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
        wbFloat('Female', cpNormal, False, 1, 2).SetDefaultNativeValue(1)
      ]),
      wbStruct('Weight', [
        wbFloat('Male', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
        wbFloat('Female', cpNormal, False, 1, 2).SetDefaultNativeValue(1)
      ]),
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Playable',
        {1} 'Beast Race'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetRequired,
    wbSpells,
    wbDescription
  ]).SetUnordered
    .SetFormIDBase($14);

  RegisterRefRecordDef(REFR, 'Placed Object', @wbKnownSubRecordSignaturesREFR, [
    wbStruct(CNDT, 'New Cell Cell', [
      wbInteger('X', itS32),
      wbInteger('Y', itS32)
    ]).SetSummaryKeyOnValue([0,1])
      .SetSummaryPrefixSuffixOnValue(0, '(', '')
      .SetSummaryPrefixSuffixOnValue(1, '', ')')
      .SetSummaryDelimiterOnValue(', '),
    wbInteger(FRMR, 'Object Index', itU32, wbFRMRToString, nil, cpIgnore, True)
      .SetRequired
      .IncludeFlag(dfInternalEditOnly),
    wbReferenceBaseObject(nil)
      .IncludeFlag(dfInNewRecord),
    wbInteger(UNAM, 'Reference Blocked', itU8, wbEnum(['True'])),
    wbFloat(XSCL, 'Scale', cpNormal, False, 1, 2),
    wbRStructSK([], 'Owner Data', [
      wbNameReference(ANAM, 'Owner', [NPC_]),
      wbNameReference(BNAM, 'Global Variable', [GLOB]),
      wbNameReference(CNAM, 'Faction Owner', [FACT]),
      wbInteger(INDX, 'Faction Rank', itU32)
    ]).SetUnordered,
    wbFloat(XCHG, 'Enchantment Charge', cpNormal, False, 1, 0),
    wbNameReference(XSOL, 'Soul', [CREA]),
    wbInteger(INTV, 'Health', itU32),
    wbInteger(NAM9, 'Count', itU32),
    wbRStructSK([], 'Teleport Data', [
      wbVec3PosRot(DODT),
      wbNameReference(DNAM, 'Cell', [CELL], [], 0, False, nuDoorCell)
    ]),
    wbRStructSK([], 'Lock Data', [
      wbInteger(FLTV, 'Lock Level', itU32).SetRequired,
      wbNameReference(KNAM, 'Key', [MISC]),
      wbNameReference(TNAM, 'Trap', [SPEL])
    ]).SetUnordered,
    wbDeleted,
    wbVec3PosRot(DATA, 'Reference Data')
      .SetIsRemovable(wbNotRemovable)
      .IncludeFlag(dfInNewRecord)
  ]).SetGetFormIDCallback(function(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean begin
      var lFRMR := aMainRecord.RecordBySignature[FRMR];
      Result := Assigned(lFRMR);
      if Result then begin
        aFormID := TwbFormID.FromCardinal(lFRMR.NativeValue);
        var lLayout := aMainRecord.ContextObj.SlotLayout;
        if aFormID.FileID[lLayout].FullSlot = 0 then
          aFormID.FileID[lLayout] := TwbFileID.CreateFull($FF);
      end;
    end)
    .SetNewRecordCallback(wbReferenceNewRecord);

  RegisterRecordDef(REGN, 'Region', [
    wbDeleted,
    wbEditorID,
    wbStringForward(FNAM, 'Name').IncludeFlag(dfInNewRecord),
    wbStruct(WEAT, 'Weather Chances', [
      wbInteger('Clear', itU8).SetDefaultNativeValue(5),
      wbInteger('Cloudy', itU8).SetDefaultNativeValue(25),
      wbInteger('Foggy', itU8).SetDefaultNativeValue(35),
      wbInteger('Overcast', itU8).SetDefaultNativeValue(20),
      wbInteger('Rain', itU8).SetDefaultNativeValue(10),
      wbInteger('Thunder', itU8).SetDefaultNativeValue(5),
      wbInteger('Ash', itU8),
      wbInteger('Blight', itU8),
      wbInteger('Snow', itU8),
      wbInteger('Blizzard', itU8)
    ]).SetOptionalFrom(8)
      .IncludeFlag(dfInNewRecord),
    wbNameReference(BNAM, 'Sleep Creature', [LEVC]),
    wbByteColors(CNAM, 'Region Map Color').IncludeFlag(dfInNewRecord),
    wbRArray('Region Sounds',
      wbStruct(SNAM, 'Region Sound', [
        wbNameReference('Sound', [SOUN], 32),
        wbInteger('Chance', itU8).SetDefaultNativeValue(50)
      ]).SetSummaryKeyOnValue([0,1])
        .SetSummaryPrefixSuffixOnValue(0, 'Sound: ', ',')
        .SetSummaryPrefixSuffixOnValue(1, 'Chance: ', '')
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse))
  ]).SetUnordered
    .SetFormIDBase($70);

  RegisterRecordDef(REPA, 'Repair Item',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(RIDT, 'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      wbInteger('Uses', itU32).SetDefaultNativeValue(10),
      wbFloat('Quality', cpNormal, False, 1, 2).SetDefaultNativeValue(1)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(SCPT, 'Script', @wbKnownSubRecordSignaturesSCPT, [
    wbStruct(SCHD, 'Script Header', [
      //Name can be saved with 36 characters in the CS, but it collides with Number of Shorts.
      wbStringForward('Name', 32),
      wbInteger('Number of Shorts', itU32),
      wbInteger('Number of Longs', itU32),
      wbInteger('Number of Floats', itU32),
      wbInteger('Compiled Size', itU32),
      wbInteger('Local Variable Size', itU32)
    ]).SetSummaryKeyOnValue([4,5,1,2,3])
      .SetSummaryPrefixSuffixOnValue(4, '{Compiled Size: ', ',')
      .SetSummaryPrefixSuffixOnValue(5, 'Local Var Size: ', ',')
      .SetSummaryPrefixSuffixOnValue(1, 'Shorts: ', ',')
      .SetSummaryPrefixSuffixOnValue(2, 'Longs: ', ',')
      .SetSummaryPrefixSuffixOnValue(3, 'Floats: ', '}')
      .SetRequired
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpScriptData in DefineOptions.Collapse),
    wbDeleted,
    wbArray(SCVR, 'Script Variables', wbString('Script Variable', 0, cpCritical).IncludeFlag(dfInternalEditOnly)).IncludeFlagOnValue(dfElementsFixed).IncludeFlagOnValue(dfNoStringListTerminator).IncludeFlagOnValue(dfNotAlignable).IncludeFlag(dfFastAssign),
    wbByteArray(SCDT, 'Compiled Script'),
    wbStringScript(SCTX, 'Script Source').IncludeFlagOnValue(dfNoZeroTerminator).IncludeFlag(dfInNewRecord)
  ]).SetUnordered
    .SetFormIDBase($30)
    .SetGetEditorIDCallback(function (const aSubRecord: IwbSubRecord; out aEditorID: string): Boolean begin
      var lName := aSubRecord.ElementByName['Name'];
      Result := Assigned(lName);
      if Result then
        aEditorID := lName.EditValue;
    end)
    .SetSetEditorIDCallback(procedure (const aSubRecord: IwbSubRecord; const aEditorID: string) begin
      aSubRecord.ElementEditValues['Name'] := aEditorID;
    end)
    .SetToStr(wbScriptToStr);

  RegisterRecordDef(SKIL, 'Skill', @wbKnownSubRecordSignaturesINDX, [
    wbInteger(INDX, 'Name', itU32, wbSkillEnum).SetRequired,
    wbStruct(SKDT, 'Data', [
      wbInteger('Governing Attribute', itS32, wbAttributeEnum),
      wbInteger('Type', itU32, wbSpecializationEnum),
      wbUnion('Actions', wbSkillDecider, [
        wbStruct('Block', [
          wbFloat('Successful Block'),
          wbUnused(12)
        ]),
        wbStruct('Armorer', [
          wbFloat('Successful Repair'),
          wbUnused(12)
        ]),
        wbStruct('Armor', [
          wbFloat('Hit By Opponent'),
          wbUnused(12)
        ]),
        wbStruct('Weapon', [
          wbFloat('Successful Attack'),
          wbUnused(12)
        ]),
        wbStruct('Athletics', [
          wbFloat('Seconds of Running'),
          wbFloat('Seconds of Swimming'),
          wbUnused(8)
        ]),
        wbStruct('Enchant', [
          wbFloat('Recharge Item'),
          wbFloat('Use Magic Item'),
          wbFloat('Create Magic Item'),
          wbFloat('Cast When Strikes')
        ]),
        wbStruct('Magic School', [
          wbFloat('Successful Cast'),
          wbUnused(12)
        ]),
        wbStruct('Alchemy', [
          wbFloat('Potion Creation'),
          wbFloat('Ingredient Use'),
          wbUnused(8)
        ]),
        wbStruct('Security', [
          wbFloat('Defeat Trap'),
          wbFloat('Pick Lock'),
          wbUnused(8)
        ]),
        wbStruct('Sneak', [
          wbFloat('Avoid Notice'),
          wbFloat('Successful Pick-Pocket'),
          wbUnused(8)
        ]),
        wbStruct('Acrobatics', [
          wbFloat('Jump'),
          wbFloat('Fall'),
          wbUnused(8)
        ]),
        wbStruct('Mercantile', [
          wbFloat('Successful Bargain'),
          wbFloat('Successful Bribe'),
          wbUnused(8)
        ]),
        wbStruct('Speechcraft', [
          wbFloat('Successful Persuasion'),
          wbFloat('Failed Persuasion'),
          wbUnused(8)
        ])
      ])
    ]).SetRequired,
    wbDescription
  ]).SetUnordered
    .SetFormIDBase($01)
    .IncludeFlag(dfNoCopyAsNew);

  RegisterRecordDef(SNDG, 'Sound Generator', [
    wbEditorID,
    wbInteger(DATA, 'Type', itU32,
      wbEnum([
      {0} 'Left Foot',
      {1} 'Right Foot',
      {2} 'Swim Left',
      {3} 'Swim Right',
      {4} 'Moan',
      {5} 'Roar',
      {6} 'Scream',
      {7} 'Land'
      ])).SetDefaultNativeValue(7)
         .SetRequired,
    wbNameReference(CNAM, 'Creature', [CREA]),
    wbNameReference(SNAM, 'Sound', [SOUN])
      .SetDefaultNativeValue('Body Fall Medium')
      .IncludeFlag(dfInNewRecord), //[SOUN]
    wbDeleted
  ]).SetUnordered
    .SetFormIDBase($28)
    .SetSummaryKey([3]);

  RegisterRecordDef(SOUN, 'Sound', @wbKnownSubRecordSignaturesNoFNAM, [
    wbEditorID,
    wbDeleted,
    wbStringForward(FNAM, 'Sound Filename').IncludeFlag(dfInNewRecord),
    wbStruct(DATA, 'Data', [
      wbInteger('Volume', itU8, wbDiv(255, 2)).SetDefaultNativeValue(1),
      wbInteger('Minimum Range', itU8),
      wbInteger('Maximum Range', itU8)
    ]).SetRequired
  ]).SetUnordered
    .SetFormIDBase($40);

  RegisterRecordDef(SPEL, 'Spellmaking',
    wbFlags(wbFlagsList([
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbFullName,
    wbStruct(SPDT, 'Data', [
      wbInteger('Type', itU32,
        wbEnum([
        {0} 'Spell',
        {1} 'Ability',
        {2} 'Blight',
        {3} 'Disease',
        {4} 'Curse',
        {5} 'Power'
        ])),
      wbInteger('Spell Cost', itU32),
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Auto Calculate Cost',
        {1} 'Player Start Spell',
        {2} 'Always Succeeds'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetRequired,
    wbEffects
  ]).SetUnordered
    .SetFormIDBase($0A);

  RegisterRecordDef(SSCR, 'Start Script', @wbKnownSubRecordSignaturesSSCR, [
    wbDeleted,
    wbStringForward(DATA, 'Numerical ID').IncludeFlagOnValue(dfNoZeroTerminator).SetRequired,
    wbNameReference(NAME, 'Script', [SCPT], [], 0, True).SetRequired
  ]).SetUnordered
    .SetFormIDBase($3F)
    .IncludeFlag(dfNoCopyAsNew);

  RegisterRecordDef(STAT, 'Static',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord)
  ]).SetUnordered
    .SetFormIDBase($40)
    .SetSummaryKey([2]);

  RegisterRecordDef(WEAP, 'Weapon',
    wbFlags(wbFlagsList([
    10, 'References Persist',
    13, 'Blocked'
    ])), [
    wbEditorID,
    wbDeleted,
    wbModel.IncludeFlag(dfInNewRecord),
    wbFullName,
    wbStruct(WPDT, 'Data', [
      wbFloat('Weight', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Value', itU32).SetDefaultNativeValue(1),
      wbInteger('Type', itU16,
        wbEnum([
        {0}  'Short Blade One Hand',
        {1}  'Long Blade One Hand',
        {2}  'Long Blade Two Close',
        {3}  'Blunt One Hand',
        {4}  'Blunt Two Close',
        {5}  'Blunt Two Wide',
        {6}  'Spear Two Wide',
        {7}  'Axe One Hand',
        {8}  'Axe Two Hand',
        {9}  'Marksman Bow',
        {10} 'Marksman Crossbow',
        {11} 'Marksman Thrown',
        {12} 'Arrow',
        {13} 'Bolt'
        ])).SetDefaultNativeValue(12),
      wbInteger('Health', itU16).SetDefaultNativeValue(100),
      wbFloat('Speed', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbFloat('Reach', cpNormal, False, 1, 2).SetDefaultNativeValue(1),
      wbInteger('Enchanting Charge', itU16).SetDefaultNativeValue(100),
      wbStruct('Damage Types', [
        wbStruct('Chop', [
          wbInteger('Minimum', itU8).SetDefaultNativeValue(1),
          wbInteger('Maximum', itU8).SetDefaultNativeValue(5)
        ]),
        wbStruct('Slash', [
          wbInteger('Minimum', itU8).SetDefaultNativeValue(1),
          wbInteger('Maximum', itU8).SetDefaultNativeValue(5)
        ]),
        wbStruct('Thrust', [
          wbInteger('Minimum', itU8).SetDefaultNativeValue(1),
          wbInteger('Maximum', itU8).SetDefaultNativeValue(5)
        ])
      ]),
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Silver Weapon',
        {1} 'Ignore Normal Weapon Resistance'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetRequired,
    wbScript, //[SCPT]
    wbIcon,
    wbEnchantment //[ENCH]
  ]).SetUnordered
    .SetFormIDBase($40);

  AddGroupOrder(GMST);
  AddGroupOrder(GLOB);
  AddGroupOrder(CLAS);
  AddGroupOrder(FACT);
  AddGroupOrder(RACE);
  AddGroupOrder(SOUN);
  AddGroupOrder(SKIL);
  AddGroupOrder(MGEF);
  AddGroupOrder(SCPT);
  AddGroupOrder(REGN);
  AddGroupOrder(SSCR);
  AddGroupOrder(BSGN);
  AddGroupOrder(LTEX);
  AddGroupOrder(STAT);
  AddGroupOrder(DOOR);
  AddGroupOrder(MISC);
  AddGroupOrder(WEAP);
  AddGroupOrder(CONT);
  AddGroupOrder(SPEL);
  AddGroupOrder(CREA);
  AddGroupOrder(BODY);
  AddGroupOrder(LIGH);
  AddGroupOrder(ENCH);
  AddGroupOrder(NPC_);
  AddGroupOrder(ARMO);
  AddGroupOrder(CLOT);
  AddGroupOrder(REPA);
  AddGroupOrder(ACTI);
  AddGroupOrder(APPA);
  AddGroupOrder(LOCK);
  AddGroupOrder(PROB);
  AddGroupOrder(INGR);
  AddGroupOrder(BOOK);
  AddGroupOrder(ALCH);
  AddGroupOrder(LEVI);
  AddGroupOrder(LEVC);
  AddGroupOrder(CELL);
  AddGroupOrder(LAND);
  AddGroupOrder(PGRD);
  AddGroupOrder(SNDG);
  AddGroupOrder(DIAL);
  AddGroupOrder(INFO);
  for var lEntry in gdRecordDefs do begin
    var lDef := lEntry.rdeDef;
    if lDef.KnownSubRecordMemberIndex[ksrDeleted] < 0 then
      Continue;
    var lKept: TArray<string> := nil;
    for var lLine in wbKeptWhenDeleted do
      if lLine.StartsWith(string(lEntry.rdeSignature) + ' ') then
        lKept := lLine.Substring(5).Split([' ']);
    for var i := 0 to Pred(lDef.MemberCount) do begin
      var lMember := lDef.Members[i];
      var lKeep := (lKept = nil) and (i = lDef.KnownSubRecordMemberIndex[ksrEditorID]);
      for var lSignature in lKept do
        if string(lMember.DefaultSignature) = lSignature then
          lKeep := True;
      if lKeep then
        lMember.IncludeFlagNoClone(dfKeptWhenDeleted);
    end;
  end;
  gdNexusModsUrl := 'https://www.nexusmods.com/morrowind/mods/54508';
  gdHEDRVersion := 1.30;
  gdHardcodedRangeAdmitted := True;
end;

{ TwbSaveDefTES3 }

const
  cSaveFormIDBase = $FF;

function wbSaveFormID(const aMainRecord: IwbMainRecord; const aKey: string): TwbFormID;
begin
  Result := aMainRecord.ContextObj.FormIDFromIdentity(cSaveFormIDBase, cSaveFormIDBase, string(aMainRecord.Signature) + ':' + aKey);
end;

function wbSaveSingletonFormID(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean;
begin
  aFormID := wbSaveFormID(aMainRecord, '');
  Result := True;
end;

function wbSaveNameFormID(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean;
begin
  Result := True;
  aFormID := TwbFormID.Null;
  var lName := aMainRecord.RecordBySignature[NAME];
  if not Assigned(lName) then
    Exit;
  var lNameText := lName.EditValue;
  if lNameText <> '' then
    aFormID := wbSaveFormID(aMainRecord, lNameText);
end;

function wbSaveNameIndexFormID(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean;
begin
  Result := True;
  aFormID := TwbFormID.Null;
  var lName := aMainRecord.RecordBySignature[NAME];
  var lIndex := aMainRecord.RecordBySignature[INDX];
  if not (Assigned(lName) and Assigned(lIndex)) then
    Exit;
  var lNameText := lName.EditValue;
  var lIndexText := lIndex.EditValue;
  if (lNameText <> '') and (lIndexText <> '') then
    aFormID := wbSaveFormID(aMainRecord, lNameText + ':' + lIndexText);
end;

function wbSaveNPCFormID(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean;
begin
  Result := True;
  aFormID := TwbFormID.Null;
  var lName := aMainRecord.RecordBySignature[NAME];
  var lData := aMainRecord.RecordBySignature[NPDT];
  if not (Assigned(lName) and Assigned(lData)) then
    Exit;
  var lIndex := lData.ElementByName['Index'];
  if not Assigned(lIndex) then
    Exit;
  var lNameText := lName.EditValue;
  var lIndexText := lIndex.EditValue;
  if (lNameText <> '') and (lIndexText <> '') then
    aFormID := wbSaveFormID(aMainRecord, lNameText + ':' + lIndexText);
end;

function wbSaveNoIdentity(aHasGrid: Boolean; const aGrid: TwbGridCell; aHasEditorID: Boolean; const aEditorID: string;
  out aIdentity: string): Boolean;
begin
  aIdentity := '';
  Result := False;
end;

class function TwbSaveDefTES3.IsRecordStream: Boolean;
begin
  Result := True;
end;

procedure TwbSaveDefTES3.Define;

  function Inventory: IwbRecordMemberDef;
  begin
    Result :=
      wbRArray('Inventory',
        wbRStruct('Item', [
          wbStruct(NPCO, 'Item Entry', [
            wbInteger('Count', itS32),
            wbNameReference('Item', [ALCH, APPA, ARMO, BOOK, CLOT, INGR, LEVI, LIGH, LOCK, MISC, PROB, REPA, WEAP], [], 32, True)
          ]),
          wbRArray('Stacks',
            wbRStruct('Stack', [
              wbInteger(XIDX, 'Stack Index', itU32),
              wbScript,
              wbStruct(SLCS, 'Local Variable Counts', [
                wbInteger('Shorts', itS32),
                wbInteger('Longs', itS32),
                wbInteger('Floats', itS32)
              ]),
              wbByteArray(SLSD, 'Shorts'),
              wbByteArray(SLLD, 'Longs'),
              wbByteArray(SLFD, 'Floats'),
              wbNameReference(XSOL, 'Soul', [CREA]),
              wbFloat(XCHG, 'Enchantment Charge'),
              wbInteger(XHLT, 'Charge', itS32)
            ]))
        ])).SetSummaryName('Items');
  end;

  function EquippedItems: IwbRecordMemberDef;
  begin
    Result :=
      wbRArray('Equipped Items',
        wbStruct(WIDX, 'Equipped Item', [
          wbInteger('Item Index', itS32),
          wbInteger('Slot', itS32)
        ]));
  end;

begin
  FileExtension := csDotEss;
  FileMagic := 'TES3';

  var lGameDef := sdGameDef as TwbGameDefTES3;
  var lSaveRecordFlags := wbFlags(wbFlagsList([10, 'Persistent']));

  RegisterRecordDef(TES3, 'Save File Header', nil, [
    wbStruct(HEDR, 'Header', [
      wbFloat('Version', cpNormal, False, 1, 2),
      wbInteger('Record Flags', itU32,
        wbFlags(wbSparseFlags([
        0, 'ESM',
        5, 'Save'
        ], False, 6))),
      wbStringForward('Author', 32),
      wbString('Description', 256),
      wbInteger('Number of Records', itU32)
    ]).SetRequired,
    wbRArray('Master Files',
      wbRStruct('Master File', [
        wbStringForward(MAST, 'Filename').SetRequired,
        wbInteger(DATA, 'Master Size', itU64, nil, cpIgnore, True)
    ])),
    wbStruct(GMDT, 'Game Data', [
      wbFloat('Current Health'),
      wbFloat('Maximum Health'),
      wbFloat('Hour'),
      wbByteArray('Unknown', 12),
      wbStringForward('Current Cell', 64),
      wbByteArray('Unknown', 4),
      wbStringForward('Player Name', 32)
    ]),
    wbByteArray(SCRD, 'Screenshot Data'),
    wbByteArray(SCRS, 'Screenshot')
  ], cpNormal, True)
    .SetGetFormIDCallback(function(const aMainRecord: IwbMainRecord; out aFormID: TwbFormID): Boolean begin
       Result := True;
       aFormID := TwbFormID.Null;
     end);

  RegisterRecordDef(QUES, 'Quest State', @wbKnownSubRecordSignaturesNoFNAM, [
    wbStringForward(NAME, 'Journal Topic').SetRequired,
    wbRArray('Journal Entries', wbStringForward(DATA, 'Journal Entry'))
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveNameFormID)
    .SetIdentityCallback(wbSaveNoIdentity);

  RegisterRecordDef(JOUR, 'Journal', @wbKnownSubRecordSignaturesNone, [
    wbString(NAME, 'Text')
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveSingletonFormID);

  RegisterRecordDef(CREC, 'Creature State', @wbKnownSubRecordSignaturesNoFNAM, [
    wbStringForward(NAME, 'Creature').SetRequired,
    wbInteger(INDX, 'Index', itS32),
    wbFloat(XSCL, 'Scale', cpNormal, False, 1, 2),
    lGameDef.wbPackages,
    Inventory,
    EquippedItems
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveNameIndexFormID)
    .SetIdentityCallback(wbSaveNoIdentity);

  RegisterRecordDef(NPCC, 'NPC State', @wbKnownSubRecordSignaturesNoFNAM, [
    wbStringForward(NAME, 'NPC').SetRequired,
    wbStruct(NPDT, 'Data', [
      wbInteger('Disposition', itU8),
      wbByteArray('Unknown', 1),
      wbInteger('Reputation', itU8),
      wbByteArray('Unknown', 1),
      wbInteger('Index', itS32)
    ]),
    lGameDef.wbPackages,
    Inventory,
    EquippedItems
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveNPCFormID)
    .SetIdentityCallback(wbSaveNoIdentity);

  RegisterRecordDef(CNTC, 'Container State', @wbKnownSubRecordSignaturesNoFNAM, [
    wbStringForward(NAME, 'Container').SetRequired,
    wbInteger(INDX, 'Index', itS32),
    Inventory,
    EquippedItems
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveNameIndexFormID)
    .SetIdentityCallback(wbSaveNoIdentity);

  RegisterRecordDef(STLN, 'Stolen Item', @wbKnownSubRecordSignaturesNoFNAM, [
    wbStringForward(NAME, 'Item').SetRequired,
    wbRArray('Owners',
      wbRUnion('Owner', [
        wbNameReference(FNAM, 'Faction', [FACT]),
        wbNameReference(ONAM, 'Owner', [NPC_])
      ]))
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveNameFormID)
    .SetIdentityCallback(wbSaveNoIdentity);

  RegisterRecordDef(KLST, 'Kill Counts', @wbKnownSubRecordSignaturesNone, [
    wbRArray('Kills',
      wbRStruct('Kill', [
        wbNameReference(KNAM, 'Creature or NPC', [CREA, NPC_]),
        wbInteger(CNAM, 'Count', itS32)
      ])),
    wbInteger(INTV, 'Werewolf Kills', itS32)
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveSingletonFormID);

  RegisterRecordDef(PROJ, 'Projectiles', @wbKnownSubRecordSignaturesNone, [
    wbRArray('Projectiles',
      wbStruct(PNAM, 'Projectile', [
        wbFloat('Attack Strength'),
        wbFloat('Speed'),
        wbByteArray('Unknown', 8),
        wbFloat('Flight Time'),
        wbInteger('Spell Index', itS32),
        wbByteArray('Unknown', 4),
        lGameDef.wbVec3('Velocity'),
        lGameDef.wbVec3('Position'),
        wbByteArray('Unknown', 36),
        wbStringForward('Actor', 32),
        wbNameReference('Arrow', [WEAP], 32),
        wbNameReference('Bow', [WEAP], 32)
      ]))
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveSingletonFormID);

  RegisterRecordDef(FMAP, 'World Map', @wbKnownSubRecordSignaturesNone, [
    wbStruct(MAPH, 'Map Header', [
      wbInteger('Size', itU32),
      wbInteger('Value', itU32)
    ]),
    wbByteArray(MAPD, 'Map Data')
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveSingletonFormID);

  RegisterRecordDef(GAME, 'Game State', @wbKnownSubRecordSignaturesNone, [
    wbStruct(GMDT, 'Game Data', [
      wbStringForward('Current Cell', 64),
      lGameDef.wbByteColors('Fog Color'),
      wbFloat('Fog Density'),
      wbInteger('Current Weather', itS32),
      wbInteger('Next Weather', itS32),
      wbInteger('Weather Transition', itU8),
      wbByteArray('Unknown', 3),
      wbFloat('Time of Next Transition'),
      wbInteger('Masser Phase', itU8),
      wbByteArray('Unknown', 3),
      wbInteger('Secunda Phase', itU8),
      wbByteArray('Unknown', 3)
    ]).SetOptionalFrom(10)
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveSingletonFormID);

  RegisterRecordDef(PCDT, 'Player Data', @wbKnownSubRecordSignaturesNone, [
    wbRArray('Known Topics', wbStringForward(DNAM, 'Topic')),
    wbStringForward(MNAM, 'Mark Cell'),
    wbStruct(PNAM, 'Player State', [
      wbInteger('Player Flags', itU32,
        wbFlags(wbSparseFlags([
        0, 'View Switch Disabled',
        2, 'Controls Disabled',
        4, 'Sleeping',
        6, 'Waiting',
        7, 'Weapon Drawn',
        8, 'Spell Drawn',
        9, 'In Jail',
        12, 'Jumping Disabled',
        13, 'Looking Disabled',
        14, 'Vanity Mode Disabled',
        15, 'Weapon Drawing Disabled',
        16, 'Spell Drawing Disabled',
        17, 'Third Person',
        18, 'Teleporting Disabled',
        19, 'Levitation Disabled'
        ], False, 20))),
      wbInteger('Level Progress', itU32),
      wbArray('Skill Progress', wbFloat('Skill'), 27),
      wbArray('Skill Increases', wbInteger('Attribute', itU8), 8),
      wbInteger('Telekinesis Range Bonus', itS32),
      wbFloat('Vision Bonus'),
      wbInteger('Detect Key Magnitude', itS32),
      wbInteger('Detect Enchantment Magnitude', itS32),
      wbInteger('Detect Animal Magnitude', itS32),
      wbStruct('Mark Location', [
        lGameDef.wbVec3('Position'),
        wbFloat('Rotation Z'),
        wbInteger('Cell X', itS32),
        wbInteger('Cell Y', itS32)
      ]),
      wbByteArray('Unknown', 4),
      wbArray('Vertical Rotation', wbFloat('Value'), 9),
      wbArray('Specialization Increases', wbInteger('Specialization', itU8), 3),
      wbByteArray('Unknown', 1)
    ]),
    wbByteArray(SNAM, 'Unknown'),
    wbByteArray(NAM9, 'Unknown'),
    wbStruct(RNAM, 'Resting', [
      wbInteger('Hours Left', itS32),
      lGameDef.wbVec3('Position')
    ]),
    wbInteger(CNAM, 'Bounty', itS32),
    wbNameReference(BNAM, 'Birthsign', [BSGN]),
    wbByteArray(NAM0, 'Unknown'),
    wbByteArray(NAM1, 'Unknown'),
    wbByteArray(NAM2, 'Unknown'),
    wbByteArray(NAM3, 'Unknown'),
    wbStruct(ENAM, 'Last Exterior Cell', [
      wbInteger('X', itS32),
      wbInteger('Y', itS32)
    ]),
    wbByteArray(LNAM, 'Unknown'),
    wbRArray('Factions',
      wbStruct(FNAM, 'Faction', [
        wbInteger('Rank', itU8),
        wbByteArray('Unknown', 3),
        wbInteger('Reputation', itS32),
        wbInteger('Flags', itU8, wbFlags(['Unknown 0', 'Expelled'])),
        wbByteArray('Unknown', 3),
        wbNameReference('Faction', [FACT], 32)
      ])),
    wbStruct(AADT, 'Attack Animation', [
      wbInteger('Animation Group', itS32),
      wbByteArray('Unknown', 40)
    ]),
    wbByteArray(KNAM, 'Quick Keys'),
    wbByteArray(ANIS, 'Animation State'),
    wbByteArray(WERE, 'Werewolf Data')
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveSingletonFormID);

  RegisterRecordDef(SPLM, 'Active Spells', @wbKnownSubRecordSignaturesNone, [
    wbRArray('Active Spells',
      wbRStruct('Active Spell', [
        wbInteger(NAME, 'Index', itS32),
        wbStruct(SPDT, 'Spell Data', [
          wbInteger('Type', itS32, wbEnum([], [
            1, 'Spell',
            2, 'Enchantment',
            3, 'Potion'
          ])),
          wbNameReference('Spell', [SPEL, ENCH, ALCH], 32),
          wbByteArray('Unknown', 16),
          wbStringForward('Caster', 32),
          wbStringForward('Source', 32),
          wbByteArray('Unknown', 44)
        ]),
        wbStringForward(TNAM, 'Target'),
        wbRArray('Effects',
          wbRStruct('Effect', [
            wbStruct(NPDT, 'Effect Data', [
              wbStringForward('Affected Actor', 32),
              wbByteArray('Unknown', 8),
              wbInteger('Magnitude', itS32),
              wbFloat('Seconds Active'),
              wbByteArray('Unknown', 8)
            ]),
            wbRArray('Items',
              wbStruct(INAM, 'Item', [
                wbInteger('Unknown', itS32),
                wbByteArray('Unknown', 1),
                wbStringForward('Item', 35)
              ])),
            wbStruct(CNAM, 'Summoned Actor', [
              wbInteger('Unknown', itS32),
              wbStringForward('Actor', 32)
            ]),
            wbInteger(VNAM, 'Unknown', itS32),
            wbInteger(NAM0, 'Unknown', itU8)
          ])),
        wbInteger(XNAM, 'Unknown', itU8)
      ]))
  ], cpNormal, False, False, lSaveRecordFlags).SetFormIDBase(cSaveFormIDBase)
    .SetGetFormIDCallback(wbSaveSingletonFormID);
  var lLocals: TArray<IwbRecordMemberDef> := [
    wbStruct(SLCS, 'Local Variable Counts', [
      wbInteger('Shorts', itS32),
      wbInteger('Longs', itS32),
      wbInteger('Floats', itS32)
    ]),
    wbByteArray(SLSD, 'Shorts'),
    wbByteArray(SLLD, 'Longs'),
    wbByteArray(SLFD, 'Floats')
  ];

  RegisterSaveForm(CELL, [], [wbCellDataDef(clpFlags in lGameDef.DefineOptions.Collapse, True)], [
    wbRArray('Fog of War', wbByteArray(NAM8, 'Fog of War'))
  ], [], False);

  RegisterSaveForm(REFR, [], [wbReferenceBaseObject(wbSavedActorBase).IncludeFlag(dfInNewRecord)], [
    wbInteger(ACTN, 'Activation Flags', itU32,
      wbFlags(wbSparseFlags([
      0, 'Use Enabled',
      1, 'On Activate',
      4, 'On Death',
      5, 'On Knockout',
      6, 'On Murder',
      8, 'Door Opening',
      9, 'Door Closing',
      10, 'Door Jammed Opening',
      11, 'Door Jammed Closing'
      ], False, 12))),
    wbByteArray(STPR, 'Unknown'),
    wbByteArray(MNAM, 'Unknown'),
    wbStruct(ACDT, 'Actor Data', [
      wbByteArray('Unknown', 12),
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
        2, 'Talked To Player',
        8, 'Attacked',
        9, 'Unknown 9',
        11, 'Unknown 11',
        12, 'Unknown 12'
        ], False, 13))),
      wbFloat('Breath Meter'),
      wbByteArray('Unknown', 20),
      wbStruct('Dynamic Stats', [
        wbStruct('Health', [
          wbFloat('Current'),
          wbFloat('Base')
        ]),
        wbStruct('Fatigue', [
          wbFloat('Current'),
          wbFloat('Base')
        ]),
        wbStruct('Magicka', [
          wbFloat('Current'),
          wbFloat('Base')
        ])
      ]),
      wbByteArray('Unknown', 16),
      wbArray('Attributes', wbStruct('Attribute', [
        wbFloat('Current'),
        wbFloat('Base')
      ]), 8),
      wbArray('Magic Effects', wbFloat('Effect'), 27),
      wbByteArray('Unknown', 4),
      wbInteger('Gold Pool', itU32),
      wbInteger('Countdown', itU8),
      wbByteArray('Unknown', 3)
    ]),
    wbStruct(ACSC, 'Actor State', [
      wbByteArray('Unknown', 17),
      wbInteger('Flags', itU8, wbFlags(wbSparseFlags([0, 'Unknown 0', 1, 'Dead', 4, 'Unknown 4'], False, 5))),
      wbByteArray('Unknown', 22),
      wbInteger('Corpse Clear Countdown', itU8),
      wbByteArray('Unknown', 71)
    ]),
    wbByteArray(ACSL, 'Unknown', 112),
    wbStringForward(CSTN, 'Unknown'),
    wbStringForward(LSTN, 'Unknown'),
    wbStringForward(CSHN, 'Unknown'),
    wbStringForward(LSHN, 'Unknown'),
    wbRArray('Targets', wbStringForward(TGTN, 'Target')),
    wbRArray('Fight Targets', wbStringForward(FGTN, 'Fight Target')),
    wbByteArray(AADT, 'Unknown', 44),
    wbByteArray(PRDT, 'Unknown'),
    wbByteArray(PWPC, 'Unknown'),
    wbByteArray(PWPS, 'Unknown'),
    wbNameReference(WNAM, 'Selected Spell', [SPEL, ENCH]),
    wbNameReference(XNAM, 'Selected Enchanted Item', [ARMO, BOOK, CLOT, WEAP]),
    wbByteArray(YNAM, 'Unknown', 4),
    wbRArray('Used Powers', wbStruct(APUD, 'Used Power', [
      wbNameReference('Power', [SPEL], 32),
      wbDouble('Timestamp')
    ])),
    wbArray(CHRD, 'Skills', wbStruct('Skill', [
      wbInteger('Base', itS32),
      wbInteger('Current', itS32)
    ]), 27),
    wbArray(CRED, 'Combat Stats', wbStruct('Stat', [
      wbInteger('Base', itS32),
      wbInteger('Modified', itS32)
    ]), 3),
    wbScript,
    lLocals[0],
    lLocals[1],
    lLocals[2],
    lLocals[3],
    wbInteger(ND3D, 'Unknown', itU8),
    wbStruct(ANIS, 'Animation State', [
      wbInteger('Group Index', itU8),
      wbByteArray('Unknown', 3),
      wbFloat('Time')
    ]),
    wbInteger(LVCR, 'Unknown', itU8),
    wbInteger(ZNAM, 'Enabled', itU8, wbBoolEnum),
    lGameDef.wbVec3PosRot(DATA, 'Earlier Reference Data')
  ], [DATA], True);

  RegisterSaveForm(SCPT, [], [], [
    wbScript,
    lLocals[0],
    lLocals[1],
    lLocals[2],
    lLocals[3],
    wbInteger(RNAM, 'Targeted Reference', itU32, wbFRMRToString)
  ], [], False);

  RegisterSaveForm(DIAL, [DATA], [], [
    wbInteger(XIDX, 'Journal Index', itS32)
  ], [], False);

  RegisterSaveForm(INFO, [PNAM, NNAM, DATA], [], [
    wbStringForward(ACDT, 'Speaker')
  ], [], False);

  RegisterSaveForm(REGN, [], [], [
    wbByteArray(WNAM, 'Unknown', 4)
  ], [], False);
end;

initialization
  wbRegisterGameDef([gmTES3], TwbGameDefTES3);
  wbRegisterSaveDefs([gmTES3], TwbSaveDefTES3, nil);
end.
