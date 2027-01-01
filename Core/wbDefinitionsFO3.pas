{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbDefinitionsFO3;

{$I wbDefines.inc}

interface

uses
  wbDefinitionsCommon,
  wbInterface;

type
  TwbGameDefFO3 = class(TwbGameDefCommon)
  private
    wbConditionParameters: array of IwbValueDef;
    wbConditionVATSValueParameters: array of IwbValueDef;
    wbConditionBaseObjects: TwbSignatures;

    wbFormTypeEnum: IwbEnumDef;
    wbMiscStatEnum: IwbEnumDef;
    wbObjectTypeEnum: IwbEnumDef;
    wbPlayerActionEnum: IwbEnumDef;
    wbSkillEnum: IwbEnumDef;
    wbSoundLevelEnum: IwbEnumDef;
    wbVatsActionEnum: IwbEnumDef;
    wbVatsValueFunctionEnum: IwbEnumDef;
    wbWeaponAnimTypeEnum: IwbEnumDef;

    wbActorValue: IwbIntegerDef;

    wbAIDT: IwbRecordMemberDef;
    wbBIPL: IwbRecordMemberDef;
    wbBMDT: IwbRecordMemberDef;
    wbCNTOs: IwbRecordMemberDef;
    wbCOED: IwbRecordMemberDef;
    wbConditions: IwbRecordMemberDef;
    wbDESC: IwbRecordMemberDef;
    wbDESCReq: IwbRecordMemberDef;
    wbDEST: IwbRecordMemberDef;
    wbDODT: IwbRecordMemberDef;
    wbEDID: IwbRecordMemberDef;
    wbEDIDReq: IwbRecordMemberDef;
    wbEDIDReqKC: IwbRecordMemberDef;
    wbEffects: IwbRecordMemberDef;
    wbEffectsReq: IwbRecordMemberDef;
    wbEFID: IwbRecordMemberDef;
    wbEFIT: IwbRecordMemberDef;
    wbEmbeddedScript: IwbRecordMemberDef;
    wbEmbeddedScriptReq: IwbRecordMemberDef;
    wbETYP: IwbRecordMemberDef;
    wbETYPReq: IwbRecordMemberDef;
    wbFULL: IwbSubRecordDef;
    wbFULLReq: IwbRecordMemberDef;
    wbICON: IwbRecordMemberDef;
    wbICONReq: IwbRecordMemberDef;
    wbMODD: IwbRecordMemberDef;
    wbMODS: IwbRecordMemberDef;
    wbMOSD: IwbRecordMemberDef;
    wbMO2S: IwbRecordMemberDef;
    wbMO3S: IwbRecordMemberDef;
    wbMO4S: IwbRecordMemberDef;
    wbREPL: IwbRecordMemberDef;
    wbSCHRReq: IwbRecordMemberDef;
    wbSCRI: IwbRecordMemberDef;
    wbSCROs: IwbRecordMemberDef;
    wbSLSD: IwbRecordMemberDef;
    wbSPLOs: IwbRecordMemberDef;
    wbXESP: IwbRecordMemberDef;
    wbXLCM: IwbRecordMemberDef;
    wbXSCL: IwbRecordMemberDef;
    wbYNAM: IwbRecordMemberDef;
    wbZNAM: IwbRecordMemberDef;
  protected
    function EPFDActorValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
    function EPFDActorValueToInt(const aString: string; const aElement: IwbElement): Int64;

    function wbGenericModel(aRequired: Boolean = False; aDontShow: TwbDontShowCallback = nil): IwbRecordMemberDef;

    procedure Define; override; final;
  end;

implementation

uses
  System.Classes,
  System.Math,
  System.SysUtils,
  System.Variants,

  wbDefinitionsSignatures,
  wbHelpers;

type
  TConditionParameterType = (
    //Misc
	  {1}  ptNone,
    {2}  ptInteger,
	  {3}  ptQuestStage,
    {4}  ptVariableName,
	  {5}  ptVATSValueParam,

	  //Enums
	  {6}  ptActorValue,        //wbActorValueEnum
	  {7}  ptAlignment,         //wbAlignmentEnum
	  {8}  ptAxis,              //wbAxisEnum
	  {9}  ptBodyLocation,      //wbBodyLocationEnum
	  {10} ptCreatureType,      //wbCreatureTypeEnum
	  {11} ptCrimeType,         //wbCrimeTypeEnum
	  {12} ptCriticalStage,     //wbCriticalStageEnum
	  {13} ptEquipType,         //wbEquipTypeEnum
	  {14} ptFormType,          //wbFormTypeEnum
	  {15} ptMenuMode,          //wbMenuModeEnum
	  {16} ptMiscStat,          //wbMiscStatEnum
	  {17} ptPlayerAction,      //PlayerActionEnum
    {18} ptSex,               //wbSexEnum
	  {19} ptVATSValueFunction, //wbVATSValueFunctionEnum

    //FormIDs
	  {20} ptActor,           //ACHR, ACRE
	  {21} ptActorBase,       //NPC_, CREA
	  {22} ptBaseEffect,      //MGEF
    {23} ptBaseObject,      //ACTI, ALCH, AMMO, ARMA, ARMO, ASPC, BOOK, CONT, CREA, DOOR, FLST, FURN, GRAS, IDLM, KEYM, LIGH, LVLC, LVLN, MISC, MSTT, NOTE, NPC_, PROJ, PWAT, SCOL, SOUN, STAT, TACT, TERM, TREE, WEAP
	  {24} ptCell,            //CELL
	  {25} ptClass,           //CLAS
	  {26} ptEffectItem,      //SPEL
	  {27} ptEncounterZone,   //ECZN
	  {28} ptFaction,         //FACT
	  {29} ptFormList,        //FLST
	  {30} ptFurniture,       //FLST, FURN
	  {31} ptGlobal,          //GLOB
	  {32} ptIdleForm,        //IDLE
	  {33} ptInventoryObject, //ALCH, AMMO, ARMA, ARMO, BOOK, KEYM, MISC, NOTE, WEAP
	  {34} ptNote,            //NOTE
	  {35} ptOwner,           //FACT, NPC_
	  {36} ptPackage,         //PACK
	  {37} ptPerk,            //PERK
	  {38} ptQuest,           //QUST
	  {39} ptRace,            //RACE
	  {40} ptReference,       //ACHR, ACRE, PGRE, REFR
    {41} ptVoiceType,       //VTYP
    {42} ptWeapon,          //WEAP
    {43} ptWeather,         //WTHR
    {44} ptWorldspace       //WRLD
  );

  PConditionFunction = ^TConditionFunction;
  TConditionFunction = record
    Index: Integer;
    Name: string;
    ParamType1: TConditionParameterType;
    ParamType2: TConditionParameterType;
  end;

const
  wbConditionFunctions : array[0..271] of TConditionFunction = (
    // Added by Fallout 3
    (Index:   1; Name: 'GetDistance'; ParamType1: ptReference),
    (Index:   5; Name: 'GetLocked'),
    (Index:   6; Name: 'GetPos'; ParamType1: ptAxis),
    (Index:   8; Name: 'GetAngle'; ParamType1: ptAxis),
    (Index:  10; Name: 'GetStartingPos'; ParamType1: ptAxis),
    (Index:  11; Name: 'GetStartingAngle'; ParamType1: ptAxis),
    (Index:  12; Name: 'GetSecondsPassed'),
    (Index:  14; Name: 'GetActorValue'; ParamType1: ptActorValue),
    (Index:  18; Name: 'GetCurrentTime'),
    (Index:  24; Name: 'GetScale'),
    (Index:  25; Name: 'IsMoving'),
    (Index:  26; Name: 'IsTurning'),
    (Index:  27; Name: 'GetLineOfSight'; ParamType1: ptReference),
    (Index:  32; Name: 'GetInSameCell'; ParamType1: ptReference),
    (Index:  35; Name: 'GetDisabled'),
    (Index:  36; Name: 'MenuMode'; ParamType1: ptMenuMode),
    (Index:  39; Name: 'GetDisease'),
    (Index:  40; Name: 'GetVampire'),
    (Index:  41; Name: 'GetClothingValue'),
    (Index:  42; Name: 'SameFaction'; ParamType1: ptActor),
    (Index:  43; Name: 'SameRace'; ParamType1: ptActor),
    (Index:  44; Name: 'SameSex'; ParamType1: ptActor),
    (Index:  45; Name: 'GetDetected'; ParamType1: ptActor),
    (Index:  46; Name: 'GetDead'),
    (Index:  47; Name: 'GetItemCount'; ParamType1: ptInventoryObject),
    (Index:  48; Name: 'GetGold'),
    (Index:  49; Name: 'GetSleeping'),
    (Index:  50; Name: 'GetTalkedToPC'),
    (Index:  53; Name: 'GetScriptVariable'; ParamType1: ptReference; ParamType2: ptVariableName),
    (Index:  56; Name: 'GetQuestRunning'; ParamType1: ptQuest),
    (Index:  58; Name: 'GetStage'; ParamType1: ptQuest),
    (Index:  59; Name: 'GetStageDone'; ParamType1: ptQuest; ParamType2: ptQuestStage),
    (Index:  60; Name: 'GetFactionRankDifference'; ParamType1: ptFaction; ParamType2: ptActor),
    (Index:  61; Name: 'GetAlarmed'),
    (Index:  62; Name: 'IsRaining'),
    (Index:  63; Name: 'GetAttacked'),
    (Index:  64; Name: 'GetIsCreature'),
    (Index:  65; Name: 'GetLockLevel'),
    (Index:  66; Name: 'GetShouldAttack'; ParamType1: ptActor),
    (Index:  67; Name: 'GetInCell'; ParamType1: ptCell),
    (Index:  68; Name: 'GetIsClass'; ParamType1: ptClass),
    (Index:  69; Name: 'GetIsRace'; ParamType1: ptRace),
    (Index:  70; Name: 'GetIsSex'; ParamType1: ptSex),
    (Index:  71; Name: 'GetInFaction'; ParamType1: ptFaction),
    (Index:  72; Name: 'GetIsID'; ParamType1: ptBaseObject),
    (Index:  73; Name: 'GetFactionRank'; ParamType1: ptFaction),
    (Index:  74; Name: 'GetGlobalValue'; ParamType1: ptGlobal),
    (Index:  75; Name: 'IsSnowing'),
    (Index:  76; Name: 'GetDisposition'; ParamType1: ptActor),
    (Index:  77; Name: 'GetRandomPercent'),
    (Index:  79; Name: 'GetQuestVariable'; ParamType1: ptQuest; ParamType2: ptVariableName),
    (Index:  80; Name: 'GetLevel'),
    (Index:  81; Name: 'GetArmorRating'),
    (Index:  84; Name: 'GetDeadCount'; ParamType1: ptActorBase),
    (Index:  91; Name: 'GetIsAlerted'),
    (Index:  98; Name: 'GetPlayerControlsDisabled'; ParamType1: ptInteger; ParamType2: ptInteger{; ParamType3: ptInteger; ParamType4: ptInteger; ParamType5: ptInteger; ParamType6: ptInteger; ParamType7: ptInteger}),
    (Index:  99; Name: 'GetHeadingAngle'; ParamType1: ptReference),
    (Index: 101; Name: 'IsWeaponOut'),
    (Index: 102; Name: 'IsTorchOut'),
    (Index: 103; Name: 'IsShieldOut'),
    (Index: 106; Name: 'IsFacingUp'),
    (Index: 107; Name: 'GetKnockedState'),
    (Index: 108; Name: 'GetWeaponAnimType'),
    (Index: 109; Name: 'IsWeaponSkillType'; ParamType1: ptActorValue),
    (Index: 110; Name: 'GetCurrentAIPackage'),
    (Index: 111; Name: 'IsWaiting'),
    (Index: 112; Name: 'IsIdlePlaying'),
    (Index: 116; Name: 'GetMinorCrimeCount'),
    (Index: 117; Name: 'GetMajorCrimeCount'),
    (Index: 118; Name: 'GetActorAggroRadiusViolated'),
    (Index: 122; Name: 'GetCrime'; ParamType1: ptActor; ParamType2: ptCrimeType),
    (Index: 123; Name: 'IsGreetingPlayer'),
    (Index: 125; Name: 'IsGuard'),
    (Index: 127; Name: 'HasBeenEaten'),
    (Index: 128; Name: 'GetFatiguePercentage'),
    (Index: 129; Name: 'GetPCIsClass'; ParamType1: ptClass),
    (Index: 130; Name: 'GetPCIsRace'; ParamType1: ptRace),
    (Index: 131; Name: 'GetPCIsSex'; ParamType1: ptSex),
    (Index: 132; Name: 'GetPCInFaction'; ParamType1: ptFaction),
    (Index: 133; Name: 'SameFactionAsPC'),
    (Index: 134; Name: 'SameRaceAsPC'),
    (Index: 135; Name: 'SameSexAsPC'),
    (Index: 136; Name: 'GetIsReference'; ParamType1: ptReference),
    (Index: 141; Name: 'IsTalking'),
    (Index: 142; Name: 'GetWalkSpeed'),
    (Index: 143; Name: 'GetCurrentAIProcedure'),
    (Index: 144; Name: 'GetTrespassWarningLevel'),
    (Index: 145; Name: 'IsTrespassing'),
    (Index: 146; Name: 'IsInMyOwnedCell'),
    (Index: 147; Name: 'GetWindSpeed'),
    (Index: 148; Name: 'GetCurrentWeatherPercent'),
    (Index: 149; Name: 'GetIsCurrentWeather'; ParamType1: ptWeather),
    (Index: 150; Name: 'IsContinuingPackagePCNear'),
    (Index: 153; Name: 'CanHaveFlames'),
    (Index: 154; Name: 'HasFlames'),
    (Index: 157; Name: 'GetOpenState'),
    (Index: 159; Name: 'GetSitting'),
    (Index: 160; Name: 'GetFurnitureMarkerID'),
    (Index: 161; Name: 'GetIsCurrentPackage'; ParamType1: ptPackage),
    (Index: 162; Name: 'IsCurrentFurnitureRef'; ParamType1: ptReference),
    (Index: 163; Name: 'IsCurrentFurnitureObj'; ParamType1: ptFurniture),
    (Index: 170; Name: 'GetDayOfWeek'),
    (Index: 172; Name: 'GetTalkedToPCParam'; ParamType1: ptActor),
    (Index: 175; Name: 'IsPCSleeping'),
    (Index: 176; Name: 'IsPCAMurderer'),
    (Index: 180; Name: 'GetDetectionLevel'; ParamType1: ptActor),
    (Index: 182; Name: 'GetEquipped'; ParamType1: ptInventoryObject),
    (Index: 185; Name: 'IsSwimming'),
    (Index: 190; Name: 'GetAmountSoldStolen'),
    (Index: 192; Name: 'GetIgnoreCrime'),
    (Index: 193; Name: 'GetPCExpelled'; ParamType1: ptFaction),
    (Index: 195; Name: 'GetPCFactionMurder'; ParamType1: ptFaction),
    (Index: 197; Name: 'GetPCEnemyofFaction'; ParamType1: ptFaction),
    (Index: 199; Name: 'GetPCFactionAttack'; ParamType1: ptFaction),
    (Index: 203; Name: 'GetDestroyed'),
    (Index: 214; Name: 'HasMagicEffect'; ParamType1: ptBaseEffect),
    (Index: 215; Name: 'GetDefaultOpen'),
    (Index: 219; Name: 'GetAnimAction'),
    (Index: 223; Name: 'IsSpellTarget'; ParamType1: ptEffectItem),
    (Index: 224; Name: 'GetVATSMode'),
    (Index: 225; Name: 'GetPersuasionNumber'),
    (Index: 226; Name: 'GetSandman'),
    (Index: 227; Name: 'GetCannibal'),
    (Index: 228; Name: 'GetIsClassDefault'; ParamType1: ptClass),
    (Index: 229; Name: 'GetClassDefaultMatch'),
    (Index: 230; Name: 'GetInCellParam'; ParamType1: ptCell; ParamType2: ptReference),
    (Index: 235; Name: 'GetVatsTargetHeight'),
    (Index: 237; Name: 'GetIsGhost'),
    (Index: 242; Name: 'GetUnconscious'),
    (Index: 244; Name: 'GetRestrained'),
    (Index: 246; Name: 'GetIsUsedItem'; ParamType1: ptBaseObject),
    (Index: 247; Name: 'GetIsUsedItemType'; ParamType1: ptFormType),
    (Index: 254; Name: 'GetIsPlayableRace'),
    (Index: 255; Name: 'GetOffersServicesNow'),
    (Index: 258; Name: 'GetUsedItemLevel'),
    (Index: 259; Name: 'GetUsedItemActivate'),
    (Index: 264; Name: 'GetBarterGold'),
    (Index: 265; Name: 'IsTimePassing'),
    (Index: 266; Name: 'IsPleasant'),
    (Index: 267; Name: 'IsCloudy'),
    (Index: 274; Name: 'GetArmorRatingUpperBody'),
    (Index: 277; Name: 'GetBaseActorValue'; ParamType1: ptActorValue),
    (Index: 278; Name: 'IsOwner'; ParamType1: ptOwner),
    (Index: 280; Name: 'IsCellOwner'; ParamType1: ptCell; ParamType2: ptOwner),
    (Index: 282; Name: 'IsHorseStolen'),
    (Index: 285; Name: 'IsLeftUp'),
    (Index: 286; Name: 'IsSneaking'),
    (Index: 287; Name: 'IsRunning'),
    (Index: 288; Name: 'GetFriendHit'),
    (Index: 289; Name: 'IsInCombat'),
    (Index: 300; Name: 'IsInInterior'),
    (Index: 304; Name: 'IsWaterObject'),
    (Index: 306; Name: 'IsActorUsingATorch'),
    (Index: 309; Name: 'IsXBox'),
    (Index: 310; Name: 'GetInWorldspace'; ParamType1: ptWorldSpace),
    (Index: 312; Name: 'GetPCMiscStat'; ParamType1: ptMiscStat),
    (Index: 313; Name: 'IsActorEvil'),
    (Index: 314; Name: 'IsActorAVictim'),
    (Index: 315; Name: 'GetTotalPersuasionNumber'),
    (Index: 318; Name: 'GetIdleDoneOnce'),
    (Index: 320; Name: 'GetNoRumors'),
    (Index: 323; Name: 'WhichServiceMenu'),
    (Index: 327; Name: 'IsRidingHorse'),
    (Index: 332; Name: 'IsInDangerousWater'),
    (Index: 338; Name: 'GetIgnoreFriendlyHits'),
    (Index: 339; Name: 'IsPlayersLastRiddenHorse'),
    (Index: 353; Name: 'IsActor'),
    (Index: 354; Name: 'IsEssential'),
    (Index: 358; Name: 'IsPlayerMovingIntoNewSpace'),
    (Index: 361; Name: 'GetTimeDead'),
    (Index: 362; Name: 'GetPlayerHasLastRiddenHorse'),
    (Index: 365; Name: 'IsChild'),
    (Index: 367; Name: 'GetLastPlayerAction'),
    (Index: 368; Name: 'IsPlayerActionActive'; ParamType1: ptPlayerAction),
    (Index: 370; Name: 'IsTalkingActivatorActor'; ParamType1: ptActor),
    (Index: 372; Name: 'IsInList'; ParamType1: ptFormList),
    (Index: 382; Name: 'GetHasNote'; ParamType1: ptNote),
    (Index: 391; Name: 'GetHitLocation'),
    (Index: 392; Name: 'IsPC1stPerson'),
    (Index: 397; Name: 'GetCauseofDeath'),
    (Index: 398; Name: 'IsLimbGone'; ParamType1: ptBodyLocation),
    (Index: 399; Name: 'IsWeaponInList'; ParamType1: ptFormList),
    (Index: 403; Name: 'HasFriendDisposition'),
    (Index: 408; Name: 'GetVATSValue'; ParamType1: ptVATSValueFunction; ParamType2: ptVATSValueParam),
    (Index: 409; Name: 'IsKiller'; ParamType1: ptActor),
    (Index: 410; Name: 'IsKillerObject'; ParamType1: ptFormList),
    (Index: 411; Name: 'GetFactionCombatReaction'; ParamType1: ptFaction; ParamType2: ptFaction),
    (Index: 415; Name: 'Exists'; ParamType1: ptReference),
    (Index: 416; Name: 'GetGroupMemberCount'),
    (Index: 417; Name: 'GetGroupTargetCount'),
    (Index: 427; Name: 'GetIsVoiceType'; ParamType1: ptVoiceType),
    (Index: 428; Name: 'GetPlantedExplosive'),
    (Index: 430; Name: 'IsActorTalkingThroughActivator'),
    (Index: 431; Name: 'GetHealthPercentage'),
    (Index: 433; Name: 'GetIsObjectType'; ParamType1: ptFormType),
    (Index: 435; Name: 'GetDialogueEmotion'),
    (Index: 436; Name: 'GetDialogueEmotionValue'),
    (Index: 438; Name: 'GetIsCreatureType'; ParamType1: ptCreatureType),
    (Index: 446; Name: 'GetInZone'; ParamType1: ptEncounterZone),
    (Index: 449; Name: 'HasPerk'; ParamType1: ptPerk),
    (Index: 450; Name: 'GetFactionRelation'; ParamType1: ptActor),
    (Index: 451; Name: 'IsLastIdlePlayed'; ParamType1: ptIdleForm),
    (Index: 454; Name: 'GetPlayerTeammate'),
    (Index: 455; Name: 'GetPlayerTeammateCount'),
    (Index: 459; Name: 'GetActorCrimePlayerEnemy'),
    (Index: 460; Name: 'GetActorFactionPlayerEnemy'),
    (Index: 464; Name: 'IsPlayerGrabbedRef'; ParamType1: ptReference),
    (Index: 471; Name: 'GetDestructionStage'),
    (Index: 474; Name: 'GetIsAlignment'; ParamType1: ptAlignment),
    (Index: 478; Name: 'GetThreatRatio'; ParamType1: ptActor),
    (Index: 480; Name: 'GetIsUsedItemEquipType'; ParamType1: ptEquipType),
    (Index: 489; Name: 'GetConcussed'),
    (Index: 492; Name: 'GetMapMarkerVisible'),
    (Index: 495; Name: 'GetPermanentActorValue'; ParamType1: ptActorValue),
    (Index: 496; Name: 'GetKillingBlowLimb'),
    (Index: 500; Name: 'GetWeaponHealthPerc'),
    (Index: 503; Name: 'GetRadiationLevel'),
    (Index: 510; Name: 'GetLastHitCritical'),
    (Index: 515; Name: 'IsCombatTarget'; ParamType1: ptActor),
    (Index: 518; Name: 'GetVATSRightAreaFree'; ParamType1: ptReference),
    (Index: 519; Name: 'GetVATSLeftAreaFree'; ParamType1: ptReference),
    (Index: 520; Name: 'GetVATSBackAreaFree'; ParamType1: ptReference),
    (Index: 521; Name: 'GetVATSFrontAreaFree'; ParamType1: ptReference),
    (Index: 522; Name: 'GetIsLockBroken'),
    (Index: 523; Name: 'IsPS3'),
    (Index: 524; Name: 'IsWin32'),
    (Index: 525; Name: 'GetVATSRightTargetVisible'; ParamType1: ptReference),
    (Index: 526; Name: 'GetVATSLeftTargetVisible'; ParamType1: ptReference),
    (Index: 527; Name: 'GetVATSBackTargetVisible'; ParamType1: ptReference),
    (Index: 528; Name: 'GetVATSFrontTargetVisible'; ParamType1: ptReference),
    (Index: 531; Name: 'IsInCriticalStage'; ParamType1: ptCriticalStage),
    (Index: 533; Name: 'GetXPForNextLevel'),
    (Index: 546; Name: 'GetQuestCompleted'; ParamType1: ptQuest),
    (Index: 550; Name: 'IsGoreDisabled'),
    (Index: 555; Name: 'GetSpellUsageNum'; ParamType1: ptEffectItem),
    (Index: 557; Name: 'GetActorsInHigh'),
    (Index: 558; Name: 'HasLoaded3D'),

    // Added by FOSE:
    (Index: 1024; Name: 'GetFOSEVersion'),
    (Index: 1025; Name: 'GetFOSERevision'),
    (Index: 1028; Name: 'GetWeight'; ParamType1: ptInventoryObject),
    (Index: 1082; Name: 'IsKeyPressed'; ParamType1: ptInteger),
    (Index: 1165; Name: 'GetWeaponHasScope'; ParamType1: ptInventoryObject),
    (Index: 1166; Name: 'IsControlPressed'; ParamType1: ptInteger),
    (Index: 1213; Name: 'GetFOSEBeta'),

    // Added by ButcherPete FOSE Plugin:
    (Index: 4640; Name: 'IsOwned'; ParamType1: ptActor),
    (Index: 4644; Name: 'GetPCCanFastTravel'),
    (Index: 4645; Name: 'GetRadiationLevelAlt'),
    (Index: 4653; Name: 'GetLockedAlt'),
    (Index: 4665; Name: 'GetIsRagdolled'),
    (Index: 4696; Name: 'IsInWater'),
    (Index: 4700; Name: 'IsIdlePlayingEx'; ParamType1: ptIdleForm),
    (Index: 4715; Name: 'IsSpellTargetAlt'; ParamType1: ptEffectItem),
    (Index: 4768; Name: 'IsNight'),
    (Index: 4776; Name: 'GetQuestFailedAlt'; ParamType1: ptQuest),

    // Added by Command Extender Plugin:
    (Index: 8471; Name: 'GetGameDifficulty'),
    (Index: 8473; Name: 'GetAlwaysRun'),
    (Index: 8474; Name: 'GetAutoMove'),
    (Index: 8486; Name: 'GetWaterImmersionPerc'),
    (Index: 8547; Name: 'IsButtonPressed'; ParamType1: ptInteger),
    (Index: 8548; Name: 'GetLeftStickX'),
    (Index: 8549; Name: 'GetLeftStickY'),
    (Index: 8550; Name: 'GetRightStickX'),
    (Index: 8551; Name: 'GetRightStickY'),
    (Index: 8552; Name: 'GetLeftTrigger'),
    (Index: 8553; Name: 'GetRightTrigger'),
    (Index: 8571; Name: 'IsRefInList'; ParamType1: ptFormList; ParamType2: ptFormType),
    (Index: 8575; Name: 'GetNoteRead'; ParamType1: ptNote),
    (Index: 8597; Name: 'IsInAir'),
    (Index: 8610; Name: 'IsButtonDisabled'; ParamType1: ptInteger),
    (Index: 8613; Name: 'IsButtonHeld'; ParamType1: ptInteger),
    (Index: 8616; Name: 'IsTriggerDisabled'; ParamType1: ptInteger),
    (Index: 8619; Name: 'IsTriggerHeld'; ParamType1: ptInteger)

  );

function wbConditionDescFromIndex(aIndex: Integer): PConditionFunction;
begin
  Result := nil;

  var L := Low(wbConditionFunctions);
  var H := High(wbConditionFunctions);
  while L <= H do begin
    var I := (L + H) shr 1;
    var C := CmpW32(wbConditionFunctions[I].Index, aIndex);
    if C < 0 then
      L := I + 1
    else begin
      H := I - 1;
      if C = 0 then begin
        L := I;
        Result := @wbConditionFunctions[L];
      end;
    end;
  end;
end;

function wbConditionFunctionToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  var Desc := wbConditionDescFromIndex(aInt);

  case aType of
    ctEditType: Result := 'ComboBox';
    ctToSortKey: Result := IntToHex(aInt, 8);
    ctCheck: begin
      if Assigned(Desc) then
        Result := ''
      else
        Result := '<Unknown: '+aInt.ToString+'>';
    end;
    ctToStr, ctToSummary, ctToEditValue: begin
      if Assigned(Desc) then
        Result := Desc.Name
      else if aType in [ctToSummary, ctToEditValue] then
        Result := aInt.ToString
      else
        Result := '<Unknown: '+aInt.ToString+'>';
    end;
    ctEditInfo: begin
      with TStringList.Create do try
        for var i := Low(wbConditionFunctions) to High(wbConditionFunctions) do
          Add(wbConditionFunctions[i].Name);
        Sort;
        Result := CommaText;
      finally
        Free;
      end;
    end;
  end;
end;

function wbConditionFunctionToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  for var i := Low(wbConditionFunctions) to High(wbConditionFunctions) do
    with wbConditionFunctions[i] do
      if SameText(Name, aString) then
        Exit(Index);

  Result := StrToInt64(aString);
end;

function wbConditionParam1Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  var Desc := wbConditionDescFromIndex(Container.ElementByName['Function'].NativeValue);
  if Assigned(Desc) then
    Result := Succ(Integer(Desc.ParamType1));
end;

function wbConditionParam2Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  var Desc := wbConditionDescFromIndex(Container.ElementByName['Function'].NativeValue);
  if Assigned(Desc) then
    Result := Succ(Integer(Desc.ParamType2));
end;

function wbConditionQuestStageToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  EditInfos  : TStringList;
  Stages     : IwbContainerElementRef;
  Stage      : IwbContainerElementRef;
begin
  Result := '';
  case aType of
    ctToSortKey: Exit(IntToHex64(aInt, 8));
    ctToEditValue, ctToSummary: Result := aInt.ToString;
    ctCheck: Result := '<Warning: Could not resolve Parameter 1>';
    ctToStr: Result := aInt.ToString + ' <Warning: Could not resolve Parameter 1>';
  end;

  if not wbTryGetContainerRefFromUnionOrValue(aElement, Container) then
    Exit;

  if not wbTryGetMainRecord(Container.ElementByName['Parameter #1'], MainRecord) then
    Exit;

  MainRecord := MainRecord.WinningOverride;
  if MainRecord.Signature <> QUST then begin
    case aType of
      ctCheck: Result := '<Warning: "'+ MainRecord.ShortName +'" is not a Quest record>';
      ctToStr: Result := aInt.ToString + ' <Warning: "' + MainRecord.ShortName + '" is not a Quest Record>';
    end;
    Exit;
  end;

  case aType of
    ctEditType: Exit('ComboBox');
    ctEditInfo: EditInfos := TStringList.Create;
  else
    EditInfos := nil;
  end;

  try
    if Supports(MainRecord.ElementByName['Stages'], IwbContainerElementRef, Stages) then begin
      for var i := 0 to Pred(Stages.ElementCount) do
        if Supports(Stages.Elements[i], IwbContainerElementRef, Stage) then begin
          var j := Stage.ElementNativeValues['INDX'];
          var s := Trim(Stage.ElementValues['Log Entries\Log Entry\CNAM']);
          var t := IntToStr(j);
          while Length(t) < 3 do
            t := '0' + t;
          if s <> '' then
            t := t + ' ' + s;
          if Assigned(EditInfos) then
            EditInfos.AddObject(t, TObject(Integer(j)))
          else if j = aInt then begin
            case aType of
              ctToStr, ctToSummary, ctToEditValue: Result := t;
              ctCheck: Result := '';
            end;
            Exit;
          end;
        end;
    end;

    case aType of
      ctCheck: Result := '<Warning: Quest Stage [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      ctToStr: Result := aInt.ToString + ' <Warning: Quest Stage [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      ctEditInfo: begin
        EditInfos.Sort;
        Result := EditInfos.CommaText;
      end;
    end;
  finally
    FreeAndNil(EditInfos);
  end;
end;

function wbConditionVariableNameToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  Script     : IwbMainRecord;
  Variables  : TStringList;
  LocalVars  : IwbContainerElementRef;
  LocalVar   : IwbContainerElementRef;
begin
  Result := '';
  case aType of
    ctToEditValue, ctToSummary: Result := aInt.ToString;
    ctToStr: Result := aInt.ToString + ' <Warning: Could not resolve Parameter 1>';
    ctToSortKey: Exit(IntToHex64(aInt, 8));
    ctCheck: Result := '<Warning: Could not resolve Parameter 1>';
  end;

  if not wbTryGetContainerRefFromUnionOrValue(aElement, Container) then
    Exit;

  if not wbTryGetMainRecord(Container.ElementByName['Parameter #1'], MainRecord) then
    Exit;

  var BaseRecord := MainRecord.BaseRecord;
  if Assigned(BaseRecord) then
    MainRecord := BaseRecord;
  MainRecord := MainRecord.WinningOverride;

  var ScriptRef := MainRecord.RecordBySignature['SCRI'];
  if not Assigned(ScriptRef) then begin
    case aType of
      ctCheck: Result := '<Warning: "' + MainRecord.ShortName + '" does not contain a SCRI subrecord>';
      ctToStr: Result := aInt.ToString + ' <Warning: "' + MainRecord.ShortName + '" does not contain a SCRI Sub-Record>';
    end;
    Exit;
  end;

  if not Supports(ScriptRef.LinksTo, IwbMainRecord, Script) then begin
    case aType of
      ctCheck: Result := '<Warning: "' + MainRecord.ShortName + '" does not have a valid script>';
      ctToStr: Result := aInt.ToString + ' <Warning: "' + MainRecord.ShortName + '" does not have a valid script>';
    end;
    Exit;
  end;

  Script := Script.HighestOverrideOrSelf[aElement._File.LoadOrder];

  case aType of
    ctEditType: Exit('ComboBox');
    ctEditInfo: Variables := TStringList.Create;
  else
    Variables := nil;
  end;

  try
    if Supports(Script.ElementByName['Local Variables'], IwbContainerElementRef, LocalVars) then begin
      for var i := 0 to Pred(LocalVars.ElementCount) do
        if Supports(LocalVars.Elements[i], IwbContainerElementRef, LocalVar) then begin
          var j := LocalVar.ElementNativeValues['SLSD\Index'];
          var s := LocalVar.ElementNativeValues['SCVR'];
          if Assigned(Variables) then
            Variables.AddObject(s, TObject(Integer(j)))
          else if j = aInt then begin
            case aType of
              ctToStr, ctToSummary, ctToEditValue: Result := s;
              ctCheck: Result := '';
            end;
            Exit;
          end;
        end;
    end;

    case aType of
      ctCheck: Result := '<Warning: Variable Index [' + aInt.ToString + '] not found in "' + Script.Name + '">';
      ctToStr: Result := aInt.ToString + ' <Warning: Variable Index [' + aInt.ToString + '] not found in "' + Script.Name + '">';
      ctEditInfo: begin
        Variables.Sort;
        Result := Variables.CommaText;
      end;
    end;
  finally
    FreeAndNil(Variables);
  end;
end;

function wbConditionVariableNameToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := StrToInt64Def(aString, Low(Cardinal));
  if Result <> Low(Cardinal) then
    Exit;

  if not Assigned(aElement) then
    Exit;

  var Container := GetContainerRefFromUnionOrValue(aElement);
  if not Assigned(Container) then
    Exit;

  var Param1 := Container.ElementByName['Parameter #1'];
  if not Assigned(Param1) then
    Exit;

  var lMainRecord : IwbMainRecord;
  if not Supports(Param1.LinksTo, IwbMainRecord, lMainRecord) then
    Exit;

  var BaseRecord := lMainRecord.BaseRecord;
  if Assigned(BaseRecord) then
    lMainRecord := BaseRecord;
  lMainRecord := lMainRecord.WinningOverride;

  var ScriptRef := lMainRecord.RecordBySignature['SCRI'];
  if not Assigned(ScriptRef) then
    Exit;

  var lScript : IwbMainRecord;
  if not Supports(ScriptRef.LinksTo, IwbMainRecord, lScript) then
    Exit;

  lScript := lScript.WinningOverride;
  var lLocalVars : IwbContainerElementRef;
  if Supports(lScript.ElementByName['Local Variables'], IwbContainerElementRef, lLocalVars) then begin
    for var i := 0 to Pred(lLocalVars.ElementCount) do begin
      var lLocalVar : IwbContainerElementRef;
      if Supports(lLocalVars.Elements[i], IwbContainerElementRef, lLocalVar) then begin
        var j := lLocalVar.ElementNativeValues['SLSD\Index'];
        var s := lLocalVar.ElementNativeValues['SCVR'];
        if SameText(s, Trim(aString)) then
          Exit(j);
      end;
    end;
  end;
end;

function wbConditionVATSValueParam(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container : IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Result := Container.ElementByName['Parameter #1'].NativeValue;
end;

procedure wbConditionsfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Supports(aElement, IwbContainerElementRef, Container) then
      Exit;

    if Container.ElementCount < 1 then
      Exit;

    var TypeFlags := Container.ElementNativeValues['Type'];
    if (TypeFlags and 2) <> 0 then begin
      if Container.DataSize = 20 then
        Container.DataSize := 28;
      Container.ElementNativeValues['Type'] := TypeFlags and not 2;
      Container.ElementEditValues['Run On'] := 'Target';
    end;
  finally
    wbEndInternalEdit;
  end;
end;

function TwbGameDefFO3.wbGenericModel(aRequired: Boolean = False; aDontShow: TwbDontShowCallback = nil): IwbRecordMemberDef;
begin
  Result :=
    wbRStructSK([0], 'Model', [
      wbString(MODL, 'Model FileName').SetRequired,
      wbByteArray(MODB, 'Unknown', 4, cpIgnore),
      wbModelInfo(MODT),
      wbMODS,
      wbMODD
    ]).SetSummaryKey([0])
      .SetUnordered
      .SetDontShow(aDontShow)
      .SetRequired(aRequired)
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse);
end;

function TwbGameDefFO3.EPFDActorValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  AsCardinal : Cardinal;
  AsFloat    : Single;
begin
  AsCardinal := aInt;
  AsFloat := PSingle(@AsCardinal)^;
  aInt := Round(AsFloat);
  case aType of
    ctToStr, ctToSummary: Result := ActorValueEnum.ToString(aInt, aElement, aType = ctToSummary);
    ctToSortKey: Result := ActorValueEnum.ToSortKey(aInt, aElement);
    ctCheck: Result := ActorValueEnum.Check(aInt, aElement);
    ctToEditValue: Result := ActorValueEnum.ToEditValue(aInt, aElement);
    ctEditType: Result := 'ComboBox';
    ctEditInfo: Result := ActorValueEnum.EditInfo[aElement].ToCommaText;
  end;
end;

function TwbGameDefFO3.EPFDActorValueToInt(const aString: string; const aElement: IwbElement): Int64;
var
  AsCardinal : Cardinal;
  AsFloat    : Single;
begin
  AsFloat := ActorValueEnum.FromEditValue(aString, aElement);
  PSingle(@AsCardinal)^ := AsFloat;
  Result := AsCardinal;
end;

function wbPerkDATAQuestStageToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container  : IwbContainerElementRef;
  Param1     : IwbElement;
  MainRecord : IwbMainRecord;
  EditInfos  : TStringList;
  Stages     : IwbContainerElementRef;
  Stage      : IwbContainerElementRef;
  i, j       : Integer;
  s, t       : string;
begin
  case aType of
    ctToStr, ctToSummary: begin
      Result := aInt.ToString;
      if aType = ctToStr then
        Result := Result + ' <Warning: Could not resolve Quest>';
    end;
    ctToEditValue: Result := aInt.ToString;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctCheck: Result := '<Warning: Could not resolve Quest>';
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;

  if not wbTryGetContainerRefFromUnionOrValue(aElement, Container) then
    Exit;

  Param1 := Container.ElementByName['Quest'];
  if not wbTryGetMainRecord(Param1, MainRecord) then
    Exit;

  MainRecord := MainRecord.WinningOverride;

  if MainRecord.Signature <> QUST then begin
    case aType of
      ctToStr, ctToSummary: begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: "'+MainRecord.ShortName+'" is not a Quest record>';
      end;
      ctCheck: Result := '<Warning: "'+MainRecord.ShortName+'" is not a Quest record>';
    end;
    Exit;
  end;

  case aType of
    ctEditType: begin
      Result := 'ComboBox';
      Exit;
    end;
    ctEditInfo:
      EditInfos := TStringList.Create;
  else
    EditInfos := nil;
  end;
  try
    if Supports(MainRecord.ElementByName['Stages'], IwbContainerElementRef, Stages) then begin
      for i := 0 to Pred(Stages.ElementCount) do
        if Supports(Stages.Elements[i], IwbContainerElementRef, Stage) then begin
          j := Stage.ElementNativeValues['INDX'];
          s := Trim(Stage.ElementValues['Log Entries\Log Entry\CNAM']);
          t := IntToStr(j);
          while Length(t) < 3 do
            t := '0' + t;
          if s <> '' then
            t := t + ' ' + s;
          if Assigned(EditInfos) then
            EditInfos.AddObject(t, TObject(j))
          else if j = aInt then begin
            case aType of
              ctToStr, ctToSummary, ctToEditValue: Result := t;
              ctCheck: Result := '';
            end;
            Exit;
          end;
        end;
    end;

    case aType of
      ctToStr, ctToSummary: begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: Quest Stage [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      end;
      ctCheck: Result := '<Warning: Quest Stage [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      ctEditInfo: begin
        EditInfos.Sort;
        Result := EditInfos.CommaText;
      end;
    end;
  finally
    FreeAndNil(EditInfos);
  end;
end;

function wbStringToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := StrToIntDef(Trim(aString), 0);
end;

procedure wbHeadPartsAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  Container : IwbContainerElementRef;
begin
  if Supports(aElement, IwbContainerElementRef, Container) then
    if (Container.Elements[0].NativeValue = 1) and (Container.ElementCount > 2) then
      Container.Elements[1].Remove;
end;

procedure wbGMSTEDIDAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  OldValue, NewValue : string;
  Container          : IwbContainerElementRef;
begin
  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if not Supports(aElement.Container, IwbContainerElementRef, Container) then
    Exit;

  OldValue := aOldValue;
  NewValue := aNewValue;

  if (Length(OldValue) < 1) or (Length(NewValue) < 1) or (OldValue[1] <> NewValue[1]) then begin
    Container.RemoveElement('DATA');
    Container.Add('DATA', True);
  end;
end;

procedure wbFLSTEDIDAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  OldValue, NewValue     : string;
  OldOrdered, NewOrdered : Boolean;
  Container              : IwbContainerElementRef;
const
  OrderedList = 'OrderedList';
begin
  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if not Supports(aElement.Container, IwbContainerElementRef, Container) then
    Exit;

  OldValue := aOldValue;
  NewValue := aNewValue;

  if Length(OldValue) > Length(OrderedList) then
    Delete(OldValue, 1, Length(OldValue)-Length(OrderedList));

  if Length(NewValue) > Length(OrderedList) then
    Delete(NewValue, 1, Length(NewValue)-Length(OrderedList));

  OldOrdered := SameText(OldValue, OrderedList);
  NewOrdered := SameText(NewValue, OrderedList);

  if OldOrdered <> NewOrdered then
    Container.RemoveElement('FormIDs');
end;

function wbIdleAnam(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  case aType of
    ctToStr, ctToSummary: begin
      case aInt and not $C0 of
        0: Result := 'Idle';
        1: Result := 'Movement';
        2: Result := 'Left Arm';
        3: Result := 'Left Hand';
        4: Result := 'Weapon';
        5: Result := 'Weapon Up';
        6: Result := 'Weapon Down';
        7: Result := 'Special Idle';
       20: Result := 'Whole Body';
       21: Result := 'Upper Body';
      else
        Result := '<Unknown: '+IntToStr(aInt and not $C0)+'>';
      end;

      if (aInt and $80) = 0 then
        Result := Result + ', Must return a file';
      if (aInt and $40) <> 0 then
        Result := Result + ', Loose Idle';
    end;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 2);
    end;
    ctCheck: begin
      case aInt and not $C0 of
        0..7, 20, 21: Result := '';
      else
        Result := '<Unknown: '+IntToStr(aInt and not $C0)+'>';
      end;
    end;
  end;
end;

function wbNOTETNAMDecide(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  rDATA: IwbRecord;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;
  rDATA := aElement.Container.RecordBySignature[DATA];
  if Assigned(rDATA) then
    if rDATA.NativeValue = 3 then //Voice
      Result := 1;
end;

function wbNOTESNAMDecide(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  rDATA: IwbRecord;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;
  rDATA := aElement.Container.RecordBySignature[DATA];
  if Assigned(rDATA) then
    if rDATA.NativeValue = 3 then //Voice
      Result := 1;
end;

function wbMGEFFAssocItemDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lArchetype := lContainer.ElementNativeValues['Archetype'];
  case Integer(lArcheType) of
    01: Result := 1;//Script
    18: Result := 2;//Bound Item
    19: Result := 3;//Summon Creature
  end;
end;

function wbNAVINVMIDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  if (Container.ElementNativeValues['Flags'] and $20) = 32 then
    Exit(1);
end;

function wbFLSTLNAMIsSorted(const aContainer: IwbContainer): Boolean;
var
  rEDID      : IwbRecord;
  s          : string;
  _File      : IwbFile;
  MainRecord : IwbMainRecord;
const
  OrderedList = 'OrderedList';
begin
  Result := wbSortFLST; {>>> Should not be sorted according to Arthmoor and JustinOther, left as sorted for compatibility <<<}
  if Result then begin
    rEDID := aContainer.RecordBySignature[EDID];
    if Assigned(rEDID) then begin
      s := rEDID.Value;
      if Length(s) > Length(OrderedList) then
        Delete(s, 1, Length(s)-Length(OrderedList));

      if SameText(s, OrderedList) then
        Result := False;
    end;
  end;
  if Result then begin
    MainRecord := aContainer.ContainingMainRecord;
    if not Assigned(MainRecord) then
      Exit;
    MainRecord := MainRecord.MasterOrSelf;
    if not Assigned(MainRecord) then
      Exit;
    _File := MainRecord._File;
    if not Assigned(_File) then
      Exit;
    if not SameText(_File.FileName, 'WeaponModKits.esp') then
      Exit;
    case MainRecord.FormID.ObjectID[aContainer.ContextObj.SlotLayout] of
      $0130EB, $0130ED, $01522D, $01522E, $0158D5, $0158D6, $0158D7, $0158D8, $0158D9, $0158DA, $0158DC, $0158DD, $018E20:
        Result := False;
    end;
  end;
end;

function wbPerkDATADecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  rPRKE: IwbRecord;
  eType: IwbElement;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;
  rPRKE := aElement.Container.RecordBySignature[PRKE];
  if not Assigned(rPRKE) then
    Exit;

  eType := rPRKE.ElementByName['Type'];
  if not Assigned(eType) then
    Exit;

  Result := eType.NativeValue;
end;

function wbEPFDDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainerElementRef;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  if not Supports(aElement.Container, IwbContainerElementRef, Container) then
    Exit;

  Result := Container.ElementNativeValues['EPFT'];

  if Result = 2 then
    if Integer(Container.ElementNativeValues['..\DATA\Entry Point\Function']) = 5 then
      Result := 5;
end;

type
  TPERKEntryPointConditionType = (
    epcDefault,
    epcItem,
    epcWeapon,
    epcWeaponTarget,
    epcTarget,
    epcAttacker,
    epcAttackerAttackee,
    epcAttackerAttackerWeapon
  );

  TPERKEntryPointFunctionType = (
    epfFloat,
    epfLeveledItem,
    epfScript,
    epfUnknown
  );

  TPERKEntryPointFunctionParamType = (
    epfpNone,
    epfpFloat,
    epfpFloatFloat,
    epfpLeveledItem,
    epfpScript
  );

  PPERKEntryPoint = ^TPERKEntryPoint;
  TPERKEntryPoint = record
    Name         : string;
    Condition   : TPERKEntryPointConditionType;
    FunctionType : TPERKEntryPointFunctionType;
  end;

  PPERKCondition = ^TPERKCondition;
  TPERKCondition = record
    Count    : Integer;
    Caption1 : string;
    Caption2 : string;
    Caption3 : string;
  end;

  PPERKFunction = ^TPERKFunction;
  TPERKFunction = record
    Name         : string;
    FunctionType : TPERKEntryPointFunctionType;
    ParamType    : TPERKEntryPointFunctionParamType;
  end;

const
  wbPERKCondition : array[TPERKEntryPointConditionType] of TPERKCondition = (
    (Count: 1; Caption1: 'Perk Owner'),
    (Count: 2; Caption1: 'Perk Owner'; Caption2: 'Item'),
    (Count: 2; Caption1: 'Perk Owner'; Caption2: 'Weapon'),
    (Count: 3; Caption1: 'Perk Owner'; Caption2: 'Weapon'; Caption3: 'Target'),
    (Count: 2; Caption1: 'Perk Owner'; Caption2: 'Target'),
    (Count: 2; Caption1: 'Perk Owner'; Caption2: 'Attacker'),
    (Count: 3; Caption1: 'Perk Owner'; Caption2: 'Attacker'; Caption3: 'Attackee'),
    (Count: 3; Caption1: 'Perk Owner'; Caption2: 'Attacker'; Caption3: 'Attacker Weapon')
  );

  wbPERKFunctions : array[0..9] of TPERKFunction = (
    (Name: ''; FunctionType: epfUnknown; ParamType: epfpNone),
    (Name: 'Set Value'; FunctionType: epfFloat; ParamType: epfpFloat),
    (Name: 'Add Value'; FunctionType: epfFloat; ParamType: epfpFloat),
    (Name: 'Multiply Value'; FunctionType: epfFloat; ParamType: epfpFloat),
    (Name: 'Add Range To Value'; FunctionType: epfFloat; ParamType: epfpFloatFloat),
    (Name: 'Add Actor Value Mult'; FunctionType: epfFloat; ParamType: epfpFloatFloat),
    (Name: ''; FunctionType: epfUnknown; ParamType: epfpNone),
    (Name: ''; FunctionType: epfUnknown; ParamType: epfpNone),
    (Name: 'Add Leveled List'; FunctionType: epfLeveledItem; ParamType: epfpLeveledItem),
    (Name: 'Add Activate Choice'; FunctionType: epfScript; ParamType: epfpScript)
  );

  wbPERKEntryPoints : array[0..36] of TPERKEntryPoint = (
    (Name: 'Calculate Weapon Damage'; Condition: epcWeaponTarget),
    (Name: 'Calculate My Critical Hit Chance'; Condition: epcWeaponTarget),
    (Name: 'Calculate My Critical Hit Damage'; Condition: epcWeaponTarget),
    (Name: 'Calculate Weapon Attack AP Cost'; Condition: epcWeapon),
    (Name: 'Calculate Mine Explode Chance'; Condition: epcItem),
    (Name: 'Adjust Range Penalty'; Condition: epcWeapon),
    (Name: 'Adjust Limb Damage'; Condition: epcAttackerAttackerWeapon),
    (Name: 'Calculate Weapon Range'; Condition: epcWeapon),
    (Name: 'Calculate To Hit Chance'; Condition: epcWeaponTarget),
    (Name: 'Adjust Experience Points'),
    (Name: 'Adjust Gained Skill Points'),
    (Name: 'Adjust Book Skill Points'),
    (Name: 'Modify Recovered Health'),
    (Name: 'Calculate Inventory AP Cost'),
    (Name: 'Get Disposition'; Condition: epcTarget),
    (Name: 'Get Should Attack'; Condition: epcAttacker),
    (Name: 'Get Should Assist'; Condition: epcAttackerAttackee),
    (Name: 'Calculate Buy Price'; Condition: epcItem),
    (Name: 'Get Bad Karma'),
    (Name: 'Get Good Karma'),
    (Name: 'Ignore Locked Terminal'),
    (Name: 'Add Leveled List On Death'; Condition: epcTarget; FunctionType: epfLeveledItem),
    (Name: 'Get Max Carry Weight'),
    (Name: 'Modify Addiction Chance'),
    (Name: 'Modify Addiction Duration'),
    (Name: 'Modify Positive Chem Duration'),
    (Name: 'Adjust Drinking Radiation'),
    (Name: 'Activate'; Condition: epcTarget; FunctionType: epfScript),
    (Name: 'Mysterious Stranger'),
    (Name: 'Has Paralyzing Palm'),
    (Name: 'Hacking Science Bonus'),
    (Name: 'Ignore Running During Detection'),
    (Name: 'Ignore Broken Lock'),
    (Name: 'Has Concentrated Fire'),
    (Name: 'Calculate Gun Spread'; Condition: epcWeapon),
    (Name: 'Player Kill AP Reward'; Condition: epcWeaponTarget),
    (Name: 'Modify Enemy Critical Hit Chance'; Condition: epcWeaponTarget)
  );

  wbPERKFunctionParams: array[TPERKEntryPointFunctionParamType] of string = (
    'None',
    'Float',
    'Float, Float',
    'Leveled Item',
    'Script'
  );

procedure wbPERKEntryPointAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  OldEntryPoint   : PPERKEntryPoint;
  NewEntryPoint   : PPERKEntryPoint;
  OldCondition    : PPERKCondition;
  NewCondition    : PPERKCondition;
  OldFunction     : PPERKFunction;
  EntryPoint      : IwbContainerElementRef;
  Effect          : IwbContainerElementRef;
  PerkConditions  : IwbContainerElementRef;
  PerkCondition   : IwbContainerElementRef;
  Container       : IwbContainerElementRef;
  i               : Integer;
begin
  if aOldValue <> aNewValue then begin
    OldEntryPoint := @wbPERKEntryPoints[Integer(aOldValue)];
    NewEntryPoint := @wbPERKEntryPoints[Integer(aNewValue)];
    OldCondition := @wbPERKCondition[OldEntryPoint.Condition];
    NewCondition := @wbPERKCondition[NewEntryPoint.Condition];

    if not Assigned(aElement) then
      Exit;

    if not Supports(aElement.Container, IwbContainerElementRef, EntryPoint) then
      Exit;

    i := EntryPoint.ElementNativeValues['Function'];
    if (i >= Low(wbPERKFunctions)) and (i <= High(wbPERKFunctions)) then
      OldFunction := @wbPERKFunctions[i]
    else
      OldFunction := nil;

    if not Assigned(OldFunction) or (OldFunction.FunctionType <> NewEntryPoint.FunctionType) then
      for i := Low(wbPERKFunctions) to High(wbPERKFunctions) do
        with wbPERKFunctions[i] do
          if FunctionType = NewEntryPoint.FunctionType then begin
            EntryPoint.ElementNativeValues['Function'] := i;
            Break;
          end;

    EntryPoint.ElementNativeValues['Perk Condition Tab Count'] := NewCondition.Count;

    if not Supports(EntryPoint.Container, IwbContainerElementRef, Container) then
      Exit;

    if not Supports(Container.Container, IwbContainerElementRef, Effect) then
      Exit;

    if not Supports(Effect.ElementByName['Perk Conditions'], IwbContainerElementRef, PerkConditions) then
      Exit;

    for i := Pred(PerkConditions.ElementCount) downto 0 do
      if Supports(PerkConditions.Elements[i], IwbContainerElementRef, PerkCondition) then
        if Integer(PerkCondition.ElementNativeValues['PRKC']) >= NewCondition.Count then
          PerkCondition.Remove
        else
          case Integer(PerkCondition.ElementNativeValues['PRKC']) of
            2: if OldCondition.Caption2 <> NewCondition.Caption2 then
                 PerkCondition.Remove;
            3: if OldCondition.Caption3 <> NewCondition.Caption3 then
                 PerkCondition.Remove;
          end;
  end;
end;

function wbPRKCToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container     : IwbContainerElementRef;
  EntryPointVar : Variant;
  EntryPoint    : Integer;
begin
  case aType of
    ctToStr, ctToSummary:
    begin
      Result := aInt.ToString;
      if aType = ctToStr then
        Result := Result + ' <Warning: Could not resolve Entry Point>';
    end;
    ctToEditValue: Result := aInt.ToString;
    ctToSortKey:
    begin
      Result := IntToHex64(aInt, 2);
      Exit;
    end;
    ctCheck: Result := '<Warning: Could not resolve Entry Point>';
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    Exit;

  EntryPointVar := Container.ElementNativeValues['..\..\..\DATA\Entry Point\Entry Point'];
  if VarIsNull(EntryPointVar) or VarIsClear(EntryPointVar) then
    Exit;

  EntryPoint := EntryPointVar;
  if (EntryPoint < Low(wbPERKEntryPoints)) or (EntryPoint > High(wbPERKEntryPoints)) then begin
    case aType of
      ctToStr, ctToSummary: begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: Unknown Entry Point #'+IntToStr(EntryPoint)+'>';
      end;
      ctCheck: Result := '<Warning: Unknown Entry Point #'+IntToStr(EntryPoint)+'>';
    end;
    Exit;
  end;

  with wbPERKEntryPoints[EntryPoint] do begin
    with wbPERKCondition[Condition] do begin
      case aType of
        ctEditType: Result := 'ComboBox';
        ctEditInfo: with TStringList.Create do try
          if Caption1 <> '' then
            Add(Caption1);
          if Caption2 <> '' then
            Add(Caption2);
          if Caption3 <> '' then
            Add(Caption3);
          Sort;
          Result := CommaText;
        finally
          Free;
        end;
      else
        if (aInt < 0) or (aInt >= Count) then
          case aType of
            ctToStr, ctToSummary: begin
              Result := aInt.ToString;
              if aType = ctToStr then
                Result := Result + ' <Warning: Value out of Bounds for this Entry Point>';
            end;
            ctCheck: Result := '<Warning: Value out of Bounds for this Entry Point>';
          end
        else
          case aType of
            ctToStr, ctToSummary, ctToEditValue: case Integer(aInt) of
              0: Result := Caption1;
              1: Result := Caption2;
              2: Result := Caption3;
            end;
            ctCheck: Result := '';
          end;
      end;
    end;
  end;
end;

function wbPRKCToInt(const aString: string; const aElement: IwbElement): Int64;
var
  Container     : IwbContainerElementRef;
  EntryPointVar : Variant;
  EntryPoint    : Integer;
  s             : string;
begin
  s := Trim(aString);

  Result := StrToInt64Def(s, Low(Integer));
  if Result <> Low(Integer) then
    Exit;

  if s = '' then begin
    Result := 0;
    Exit;
  end;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    raise Exception.Create('Could not resolve Entry Point');

  EntryPointVar := Container.ElementNativeValues['..\..\..\DATA\Entry Point\Entry Point'];
  if VarIsNull(EntryPointVar) or VarIsClear(EntryPointVar) then
    raise Exception.Create('Could not resolve Entry Point');

  EntryPoint := EntryPointVar;
  if (EntryPoint < Low(wbPERKEntryPoints)) or (EntryPoint > High(wbPERKEntryPoints)) then
    raise Exception.Create('Unknown Entry Point #'+IntToStr(EntryPoint));

  with wbPERKEntryPoints[EntryPoint] do
    with wbPERKCondition[Condition] do
      if SameText(aString, Caption1) then
        Result := 0
      else if SameText(aString, Caption2) then
        Result := 1
      else if SameText(aString, Caption3) then
        Result := 2
      else
        raise Exception.Create('"'+s+'" is not valid for this Entry Point');
end;

function wbEPFDDontShow(const aElement: IwbElement): Boolean;
var
  Container: IwbContainerElementRef;
begin
  Result := False;
  if aElement.Name <> 'Entry Point Function Parameters' then
    Exit;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    Exit;

  if not (Integer(Container.ElementNativeValues['EPFT']) in [1..3]) then
    Result := True;
end;

function wbTES4ONAMDontShow(const aElement: IwbElement): Boolean;
var
  MainRecord : IwbMainRecord;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  MainRecord := aElement.ContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  if not MainRecord.IsESM then
    Result := True;
end;


function wbEPF2DontShow(const aElement: IwbElement): Boolean;
var
  Container: IwbContainerElementRef;
begin
  Result := False;
  if aElement.Name <> 'Entry Point Function Parameters' then
    Exit;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    Exit;

  if not (Integer(Container.ElementNativeValues['EPFT']) in [4]) then
    Result := True;
end;

function wbPERKPRKCDontShow(const aElement: IwbElement): Boolean;
var
  Container: IwbContainerElementRef;
begin
  Result := False;
  if aElement.Name <> 'Effect' then
    Exit;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    Exit;

  if Integer(Container.ElementNativeValues['PRKE\Type']) <> 2 then
    Result := True;
end;

function wbPerkDATAFunctionToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container     : IwbContainerElementRef;
  EntryPointVar : Variant;
  EntryPoint    : Integer;
  i             : Integer;
begin
  case aType of
    ctToStr, ctToSummary: begin
      Result := aInt.ToString;
      if aType = ctToStr then
        Result := Result + ' <Warning: Could not resolve Entry Point>';
    end;
    ctToEditValue: Result := aInt.ToString;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 2);
      Exit;
    end;
    ctCheck: Result := '<Warning: Could not resolve Entry Point>';
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    Exit;

  EntryPointVar := Container.ElementNativeValues['..\Entry Point'];
  if VarIsNull(EntryPointVar) or VarIsClear(EntryPointVar) then
    Exit;

  EntryPoint := EntryPointVar;
  if (EntryPoint < Low(wbPERKEntryPoints)) or (EntryPoint > High(wbPERKEntryPoints)) then begin
    case aType of
      ctToStr, ctToSummary: begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: Unknown Entry Point #'+IntToStr(EntryPoint)+'>';
      end;
      ctCheck: Result := '<Warning: Unknown Entry Point #'+IntToStr(EntryPoint)+'>';
    end;
    Exit;
  end;

  with wbPERKEntryPoints[EntryPoint] do begin
    case aType of
      ctEditType: Result := 'ComboBox';
      ctEditInfo: with TStringList.Create do try
        for i := Low(wbPERKFunctions) to High(wbPERKFunctions) do
          if wbPERKFunctions[i].FunctionType = FunctionType then
            if (wbPERKFunctions[i].Name <> '') then
              Add(wbPERKFunctions[i].Name);
        Sort;
        Result := CommaText;
      finally
        Free;
      end;
    else
      if (aInt < Low(wbPERKFunctions)) or (aInt > High(wbPERKFunctions)) then
        case aType of
          ctToStr, ctToSummary: begin
            Result := aInt.ToString;
            if aType = ctToStr then
              Result := Result + ' <Warning: Unknown Function>';
          end;
          ctCheck: Result := '<Warning: Unknown Function>';
        end
      else
        case aType of
          ctToStr, ctToSummary, ctToEditValue: begin
            Result := wbPERKFunctions[Integer(aInt)].Name;
            if (aType = ctToStr) and (wbPERKFunctions[Integer(aInt)].FunctionType <> FunctionType) then
              Result := Result + ' <Warning: Value out of Bounds for this Entry Point>';
          end;
          ctCheck:
            if wbPERKFunctions[Integer(aInt)].FunctionType <> FunctionType then
              Result := '<Warning: Value out of Bounds for this Entry Point>'
            else
              Result := '';
        end;
    end;
  end;
end;

function wbPerkDATAFunctionToInt(const aString: string; const aElement: IwbElement): Int64;
var
  Container     : IwbContainerElementRef;
  EntryPointVar : Variant;
  EntryPoint    : Integer;
  s             : string;
  i             : Integer;
begin
  s := Trim(aString);

  Result := StrToInt64Def(s, Low(Integer));
  if Result <> Low(Integer) then
    Exit;

  if s = '' then
    raise Exception.Create('"" is not a valid value for this field');

  if not Supports(aElement, IwbContainerElementRef, Container) then
    raise Exception.Create('Could not resolve Entry Point');

  EntryPointVar := Container.ElementNativeValues['..\Entry Point'];
  if VarIsNull(EntryPointVar) or VarIsClear(EntryPointVar) then
    raise Exception.Create('Could not resolve Entry Point');

  EntryPoint := EntryPointVar;
  if (EntryPoint < Low(wbPERKEntryPoints)) or (EntryPoint > High(wbPERKEntryPoints)) then
    raise Exception.Create('Unknown Entry Point #'+IntToStr(EntryPoint));

  with wbPERKEntryPoints[EntryPoint] do
    for i := Low(wbPERKFunctions) to High(wbPERKFunctions) do
      if wbPERKFunctions[i].FunctionType = FunctionType then
        if SameText(s, wbPERKFunctions[i].Name) then begin
          Result := i;
          Exit;
        end;

  raise Exception.Create('"'+s+'" is not valid for this Entry Point');
end;

procedure wbPerkDATAFunctionAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  NewFunction : Integer;
  Container   : IwbContainerElementRef;
  OldParamType: Integer;
  NewParamType: Integer;
begin
  NewFunction := aNewValue;
  if (NewFunction < Low(wbPERKFunctions)) or (NewFunction > High(wbPERKFunctions)) then
    Exit;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    Exit;

  OldParamType := Container.ElementNativeValues['..\..\..\Entry Point Function Parameters\EPFT'];
  NewParamType := Ord(wbPERKFunctions[NewFunction].ParamType);

  if (OldParamType = NewParamType) and not VarSameValue(aOldValue, aNewValue) and (NewFunction in [4,5]) then
    Container.ElementNativeValues['..\..\..\Entry Point Function Parameters\EPFT'] := 0;

  Container.ElementNativeValues['..\..\..\Entry Point Function Parameters\EPFT'] := NewParamType;
end;

function wbPerkEPFTToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container       : IwbContainerElementRef;
  FunctionTypeVar : Variant;
  FunctionType    : Integer;
//  i               : Integer;
begin
  case aType of
    ctToStr, ctToSummary: begin
      Result := aInt.ToString;
      if aType = ctToStr then
        Result := Result + ' <Warning: Could not resolve Function>';
    end;
    ctToEditValue: Result := aInt.ToString;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 2);
      Exit;
    end;
    ctCheck: Result := '<Warning: Could not resolve Function>';
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;

  if not Supports(aElement, IwbContainerElementRef, Container) then
    Exit;

  FunctionTypeVar := Container.ElementNativeValues['..\..\DATA\Entry Point\Function'];
  if VarIsNull(FunctionTypeVar) or VarIsClear(FunctionTypeVar) then
    Exit;

  FunctionType := FunctionTypeVar;
  if (FunctionType < Low(wbPERKFunctions)) or (FunctionType > High(wbPERKFunctions)) then begin
    case aType of
      ctToStr, ctToSummary: begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: Unknown Function #'+IntToStr(FunctionType)+'>';
      end;
      ctCheck: Result := '<Warning: Unknown Function #'+IntToStr(FunctionType)+'>';
    end;
    Exit;
  end;

  with wbPERKFunctions[FunctionType] do begin
    case aType of
      ctEditType: Result := 'ComboBox';
      ctEditInfo: Result := '"' + wbPERKFunctionParams[ParamType] + '"';
    else
      if (aInt < Ord(Low(wbPERKFunctionParams))) or (aInt > Ord(High(wbPERKFunctionParams))) then
        case aType of
          ctToStr, ctToSummary: begin
            Result := aInt.ToString;
            if aType = ctToStr then
              Result := Result + ' <Warning: Unknown Function Param Type>';
          end;
          ctCheck: Result := '<Warning: Unknown Function Param Type>';
        end
      else
        case aType of
          ctToStr, ctToSummary, ctToEditValue: begin
            Result := wbPERKFunctionParams[TPERKEntryPointFunctionParamType(aInt)];
            if (aType = ctToStr) and (TPERKEntryPointFunctionParamType(aInt) <> ParamType) then
              Result := Result + ' <Warning: Value out of Bounds for this Function>';
          end;
          ctCheck:
            if TPERKEntryPointFunctionParamType(aInt) <> ParamType then
              Result := Result + ' <Warning: Value out of Bounds for this Function>'
            else
              Result := '';
        end;
    end;
  end;
end;

function wbPerkEPFTToInt(const aString: string; const aElement: IwbElement): Int64;
var
  Container       : IwbContainerElementRef;
  FunctionTypeVar : Variant;
  FunctionType    : Integer;
  s               : string;
//  i               : Integer;
  j               : TPERKEntryPointFunctionParamType;
begin
  s := Trim(aString);

  Result := StrToInt64Def(s, Low(Integer));
  if Result <> Low(Integer) then
    Exit;

  if s = '' then
    raise Exception.Create('"" is not a valid value for this field');

  if not Supports(aElement, IwbContainerElementRef, Container) then
    raise Exception.Create('Could not resolve Function');

  FunctionTypeVar := Container.ElementNativeValues['..\..\DATA\Entry Point\Function'];
  if VarIsNull(FunctionTypeVar) or VarIsClear(FunctionTypeVar) then
    raise Exception.Create('Could not resolve Function');

  FunctionType := FunctionTypeVar;
  if (FunctionType < Low(wbPERKFunctions)) or (FunctionType > High(wbPERKFunctions)) then
    raise Exception.Create('Unknown Function #'+IntToStr(FunctionType));

  with wbPERKFunctions[FunctionType] do begin
    for j := Low(wbPERKFunctionParams) to High(wbPERKFunctionParams) do
      if SameText(s, wbPERKFunctionParams[j]) then begin
        if j <> ParamType then
          raise Exception.Create('"'+s+'" is not a valid Parameter Type for Function "'+Name+'"');
        Result := Ord(j);
        Exit;
      end;
  end;

  raise Exception.Create('"'+s+'" is not a valid Parameter Type');
end;

procedure wbPerkEPFTAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  i: Integer;
  Container: IwbContainerElementRef;
begin
  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  i := aNewValue;

  if (i < Ord(Low(wbPERKFunctionParams))) or (i> Ord(High(wbPERKFunctionParams))) then
    Exit;

  if not Supports(aElement.Container, IwbContainerElementRef, Container) then
    Exit;

  Container.RemoveElement('EPFD');
  Container.RemoveElement('EPF2');
  Container.RemoveElement('EPF3');
  Container.RemoveElement('Embedded Script');

  case TPERKEntryPointFunctionParamType(i) of
    epfpFloat, epfpFloatFloat, epfpLeveledItem:
      Container.Add('EPFD', True);
    epfpScript: begin
      Container.Add('EPF2', True);
      Container.Add('EPF3', True);
      Container.Add('SCHR', True);
    end;
  end;
end;

function wbActorTemplateUseTraits(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000001) <> 0;
  end;
end;

function wbActorTemplateUseStats(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000002) <> 0;
  end;
end;

function wbActorAutoCalcDontShow(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Flags'];
    Result := (i and $00000010) <> 0;
  end;
end;

function wbActorTemplateUseStatsAutoCalc(const aElement: IwbElement): Boolean;
begin
  if not wbActorTemplateHide then
    Result := False
  else
    Result := wbActorTemplateUseStats(aElement) or wbActorAutoCalcDontShow(aElement);
end;

function wbActorTemplateUseFactions(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000004) <> 0;
  end;
end;

function wbActorTemplateUseActorEffectList(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000008) <> 0;
  end;
end;

function wbActorTemplateUseAIData(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000010) <> 0;
  end;
end;

function wbActorTemplateUseAIPackages(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000020) <> 0;
  end;
end;

function wbActorTemplateUseModelAnimation(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000040) <> 0;
  end;
end;

function wbCREASoundsDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbActorTemplateUseModelAnimation(aElement) or wbActorSoundsDontShow(aElement);
end;

function wbActorTemplateUseBaseData(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000080) <> 0;
  end;
end;

function wbActorTemplateUseInventory(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000100) <> 0;
  end;
end;

function wbActorTemplateUseScript(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  if not wbActorTemplateHide then Exit;

  Element := GetElementFromUnion(aElement);
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if Assigned(MainRecord) then begin
    i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
    Result := (i and $00000200) <> 0;
  end;
end;

procedure wbMGEFAfterLoad(const aElement: IwbElement);
var
  Container     : IwbContainerElementRef;
  MainRecord    : IwbMainRecord;
  OldActorValue : Int64;
  NewActorValue : Int64;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    OldActorValue := Container.ElementNativeValues['DATA - Data\Actor Value'];
    NewActorValue := OldActorValue;
    case Integer(Container.ElementNativeValues['DATA - Data\Archtype']) of
      01, //Script
      02, //Dispel
      03, //Cure Disease
      13, //Light
      16, //Lock
      17, //Open
      18, //Bound Item
      19, //Summon Creature
      30, //Cure Paralysis
      31, //Cure Addiction
      32, //Cure Poison
      33: //Concussion
        NewActorValue := -1;
      11: //Invisibility
        NewActorValue := 48; //Invisibility
      12: //Chameleon
        NewActorValue := 49; //Chameleon
      24: //Paralysis
        NewActorValue := 47; //Paralysis
    end;
    if OldActorValue <> NewActorValue then
      Container.ElementNativeValues['DATA - Data\Actor Value'] := NewActorValue;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPACKAfterLoad(const aElement: IwbElement);
var
  Container     : IwbContainerElementRef;
  MainRecord    : IwbMainRecord;
  NewContainer  : IwbContainerElementRef;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    case Integer(Container.ElementNativeValues['PKDT - General\Type']) of
       0: begin {Find}
         Container.Add('PTDT');
       end;
       1: begin {Follow}
         Container.Add('PKFD');
       end;
       2: begin {Escort}
       end;
       3: begin {Eat}
         Container.Add('PTDT');
         Container.Add('PKED');
       end;
       4: begin {Sleep}
         if not Container.ElementExists['Locations'] then
           if Supports(Container.Add('Locations'), IwbContainerElementRef, NewContainer) then
             NewContainer.ElementEditValues['PLDT - Location 1\Type'] := 'Near editor location';
       end;
       5: begin {Wander}
       end;
       6: begin {Travel}
       end;
       7: begin {Accompany}
       end;
       8: begin {Use Item At}
       end;
       9: begin {Ambush}
       end;
      10: begin {Flee Not Combat}
      end;
      12: begin {Sandbox}
      end;
      13: begin {Patrol}
         if not Container.ElementExists['Locations'] then
           if Supports(Container.Add('Locations'), IwbContainerElementRef, NewContainer) then
             NewContainer.ElementEditValues['PLDT - Location 1\Type'] := 'Near linked reference';
        Container.Add('PKPT');
      end;
      14: begin {Guard}
      end;
      15: begin {Dialogue}
      end;
      16: begin {Use Weapon}
      end;
    end;

  finally
    wbEndInternalEdit;
  end;
end;

procedure wbNPCAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
//  BaseRecord : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if Container.ElementNativeValues['NAM5'] > 255 then
      Container.ElementNativeValues['NAM5'] := 255;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbREFRAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  BaseRecord : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    Container.RemoveElement('RCLR');

    if Container.ElementExists['Ammo'] then begin
      BaseRecord := MainRecord.BaseRecord;
      if Assigned(BaseRecord) and (BaseRecord.Signature <> 'WEAP') then
        Container.RemoveElement('Ammo');
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbINFOAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if (Integer(Container.ElementNativeValues['DATA\Flags 1']) and $80) = 0 then
      Container.RemoveElement('DNAM');

    Container.RemoveElement('SNDD');

    if Container.ElementNativeValues['DATA\Type'] = 3 {Persuasion} then
      Container.ElementNativeValues['DATA\Type'] := 0 {Topic};
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbCELLAfterLoad(const aElement: IwbElement);
var
  Container    : IwbContainerElementRef;
//  Container2   : IwbContainerElementRef;
  MainRecord   : IwbMainRecord;
//  i            : Integer;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if (not Container.ElementExists['XCLW']) and ((Integer(Container.ElementNativeValues['DATA']) and $02) <> 0) then begin
      Container.Add('XCLW', True);
      Container.ElementEditValues['XCLW'] := 'Default';
    end;

    if (not Container.ElementExists['XNAM']) and ((Integer(Container.ElementNativeValues['DATA']) and $02) <> 0) then
      Container.Add('XNAM', True);

//    if Supports(Container.ElementBySignature[XCLR], IwbContainerElementRef, Container2) then begin
//      for i:= Pred(Container2.ElementCount) downto 0 do
//        if not Supports(Container2.Elements[i].LinksTo, IwbMainRecord, MainRecord) or (MainRecord.Signature <> 'REGN') then
//          Container2.RemoveElement(i);
//      if Container2.ElementCount < 1 then
//        Container2.Remove;
//    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbEmbeddedScriptAfterLoad(const aElement: IwbElement);
var
  Container: IwbContainerElementRef;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Supports(aElement, IwbContainerElementRef, Container) then
      Exit;

    if Container.ElementCount < 1 then
      Exit;

    if Container.ElementEditValues['SCHR\Type'] = 'Quest' then
      Container.ElementEditValues['SCHR\Type'] := 'Object';
  finally
    wbEndInternalEdit;
  end;
end;


procedure wbSOUNAfterLoad(const aElement: IwbElement);
var
  Container: IwbContainerElementRef;
  MainRecord   : IwbMainRecord;
  OldCntr: IwbContainerElementRef;
  NewCntr: IwbContainerElementRef;
  NewCntr2: IwbContainerElementRef;
  i: Integer;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if Container.ElementExists['SNDD'] then
      Exit;

    if not Supports(Container.RemoveElement('SNDX - Sound Data'), IwbContainerElementRef, OldCntr) then
      Exit;

    if not Supports(Container.Add('SNDD', True), IwbContainerElementRef, NewCntr) then
      Exit;

    for i := 0 to Pred(Min(OldCntr.ElementCount, NewCntr.ElementCount)) do
      NewCntr.Elements[i].Assign(Low(Integer), OldCntr.Elements[i], False);

    if not Supports(NewCntr.ElementByName['Attenuation Curve'], IwbContainerElementRef, NewCntr2) then
      Assert(False);
    Assert(NewCntr2.ElementCount = 5);

    if Supports(Container.RemoveElement('ANAM'), IwbContainerElementRef, OldCntr) then begin
      Assert(OldCntr.ElementCount = 5);
      for i := 0 to Pred(Min(OldCntr.ElementCount, NewCntr2.ElementCount)) do
        NewCntr2.Elements[i].Assign(Low(Integer), OldCntr.Elements[i], False);
    end else begin
      NewCntr2.Elements[0].NativeValue := 100;
      NewCntr2.Elements[1].NativeValue := 50;
      NewCntr2.Elements[2].NativeValue := 20;
      NewCntr2.Elements[3].NativeValue := 5;
      NewCntr2.Elements[4].NativeValue := 0;
    end;

    if not Supports(NewCntr.ElementByName['Reverb Attenuation Control'], IwbContainerElementRef, NewCntr2) then
      Assert(False);

    if Supports(Container.RemoveElement('GNAM'), IwbContainerElementRef, OldCntr) then
      NewCntr2.Assign(Low(Integer), OldCntr, False)
    else
      NewCntr2.NativeValue := 80;

    if not Supports(NewCntr.ElementByName['Priority'], IwbContainerElementRef, NewCntr2) then
      Assert(False);

    if Supports(Container.RemoveElement('HNAM'), IwbContainerElementRef, OldCntr) then
      NewCntr2.Assign(Low(Integer), OldCntr, False)
    else
      NewCntr2.NativeValue := 128;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbWATRAfterLoad(const aElement: IwbElement);
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Assigned(aElement) then
      Exit;

    var lMainRecord : IwbMainRecord;
    if not Supports(aElement, IwbMainRecord, lMainRecord) then
      Exit;

    if lMainRecord.ElementExists['DATA - Visual Data'] then begin

      if not Assigned(lMainRecord.ElementByName['DNAM - Visual Data']) then
        lMainRecord.Add('DNAM', True);

      var lDNAM := lMainRecord.ElementByName['DNAM - Visual Data'] as IwbContainerElementRef;

      var lDATA := lMainRecord.ElementByName['DATA - Visual Data'] as IwbContainerElementRef;

      for var i := 0 to Pred(lDATA.ElementCount - 1) do begin
        lDNAM.Elements[i].Assign(Low(Integer), lDATA.Elements[i], False);
      end;

      lMainRecord.RemoveElement('DATA - Visual Data');
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbWEAPAfterLoad(const aElement: IwbElement);
var
  Container: IwbContainerElementRef;
  MainRecord   : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if not Container.ElementExists['DNAM'] then
      Exit;

    if Container.ElementNativeValues['DNAM\Animation Multiplier'] = 0.0 then
      Container.ElementNativeValues['DNAM\Animation Multiplier'] := 1.0;
    if Container.ElementNativeValues['DNAM\Animation Attack Multiplier'] = 0.0 then
      Container.ElementNativeValues['DNAM\Animation Attack Multiplier'] := 1.0;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbEFSHAfterLoad(const aElement: IwbElement);
var
  Container: IwbContainerElementRef;
  MainRecord   : IwbMainRecord;
  FullParticleBirthRatio : Extended;
  PersistantParticleBirthRatio : Extended;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if not Container.ElementExists['DATA'] then
      Exit;

    if MainRecord.Version > 14 then
      Exit;

    FullParticleBirthRatio := Container.ElementNativeValues['DATA\Particle Shader - Full Particle Birth Ratio'];
    PersistantParticleBirthRatio := Container.ElementNativeValues['DATA\Particle Shader - Persistant Particle Birth Ratio'];

    if ((FullParticleBirthRatio <> 0) and (FullParticleBirthRatio <= 1)) then begin
      FullParticleBirthRatio := FullParticleBirthRatio * 78.0;
      Container.ElementNativeValues['DATA\Particle Shader - Full Particle Birth Ratio'] := FullParticleBirthRatio;
    end;

    if ((PersistantParticleBirthRatio <> 0) and (PersistantParticleBirthRatio <= 1)) then begin
      PersistantParticleBirthRatio := PersistantParticleBirthRatio * 78.0;
      Container.ElementNativeValues['DATA\Particle Shader - Persistant Particle Birth Ratio'] := PersistantParticleBirthRatio;
    end;

  finally
    wbEndInternalEdit;
  end;
end;

procedure wbFACTAfterLoad(const aElement: IwbElement);
var
  Container: IwbContainerElementRef;
  MainRecord   : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Supports(aElement, IwbContainerElementRef, Container) then
      Exit;

    if Container.ElementCount < 1 then
      Exit;

    if not Container.ElementExists['CNAM'] then
      Exit;

    if not Supports(aElement, IwbMainRecord, MainRecord) then
      Exit;

    if MainRecord.IsDeleted then
      Exit;

    Container.RemoveElement('CNAM');
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbEFITAfterLoad(const aElement: IwbElement);
var
  Container : IwbContainerElementRef;
  Element   : IwbElement;
  ActorValue: Variant;
  MainRecord: IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Supports(aElement, IwbContainerElementRef, Container) then
      Exit;

    if Container.ElementCount < 1 then
      Exit;

    MainRecord := Container.ContainingMainRecord;
    if not Assigned(MainRecord) or MainRecord.IsDeleted then
      Exit;

    Element := Container.ElementByPath['..\EFID'];
    if not wbTryGetMainRecord(Element, MainRecord, 'MGEF') then
      Exit;

    ActorValue := MainRecord.ElementNativeValues['DATA - Data\Actor Value'];
    if VarIsNull(ActorValue) or VarIsClear(ActorValue) then
      Exit;

    if VarCompareValue(ActorValue, Container.ElementNativeValues['Actor Value']) <> vrEqual then
      Container.ElementNativeValues['Actor Value'] := ActorValue;
  finally
    wbEndInternalEdit;
  end;
end;

function wbPKDTFalloutBehaviorFlagsDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container : IwbContainer;
  SubRecord : IwbSubRecord;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  if Supports(Container, IwbSubRecord, SubRecord) then
    if SubRecord.SubRecordHeaderSize = 8 then
      Result := 1;
end;

function wbPKDTSpecificFlagsDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container : IwbContainer;
  SubRecord : IwbSubRecord;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  if Supports(Container, IwbSubRecord, SubRecord) then
    if SubRecord.SubRecordHeaderSize = 8 then
      Exit;
  Result := Container.ElementByName['Type'].NativeValue + 1;
end;

procedure TwbGameDefFO3.Define;
begin
  gdRecordFlags := wbInteger('Record Flags', itU32, wbFlags(wbFlagsList([])));

  gdMainRecordHeader := wbRecordHeader(RecordFlags);

  gdSizeOfMainRecordStruct := 24;

  IgnoreRecords.Add(XXXX);

  {>>> Enums <<<}

  gdActorValueEnum :=
    wbEnum([
      {0}  'Aggression',
      {1}  'Confidence',
      {2}  'Energy',
      {3}  'Responsibility',
      {4}  'Mood',
      {5}  'Strength',
      {6}  'Perception',
      {7}  'Endurance',
      {8}  'Charisma',
      {9}  'Intelligence',
      {10} 'Agility',
      {11} 'Luck',
      {12} 'Action Points',
      {13} 'Carry Weight',
      {14} 'Critical Chance',
      {15} 'Heal Rate',
      {16} 'Health',
      {17} 'Melee Damage',
      {18} 'Damage Resistance',
      {19} 'Poison Resistance',
      {20} 'Rad Resistance',
      {21} 'Speed Multiplier',
      {22} 'Fatigue',
      {23} 'Karma',
      {24} 'XP',
      {25} 'Perception Condition',
      {26} 'Endurance Condition',
      {27} 'Left Attack Condition',
      {28} 'Right Attack Condition',
      {29} 'Left Mobility Condition',
      {30} 'Right Mobility Condition',
      {31} 'Brain Condition',
      {32} 'Barter',
      {33} 'Big Guns',
      {34} 'Energy Weapons',
      {35} 'Explosives',
      {36} 'Lockpick',
      {37} 'Medicine',
      {38} 'Melee Weapons',
      {39} 'Repair',
      {40} 'Science',
      {41} 'Small Guns',
      {42} 'Sneak',
      {43} 'Speech',
      {44} 'Throwing (unused)',
      {45} 'Unarmed',
      {46} 'Inventory Weight',
      {47} 'Paralysis',
      {48} 'Invisibility',
      {49} 'Chameleon',
      {50} 'Night Eye',
      {51} 'Detect Life Range',
      {52} 'Fire Resistance',
      {53} 'Water Breathing',
      {54} 'Rad Level',
      {55} 'Bloody Mess',
      {56} 'Unarmed Damage',
      {57} 'Assistance',
      {58} 'Electric Resistance',
      {59} 'Frost Resistance',
      {60} 'Energy Resistance',
      {61} 'EMP Resistance',
      {62} 'Variable01',
      {63} 'Variable02',
      {64} 'Variable03',
      {65} 'Variable04',
      {66} 'Variable05',
      {67} 'Variable06',
      {68} 'Variable07',
      {69} 'Variable08',
      {70} 'Variable09',
      {71} 'Variable10',
      {72} 'Ignore Negative Effects'
    ], [
      -1, 'None'
    ]);

  wbFormTypeEnum :=
    wbEnum([], [
      4,   'Texture Set',
      5,   'Menu Icon',
      6,   'Global',
      7,   'Class',
      8,   'Faction',
      9,   'Head Part',
      11,  'Eyes',
      12,  'Race',
      13,  'Sound',
      14,  'Acoustic Space',
      16,  'Base Effect',
      17,  'Script',
      18,  'Land Texture',
      19,  'Object Effect',
      20,  'Actor Effect',
      21,  'Activator',
      22,  'Talking Activator',
      23,  'Terminal',
      24,  'Armor',
      25,  'Book',
      27,  'Container',
      28,  'Door',
      29,  'Ingredient',
      30,  'Light',
      31,  'Misc Item',
      32,  'Static',
      33,  'Static Collection',
      34,  'Movable Static',
      35,  'Placeable Water',
      36,  'Grass',
      37,  'Tree',
      38,  'Flora',
      39,  'Furniture',
      40,  'Weapon',
      41,  'Ammo',
      42,  'NPC',
      43,  'Creature',
      44,  'Leveled Creature',
      45,  'Leveled NPC',
      46,  'Key',
      47,  'Ingestible',
      48,  'Idle Marker',
      49,  'Note',
      50,  'Constructible Object',
      51,  'Projectile',
      52,  'Leveled Item',
      53,  'Weather',
      54,  'Climate',
      71,  'Quest',
      73,  'Package',
      74,  'Combat Style',
      75,  'Load Screen',
      76,  'Leveled Spell',
      77,  'Anim Object',
      78,  'Water Type',
      79,  'Effect Shader',
      81,  'Explosion',
      82,  'Debris',
      83,  'Imagespace',
      84,  'Imagespace Modifier',
      85,  'Form List',
      86,  'Perk',
      87,  'Body Part Data',
      88,  'Addon Node',
      91,  'Camera Shot',
      93,  'Voice Type',
      94,  'Impact Data',
      95,  'Impact Data Set',
      96,  'Armor Addon',
      97,  'Encounter Zone',
      98,  'Message',
      99,  'Ragdoll',
      102, 'Music Type'
    ]);

  wbMiscStatEnum :=
    wbEnum([
      {0}  'Quests Completed',
      {1}  'Locations Discovered',
      {2}  'People Killed',
      {3}  'Creatures Killed',
      {4}  'Locks Picked',
      {5}  'Computers Hacked',
      {6}  'Stimpaks Taken',
      {7}  'Rad-X Taken',
      {8}  'RadAway Taken',
      {9}  'Chems Taken',
      {10} 'Times Addicted',
      {11} 'Mines Disarmed',
      {12} 'Speech Successes',
      {13} 'Pockets Picked',
      {14} 'Pants Exploded',
      {15} 'Books Read',
      {16} 'Bobbleheads Found',
      {17} 'Weapons Created',
      {18} 'People Mezzed',
      {19} 'Captives Rescued',
      {20} 'Sandman Kills',
      {21} 'Paralyzing Punches',
      {22} 'Robots Disabled',
      {23} 'Contracts Completed',
      {24} 'Corpses Eaten',
      {25} 'Mysterious Stranger Visits'
    ]);

  wbObjectTypeEnum :=
    wbEnum([
      {0}  'NONE',
      {1}  'Activators',
      {2}  'Armor',
      {3}  'Books',
      {4}  'Clothing',
      {5}  'Containers',
      {6}  'Doors',
      {7}  'Ingredients',
      {8}  'Lights',
      {9}  'Misc',
      {10} 'Flora',
      {11} 'Furniture',
      {12} 'Weapons: Any',
      {13} 'Ammo',
      {14} 'NPCs',
      {15} 'Creatures',
      {16} 'Keys',
      {17} 'Alchemy',
      {18} 'Food',
      {19} 'All: Combat Wearable',
      {20} 'All: Wearable',
      {21} 'Weapons: Ranged',
      {22} 'Weapons: Melee',
      {23} 'Weapons: NONE',
      {24} 'Actor Effects: Any',
      {25} 'Actor Effects: Range Target',
      {26} 'Actor Effects: Range Touch',
      {27} 'Actor Effects: Range Self'
      ], [
      29, 'Actors: Any'
    ]);

  wbPlayerActionEnum :=
    wbEnum([
      {0}  '',
      {1}  'Swinging Melee Weapon',
      {2}  'Throwing Grenade',
      {3}  'Fire Weapon',
      {4}  'Lay Mine',
      {5}  'Z Key Object',
      {6}  'Jumping',
      {7}  'Knocking over Objects',
      {8}  'Stand on Table/Chair',
      {9}  'Iron Sites',
      {10} 'Destroying Object'
    ]);

  wbSkillEnum :=
    wbEnum([
      {0}  'Barter',
      {1}  'Big Guns',
      {2}  'Energy Weapons',
      {3}  'Explosives',
      {4}  'Lockpick',
      {5}  'Medicine',
      {6}  'Melee Weapons',
      {7}  'Repair',
      {8}  'Science',
      {9}  'Small Guns',
      {10} 'Sneak',
      {11} 'Speech',
      {12} 'Throwing (unused)',
      {13} 'Unarmed'
    ], [
      -1, 'None'
    ]);

  wbSoundLevelEnum :=
    wbEnum([
      {0} 'Loud',
      {1} 'Normal',
      {2} 'Silent'
    ]);

  wbVatsActionEnum :=
    wbEnum([
      {0}  'Unarmed Attack',
      {1}  'One Hand Melee Attack',
      {2}  'Two Hand Melee Attack',
      {3}  'Fire Pistol',
      {4}  'Fire Rifle',
      {5}  'Fire Handle Weapon',
      {6}  'Fire Launcher',
      {7}  'Throw Grenade',
      {8}  'Place Mine',
      {9}  'Reload',
      {10} 'Crouch',
      {11} 'Stand',
      {12} 'Switch Weapon',
      {13} 'Toggle Weapon Drawn',
      {14} 'Heal',
      {15} 'Player Death'
    ]);

  wbVatsValueFunctionEnum :=
    wbEnum([
      {0}  'Weapon Is',
      {1}  'Weapon In List',
      {2}  'Target Is',
      {3}  'Target In List',
      {4}  'Target Distance',
      {5}  'Target Part',
      {6}  'VATS Action',
      {7}  'Is Success',
      {8}  'Is Critical',
      {9}  'Critical Effect Is',
      {10} 'Critical Effect In List',
      {11} 'Is Fatal',
      {12} 'Explode Part',
      {13} 'Dismember Part',
      {14} 'Cripple Part',
      {15} 'Weapon Type Is',
      {16} 'Is Stranger',
      {17} 'Is Paralyzing Palm'
    ]);

  wbWeaponAnimTypeEnum :=
    wbEnum([
      {0}  'Hand to Hand',
      {1}  'Melee (1 Hand)',
      {2}  'Melee (2 Hand)',
      {3}  'Pistol - Ballistic (1 Hand)',
      {4}  'Pistol - Energy (1 Hand)',
      {5}  'Rifle - Ballistic (2 Hand)',
      {6}  'Rifle - Automatic (2 Hand)',
      {7}  'Rifle - Energy (2 Hand)',
      {8}  'Handle (2 Hand)',
      {9}  'Launcher (2 Hand)',
      {10} 'Grenade Throw (1 Hand)',
      {11} 'Land Mine (1 Hand)',
      {12} 'Mine Drop (1 Hand)'
    ]);

  {>>> Flags <<<}

  wbMODD :=
    wbInteger(MODD, 'FaceGen Model Flags', itU8,
      wbFlags([
        {0} 'Head',
        {1} 'Torso',
        {2} 'Right Hand',
        {3} 'Left Hand'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbMOSD :=
    wbInteger(MOSD, 'FaceGen Model Flags', itU8,
      wbFlags([
        {0} 'Head',
        {1} 'Torso',
        {2} 'Right Hand',
        {3} 'Left Hand'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  {>>> Common Defs <<<}

  wbActorValue := wbInteger('Actor Value', itS32, ActorValueEnum);
  wbBIPL := wbFormIDCk(BIPL, 'Biped Model List', [FLST]);
  wbDESC := wbStringKC(DESC, 'Description', 0, cpTranslate);
  wbDESCReq := wbStringKC(DESC, 'Description', 0, cpTranslate).SetRequired;
  wbEDID := wbString(EDID, 'Editor ID').IncludeFlag(dfKeepInPartialForm); // not cpBenign according to Arthmoor
  wbEDIDReq := wbString(EDID, 'Editor ID').SetRequired.IncludeFlag(dfKeepInPartialForm); // not cpBenign according to Arthmoor
  wbEDIDReqKC := wbStringKC(EDID, 'Editor ID').SetRequired.IncludeFlag(dfKeepInPartialForm); // not cpBenign according to Arthmoor
  wbEFID := wbFormIDCk(EFID, 'Base Effect', [MGEF]);
  wbETYP := wbInteger(ETYP, 'Equipment Type', itS32, wbEquipTypeEnum);
  wbETYPReq := wbInteger(ETYP, 'Equipment Type', itS32, wbEquipTypeEnum).SetRequired;
  wbFULL := wbStringKC(FULL, 'Name', 0, cpTranslate);
  wbFULLReq := wbStringKC(FULL, 'Name', 0, cpTranslate).SetRequired;
  wbMODS := wbArrayS(MODS, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO2S := wbArrayS(MO2S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO3S := wbArrayS(MO3S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO4S := wbArrayS(MO4S, 'Alternate Textures', wbAlternateTexture, -1);
  wbREPL := wbFormIDCkNoReach(REPL, 'Repair List', [FLST]);
  wbSCRI := wbFormIDCk(SCRI, 'Script', [SCPT]);
  wbXLCM := wbInteger(XLCM, 'Level Modifier', itS32);
  wbXSCL := wbFloat(XSCL, 'Scale');
  wbYNAM := wbFormIDCk(YNAM, 'Sound - Pick Up', [SOUN]);
  wbZNAM := wbFormIDCk(ZNAM, 'Sound - Drop', [SOUN]);

  {>>> TwbSignatures <<<}

  wbConditionBaseObjects :=
    [ACTI, ALCH, AMMO, ARMA, ARMO, ASPC, BOOK, CONT, CREA, DOOR,
     FURN, GRAS, IDLM, KEYM, LIGH, LVLC, LVLN, MISC, MSTT, NOTE,
     NPC_, PROJ, PWAT, SCOL, SOUN, STAT, TACT, TERM, TREE, WEAP];

  {>>> Struct Members <<<}

  wbConditionVATSValueParameters := [
    {0}  wbFormIDCkNoReach('Weapon', [WEAP]),
    {1}  wbFormIDCkNoReach('Weapon List', [FLST], [WEAP]),
    {2}  wbFormIDCkNoReach('Target', [CREA, NPC_]),
    {3}  wbFormIDCkNoReach('Target List', [FLST], [CREA, NPC_]),
    {4}  wbUnused(4),
    {5}  wbInteger('Target Part', itS32, ActorValueEnum),
    {6}  wbInteger('VATS Action', itU32, wbVatsActionEnum),
    {7}  wbUnused(4).IncludeFlag(dfZeroSortKey),
    {8}  wbUnused(4).IncludeFlag(dfZeroSortKey),
    {9}  wbFormIDCkNoReach('Critical Effect', [SPEL]),
    {10} wbFormIDCkNoReach('Critical Effect List', [FLST], [SPEL]),
    {11} wbUnused(4).IncludeFlag(dfZeroSortKey),
    {12} wbUnused(4).IncludeFlag(dfZeroSortKey),
    {13} wbUnused(4).IncludeFlag(dfZeroSortKey),
    {14} wbUnused(4).IncludeFlag(dfZeroSortKey),
    {15} wbInteger('Weapon Type', itU32, wbWeaponAnimTypeEnum),
    {16} wbUnused(4).IncludeFlag(dfZeroSortKey),
    {17} wbUnused(4).IncludeFlag(dfZeroSortKey)
  ];

  wbConditionParameters := [
    //Misc
    {0}  wbUnknown(4),
    {1}  wbByteArray('None', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {2}  wbInteger('Integer', itS32),
    {3}  wbInteger('Quest Stage', itS32, wbConditionQuestStageToStr, wbQuestStageToInt),
    {4}  wbInteger('Variable Name', itS32, wbConditionVariableNameToStr, wbConditionVariableNameToInt),
    {5}  wbUnion('VATS Value Param', wbConditionVATSValueParam, wbConditionVATSValueParameters),

    //Enums
    {6}  wbInteger('Actor Value', itS32, ActorValueEnum),
    {7}  wbInteger('Alignment', itU32, wbAlignmentEnum),
    {8}  wbInteger('Axis', itU32, wbAxisEnum),
    {9}  wbInteger('Body Location', itS32, wbBodyLocationEnum),
    {10} wbInteger('Creature Type', itU32, wbCreatureTypeEnum),
    {11} wbInteger('Crime Type', itU32, wbCrimeTypeEnum),
    {12} wbInteger('Critical Stage', itU32, wbCriticalStageEnum),
    {13} wbInteger('Equip Type', itU32, wbEquipTypeEnum),
    {14} wbInteger('Form Type', itU32, wbFormTypeEnum),
    {15} wbInteger('Menu Mode', itU32, wbMenuModeEnum),
    {16} wbInteger('Misc Stat', itU32, wbMiscStatEnum),
    {17} wbInteger('Player Action', itU32, wbPlayerActionEnum),
    {18} wbInteger('Sex', itU32, wbSexEnum),
    {19} wbInteger('VATS Value Function', itU32, wbVATSValueFunctionEnum),

    //FormIDs
    {20} wbFormIDCkNoReach('Actor', [ACHR, ACRE, PLYR, TRGT], True),
    {21} wbFormIDCkNoReach('Actor Base', [CREA, NPC_]),
    {22} wbFormIDCkNoReach('Base Effect', [MGEF]),
    {23} wbFormIDCkNoReach('Base Object', wbConditionBaseObjects + [FLST], wbConditionBaseObjects),
    {24} wbFormIDCkNoReach('Cell', [CELL]),
    {25} wbFormIDCkNoReach('Class', [CLAS]),
    {26} wbFormIDCkNoReach('Effect Item', [ALCH, ENCH, INGR, SPEL]),
    {27} wbFormIDCkNoReach('Encounter Zone', [ECZN]),
    {28} wbFormIDCkNoReach('Faction', [FACT]),
    {29} wbFormIDCkNoReach('Form List', [FLST]),
    {30} wbFormIDCkNoReach('Furniture', [FLST, FURN], [FURN]),
    {31} wbFormIDCkNoReach('Global', [GLOB]),
    {32} wbFormIDCkNoReach('Idle', [IDLE]),
    {33} wbFormIDCkNoReach('Inventory Object', [ALCH, AMMO, ARMO, BOOK, FLST, KEYM, MISC, NOTE, WEAP]),
    {34} wbFormIDCkNoReach('Note', [NOTE]),
    {35} wbFormIDCkNoReach('Owner', [FACT,NPC_,NULL]).SetToStr(wbConditionOwnerToStr),
    {36} wbFormIDCkNoReach('Package', [PACK]),
    {37} wbFormIDCkNoReach('Perk', [PERK]),
    {38} wbFormIDCkNoReach('Quest', [QUST]),
    {39} wbFormIDCkNoReach('Race', [RACE]),
    {40} wbFormIDCkNoReach('Reference', [ACHR, ACRE, PBEA, PGRE, PLYR, PMIS, REFR, TRGT], True),
    {41} wbFormIDCkNoReach('Voice Type', [VTYP]),
    {42} wbFormIDCkNoReach('Weapon', [WEAP]),
    {43} wbFormIDCkNoReach('Weather', [WTHR]),
    {44} wbFormIDCkNoReach('Worldspace', [WRLD])
  ];

  {>>> Record members <<<}

  wbAIDT :=
    wbStruct(AIDT, 'AI Data', [
      wbInteger('Aggression', itU8, wbAggressionEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Confidence', itU8, wbConfidenceEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Energy Level', itU8),
      wbInteger('Responsibility', itU8),
      wbInteger('Mood', itU8, wbMoodEnum),
      wbUnused(3),
      wbInteger('Buys/Sells and Services', itU32, wbServiceFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Teaches', itS8, wbSkillEnum),
      wbInteger('Maximum training level', itU8).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbTrainingLevelToStr),
      wbInteger('Assistance', itS8, wbAssistanceEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Aggro Radius Behavior', itU8, wbBoolEnum).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbAggroRadiusToStr),
      wbInteger('Aggro Radius', itS32)
    ]).SetSummaryKeyOnValue([0, 1, 9, 2, 3, 4, 10, 8, 6])
      .SetSummaryPrefixSuffixOnValue(6, 'Services {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetDontShow(wbActorTemplateUseAIData)
      .SetRequired;

  wbBMDT :=
    wbStruct(BMDT, 'Biped Data', [
      wbInteger('Biped Flags', itU32,
        wbFlags([
          {0}  'Head',
          {1}  'Hair',
          {2}  'Upper Body',
          {3}  'Left Hand',
          {4}  'Right Hand',
          {5}  'Weapon',
          {6}  'PipBoy',
          {7}  'Backpack',
          {8}  'Necklace',
          {9}  'Headband',
          {10} 'Hat',
          {11} 'Eye Glasses',
          {12} 'Nose Ring',
          {13} 'Earrings',
          {14} 'Mask',
          {15} 'Choker',
          {16} 'Mouth Object',
          {17} 'Body AddOn 1',
          {18} 'Body AddOn 2',
          {19} 'Body AddOn 3'
        ])).IncludeFlag(dfSummaryNoName).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('General Flags', itU8,
          wbFlags(wbSparseFlags([
            5, 'Power Armor',
            6, 'Non-Playable',
            7, 'Heavy'
          ], False, 8), True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbUnused(3)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
        .SetRequired;

  wbCOED :=
    wbStructExSK(COED, [2], [0, 1], 'Extra Data', [
      wbFormIDCkNoReach('Owner', [NPC_, FACT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbUnion('Global Variable / Required Rank', wbCOEDOwnerDecider, [
        wbUnused(4).SetToStr(wbNothingWithout([])),
        wbFormIDCk('Global Variable', [GLOB, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbInteger('Required Rank', itU32)
      ]).IncludeFlag(dfSummaryExcludeEmpty),
      wbFloat('Item Condition')
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlagOnValue(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);

  wbCNTOs :=
    wbRArrayS('Items',
      wbRStructExSK([0], [1], 'Item', [
        wbStructExSK(CNTO, [0], [1], 'Item', [
          wbFormIDCk('Item', [ARMO, AMMO, MISC, WEAP, BOOK, LVLI, KEYM, ALCH, NOTE, MSTT{?}, STAT{?}]),
          wbInteger('Count', itS32).SetDefaultNativeValue(1)
        ])
        .SetSummaryKeyOnValue([1, 0])
        .SetSummaryPrefixSuffixOnValue(0, '', '')
        .SetSummaryPrefixSuffixOnValue(1, '', 'x')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryNoSortKey)
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse),
        wbCOED
      ]).IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse)
    );

  wbConditions :=
    wbRArray('Conditions',
      wbStructExSK(CTDA, [3,5,6,7], [2], 'Condition', [
      {0} wbInteger('Type', itU8, wbConditionTypeToStr, wbConditionTypeToInt).SetAfterSet(wbConditionTypeAfterSet),
      {1} wbUnused(3),
      {2} wbUnion('Comparison Value', wbConditionCompValueDecider, [
          {0} wbFloat('Comparison Value - Float'),
          {1} wbFormIDCk('Comparison Value - Global', [GLOB])
          ]),
      {3} wbInteger('Function', itU16, wbConditionFunctionToStr, wbConditionFunctionToInt),
      {4} wbUnused(2),
      {5} wbUnion('Parameter #1', wbConditionParam1Decider, wbConditionParameters),
      {6} wbUnion('Parameter #2', wbConditionParam2Decider, wbConditionParameters),
      {7} wbInteger('Run On', itU32,
            wbEnum([
            {0} 'Subject',
            {1} 'Target',
            {2} 'Reference',
            {3} 'Combat Target',
            {4} 'Linked Reference'
            ])).SetAfterSet(wbConditionRunOnAfterSet),
      {8} wbUnion('Reference', wbConditionReferenceDecider, [
            wbInteger('Unused', itU32, nil, cpIgnore),
            wbFormIDCkNoReach('Reference', [ACHR, ACRE, PBEA, PGRE, PLYR, PMIS, REFR], True)
          ])
      ]).SetOptionalFrom(7)
        .SetAfterLoad(wbConditionsfterLoad)
        .SetToStr(wbConditionToStr)
        .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse));

  wbDEST :=
    wbRStruct('Destructible', [
      wbStruct(DEST, 'Header', [
        wbInteger('Health', itS32),
        wbInteger('Count', itU8),
        wbInteger('VATS Targetable', itU8, wbBoolEnum),
        wbUnused(2)
      ]).SetSummaryKeyOnValue([0])
        .SetSummaryPrefixSuffixOnValue(0,'Health ','')
        .IncludeFlag(dfCollapsed, clpDestruction in DefineOptions.Collapse),
      wbRArray('Stages',
        wbRStruct('Stage', [
          wbStruct(DSTD, 'Destruction Stage Data', [
            wbInteger('Health %', itU8),
            wbInteger('Index', itU8),
            wbInteger('Damage Stage', itU8),
            wbInteger('Flags', itU8,
              wbFlags([
                {0} 'Cap Damage',
                {1} 'Disable',
                {2} 'Destroy'
              ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger('Self Damage per Second', itS32),
            wbFormIDCk('Explosion', [EXPL, NULL]),
            wbFormIDCk('Debris', [DEBR, NULL]),
            wbInteger('Debris Count', itS32)
          ], cpNormal, True)
          .SetSummaryKeyOnValue([0,5,6])
          .SetSummaryPrefixSuffixOnValue(0,'Health ','%')
          .SetSummaryDelimiterOnValue(', ')
          .IncludeFlagOnValue(dfSummaryExcludeNULL)
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpDestruction in DefineOptions.Collapse),
          wbRStructSK([0], 'Model', [
            wbString(DMDL, 'Model FileName'),
            wbModelInfo(DMDT)
          ]).SetSummaryKey([0])
            .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
          wbEmpty(DSTF, 'End Marker').SetRequired
        ]).SetSummaryKey([0, 1])
          .IncludeFlag(dfSummaryMembersNoName))
    ]).SetSummaryKey([0, 1])
      .SetSummaryDelimiter(': ')
      .IncludeFlag(dfSummaryMembersNoName);

  wbDODT :=
    wbStruct(DODT, 'Decal Data', [
      wbFloat('Min Width'),
      wbFloat('Max Width'),
      wbFloat('Min Height'),
      wbFloat('Max Height'),
      wbFloat('Depth'),
      wbFloat('Shininess'),
      wbStruct('Parallax', [
        wbFloat('Scale'),
        wbInteger('Passes', itU8)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Parallax',
          {1} 'Alpha - Blending',
          {2} 'Alpha - Testing'
        ], True)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2),
      wbByteColors('Color')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 9, 7])
      .SetSummaryPrefixSuffixOnValue(0, 'Width ', '')
      .SetSummaryPrefixSuffixOnValue(1, 'to ', ',')
      .SetSummaryPrefixSuffixOnValue(2, 'Height ', '')
      .SetSummaryPrefixSuffixOnValue(3, 'to ', ',')
      .SetSummaryPrefixSuffixOnValue(4, 'Depth ', ',')
      .SetSummaryPrefixSuffixOnValue(5, 'Shininess ', ',')
      .SetSummaryPrefixSuffixOnValue(6, 'Parallax (', '),')
      .SetSummaryPrefixSuffixOnValue(7, '{', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);

  wbEFIT :=
    wbStructSK(EFIT, [3, 4], '', [
      wbInteger('Magnitude', itU32),
      wbInteger('Area', itU32),
      wbInteger('Duration', itU32),
      wbInteger('Type', itU32, wbEffectTypeEnum),
      wbActorValue
    ]).SetAfterLoad(wbEFITAfterLoad)
      .SetToStr(wbEFITToStr)
      .SetRequired;

  var wbEffect :=
    wbRStruct('Effect', [
      wbEFID,
      wbEFIT,
      wbConditions
    ]).SetSummaryKey([0, 1, 2])
      .SetSummaryMemberPrefixSuffix(2, 'if ', '')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpEffects in DefineOptions.Collapse);

  wbEffects :=
    wbRArray('Effects', wbEffect);

  wbEffectsReq :=
    wbRArray('Effects', wbEffect).SetRequired;

  var wbHeadParts :=
    wbRArrayS('Parts',
      wbHeadPart(
        wbEnum([
          {0} 'Head',
          {1} 'Ears',
          {2} 'Mouth',
          {3} 'Teeth Lower',
          {4} 'Teeth Upper',
          {5} 'Tongue',
          {6} 'Left Eye',
          {7} 'Right Eye'
        ]),
        wbGenericModel(True),
        wbHeadPartsAfterSet)
    ).SetRequired;

  wbICON := wbRStruct('Icon', [
    wbString(ICON, 'Large Icon FileName'),
    wbString(MICO, 'Small Icon FileName')
  ]).SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, 'small: ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpIcon in DefineOptions.Collapse);

  wbICONReq := wbRStruct('Icon', [
    wbString(ICON, 'Large Icon FileName'),
    wbString(MICO, 'Small Icon FileName')
  ]).SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, 'small: ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpIcon in DefineOptions.Collapse).SetRequired;

  var wbBodyParts :=
    wbRArrayS('Parts',
      wbRStructSK([0], 'Part', [
        wbInteger(INDX, 'Index', itU32, wbBodyPartIndexEnum),
        wbICON,
        wbGenericModel(True)
      ]).SetSummaryKey([0, 2])
        .SetSummaryMemberPrefixSuffix(0, '[', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse)
    ).SetRequired;

  wbSCHRReq :=
    wbStruct(SCHR, 'Basic Script Data', [
      wbUnused(4),
      wbInteger('RefCount', itU32),
      wbInteger('CompiledSize', itU32),
      wbInteger('VariableCount', itU32),
      wbInteger('Type', itU16,
        wbEnum([
          {0} 'Object',
          {1} 'Quest'
        ], [
          $100, 'Effect'
        ])),
      wbInteger('Enabled', itU16, wbBoolEnum).SetDefaultNativeValue(1)
    ]).SetSummaryKeyOnValue([4, 2, 1, 3, 5])
      .SetSummaryPrefixSuffixOnValue(2, '{CompiledSize = ', ',')
      .SetSummaryPrefixSuffixOnValue(1, 'RefCount = ', ',')
      .SetSummaryPrefixSuffixOnValue(3, 'VariableCount = ', ',')
      .SetSummaryPrefixSuffixOnValue(5, 'Enabled = ', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpScriptData in DefineOptions.Collapse)
      .SetRequired;

  wbSCROs :=
    wbRArray('References',
      wbRUnion('', [
        wbFormID(SCRO, 'Global Reference'),
        wbInteger(SCRV, 'Local Variable', itU32)
      ])).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove);

  wbSLSD :=
    wbStructSK(SLSD, [0], 'Local Variable Data', [
      wbInteger('Index', itU32),
      wbUnused(12),
      wbInteger('IsLongOrShort', itU8, wbBoolEnum, cpCritical).IncludeFlag(dfSummaryExcludeEmpty),
      wbUnused(7)
    ]).SetSummaryKeyOnValue([0, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlagOnValue(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);

  wbEmbeddedScript :=
    wbRStruct('Embedded Script', [
      wbSCHRReq,
      wbByteArray(SCDA, 'Compiled Embedded Script'),
      wbStringScript(SCTX, 'Embedded Script Source').IncludeFlagOnValue(dfNoZeroTerminator),
      wbRArrayS('Local Variables',
        wbRStructSK([0], 'Local Variable', [
          wbSLSD,
          wbString(SCVR, 'Name', 0, cpCritical).SetRequired
        ]).SetSummaryKey([1, 0])
          .SetSummaryMemberPrefixSuffix(0, '(', ')')
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfSummaryNoSortKey)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
      wbSCROs
    ]).SetAfterLoad(wbEmbeddedScriptAfterLoad)
      .SetToStr(wbScriptToStr);

  wbEmbeddedScriptReq :=
    wbRStruct('Embedded Script', [
      wbSCHRReq,
      wbByteArray(SCDA, 'Compiled Embedded Script'),
      wbStringScript(SCTX, 'Embedded Script Source').IncludeFlagOnValue(dfNoZeroTerminator),
      wbRArrayS('Local Variables',
        wbRStructSK([0], 'Local Variable', [
          wbSLSD,
          wbString(SCVR, 'Name', 0, cpCritical).SetRequired
        ]).SetSummaryKey([1, 0])
          .SetSummaryMemberPrefixSuffix(0, '(', ')')
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfSummaryNoSortKey)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
      wbSCROs
    ]).SetAfterLoad(wbEmbeddedScriptAfterLoad)
      .SetToStr(wbScriptToStr)
      .IncludeFlag(dfSummaryExcludeEmpty)
      .SetRequired;

  wbSPLOs :=
    wbRArrayS('Actor Effects',
      wbFormIDCk(SPLO, 'Actor Effect', [SPEL])
    ).SetDontShow(wbActorTemplateUseActorEffectList);

  wbXESP :=
    wbStruct(XESP, 'Enable Parent', [
      wbFormIDCk('Reference', [PLYR, REFR, ACRE, ACHR, PGRE, PMIS, PBEA]),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Set Enable State to Opposite of Parent',
          {1} 'Pop In'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpEnableParent in DefineOptions.Collapse);


  RegisterRefRecordDef(ACHR, 'Placed NPC',
    wbFlags(wbFlagsList([
      10, 'Persistent',
      11, 'Initially Disabled',
      25, 'No AI Acquire'
    ])), [
    wbEDID,
    wbFormIDCk(NAME, 'Base', [NPC_]).SetRequired,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    {--- Ragdoll ---}
    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time').SetRequired,
      wbEmpty(XPPA, 'Patrol Script Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ])
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Leveled Actor ----}
    wbXLCM,

    {--- Merchant Container ----}
    wbFormIDCk(XMRC, 'Merchant Container', [REFR], True),

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2),
    wbFloat(XHLP, 'Health'),

    {--- Decals ---}
    wbRArrayS('Linked Decals',
      wbStructSK(XDCR, [0], 'Decal', [
        wbFormIDCk('Reference', [REFR]),
        wbUnknown
      ])
    ),

    {--- Linked Ref ---}
    wbFormIDCk(XLKR, 'Linked Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
    wbStruct(XCLP, 'Linked Reference Color', [
      wbByteColors('Link Start Color'),
      wbByteColors('Link End Color')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
          wbFloat('Delay')
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '(delay ', ')')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '{Parent Activate Only: ', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Enable Parent ---}
    wbXESP,

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),

    {--- Flags ---}
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- 3D Data ---}
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;

  RegisterRefRecordDef(ACRE, 'Placed Creature',
    wbFlags(wbFlagsList([
      10, 'Persistent',
      11, 'Initially Disabled',
      15, 'Visible When Distant',
      25, 'No AI Acquire'
    ])), [
    wbEDID,
    wbFormIDCk(NAME, 'Base', [CREA]).SetRequired,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time').SetRequired,
      wbEmpty(XPPA, 'Patrol Script Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ])
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Leveled Actor ----}
    wbXLCM,

    {--- Ownership ---}
    wbOwnership([XCMT, XCMO]),

    {--- Merchant Container ----}
    wbFormIDCk(XMRC, 'Merchant Container', [REFR], True),

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2),
    wbFloat(XHLP, 'Health'),

    {--- Decals ---}
    wbRArrayS('Linked Decals',
      wbStructSK(XDCR, [0], 'Decal', [
        wbFormIDCk('Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA]),
        wbUnknown
      ])
    ),

    {--- Linked Ref ---}
    wbFormIDCk(XLKR, 'Linked Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
    wbStruct(XCLP, 'Linked Reference Color', [
      wbByteColors('Link Start Color'),
      wbByteColors('Link End Color')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
          wbFloat('Delay')
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '(delay ', ')')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '{Parent Activate Only: ', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Enable Parent ---}
    wbXESP,

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),

    {--- Flags ---}
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- 3D Data ---}
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;

  RegisterRecordDef(ACTI, 'Activator',
    wbFlags(wbFlagsList([
      6, 'Has Tree LOD',
      9, 'On Local Map',
     10, 'Quest Item',
     15, 'Visible When Distant',
     16, 'Random Anim Start',
     17, 'Dangerous',
     19, 'Has Platform Specific Textures',
     25, 'Obstacle',
     26, 'Navmesh - Filter',
     27, 'Navmesh - Bounding Box',
     29, 'Child Can Use',
     30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbSCRI,
    wbDEST,
    wbFormIDCk(SNAM, 'Sound - Looping', [SOUN]),
    wbFormIDCk(VNAM, 'Sound - Activation', [SOUN]),
    wbFormIDCk(RNAM, 'Radio Station', [TACT]),
    wbFormIDCk(WNAM, 'Water Type', [WATR])
  ]);

  RegisterRecordDef(ALCH, 'Ingestible',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      29, 'Unknown 29'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULLReq,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbETYPReq,
    wbFloat(DATA, 'Weight').SetRequired,
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Value', itS32),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'No Auto-Calc',
          {1} 'Food Item',
          {2} 'Medicine'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbFormIDCk('Withdrawal Effect', [SPEL, NULL]),
      wbFloat('Addiction Chance'),
      wbFormIDCk('Sound - Consume', [SOUN]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 4, 3, 5, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbEffectsReq
  ]);

  RegisterRecordDef(AMMO, 'Ammunition', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULLReq,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, 'Data', [
      wbFloat('Speed'),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Ignores Normal Weapon Resistance',
          {1} 'Non-Playable'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbInteger('Value', itS32),
      wbInteger('Clip Rounds', itU8)
    ]).SetSummaryKeyOnValue([3, 4, 0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbStringKC(ONAM, 'Short Name', 0, cpTranslate)
  ]);

  RegisterRecordDef(ANIO, 'Animated Object', [
    wbEDIDReq,
    wbGenericModel(True),
    wbFormIDCk(DATA, 'Animation', [IDLE]).SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ARMO, 'Armor',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      19, 'Has Platform Specific Textures'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbSCRI,
    wbEnchantment,
    wbBMDT,
    wbRStruct('Male', [
      wbTexturedModel('Biped Model', [MODL, MODT], [wbMODS, wbMODD]),
      wbTexturedModel('World Model', [MOD2, MO2T], [wbMO2S, nil]),
      wbString(ICON, 'Icon Image'),
      wbString(MICO, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbRStruct('Female', [
      wbTexturedModel('Biped Model', [MOD3, MO3T], [wbMO3S, wbMOSD]),
      wbTexturedModel('World Model', [MOD4, MO4T], [wbMO4S, nil]),
      wbString(ICO2, 'Icon Image'),
      wbString(MIC2, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbString(BMCT, 'Ragdoll Constraint Template'),
    wbDEST,
    wbREPL,
    wbBIPL,
    wbETYPReq,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itS32),
      wbInteger('Max Condition', itS32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([0, 2, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DNAM, '', [
      wbInteger('DR', itS16, wbDiv(100)),
      wbInteger('Modulates Voice', itU16, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(ARMA, 'Armor Addon', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbBMDT,
    wbRStruct('Male', [
      wbTexturedModel('Biped Model', [MODL, MODT], [wbMODS, wbMODD]),
      wbTexturedModel('World Model', [MOD2, MO2T], [wbMO2S, nil]),
      wbString(ICON, 'Icon Image'),
      wbString(MICO, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbRStruct('Female', [
      wbTexturedModel('Biped Model', [MOD3, MO3T], [wbMO3S, wbMOSD]),
      wbTexturedModel('World Model', [MOD4, MO4T], [wbMO4S, nil]),
      wbString(ICO2, 'Icon Image'),
      wbString(MIC2, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbETYPReq,
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itS32),
      wbInteger('Max Condition', itS32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([1, 0, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DNAM, '', [
      wbInteger('DR', itS16, wbDiv(100)),
      wbInteger('Modulates Voice', itU16, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(BOOK, 'Book',
    wbFlags(wbFlagsList([
      10, 'Quest Item'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbDESCReq,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, 'Data', [
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Scroll',
          {1} 'Can''t be Taken'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Skill', itS8, wbSkillEnum),
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([1, 2, 3, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(CELL, 'Cell',
    wbFlags(wbFlagsList([
    10, 'Persistent',
    14, 'Partial Form',
    17, 'Off Limits',
    19, 'Can''t Wait'
    ]), [14])
      .SetFlagHasDontShow(14, wbFlagPartialFormDontShow),
    [
    wbEDID,
    wbFULL,
    wbInteger(DATA, 'Flags', itU8,
      wbFlags([
        {0} 'Is Interior Cell',
        {1} 'Has water',
        {2} 'Can''t Travel From Here',
        {3} 'No LOD Water',
        {4} '',
        {5} 'Public Area',
        {6} 'Hand changed',
        {7} 'Behave like exterior'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbCellGrid,
    wbStruct(XCLL, 'Lighting', [
      wbByteColors('Ambient Color'),
      wbByteColors('Directional Color'),
      wbByteColors('Fog Color'),
      wbFloat('Fog Near'),
      wbFloat('Fog Far'),
      wbInteger('Directional Rotation XY', itS32),
      wbInteger('Directional Rotation Z', itS32),
      wbFloat('Directional Fade'),
      wbFloat('Fog Clip Dist'),
      wbFloat('Fog Power')
    ]).SetOptionalFrom(7)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetDontShow(wbCellExteriorDontShow)
      .SetIsRemovable(wbCellLightingIsRemovable),
    wbArray(IMPF, 'Footstep Materials', wbString('Unknown', 30), [
      'ConcSolid',
      'ConcBroken',
      'MetalSolid',
      'MetalHollow',
      'MetalSheet',
      'Wood',
      'Sand',
      'Dirt',
      'Grass',
      'Water'
    ]),
    wbRStruct('Light Template', [
      wbFormIDCk(LTMP, 'Template', [LGTM, NULL]).IncludeFlag(dfSummaryNoName),
      wbInteger(LNAM, 'Inherit', itU32,
        wbFlags([
          {0} 'Ambient Color',
          {1} 'Directional Color',
          {2} 'Fog Color',
          {3} 'Fog Near',
          {4} 'Fog Far',
          {5} 'Directional Rotation',
          {6} 'Directional Fade',
          {7} 'Clip Distance',
          {8} 'Fog Power'
        ])).SetRequired
           .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(1, 'Inherit {', '}')
      .IncludeFlag(dfSummaryMembersAsList)
      .SetRequired,
    wbFloat(XCLW, 'Water Height'),
    wbString(XNAM, 'Water Noise Texture'),
    wbArrayS(XCLR, 'Regions',
      wbFormIDCk('Region', [REGN])
        .SetFormIDFilter(wbCELLRegionFilter)
        .SetToStr(wbCELLRegionToStr)
    ).SetDontShow(wbCellInteriorDontShow),
    wbFormIDCk(XCIM, 'Image Space', [IMGS]),
    wbUnused(XCET, 1),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),
    wbFormIDCk(XCCM, 'Climate', [CLMT]),
    wbFormIDCk(XCWT, 'Water', [WATR]),
    wbOwnership([XCMT, XCMO]),
    wbFormIDCk(XCAS, 'Acoustic Space', [ASPC]),
    wbByteArray(XCMT, 'Unused', 1, cpIgnore),
    wbFormIDCk(XCMO, 'Music Type', [MUSC])
  ]).SetAddInfo(wbCellAddInfo)
    .SetUnordered
    .SetAfterLoad(wbCELLAfterLoad);

  RegisterRecordDef(CLAS, 'Class', [
    wbEDIDReq,
    wbFULLReq,
    wbDESCReq,
    wbICON,
    wbStruct(DATA, '', [
      wbArray('Tag Skills', wbInteger('Tag Skill', itS32, ActorValueEnum), 4).SetSummaryPassthroughMaxCount(4)
        .IncludeFlag(dfSummaryNoName),
      wbInteger('Flags', itU32,
        wbFlags([
          {0} 'Playable',
          {1} 'Guard'
        ], True)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Buys/Sells and Services', itU32, wbServiceFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Teaches', itS8, wbSkillEnum),
      wbInteger('Maximum training level', itU8).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbTrainingLevelToStr),
      wbUnused(2)
    ]).SetSummaryKeyOnValue([0, 4, 1, 2])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .SetSummaryPrefixSuffixOnValue(2, 'Services {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetRequired,
    wbArray(ATTR, 'Attributes', wbInteger('Attribute', itU8), [
      'Strength',
      'Perception',
      'Endurance',
      'Charisma',
      'Intelligence',
      'Agility',
      'Luck'
    ]).SetRequired
  ]);

  RegisterRecordDef(CLMT, 'Climate', [
    wbEDIDReq,
    wbArrayS(WLST, 'Weather Types', wbStructSK([0], 'Weather Type', [
      wbFormIDCk('Weather', [WTHR, NULL]),
      wbInteger('Chance', itS32),
      wbFormIDCk('Global', [GLOB, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKey([0, 1, 2])
      .SetSummaryMemberPrefixSuffix(1, '(chance ', ')')
      .SetSummaryMemberPrefixSuffix(2, '(global ', ')')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbString(FNAM, 'Sun Texture'),
    wbString(GNAM, 'Sun Glare Texture'),
    wbGenericModel,
    wbClimateTiming(wbClmtTime, wbClmtMoonsPhaseLength)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(CONT, 'Container',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      16, 'Random Anim Start',
      25, 'Obstacle',
      26, 'Navmesh - Filter',
      27, 'Navmesh - Bounding Box',
      30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbSCRI,
    wbCNTOs,
    wbDEST,
    wbStruct(DATA, '', [
      wbInteger('Flags', itU8,
        wbFlags(wbSparseFlags([
          1, 'Respawns'
        ], False, 2)
      )).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(SNAM, 'Sound - Open', [SOUN]),
    wbFormIDCk(QNAM, 'Sound - Close', [SOUN])
  ]).SetUnordered;

  RegisterRecordDef(CREA, 'Creature',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      19, 'Unknown 19',
      29, 'Unknown 29'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL.SetDontShow(wbActorTemplateUseBaseData),
    wbGenericModel(False, wbActorTemplateUseModelAnimation),
    wbSPLOs,
    wbFormIDCk(EITM, 'Unarmed Attack Effect', [ENCH, SPEL]).SetDontShow(wbActorTemplateUseActorEffectList),
    wbInteger(EAMT, 'Unarmed Attack Animation', itU16, wbAttackAnimationEnum)
      .SetDontShow(wbActorTemplateUseActorEffectList)
      .SetRequired,
    wbArrayS(NIFZ, 'Model List', wbStringLC('Model')).SetDontShow(wbActorTemplateUseModelAnimation).SetSummaryName('Models'),
    wbModelInfos(NIFT, 'Model List Textures').SetDontShow(wbActorTemplateUseModelAnimation),
    wbStruct(ACBS, 'Configuration', [
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
          0,  'Biped',
          1,  'Essential',
          2,  'Weapon & Shield?',
          3,  'Respawn',
          4,  'Swims',
          5,  'Flies',
          6,  'Walks',
          7,  'PC Level Mult',
          8,  'Has Base Sounds',
          9,  'No Low Level Processing',
          11, 'No Blood Spray',
          12, 'No Blood Decal',
          15, 'No Head',
          16, 'No Right Arm',
          17, 'No Left Arm',
          18, 'No Combat in Water',
          19, 'No Shadow',
          20, 'No VATS Melee',
          21, 'Allow PC Dialogue',
          22, 'Can''t Open Doors',
          23, 'Immobile',
          24, 'Tilt Front/Back',
          25, 'Tilt Left/Right',
          26, 'No Knockdowns',
          27, 'Not Pushable',
          28, 'Allow Pickpocket',
          29, 'Is Ghost',
          30, 'No Rotating To Head-track',
          31, 'Invulnerable'
        ])).SetFlagHasDontShow(0,  wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(1,  wbActorTemplateUseBaseData)
           .SetFlagHasDontShow(3,  wbActorTemplateUseBaseData)
           .SetFlagHasDontShow(4,  wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(5,  wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(6,  wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(7,  wbActorTemplateUseStats)
           .SetFlagHasDontShow(9,  wbActorTemplateUseBaseData)
           .SetFlagHasDontShow(11, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(12, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(15, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(16, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(17, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(18, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(19, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(21, wbActorTemplateUseBaseData)
           .SetFlagHasDontShow(22, wbActorTemplateUseBaseData)
           .SetFlagHasDontShow(23, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(24, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(25, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(27, wbActorTemplateUseModelAnimation)
           .SetFlagHasDontShow(28, wbActorTemplateUseBaseData)
           .SetFlagHasDontShow(30, wbActorTemplateUseModelAnimation)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {04} wbInteger('Fatigue', itU16).SetDontShow(wbActorTemplateUseStats),
      {06} wbInteger('Barter gold', itU16).SetDontShow(wbActorTemplateUseAIData),
      {08} wbUnion('Level', wbACBSLevelDecider, [
             wbInteger('Level', itU16),//.SetDontShow(wbActorTemplateUseStats),
             wbInteger('Level Mult', itU16, wbDiv(1000, 2))
               .SetAfterLoad(wbACBSLevelMultAfterLoad)
               .SetDefaultNativeValue(1000)
               //.SetDontShow(wbActorTemplateUseStats)
           ]).SetAfterSet(wbACBSLevelMultAfterSet)
             .SetDontShow(wbActorTemplateUseStats),
      {10} wbInteger('Calc min', itU16).SetDontShow(wbActorTemplateUseStats),
      {12} wbInteger('Calc max', itU16).SetDontShow(wbActorTemplateUseStats),
      {14} wbInteger('Speed Multiplier', itU16).SetDontShow(wbActorTemplateUseStats),
      {16} wbFloat('Karma (Alignment)').SetDontShow(wbActorTemplateUseTraits),
      {20} wbInteger('Disposition Base', itS16).SetDontShow(wbActorTemplateUseTraits),
      {22} wbInteger('Template Flags', itU16, wbTemplateFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([3, 0, 9])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .SetSummaryPrefixSuffixOnValue(9, 'Template Flags: {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbRArrayS('Factions', wbFaction).SetDontShow(wbActorTemplateUseFactions),
    wbFormIDCk(INAM, 'Death item', [LVLI]).SetDontShow(wbActorTemplateUseTraits),
    wbFormIDCk(VTCK, 'Voice', [VTYP]).SetDontShow(wbActorTemplateUseTraits),
    wbFormIDCk(TPLT, 'Template', [CREA, LVLC]),
    wbDEST.SetDontShow(wbActorTemplateUseModelAnimation),
    wbSCRI.SetDontShow(wbActorTemplateUseScript),
    wbCNTOs.SetDontShow(wbActorTemplateUseInventory),
    wbAIDT,
    wbRArray('Packages', wbFormIDCk(PKID, 'Package', [PACK])).SetDontShow(wbActorTemplateUseAIPackages),
    wbArrayS(KFFZ, 'Animations', wbStringLC('Animation')).SetDontShow(wbActorTemplateUseModelAnimation),
    wbStruct(DATA, '', [
      {00} wbInteger('Type', itU8, wbCreatureTypeEnum).IncludeFlag(dfSummaryNoName).SetDontShow(wbActorTemplateUseTraits),
      {01} wbInteger('Combat Skill', itU8).SetDontShow(wbActorTemplateUseStats),
      {02} wbInteger('Magic Skill', itU8).SetDontShow(wbActorTemplateUseStats),
      {03} wbInteger('Stealth Skill', itU8).SetDontShow(wbActorTemplateUseStats),
      {04} wbInteger('Health', itS16).SetDontShow(wbActorTemplateUseStats),
      {06} wbUnused(2),
      {08} wbInteger('Damage', itS16).SetDontShow(wbActorTemplateUseStats),
      {10} wbArray('Attributes', wbInteger('Attribute', itU8), [
            'Strength',
            'Perception',
            'Endurance',
            'Charisma',
            'Intelligence',
            'Agility',
            'Luck'
          ]).SetSummaryPassthroughMaxCount(7)
            .SetSummaryDelimiter(' ')
            .SetDontShow(wbActorTemplateUseStats)
    ]).SetSummaryKeyOnValue([0, 4, 6, 1, 2, 3, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(RNAM, 'Attack reach', itU8)
      .SetDontShow(wbActorTemplateUseTraits)
      .SetRequired,
    wbFormIDCk(ZNAM, 'Combat Style', [CSTY]).SetDontShow(wbActorTemplateUseTraits),
    wbFormIDCk(PNAM, 'Body Part Data', [BPTD]).SetDontShow(wbActorTemplateUseModelAnimation).SetRequired,
    wbFloat(TNAM, 'Turning Speed')
      .SetDontShow(wbActorTemplateUseStats)
      .SetRequired,
    wbFloat(BNAM, 'Base Scale')
      .SetDontShow(wbActorTemplateUseStats)
      .SetRequired,
    wbFloat(WNAM, 'Foot Weight')
      .SetDontShow(wbActorTemplateUseStats)
      .SetRequired,
    wbInteger(NAM4, 'Impact Material Type', itU32, wbActorImpactMaterialEnum)
      .SetDontShow(wbActorTemplateUseModelAnimation)
      .SetRequired,
    wbInteger(NAM5, 'Sound Level', itU32, wbSoundLevelEnum)
      .SetDontShow(wbActorTemplateUseModelAnimation)
      .SetRequired,
    wbFormIDCk(CSCR, 'Inherits Sounds from', [CREA])
      .SetAfterSet(wbActorSoundsInheritAfterSet)
      .SetDontShow(wbActorTemplateUseModelAnimation),
    wbRArrayS('Sound Types',
      wbRStructSK([0], 'Sound Type', [
        wbInteger(CSDT, 'Type', itU32,
          wbEnum([
            {0}  'Left Foot',
            {1}  'Right Foot',
            {2}  'Left Back Foot',
            {3}  'Right Back Foot',
            {4}  'Idle',
            {5}  'Aware',
            {6}  'Attack',
            {7}  'Hit',
            {8}  'Death',
            {9}  'Weapon',
            {10} 'Movement',
            {11} 'Conscious'
          ])),
        wbSoundTypeSounds
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, ': ', '')
        .SetSummaryDelimiter('')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    ).SetDontShow(wbCREASoundsDontShow),
    wbFormIDCk(CNAM, 'Impact Dataset', [IPDS]).SetDontShow(wbActorTemplateUseModelAnimation),
    wbFormIDCk(LNAM, 'Melee Weapon List', [FLST]).SetDontShow(wbActorTemplateUseTraits)
  ]).SetUnordered
    .SetAfterLoad(wbActorSoundsAfterLoad)
    .SetAfterSet(wbActorSoundsAfterSet);

  RegisterRecordDef(CSTY, 'Combat Style', [
    wbEDIDReq,
    wbStruct(CSTD, 'Advanced - Standard', [
      {000}wbInteger('Maneuver Decision - Dodge % Chance', itU8),
      {001}wbInteger('Maneuver Decision - Left/Right % Chance', itU8),
      {002}wbUnused(2),
      {004}wbFloat('Maneuver Decision - Dodge L/R Timer (min)'),
      {008}wbFloat('Maneuver Decision - Dodge L/R Timer (max)'),
      {012}wbFloat('Maneuver Decision - Dodge Forward Timer (min)'),
      {016}wbFloat('Maneuver Decision - Dodge Forward Timer (max)'),
      {020}wbFloat('Maneuver Decision - Dodge Back Timer Min'),
      {024}wbFloat('Maneuver Decision - Dodge Back Timer Max'),
      {028}wbFloat('Maneuver Decision - Idle Timer min'),
      {032}wbFloat('Maneuver Decision - Idle Timer max'),
      {036}wbInteger('Melee Decision - Block % Chance', itU8),
      {037}wbInteger('Melee Decision - Attack % Chance', itU8),
      {038}wbUnused(2),
      {040}wbFloat('Melee Decision - Recoil/Stagger Bonus to Attack'),
      {044}wbFloat('Melee Decision - Unconscious Bonus to Attack'),
      {048}wbFloat('Melee Decision - Hand-To-Hand Bonus to Attack'),
      {052}wbInteger('Melee Decision - Power Attacks - Power Attack % Chance', itU8),
      {053}wbUnused(3),
      {056}wbFloat('Melee Decision - Power Attacks - Recoil/Stagger Bonus to Power'),
      {060}wbFloat('Melee Decision - Power Attacks - Unconscious Bonus to Power Attack'),
      {064}wbInteger('Melee Decision - Power Attacks - Normal', itU8),
      {065}wbInteger('Melee Decision - Power Attacks - Forward', itU8),
      {066}wbInteger('Melee Decision - Power Attacks - Back', itU8),
      {067}wbInteger('Melee Decision - Power Attacks - Left', itU8),
      {068}wbInteger('Melee Decision - Power Attacks - Right', itU8),
      {069}wbUnused(3),
      {072}wbFloat('Melee Decision - Hold Timer (min)'),
      {076}wbFloat('Melee Decision - Hold Timer (max)'),
      {080}wbInteger('Flags', itU16,
             wbFlags(wbSparseFlags([
               0, 'Choose Attack using % Chance',
               1, 'Melee Alert OK',
               2, 'Flee Based on Personal Survival',
               4, 'Ignore Threats',
               5, 'Ignore Damaging Self',
               6, 'Ignore Damaging Group',
               7, 'Ignore Damaging Spectators',
               8, 'Cannot Use Stealthboy'
             ], False, 9))
           ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {082}wbUnused(2),
      {085}wbInteger('Maneuver Decision - Acrobatic Dodge % Chance', itU8),
      {085}wbInteger('Melee Decision - Power Attacks - Rushing Attack % Chance', itU8),
      {086}wbUnused(2),
      {088}wbFloat('Melee Decision - Power Attacks - Rushing Attack Distance Mult')
    ]).SetSummaryKeyOnValue([0, 11, 12, 17, 29])
      .SetSummaryPrefixSuffixOnValue(0, 'Dodge % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(11, 'Block % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(12, 'Attack % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(17, 'Power Attack % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(29, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbStruct(CSAD, 'Advanced - Advanced', [
      wbFloat('Dodge Fatigue Mod Mult'),
      wbFloat('Dodge Fatigue Mod Base'),
      wbFloat('Encumb. Speed Mod Base'),
      wbFloat('Encumb. Speed Mod Mult'),
      wbFloat('Dodge While Under Attack Mult'),
      wbFloat('Dodge Not Under Attack Mult'),
      wbFloat('Dodge Back While Under Attack Mult'),
      wbFloat('Dodge Back Not Under Attack Mult'),
      wbFloat('Dodge Forward While Attacking Mult'),
      wbFloat('Dodge Forward Not Attacking Mult'),
      wbFloat('Block Skill Modifier Mult'),
      wbFloat('Block Skill Modifier Base'),
      wbFloat('Block While Under Attack Mult'),
      wbFloat('Block Not Under Attack Mult'),
      wbFloat('Attack Skill Modifier Mult'),
      wbFloat('Attack Skill Modifier Base'),
      wbFloat('Attack While Under Attack Mult'),
      wbFloat('Attack Not Under Attack Mult'),
      wbFloat('Attack During Block Mult'),
      wbFloat('Power Att. Fatigue Mod Base'),
      wbFloat('Power Att. Fatigue Mod Mult')
    ]).SetSummaryKeyOnValue([0, 1, 19, 20])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbStruct(CSSD, 'Simple', [
      {00} wbFloat('Cover Search Radius'),
      {04} wbFloat('Take Cover Chance'),
      {08} wbFloat('Wait Timer (min)'),
      {12} wbFloat('Wait Timer (max)'),
      {16} wbFloat('Wait to Fire Timer (min)'),
      {20} wbFloat('Wait to Fire Timer (max)'),
      {24} wbFloat('Fire Timer (min)'),
      {28} wbFloat('Fire Timer (max)'),
      {32} wbFloat('Ranged Weapon Range Mult (min)'),
      {36} wbUnused(4),
      {40} wbInteger('Weapon Restrictions', itU32,
             wbEnum([
               {0} 'None',
               {1} 'Melee Only',
               {2} 'Ranged Only'
             ])),
      {44} wbFloat('Ranged Weapon Range Mult (max)'),
      {48} wbFloat('Max Targeting FOV'),
      {52} wbFloat('Combat Radius'),
      {56} wbFloat('Semi-Auto Firing Delay Mult (min)'),
      {60} wbFloat('Semi-Auto Firing Delay Mult (max)')
    ]).SetSummaryKeyOnValue([10, 13, 0, 1, 12])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]);

  RegisterRecordDef(DIAL, 'Dialog Topic',
    wbFlags(wbFlagsList([
    14, 'Partial Form'
    ]), [14]), [
    wbEDIDReqKC,
    wbQSTI,
    wbQSTR,
    wbFULL.IncludeFlagOnValue(dfStringTrim),
    wbFloat(PNAM, 'Priority')
      .SetDefaultNativeValue(50)
      .SetRequired,
    wbStruct(DATA, 'Data', [
      wbInteger('Type', itU8,
        wbEnum([
        {0} 'Topic',
        {1} 'Conversation',
        {2} 'Combat',
        {3} 'Persuasion',
        {4} 'Detection',
        {5} 'Service',
        {6} 'Miscellaneous',
        {7} 'Radio'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'Rumors',
        {1} 'Top-level'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbINOM,
    wbINOA
  ]);

  RegisterRecordDef(DOOR, 'Door',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      15, 'Visible When Distant',
      16, 'Random Anim Start'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel(True),
    wbSCRI,
    wbDEST,
    wbFormIDCk(SNAM, 'Sound - Open', [SOUN]),
    wbFormIDCk(ANAM, 'Sound - Close', [SOUN]),
    wbFormIDCk(BNAM, 'Sound - Looping', [SOUN]),
    wbInteger(FNAM, 'Flags', itU8,
      wbFlags(wbSparseFlags([
        1, 'Automatic Door',
        2, 'Hidden',
        3, 'Minimal Use',
        4, 'Sliding Door'
      ], False, 5))
    ).SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(EFSH, 'Effect Shader', [
    wbEDID,
    wbString(ICON, 'Fill Texture'),
    wbString(ICO2, 'Particle Shader Texture'),
    wbString(NAM7, 'Holes Texture'),
    wbStruct(DATA, '', [
      wbInteger('Flags', itU8,
        wbFlags(wbSparseFlags([
          0, 'No Membrane Shader',
          3, 'No Particle Shader',
          4, 'Edge Effect - Inverse',
          5, 'Membrane Shader - Affect Skin Only'
        ], False, 6))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbInteger('Membrane Shader - Source Blend Mode', itU32, wbBlendModeEnum),
      wbInteger('Membrane Shader - Blend Operation', itU32, wbBlendOpEnum),
      wbInteger('Membrane Shader - Z Test Function', itU32, wbZTestFuncEnum),
      wbByteColors('Fill/Texture Effect - Color'),
      wbFloat('Fill/Texture Effect - Alpha Fade In Time'),
      wbFloat('Fill/Texture Effect - Full Alpha Time'),
      wbFloat('Fill/Texture Effect - Alpha Fade Out Time'),
      wbFloat('Fill/Texture Effect - Presistent Alpha Ratio'),
      wbFloat('Fill/Texture Effect - Alpha Pulse Amplitude'),
      wbFloat('Fill/Texture Effect - Alpha Pulse Frequency'),
      wbFloat('Fill/Texture Effect - Texture Animation Speed (U)'),
      wbFloat('Fill/Texture Effect - Texture Animation Speed (V)'),
      wbFloat('Edge Effect - Fall Off'),
      wbByteColors('Edge Effect - Color'),
      wbFloat('Edge Effect - Alpha Fade In Time'),
      wbFloat('Edge Effect - Full Alpha Time'),
      wbFloat('Edge Effect - Alpha Fade Out Time'),
      wbFloat('Edge Effect - Persistent Alpha Ratio'),
      wbFloat('Edge Effect - Alpha Pulse Amplitude'),
      wbFloat('Edge Effect - Alpha Pusle Frequence'),
      wbFloat('Fill/Texture Effect - Full Alpha Ratio'),
      wbFloat('Edge Effect - Full Alpha Ratio'),
      wbInteger('Membrane Shader - Dest Blend Mode', itU32, wbBlendModeEnum),
      wbInteger('Particle Shader - Source Blend Mode', itU32, wbBlendModeEnum),
      wbInteger('Particle Shader - Blend Operation', itU32, wbBlendOpEnum),
      wbInteger('Particle Shader - Z Test Function', itU32, wbZTestFuncEnum),
      wbInteger('Particle Shader - Dest Blend Mode', itU32, wbBlendModeEnum),
      wbFloat('Particle Shader - Particle Birth Ramp Up Time'),
      wbFloat('Particle Shader - Full Particle Birth Time'),
      wbFloat('Particle Shader - Particle Birth Ramp Down Time'),
      wbFloat('Particle Shader - Full Particle Birth Ratio'),
      wbFloat('Particle Shader - Persistant Particle Birth Ratio'),
      wbFloat('Particle Shader - Particle Lifetime'),
      wbFloat('Particle Shader - Particle Lifetime +/-'),
      wbFloat('Particle Shader - Initial Speed Along Normal'),
      wbFloat('Particle Shader - Acceleration Along Normal'),
      wbFloat('Particle Shader - Initial Velocity #1'),
      wbFloat('Particle Shader - Initial Velocity #2'),
      wbFloat('Particle Shader - Initial Velocity #3'),
      wbFloat('Particle Shader - Acceleration #1'),
      wbFloat('Particle Shader - Acceleration #2'),
      wbFloat('Particle Shader - Acceleration #3'),
      wbFloat('Particle Shader - Scale Key 1'),
      wbFloat('Particle Shader - Scale Key 2'),
      wbFloat('Particle Shader - Scale Key 1 Time'),
      wbFloat('Particle Shader - Scale Key 2 Time'),
      wbByteColors('Color Key 1 - Color'),
      wbByteColors('Color Key 2 - Color'),
      wbByteColors('Color Key 3 - Color'),
      wbFloat('Color Key 1 - Color Alpha'),
      wbFloat('Color Key 2 - Color Alpha'),
      wbFloat('Color Key 3 - Color Alpha'),
      wbFloat('Color Key 1 - Color Key Time'),
      wbFloat('Color Key 2 - Color Key Time'),
      wbFloat('Color Key 3 - Color Key Time'),
      wbFloat('Particle Shader - Initial Speed Along Normal +/-'),
      wbFloat('Particle Shader - Initial Rotation (deg)'),
      wbFloat('Particle Shader - Initial Rotation (deg) +/-'),
      wbFloat('Particle Shader - Rotation Speed (deg/sec)'),
      wbFloat('Particle Shader - Rotation Speed (deg/sec) +/-'),
      wbFormIDCk('Addon Models', [DEBR, NULL]),
      wbFloat('Holes - Start Time'),
      wbFloat('Holes - End Time'),
      wbFloat('Holes - Start Val'),
      wbFloat('Holes - End Val'),
      wbFloat('Edge Width (alpha units)'),
      wbByteColors('Edge Color'),
      wbFloat('Explosion Wind Speed'),
      wbInteger('Texture Count U', itU32),
      wbInteger('Texture Count V', itU32),
      wbFloat('Addon Models - Fade In Time'),
      wbFloat('Addon Models - Fade Out Time'),
      wbFloat('Addon Models - Scale Start'),
      wbFloat('Addon Models - Scale End'),
      wbFloat('Addon Models - Scale In Time'),
      wbFloat('Addon Models - Scale Out Time')
    ]).SetOptionalFrom(57)
      .SetSummaryKeyOnValue([5, 15])
      .SetSummaryPrefixSuffixOnValue(5, 'Fill Color ', '')
      .SetSummaryPrefixSuffixOnValue(15, 'Edge Color ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]).SetSummaryKey([1, 2, 3])
    .SetSummaryDelimiter(', ')
    .SetAfterLoad(wbEFSHAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ENCH, 'Object Effect', [
    wbEDIDReq,
    wbFULL,
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Type', itU32,
        wbEnum([], [
          2, 'Weapon',
          3, 'Apparel'
        ])).IncludeFlag(dfSummaryNoName),
      wbUnused(4),
      wbUnused(4),
      wbInteger('Flags', itU8,
        wbFlags(wbSparseFlags([
          0, 'No Auto-Calc',
          2, 'Hide Effect'
        ], False, 3))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([0, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbEffectsReq
  ]);

  RegisterRecordDef(EYES, 'Eyes', [
    wbEDIDReq,
    wbFULLReq,
    wbString(ICON, 'Texture'),
    wbInteger(DATA, 'Flags', itU8,
      wbFlags([
        {0} 'Playable',
        {1} 'Not Male',
        {2} 'Not Female'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(FACT, 'Faction', [
    wbEDIDReq,
    wbFULL,
    wbFactionRelations,
    wbStruct(DATA, '', [
      wbInteger('Flags 1', itU8,
        wbFlags([
          {0} 'Hidden from PC',
          {1} 'Evil',
          {2} 'Special Combat'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Flags 2', itU8,
        wbFlags([
          {0} 'Track Crime',
          {1} 'Allow Sell'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(', ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbFloat(CNAM, 'Unused'),
    wbRArrayS('Ranks',
      wbRStructSK([0], 'Rank', [
        wbInteger(RNAM, 'Rank#', itS32),
        wbString(MNAM, 'Male', 0, cpTranslate),
        wbString(FNAM, 'Female', 0, cpTranslate),
        wbString(INAM, 'Insignia (Unused)')
      ]).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, 'Rank: ', '')
        .SetSummaryMemberPrefixSuffix(1, 'M-Title: "', '"')
        .SetSummaryMemberPrefixSuffix(2, 'F-Title: "', '"')
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpFactionRanks in DefineOptions.Collapse))
  ]).SetAfterLoad(wbFACTAfterLoad);

  RegisterRecordDef(FURN, 'Furniture',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      16, 'Random Anim Start',
      29, 'Child Can Use'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel(True),
    wbSCRI,
    wbDEST,
    wbByteArray(MNAM, 'Marker Flags').SetRequired
  ]);

  RegisterRecordDef(GLOB, 'Global',
    wbFlags(wbFlagsList([
      6, 'Constant'
    ])), [
    wbEDIDReq,
    wbInteger(FNAM, 'Type', itU8,
      wbEnum([], [
        Ord('s'), 'Short',
        Ord('l'), 'Long',
        Ord('f'), 'Float'
      ])).SetDefaultEditValue('Float').SetRequired,
    wbFloat(FLTV, 'Value').SetRequired
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(GMST, 'Game Setting', [
    wbString(EDID, 'Editor ID', 0, cpCritical)
      .SetAfterSet(wbGMSTEDIDAfterSet)
      .SetRequired,
    wbUnion(DATA, 'Value', wbGMSTUnionDecider, [
      wbString('Name', 0, cpTranslate),
      wbInteger('Int', itS32),
      wbFloat('Float')
    ]).SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfIndexEditorID);

  RegisterRecordDef(TXST, 'Texture Set', [
    wbEDIDReq,
    wbObjectBounds,
    wbRStruct('Textures (RGB/A)', [
      wbString(TX00,'Base Image / Transparency'),
      wbString(TX01,'Normal Map / Specular'),
      wbString(TX02,'Environment Map Mask / ?'),
      wbString(TX03,'Glow Map / Unused'),
      wbString(TX04,'Parallax Map / Unused'),
      wbString(TX05,'Environment Map / Unused')
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName),
    wbDODT,
    wbInteger(DNAM, 'No Specular', itU16, wbBoolEnum).SetRequired
  ]).SetSummaryKey([2, 3])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MICN, 'Menu Icon', [
    wbEDIDReq,
    wbICONReq
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(HDPT, 'Head Part', [
    wbEDIDReq,
    wbFULLReq,
    wbGenericModel,
    wbInteger(DATA, 'Playable', itU8, wbBoolEnum).SetRequired,
    wbRArrayS('Extra Parts',
      wbFormIDCk(HNAM, 'Part', [HDPT])
    )
  ]);

  RegisterRecordDef(ASPC, 'Acoustic Space', [
    wbEDIDReq,
    wbObjectBounds,
    wbFormIDCk(SNAM, 'Sound - Looping', [SOUN]),
    wbFormIDCk(RDAT, 'Use Sound from Region (Interiors Only)', [REGN]),
    wbInteger(ANAM, 'Environment Type', itU32,
      wbEnum([
        {0}  'None',
        {1}  'Default',
        {2}  'Generic',
        {3}  'Padded Cell',
        {4}  'Room',
        {5}  'Bathroom',
        {6}  'Livingroom',
        {7}  'Stone Room',
        {8}  'Auditorium',
        {9}  'Concerthall',
        {10} 'Cave',
        {11} 'Arena',
        {12} 'Hangar',
        {13} 'Carpeted Hallway',
        {14} 'Hallway',
        {15} 'Stone Corridor',
        {16} 'Alley',
        {17} 'Forest',
        {18} 'City',
        {19} 'Mountains',
        {20} 'Quarry',
        {21} 'Plain',
        {22} 'Parkinglot',
        {23} 'Sewerpipe',
        {24} 'Underwater',
        {25} 'Small Room',
        {26} 'Medium Room',
        {27} 'Large Room',
        {28} 'Medium Hall',
        {29} 'Large Hall',
        {30} 'Plate'
      ])).SetRequired
  ]);

  RegisterRecordDef(TACT, 'Talking Activator',
    wbFlags(wbFlagsList([
      9, 'On Local Map',
     10, 'Quest Item',
     13, 'No Voice Filter',
     16, 'Random Anim Start',
     17, 'Radio Station',
     28, 'Non-Pipboy',     //Requires Radio Station
     30, 'Cont. Broadcast' //Requires Radio Station
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel(True),
    wbSCRI,
    wbDEST,
    wbFormIDCk(SNAM, 'Sound', [SOUN]),
    wbFormIDCk(VNAM, 'Voice Type', [VTYP])
  ]);

  RegisterRecordDef(SCPT, 'Script', [
    wbEDIDReq,
    wbSCHRReq,
    wbByteArray(SCDA, 'Compiled Script'),
    wbStringScript(SCTX, 'Script Source').IncludeFlagOnValue(dfNoZeroTerminator),
    wbRArrayS('Local Variables', wbRStructSK([0], 'Local Variable', [
      wbSLSD,
      wbString(SCVR, 'Name', 0, cpCritical).SetRequired
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '(', ')')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbSCROs
  ]).SetToStr(wbScriptToStr);

  RegisterRecordDef(TERM, 'Terminal',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      16, 'Random Anim Start'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbSCRI,
    wbDEST,
    wbDESCReq,
    wbFormIDCk(SNAM, 'Sound - Looping', [SOUN]),
    wbFormIDCk(PNAM, 'Password Note', [NOTE]),
    wbStruct(DNAM, '', [
      wbInteger('Base Hacking Difficulty', itU8,
        wbEnum([
          {0} 'Very Easy',
          {1} 'Easy',
          {2} 'Average',
          {3} 'Hard',
          {4} 'Very Hard',
          {5} 'Requires Key'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Leveled',
          {1} 'Unlocked',
          {2} 'Alternate Colors',
          {3} 'Hide Welcome Text when displaying Image'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('ServerType', itU8,
        wbEnum([
          {0} '-Server 1-',
          {1} '-Server 2-',
          {2} '-Server 3-',
          {3} '-Server 4-',
          {4} '-Server 5-',
          {5} '-Server 6-',
          {6} '-Server 7-',
          {7} '-Server 8-',
          {8} '-Server 9-',
          {9} '-Server 10-'
        ])).IncludeFlag(dfSummaryNoName),
      wbUnused(1)
    ]).SetSummaryKeyOnValue([0, 2, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbRArray('Menu Items',
      wbRStruct('Menu Item', [
        wbStringKC(ITXT, 'Item Text', 0, cpTranslate),
        wbStringKC(RNAM, 'Result Text', 0, cpTranslate).SetRequired,
        wbInteger(ANAM, 'Flags', itU8,
          wbFlags([
            {0 }'Add Note',
            {1} 'Force Redraw'
          ])).SetRequired
             .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbFormIDCk(INAM, 'Display Note', [NOTE]),
        wbFormIDCk(TNAM, 'Sub Menu', [TERM]),
        wbEmbeddedScriptReq,
        wbConditions
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6])
        .SetSummaryMemberPrefixSuffix(1, '"', '"')
        .SetSummaryMemberPrefixSuffix(2, 'Flags: {', '}')
        .SetSummaryMemberPrefixSuffix(3, 'Note: ', '')
        .SetSummaryMemberPrefixSuffix(4, 'Sub Menu: ', '')
        .SetSummaryMemberPrefixSuffix(5, 'Script: ', '')
        .SetSummaryMemberPrefixSuffix(6, 'Conditions: [', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    )
  ]);

  RegisterRecordDef(SCOL, 'Static Collection',
    wbFlags(wbFlagsList([
      6, 'Has Tree LOD',
      9, 'On Local Map',
     10, 'Quest Item',
     15, 'Visible When Distant',
     25, 'Obstacle',
     26, 'Navmesh - Filter',
     27, 'Navmesh - Bounding Box',
     30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel(True),
    wbRArray('Parts',
      wbRStruct('Part', [
        wbFormIDCk(ONAM, 'Static', [STAT]),
        wbStaticPartPlacements
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
        .SetRequired
    ).SetRequired
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MSTT, 'Moveable Static',
    wbFlags(wbFlagsList([
       9, 'On Local Map',
      10, 'Quest Item',
      16, 'Random Anim Start',
      25, 'Obstacle'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel(True),
    wbDEST,
    wbInteger(DATA, 'On Local Map', itU8, wbBoolEnum).SetRequired,
    wbFormIDCk(SNAM, 'Sound', [SOUN])
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(PWAT, 'Placeable Water', [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel(True),
    wbStruct(DNAM, '', [
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
          0,  'Reflects',
          1,  'Reflects - Actors',
          2,  'Reflects - Land',
          3,  'Reflects - LOD Land',
          4,  'Reflects - LOD Buildings',
          5,  'Reflects - Trees',
          6,  'Reflects - Sky',
          7,  'Reflects - Dynamic Objects',
          8,  'Reflects - Dead Bodies',
          9,  'Refracts',
          10, 'Refracts - Actors',
          11, 'Refracts - Land',
          16, 'Refracts - Dynamic Objects',
          17, 'Refracts - Dead Bodies',
          18, 'Silhouette Reflections',
          28, 'Depth',
          29, 'Object Texture Coordinates',
          31, 'No Underwater Fog'
        ]))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFormIDCk('Water', [WATR]).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IDLM, 'Idle Marker',
    wbFlags(wbFlagsList([
    10, 'Quest Item',
    29, 'Child Can Use'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbIdleAnimation
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(NOTE, 'Note', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbYNAM,
    wbZNAM,
    wbInteger(DATA, 'Type', itU8,
      wbEnum([
        {0} 'Sound',
        {1} 'Text',
        {2} 'Image',
        {3} 'Voice'
      ])).SetRequired,
    wbRArrayS('Quests', wbFormIDCkNoReach(ONAM, 'Quest', [QUST])),
    wbString(XNAM, 'Texture'),
    wbUnion(TNAM, 'Text / Topic', wbNOTETNAMDecide, [
      wbStringKC('Text'),
      wbFormIDCk('Topic', [DIAL])
    ]),
    wbUnion(SNAM, 'Sound / NPC', wbNOTESNAMDecide, [
      wbFormIDCk('Sound', [SOUN]),
      wbFormIDCk('NPC', [NPC_])
    ])
  ]);

  RegisterRecordDef(PROJ, 'Projectile',
    wbFlags(wbFlagsList([
      27, 'Unknown 27'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel(True),
    wbDEST,
    wbStruct(DATA, 'Data', [
      {00} wbInteger('Flags', itU16,
             wbFlags(wbSparseFlags([
               0, 'Hitscan',
               1, 'Explosion',
               2, 'Alt. Trigger',
               3, 'Muzzle Flash',
               5, 'Can Be Disabled',
               6, 'Can Be Picked Up',
               7, 'Supersonic',
               8, 'Pins Limbs',
               9, 'Pass Through Small Transparent'
             ], False, 10)
           )).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {00} wbInteger('Type', itU16,
             wbEnum([], [
               1, 'Missile',
               2, 'Lobber',
               4, 'Beam',
               8, 'Flame'
             ])).IncludeFlag(dfSummaryNoName),
      {04} wbFloat('Gravity'),
      {08} wbFloat('Speed'),
      {12} wbFloat('Range'),
      {16} wbFormIDCk('Light', [LIGH, NULL]),
      {20} wbFormIDCk('Muzzle Flash - Light', [LIGH, NULL]),
      {24} wbFloat('Tracer Chance'),
      {28} wbFloat('Explosion - Alt. Trigger - Proximity'),
      {32} wbFloat('Explosion - Alt. Trigger - Timer'),
      {36} wbFormIDCk('Explosion', [EXPL, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      {40} wbFormIDCk('Sound', [SOUN, NULL]),
      {44} wbFloat('Muzzle Flash - Duration'),
      {48} wbFloat('Fade Duration'),
      {52} wbFloat('Impact Force'),
      {56} wbFormIDCk('Sound - Countdown', [SOUN, NULL]),
      {60} wbFormIDCk('Sound - Disable', [SOUN, NULL]),
      {64} wbFormIDCk('Default Weapon Source', [WEAP, NULL])
    ]).SetSummaryKeyOnValue([1, 3, 4, 2, 10, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbRStructSK([0], 'Muzzle Flash Model', [
      wbString(NAM1, 'Model FileName'),
      wbModelInfo(NAM2)
    ]).SetSummaryKey([0])
      .SetRequired
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbInteger(VNAM, 'Sound Level', itU32, wbSoundLevelEnum).SetRequired
  ]);

  RegisterRecordDef(NAVI, 'Navmesh Info Map', [
    wbEDID,
    wbInteger(NVER, 'Version', itU32),
    wbRArrayS('Navmesh Infos',
      wbStructSK(NVMI, [1], 'Navmesh Info', [
        wbInteger('Flags', itU32,
          wbFlags(wbSparseFlags([
            4, 'Initially Disabled',
            5, 'Is Island'
          ], False, 6))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbFormIDCk('Navmesh', [NAVM]).IncludeFlag(dfSummaryNoName),
        wbFormIDCk('Location', [CELL, WRLD]),
        wbStruct('Coordinates', [
          wbInteger('Grid Y', itS16),
          wbInteger('Grid X', itS16)
        ]).SetSummaryKey([1, 0])
          .SetSummaryMemberPrefixSuffix(0, 'Y: ', '>')
          .SetSummaryMemberPrefixSuffix(1, '<X: ', '')
          .SetSummaryDelimiter(', ')
          .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
          .IncludeFlag(dfSummaryMembersNoName),
        wbVec3('Approx Location'),
        wbUnion('Island Data', wbNAVINVMIDecider, [
          wbStruct('Unused', [wbEmpty('Unused')])
            .SetDontShow(wbNeverShow)
            .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
          wbStruct('Island Data', [
            wbStruct('Navmesh Bounds', [
              wbVec3('Min'),
              wbVec3('Max')
            ]).SetSummaryKey([0, 1])
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
            wbInteger('Vertex Count', itU16),
            wbInteger('Triangle Count', itU16),
            wbArray('Vertices',
              wbVec3('Vertex')
            ).SetCountPath('Vertex Count', True)
             .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
             .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
            wbArray('Triangles',
              wbStruct('Triangle', [
                wbInteger('Vertex 0', itU16),
                wbInteger('Vertex 1', itU16),
                wbInteger('Vertex 2', itU16)
              ]).SetSummaryKey([0, 1, 2])
                .SetSummaryMemberMaxDepth(0, 1)
                .SetSummaryMemberMaxDepth(1, 1)
                .SetSummaryMemberMaxDepth(2, 1)
                .SetSummaryDelimiter(', ')
                .IncludeFlag(dfSummaryMembersNoName)
                .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
            ).SetCountPath('Triangle Count', True)
             .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
             .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
          ]).SetSummaryKey([4])
            .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
        ]).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
        wbFloat('Preferred %')
      ]).SetSummaryKeyOnValue([1,2,5])
        .SetSummaryPrefixSuffixOnValue(1, '', '')
        .SetSummaryPrefixSuffixOnValue(2, 'in ', '')
        .SetSummaryPrefixSuffixOnValue(5, 'is island with ', '')
        .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
    ).SetAfterLoad(wbNAVINavmeshInfosAfterLoad)
     .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
    wbRArrayS('Navmesh Connections',
      wbStructSK(NVCI, [0], 'Connection', [
        wbFormIDCk('Navmesh', [NAVM]),
        wbArrayS('Standard', wbFormIDCk('Navmesh', [NAVM]), -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse).SetSummaryName('Navmeshes'),
        wbArrayS('Preferred', wbFormIDCk('Navmesh', [NAVM]), -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse).SetSummaryName('Navmeshes'),
        wbArrayS('Door Links', wbFormIDCk('Door', [REFR]), -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
      ]).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
    ).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(NAVM, 'Navmesh',
    wbFlags(wbFlagsList([
      11, 'Initially Disabled',
      26, 'Autogen'
    ])), [
    wbEDID,
    wbInteger(NVER, 'Version', itU32),
    wbStruct(DATA, 'Data', [
      wbFormIDCk('Cell', [CELL]),
      wbInteger('Vertex Count', itU32),
      wbInteger('Triangle Count', itU32),
      wbInteger('Edge Link Count', itU32),
      wbInteger('Cover Triangle Count', itU32),
      wbInteger('Door Link Count', itU32)
    ]).SetSummaryKeyOnValue([1, 2, 3, 4, 5, 0])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
    IfThen(DefineOptions.SimpleRecords,
      wbArray(NVVX, 'Vertices',
        wbByteArray('Vertex', 12)
      ).SetCountPathOnValue('DATA\Vertex Count', False)
       .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
      wbArray(NVVX, 'Vertices',
        wbVec3('Vertex')
      ).SetCountPathOnValue('DATA\Vertex Count', False)
       .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
    ),
    IfThen(DefineOptions.SimpleRecords,
      wbArray(NVTR, 'Triangles',
        wbByteArray('Triangle', 16)
      ).SetCountPathOnValue('DATA\Triangle Count', False)
       .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
      wbArray(NVTR, 'Triangles',
        wbStruct('Triangle', [
          wbInteger('Vertex 0', itU16),
          wbInteger('Vertex 1', itU16),
          wbInteger('Vertex 2', itU16),
          wbInteger('Edge 0-1', itS16, wbNVTREdgeToStr, wbNVTREdgeToInt),
          wbInteger('Edge 1-2', itS16, wbNVTREdgeToStr, wbNVTREdgeToInt),
          wbInteger('Edge 2-0', itS16, wbNVTREdgeToStr, wbNVTREdgeToInt),
          wbInteger('Flags', itU16, wbNavmeshTriangleFlags)
            .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbInteger('Cover Flags', itU16, wbNavmeshCoverFlags)
            .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
        ]).SetSummaryKey([0, 1, 2, 6, 7])
          .SetSummaryMemberPrefixSuffix(0, '', ',')
          .SetSummaryMemberPrefixSuffix(1, '', ',')
          .SetSummaryMemberPrefixSuffix(6, '{', '}')
          .SetSummaryMemberPrefixSuffix(7, 'Cover {', '}')
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)
      ).SetCountPathOnValue('DATA\Triangle Count', False)
       .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
    ),
    IfThen(DefineOptions.SimpleRecords,
      wbArray(NVCA, 'Cover Triangles',
        wbByteArray('Cover Triangle', 2)
      ).SetCountPathOnValue('DATA\Cover Triangle Count', False)
       .IncludeFlag(dfNotAlignable),
      wbArray(NVCA, 'Cover Triangles',
        wbInteger('Cover Triangle', itU16)
      ).SetCountPathOnValue('DATA\Cover Triangle Count', False)
       .IncludeFlag(dfNotAlignable)
    ),
    wbArrayS(NVDP, 'Door Links',
      wbStructSK([1, 0], 'Door Link', [
        wbFormIDCk('Door Ref', [REFR]),
        wbInteger('Triangle', itU16),
        wbUnused(2)
      ])
    ).SetCountPathOnValue('DATA\Door Link Count', False)
     .IncludeFlag(dfNotAlignable),
    wbStruct(NVGD, 'Navmesh Grid', [
      wbInteger('Divisor', itU32),
      wbFloat('Max X Distance'),
      wbFloat('Max Y Distance'),
      wbStruct('Navmesh Bounds', [
        wbVec3('Min'),
        wbVec3('Max')
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
      IfThen(DefineOptions.SimpleRecords,
        wbArray('Cells',
          wbArray('Cell',
            wbByteArray('Triangle', 2),
          -2).IncludeFlag(dfNotAlignable).SetSummaryName('Triangles')
        ).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
        wbArray('Cells',
          wbArray('Cell',
            wbInteger('Triangle', itU16),
          -2).IncludeFlag(dfNotAlignable).SetSummaryName('Triangles')
        ).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
      )
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, 'Navmesh Bounds (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbArray(NVEX, 'Edge Links',
      wbStruct('Edge Link', [
        wbInteger('Type', itU32, wbNavmeshEdgeLinkEnum, cpIgnore),
        wbFormIDCk('Navmesh', [NAVM]),
        wbInteger('Triangle', itU16)
      ]).SetSummaryKey([2, 1])
        .SetSummaryMemberPrefixSuffix(2, 'Tri: [', ']')
        .SetSummaryMemberPrefixSuffix(1, 'Nav: ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
    ).SetCountPathOnValue('DATA\Edge Link Count', False)
     .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
  ]).SetAddInfo(wbNAVMAddInfo);

  RegisterRefRecordDef(PGRE, 'Placed Grenade',
    wbFlags(wbFlagsList([
      10, 'Persistent',
      11, 'Initially Disabled'
    ])), [
    wbEDID,
    wbFormIDCk(NAME, 'Base', [PROJ]).SetRequired,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time').SetRequired,
      wbEmpty(XPPA, 'Patrol Script Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ])
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Ownership ---}
    wbOwnership([XCMT, XCMO]),

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2),
    wbFloat(XHLP, 'Health'),

    {--- Reflected By / Refracted By ---}
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [REFR]),
        wbInteger('Type', itU32,
          wbFlags([
            {0} 'Reflection',
            {1} 'Refraction'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('References'),

    {--- Decals ---}
    wbRArrayS('Linked Decals',
      wbStructSK(XDCR, [0], 'Decal', [
        wbFormIDCk('Reference', [REFR]),
        wbUnknown
      ])
    ),

    {--- Linked Ref ---}
    wbFormIDCk(XLKR, 'Linked Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
    wbStruct(XCLP, 'Linked Reference Color', [
      wbByteColors('Link Start Color'),
      wbByteColors('Link End Color')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
          wbFloat('Delay')
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '(delay ', ')')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '{Parent Activate Only: ', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Enable Parent ---}
    wbXESP,

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),

    {--- Flags ---}
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- 3D Data ---}
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;

  RegisterRefRecordDef(PMIS, 'Placed Missile', [
    wbEDID,
    wbFormIDCk(NAME, 'Base', [PROJ]).SetRequired,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time').SetRequired,
      wbEmpty(XPPA, 'Patrol Script Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ])
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Ownership ---}
    wbOwnership([XCMT, XCMO]),

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2),
    wbFloat(XHLP, 'Health'),

    {--- Reflected By / Refracted By ---}
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [REFR]),
        wbInteger('Type', itU32,
          wbFlags([
            {0} 'Reflection',
            {1} 'Refraction'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('References'),

    {--- Decals ---}
    wbRArrayS('Linked Decals',
      wbStructSK(XDCR, [0], 'Decal', [
        wbFormIDCk('Reference', [REFR]),
        wbUnknown
      ])
    ),

    {--- Linked Ref ---}
    wbFormIDCk(XLKR, 'Linked Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
    wbStruct(XCLP, 'Linked Reference Color', [
      wbByteColors('Link Start Color'),
      wbByteColors('Link End Color')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
          wbFloat('Delay')
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '(delay ', ')')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '{Parent Activate Only: ', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Enable Parent ---}
    wbXESP,

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),

    {--- Flags ---}
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- 3D Data ---}
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;

  RegisterRefRecordDef(PBEA, 'Placed Beam', [
    wbEDID,
    wbFormIDCk(NAME, 'Base', [PROJ]).SetRequired,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time').SetRequired,
      wbEmpty(XPPA, 'Patrol Script Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ])
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Ownership ---}
    wbOwnership([XCMT, XCMO]),

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2),
    wbFloat(XHLP, 'Health'),

    {--- Reflected By / Refracted By ---}
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [REFR]),
        wbInteger('Type', itU32,
          wbFlags([
            {0} 'Reflection',
            {1} 'Refraction'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('References'),

    {--- Decals ---}
    wbRArrayS('Linked Decals',
      wbStructSK(XDCR, [0], 'Decal', [
        wbFormIDCk('Reference', [REFR]),
        wbUnknown
      ])
    ),

    {--- Linked Ref ---}
    wbFormIDCk(XLKR, 'Linked Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
    wbStruct(XCLP, 'Linked Reference Color', [
      wbByteColors('Link Start Color'),
      wbByteColors('Link End Color')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
          wbFloat('Delay')
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '(delay ', ')')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '{Parent Activate Only: ', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Enable Parent ---}
    wbXESP,

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),

    {--- Flags ---}
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- 3D Data ---}
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;

   RegisterRecordDef(EXPL, 'Explosion', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbEnchantment,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD]),
    wbStruct(DATA, 'Data', [
      wbFloat('Force'),
      wbFloat('Damage'),
      wbFloat('Radius'),
      wbFormIDCk('Light', [LIGH, NULL]),
      wbFormIDCk('Sound 1', [SOUN, NULL]),
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Radius In BS Units',
        {1} 'Always Uses World Orientation',
        {2} 'Knock Down - Always',
        {3} 'Knock Down - By Formula',
        {4} 'Ignore LOS Check',
        {5} 'Push Explosion Source Ref Only',
        {6} 'Ignore Image Space Swap'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('IS Radius'),
      wbFormIDCk('Impact DataSet', [IPDS, NULL]),
      wbFormIDCk('Sound 2', [SOUN, NULL]),
        wbStruct('Radiation', [
          wbFloat('Level'),
          wbFloat('Dissipation Time'),
          wbFloat('Radius')
        ]).SetSummaryKey([0, 1, 2])
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbInteger('Sound Level', itU32, wbSoundLevelEnum)
    ]).SetSummaryKeyOnValue([1, 2, 0, 5])
      .SetSummaryPrefixSuffixOnValue(5, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbFormIDCk(INAM, 'Placed Impact Object', [ACTI,ALCH,AMMO,ARMA,ARMO,ASPC,CONT,DOOR,FURN,GRAS,IDLM,KEYM,LIGH,LVLC,LVLN,MISC,MSTT,NOTE,PWAT,SCOL,SOUN,STAT,TACT,TERM,TREE,TXST,WEAP])
  ]);

  RegisterRecordDef(DEBR, 'Debris', [
    wbEDIDReq,
    wbRArray('Models', wbDebrisModel(wbModelInfo(MODT))).SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IMGS, 'Image Space', [
    wbEDIDReq,
    wbStruct(DNAM, '', [
      wbStruct('HDR', [
        {00} wbFloat('Eye Adapt Speed'),
        {04} wbFloat('Blur Radius'),
        {08} wbFloat('Blur Passes'),
        {12} wbFloat('Emissive Mult'),
        {16} wbFloat('Target LUM'),
        {20} wbFloat('Upper LUM Clamp'),
        {24} wbFloat('Bright Scale'),
        {28} wbFloat('Bright Clamp'),
        {32} wbFloat('LUM Ramp No Tex'),
        {36} wbFloat('LUM Ramp Min'),
        {40} wbFloat('LUM Ramp Max'),
        {44} wbFloat('Sunlight Dimmer'),
        {48} wbFloat('Grass Dimmer'),
        {52} wbFloat('Tree Dimmer'),
        {56} wbFromVersion(10, wbFloat('Skin Dimmer'))
      ]).SetOptionalFrom(14)
        .SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14])
        .IncludeFlag(dfSummaryMembersAsList),
      wbStruct('Bloom', [
        {60} wbFloat('Blur Radius'),
        {64} wbFloat('Alpha Mult Interior'),
        {68} wbFloat('Alpha Mult Exterior')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Get Hit', [
        {72} wbFloat('Blur Radius'),
        {76} wbFloat('Blur Damping Constant'),
        {80} wbFloat('Damping Constant')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Night Eye', [
        wbFloatColors('Tint Color'),
      {96} wbFloat('Brightness')
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Cinematic', [
        {100} wbFloat('Saturation'),
        wbStruct('Contrast', [
          {104} wbFloat('Avg Lum Value'),
          {108} wbFloat('Value')
        ]).SetSummaryKey([1, 0])
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        {112} wbFloat('Cinematic - Brightness - Value'),
        wbStruct('Tint', [
          wbFloatColors('Color'),
        {128} wbFloat('Value')
        ]).SetSummaryKey([1, 0])
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ]).SetSummaryKey([0, 2, 1, 3])
        .SetSummaryMemberPrefixSuffix(2, 'Brightness ', '')
        .SetSummaryMemberPrefixSuffix(1, 'Contrast (', ')')
        .SetSummaryMemberPrefixSuffix(3, 'Tint (', ')')
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbByteArray('Unknown', 4),
      wbFromVersion(10, wbUnused(4)),
      wbFromVersion(10, wbUnused(4)),
      wbFromVersion(10, wbUnused(4)),
      wbFromVersion(13, wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Saturation',
          {1} 'Contrast',
          {2} 'Tint',
          {3} 'Brightness'
        ], True))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFromVersion(13, wbUnused(3))
    ]).SetOptionalFrom(5)
      .SetRequired
  ]);

  RegisterRecordDef(IMAD, 'Image Space Adapter', [
    wbEDID.SetRequired,
    wbStruct(DNAM, 'Data', [
      wbInteger('Animatable', itU32, wbBoolEnum),
      wbFloat('Duration'),
      wbStruct('HDR', [
        wbIMADMultAddCount('Eye Adapt Speed'),
        wbIMADMultAddCount('Blur Radius'),
        wbIMADMultAddCount('Skin Dimmer'),
        wbIMADMultAddCount('Emissive Mult'),
        wbIMADMultAddCount('Target Lum'),
        wbIMADMultAddCount('Upper Lum Clamp'),
        wbIMADMultAddCount('Bright Scale'),
        wbIMADMultAddCount('Bright Clamp'),
        wbIMADMultAddCount('LUM Ramp No Tex'),
        wbIMADMultAddCount('LUM Ramp Min'),
        wbIMADMultAddCount('LUM Ramp Max'),
        wbIMADMultAddCount('Sunlight Dimmer'),
        wbIMADMultAddCount('Grass Dimmer'),
        wbIMADMultAddCount('Tree Dimmer')
      ]),
      wbStruct('Bloom', [
        wbIMADMultAddCount('Blur Radius'),
        wbIMADMultAddCount('Alpha Mult Interior'),
        wbIMADMultAddCount('Alpha Mult Exterior')
      ]),
      wbStruct('Cinematic', [
        wbIMADMultAddCount('Saturation'),
        wbIMADMultAddCount('Contrast'),
        wbIMADMultAddCount('Contrast Avg Lum'),
        wbIMADMultAddCount('Brightness')
      ]),
      wbInteger('Tint Color', itU32),
      wbInteger('Blur Radius', itU32),
      wbInteger('Double Vision Strength', itU32),
      wbInteger('Radial Blur Strength', itU32),
      wbInteger('Radial Blur Ramp Up', itU32),
      wbInteger('Radial Blur Start', itU32),
      wbInteger('Radial Blur - Use Target', itU32, wbBoolEnum),
      wbFloat('Radial Blur Center X'),
      wbFloat('Radial Blur Center Y'),
      wbInteger('DoF Strength', itU32),
      wbInteger('DoF Distance', itU32),
      wbInteger('DoF Range', itU32),
      wbInteger('DoF - Use Target', itU8, wbBoolEnum),
      wbInteger('DoF Flags', itU8,
        wbFlags([
        {0} 'Mode - Front',
        {1} 'Mode - Back',
        {2} 'No Sky',
        {3} 'Unknown 3',
        {4} 'Unknown 4',
        {5} 'Unknown 5'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2),
      wbInteger('Radial Blur Ramp Down', itU32),
      wbInteger('Radial Blur Down Start', itU32),
      wbInteger('Fade Color', itU32),
      wbInteger('Motion Blur Strength', itU32)
    ]).SetOptionalFrom(8)
      .SetSummaryKeyOnValue([1, 0])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbTimeInterpolators(BNAM, 'Blur Radius'),
    wbTimeInterpolators(VNAM, 'Double Vision Strength'),
    wbArray(TNAM, 'Tint Color', wbColorInterpolator).SetRequired.SetSummaryName('Color Keys'),
    wbArray(NAM3, 'Fade Color', wbColorInterpolator).SetRequired.SetSummaryName('Color Keys'),
    wbRStruct('Radial Blur', [
      wbTimeInterpolators(RNAM, 'Strength'),
      wbTimeInterpolators(SNAM, 'Ramp Up'),
      wbTimeInterpolators(UNAM, 'Start'),
      wbTimeInterpolators(NAM1, 'Ramp Down'),
      wbTimeInterpolators(NAM2, 'Down Start')
    ]).SetRequired,
    wbRStruct('Depth of Field', [
      wbTimeInterpolators(WNAM, 'Strength'),
      wbTimeInterpolators(XNAM, 'Distance'),
      wbTimeInterpolators(YNAM, 'Range')
    ]).SetRequired,
    wbTimeInterpolators(NAM4, 'Motion Blur Strength'),
    wbRStruct('HDR', [
      wbTimeInterpolatorsMultAdd(_00_IAD, _40_IAD, 'Eye Adapt Speed'),
      wbTimeInterpolatorsMultAdd(_01_IAD, _41_IAD, 'Blur Radius'),
      wbTimeInterpolatorsMultAdd(_02_IAD, _42_IAD, 'Skin Dimmer'),
      wbTimeInterpolatorsMultAdd(_03_IAD, _43_IAD, 'Emissive Mult'),
      wbTimeInterpolatorsMultAdd(_04_IAD, _44_IAD, 'Target LUM'),
      wbTimeInterpolatorsMultAdd(_05_IAD, _45_IAD, 'Upper LUM Clamp'),
      wbTimeInterpolatorsMultAdd(_06_IAD, _46_IAD, 'Bright Scale'),
      wbTimeInterpolatorsMultAdd(_07_IAD, _47_IAD, 'Bright Clamp'),
      wbTimeInterpolatorsMultAdd(_08_IAD, _48_IAD, 'LUM Ramp No Tex'),
      wbTimeInterpolatorsMultAdd(_09_IAD, _49_IAD, 'LUM Ramp Min'),
      wbTimeInterpolatorsMultAdd(_0A_IAD, _4A_IAD, 'LUM Ramp Max'),
      wbTimeInterpolatorsMultAdd(_0B_IAD, _4B_IAD, 'Sunlight Dimmer'),
      wbTimeInterpolatorsMultAdd(_0C_IAD, _4C_IAD, 'Grass Dimmer'),
      wbTimeInterpolatorsMultAdd(_0D_IAD, _4D_IAD, 'Tree Dimmer')
    ]).SetRequired,
    wbRStruct('Bloom', [
      wbTimeInterpolatorsMultAdd(_0E_IAD, _4E_IAD, 'Blur Radius'),
      wbTimeInterpolatorsMultAdd(_0F_IAD, _4F_IAD, 'Alpha Mult Interior'),
      wbTimeInterpolatorsMultAdd(_10_IAD, _50_IAD, 'Alpha Mult Exterior')
    ]).SetRequired,
    wbRStruct('Cinematic', [
      wbTimeInterpolatorsMultAdd(_11_IAD, _51_IAD, 'Saturation'),
      wbTimeInterpolatorsMultAdd(_12_IAD, _52_IAD, 'Contrast'),
      wbTimeInterpolatorsMultAdd(_13_IAD, _53_IAD, 'Contrast Avg Lum'),
      wbTimeInterpolatorsMultAdd(_14_IAD, _54_IAD, 'Brightness')
    ]).SetRequired
  ]);

  RegisterRecordDef(FLST, 'FormID List', [
    wbString(EDID, 'Editor ID', 0, cpBenign)
      .SetAfterSet(wbFLSTEDIDAfterSet)
      .SetRequired,
    wbRArrayS('FormIDs',
      wbFormID(LNAM, 'FormID')
    ).SetIsSorted(wbFLSTLNAMIsSorted).SetSummaryName('Forms')
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(PERK, 'Perk', [
    wbEDIDReq,
    wbFULL,
    wbDESCReq,
    wbICON,
    wbConditions,
    wbStruct(DATA, 'Data', [
      wbInteger('Trait', itU8, wbBoolEnum),
      wbInteger('Min Level', itU8),
      wbInteger('Num Ranks', itU8)
        .SetAfterLoad(wbPERKNumRanksAfterLoad)
        .SetAfterSet(wbPERKNumRanksAfterSet)
        .SetDefaultNativeValue(1),
      wbInteger('Playable', itU8, wbBoolEnum),
      wbInteger('Hidden', itU8, wbBoolEnum)
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([1, 2, 0, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)
      .SetRequired,
    wbRArrayS('Effects',
      wbRStructSK([0, 1], 'Effect', [
        wbStructSK(PRKE, [1, 2, 0], 'Header', [
          wbPerkEffectType(wbPERKPRKETypeAfterSet),
          wbInteger('Rank', itU8, wbPERKRankIntToStr, wbPERKRankStrToInt).SetToStr(wbPERKRankToStr),
          wbInteger('Priority', itU8).IncludeFlag(dfSummaryExcludeEmpty)
        ]).SetSummaryKeyOnValue([1, 0, 2])
          .SetSummaryMemberMaxDepthOnValue(0, 1)
          .IncludeFlagOnValue(dfSummaryMembersAsList)
          .IncludeFlagOnValue(dfSummaryNoSortKey)
          .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse),
        wbUnion(DATA, 'Effect Data', wbPerkDATADecider, [
          wbStructSK([0, 1], 'Quest + Stage', [
            wbFormIDCk('Quest', [QUST]).IncludeFlag(dfSummaryNoName),
            wbInteger('Quest Stage', itU8, wbPerkDATAQuestStageToStr, wbQuestStageToInt),
            wbUnused(3)
          ]).SetSummaryKey([0, 1])
            .IncludeFlag(dfSummaryMembersAsList),
          wbFormIDCk('Ability', [SPEL]),
          wbStructSK([0, 1], 'Entry Point', [
            wbInteger('Entry Point', itU8,
              wbEnum([
                {0}  'Calculate Weapon Damage',
                {1}  'Calculate My Critical Hit Chance',
                {2}  'Calculate My Critical Hit Damage',
                {3}  'Calculate Weapon Attack AP Cost',
                {4}  'Calculate Mine Explode Chance',
                {5}  'Adjust Range Penalty',
                {6}  'Adjust Limb Damage',
                {7}  'Calculate Weapon Range',
                {8}  'Calculate To Hit Chance',
                {9}  'Adjust Experience Points',
                {10} 'Adjust Gained Skill Points',
                {11} 'Adjust Book Skill Points',
                {12} 'Modify Recovered Health',
                {13} 'Calculate Inventory AP Cost',
                {14} 'Get Disposition',
                {15} 'Get Should Attack',
                {16} 'Get Should Assist',
                {17} 'Calculate Buy Price',
                {18} 'Get Bad Karma',
                {19} 'Get Good Karma',
                {20} 'Ignore Locked Terminal',
                {21} 'Add Leveled List On Death',
                {22} 'Get Max Carry Weight',
                {23} 'Modify Addiction Chance',
                {24} 'Modify Addiction Duration',
                {25} 'Modify Positive Chem Duration',
                {26} 'Adjust Drinking Radiation',
                {27} 'Activate',
                {28} 'Mysterious Stranger',
                {29} 'Has Paralyzing Palm',
                {30} 'Hacking Science Bonus',
                {31} 'Ignore Running During Detection',
                {32} 'Ignore Broken Lock',
                {33} 'Has Concentrated Fire',
                {34} 'Calculate Gun Spread',
                {35} 'Player Kill AP Reward',
                {36} 'Modify Enemy Critical Hit Chance'
              ])).IncludeFlag(dfSummaryNoName).SetAfterSet(wbPERKEntryPointAfterSet),
            wbInteger('Function', itU8, wbPerkDATAFunctionToStr, wbPerkDATAFunctionToInt).IncludeFlag(dfSummaryNoName).SetAfterSet(wbPerkDATAFunctionAfterSet),
            wbInteger('Perk Condition Tab Count', itU8, nil, cpIgnore)
          ]).SetSummaryKey([0, 1, 2])
            .SetSummaryMemberMaxDepth(2, 1)
            .IncludeFlag(dfSummaryMembersAsList)
            .IncludeFlag(dfSummaryNoSortKey)
        ]).SetRequired,
        wbRArrayS('Perk Conditions',
          wbRStructSK([0], 'Perk Condition', [
            wbInteger(PRKC, 'Run On', itS8, wbPRKCToStr, wbPRKCToInt),
            wbConditions.SetRequired
          ]).SetSummaryKey([0, 1])
            .SetSummaryMemberPrefixSuffix(0, '[', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)
            .SetDontShow(wbPERKPRKCDontShow)),
        wbRStruct('Entry Point Function Parameters', [
          wbInteger(EPFT, 'Type', itU8, wbPerkEPFTToStr, wbPerkEPFTToInt, cpIgnore).SetAfterSet(wbPerkEPFTAfterSet),
          wbUnion(EPFD, 'Data', wbEPFDDecider, [
            wbByteArray('Unknown'),
            wbFloat('Float'),
            wbStruct('Float, Float', [
              wbFloat('Float 1'),
              wbFloat('Float 2')
            ]).SetSummaryKey([0, 1])
              .SetSummaryDelimiter(', ')
              .IncludeFlag(dfSummaryMembersNoName),
            wbFormIDCk('Leveled Item', [LVLI]),
            wbEmpty('None (Script)'),
            wbStruct('Actor Value, Float', [
              wbInteger('Actor Value', itU32, EPFDActorValueToStr, EPFDActorValueToInt),
              wbFloat('Float')
            ]).SetSummaryKey([0, 1])
              .SetSummaryDelimiter(' ')
              .IncludeFlag(dfSummaryMembersNoName)
          ]).IncludeFlag(dfSummaryNoName).SetDontShow(wbEPFDDontShow),
          wbStringKC(EPF2, 'Button Label').SetDontShow(wbEPF2DontShow),
          wbInteger(EPF3, 'Run Immediately', itU16, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty).SetDontShow(wbEPF2DontShow),
          wbEmbeddedScript.SetDontShow(wbEPF2DontShow)
        ]).SetSummaryKey([0, 2, 1, 3, 4])
          .SetSummaryMemberPrefixSuffix(2, '"', '"')
          .SetSummaryMemberMaxDepth(0, 1)
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)
          .SetDontShow(wbPERKPRKCDontShow),
        wbEmpty(PRKF, 'End Marker', cpIgnore).SetRequired
      ]).SetSummaryKey([0, 1, 3, 2])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(2, 'if ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName))
  ]);

  RegisterRecordDef(BPTD, 'Body Part Data', [
    wbEDIDReq,
    wbGenericModel(True),
    wbRArrayS('Body Parts',
      wbRStructSK([1], 'Body Part', [
        wbString(BPTN, 'Part Name'),
        wbString(BPNN, 'Part Node').SetRequired,
        wbString(BPNT, 'VATS Target').SetRequired,
        wbString(BPNI, 'IK Data - Start Node').SetRequired,
        wbStruct(BPND, 'Node Data', [
          wbFloat('Damage Mult'),
          wbInteger('Flags', itU8,
            wbFlags([
              {0} 'Severable',
              {1} 'IK Data',
              {2} 'IK Data - Biped Data',
              {3} 'Explodable',
              {4} 'IK Data - Is Head',
              {5} 'IK Data - Headtracking',
              {6} 'To Hit Chance - Absolute'
            ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbInteger('Part Type', itS8, wbBodyLocationEnum).IncludeFlag(dfSummaryNoName),
          wbInteger('Health Percent', itU8),
          wbInteger('Actor Value', itS8, ActorValueEnum),
          wbInteger('To Hit Chance', itU8),
          wbInteger('Explodable - Explosion Chance %', itU8),
          wbInteger('Explodable - Debris Count', itU16),
          wbFormIDCk('Explodable - Debris', [DEBR, NULL]),
          wbFormIDCk('Explodable - Explosion', [EXPL, NULL]),
          wbFloat('Tracking Max Angle'),
          wbFloat('Explodable - Debris Scale'),
          wbInteger('Severable - Debris Count', itS32),
          wbFormIDCk('Severable - Debris', [DEBR, NULL]),
          wbFormIDCk('Severable - Explosion', [EXPL, NULL]),
          wbFloat('Severable - Debris Scale'),
          wbVec3PosRot('Gore Effects Positioning'),
          wbFormIDCk('Severable - Impact DataSet', [IPDS, NULL]),
          wbFormIDCk('Explodable - Impact DataSet', [IPDS, NULL]),
          wbInteger('Severable - Decal Count', itU8),
          wbInteger('Explodable - Decal Count', itU8),
          wbUnused(2),
          wbFloat('Limb Replacement Scale')
        ]).SetSummaryKeyOnValue([2, 0, 3, 5, 1])
          .SetSummaryPrefixSuffixOnValue(1, '{', '}')
          .IncludeFlagOnValue(dfSummaryMembersAsList)
          .SetRequired,
        wbString(NAM1, 'Limb Replacement Model').SetRequired,
        wbString(NAM4, 'Gore Effects - Target Bone').SetRequired,
        wbModelInfo(NAM5)
      ]).SetSummaryKey([1])
        .IncludeFlag(dfAllowAnyMember)
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfStructFirstNotRequired)
    ).SetRequired,
    wbFormIDCk(RAGA, 'Ragdoll', [RGDL])
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ADDN, 'Addon Node', [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel(True),
    wbInteger(DATA, 'Node Index', itS32).SetRequired,
    wbFormIDCk(SNAM, 'Sound', [SOUN]),
    wbStruct(DNAM, 'Data', [
      wbInteger('Master Particle System Cap', itU16),
      wbByteArray('Unknown', 2)
    ]).SetSummaryKeyOnValue([0])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(AVIF, 'ActorValue Information', [
    wbEDIDReq,
    wbFULL,
    wbDESCReq,
    wbICON,
    wbStringKC(ANAM, 'Short Name', 0, cpTranslate)
  ]);

  RegisterRecordDef(RADS, 'Radiation Stage', [
    wbEDIDReq,
    wbStruct(DATA, '', [
      wbInteger('Trigger Threshold', itU32),
      wbFormIDCk('Actor Effect', [SPEL])
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(CAMS, 'Camera Shot', [
    wbEDIDReq,
    wbGenericModel,
    wbStruct(DATA, 'Data', [
      {00} wbInteger('Action', itU32,
             wbEnum([
               {0} 'Shoot',
               {1} 'Fly',
               {2} 'Hit',
               {3} 'Zoom'
             ])),
      {04} wbInteger('Location', itU32,
             wbEnum([
               {0} 'Attacker',
               {1} 'Projectile',
               {2} 'Target'
             ])),
      {08} wbInteger('Target', itU32,
             wbEnum([
               {0} 'Attacker',
               {1} 'Projectile',
               {2} 'Target'
             ])),
      {12} wbInteger('Flags', itU32,
             wbFlags([
               {0} 'Position Follows Location',
               {1} 'Rotation Follows Target',
               {2} 'Don''t Follow Bone',
               {3} 'First Person Camera',
               {4} 'No Tracer',
               {5} 'Start At Time Zero'
             ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbStruct('Time Multipliers', [
        {16} wbFloat('Player'),
        {20} wbFloat('Target'),
        {24} wbFloat('Global')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      {28} wbFloat('Max Time'),
      {32} wbFloat('Min Time'),
      {36} wbFloat('Target % Between Actors')
    ]).SetOptionalFrom(7)
      .SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(0, '', ',')
      .SetSummaryPrefixSuffixOnValue(1, '', ' ->')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD])
  ]).SetSummaryKey([1, 2])
    .SetSummaryMemberPrefixSuffix(2, '[', ']')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(CPTH, 'Camera Path', [
    wbEDIDReq,
    wbConditions,
    wbStruct(ANAM, 'Camera Paths', [
      wbFormIDCk('Parent', [CPTH, NULL], False, cpBenign),
      wbFormIDCk('Previous', [CPTH, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(DATA, 'Camera Zoom', itU8,
      wbEnum([
        {0} 'Default',
        {1} 'Disable',
        {2} 'Shot List'
      ])).SetRequired,
    wbRArray('Camera Shots', wbFormIDCk(SNAM, 'Camera Shot', [CAMS]))
  ]).SetSummaryKey([1, 4])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(VTYP, 'Voice Type', [
    wbEDIDReq,
    wbInteger(DNAM, 'Flags', itU8,
      wbFlags([
        {0} 'Allow Default Dialog',
        {1} 'Female'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IPCT, 'Impact', [
    wbEDIDReq,
    wbGenericModel,
    wbStruct(DATA, '', [
      wbFloat('Effect - Duration'),
      wbInteger('Effect - Orientation', itU32,
        wbEnum([
          {0} 'Surface Normal',
          {1} 'Projectile Vector',
          {2} 'Projectile Reflection'
        ])).IncludeFlag(dfSummaryNoName),
      wbFloat('Angle Threshold'),
      wbFloat('Placement Radius'),
      wbInteger('Sound Level', itU32, wbSoundLevelEnum),
      wbInteger('No Decal Data', itU32, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbDODT,
    wbFormIDCk(DNAM, 'Texture Set', [TXST]).IncludeFlag(dfSummaryExcludeNULL),
    wbFormIDCk(SNAM, 'Sound 1', [SOUN]),
    wbFormIDCk(NAM1, 'Sound 2', [SOUN])
  ]).SetSummaryKey([1, 4])
    .SetSummaryDelimiter(', ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IPDS, 'Impact DataSet', [
    wbEDIDReq,
    wbStruct(DATA, 'Impacts', [
      wbFormIDCk('Stone', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Dirt', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Grass', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Glass', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Metal', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Wood', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Organic', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Cloth', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Water', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Hollow Metal', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Organic Bug', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Organic Glow', [IPCT, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetOptionalFrom(9)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]);

  RegisterRecordDef(ECZN, 'Encounter Zone', [
    wbEDIDReq,
    wbStruct(DATA, '', [
      wbFormIDCkNoReach('Owner', [NPC_, FACT, NULL]).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeNULL).SetToStr(wbOwnerRankToStr),
      wbInteger('Rank', itS8),
      wbInteger('Minimum Level', itS8),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Never Resets',
          {1} 'Match PC Below Minimum Level'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(1)
    ]).SetSummaryKeyOnValue([2, 0, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MESG, 'Message', [
    wbEDIDReq,
    wbDESCReq,
    wbFULL,
    wbFormIDCk(INAM, 'Icon', [MICN, NULL]).SetRequired,
    wbUnused(NAM0, 0),
    wbUnused(NAM1, 0),
    wbUnused(NAM2, 0),
    wbUnused(NAM3, 0),
    wbUnused(NAM4, 0),
    wbUnused(NAM5, 0),
    wbUnused(NAM6, 0),
    wbUnused(NAM7, 0),
    wbUnused(NAM8, 0),
    wbUnused(NAM9, 0),
    wbInteger(DNAM, 'Flags', itU32,
      wbFlags([
      {0} 'Message Box',
      {1} 'Auto Display'
      ])
    ).SetAfterSet(wbMESGDNAMAfterSet)
     .SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(TNAM, 'Display Time', itU32)
      .SetDefaultNativeValue(2)
      .SetDontShow(wbMESGTNAMDontShow)
      .SetIsRemovable(wbMessageTNAMIsRemovable),
    wbRArray('Menu Buttons',
      wbRStruct('Menu Button', [
        wbStringKC(ITXT, 'Button Text', 0, cpTranslate),
        wbConditions
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
  ]).SetSummaryKey([1])
    .SetAfterLoad(wbMESGAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(RGDL, 'Ragdoll', [
    wbEDIDReq,
    wbInteger(NVER, 'Version', itU32).SetRequired,
    wbStruct(DATA, 'General Data', [
      wbInteger('Dynamic Bone Count', itU32),
      wbUnused(4),
      wbStruct('Enabled', [
        wbInteger('Feedback', itU8, wbBoolEnum),
        wbInteger('Foot IK (broken, don''t use)', itU8, wbBoolEnum),
        wbInteger('Look IK (broken, don''t use)', itU8, wbBoolEnum),
        wbInteger('Grab IK (broken, don''t use)', itU8, wbBoolEnum),
        wbInteger('Pose Matching', itU8, wbBoolEnum)
      ]).SetSummaryKey([0, 1, 2, 3, 4])
        .SetSummaryMemberPrefixSuffix(1, 'Foot IK ', '')
        .SetSummaryMemberPrefixSuffix(2, 'Look IK ', '')
        .SetSummaryMemberPrefixSuffix(3, 'Grab IK ', '')
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbUnused(1)
    ]).SetSummaryKeyOnValue([0, 2])
      .SetSummaryPrefixSuffixOnValue(2, 'Enabled (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(XNAM, 'Actor Base', [CREA, NPC_]).SetRequired,
    wbFormIDCk(TNAM, 'Body Part Data', [BPTD]).SetRequired,
    wbStruct(RAFD, 'Feedback Data', [
    {00} wbFloat('Dynamic/Keyframe Blend Amount'),
    {04} wbFloat('Hierarchy Gain'),
    {08} wbFloat('Position Gain'),
    {12} wbFloat('Velocity Gain'),
    {16} wbFloat('Acceleration Gain'),
    {20} wbFloat('Snap Gain'),
    {24} wbFloat('Velocity Damping'),
         wbStruct('Snap Max Settings', [
           {28} wbFloat('Linear Velocity'),
           {32} wbFloat('Angular Velocity'),
           {36} wbFloat('Linear Distance'),
           {40} wbFloat('Angular Distance')
         ]).SetSummaryKey([0, 1, 2, 3])
           .IncludeFlag(dfSummaryMembersAsList)
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
         wbStruct('Position Max Velocity', [
           {44} wbFloat('Linear'),
           {48} wbFloat('Angular')
         ]).SetSummaryKey([0, 1])
           .IncludeFlag(dfSummaryMembersAsList)
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
         wbStruct('Position Max Velocity', [
           {52} wbInteger('Projectile', itS32, wbDiv(1000)),
           {56} wbInteger('Melee', itS32, wbDiv(1000))
         ]).SetSummaryKey([0, 1])
           .IncludeFlag(dfSummaryMembersAsList)
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
      .SetSummaryPrefixSuffixOnValue(7, 'Snap Max Settings (', ')')
      .SetSummaryPrefixSuffixOnValue(8, 'Position Max Velocity (', ')')
      .SetSummaryPrefixSuffixOnValue(9, 'Position Max Velocity (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbArray(RAFB, 'Feedback Dynamic Bones', wbInteger('Bone', itU16)).SetRequired,
    wbStruct(RAPS, 'Pose Matching Data', [
    {00} wbArray('Match Bones', wbInteger('Bone', itU16, wbHideFFFF), 3).SetSummaryPassthroughMaxCount(3),
    {06} wbInteger('Disable On Move', itU8, wbBoolEnum),
    {07} wbUnused(1),
    {08} wbFloat('Motors Strength'),
    {12} wbFloat('Pose Activation Delay Time'),
    {16} wbFloat('Match Error Allowance'),
    {20} wbFloat('Displacement To Disable')
    ]).SetSummaryKeyOnValue([0, 1, 3, 4, 5, 6])
      .SetSummaryPrefixSuffixOnValue(0, 'Match Bones (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbString(ANAM, 'Death Pose')
  ]);

  RegisterRecordDef(DOBJ, 'Default Object Manager', [
    wbString(EDID, 'Editor ID')
      .SetDefaultNativeValue('DefaultObjectManager')
      .SetRequired
      .IncludeFlag(dfInternalEditOnly),
    wbStruct(DATA, 'Default Objects', [
      wbFormIDCk('Stimpak', [ALCH,NULL]),
      wbFormIDCk('Super Stimpak', [ALCH,NULL]),
      wbFormIDCk('Rad X', [ALCH,NULL]),
      wbFormIDCk('Rad Away', [ALCH,NULL]),
      wbFormIDCk('Morphine', [ALCH,NULL]),
      wbFormIDCk('Perk Paralysis', [SPEL,NULL]),
      wbFormIDCk('Player Faction', [FACT,NULL]),
      wbFormIDCk('Mysterious Stranger NPC', [NPC_,NULL]),
      wbFormIDCk('Mysterious Stranger Faction', [FACT,NULL]),
      wbFormIDCk('Default Music', [MUSC,NULL]),
      wbFormIDCk('Battle Music', [MUSC,NULL]),
      wbFormIDCk('Death Music', [MUSC,NULL]),
      wbFormIDCk('Success Music', [MUSC,NULL]),
      wbFormIDCk('Level Up Music', [MUSC,NULL]),
      wbFormIDCk('Player Voice (Male)', [VTYP,NULL]),
      wbFormIDCk('Player Voice (Male Child)', [VTYP,NULL]),
      wbFormIDCk('Player Voice (Female)', [VTYP,NULL]),
      wbFormIDCk('Player Voice (Female Child)', [VTYP,NULL]),
      wbFormIDCk('Eat Package Default Food', [FLST,NULL]),
      wbFormIDCk('Every Actor Ability', [SPEL,NULL]),
      wbFormIDCk('Drug Wears Off Image Space', [IMAD,NULL])
    ]).SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LGTM, 'Lighting Template', [
    wbEDIDReq,
    wbStruct(DATA, 'Lighting', [
      wbByteColors('Ambient Color'),
      wbByteColors('Directional Color'),
      wbByteColors('Fog Color'),
      wbFloat('Fog Near'),
      wbFloat('Fog Far'),
      wbInteger('Directional Rotation XY', itS32),
      wbInteger('Directional Rotation Z', itS32),
      wbFloat('Directional Fade'),
      wbFloat('Fog Clip Dist'),
      wbFloat('Fog Power')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]);

  RegisterRecordDef(MUSC, 'Music Type', [
    wbEDIDReq,
    wbString(FNAM, 'FileName')
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(GRAS, 'Grass', [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel(True),
    wbStruct(DATA, '', [
      wbInteger('Density', itU8),
      wbInteger('Min Slope', itU8),
      wbInteger('Max Slope', itU8),
      wbUnused(1),
      wbInteger('Unit from water amount', itU16),
      wbUnused(2),
      wbInteger('Unit from water type', itU32,
        wbEnum([
          {0} 'Above - At Least',
          {1} 'Above - At Most',
          {2} 'Below - At Least',
          {3} 'Below - At Most',
          {4} 'Either - At Least',
          {5} 'Either - At Most',
          {6} 'Either - At Most Above',
          {7} 'Either - At Most Below'
        ])).IncludeFlag(dfSummaryNoName),
      wbFloat('Position Range'),
      wbFloat('Height Range'),
      wbFloat('Color Range'),
      wbFloat('Wave Period'),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Vertex Lighting',
          {1} 'Uniform Scaling',
          {2} 'Fit to Slope'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([0, 1, 2, 4, 6, 11])
      .SetSummaryPrefixSuffixOnValue(11, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(HAIR, 'Hair', [
    wbEDIDReq,
    wbFULLReq,
    wbGenericModel(True),
    wbString(ICON, 'Texture').SetRequired,
    wbInteger(DATA, 'Flags', itU8,
      wbFlags([
        {0} 'Playable',
        {1} 'Not Male',
        {2} 'Not Female',
        {3} 'Fixed'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(IDLE, 'Idle Animation', [
    wbEDID,
    wbGenericModel(True),
    wbConditions,
    wbStruct(ANAM, 'Animations', [
      wbFormIDCk('Parent', [IDLE, NULL], False, cpBenign),
      wbFormIDCk('Previous', [IDLE, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DATA, 'Data', [
      wbInteger('Animation Group Section', itU8, wbIdleAnam).IncludeFlag(dfSummaryNoName),
      wbStruct('Looping', [
        wbInteger('Min', itU8),
        wbInteger('Max', itU8)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' to ')
        .IncludeFlag(dfSummaryMembersNoName),
      wbUnused(1),
      wbInteger('Replay Delay', itS16),
      wbInteger('No Attacking', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbUnused(1)
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 1, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(INFO, 'Dialog response',
    wbFlags(wbFlagsList([
    13, 'Unknown 13'
    ])), [
    wbStruct(DATA, 'Data', [
      wbInteger('Type', itU8,
        wbEnum([
        {0} 'Topic',
        {1} 'Conversation',
        {2} 'Combat',
        {3} 'Persuasion',
        {4} 'Detection',
        {5} 'Service',
        {6} 'Miscellaneous',
        {7} 'Radio'
        ])).IncludeFlag(dfSummaryNoName),
      wbNextSpeaker,
      wbInteger('Flags 1', itU8,
        wbFlags([
        {0} 'Goodbye',
        {1} 'Random',
        {2} 'Say Once',
        {3} 'Run Immediately',
        {4} 'Info Refusal',
        {5} 'Random End',
        {6} 'Run for Rumors',
        {7} 'Speech Challenge'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Flags 2', itU8,
        wbFlags([
        {0} 'Say Once a Day',
        {1} 'Always Darken'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([0, 1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(2, '{', '}')
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCkNoReach(QSTI, 'Quest', [QUST]).SetRequired,
    wbFormIDCkNoReach(TPIC, 'Previous Topic', [DIAL]),
    wbFormIDCkNoReach(PNAM, 'Previous INFO', [INFO,NULL]),
    wbRArray('Add Topics', wbFormIDCk(NAME, 'Topic', [DIAL])),
    wbRArray('Responses',
      wbRStruct('Response', [
        wbStruct(TRDT, 'Response Data', [
          wbEmpty('Voice Filename', cpIgnore)
            .SetToStr(wbINFOResponseFileNameToStr)
            .IncludeFlag(dfInternalEditOnly),
          wbInteger('Emotion Type', itU32,
            wbEnum([
            {0} 'Neutral',
            {1} 'Anger',
            {2} 'Disgust',
            {3} 'Fear',
            {4} 'Sad',
            {5} 'Happy',
            {6} 'Surprise',
            {7} 'Pained'
            ])).IncludeFlag(dfSummaryNoName),
          wbInteger('Emotion Value', itS32),
          wbUnused(4),
          wbInteger('Response Number', itU8),
          wbUnused(3),
          wbFormIDCk('Sound', [SOUN,NULL]).IncludeFlag(dfSummaryExcludeNULL),
          wbInteger('Use Emotion Animation', itU8, wbBoolEnum),
          wbUnused(3)
        ]).SetOptionalFrom(5)
          .SetSummaryKeyOnValue([1, 2, 6])
          .IncludeFlagOnValue(dfSummaryMembersAsList),
        wbStringKC(NAM1, 'Response Text', 0, cpTranslate)
          .IncludeFlagOnValue(dfStringTrim)
          .SetRequired,
        wbString(NAM2, 'Script Notes', 0, cpTranslate).SetRequired,
        wbString(NAM3, 'Edits'),
        wbFormIDCk(SNAM, 'Speaker Animation', [IDLE]),
        wbFormIDCk(LNAM, 'Listener Animation', [IDLE])
      ]).SetSummaryKey([1])
        .IncludeFlag(dfCollapsed)
    ),
    wbConditions,
    wbRArray('Choices', wbFormIDCk(TCLT, 'Choice', [DIAL])),
    wbRArray('Link From', wbFormIDCk(TCLF, 'Topic', [DIAL])).SetSummaryName('Topics'),
    wbRStruct('Script (Begin)', [
      wbEmbeddedScriptReq
    ]).SetSummaryKey([0])
      .SetRequired,
    wbRStruct('Script (End)', [
      wbEmpty(NEXT, 'Marker').SetRequired,
      wbEmbeddedScriptReq
    ]).SetSummaryKey([1])
      .SetRequired,
    wbFormIDCk(SNDD, 'Unused', [SOUN]),
    wbStringKC(RNAM, 'Prompt', 0, cpTranslate).IncludeFlagOnValue(dfStringTrim),
    wbFormIDCk(ANAM, 'Speaker', [CREA,NPC_]),
    wbFormIDCk(KNAM, 'ActorValue/Perk', [AVIF,PERK]),
    wbInteger(DNAM, 'Speech Challenge', itU32,
      wbEnum([
      {0} 'None',
      {1} 'Very Easy',
      {2} 'Easy',
      {3} 'Average',
      {4} 'Hard',
      {5} 'Very Hard'
      ]))
  ]).SetAddInfo(wbINFOAddInfo)
    .SetAfterLoad(wbINFOAfterLoad);

  RegisterRecordDef(INGR, 'Ingredient', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbETYPReq,
    wbFloat(DATA, 'Weight').SetRequired,
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Value', itS32),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'No auto-calculation',
          {1} 'Food item'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbEffectsReq
  ]);

  RegisterRecordDef(KEYM, 'Key',
    wbFlags(wbFlagsList([
      10, 'Quest Item'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULLReq,
    wbGenericModel,
    wbICONReq,
    wbSCRI,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(LAND, 'Landscape',
    wbFlags(wbFlagsList([
      18, 'Compressed'
    ])), [
    wbInteger(DATA, 'Flags', itU32,
      wbFlags(wbSparseFlags([
        0,  'Has Vertex Normals/Height Map',
        1,  'Has Vertex Colours',
        2,  'Has Layers',
        3,  'Unknown 3',
        4,  'Auto-Calc Normals',
        10, 'Ignored'
      ], False, 11))
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbLandNormals,
    wbLandHeights,
    wbLandColors,
    wbLandLayers
  ]).SetAddInfo(wbLANDAddInfo);

  RegisterRecordDef(LIGH, 'Light',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      16, 'Random Anim Start',
      25, 'Obstacle'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel,
    wbSCRI,
    wbDEST,
    wbFULL,
    wbICON,
    wbStruct(DATA, '', [
      wbInteger('Time', itS32),
      wbInteger('Radius', itU32),
      wbByteColors('Color').IncludeFlag(dfSummaryNoName),
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
          0,  'Dynamic',
          1,  'Can Carry',
          2,  'Negative',
          3,  'Flicker',
          5,  'Off By Default',
          6,  'Flicker Slow',
          7,  'Pulse',
          8,  'Pulse Slow',
          9,  'Spot Light',
          10, 'Spot Shadow'
        ], False, 11))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Falloff Exponent').SetDefaultNativeValue(1),
      wbFloat('FOV').SetDefaultNativeValue(90),
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbFloat(FNAM, 'Fade value')
      .SetDefaultNativeValue(1.0)
      .SetRequired,
    wbFormIDCk(SNAM, 'Sound', [SOUN])
  ]).SetSummaryKey([7, 2])
    .SetSummaryDelimiter(', ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LSCR, 'Load Screen',
    wbFlags(wbFlagsList([
      10, 'Displays In Main Menu'
    ])), [
    wbEDIDReq,
    wbICONReq,
    wbDESCReq,
    wbLoadScreenLocations
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LTEX, 'Landscape Texture', [
    wbEDIDReq,
    wbICON,
    wbFormIDCk(TNAM, 'Texture', [TXST]).IncludeFlag(dfSummaryExcludeNULL).SetRequired,
    wbStruct(HNAM, 'Havok Data', [
      wbInteger('Material Type', itU8,
        wbEnum([
          {0}  'STONE',
          {1}  'CLOTH',
          {2}  'DIRT',
          {3}  'GLASS',
          {4}  'GRASS',
          {5}  'METAL',
          {6}  'ORGANIC',
          {7}  'SKIN',
          {8}  'WATER',
          {9}  'WOOD',
          {10} 'HEAVY STONE',
          {11} 'HEAVY METAL',
          {12} 'HEAVY WOOD',
          {13} 'CHAIN',
          {14} 'SNOW',
          {15} 'ELEVATOR',
          {16} 'HOLLOW METAL',
          {17} 'SHEET METAL',
          {18} 'SAND',
          {19} 'BRIKEN CONCRETE',
          {20} 'VEHILCE BODY',
          {21} 'VEHILCE PART SOLID',
          {22} 'VEHILCE PART HOLLOW',
          {23} 'BARREL',
          {24} 'BOTTLE',
          {25} 'SODA CAN',
          {26} 'PISTOL',
          {27} 'RIFLE',
          {28} 'SHOPPING CART',
          {29} 'LUNCHBOX',
          {30} 'BABY RATTLE',
          {31} 'RUBER BALL'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Friction', itU8),
      wbInteger('Restitution', itU8)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(SNAM, 'Texture Specular Exponent', itU8).SetRequired,
    wbRArrayS('Grasses', wbFormIDCk(GNAM, 'Grass', [GRAS]))
  ]).SetSummaryKey([1, 2])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LVLC, 'Leveled Creature', [
    wbEDIDReq,
    wbObjectBounds,
    wbInteger(LVLD, 'Chance none', itU8).SetRequired,
    wbInteger(LVLF, 'Flags', itU8,
      wbFlags([
        {0} 'Calculate from all levels <= player''s level',
        {1} 'Calculate for each item in count'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('Creature', [CREA, LVLC]),
        wbCOED
      ]).SetSummaryMemberMaxDepth(0, 1)
        .SetSummaryMemberMaxDepth(1, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ),
    wbGenericModel
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LVLN, 'Leveled NPC', [
    wbEDIDReq,
    wbObjectBounds,
    wbInteger(LVLD, 'Chance none', itU8).SetRequired,
    wbInteger(LVLF, 'Flags', itU8,
      wbFlags([
        {0} 'Calculate from all levels <= player''s level',
        {1} 'Calculate for each item in count'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('NPC', [LVLN, NPC_]),
        wbCOED
      ]).SetSummaryMemberMaxDepth(0, 1)
        .SetSummaryMemberMaxDepth(1, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ),
    wbGenericModel
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

   RegisterRecordDef(LVLI, 'Leveled Item', [
    wbEDIDReq,
    wbObjectBounds,
    wbInteger(LVLD, 'Chance none', itU8).SetRequired,
    wbInteger(LVLF, 'Flags', itU8,
      wbFlags([
        {0} 'Calculate from all levels <= player''s level',
        {1} 'Calculate for each item in count',
        {2} 'Use All'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(LVLG, 'Global', [GLOB]),
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('Item', [ALCH, AMMO, ARMO, BOOK, KEYM, LVLI, MISC, NOTE, WEAP]),
        wbCOED
      ]).SetSummaryMemberMaxDepth(0, 1)
        .SetSummaryMemberMaxDepth(1, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    )
  ]).SetSummaryKey([5])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MGEF, 'Base Effect', [
    wbEDIDReq,
    wbFULL,
    wbDESCReq,
    wbICON,
    wbGenericModel,
    wbStruct(DATA, 'Data', [
    {0}  wbInteger('Flags', itU32,
           wbFlags(wbSparseFlags([
             0,  'Hostile',
             1,  'Recover',
             2,  'Detrimental',
             4,  'Self',
             5,  'Touch',
             6,  'Target',
             7,  'No Duration',
             8,  'No Magnitude',
             9,  'No Area',
             10, 'FX Persist',
             12, 'Gory Visuals',
             13, 'Display Name Only',
             15, 'Radio Broadcast ??',
             19, 'Use skill',
             20, 'Use attribute',
             24, 'Painless',
             25, 'Spray projectile type (or Fog if Bolt is specified as well)',
             26, 'Bolt projectile type (or Fog if Spray is specified as well)',
             27, 'No Hit Effect',
             28, 'No Death Dispel',
             29, '????'
           ], False, 30))
         ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    {1}  wbFloat('Base cost (Unused)'),
    {2}  wbUnion('Assoc. Item', wbMGEFFAssocItemDecider, [
         {0} wbFormIDCk('Unused', [NULL]),
         {1} wbFormIDCk('Assoc. Script', [SCPT, NULL]), //Script
         {2} wbFormIDCk('Assoc. Item', [WEAP, ARMO, NULL]), //Bound Item
         {3} wbFormIDCk('Assoc. Creature', [CREA]) //Summon Creature
         ]).IncludeFlag(dfSummaryExcludeNULL),
    {3}  wbUnused(4),
    {4}  wbInteger('Resistance Type', itS32, ActorValueEnum),
    {5}  wbInteger('Counter Effect Count', itU16),
    {6}  wbUnused(2),
    {7}  wbFormIDCk('Light', [LIGH, NULL]),
    {8}  wbFloat('Projectile speed'),
    {9}  wbFormIDCk('Effect Shader', [EFSH, NULL]),
    {10} wbFormIDCk('Object Display Shader', [EFSH, NULL]),
    {11} wbFormIDCk('Effect sound', [NULL, SOUN]),
    {12} wbFormIDCk('Bolt sound', [NULL, SOUN]),
    {13} wbFormIDCk('Hit sound', [NULL, SOUN]),
    {14} wbFormIDCk('Area sound', [NULL, SOUN]),
    {15} wbFloat('Constant Effect enchantment factor  (Unused)'),
    {16} wbFloat('Constant Effect barter factor (Unused)'),
    {17} wbInteger('Archetype', itU32, wbArchtypeEnum).IncludeFlag(dfSummaryNoName),
    {18} wbActorValue
    ], [0,1,17,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18]).SetSummaryKeyOnValue([17, 2, 18, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbRArrayS('Counter Effects',
      wbFormIDCk(ESCE, 'Effect', [MGEF])
    ).SetCountPath('DATA\Counter Effect Count')
  ]).SetAfterLoad(wbMGEFAfterLoad);

  RegisterRecordDef(MISC, 'Misc. Item',
    wbFlags(wbFlagsList([
      10, 'Quest Item'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(COBJ, 'Constructible Object', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(NPC_, 'Non-Player Character',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      18, 'Compressed',
      19, 'Unknown 19'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL.SetDontShow(wbActorTemplateUseBaseData),
    wbGenericModel(False, wbActorTemplateUseModelAnimation),
    wbStruct(ACBS, 'Configuration', [
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
          0,  'Female',
          1,  'Essential',
          2,  'Is CharGen Face Preset',
          3,  'Respawn',
          4,  'Auto-calc stats',
          7,  'PC Level Mult',
          9,  'No Low Level Processing',
          11, 'No Blood Spray',
          12, 'No Blood Decal',
          20, 'No VATS Melee',
          22, 'Can be all races',
          26, 'No Knockdowns',
          27, 'Not Pushable',
          30, 'No Rotating To Head-track'
        ], False, 31))
          .SetFlagHasDontShow(0,  wbActorTemplateUseTraits)
          .SetFlagHasDontShow(1,  wbActorTemplateUseBaseData)
          .SetFlagHasDontShow(3,  wbActorTemplateUseBaseData)
          .SetFlagHasDontShow(4,  wbActorTemplateUseStats)
          .SetFlagHasDontShow(7,  wbActorTemplateUseStats)
          .SetFlagHasDontShow(9,  wbActorTemplateUseBaseData)
          .SetFlagHasDontShow(11, wbActorTemplateUseModelAnimation)
          .SetFlagHasDontShow(12, wbActorTemplateUseModelAnimation)
          .SetFlagHasDontShow(27, wbActorTemplateUseModelAnimation)
          .SetFlagHasDontShow(30, wbActorTemplateUseModelAnimation)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {04} wbInteger('Fatigue', itU16).SetDontShow(wbActorTemplateUseStats),
      {06} wbInteger('Barter gold', itU16).SetDontShow(wbActorTemplateUseAIData),
      {08} wbUnion('Level', wbACBSLevelDecider, [
             wbInteger('Level', itU16),
             wbInteger('Level Mult', itU16, wbDiv(1000, 2))
               .SetAfterLoad(wbACBSLevelMultAfterLoad)
               .SetDefaultNativeValue(1000)
           ]).SetAfterSet(wbACBSLevelMultAfterSet)
             .SetDontShow(wbActorTemplateUseStats),
      {10} wbInteger('Calc min', itU16).SetDontShow(wbActorTemplateUseStats),
      {12} wbInteger('Calc max', itU16).SetDontShow(wbActorTemplateUseStats),
      {14} wbInteger('Speed Multiplier', itU16).SetDontShow(wbActorTemplateUseStats),
      {16} wbFloat('Karma (Alignment)').SetDontShow(wbActorTemplateUseTraits),
      {20} wbInteger('Disposition Base', itS16).SetDontShow(wbActorTemplateUseTraits),
      {22} wbInteger('Template Flags', itU16, wbTemplateFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([3, 0, 9])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .SetSummaryPrefixSuffixOnValue(9, 'Template Flags: {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbRArrayS('Factions', wbFaction).SetDontShow(wbActorTemplateUseFactions),
    wbFormIDCk(INAM, 'Death item', [LVLI]).SetDontShow(wbActorTemplateUseTraits),
    wbFormIDCk(VTCK, 'Voice', [VTYP])
      .SetDontShow(wbActorTemplateUseTraits)
      .SetRequired,
    wbFormIDCk(TPLT, 'Template', [LVLN, NPC_]),
    wbFormIDCk(RNAM, 'Race', [RACE])
      .SetDontShow(wbActorTemplateUseTraits)
      .SetRequired,
    wbSPLOs,
    wbFormIDCk(EITM, 'Unarmed Attack Effect', [ENCH, SPEL]).SetDontShow(wbActorTemplateUseActorEffectList),
    wbInteger(EAMT, 'Unarmed Attack Animation', itU16, wbAttackAnimationEnum)
      .SetDontShow(wbActorTemplateUseActorEffectList)
      .SetRequired,
    wbDEST.SetDontShow(wbActorTemplateUseModelAnimation),
    wbSCRI.SetDontShow(wbActorTemplateUseScript),
    wbCNTOs.SetDontShow(wbActorTemplateUseInventory),
    wbAIDT,
    wbRArray('Packages', wbFormIDCk(PKID, 'Package', [PACK])).SetDontShow(wbActorTemplateUseAIPackages),
    wbArrayS(KFFZ, 'Animations', wbStringLC('Animation')).SetDontShow(wbActorTemplateUseModelAnimation),
    wbFormIDCk(CNAM, 'Class', [CLAS])
      .SetDontShow(wbActorTemplateUseTraits)
      .SetRequired,
    wbStruct(DATA, '', [
      {00} wbInteger('Base Health', itS32),
      {04} wbArray('Attributes', wbInteger('Attribute', itU8), [
            'Strength',
            'Perception',
            'Endurance',
            'Charisma',
            'Intelligence',
            'Agility',
            'Luck'
          ]).SetSummaryPassthroughMaxCount(7)
            .SetSummaryDelimiter(' ')
            .SetDontShow(wbActorAutoCalcDontShow),
          wbByteArray('Unused'{, 14 - only present in old record versions})
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetDontShow(wbActorTemplateUseStats)
      .SetRequired,
    wbStruct(DNAM, '', [
      {00} wbArray('Skill Values', wbInteger('Skill', itU8), [
             'Barter',
             'Big Guns',
             'Energy Weapons',
             'Explosives',
             'Lockpick',
             'Medicine',
             'Melee Weapons',
             'Repair',
             'Science',
             'Small Guns',
             'Sneak',
             'Speech',
             'Throwing (unused)',
             'Unarmed'
           ]),
      {14} wbArray('Skill Offsets', wbInteger('Skill', itU8), [
             'Barter',
             'Big Guns',
             'Energy Weapons',
             'Explosives',
             'Lockpick',
             'Medicine',
             'Melee Weapons',
             'Repair',
             'Science',
             'Small Guns',
             'Sneak',
             'Speech',
             'Throwing (unused)',
             'Unarmed'
           ])
    ]).SetDontShow(wbActorTemplateUseStatsAutoCalc),
    wbRArrayS('Head Parts',
      wbFormIDCk(PNAM, 'Head Part', [HDPT])
    ).SetDontShow(wbActorTemplateUseModelAnimation),
    wbFormIDCk(HNAM, 'Hair', [HAIR]).SetDontShow(wbActorTemplateUseModelAnimation),
    wbFloat(LNAM, 'Hair length').SetDontShow(wbActorTemplateUseModelAnimation),
    wbFormIDCk(ENAM, 'Eyes', [EYES]).SetDontShow(wbActorTemplateUseModelAnimation),
    wbByteColors(HCLR, 'Hair color')
      .SetDontShow(wbActorTemplateUseModelAnimation)
      .SetRequired,
    wbFormIDCk(ZNAM, 'Combat Style', [CSTY]).SetDontShow(wbActorTemplateUseTraits),
    wbInteger(NAM4, 'Impact Material Type', itU32, wbActorImpactMaterialEnum).SetDontShow(wbActorTemplateUseModelAnimation).SetRequired,
    wbFaceGen.SetDontShow(wbActorTemplateUseModelAnimation),
    wbInteger(NAM5, 'Unknown', itU16)
      .SetDefaultNativeValue(255)
      .SetRequired,
    wbFloat(NAM6, 'Height')
      .SetDontShow(wbActorTemplateUseTraits)
      .SetRequired,
    wbFloat(NAM7, 'Weight')
      .SetDontShow(wbActorTemplateUseTraits)
      .SetRequired
  ]).SetUnordered
    .SetAfterLoad(wbNPCAfterLoad);

  RegisterRecordDef(PACK, 'Package',
    wbFlags(wbFlagsList([
      27, 'Unknown 27'
    ])), [
    wbEDIDReq,
    wbStruct(PKDT, 'General', [
      wbInteger('General Flags', itU32, wbPackageFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU8, wbPackageTypeEnum),
      wbUnused(1),
      wbInteger('Fallout Behavior Flags', itU16,
        wbFlags(wbSparseFlags([
          0, 'Hellos To Player',
          1, 'Random Conversations',
          2, 'Observe Combat Behavior',
          4, 'Reaction To Player Actions',
          5, 'Friendly Fire Comments',
          6, 'Aggro Radius Behavior',
          7, 'Allow Idle Chatter',
          8, 'Avoid Radiation'
        ], False, 9), True)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnion('Type Specific Flags', wbPKDTSpecificFlagsDecider, [
        wbEmpty('Type Specific Flags (missing)', cpIgnore, False, True),
        wbInteger('Type Specific Flags - Find', itU16,
          wbFlags(wbSparseFlags([
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
          ], False, 11), True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Follow', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Escort', itU16,
          wbFlags(wbSparseFlags([
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
          ], False, 11), True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Eat', itU16,
          wbFlags(wbSparseFlags([
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
          ], False, 11), True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Sleep', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Wander', itU16,
          wbFlags([
            {0} 'No Eating',
            {1} 'No Sleeping',
            {2} 'No Conversation',
            {3} 'No Idle Markers',
            {4} 'No Furniture',
            {5} 'No Wandering'
          ], True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Travel', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Accompany', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Use Item At', itU16,
          wbFlags(wbSparseFlags([
            1, 'Sit Down',
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
          ], False, 11), True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Ambush', itU16,
          wbFlags(wbSparseFlags([
            0, 'Hide While Ambushing'
          ], False, 1), True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Flee Not Combat', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Cast Magic', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Sandbox', itU16,
          wbFlags([
            {0} 'No Eating',
            {1} 'No Sleeping',
            {2} 'No Conversation',
            {3} 'No Idle Markers',
            {4} 'No Furniture',
            {5} 'No Wandering'
          ], True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Patrol', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Guard', itU16,
          wbFlags(wbSparseFlags([
            2, 'Remain Near Reference to Guard'
          ], False, 3), True)
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Dialogue', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Use Weapon', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]),
      wbUnused(2)
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([1])
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbRStruct('Locations', [
      wbStruct(PLDT, 'Location 1', [
        wbInteger('Type', itU32,
          wbEnum([     // Byte + filler
            {0} 'Near reference',
            {1} 'In cell',
            {2} 'Near current location',
            {3} 'Near editor location',
            {4} 'Object ID',
            {5} 'Object Type',
            {6} 'Near linked reference',
            {7} 'At package location'
          ])),
        wbUnion('Location', wbPxDTLocationDecider, [
          wbFormIDCkNoReach('Reference', [REFR, PGRE, PMIS, PBEA, ACHR, ACRE, PLYR], True),
          wbFormIDCkNoReach('Cell', [CELL]),
          wbUnused(4),
          wbUnused(4),
          wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH]),
          wbInteger('Object Type', itU32, wbObjectTypeEnum),
          wbUnused(4),
          wbUnused(4)
        ]),
        wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty)
      ]).SetSummaryKeyOnValue([0, 1, 2])
        .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
      wbStruct(PLD2, 'Location 2', [
        wbInteger('Type', itU32,
          wbEnum([
            {0} 'Near reference',
            {1} 'In cell',
            {2} 'Near current location',
            {3} 'Near editor location',
            {4} 'Object ID',
            {5} 'Object Type',
            {6} 'Near linked reference',
            {7} 'At package location'
          ])),
        wbUnion('Location', wbPxDTLocationDecider, [
          wbFormIDCkNoReach('Reference', [REFR, PGRE, PMIS, PBEA, ACHR, ACRE, PLYR], True),
          wbFormIDCkNoReach('Cell', [CELL]),
          wbUnused(4),
          wbUnused(4),
          wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH]),
          wbInteger('Object Type', itU32, wbObjectTypeEnum),
          wbUnused(4),
          wbUnused(4)
        ]),
        wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty)
      ]).SetSummaryKeyOnValue([0, 1, 2])
        .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
    ]).SetSummaryKey([0, 1])
      .SetUnordered
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbStruct(PSDT, 'Schedule', [
      wbInteger('Month', itS8,
        wbPackagePSDTMonthValueToStr,
        wbPackagePSDTMonthValueToInt
      ).SetDefaultEditValue('Any'),
      wbInteger('Day Of Week', itS8, wbPackageScheduleDayOfWeekEnum).SetDefaultNativeValue(-1),
      wbInteger('Date', itS8, wbPackageScheduleDayOfMonthEnum)
        .SetAfterLoad(wbPACKDateAfterLoad)
        .SetAfterSet(wbPACKDateAfterSet),
      wbInteger('Time', itS8, wbPackageScheduleHoursEnum).SetDefaultNativeValue(-1),
      wbInteger('Duration (Hours)', itU32)
    ], cpNormal, True)
      .SetToStr(wbPACKScheduleToStr)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbStruct(PTDT, 'Target 1', [
      wbInteger('Type', itU32,
        wbEnum([
          {0} 'Specific Reference',
          {1} 'Object ID',
          {2} 'Object Type',
          {3} 'Linked Reference'
        ])).SetDefaultNativeValue(2),
      wbUnion('Target', wbPxDTLocationDecider, [
        wbFormIDCkNoReach('Reference', [ACHR, ACRE, REFR, PGRE, PMIS, PBEA, PLYR], True),
        wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, LVLN, LVLC, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, FACT, FLST]),
        wbInteger('Object Type', itU32, wbObjectTypeEnum),
        wbUnused(4)
      ]),
      wbInteger('Count / Distance', itS32).IncludeFlag(dfSummaryExcludeEmpty),
      wbFloat('Unknown')
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(2, '(count / distance ', ')')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbConditions,
    wbIdleAnimation,
    wbFormIDCk(CNAM, 'Combat Style', [CSTY]),
    wbEmpty(PKED, 'Eat Marker'),
    wbInteger(PKE2, 'Escort Distance', itU32),
    wbFloat(PKFD, 'Follow - Start Location - Trigger Radius'),
    wbStruct(PKPT, 'Patrol Flags', [
      wbInteger('Repeatable', itU8, wbBoolEnum).SetDefaultNativeValue(1),
      wbUnused(1)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbStruct(PKW3, 'Use Weapon Data', [
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
          0,  'Always Hit',
          8,  'Do No Damage',
          16, 'Crouch To Reload',
          24, 'Hold Fire When Blocked'
        ], False, 25))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Fire Rate', itU8,
        wbEnum([
          {0} 'Auto Fire',
          {1} 'Volley Fire'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Fire Count', itU8,
        wbEnum([
          {0} 'Number of Bursts',
          {1} 'Repeat Fire'
        ])),
      wbInteger('Number of Bursts', itU16).IncludeFlag(dfSummaryNoName).SetToStr(wbNumberOfBurstsToStr),
      wbStruct('Shoots Per Volleys', [
        wbInteger('Min', itU16),
        wbInteger('Max', itU16)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' to ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
      wbStruct('Pause Between Volleys', [
        wbFloat('Min'),
        wbFloat('Max')
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' to ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
      wbUnused(4)
    ]).SetSummaryKeyOnValue([1, 3, 4, 5, 0])
      .SetSummaryPrefixSuffixOnValue(4, 'Shoots Per Volleys ', '')
      .SetSummaryPrefixSuffixOnValue(5, 'Pause Between Volleys ', '')
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbStruct(PTD2, 'Target 2', [
      wbInteger('Type', itU32,
        wbEnum([
          {0} 'Specific reference',
          {1} 'Object ID',
          {2} 'Object Type',
          {3} 'Linked Reference'
        ])),
      wbUnion('Target', wbPxDTLocationDecider, [
        wbFormIDCkNoReach('Reference', [ACHR, ACRE, REFR, PGRE, PMIS, PBEA, PLYR], True),
        wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, LVLN, LVLC, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, FACT, FLST]),
        wbInteger('Object Type', itU32, wbObjectTypeEnum),
        wbUnused(4)
      ]),
      wbInteger('Count / Distance', itS32).IncludeFlag(dfSummaryExcludeEmpty),
      wbFloat('Unknown')
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(2, '(count / distance ', ')')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbEmpty(PUID, 'Use Item Marker'),
    wbEmpty(PKAM, 'Ambush Marker'),
    wbStruct(PKDD, 'Dialogue Data', [
      wbFloat('FOV'),
      wbFormIDCk('Topic', [DIAL, NULL]).IncludeFlag(dfSummaryNoName),
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
          0, 'No Headtracking',
          8, 'Don''t Control Target Movement'
        ], False, 9))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(4),
      wbInteger('Dialogue Type', itU32,
        wbEnum([
          {0} 'Conversation',
          {1} 'Say To'
        ])).IncludeFlag(dfSummaryNoName),
      wbByteArray('Unknown', 4)
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([4, 1, 0, 2])
      .SetSummaryPrefixSuffixOnValue(2, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbStruct(PLD2, 'Location 2 (again??)', [
      wbInteger('Type', itU32,
        wbEnum([
          {0} 'Near reference',
          {1} 'In cell',
          {2} 'Near current location',
          {3} 'Near editor location',
          {4} 'Object ID',
          {5} 'Object Type',
          {6} 'Near linked reference',
          {7} 'At package location'
        ])),
      wbUnion('Location', wbPxDTLocationDecider, [
        wbFormIDCkNoReach('Reference', [REFR, PGRE, PMIS, PBEA, ACHR, ACRE, PLYR], True),
        wbFormIDCkNoReach('Cell', [CELL]),
        wbUnused(4),
        wbUnused(4),
        wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH]),
        wbInteger('Object Type', itU32, wbObjectTypeEnum),
        wbUnused(4),
        wbUnused(4)
      ]),
      wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbRStruct('OnBegin', [
      wbEmpty(POBA, 'OnBegin Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ]).SetRequired
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbRStruct('OnEnd', [
      wbEmpty(POEA, 'OnEnd Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ]).SetRequired
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbRStruct('OnChange', [
      wbEmpty(POCA, 'OnChange Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ]).SetRequired
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
  ]).SetSummaryKey([1, 2, 4, 5])
    .SetSummaryMemberPrefixSuffix(5, 'if ', '')
    .SetSummaryDelimiter(' ')
    .SetAfterLoad(wbPACKAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(QUST, 'Quest', [
    wbEDIDReq,
    wbSCRI,
    wbFULL,
    wbICON,
    wbStruct(DATA, 'General', [
      wbInteger('Flags', itU8,
        wbFlags(wbSparseFlags([
          0, 'Start game enabled',
          2, 'Allow repeated conversation topics',
          3, 'Allow repeated stages',
          4, 'Default Script Processing Delay'
        ], False, 5))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Priority', itU8),
      wbUnused(2),
      wbFloat('Quest Delay')
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([1, 3, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbConditions,
    wbRArrayS('Stages', wbRStructSK([0], 'Stage', [
      wbInteger(INDX, 'Stage Index', itS16),
      wbRArray('Log Entries', wbRStruct('Log Entry', [
        wbInteger(QSDT, 'Stage Flags', itU8,
          wbFlags([
            {0} 'Complete Quest',
            {1} 'Fail Quest'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbConditions,
        wbStringKC(CNAM, 'Log Entry', 0, cpTranslate),
        wbEmbeddedScriptReq,
        wbFormIDCk(NAM0, 'Next Quest', [QUST]).IncludeFlag(dfSummaryExcludeNULL)
      ]).SetSummaryKey([2, 0, 3, 1, 4])
        .SetSummaryMemberPrefixSuffix(0, 'Flags: {', '}')
        .SetSummaryMemberPrefixSuffix(3, 'Script: ', '')
        .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
        .SetSummaryMemberPrefixSuffix(4, 'Next: ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName))
    ]).SetSummaryKey([1])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)),
    wbRArray('Objectives', wbRStruct('Objective', [
      wbInteger(QOBJ, 'Objective Index', itS32),
      wbStringKC(NNAM, 'Description').SetRequired,
      wbRArray('Targets', wbRStruct('Target', [
        wbStruct(QSTA, 'Target', [
          wbFormIDCkNoReach('Target', [REFR, PGRE, PMIS, PBEA, ACRE, ACHR], True),
          wbInteger('Compass Marker Ignores Locks', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
          wbUnused(3)
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '{Compass Marker Ignores Locks: ', '}')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName),
        wbConditions
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpQuestObjectiveTarget in DefineOptions.Collapse))
    ]).SetSummaryKey([0, 1, 2])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpQuestObjective in DefineOptions.Collapse))
  ]);

  RegisterRecordDef(RACE, 'Race', [
    wbEDIDReq,
    wbFULLReq,
    wbDESCReq,
    wbFactionRelations,
    wbStruct(DATA, '', [
      wbArrayS('Skill Boosts', wbStructSK([0], 'Skill Boost', [
        wbInteger('Skill', itS8, ActorValueEnum),
        wbInteger('Boost', itS8).SetToStr(wbSignedToStr)
      ]).SetSummaryKey([1, 0])
        .SetSummaryMemberPrefixSuffix(0, '', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpObjectProperties in DefineOptions.Collapse), 7),
      wbUnused(2),
      wbFloat('Male Height'),
      wbFloat('Female Height'),
      wbFloat('Male Weight'),
      wbFloat('Female Weight'),
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
          0, 'Playable',
          2, 'Child'
        ], False, 3))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([2, 3, 4, 5, 6])
      .SetSummaryPrefixSuffixOnValue(6, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbFormIDCk(ONAM, 'Older', [RACE]),
    wbFormIDCk(YNAM, 'Younger', [RACE]),
    wbEmpty(NAM2, 'Unknown Marker').SetRequired,
    wbArray(VTCK, 'Voices', wbFormIDCk('Voice', [VTYP]), ['Male', 'Female']).SetRequired,
    wbArray(DNAM, 'Default Hair Styles', wbFormIDCk('Default Hair Style', [HAIR, NULL]), ['Male', 'Female']).SetRequired,
    wbArray(CNAM, 'Default Hair Colors',
      wbInteger('Default Hair Color', itU8,
        wbEnum([
          {0}  'Bleached',
          {1}  'Brown',
          {2}  'Chocolate',
          {3}  'Platinum',
          {4}  'Cornsilk',
          {5}  'Suede',
          {6}  'Pecan',
          {7}  'Auburn',
          {8}  'Ginger',
          {9}  'Honey',
          {10} 'Gold',
          {11} 'Rosewood',
          {12} 'Black',
          {13} 'Chestnut',
          {14} 'Steel',
          {15} 'Champagne'
        ])), [
          {0} 'Male',
          {1} 'Female'
    ]).SetRequired,
    wbFloat(PNAM, 'FaceGen - Main clamp').SetRequired,
    wbFloat(UNAM, 'FaceGen - Face clamp').SetRequired,
    wbByteArray(ATTR, 'Unused').SetRequired,
    wbRStruct('Head Data', [
      wbEmpty(NAM0, 'Head Data Marker').SetRequired,
      wbRStruct('Male Head Data', [
        wbEmpty(MNAM, 'Male Data Marker').SetRequired,
        wbHeadParts
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .SetRequired,
      wbRStruct('Female Head Data', [
        wbEmpty(FNAM, 'Female Data Marker').SetRequired,
        wbHeadParts
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .SetRequired
    ]).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .SetRequired,
    wbRStruct('Body Data', [
      wbEmpty(NAM1, 'Body Data Marker').SetRequired,
      wbRStruct('Male Body Data', [
        wbEmpty(MNAM, 'Male Data Marker'),
        wbBodyParts
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse)
        .SetRequired,
      wbRStruct('Female Body Data', [
        wbEmpty(FNAM, 'Female Data Marker').SetRequired,
        wbBodyParts
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse)
        .SetRequired
    ]).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .SetRequired,
    wbArrayS(HNAM, 'Hairs', wbFormIDCk('Hair', [HAIR])).SetRequired,
    wbArrayS(ENAM, 'Eyes', wbFormIDCk('Eye', [EYES])).SetRequired,
    wbRStruct('FaceGen Data', [
      wbRStruct('Male FaceGen Data', [
        wbEmpty(MNAM, 'Male Data Marker').SetRequired,
        wbFaceGen,
        wbUnknown(SNAM).SetRequired
      ]).SetRequired,
      wbRStruct('Female FaceGen Data', [
        wbEmpty(FNAM, 'Female Data Marker').SetRequired,
        wbFaceGen,
        wbUnknown(SNAM).SetRequired
      ]).SetRequired
    ]).SetRequired
  ]);

  RegisterRefRecordDef(REFR, 'Placed Object',
    wbFlags(wbFlagsList([
       6, 'Hidden From Local Map',
       7, 'Turn Off Fire',  //Only MSTT placing FXSmokeMed01 [00071FED]?
       8, 'Inaccessible',
       9, 'Casts Shadows/Motion Blur',
      10, 'Persistent',
      11, 'Initially Disabled',
      15, 'Visible When Distant',
      16, 'High Priority LOD',  //Requires Visible When Distant
      25, 'No AI Acquire',
      26, 'Navmesh - Filter',
      27, 'Navmesh - Bounding Box',
      28, 'Reflected By Auto Water', //Only REFRs placed in Exterior?
      29, 'Refracted by Auto Water', //Only REFRs placed in Exterior?
      30, 'Navmesh - Ground',
      31, 'Multibound'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
    {
    wbStruct(RCLR, 'Linked Reference Color (Old Format?)', [
      wbStruct('Link Start Color', [
        wbInteger('Red', itU8),
        wbInteger('Green', itU8),
        wbInteger('Blue', itU8),
        wbUnused(1)
      ]),
      wbStruct('Link End Color', [
        wbInteger('Red', itU8),
        wbInteger('Green', itU8),
        wbInteger('Blue', itU8),
        wbUnused(1)
      ])
    ], cpIgnore),}
    wbByteArray(RCLR, 'Unused', 0, cpIgnore),
    wbFormIDCk(NAME, 'Base', [TREE, SOUN, ACTI, DOOR, STAT, FURN, CONT, ARMO, AMMO, LVLN, LVLC,
                              MISC, WEAP, BOOK, KEYM, ALCH, LIGH, GRAS, ASPC, IDLM, ARMA,
                              MSTT, NOTE, PWAT, SCOL, TACT, TERM, TXST, ADDN]).SetRequired,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    {--- ?? ---}
    wbRagdoll,

    {--- Primitive ---}
    wbStruct(XPRM, 'Primitive', [
      wbStruct('Bounds', [
        wbFloat('X', cpNormal, True, 2, 4),
        wbFloat('Y', cpNormal, True, 2, 4),
        wbFloat('Z', cpNormal, True, 2, 4)
      ]).SetToStr(wbVec3ToStr)
        .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse),
      wbFloatRGBA,
      wbInteger('Type', itU32,
        wbEnum([
          {0} 'None',
          {1} 'Box',
          {2} 'Sphere',
          {3} 'Portal Box'
        ])).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([2, 0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger(XTRI, 'Collision Layer', itU32,
      wbEnum([
        {0}  'Unidentified',
        {1}  'Static',
        {2}  'AnimStatic',
        {3}  'Transparent',
        {4}  'Clutter',
        {5}  'Weapon',
        {6}  'Projectile',
        {7}  'Spell',
        {8}  'Biped',
        {9}  'Trees',
        {10} 'Props',
        {11} 'Water',
        {12} 'Trigger',
        {13} 'Terrain',
        {14} 'Trap',
        {15} 'Non Collidable',
        {16} 'Cloud Trap',
        {17} 'Ground',
        {18} 'Portal',
        {19} 'Debris Small',
        {20} 'Debris Large',
        {21} 'Acoustic Space',
        {22} 'Actor Zone',
        {23} 'Projectile Zone',
        {24} 'Gas Trap',
        {25} 'Shell Casing',
        {26} 'Transparent Small',
        {27} 'Invisible Wall',
        {28} 'Transparent Small Anim',
        {29} 'Dead Bip',
        {30} 'Char Controller',
        {31} 'Avoid Box',
        {32} 'Collision Box',
        {33} 'Camera Sphere',
        {34} 'Door Detection',
        {35} 'Camera Pick',
        {36} 'Item Pick',
        {37} 'Line Of Sight',
        {38} 'Path Pick',
        {39} 'Custom Pick 1',
        {40} 'Custom Pick 2',
        {41} 'Spell Explosion',
        {42} 'Dropping Pick'
      ])),
    wbEmpty(XMBP, 'MultiBound Primitive Marker'),

    {--- Bound Contents ---}

    {--- Bound Data ---}
    wbVec3(XMBO, 'Bound Half Extents'),

    {--- Teleport ---}
    wbStruct(XTEL, 'Teleport Destination', [
      wbFormIDCk('Door', [REFR], True)
        .SetFormIDFilter(wbREFRTeleportFilter)
        .SetToStr(wbREFRTeleportToStr),
      wbVec3PosRot,
      wbInteger('No Alarm', itU32, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetSummaryKeyOnValue([0, 2])
      .SetSummaryPrefixSuffixOnValue(2, '{No Alarm: ', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpTeleport in DefineOptions.Collapse),

    {--- Map Data ---}
    wbRStruct('Map Marker', [
      wbEmpty(XMRK, 'Map Marker Data'),
      wbInteger(FNAM, 'Flags', itU8,
        wbFlags([
          {0} 'Visible',
          {1} 'Can Travel To',
          {2} '"Show All" Hidden'
        ])).SetRequired
           .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFULLReq,
      wbStruct(TNAM, '', [
        wbInteger('Type', itU8,
          wbEnum([
            {0}  'None',
            {1}  'City',
            {2}  'Settlement',
            {3}  'Encampment',
            {4}  'Natural Landmark',
            {5}  'Cave',
            {6}  'Factory',
            {7}  'Monument',
            {8}  'Military',
            {9}  'Office',
            {1}  'Town Ruins',
            {10} 'Urban Ruins',
            {11} 'Sewer Ruins',
            {12} 'Metro',
            {13} 'Vault'
          ])),
        wbUnused(1)
      ]).SetSummaryKeyOnValue([0])
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .SetRequired
    ]).SetSummaryKey([2, 3, 1])
      .SetSummaryMemberPrefixSuffix(3, '(', ')')
      .SetSummaryMemberPrefixSuffix(1, '{', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpMapMarker in DefineOptions.Collapse),

    wbInteger(XSRF, 'Special Rendering Flags', itU32,
      wbFlags(wbSparseFlags([
        1, 'Imposter',
        2, 'Use Full Shader in LOD'
      ], False, 3))
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbByteArray(XSRD, 'Special Rendering Data', 4),

    {--- X Target Data ---}
    wbFormIDCk(XTRG, 'Target', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA], True),

    {--- Leveled Actor ----}
    wbXLCM,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time').SetRequired,
      wbEmpty(XPPA, 'Patrol Script Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL]).SetRequired
    ])
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Radio ---}
    wbStruct(XRDO, 'Radio Data', [
      wbFloat('Range Radius'),
      wbInteger('Broadcast Range Type', itU32,
        wbEnum([
          {0} 'Radius',
          {1} 'Everywhere',
          {2} 'Worldspace and Linked Interiors',
          {3} 'Linked Interiors',
          {4} 'Current Cell Only'
        ])).IncludeFlag(dfSummaryNoName),
      wbFloat('Static Percentage'),
      wbFormIDCkNoReach('Position Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([1, 0, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Ownership ---}
    wbOwnership([XCMT, XCMO]),

    {--- Lock ---}
    wbStruct(XLOC, 'Lock Data', [
      wbInteger('Level', itU8),
      wbUnused(3),
      wbFormIDCkNoReach('Key', [KEYM, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Flags', itU8,
        wbFlags(wbSparseFlags([
          2, 'Leveled Lock'
        ], False, 3))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbByteArray('Unknown', 8)
    ]).SetOptionalFrom(5)
      .SetSummaryKeyOnValue([0, 2, 3])
      .SetSummaryPrefixSuffixOnValue(0, 'Level ', '')
      .SetSummaryPrefixSuffixOnValue(2, 'key ', '')
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpLock in DefineOptions.Collapse),

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2).SetToStr(wbREFRRadiusToStr),
    wbFloat(XHLP, 'Health'),
    wbFloat(XRAD, 'Radiation'),
    wbFloat(XCHG, 'Charge'),
    wbRStruct('Ammo', [
      wbFormIDCk(XAMT, 'Type', [AMMO]).SetRequired,
      wbInteger(XAMC, 'Count', itS32).SetRequired
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(1, '', 'x')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Reflected By / Refracted By ---}
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [REFR]),
        wbInteger('Type', itU32,
          wbFlags([
            {0} 'Reflection',
            {1} 'Refraction'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('References'),

    {--- Lit Water ---}
    wbRArrayS('Lit Water',
      wbFormIDCk(XLTW, 'Water', [REFR])
    ).SetSummaryName('References'),

    {--- Decals ---}
    wbRArrayS('Linked Decals',
      wbStructSK(XDCR, [0], 'Decal', [
        wbFormIDCk('Reference', [REFR]),
        wbUnknown
      ])
    ),

    {--- Linked Ref ---}
    wbFormIDCk(XLKR, 'Linked Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
    wbStruct(XCLP, 'Linked Reference Color', [
      wbByteColors('Link Start Color'),
      wbByteColors('Link End Color')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA, PLYR]),
          wbFloat('Delay')
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '(delay ', ')')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '{Parent Activate Only: ', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Enable Parent ---}
    wbXESP,

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),

    {--- Flags ---}
    wbActionFlag,
    wbEmpty(ONAM, 'Open by Default'),
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- Generated Data ---}
    wbStruct(XNDP, 'Navmesh Door Link', [
      wbFormIDCk('Navmesh', [NAVM]),
      wbInteger('Triangle', itS16, wbREFRNavmeshTriangleToStr, wbStringToInt),
      wbUnused(2)
    ]).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(1, 'Tri: [', ']')
      .SetSummaryPrefixSuffixOnValue(0, 'Nav: ', '')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),

    wbStruct(XPOD, 'Portal Data', [
      wbFormIDCk('Origin', [REFR]).SetFormIDFilter(wbREFRPortalFilter),
      wbFormIDCk('Destination', [REFR]).SetFormIDFilter(wbREFRPortalFilter)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbSizePosRot(XPTL, 'Portal Data'),

    wbInteger(XSED, 'SpeedTree Seed', itU8),

    wbRStruct('Room Data', [
      wbStruct(XRMR, 'Header', [
        wbInteger('Linked Rooms Count', itU16),
        wbByteArray('Unknown', 2)
      ]).SetSummaryKeyOnValue([0])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbRArrayS('Linked Rooms',
        wbFormIDCk(XLRM, 'Linked Room', [REFR])
      ).SetCountPath('XRMR\Linked Rooms Count')
    ]).SetSummaryKey([1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName),

    wbSizePosRot(XOCP, 'Occlusion Plane Data'),
    wbStruct(XORD, 'Linked Occlusion Planes', [
      wbFormIDCk('Right Plane', [REFR, NULL]),
      wbFormIDCk('Left Plane', [REFR, NULL]),
      wbFormIDCk('Bottom Plane', [REFR, NULL]),
      wbFormIDCk('Top Plane', [REFR, NULL])
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    wbXLOD,

    {--- 3D Data ---}
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered
    .SetAfterLoad(wbREFRAfterLoad);


  RegisterRecordDef(REGN, 'Region',
    wbFlags(wbFlagsList([
      6, 'Border Region'
    ])), [
    wbEDID,
    wbICON,
    wbByteColors(RCLR, 'Map Color').SetRequired,
    wbFormIDCkNoReach(WNAM, 'Worldspace', [WRLD]),
    wbRegionAreas,

    wbRArrayS('Region Data Entries', wbRStructSK([0], 'Region Data Entry', [
      {always starts with an RDAT}
      wbStructSK(RDAT, [0], 'Data Header', [
        wbInteger('Type', itU32,
          wbEnum([], [
            2, 'Objects',
            3, 'Weather',
            4, 'Map',
            5, 'Land',
            6, 'Grass',
            7, 'Sound'
          ])),
        wbInteger('Override', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
        wbInteger('Priority', itU8),
        wbUnused(2)
      ]).SetSummaryKeyOnValue([0, 2, 1])
        .SetSummaryPrefixSuffixOnValue(2, '(priority ', ')')
        .SetSummaryPrefixSuffixOnValue(1, '{Override: ', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        .SetRequired,

      {followed by one of these: }

      {--- Objects ---}
      wbArray(RDOT, 'Objects',
      wbStruct('Object', [
        wbFormIDCk('Object', [TREE, STAT, LTEX]).IncludeFlag(dfSummaryNoName),
        wbInteger('Parent Index', itU16, wbHideFFFF),
        wbUnused(2),
        wbFloat('Density'),
        wbInteger('Clustering', itU8),
        wbInteger('Min Slope', itU8),
        wbInteger('Max Slope', itU8),
        wbInteger('Flags', itU8,
          wbFlags([
            {0}'Conform to slope',
            {1}'Paint Vertices',
            {2}'Size Variance +/-',
            {3}'X +/-',
            {4}'Y +/-',
            {5}'Z +/-',
            {6}'Tree',
            {7}'Huge Rock'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Radius wrt Parent', itU16),
        wbInteger('Radius', itU16),
        wbFloat('Min Height'),
        wbFloat('Max Height'),
        wbFloat('Sink'),
        wbFloat('Sink Variance'),
        wbFloat('Size Variance'),
        wbStruct('Angle Variance', [
          wbInteger('X', itU16),
          wbInteger('Y', itU16),
          wbInteger('Z', itU16)
        ]).SetToStr(wbVec3ToStr)
          .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse),
        wbUnused(2),
        wbByteArray('Unknown', 4)
      ]).SetSummaryKey([0, 3, 4, 5, 6, 9, 7])
        .SetSummaryMemberPrefixSuffix(7, '{', '}')
        .IncludeFlag(dfSummaryMembersAsList)).SetDontShow(wbREGNObjectsDontShow),

      {--- Map ---}
      wbString(RDMP, 'Map Name', 0, cpTranslate).SetDontShow(wbREGNMapDontShow),

      {--- Grass ---}
      wbArrayS(RDGS, 'Grasses', wbStructSK([0], 'Grass', [
        wbFormIDCk('Grass', [GRAS]),
        wbByteArray('Unknown',4)
      ])).SetDontShow(wbREGNGrassDontShow),

      {--- Sound ---}
      wbInteger(RDMD, 'Music Type', itU32, wbMusicEnum, cpIgnore).SetDontShow(wbNeverShow),
      wbFormIDCk(RDMO, 'Music', [MUSC]).SetDontShow(wbREGNSoundDontShow),
      wbRegionSounds,

      {--- Weather ---}
      wbArrayS(RDWT, 'Weather Types', wbStructSK([0], 'Weather Type', [
        wbFormIDCk('Weather', [WTHR]),
        wbInteger('Chance', itU32),
        wbFormIDCk('Global', [GLOB, NULL]).IncludeFlag(dfSummaryExcludeNULL)
      ]).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(1, '(chance ', ')')
        .SetSummaryMemberPrefixSuffix(2, '(global ', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetDontShow(wbREGNWeatherDontShow)
    ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName))
  ]).SetSummaryKey([3, 4])
    .SetSummaryDelimiter(' ')
    .SetUnordered
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SOUN, 'Sound', [
    wbEDIDReq,
    wbObjectBounds,
    wbString(FNAM, 'Sound FileName'),
    wbRUnion('Sound Data', [
      wbStruct(SNDD, 'Sound Data', [
        wbInteger('Minimum Attenuation Distance', itU8, wbMul(5)),
        wbInteger('Maximum Attenuation Distance', itU8, wbMul(100)),
        wbInteger('Frequency Adjustment %', itS8),
        wbUnused(1),
        wbInteger('Flags', itU32,
          wbFlags([
            {0}  'Random Frequency Shift',
            {1}  'Play At Random',
            {2}  'Environment Ignored',
            {3}  'Random Location',
            {4}  'Loop',
            {5}  'Menu Sound',
            {6}  '2D',
            {7}  '360 LFE',
            {8}  'Dialogue Sound',
            {9}  'Envelope Fast',
            {10} 'Envelope Slow',
            {11} '2D Radius',
            {12} 'Mute When Submerged'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Static attenuation cdB', itS16),
        wbInteger('Stop time ', itU8),
        wbInteger('Start time ', itU8),
        wbArray('Attenuation Curve', wbInteger('Point', itS16), 5).SetSummaryPassthroughMaxCount(5),
        wbInteger('Reverb Attenuation Control', itS16),
        wbInteger('Priority', itS32),
        wbByteArray('Unknown', 8)
      ]).SetSummaryKeyOnValue([0, 1, 2, 5, 6, 7, 9, 10, 8, 4])
        .SetSummaryPrefixSuffixOnValue(6, 'Stop time ', '')
        .SetSummaryPrefixSuffixOnValue(7, 'Start time ', '')
        .SetSummaryPrefixSuffixOnValue(8, 'Curve (', ')')
        .SetSummaryPrefixSuffixOnValue(4, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
        .SetRequired,
      wbStruct(SNDX, 'Sound Data', [
        wbInteger('Minimum attenuation distance', itU8, wbMul(5)),
        wbInteger('Maximum attenuation distance', itU8, wbMul(100)),
        wbInteger('Frequency adjustment %', itS8),
        wbUnused(1),
        wbInteger('Flags', itU32,
          wbFlags([
            {0}  'Random Frequency Shift',
            {1}  'Play At Random',
            {2}  'Environment Ignored',
            {3}  'Random Location',
            {4}  'Loop',
            {5}  'Menu Sound',
            {6}  '2D',
            {7}  '360 LFE',
            {8}  'Dialogue Sound',
            {9}  'Envelope Fast',
            {10} 'Envelope Slow',
            {11} '2D Radius',
            {12} 'Mute When Submerged'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Static attenuation cdB', itS16),
        wbInteger('Stop time ', itU8),
        wbInteger('Start time ', itU8)
      ]).SetSummaryKeyOnValue([0, 1, 2, 5, 6, 7, 4])
        .SetSummaryPrefixSuffixOnValue(6, 'Stop time ', '')
        .SetSummaryPrefixSuffixOnValue(7, 'Start time ', '')
        .SetSummaryPrefixSuffixOnValue(4, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
        .SetRequired
    ]).SetRequired,
    wbArray(ANAM, 'Attenuation Curve', wbInteger('Point', itS16), 5).SetDontShow(wbNeverShow),
    wbInteger(GNAM, 'Reverb Attenuation Control', itS16).SetDontShow(wbNeverShow),
    wbInteger(HNAM, 'Priority', itS32).SetDontShow(wbNeverShow)
  ]).SetSummaryKey([2])
    .SetAfterLoad(wbSOUNAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SPEL, 'Actor Effect', [
    wbEDIDReq,
    wbFULL,
    wbStruct(SPIT, '', [
      wbInteger('Type', itU32,
        wbEnum([
          {0} 'Actor Effect',
          {1} 'Disease',
          {2} 'Power',
          {3} 'Lesser Power',
          {4} 'Ability',
          {5} 'Poison'
        ], [
          10, 'Addiction'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Cost (Unused)', itU32),
      wbInteger('Level (Unused)', itU32),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'No Auto-Calc',
          {1} 'Immune to Silence 1?',
          {2} 'PC Start Effect',
          {3} 'Immune to Silence 2?',
          {4} 'Area Effect Ignores LOS',
          {5} 'Script Effect Always Applies',
          {6} 'Disable Absorb/Reflect',
          {7} 'Force Touch Explode'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([0, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbEffectsReq
  ]);

  RegisterRecordDef(STAT, 'Static',
    wbFlags(wbFlagsList([
      6, 'Has Tree LOD',
      9, 'On Local Map',
      10, 'Quest Item',
      15, 'Visible When Distant',
      25, 'Obstacle',
      26, 'Navmesh - Filter',
      27, 'Navmesh - Bounding Box',
      30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(TES4, 'Main File Header',
    wbFlags(wbFlagsList([
      0, 'ESM',
      4, 'Optimized'
    ])), [
    wbHEDR,
    wbByteArray(OFST, 'Unknown', 0, cpIgnore),
    wbByteArray(DELE, 'Unknown', 0, cpIgnore),
    wbString(CNAM, 'Author', 0, cpTranslate).SetRequired,
    wbString(SNAM, 'Description', 0, cpTranslate),
    wbRArray('Master Files', wbRStruct('Master File', [
      wbStringForward(MAST, 'FileName').SetRequired,
      wbByteArray(DATA, 'Unused', 8, cpIgnore).SetRequired
    ], [ONAM]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfInternalEditOnly, not DefineOptions.AllowMasterFilesEdit),
    wbArray(ONAM, 'Overridden Forms',
      wbFormIDCk('Form', [ACHR,ACRE,LAND,NAVM,PBEA,PGRE,PMIS,REFR])
    ).SetDontShow(wbTES4ONAMDontShow)
     .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
     .IncludeFlag(dfExcludeFromBuildRef),
    wbByteArray(SCRN, 'Screenshot'),
    wbByteArray(XEKD, 'Kept Deletions', 0, cpIgnore).SetDontShow(wbNeverShow).IncludeFlag(dfInternalEditOnly)
  ], cpNormal, True).SetUnordered;

  RegisterRecordDef(PLYR, 'Player Reference', [
    wbEDID,
    wbFormID(PLYR, 'Player')
      .SetDefaultNativeValue($7)
      .SetRequired
  ]).IncludeFlag(dfInternalEditOnly);

  RegisterRecordDef(TREE, 'Tree', [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel(True),
    wbICONReq,
    wbArrayS(SNAM, 'SpeedTree Seeds', wbInteger('SpeedTree Seed', itU32)).SetRequired,
    wbStruct(CNAM, 'Tree Data', [
      wbFloat('Leaf Curvature'),
      wbFloat('Minimum Leaf Angle'),
      wbFloat('Maximum Leaf Angle'),
      wbFloat('Branch Dimming Value'),
      wbFloat('Leaf Dimming Value'),
      wbInteger('Shadow Radius', itS32),
      wbFloat('Rock Speed'),
      wbFloat('Rustle Speed')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbStruct(BNAM, 'Billboard Dimensions', [
      wbFloat('Width'),
      wbFloat('Height')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(WATR, 'Water', [
    wbEDIDReq,
    wbFULL,
    wbString(NNAM, 'Noise Map').SetRequired,
    wbInteger(ANAM, 'Opacity', itU8)
      .SetDefaultNativeValue(75)
      .SetRequired,
    wbInteger(FNAM, 'Flags', itU8,
      wbFlags([
        {0}'Causes Damage',
        {1}'Reflective'
      ])).SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbString(MNAM, 'Material ID').SetRequired,
    wbFormIDCk(SNAM, 'Sound', [SOUN]),
    wbFormIDCk(XNAM, 'Actor Effect', [SPEL]),
    wbInteger(DATA, 'Damage', itU16)
      .SetSizeMatch
      .SetRequired,
    wbStruct(DNAM, 'Visual Data', [
      wbUnused(16),
      wbFloat('Water Properties - Sun Power').SetDefaultNativeValue(50),
      wbFloat('Water Properties - Reflectivity Amount').SetDefaultNativeValue(0.5),
      wbFloat('Water Properties - Fresnel Amount').SetDefaultNativeValue(0.025),
      wbUnused(4),
      wbFloat('Fog Properties - Above Water - Fog Distance - Near Plane'),
      wbFloat('Fog Properties - Above Water - Fog Distance - Far Plane'),
      wbByteColors('Shallow Color', 0, 128, 128),
      wbByteColors('Deep Color', 0, 0, 25),
      wbByteColors('Reflection Color', 255, 255, 255),
      wbUnused(4),
      wbFloat('Rain Simulator - Force').SetDefaultNativeValue(0.1),
      wbFloat('Rain Simulator - Velocity').SetDefaultNativeValue(0.6),
      wbFloat('Rain Simulator - Falloff').SetDefaultNativeValue(0.985),
      wbFloat('Rain Simulator - Dampner').SetDefaultNativeValue(2),
      wbFloat('Displacement Simulator - Starting Size').SetDefaultNativeValue(0.01),
      wbFloat('Displacement Simulator - Force').SetDefaultNativeValue(0.4),
      wbFloat('Displacement Simulator - Velocity').SetDefaultNativeValue(0.6),
      wbFloat('Displacement Simulator - Falloff').SetDefaultNativeValue(0.985),
      wbFloat('Displacement Simulator - Dampner').SetDefaultNativeValue(10),
      wbFloat('Rain Simulator - Starting Size').SetDefaultNativeValue(0.05),
      wbFloat('Noise Properties - Normals - Noise Scale').SetDefaultNativeValue(1),
      wbFloat('Noise Properties - Noise Layer One - Wind Direction'),
      wbFloat('Noise Properties - Noise Layer Two - Wind Direction'),
      wbFloat('Noise Properties - Noise Layer Three - Wind Direction'),
      wbFloat('Noise Properties - Noise Layer One - Wind Speed'),
      wbFloat('Noise Properties - Noise Layer Two - Wind Speed'),
      wbFloat('Noise Properties - Noise Layer Three - Wind Speed'),
      wbFloat('Noise Properties - Normals - Depth Falloff Start'),
      wbFloat('Noise Properties - Normals - Depth Falloff End'),
      wbFloat('Fog Properties - Above Water - Fog Amount').SetDefaultNativeValue(1),
      wbFloat('Noise Properties - Normals - UV Scale').SetDefaultNativeValue(500),
      wbFloat('Fog Properties - Under Water - Fog Amount').SetDefaultNativeValue(1),
      wbFloat('Fog Properties - Under Water - Fog Distance - Near Plane'),
      wbFloat('Fog Properties - Under Water - Fog Distance - Far Plane').SetDefaultNativeValue(1000),
      wbFloat('Water Properties - Distortion Amount').SetDefaultNativeValue(250),
      wbFloat('Water Properties - Shininess').SetDefaultNativeValue(100),
      wbFloat('Water Properties - Reflection HDR Multiplier').SetDefaultNativeValue(1),
      wbFloat('Water Properties - Light Radius').SetDefaultNativeValue(10000),
      wbFloat('Water Properties - Light Brightness').SetDefaultNativeValue(1),
      wbFloat('Noise Properties - Noise Layer One - UV Scale').SetDefaultNativeValue(100),
      wbFloat('Noise Properties - Noise Layer Two - UV Scale').SetDefaultNativeValue(100),
      wbFloat('Noise Properties - Noise Layer Three - UV Scale').SetDefaultNativeValue(100),
      wbFloat('Noise Properties - Noise Layer One - Amplitude Scale'),
      wbFloat('Noise Properties - Noise Layer Two - Amplitude Scale'),
      wbFloat('Noise Properties - Noise Layer Three - Amplitude Scale')
    ]).SetOptionalFrom(43)
      .SetSummaryKeyOnValue([7, 8, 9])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbStruct(DATA, 'Visual Data', [
      wbUnused(16),
      wbFloat('Water Properties - Sun Power'),
      wbFloat('Water Properties - Reflectivity Amount'),
      wbFloat('Water Properties - Fresnel Amount'),
      wbUnused(4),
      wbFloat('Fog Properties - Above Water - Fog Distance - Near Plane'),
      wbFloat('Fog Properties - Above Water - Fog Distance - Far Plane'),
      wbByteColors('Shallow Color'),
      wbByteColors('Deep Color'),
      wbByteColors('Reflection Color'),
      wbUnused(4),
      wbFloat('Rain Simulator - Force'),
      wbFloat('Rain Simulator - Velocity'),
      wbFloat('Rain Simulator - Falloff'),
      wbFloat('Rain Simulator - Dampner'),
      wbFloat('Displacement Simulator - Starting Size'),
      wbFloat('Displacement Simulator - Force'),
      wbFloat('Displacement Simulator - Velocity'),
      wbFloat('Displacement Simulator - Falloff'),
      wbFloat('Displacement Simulator - Dampner'),
      wbFloat('Rain Simulator - Starting Size'),
      wbFloat('Noise Properties - Normals - Noise Scale'),
      wbFloat('Noise Properties - Noise Layer One - Wind Direction'),
      wbFloat('Noise Properties - Noise Layer Two - Wind Direction'),
      wbFloat('Noise Properties - Noise Layer Three - Wind Direction'),
      wbFloat('Noise Properties - Noise Layer One - Wind Speed'),
      wbFloat('Noise Properties - Noise Layer Two - Wind Speed'),
      wbFloat('Noise Properties - Noise Layer Three - Wind Speed'),
      wbFloat('Noise Properties - Normals - Depth Falloff Start'),
      wbFloat('Noise Properties - Normals - Depth Falloff End'),
      wbFloat('Fog Properties - Above Water - Fog Amount'),
      wbFloat('Noise Properties - Normals - UV Scale'),
      wbFloat('Fog Properties - Under Water - Fog Amount'),
      wbFloat('Fog Properties - Under Water - Fog Distance - Near Plane'),
      wbFloat('Fog Properties - Under Water - Fog Distance - Far Plane'),
      wbFloat('Water Properties - Distortion Amount'),
      wbFloat('Water Properties - Shininess'),
      wbFloat('Water Properties - Reflection HDR Multiplier'),
      wbFloat('Water Properties - Light Radius'),
      wbFloat('Water Properties - Light Brightness'),
      wbFloat('Noise Properties - Noise Layer One - UV Scale'),
      wbFloat('Noise Properties - Noise Layer Two - UV Scale'),
      wbFloat('Noise Properties - Noise Layer Three - UV Scale'),
      wbInteger('Damage (Old Format)', itU16)
    ]).SetDontShow(wbMissingDontShow),
    wbUnused(GNAM, 12).SetRequired
  ]).SetAfterLoad(wbWATRAfterLoad);

  RegisterRecordDef(WEAP, 'Weapon',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      27, 'Unknown 27',
      29, 'Unknown 29'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbEnchantment(True),
    wbFormIDCkNoReach(NAM0, 'Ammo', [AMMO, FLST]),
    wbDEST,
    wbREPL,
    wbETYPReq,
    wbBIPL,
    wbYNAM,
    wbZNAM,
    wbRStruct('Shell Casing Model', [
      wbString(MOD2, 'Model FileName'),
      wbModelInfo(MO2T),
      wbMO2S
    ])
    .SetSummaryKey([0])
    .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbRStruct('Scope Model', [
      wbString(MOD3, 'Model FileName'),
      wbModelInfo(MO3T),
      wbMO3S
    ])
    .SetSummaryKey([0])
    .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbFormIDCK(EFSD, 'Scope Effect', [EFSH]),
    wbRStruct('World Model', [
      wbString(MOD4, 'Model FileName'),
      wbModelInfo(MO4T),
      wbMO4S
    ])
    .SetSummaryKey([0])
    .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbString(NNAM, 'Embedded Weapon Node'),
    wbFormIDCk(INAM, 'Impact DataSet', [IPDS]),
    wbFormIDCk(WNAM, '1st Person Model', [STAT]),
    wbFormIDCk(SNAM, 'Sound - Gun - Shoot 3D', [SOUN]),
    wbFormIDCk(XNAM, 'Sound - Gun - Shoot 2D', [SOUN]),
    wbFormIDCk(NAM7, 'Sound - Gun - Shoot 3D Looping', [SOUN]),
    wbFormIDCk(TNAM, 'Sound - Melee - Swing / Gun - No Ammo', [SOUN]),
    wbFormIDCk(NAM6, 'Sound - Block', [SOUN]),
    wbFormIDCk(UNAM, 'Sound - Idle', [SOUN]),
    wbFormIDCk(NAM9, 'Sound - Equip', [SOUN]),
    wbFormIDCk(NAM8, 'Sound - Unequip', [SOUN]),
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbInteger('Health', itS32),
      wbFloat('Weight'),
      wbInteger('Base Damage', itS16),
      wbInteger('Clip Size', itU8)
    ]).SetSummaryKeyOnValue([3, 4, 0, 2, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DNAM, '', [
      {00} wbInteger('Animation Type', itU32, wbWeaponAnimTypeEnum).IncludeFlag(dfSummaryNoName),
      {04} wbFloat('Animation Multiplier'),
      {08} wbFloat('Reach'),
      {12} wbInteger('Flags 1', itU8,
             wbFlags([
               {0} 'Ignores Normal Weapon Resistance',
               {1} 'Automatic',
               {2} 'Has Scope',
               {3} 'Can''t Drop',
               {4} 'Hide Backpack',
               {5} 'Embedded Weapon',
               {6} 'Don''t Use 1st Person IS Animations',
               {7} 'Non-Playable'
             ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {13} wbInteger('Grip Animation', itU8,
             wbEnum([], [
               171, 'HandGrip1',
               172, 'HandGrip2',
               173, 'HandGrip3',
               255, 'DEFAULT'
             ])),
      {14} wbInteger('Ammo Use', itU8),
      {15} wbInteger('Reload Animation', itU8,
             wbEnum([
               {0}  'ReloadA',
               {1}  'ReloadB',
               {2}  'ReloadC',
               {3}  'ReloadD',
               {4}  'ReloadE',
               {5}  'ReloadF',
               {6}  'ReloadG',
               {7}  'ReloadH',
               {8}  'ReloadI',
               {9}  'ReloadJ',
               {10} 'ReloadK'
             ],[
                255, 'None'
             ])),
      {16} wbFloat('Min Spread'),
      {20} wbFloat('Spread'),
      {24} wbUnused(4),
      {28} wbFloat('Sight FOV'),
      {32} wbUnused(4),
      {36} wbFormIDCk('Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      {40} wbInteger('Base VATS To-Hit Chance', itU8),
      {41} wbInteger('Attack Animation', itU8,
             wbEnum([], [
               26,  'AttackLeft',
               32,  'AttackRight',
               38,  'Attack3',
               44,  'Attack4',
               50,  'Attack5',
               56,  'Attack6',
               62,  'Attack7',
               68,  'Attack8',
               74,  'AttackLoop',
               80,  'AttackSpin',
               86,  'AttackSpin2',
               97,  'PlaceMine',
               103, 'PlaceMine2',
               109, 'AttackThrow',
               115, 'AttackThrow2',
               121, 'AttackThrow3',
               127, 'AttackThrow4',
               133, 'AttackThrow5',
               255, 'DEFAULT'
             ])),
      {42} wbInteger('Projectile Count', itU8),
      {43} wbInteger('Embedded Weapon - Actor Value', itU8,
             wbEnum([
               {0} 'Perception',
               {1} 'Endurance',
               {2} 'Left Attack',
               {3} 'Right Attack',
               {4} 'Left Mobility',
               {5} 'Right Mobility',
               {6} 'Brain'
             ])),
      {44} wbFloat('Min Range'),
      {48} wbFloat('Max Range'),
      {52} wbInteger('On Hit', itU32,
             wbEnum([
               {0} 'Normal formula behavior',
               {1} 'Dismember Only',
               {2} 'Explode Only',
               {3} 'No Dismember/Explode'
             ])),
      {56} wbInteger('Flags 2', itU32,
            wbFlags([
              {0}  'Player Only',
              {1}  'NPCs Use Ammo',
              {2}  'No Jam After Reload',
              {3}  'Override - Action Points',
              {4}  'Minor Crime',
              {5}  'Range - Fixed',
              {6}  'Not Used In Normal Combat',
              {7}  'Override - Damage to Weapon Mult',
              {8}  'Don''t Use 3rd Person IS Animations',
              {9}  'Short Burst',
              {10} 'Rumble Alternate',
              {11} 'Long Burst'
            ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {60} wbFloat('Animation Attack Multiplier'),
      {64} wbFloat('Fire Rate'),
      {68} wbFloat('Override - Action Points'),
      {72} wbFloat('Rumble - Left Motor Strength'),
      {76} wbFloat('Rumble - Right Motor Strength'),
      {80} wbFloat('Rumble - Duration'),
      {84} wbFloat('Override - Damage to Weapon Mult'),
      {88} wbFloat('Attack Shots/Sec'),
      {92} wbFloat('Reload Time'),
      {96} wbFloat('Jam Time'),
     {100} wbFloat('Aim Arc'),
     {104} wbInteger('Skill', itS32, ActorValueEnum),
     {108} wbInteger('Rumble - Pattern', itU32,
             wbEnum([
               {0} 'Constant',
               {1} 'Square',
               {2} 'Triangle',
               {3} 'Sawtooth'
             ])),
     {112} wbFloat('Rumble - Wavelength'),
     {116} wbFloat('Limb Dmg Mult'),
     {120} wbInteger('Resist Type', itS32, ActorValueEnum),
     {124} wbFloat('Sight Usage'),
     {128} wbFloat('Semi-Automatic Fire Delay Min'),
     {132} wbFloat('Semi-Automatic Fire Delay Max')
    ]).SetOptionalFrom(36)
      .SetSummaryKeyOnValue([0, 32, 12, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,

   wbStruct(CRDT, 'Critical Data', [
      {00} wbInteger('Critical Damage', itU16),
      {09} wbUnused(2),
      {04} wbFloat('Crit % Mult'),
      {08} wbInteger('On Death', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      {09} wbUnused(3),
      {12} wbFormIDCk('Effect', [SPEL, NULL])
    ], cpNormal, True).SetSummaryKeyOnValue([0, 2, 5, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbInteger(VNAM, 'Sound Level', itU32, wbSoundLevelEnum).SetRequired
  ]).SetAfterLoad(wbWEAPAfterLoad);

  RegisterRecordDef(WTHR, 'Weather', [
    wbEDIDReq,
    wbFormIDCk(_00_IAD, 'Sunrise', [IMAD]),
    wbFormIDCk(_01_IAD, 'Day', [IMAD]),
    wbFormIDCk(_02_IAD, 'Sunset', [IMAD]),
    wbFormIDCk(_03_IAD, 'Night', [IMAD]),
    wbWeatherCloudTextures,
    wbRStruct('Precipitation', [
      wbGenericModel
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbInteger(LNAM, 'Max Cloud Layers', itU32)
      .SetDefaultNativeValue(4)
      .SetRequired,
    wbWeatherCloudSpeed,
    wbWeatherCloudColors,
    wbWeatherColors,
    wbWeatherFogDistance,
    wbUnused(INAM, 304).SetRequired,
    wbStruct(DATA, 'Data', [
      wbInteger('Wind Speed', itU8),
      wbUnused(2),
      wbInteger('Trans Delta', itU8),
      wbInteger('Sun Glare', itU8),
      wbInteger('Sun Damage', itU8),
      wbInteger('Precipitation - Begin Fade In', itU8),
      wbInteger('Precipitation - End Fade Out', itU8),
      wbInteger('Thunder/Lightning - Begin Fade In', itU8),
      wbInteger('Thunder/Lightning - End Fade Out', itU8),
      wbInteger('Thunder/Lightning - Frequency', itU8),
      wbInteger('Flags', itU8,
        wbFlags([
          {0} 'Weather - Pleasant',
          {1} 'Weather - Cloudy',
          {2} 'Weather - Rainy',
          {3} 'Weather - Snow'
        ], True)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbWeatherLightningColor
    ]).SetSummaryKeyOnValue([10, 0, 2, 3, 4])
      .SetSummaryPrefixSuffixOnValue(10, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbWeatherSounds
  ]).SetSummaryKey([13])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(WRLD, 'Worldspace',
    wbFlags(wbFlagsList([
    14, 'Partial Form',
    19, 'Can''t Wait'
    ]), [14]), [
    wbEDIDReq,
    wbFULL,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),
    wbRStruct('Parent Worldspace', [
      wbFormIDCk(WNAM, 'World', [WRLD]),
      wbInteger(PNAM, 'Flags', itU16,
        wbFlags([
          {0} 'Use Land Data',
          {1} 'Use LOD Data',
          {2} 'Use Map Data',
          {3} 'Use Water Data',
          {4} 'Use Climate Data',
          {5} 'Use Image Space Data'
        ], True)
      ).SetRequired
       .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(1, '{', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCk(CNAM, 'Climate', [CLMT])
      .SetDefaultNativeValue(351)
      .SetIsRemovable(wbWorldClimateIsRemovable),
    wbFormIDCk(NAM2, 'Water', [WATR])
      .SetDefaultNativeValue(24)
      .SetIsRemovable(wbWorldWaterIsRemovable),
    wbWorldLODData,
    wbWorldLandData,
    wbICON,
    wbWorldMapData,
    wbWorldMapOffset,
    wbFormIDCk(INAM, 'Image Space', [IMGS]).SetDefaultNativeValue(353),
    wbInteger(DATA, 'Flags', itU8,
      wbFlags(wbSparseFlags([
        0, 'Small World',
        1, 'Can''t Fast Travel',
        4, 'No LOD Water',
        5, 'No LOD Noise',
        6, 'Don''t Allow NPC Fall Damage',
        7, 'Needs Water Adjustment'
      ], False, 8), True)
    ).SetDefaultNativeValue(1)
     .SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbWorldObjectBounds,
    wbFormIDCk(ZNAM, 'Music', [MUSC]),
    wbString(NNAM, 'Canopy Shadow').SetRequired,
    wbString(XNAM, 'Water Noise Texture').SetRequired,
    wbWorldSwapsImpactData,
    wbWorldOffsetData
  ]).SetAfterLoad(wbWorldAfterLoad)
    .SetAfterSet(wbWorldAfterSet);

  AddGroupOrder(GMST);
  AddGroupOrder(TXST);
  AddGroupOrder(MICN);
  AddGroupOrder(GLOB);
  AddGroupOrder(CLAS);
  AddGroupOrder(FACT);
  AddGroupOrder(HDPT);
  AddGroupOrder(HAIR);
  AddGroupOrder(EYES);
  AddGroupOrder(RACE);
  AddGroupOrder(SOUN);
  AddGroupOrder(ASPC);
  //wbAddGroupOrder(SKIL);
  AddGroupOrder(MGEF);
  AddGroupOrder(SCPT);
  AddGroupOrder(LTEX);
  AddGroupOrder(ENCH);
  AddGroupOrder(SPEL);
  AddGroupOrder(ACTI);
  AddGroupOrder(TACT);
  AddGroupOrder(TERM);
  AddGroupOrder(ARMO);
  AddGroupOrder(BOOK);
  //wbAddGroupOrder(CLOT);
  AddGroupOrder(CONT);
  AddGroupOrder(DOOR);
  AddGroupOrder(INGR);
  AddGroupOrder(LIGH);
  AddGroupOrder(MISC);
  AddGroupOrder(STAT);
  AddGroupOrder(SCOL);
  AddGroupOrder(MSTT);
  AddGroupOrder(PWAT);
  AddGroupOrder(GRAS);
  AddGroupOrder(TREE);
  //wbAddGroupOrder(FLOR);
  AddGroupOrder(FURN);
  AddGroupOrder(WEAP);
  AddGroupOrder(AMMO);
  AddGroupOrder(NPC_);
  AddGroupOrder(PLYR);
  AddGroupOrder(CREA);
  AddGroupOrder(LVLC);
  AddGroupOrder(LVLN);
  AddGroupOrder(KEYM);
  AddGroupOrder(ALCH);
  AddGroupOrder(IDLM);
  AddGroupOrder(NOTE);
  AddGroupOrder(COBJ);
  AddGroupOrder(PROJ);
  AddGroupOrder(LVLI);
  AddGroupOrder(WTHR);
  AddGroupOrder(CLMT);
  AddGroupOrder(REGN);
  AddGroupOrder(NAVI);
  AddGroupOrder(CELL);
  //wbAddGroupOrder(REFR);
  //wbAddGroupOrder(ACHR);
  //wbAddGroupOrder(ACRE);
  //wbAddGroupOrder(PMIS);
  //wbAddGroupOrder(PGRE);
  //wbAddGroupOrder(PBEA);
  //wbAddGroupOrder(PFLA);
  AddGroupOrder(WRLD);
  //wbAddGroupOrder(LAND);
  //wbAddGroupOrder(NAVM);
  //wbAddGroupOrder(TLOD);
  AddGroupOrder(DIAL);
  //wbAddGroupOrder(INFO);
  AddGroupOrder(QUST);
  AddGroupOrder(IDLE);
  AddGroupOrder(PACK);
  AddGroupOrder(CSTY);
  AddGroupOrder(LSCR);
  //wbAddGroupOrder(LVSP);
  AddGroupOrder(ANIO);
  AddGroupOrder(WATR);
  AddGroupOrder(EFSH);
  //wbAddGroupOrder(TOFT);
  AddGroupOrder(EXPL);
  AddGroupOrder(DEBR);
  AddGroupOrder(IMGS);
  AddGroupOrder(IMAD);
  AddGroupOrder(FLST);
  AddGroupOrder(PERK);
  AddGroupOrder(BPTD);
  AddGroupOrder(ADDN);
  AddGroupOrder(AVIF);
  AddGroupOrder(RADS);
  AddGroupOrder(CAMS);
  AddGroupOrder(CPTH);
  AddGroupOrder(VTYP);
  AddGroupOrder(IPCT);
  AddGroupOrder(IPDS);
  AddGroupOrder(ARMA);
  AddGroupOrder(ECZN);
  AddGroupOrder(MESG);
  AddGroupOrder(RGDL);
  AddGroupOrder(DOBJ);
  AddGroupOrder(LGTM);
  AddGroupOrder(MUSC);
  gdNexusModsUrl := 'https://www.nexusmods.com/fallout3/mods/637';
  gdLODGenNexusModsUrl := 'https://www.nexusmods.com/fallout3/mods/21174';
  gdHEDRVersion := 0.94;
  gdDefaultFormVersion := 15;
  gdDefaultLandTexture := 'LDirtWasteland01';
end;

initialization
  wbRegisterGameDef([gmFO3], TwbGameDefFO3);
end.
