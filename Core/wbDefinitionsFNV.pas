{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbDefinitionsFNV;

{$I wbDefines.inc}

interface

uses
  wbDefinitionsCommon,
  wbInterface;

type
  TwbGameDefFNV = class(TwbGameDefCommon)
  private
    wbConditionParameters: array of IwbValueDef;
    wbConditionVATSValueParameters: array of IwbValueDef;
    wbConditionBaseObjects: TwbSignatures;

    wbConditionVATSValueEnum: IwbEnumDef;
    wbFormTypeEnum: IwbEnumDef;
    wbHeadPartIndexEnum: IwbEnumDef;
    wbMiscStatEnum: IwbEnumDef;
    wbModEffectEnum: IwbEnumDef;
    wbObjectTypeEnum: IwbEnumDef;
    wbPlayerActionEnum: IwbEnumDef;
    wbReloadAnimEnum: IwbEnumDef;
    wbSkillEnum: IwbEnumDef;
    wbSoundLevelEnum: IwbEnumDef;
    wbVatsValueFunctionEnum: IwbEnumDef;
    wbWeaponAnimTypeEnum: IwbEnumDef;

    wbEDID: IwbSubRecordDef;
    wbEDIDReq: IwbSubRecordDef;
    wbEDIDReqKC: IwbSubRecordDef;
    wbBMDT: IwbRecordMemberDef;
    wbYNAM: IwbSubRecordDef;
    wbZNAM: IwbSubRecordDef;
    wbCOED: IwbRecordMemberDef;
    wbXLCM: IwbSubRecordDef;
    wbREPL: IwbSubRecordDef;
    wbBIPL: IwbSubRecordDef;
    wbDEST: IwbRecordMemberDef;
    wbDESTActor: IwbRecordMemberDef;
    wbDODT: IwbRecordMemberDef;
    wbSLSD: IwbRecordMemberDef;
    wbSPLO: IwbSubRecordDef;
    wbSPLOs: IwbRecordMemberDef;
    wbCNTO: IwbRecordMemberDef;
    wbCNTOs: IwbSubRecordArrayDef;
    wbAIDT: IwbRecordMemberDef;
    wbCSDT: IwbRecordMemberDef;
    wbCSDTs: IwbRecordMemberDef;
    wbFULL: IwbSubRecordDef;
    wbFULLActor: IwbRecordMemberDef;
    wbFULLReq: IwbSubRecordDef;
    wbDESC: IwbSubRecordDef;
    wbDESCReq: IwbSubRecordDef;
    wbXSCL: IwbSubRecordDef;
    wbMODD: IwbRecordMemberDef;
    wbMOSD: IwbRecordMemberDef;
    wbMODS: IwbSubRecordDef;
    wbMO2S: IwbSubRecordDef;
    wbMO3S: IwbSubRecordDef;
    wbMO4S: IwbSubRecordDef;
    wbSCHRReq: IwbRecordMemberDef;
    wbConditions: IwbRecordMemberDef;
    wbSCROs: IwbRecordMemberDef;
    wbEmbeddedScript: IwbRecordMemberDef;
    wbEmbeddedScriptPerk: IwbRecordMemberDef;
    wbEmbeddedScriptReq: IwbRecordMemberDef;
    wbSCRI: IwbSubRecordDef;
    wbSCRIActor: IwbRecordMemberDef;
    wbENAM: IwbSubRecordDef;
    wbXESP: IwbRecordMemberDef;
    wbICON: IwbRecordMemberDef;
    wbICONReq: IwbRecordMemberDef;
    wbActorValue: IwbIntegerDef;
    wbETYP: IwbSubRecordDef;
    wbETYPReq: IwbSubRecordDef;
    wbEFID: IwbSubRecordDef;
    wbEFIT: IwbRecordMemberDef;
    wbEffects: IwbSubRecordArrayDef;
    wbEffectsReq: IwbSubRecordArrayDef;
    wbEffect: IwbRecordMemberDef;
    wbIngredient: IwbRecordMemberDef;
    wbOutput: IwbRecordMemberDef;
    wbFactionRank: IwbRecordMemberDef;
    wbStaticPart: IwbRecordMemberDef;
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
	  {1} ptNone,
    {2} ptFloat,
    {3} ptInteger,
    {4} ptQuestObjective,
    {5} ptQuestStage,
	  {6} ptVariableName,
	  {7} ptVATSValueParam,

	  {8}  ptActorValue,        //wbActorValueEnum
	  {9}  ptAlignment,         //wbAlignmentEnum
	  {10} ptAxis,              //wbAxisEnum
	  {11} ptBodyLocation,      //wbBodyLocationEnum
	  {12} ptCreatureType,      //wbCreatureTypeEnum
	  {13} ptCrimeType,         //wbCrimeTypeEnum
	  {14} ptCriticalStage,     //wbCriticalStageEnum
	  {15} ptEquipType,         //wbEquipTypeEnum
	  {16} ptFormType,          //wbFormTypeEnum
	  {17} ptMenuMode,          //wbMenuModeEnum
	  {18} ptMiscStat,          //wbMiscStatEnum
	  {19} ptPlayerAction,      //wbPlayerActionEnum
	  {20} ptSex,               //wbSecEnum
    {21} ptVATSValueFunction, //wbVATSValueFunctionEnum

    {22} ptForm,
    {23} ptActor,           //ACHR, ACRE
	  {24} ptActorBase,       //CREA, NPC_
	  {25} ptArmor,           //ARMO
	  {26} ptBaseEffect,      //MGEF
	  {27} ptBaseObject,      //ACTI, ALCH, AMMO, ARMA, ARMO, ASPC, BOOK, CONT, DOOR, FURN, GRAS, IDLM, KEYM, LIGH, MISC, MSTT, NOTE, PWAT, SCOL, SOUN, STAT, TACT, TERM, TREE, WEAP
	  {28} ptCasino,          //CSNO
	  {29} ptCell,            //CELL
	  {30} ptChallenge,       //CHAL
	  {31} ptClass,           //CLAS
	  {32} ptEffectItem,      //SPEL
	  {33} ptEncounterZone,   //ECZN
	  {34} ptFaction,         //FACT
	  {35} ptFormList,        //FLST
	  {36} ptFurniture,       //FURN
	  {37} ptGlobal,          //GLOB
	  {38} ptIdleForm,        //IDLE
	  {39} ptInventoryObject, //ALCH, AMMO, ARMAARMO, BOOK, KEYM, MISC, NOTE, WEAP
	  {40} ptNote,            //NOTE
	  {41} ptOwner,           //FACT, NPC_
	  {42} ptPackage,         //PACK
	  {43} ptPerk,            //PERK
	  {44} ptQuest,           //QUST
	  {45} ptRace,            //RACE
	  {46} ptReference,       //ACHR, ACRE, PGRE, REFR
    {47} ptRegion,          //REGN
	  {48} ptReputation,      //REPU
	  {49} ptVoiceType,       //VTYP
    {50} ptWeapon,          //WEAP
    {51} ptWeather,         //WTHR
    {52} ptWorldspace       //WRLD
  );

  PConditionFunction = ^TConditionFunction;
  TConditionFunction = record
    Index: Integer;
    Name: string;
    ParamType1: TConditionParameterType;
    ParamType2: TConditionParameterType;
  end;

const
  wbConditionFunctions : array[0..451] of TConditionFunction = (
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
    (Index:  98; Name: 'GetPlayerControlsDisabled'; ParamType1: ptInteger; ParamType2: ptInteger),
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
    (Index: 420; Name: 'GetObjectiveCompleted'; ParamType1: ptQuest; ParamType2: ptQuestObjective),
    (Index: 421; Name: 'GetObjectiveDisplayed'; ParamType1: ptQuest; ParamType2: ptQuestObjective),
    (Index: 427; Name: 'GetIsVoiceType'; ParamType1: ptVoiceType),
    (Index: 428; Name: 'GetPlantedExplosive'),
    (Index: 430; Name: 'IsActorTalkingThroughActivator'),
    (Index: 431; Name: 'GetHealthPercentage'),
    (Index: 433; Name: 'GetIsObjectType'; ParamType1: ptFormType),
    (Index: 435; Name: 'GetDialogueEmotion'),
    (Index: 436; Name: 'GetDialogueEmotionValue'),
    (Index: 438; Name: 'GetIsCreatureType'; ParamType1: ptCreatureType),
    (Index: 446; Name: 'GetInZone'; ParamType1: ptEncounterZone),
    (Index: 449; Name: 'HasPerk'; ParamType1: ptPerk; ParamType2: ptInteger),
    (Index: 450; Name: 'GetFactionRelation'; ParamType1: ptActor),
    (Index: 451; Name: 'IsLastIdlePlayed'; ParamType1: ptIdleForm),
    (Index: 454; Name: 'GetPlayerTeammate'),
    (Index: 455; Name: 'GetPlayerTeammateCount'),
    (Index: 459; Name: 'GetActorCrimePlayerEnemy'),
    (Index: 460; Name: 'GetActorFactionPlayerEnemy'),
    (Index: 462; Name: 'IsPlayerTagSkill'; ParamType1: ptActorValue),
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
    (Index: 573; Name: 'GetReputation'; ParamType1: ptReputation; ParamType2: ptInteger),
    (Index: 574; Name: 'GetReputationPct'; ParamType1: ptReputation; ParamType2: ptInteger),
    (Index: 575; Name: 'GetReputationThreshold'; ParamType1: ptReputation; ParamType2: ptInteger),
    (Index: 586; Name: 'IsHardcore'),
    (Index: 601; Name: 'GetForceHitReaction'),
    (Index: 607; Name: 'ChallengeLocked'; ParamType1: ptChallenge),
    (Index: 610; Name: 'GetCasinoWinningStage'; ParamType1: ptCasino),
    (Index: 612; Name: 'PlayerInRegion'; ParamType1: ptRegion),
    (Index: 614; Name: 'GetChallengeCompleted'; ParamType1: ptChallenge),
    (Index: 619; Name: 'IsAlwaysHardcore'),

    // Added by (x)NVSE - up to v6.3.4
    (Index: 1024; Name: 'GetNVSEVersion'),
    (Index: 1025; Name: 'GetNVSERevision'),
    (Index: 1026; Name: 'GetNVSEBeta'),
    (Index: 1028; Name: 'GetWeight'; ParamType1: ptInventoryObject),
    (Index: 1029; Name: 'GetHealth'; ParamType1: ptFormType),
    (Index: 1030; Name: 'GetValue'; ParamType1: ptInventoryObject),
    (Index: 1034; Name: 'GetType'; ParamType1: ptFormType),
    (Index: 1036; Name: 'GetEquipType'; ParamType1: ptInventoryObject),
    (Index: 1038; Name: 'GetWeaponClipRounds'; ParamType1: ptInventoryObject),
    (Index: 1039; Name: 'GetAttackDamage'; ParamType1: ptInventoryObject),
    (Index: 1040; Name: 'GetWeaponType'; ParamType1: ptInventoryObject),
    (Index: 1041; Name: 'GetWeaponMinSpread'; ParamType1: ptInventoryObject),
    (Index: 1042; Name: 'GetWeaponSpread'; ParamType1: ptInventoryObject),
    (Index: 1044; Name: 'GetWeaponSightFOV'; ParamType1: ptInventoryObject),
    (Index: 1045; Name: 'GetWeaponMinRange'; ParamType1: ptInventoryObject),
    (Index: 1046; Name: 'GetWeaponMaxRange'; ParamType1: ptInventoryObject),
    (Index: 1047; Name: 'GetWeaponAmmoUse'; ParamType1: ptInventoryObject),
    (Index: 1048; Name: 'GetWeaponActionPoints'; ParamType1: ptInventoryObject),
    (Index: 1049; Name: 'GetWeaponCritDamage'; ParamType1: ptInventoryObject),
    (Index: 1050; Name: 'GetWeaponCritChance'; ParamType1: ptInventoryObject),
    (Index: 1052; Name: 'GetWeaponFireRate'; ParamType1: ptInventoryObject),
    (Index: 1053; Name: 'GetWeaponAnimAttackMult'; ParamType1: ptInventoryObject),
    (Index: 1054; Name: 'GetWeaponRumbleLeftMotor'; ParamType1: ptInventoryObject),
    (Index: 1055; Name: 'GetWeaponRumbleRightMotor'; ParamType1: ptInventoryObject),
    (Index: 1056; Name: 'GetWeaponRumbleDuration'; ParamType1: ptInventoryObject),
    (Index: 1057; Name: 'GetWeaponRumbleWavelength'; ParamType1: ptInventoryObject),
    (Index: 1058; Name: 'GetWeaponAnimShotsPerSec'; ParamType1: ptInventoryObject),
    (Index: 1059; Name: 'GetWeaponAnimReloadTime'; ParamType1: ptInventoryObject),
    (Index: 1060; Name: 'GetWeaponAnimJamTime'; ParamType1: ptInventoryObject),
    (Index: 1061; Name: 'GetWeaponSkill'; ParamType1: ptInventoryObject),
    (Index: 1062; Name: 'GetWeaponResistType'; ParamType1: ptInventoryObject),
    (Index: 1063; Name: 'GetWeaponFireDelayMin'; ParamType1: ptInventoryObject),
    (Index: 1064; Name: 'GetWeaponFireDelayMax'; ParamType1: ptInventoryObject),
    (Index: 1065; Name: 'GetWeaponAnimMult'; ParamType1: ptInventoryObject),
    (Index: 1066; Name: 'GetWeaponReach'; ParamType1: ptInventoryObject),
    (Index: 1067; Name: 'GetWeaponIsAutomatic'; ParamType1: ptInventoryObject),
    (Index: 1068; Name: 'GetWeaponHandGrip'; ParamType1: ptInventoryObject),
    (Index: 1069; Name: 'GetWeaponReloadAnim'; ParamType1: ptInventoryObject),
    (Index: 1070; Name: 'GetWeaponBaseVATSChance'; ParamType1: ptInventoryObject),
    (Index: 1071; Name: 'GetWeaponAttackAnimation'; ParamType1: ptInventoryObject),
    (Index: 1072; Name: 'GetWeaponNumProjectiles'; ParamType1: ptInventoryObject),
    (Index: 1073; Name: 'GetWeaponAimArc'; ParamType1: ptInventoryObject),
    (Index: 1074; Name: 'GetWeaponLimbDamageMult'; ParamType1: ptInventoryObject),
    (Index: 1075; Name: 'GetWeaponSightUsage'; ParamType1: ptInventoryObject),
    (Index: 1076; Name: 'GetWeaponHasScope'; ParamType1: ptInventoryObject),
    (Index: 1089; Name: 'ListGetFormIndex'; ParamType1: ptFormList; ParamType2: ptFormType),
    (Index: 1098; Name: 'GetEquippedCurrentHealth'; ParamType1: ptInteger),
    (Index: 1102; Name: 'GetNumItems'),
    (Index: 1105; Name: 'GetCurrentHealth'),
    (Index: 1107; Name: 'IsKeyPressed'; ParamType1: ptInteger; ParamType2: ptInteger),
    (Index: 1131; Name: 'IsControlPressed'; ParamType1: ptInteger),
    (Index: 1144; Name: 'GetArmorAR'; ParamType1: ptInventoryObject),
    (Index: 1145; Name: 'IsPowerArmor'; ParamType1: ptInventoryObject),
    (Index: 1148; Name: 'IsQuestItem'; ParamType1: ptInventoryObject),
    (Index: 1203; Name: 'GetArmorDT'; ParamType1: ptInventoryObject),
    (Index: 1212; Name: 'GetWeaponRequiredStrength'; ParamType1: ptInventoryObject),
    (Index: 1213; Name: 'GetWeaponRequiredSkill'; ParamType1: ptInventoryObject),
    (Index: 1218; Name: 'GetAmmoSpeed'; ParamType1: ptInventoryObject),
    (Index: 1219; Name: 'GetAmmoConsumedPercent'; ParamType1: ptInventoryObject),
    (Index: 1254; Name: 'GetWeaponLongBursts'; ParamType1: ptInventoryObject),
    (Index: 1256; Name: 'GetWeaponFlags1'; ParamType1: ptInventoryObject),
    (Index: 1257; Name: 'GetWeaponFlags2'; ParamType1: ptInventoryObject),
    (Index: 1266; Name: 'GetEquippedWeaponModFlags'),
    (Index: 1271; Name: 'HasOwnership'; ParamType1: ptReference),
    (Index: 1272; Name: 'IsOwned'; ParamType1: ptActor),
    (Index: 1274; Name: 'GetDialogueTarget'; ParamType1: ptActor),
    (Index: 1275; Name: 'GetDialogueSubject'; ParamType1: ptActor),
    (Index: 1276; Name: 'GetDialogueSpeaker'; ParamType1: ptActor),
    (Index: 1278; Name: 'GetAgeClass'; ParamType1: ptActorBase),
    (Index: 1286; Name: 'GetTokenValue'; ParamType1: ptFormType),
    (Index: 1288; Name: 'GetTokenRef'; ParamType1: ptFormType),
    (Index: 1291; Name: 'GetPaired'; ParamType1: ptInventoryObject; ParamType2: ptActorBase),
    (Index: 1292; Name: 'GetRespawn'; ParamType1: ptACtorBase),
    (Index: 1294; Name: 'GetPermanent'; ParamType1: ptReference),
    (Index: 1297; Name: 'IsRefInList'; ParamType1: ptFormList; ParamType2: ptFormType),
    (Index: 1301; Name: 'GetPackageCount'; ParamType1: ptReference),
    (Index: 1440; Name: 'IsPlayerSwimming'),
    (Index: 1441; Name: 'GetTFC'),
    (Index: 1475; Name: 'GetPerkRank'; ParamType1: ptPerk; ParamType2: ptActor),
    (Index: 1476; Name: 'GetAltPerkRank'; ParamType1: ptPerk; ParamType2: ptActor),
    (Index: 1541; Name: 'GetActorFIKstatus'),
    (Index: 1587; Name: 'GetWeaponRegenRate'; ParamType1: ptInventoryObject),
    (Index: 1590; Name: 'CallFunctionCond'; ParamType1: ptFormList; ParamType2: ptInteger),
    (Index: 1623; Name: 'HasAmmoEquipped'; ParamType1: ptInventoryObject),
    (Index: 1624; Name: 'GetEquippedWeaponCanUseAmmo'; ParamType1: ptInventoryObject),
    (Index: 1625; Name: 'IsEquippedAmmoInList'; ParamType1: ptFormList),
    (Index: 1626; Name: 'GetEquippedWeaponUsesAmmoList'; ParamType1: ptFormList),
    (Index: 1631; Name: 'GetWeaponCanUseAmmo'; ParamType1: ptInventoryObject; ParamType2: ptInventoryObject),

    // Added by nvse_plugin_ExtendedActorVariables - obsolete & unreleased
    (Index: 4352; Name: 'GetExtendedActorVariable'; ParamType1: ptInventoryObject),
    (Index: 4353; Name: 'GetBaseExtendedActorVariable'; ParamType1: ptInventoryObject),
    (Index: 4355; Name: 'GetModExtendedActorVariable'; ParamType1: ptInventoryObject),

    // Added by nvse_extender - up to v19
    (Index: 4420; Name: 'NX_GetEVFl'; ParamType1: ptNone),  // Actually ptString, but it cannot be used in GECK
    (Index: 4426; Name: 'NX_GetQVEVFl'; ParamType1: ptQuest; ParamType2: ptInteger),

    // Added by lutana_nvse - now in JIP NVSE Plugin
    (Index: 4612; Name: 'IsButtonPressed'; ParamType1: ptInteger),
    (Index: 4613; Name: 'GetLeftStickX'),
    (Index: 4614; Name: 'GetLeftStickY'),
    (Index: 4615; Name: 'GetRightStickX'),
    (Index: 4616; Name: 'GetRightStickY'),
    (Index: 4617; Name: 'GetLeftTrigger'),
    (Index: 4618; Name: 'GetRightTrigger'),
    (Index: 4708; Name: 'GetArmorClass'; ParamType1: ptForm),
    (Index: 4709; Name: 'IsRaceInList'; ParamType1: ptFormList),
    (Index: 4758; Name: 'IsButtonDisabled'; ParamType1: ptInteger),
    (Index: 4761; Name: 'IsButtonHeld'; ParamType1: ptInteger),
    (Index: 4774; Name: 'IsTriggerDisabled'; ParamType1: ptInteger),
    (Index: 4777; Name: 'IsTriggerHeld'; ParamType1: ptInteger),
    (Index: 4822; Name: 'GetReferenceFlag'; ParamType1: ptInteger),
    (Index: 4832; Name: 'GetDistance2D'; ParamType1: ptReference),
    (Index: 4833; Name: 'GetDistance3D'; ParamType1: ptReference),
    (Index: 4843; Name: 'PlayerHasKey'),
    (Index: 4897; Name: 'ActorHasEffect'; ParamType1: ptBaseEffect),

    // Added by JIP NVSE Plugin - up to v57.30
    (Index: 5637; Name: 'GetIsPoisoned'),
    (Index: 5708; Name: 'IsEquippedWeaponSilenced'),
    (Index: 5709; Name: 'IsEquippedWeaponScoped'),
    (Index: 5884; Name: 'IsPCInCombat'),
    (Index: 5894; Name: 'GetEncumbranceRate'),
    (Index: 5947; Name: 'GetActorLightAmount'),
    (Index: 5951; Name: 'GetGameDifficulty'),
    (Index: 5962; Name: 'GetPCDetectionState'),
    (Index: 5969; Name: 'GetPipboyRadio'),
    (Index: 5993; Name: 'IsAttacking'),
    (Index: 5994; Name: 'GetPCUsingScope'),
    (Index: 6010; Name: 'GetPCUsingIronSights'),
    (Index: 6012; Name: 'GetRadiationLevelAlt'),
    (Index: 6013; Name: 'IsInWater'),
    (Index: 6058; Name: 'GetAlwaysRun'),
    (Index: 6059; Name: 'GetAutoMove'),
    (Index: 6061; Name: 'GetIsRagdolled'),
    (Index: 6065; Name: 'AuxVarGetFltCond'; ParamType1: ptQuest; ParamType2: ptInteger),
    (Index: 6069; Name: 'IsInAir'),
    (Index: 6073; Name: 'GetHasContactType'; ParamType1: ptInteger),
    (Index: 6124; Name: 'IsSpellTargetAlt'; ParamType1: ptEffectItem),
    (Index: 6167; Name: 'IsIdlePlayingEx'; ParamType1: ptForm),
    (Index: 6186; Name: 'IsInCharGen'),
    (Index: 6192; Name: 'GetWaterImmersionPerc'),
    (Index: 6204; Name: 'IsFleeing'),
    (Index: 6217; Name: 'GetTargetUnreachable'),
    (Index: 6268; Name: 'IsInKillCam'),
    (Index: 6301; Name: 'IsStickDisabled'; ParamType1: ptInteger),
    (Index: 6317; Name: 'GetHardcoreTracking'),
    (Index: 6321; Name: 'GetNoteRead'; ParamType1: ptNote),
    (Index: 6361; Name: 'GetInFactionList'; ParamType1: ptFormList),
    (Index: 6368; Name: 'GetGroundMaterial'),
    (Index: 6391; Name: 'EquippedWeaponHasModType'; ParamType1: ptInteger),
    (Index: 6426; Name: 'IsSpellTargetList'; ParamType1: ptFormList),
    (Index: 6462; Name: 'HasKeywordCond'; ParamType1: ptInteger),

    // Added by JohnnyGuitar NVSE - up to v5.07
    (Index: 8501; Name: 'GetBaseScale'),
    (Index: 8549; Name: 'GetQuestFailed'; ParamType1: ptQuest),
    (Index: 8623; Name: 'GetLocationSpecificLoadScreensOnly'),
    (Index: 8684; Name: 'GetPlayerCamFOV'; ParamType1: ptInteger),
    (Index: 8692; Name: 'AudioMarkerGetController'),
    (Index: 8701; Name: 'AudioMarkerGetCurrent'),
    (Index: 8706; Name: 'GameGetSecondsPassed'),

    // Added by AnhNVSE - up to v1.3.1
    (Index: 9732; Name: 'GetQuestCompletedAlt'; ParamType1: ptQuest),
    (Index: 9753; Name: 'GetArmorARAlt'; ParamType1: ptArmor),

    // Added by TTW nvse plugin
    (Index: 10247; Name: 'TTW_GetEquippedWeaponSkill'),

    // Added by SUP NVSE - up to v8.55
    (Index: 10648; Name: 'IsPlayerOverencumbered'),
    (Index: 10758; Name: 'SUPGetConditionVarFloat'; ParamType1: ptInteger),

    // Added by ShowOff xNVSE Plugin - up to v1.80
    (Index: 11414; Name: 'GetPlayerCanPickpocketEquippedItems'),
    (Index: 11415; Name: 'GetPCHasSleepWaitOverride'),
    (Index: 11419; Name: 'GetNumActorsInRangeFromRef'; ParamType1: ptFloat; ParamType2: ptInteger),
    (Index: 11420; Name: 'GetNumCombatActorsFromActor'; ParamType1: ptFloat; ParamType2: ptInteger),
    (Index: 11421; Name: 'IsWeaponMelee'; ParamType1: ptWeapon),
    (Index: 11422; Name: 'IsEquippedWeaponMelee'),
    (Index: 11423; Name: 'IsWeaponRanged'; ParamType1: ptWeapon),
    (Index: 11424; Name: 'IsEquippedWeaponRanged'),
    (Index: 11425; Name: 'GetChallengeProgress'; ParamType1: ptChallenge),
    (Index: 11426; Name: 'ConditionPrint'),
    (Index: 11428; Name: 'GetNumQueuedCornerMessages'),
    (Index: 11429; Name: 'GetCreatureTurningSpeed'; ParamType1: ptActorBase),
    (Index: 11431; Name: 'GetCreatureFootWeight'; ParamType1: ptActorBase),
    (Index: 11438; Name: 'IsAnimPlayingExCond'; ParamType1: ptInteger; ParamType2: ptInteger),
    (Index: 11439; Name: 'GetNumCompassHostiles'; ParamType1: ptFloat; ParamType2: ptInteger),
    (Index: 11459; Name: 'PlayerHasNightVisionActive'),
    (Index: 11460; Name: 'PlayerIsDrinkingPlacedWater'),
    (Index: 11462; Name: 'IsNight'),
    (Index: 11463; Name: 'IsLimbCrippled'; ParamType1: ptInteger; ParamType2: ptInteger),
    (Index: 11464; Name: 'GetNumCrippledLimbs'; ParamType1: ptInteger),
    (Index: 11465; Name: 'GetCrippledLimbsAsBitMask'; ParamType1: ptInteger),
    (Index: 11466; Name: 'GetNumBrokenEquippedItems'; ParamType1: ptFloat; ParamType2: ptInteger),
    (Index: 11467; Name: 'GetEquippedItemsAsBitMask'),
    (Index: 11468; Name: 'GetEquippedWeaponType'),
    (Index: 11469; Name: 'GetBaseEquippedWeight'; ParamType1: ptFloat; ParamType2: ptInteger),
    (Index: 11470; Name: 'GetCalculatedEquippedWeight'; ParamType1: ptFloat; ParamType2: ptInteger),
    (Index: 11471; Name: 'GetCalculatedMaxCarryWeight'),
    (Index: 11482; Name: 'IsReferenceCloned'),
    (Index: 11484; Name: 'IsTemporaryReference'),
    (Index: 11485; Name: 'GetPCHasScriptedFastTravelOverride'),
    (Index: 11486; Name: 'GetPCCanFastTravel'),
    (Index: 11487; Name: 'GetWeaponHasFlag'; ParamType1: ptInteger; ParamType2: ptWeapon),
    (Index: 11488; Name: 'GetActorHasBaseFlag'; ParamType1: ptInteger; ParamType2: ptActorBase),
    (Index: 11493; Name: 'GetCalculatedSkillPoints'; ParamType1: ptInteger),
    (Index: 11496; Name: 'GetCalculatedPerkPoints'; ParamType1: ptInteger),
    (Index: 11509; Name: 'GetActorValueDamage'; ParamType1: ptActorValue),
    (Index: 11524; Name: 'GetItemCanHaveHealth'),
    (Index: 11557; Name: 'GetCalculatedItemValue'; ParamType1: ptInteger; ParamType2: ptInventoryObject),
    (Index: 11580; Name: 'GetIsPlayerOverencumbered'; ParamType1: ptInteger),
    (Index: 11604; Name: 'GetIsActivationPromptShown'),
    (Index: 11605; Name: 'GetHitLocationLingering'),
    (Index: 11611; Name: 'GetVATSTargetable'),
    (Index: 11615; Name: 'IsPlayerLookingAround'),
    (Index: 11617; Name: 'IsActorInvisibleToPlayer')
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
      else if aType = ctToEditValue then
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

function wbConditionQuestObjectiveToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  EditInfos  : TStringList;
  Objectives : IwbContainerElementRef;
  Objective  : IwbContainerElementRef;
begin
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
      ctCheck: Result := '<Warning: "' + MainRecord.ShortName + '" is not a Quest record>';
      ctToStr: Result := aInt.ToString + ' <Warning: "' + MainRecord.ShortName + '" is not a Quest record>';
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
    if Supports(MainRecord.ElementByName['Objectives'], IwbContainerElementRef, Objectives) then begin
      for var i := 0 to Pred(Objectives.ElementCount) do
        if Supports(Objectives.Elements[i], IwbContainerElementRef, Objective) then begin
          var j := Objective.ElementNativeValues['QOBJ'];
          var s := Trim(Objective.ElementValues['NNAM']);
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
      ctCheck: Result := '<Warning: Quest Objective [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      ctToStr: Result := aInt.ToString + ' <Warning: Quest Objective [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      ctEditInfo: begin
        EditInfos.Sort;
        Result := EditInfos.CommaText;
      end;
    end;
  finally
    FreeAndNil(EditInfos);
  end;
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
      ctCheck: Result := '<Warning: "' + MainRecord.ShortName + '" is not a Quest record>';
      ctToStr: Result := aInt.ToString + ' <Warning: "' + MainRecord.ShortName + '" is not a Quest record>';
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
    ctToSortKey: Exit(IntToHex64(aInt, 8));
    ctToEditValue, ctToSummary: Result := aInt.ToString;
    ctCheck: Result := '<Warning: Could not resolve Parameter 1>';
    ctToStr: Result := aInt.ToString + ' <Warning: Could not resolve Parameter 1>';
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
      ctToStr: Result := aInt.ToString + ' <Warning: "' + MainRecord.ShortName + '" does not contain a SCRI subrecord>';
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
      if Supports(lLocalVars[i], IwbContainerElementRef, lLocalVar) then begin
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

function wbConditionRunOnDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container     : IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  var i := Container.ElementNativeValues['Function'];
  // IsFacingUp, IsLeftUp
  if (i = 106) or (i = 285) then
    Result := 1;
end;

procedure wbConditionAfterLoad(const aElement: IwbElement);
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

function TwbGameDefFNV.wbGenericModel(aRequired: Boolean = False; aDontShow: TwbDontShowCallback = nil): IwbRecordMemberDef;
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

function TwbGameDefFNV.EPFDActorValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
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

function TwbGameDefFNV.EPFDActorValueToInt(const aString: string; const aElement: IwbElement): Int64;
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

function wbAlocTime(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  if aType = ctToSortKey then
    Result := IntToHex64(aInt, 4)
  else if aType in [ctToStr, ctToSummary] then
    Result := TimeToStr( aInt / 256 )
  else
    Result := '';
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
    01: Result := 1; //Script
    18: Result := 2; //Bound Item
    19: Result := 3; //Summon Creature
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
  if not Result then
    Exit;

  rEDID := aContainer.RecordBySignature[EDID];
  if not Assigned(rEDID) then
    Exit;

  s := rEDID.Value;
  if Length(s) > Length(OrderedList) then
    Delete(s, 1, Length(s)-Length(OrderedList));

  if SameText(s, OrderedList) then
    Result := False;

  if not Result then
    Exit;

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

  TPERKEntryPointFunctionTable = (
    epftDefault,
    epftSubtract
  );

  PPERKEntryPoint = ^TPERKEntryPoint;
  TPERKEntryPoint = record
    Name         : string;
    Condition    : TPERKEntryPointConditionType;
    FunctionType : TPERKEntryPointFunctionType;
    FunctionTable: TPERKEntryPointFunctionTable;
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
    //Name         : string;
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
    ({Name: '';} FunctionType: epfUnknown; ParamType: epfpNone),
    ({Name: 'Set Value';} FunctionType: epfFloat; ParamType: epfpFloat),
    ({Name: 'Add Value';} FunctionType: epfFloat; ParamType: epfpFloat),
    ({Name: 'Multiply Value';} FunctionType: epfFloat; ParamType: epfpFloat),
    ({Name: 'Add Range To Value';} FunctionType: epfFloat; ParamType: epfpFloatFloat),
    ({Name: 'Add Actor Value Mult';} FunctionType: epfFloat; ParamType: epfpFloatFloat),
    ({Name: 'Absolute Value';} FunctionType: epfFloat; ParamType: epfpNone),
    ({Name: 'Negative Absolute Value';} FunctionType: epfFloat; ParamType: epfpNone),
    ({Name: 'Add Leveled List';} FunctionType: epfLeveledItem; ParamType: epfpLeveledItem),
    ({Name: 'Add Activate Choice';} FunctionType: epfScript; ParamType: epfpScript)
  );

  wbPERKFunctionNames : array[TPERKEntryPointFunctionTable, 0..9] of string = (
    (
      '',
      'Set Value',
      'Add Value',
      'Multiply Value',
      'Add Range To Value',
      'Add Actor Value Mult',
      'Absolute Value',
      'Negative Absolute Value',
      'Add Leveled List',
      'Add Activate Choice'
    ), (
      '',
      'Subtract Value',
      'Add Value',
      'Multiply Value',
      'Add Range To Value',
      'Add Actor Value Mult',
      'Absolute Value',
      'Negative Absolute Value',
      'Add Leveled List',
      'Add Activate Choice'
    )
  );

  wbPERKEntryPoints : array[0..73] of TPERKEntryPoint = (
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
{36}(Name: 'Modify Enemy Critical Hit Chance'; Condition: epcWeaponTarget),
{37}(Name: 'Reload Speed'; Condition: epcWeapon),
{38}(Name: 'Equip Speed'; Condition: epcWeapon),
{39}(Name: 'Action Point Regen'; Condition: epcWeapon),
{40}(Name: 'Action Point Cost'; Condition: epcWeapon),
{41}(Name: 'Miss Fortune'; Condition: epcDefault),
{42}(Name: 'Modify Run Speed'; Condition: epcDefault),
{43}(Name: 'Modify Attack Speed'; Condition: epcWeapon),
{44}(Name: 'Modify Radiation Consumed'; Condition: epcDefault),
{45}(Name: 'Has Pip Hacker'; Condition: epcDefault),
{46}(Name: 'Has Meltdown'; Condition: epcDefault),
{47}(Name: 'See Enemy Health'; Condition: epcDefault),
{48}(Name: 'Has Jury Rigging'; Condition: epcDefault),
{49}(Name: 'Modify Threat Range'; Condition: epcWeapon),
{50}(Name: 'Modify Thread'; Condition: epcWeapon),
{51}(Name: 'Has Fast Travel Always'; Condition: epcDefault),
{52}(Name: 'Knockdown Chance'; Condition: epcWeapon),
{53}(Name: 'Modify Weapon Strength Req'; Condition: epcWeapon; FunctionTable: epftSubtract),
{54}(Name: 'Modify Aiming Move Speed'; Condition: epcWeapon),
{55}(Name: 'Modify Light Items'; Condition: epcDefault),
{56}(Name: 'Modify Damage Threshold (defender)'; Condition: epcWeaponTarget; FunctionTable: epftSubtract),
{57}(Name: 'Modify Chance for Ammo Item'; Condition: epcWeapon),
{58}(Name: 'Modify Damage Threshold (attacker)'; Condition: epcWeaponTarget; FunctionTable: epftSubtract),
{59}(Name: 'Modify Throwing Velocity'; Condition: epcWeapon),
{60}(Name: 'Chance for Item on Fire'; Condition: epcWeapon),
{61}(Name: 'Has Unarmed Forward Power Attack'; Condition: epcDefault),
{62}(Name: 'Has Unarmed Back Power Attack'; Condition: epcWeaponTarget),
{63}(Name: 'Has Unarmed Crouched Power Attack'; Condition: epcDefault),
{64}(Name: 'Has Unarmed Counter Attack'; Condition: epcWeaponTarget),
{65}(Name: 'Has Unarmed Left Power Attack'; Condition: epcDefault),
{66}(Name: 'Has Unarmed Right Power Attack'; Condition: epcDefault),
{67}(Name: 'VATS HelperChance'; Condition: epcDefault),
{68}(Name: 'Modify Item Damage'; Condition: epcDefault),
{69}(Name: 'Has Improved Detection'; Condition: epcDefault),
{70}(Name: 'Has Improved Spotting'; Condition: epcDefault),
{71}(Name: 'Has Improved Item Detection'; Condition: epcDefault),
{72}(Name: 'Adjust Explosion Radius'; Condition: epcWeapon),
{73}(Name: 'Reserved'; Condition: epcWeapon)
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
            if (wbPERKFunctionNames[FunctionTable, i] <> '') then
              Add(wbPERKFunctionNames[FunctionTable, i]);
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
            Result := wbPERKFunctionNames[FunctionTable, Integer(aInt)];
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
        if SameText(s, wbPERKFunctionNames[FunctionTable,i]) then begin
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
  OldActorValue : Integer;
  NewActorValue : Integer;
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
      33, //Concussion
      35: //Limb Condition
        NewActorValue := -1;
      11: //Invisibility
        NewActorValue := 48; //Invisibility
      12: //Chameleon
        NewActorValue := 49; //Chameleon
      24: //Paralysis
        NewActorValue := 47; //Paralysis
      36: //Turbo
        NewActorValue := 51; //Turbo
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
//  OldContainer  : IwbContainerElementRef;
  NewContainer  : IwbContainerElementRef;
//  NewContainer2 : IwbContainerElementRef;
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
var
  Container: IwbContainerElementRef;
  MainRecord   : IwbMainRecord;
//  AnimationMultiplier : Extended;
//  AnimationAttackMultiplier : Extended;
  OldCntr: IwbContainerElementRef;
  NewCntr: IwbContainerElementRef;
  i: Integer;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if Container.ElementExists['DNAM'] then
      Exit;

    if not Supports(Container.RemoveElement('DATA - Visual Data'), IwbContainerElementRef, OldCntr) then
      Exit;
    if not Supports(Container.Add('DNAM', True), IwbContainerElementRef, NewCntr) then
      Exit;
    for i := 0 to Pred(Min(OldCntr.ElementCount, NewCntr.ElementCount)) do
      if OldCntr.Elements[i].Name = 'Damage (Old Format)' then
        Container.ElementNativeValues['DATA - Damage'] := OldCntr.Elements[i].NativeValue
      else
        NewCntr.Elements[i].Assign(Low(Integer), OldCntr.Elements[i], False);

    NewCntr.ElementNativeValues['Noise Properties - Noise Layer One - Amplitude Scale'] := 1.0;
    NewCntr.ElementNativeValues['Noise Properties - Noise Layer Two - Amplitude Scale'] := 0.5;
    NewCntr.ElementNativeValues['Noise Properties - Noise Layer Three - Amplitude Scale'] := 0.25;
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

    if Container.ElementNativeValues['DNAM\Reload Animation'] = 255 then
      Container.ElementNativeValues['DNAM\Reload Animation'] := 0;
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

function wbCHALValue1Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lType: Cardinal := lContainer.ElementNativeValues['Type'];
  case lType of
    0..3, 8: Result := 1;
    7: Result := 2;
    11: Result := 3;
  end;
end;

function wbCHALValue2Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lType: Cardinal := lContainer.ElementNativeValues['Type'];
  case lType of
    0, 1, 8: Result := 1;
    2: Result := 2;
    3: Result := 3;
    7: Result := 4;
  end;
end;

function wbCHALValue3Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lType: Cardinal := lContainer.ElementNativeValues['Type'];
  case lType of
    0..3, 8, 11: Result := 1;
  end;
end;

function wbCHALSNAMDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lMainRecord: IwbMainRecord;
  if not wbTryGetContainingMainRecord(aElement, lMainRecord) then
    Exit;

  var lType: Cardinal := lMainRecord.ElementNativeValues['DATA\Type'];
  case lType of
    0, 9, 10: Result := 1;
    1, 3: Result := 2;
    4: Result := 3;
    5: Result := 4;
    6: Result := 5;
    8: Result := 6;
    12: Result := 7;
  end;
end;

function wbCHALXNAMDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lMainRecord: IwbMainRecord;
  if not wbTryGetContainingMainRecord(aElement, lMainRecord) then
    Exit;

  var lType: Cardinal := lMainRecord.ElementNativeValues['DATA\Type'];
  case lType of
    0..3, 8: Result := 1;
    4: Result := 2;
  end;
end;

function wbCHALSNAMDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;

  var lMainRecord: IwbMainRecord;
  if not wbTryGetContainingMainRecord(aElement, lMainRecord) then
    Exit;

  if Assigned(lMainRecord.RecordBySignature[SNAM]) then
    Exit;

  Result := wbCHALSNAMDecider(nil, nil, aElement) = 0;
end;

function wbCHALXNAMDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;

  var lMainRecord: IwbMainRecord;
  if not wbTryGetContainingMainRecord(aElement, lMainRecord) then
    Exit;

  if Assigned(lMainRecord.RecordBySignature[XNAM]) then
    Exit;

  Result := wbCHALXNAMDecider(nil, nil, aElement) = 0;
end;

procedure wbCHALTypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  var lContainer: IwbContainerElementRef;
  if not Supports(aElement.Container, IwbContainerElementRef, lContainer) then
    Exit;

  var lMainRecord: IwbMainRecord;
  if not wbTryGetContainingMainRecord(aElement, lMainRecord) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then
  try
    for var lIndex := 4 to 6 do
      if lIndex < lContainer.ElementCount then
        lContainer.Elements[lIndex].SetToDefault;

    lMainRecord.RemoveElement('SNAM');
    lMainRecord.RemoveElement('XNAM');
  finally
    wbEndInternalEdit;
  end;
end;

procedure TwbGameDefFNV.Define;
begin
  gdRecordFlags := wbInteger('Record Flags', itU32, wbFlags(wbFlagsList([])));

  gdMainRecordHeader := wbRecordHeader(RecordFlags);

  gdSizeOfMainRecordStruct := 24;

  IgnoreRecords.Add(XXXX);

  wbSoundLevelEnum := wbEnum([
     'Loud',
     'Normal',
     'Silent'
    ]);

  wbWeaponAnimTypeEnum := wbEnum([
    {00} 'Hand to Hand',
    {01} 'Melee (1 Hand)',
    {02} 'Melee (2 Hand)',
    {03} 'Pistol - Ballistic (1 Hand)',
    {04} 'Pistol - Energy (1 Hand)',
    {05} 'Rifle - Ballistic (2 Hand)',
    {06} 'Rifle - Automatic (2 Hand)',
    {07} 'Rifle - Energy (2 Hand)',
    {08} 'Handle (2 Hand)',
    {09} 'Launcher (2 Hand)',
    {10} 'Grenade Throw (1 Hand)',
    {11} 'Land Mine (1 Hand)',
    {12} 'Mine Drop (1 Hand)',
    {13} 'Thrown (1 Hand)'
  ]);

  wbReloadAnimEnum := wbEnum([
    'ReloadA',
    'ReloadB',
    'ReloadC',
    'ReloadD',
    'ReloadE',
    'ReloadF',
    'ReloadG',
    'ReloadH',
    'ReloadI',
    'ReloadJ',
    'ReloadK',
    'ReloadL',
    'ReloadM',
    'ReloadN',
    'ReloadO',
    'ReloadP',
    'ReloadQ',
    'ReloadR',
    'ReloadS',
    'ReloadW',
    'ReloadX',
    'ReloadY',
    'ReloadZ'
  ]);

  wbEDID := wbString(EDID, 'Editor ID').IncludeFlag(dfKeepInPartialForm) as IwbSubRecordDef; // not cpBenign according to Arthmoor
  wbEDIDReq := wbString(EDID, 'Editor ID', 0, cpNormal, True).IncludeFlag(dfKeepInPartialForm) as IwbSubRecordDef; // not cpBenign according to Arthmoor
  wbEDIDReqKC := wbStringKC(EDID, 'Editor ID', 0, cpNormal, True).IncludeFlag(dfKeepInPartialForm) as IwbSubRecordDef; // not cpBenign according to Arthmoor
  wbFULL := wbStringKC(FULL, 'Name', 0, cpTranslate);
  wbFULLActor := wbStringKC(FULL, 'Name', 0, cpTranslate).SetDontShow(wbActorTemplateUseBaseData);
  wbFULLReq := wbStringKC(FULL, 'Name', 0, cpTranslate, True);
  wbDESC := wbStringKC(DESC, 'Description', 0, cpTranslate);
  wbDESCReq := wbStringKC(DESC, 'Description', 0, cpTranslate, True);
  wbXSCL := wbFloat(XSCL, 'Scale');
  wbREPL := wbFormIDCkNoReach(REPL, 'Repair List', [FLST]);
  wbBIPL := wbFormIDCk(BIPL, 'Biped Model List', [FLST]);
  wbCOED := wbStructExSK(COED, [2], [0, 1], 'Extra Data', [
    {00} wbFormIDCkNoReach('Owner', [NPC_, FACT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
    {04} wbUnion('Global Variable / Required Rank', wbCOEDOwnerDecider, [
           wbUnused(4).SetToStr(wbNothingWithout([])),
           wbFormIDCk('Global Variable', [GLOB, NULL]).IncludeFlag(dfSummaryExcludeNULL),
           wbInteger('Required Rank', itS32)
         ]).IncludeFlag(dfSummaryExcludeEmpty),
    {08} wbFloat('Item Condition')
  ]).SetSummaryKeyOnValue([0, 1, 2])
    .IncludeFlagOnValue(dfSummaryMembersAsList)
    .IncludeFlagOnValue(dfSummaryNoSortKey)
    .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);

  wbYNAM := wbFormIDCk(YNAM, 'Sound - Pick Up', [SOUN]);
  wbZNAM := wbFormIDCk(ZNAM, 'Sound - Drop', [SOUN]);

  wbMODS := wbArrayS(MODS, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO2S := wbArrayS(MO2S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO3S := wbArrayS(MO3S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO4S := wbArrayS(MO4S, 'Alternate Textures', wbAlternateTexture, -1);

  wbMODD :=
    wbInteger(MODD, 'FaceGen Model Flags', itU8, wbFlags([
      'Head',
      'Torso',
      'Right Hand',
      'Left Hand'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);
  wbMOSD :=
    wbInteger(MOSD, 'FaceGen Model Flags', itU8, wbFlags([
      'Head',
      'Torso',
      'Right Hand',
      'Left Hand'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbDEST := wbRStruct('Destructible', [
    wbStruct(DEST, 'Header', [
      wbInteger('Health', itS32),
      wbInteger('Count', itU8),
      wbInteger('Flags', itU8, wbFlags([
        'VATS Targetable'
      ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2)
    ]).SetSummaryKeyOnValue([0, 2])
      .SetSummaryPrefixSuffixOnValue(0,'Health ','')
      .SetSummaryPrefixSuffixOnValue(2,'{','}')
      .IncludeFlag(dfCollapsed, clpDestruction in DefineOptions.Collapse),
    wbRArray('Stages',
      wbRStruct('Stage', [
        wbStruct(DSTD, 'Destruction Stage Data', [
          wbInteger('Health %', itU8),
          wbInteger('Index', itU8),
          wbInteger('Damage Stage', itU8),
          wbInteger('Flags', itU8, wbFlags([
            'Cap Damage',
            'Disable',
            'Destroy'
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
        ])
        .SetSummaryKey([0])
        .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
        wbEmpty(DSTF, 'End Marker', cpNormal, True)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersNoName)
    )
  ]).SetSummaryKey([0, 1])
    .SetSummaryDelimiter(': ')
    .IncludeFlag(dfSummaryMembersNoName);

  wbDESTActor := wbRStruct('Destructible', [
    wbStruct(DEST, 'Header', [
      wbInteger('Health', itS32),
      wbInteger('Count', itU8),
      wbInteger('Flags', itU8, wbFlags([
        'VATS Targetable'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2)
    ]).SetSummaryKeyOnValue([0, 2])
      .SetSummaryPrefixSuffixOnValue(0,'Health ','')
      .SetSummaryPrefixSuffixOnValue(2,'{','}')
      .IncludeFlag(dfCollapsed, clpDestruction in DefineOptions.Collapse),
    wbRArray('Stages',
      wbRStruct('Stage', [
        wbStruct(DSTD, 'Destruction Stage Data', [
          wbInteger('Health %', itU8),
          wbInteger('Index', itU8),
          wbInteger('Damage Stage', itU8),
          wbInteger('Flags', itU8, wbFlags([
            'Cap Damage',
            'Disable',
            'Destroy'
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
        ])
        .SetSummaryKey([0])
        .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
        wbEmpty(DSTF, 'End Marker', cpNormal, True)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersNoName)
    )
  ]).SetSummaryKey([0, 1])
    .SetSummaryDelimiter(': ')
    .IncludeFlag(dfSummaryMembersNoName)
    .SetDontShow(wbActorTemplateUseModelAnimation);

  wbSCRI := wbFormIDCk(SCRI, 'Script', [SCPT]);
  wbSCRIActor := wbFormIDCk(SCRI, 'Script', [SCPT]).SetDontShow(wbActorTemplateUseScript);
  wbENAM := wbFormIDCk(ENAM, 'Object Effect', [ENCH]);

  wbXESP := wbStruct(XESP, 'Enable Parent', [
    wbFormIDCk('Reference', [PLYR, REFR, ACRE, ACHR, PGRE, PMIS, PBEA]),
    wbInteger('Flags', itU8, wbFlags([
      'Set Enable State to Opposite of Parent',
      'Pop In'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbUnused(3)
  ]).SetSummaryKeyOnValue([0, 1])
    .SetSummaryPrefixSuffixOnValue(1, '{', '}')
    .SetSummaryDelimiterOnValue(' ')
    .IncludeFlagOnValue(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpEnableParent in DefineOptions.Collapse);

  wbSCHRReq := wbStruct(SCHR, 'Basic Script Data', [
    wbUnused(4),
    wbInteger('RefCount', itU32),
    wbInteger('CompiledSize', itU32),
    wbInteger('VariableCount', itU32),
    wbInteger('Type', itU16, wbEnum([
      'Object',
      'Quest'
    ], [
      $100, 'Effect'
    ])),
    wbInteger('Flags', itU16, wbFlags([
      'Enabled'
    ])).SetDefaultNativeValue(1)
      .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ], cpNormal, True).SetSummaryKeyOnValue([4, 2, 1, 3, 5])
    .SetSummaryPrefixSuffixOnValue(2, '{CompiledSize = ', ',')
    .SetSummaryPrefixSuffixOnValue(1, 'RefCount = ', ',')
    .SetSummaryPrefixSuffixOnValue(3, 'VariableCount = ', '}')
    .SetSummaryPrefixSuffixOnValue(5, '{', '}')
    .SetSummaryDelimiterOnValue(' ')
    .IncludeFlagOnValue(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpScriptData in DefineOptions.Collapse);

  wbSCROs :=
    wbRArray('References',
      wbRUnion('', [
        wbFormID(SCRO, 'Global Reference'),
//        wbFormIDCk(SCRO, 'Global Reference',
//          [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, IMAD,
//           BOOK, KEYM, ALCH, LIGH, QUST, PLYR, PACK, LVLI, ECZN, EXPL, FLST, IDLM, PMIS,
//           FACT, ACHR, REFR, ACRE, GLOB, DIAL, CELL, SOUN, MGEF, WTHR, CLAS, EFSH, RACE,
//           LVLC, CSTY, WRLD, SCPT, IMGS, MESG, MSTT, MUSC, NOTE, PERK, PGRE, PROJ, LVLN,
//           WATR, ENCH, TREE, REPU, REGN, CSNO, CHAL, IMOD, RCCT, CMNY, CDCK, CHIP, CCRD,
//           TERM, HAIR, EYES, ADDN, RCPE, NULL]),
        wbInteger(SCRV, 'Local Variable', itU32)
      ])
    ).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove);

  wbSLSD := wbStructSK(SLSD, [0], 'Local Variable Data', [
    wbInteger('Index', itU32),
    wbUnused(12),
    wbInteger('Type', itU8, wbEnum(['FloatOrRef', 'Integer', 'String (xNVSE)', 'Array (xNVSE)', 'Ref (xNVSE)', 'Invalid (xNVSE)']), cpCritical).IncludeFlag(dfSummaryNoName),
    wbUnused(7)
  ]).SetSummaryKeyOnValue([0, 2])
    .IncludeFlagOnValue(dfSummaryMembersAsList)
    .IncludeFlagOnValue(dfSummaryNoSortKey)
    .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);

  wbEmbeddedScript := wbRStruct('Embedded Script', [
    wbSCHRReq,
    wbByteArray(SCDA, 'Compiled Embedded Script', 0, cpNormal{, True}),
    wbStringScript(SCTX, 'Embedded Script Source', 0, cpNormal{, True}).IncludeFlagOnValue(dfNoZeroTerminator),
    wbRArrayS('Local Variables', wbRStructSK([0], 'Local Variable', [
      wbSLSD,
      wbString(SCVR, 'Name', 0, cpCritical, True)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '(', ')')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbSCROs
  ]).SetAfterLoad(wbEmbeddedScriptAfterLoad)
    .SetToStr(wbScriptToStr);

  wbEmbeddedScriptPerk := wbRStruct('Embedded Script', [
    wbSCHRReq,
    wbByteArray(SCDA, 'Compiled Embedded Script', 0, cpNormal, True),
    wbStringScript(SCTX, 'Embedded Script Source', 0, cpNormal, True).IncludeFlagOnValue(dfNoZeroTerminator),
    wbRArrayS('Local Variables', wbRStructSK([0], 'Local Variable', [
      wbSLSD,
      wbString(SCVR, 'Name', 0, cpCritical, True)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '(', ')')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbSCROs
  ]).SetAfterLoad(wbEmbeddedScriptAfterLoad)
    .SetDontShow(wbEPF2DontShow)
    .SetToStr(wbScriptToStr);

  wbEmbeddedScriptReq := wbRStruct('Embedded Script', [
    wbSCHRReq,
    wbByteArray(SCDA, 'Compiled Embedded Script', 0, cpNormal{, True}),
    wbStringScript(SCTX, 'Embedded Script Source', 0, cpNormal{, True}).IncludeFlagOnValue(dfNoZeroTerminator),
    wbRArrayS('Local Variables', wbRStructSK([0], 'Local Variable', [
      wbSLSD,
      wbString(SCVR, 'Name', 0, cpCritical, True)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '(', ')')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbSCROs
  ]).SetAfterLoad(wbEmbeddedScriptAfterLoad)
    .SetRequired
    .SetToStr(wbScriptToStr)
    .IncludeFlag(dfSummaryExcludeEmpty);


  wbXLCM := wbInteger(XLCM, 'Level Modifier', itS32);

  RegisterRefRecordDef(ACHR, 'Placed NPC',
    wbFlags(wbFlagsList([
      10, 'Persistent',
      11, 'Initially Disabled',
      25, 'No AI Acquire'
    ])), [
    wbEDID,
    wbFormIDCk(NAME, 'Base', [NPC_], False, cpNormal, True),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    {--- Ragdoll ---}
    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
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

    wbStringKC(XATO, 'Activation Prompt'),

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
    wbFormIDCk(NAME, 'Base', [CREA], False, cpNormal, True),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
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

    wbStringKC(XATO, 'Activation Prompt'),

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
    wbFormIDCk(INAM, 'Radio Template', [SOUN]),
    wbFormIDCk(RNAM, 'Radio Station', [TACT]),
    wbFormIDCk(WNAM, 'Water Type', [WATR]),
    wbStringKC(XATO, 'Activation Prompt')
  ]);

  wbICON := wbRStruct('Icon', [
    wbString(ICON, 'Large Icon FileName').SetRequired,
    wbString(MICO, 'Small Icon FileName')
  ]).SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, 'small: ', '')
    .SetSummaryDelimiter(' ')
    .SetUnordered
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpIcon in DefineOptions.Collapse);

  wbICONReq := wbRStruct('Icon', [
    wbString(ICON, 'Large Icon FileName').SetRequired,
    wbString(MICO, 'Small Icon FileName')
  ]).SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, 'small: ', '')
    .SetSummaryDelimiter(' ')
    .SetUnordered
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpIcon in DefineOptions.Collapse);

  wbVatsValueFunctionEnum :=
    wbEnum([
      'Weapon Is',
      'Weapon In List',
      'Target Is',
      'Target In List',
      'Target Distance',
      'Target Part',
      'VATS Action',
      'Is Success',
      'Is Critical',
      'Critical Effect Is',
      'Critical Effect In List',
      'Is Fatal',
      'Explode Part',
      'Dismember Part',
      'Cripple Part',
      'Weapon Type Is',
      'Is Stranger',
      'Is Paralyzing Palm'
    ]);

  gdActorValueEnum :=
    wbEnum([
        {00} 'Aggression',
        {01} 'Confidence',
        {02} 'Energy',
        {03} 'Responsibility',
        {04} 'Mood',
        {05} 'Strength',
        {06} 'Perception',
        {07} 'Endurance',
        {08} 'Charisma',
        {09} 'Intelligence',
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
        {41} 'Guns',
        {42} 'Sneak',
        {43} 'Speech',
        {44} 'Survival',
        {45} 'Unarmed',
        {46} 'Inventory Weight',
        {47} 'Paralysis',
        {48} 'Invisibility',
        {49} 'Chameleon',
        {50} 'Night Eye',
        {51} 'Turbo',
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
        {79} 'Variable08',
        {70} 'Variable09',
        {71} 'Variable10',
        {72} 'Ignore Crippled Limbs',
        {73} 'Dehydration',
        {74} 'Hunger',
        {75} 'Sleep Deprivation',
        {76} 'Damage Threshold'
      ], [
        -1, 'None'
      ]);

  wbModEffectEnum :=
    wbEnum([
      {00} 'None',
      {01} 'Increase Weapon Damage',
      {02} 'Increase Clip Capacity',
      {03} 'Decrease Spread',
      {04} 'Decrease Weight',
      {05} 'Regenerate Ammo (shots)',
      {06} 'Regenerate Ammo (seconds)',
      {07} 'Decrease Equip Time',
      {08} 'Increase Rate of Fire',
      {09} 'Increase Projectile Speed',
      {10} 'Increase Max. Condition',
      {11} 'Silence',
      {12} 'Split Beam',
      {13} 'VATS Bonus',
      {14} 'Increase Zoom',
      {15} 'Unknown 15',
      {16} 'Suppressor'
    ]);

  wbSkillEnum :=
    wbEnum([
      'Barter',
      'Big Guns',
      'Energy Weapons',
      'Explosives',
      'Lockpick',
      'Medicine',
      'Melee Weapons',
      'Repair',
      'Science',
      'Guns',
      'Sneak',
      'Speech',
      'Survival',
      'Unarmed'
    ], [
      -1, 'None'
    ]);

  wbActorValue := wbInteger('Actor Value', itS32, ActorValueEnum);
  wbETYP := wbInteger(ETYP, 'Equipment Type', itS32, wbEquipTypeEnum);
  wbETYPReq := wbInteger(ETYP, 'Equipment Type', itS32, wbEquipTypeEnum, cpNormal, True);

  wbFormTypeEnum :=
    wbEnum([], [
      $04, 'Texture Set',
      $05, 'Menu Icon',
      $06, 'Global',
      $07, 'Class',
      $08, 'Faction',
      $09, 'Head Part',
      $0A, 'Hair',
      $0B, 'Eyes',
      $0C, 'Race',
      $0D, 'Sound',
      $0E, 'Acoustic Space',
      $0F, 'Skill',
      $10, 'Base Effect',
      $11, 'Script',
      $12, 'Landscape Texture',
      $13, 'Object Effect',
      $14, 'Actor Effect',
      $15, 'Activator',
      $16, 'Talking Activator',
      $17, 'Terminal',
      $18, 'Armor',
      $19, 'Book',
      $1A, 'Clothing',
      $1B, 'Container',
      $1C, 'Door',
      $1D, 'Ingredient',
      $1E, 'Light',
      $1F, 'Misc',
      $20, 'Static',
      $21, 'Static Collection',
      $22, 'Movable Static',
      $23, 'Placeable Water',
      $24, 'Grass',
      $25, 'Tree',
      $26, 'Flora',
      $27, 'Furniture',
      $28, 'Weapon',
      $29, 'Ammo',
      $2A, 'NPC',
      $2B, 'Creature',
      $2C, 'Leveled Creature',
      $2D, 'Leveled NPC',
      $2E, 'Key',
      $2F, 'Ingestible',
      $30, 'Idle Marker',
      $31, 'Note',
      $32, 'Constructible Object',
      $33, 'Projectile',
      $34, 'Leveled Item',
      $35, 'Weather',
      $36, 'Climate',
      $37, 'Region',
      $39, 'Cell',
      $3A, 'Placed Object',
      $3B, 'Placed Character',
      $3C, 'Placed Creature',
      $3E, 'Placed Grenade',
      $41, 'Worldspace',
      $42, 'Landscape',
      $43, 'Navmesh',
      $45, 'Dialog Topic',
      $46, 'Dialog Response',
      $47, 'Quest',
      $48, 'Idle Animation',
      $49, 'Package',
      $4A, 'Combat Style',
      $4B, 'Load Screen',
      $4C, 'Leveled Spell',
      $4D, 'Animated Object',
      $4E, 'Water',
      $4F, 'Effect Shader',
      $51, 'Explosion',
      $52, 'Debris',
      $53, 'Image Space',
      $54, 'Image Space Modifier',
      $55, 'FormID List',
      $56, 'Perk',
      $57, 'Body Part Data',
      $58, 'Addon Node',
      $59, 'Actor Value Info',
      $5A, 'Radiation Stage',
      $5B, 'Camera Shot',
      $5C, 'Camera Path',
      $5D, 'Voice Type',
      $5E, 'Impact Data',
      $5F, 'Impact DataSet',
      $60, 'Armor Addon',
      $61, 'Encounter Zone',
      $62, 'Message',
      $63, 'Ragdoll',
      $64, 'Default Object Manager',
      $65, 'Lighting Template',
      $66, 'Music Type',
      $67, 'Item Mod',
      $68, 'Reputation',
      $69, '?PCBE', //no such records in FalloutNV.esm
      $6A, 'Recipe',
      $6B, 'Recipe Category',
      $6C, 'Casino Chip',
      $6D, 'Casino',
      $6E, 'Load Screen Type',
      $6F, 'Media Set',
      $70, 'Media Location Controller',
      $71, 'Challenge',
      $72, 'Ammo Effect',
      $73, 'Caravan Card',
      $74, 'Caravan Money',
      $75, 'Caravan Deck',
      $76, 'Dehydration Stages',
      $77, 'Hunger Stages',
      $78, 'Sleep Deprivation Stages'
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
    {16} 'Health From Stimpaks',
    {17} 'Weapons Created',
    {18} 'Health From Food',
    {19} 'Water Consumed',
    {20} 'Sandman Kills',
    {21} 'Paralyzing Punches',
    {22} 'Robots Disabled',
    {23} 'Times Slept',
    {24} 'Corpses Eaten',
    {25} 'Mysterious Stranger Visits',
    {26} 'Doctor Bags Used',
    {27} 'Challenges Completed',
    {28} 'Miss Fortunate Occurrences',
    {29} 'Disintegrations',
    {30} 'Have Limbs Crippled',
    {31} 'Speech Failures',
    {32} 'Items Crafted',
    {33} 'Weapon Modifications',
    {34} 'Items Repaired',
    {35} 'Total Things Killed',
    {36} 'Dismembered Limbs',
    {37} 'Caravan Games Won',
    {38} 'Caravan Games Lost',
    {39} 'Barter Amount Traded',
    {40} 'Roulette Games Played',
    {41} 'Blackjack Games Played',
    {42} 'Slots Games Played'
    ]);

  wbPlayerActionEnum :=
    wbEnum([
      '',
      'Swinging Melee Weapon',
      'Throwing Grenade',
      'Fire Weapon',
      'Lay Mine',
      'Z Key Object',
      'Jumping',
      'Knocking over Objects',
      'Stand on Table/Chair',
      'Iron Sites',
      'Destroying Object'
    ]);

  wbEFID := wbFormIDCk(EFID, 'Base Effect', [MGEF]);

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

  wbConditionVATSValueEnum :=
    wbEnum([
      'Unarmed Attack',
      'One Hand Melee Attack',
      'Two Hand Melee Attack',
      'Fire Pistol',
      'Fire Rifle',
      'Fire Handle Weapon',
      'Fire Launcher',
      'Throw Grenade',
      'Place Mine',
      'Reload',
      'Crouch',
      'Stand',
      'Switch Weapon',
      'Toggle Weapon Drawn',
      'Heal',
      'Player Death',
      'Special Weapon Attack',
      'Special Unarmed Attack',
      'Kill Camera Shot',
      'Throw Weapon'
    ]);

  wbConditionVATSValueParameters := [
    wbFormIDCkNoReach('Weapon', [WEAP]),
    wbFormIDCkNoReach('Weapon List', [FLST], [WEAP]),
    wbFormIDCkNoReach('Target', [NPC_, CREA]),
    wbFormIDCkNoReach('Target List', [FLST], [NPC_, CREA]),
    wbUnused(4),
    wbInteger('Target Part', itS32, ActorValueEnum),
    wbInteger('VATS Action', itU32, wbConditionVATSValueEnum),
    wbUnused(4).IncludeFlag(dfZeroSortKey),
    wbUnused(4).IncludeFlag(dfZeroSortKey),
    wbFormIDCkNoReach('Critical Effect', [SPEL]),
    wbFormIDCkNoReach('Critical Effect List', [FLST], [SPEL]),
    wbUnused(4).IncludeFlag(dfZeroSortKey),
    wbUnused(4).IncludeFlag(dfZeroSortKey),
    wbUnused(4).IncludeFlag(dfZeroSortKey),
    wbUnused(4).IncludeFlag(dfZeroSortKey),
    wbInteger('Weapon Type', itU32, wbWeaponAnimTypeEnum),
    wbUnused(4).IncludeFlag(dfZeroSortKey),
    wbUnused(4).IncludeFlag(dfZeroSortKey)
  ];

  wbConditionBaseObjects := [
    ACTI, ALCH, AMMO, ARMA, ARMO, ASPC, BOOK, CCRD, CHIP, CMNY,
    CONT, CREA, DOOR, FURN, GRAS, IDLM, IMOD, KEYM, LIGH, LVLC,
    LVLN, MISC, MSTT, NOTE, NPC_, PROJ, PWAT, SCOL, SOUN, STAT,
    TACT, TERM, TREE, WEAP
  ];

  wbConditionParameters := [
    //Misc
    {0} wbByteArray('Unknown', 4),
    {1} wbByteArray('None', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {2} wbFloat('Float'),
    {3} wbInteger('Integer', itS32),
    {4} wbInteger('Quest Objective', itS32, wbConditionQuestObjectiveToStr, wbQuestStageToInt),
    {5} wbInteger('Quest Stage', itS32, wbConditionQuestStageToStr, wbQuestStageToInt),
    {6} wbInteger('Variable Name', itS32, wbConditionVariableNameToStr, wbConditionVariableNameToInt),
    {7} wbUnion('VATS Value Param', wbConditionVATSValueParam, wbConditionVATSValueParameters),

    //Enums
    {8}  wbInteger('Actor Value', itS32, ActorValueEnum),
    {9} wbInteger('Alignment', itU32, wbAlignmentEnum),
    {10} wbInteger('Axis', itU32, wbAxisEnum),
    {11} wbInteger('Body Location', itS32, wbBodyLocationEnum),
    {12} wbInteger('Creature Type', itU32, wbCreatureTypeEnum),
    {13} wbInteger('Crime Type', itU32, wbCrimeTypeEnum),
    {14} wbInteger('Critical Stage', itU32, wbCriticalStageEnum),
    {15} wbInteger('Equip Type', itU32, wbEquipTypeEnum),
    {16} wbInteger('Form Type', itU32, wbFormTypeEnum),
    {17} wbInteger('Menu Mode', itU32, wbMenuModeEnum),
    {18} wbInteger('Misc Stat', itU32, wbMiscStatEnum),
    {19} wbInteger('Player Action', itU32, wbPlayerActionEnum),
    {20} wbInteger('Sex', itU32, wbSexEnum),
    {21} wbInteger('VATS Value Function', itU32, wbVATSValueFunctionEnum),

    //FormIDs
    {22} wbFormID('Form'),
    {23} wbFormIDCkNoReach('Actor', [ACHR, ACRE, PLYR, TRGT], True),
    {24} wbFormIDCkNoReach('Actor Base', [CREA, NPC_]),
    {25} wbFormIDCkNoReach('Armor', [ARMO]),
    {26} wbFormIDCkNoReach('Base Effect', [MGEF]),
    {27} wbFormIDCkNoReach('Base Object', wbConditionBaseObjects + [FLST], wbConditionBaseObjects),
    {28} wbFormIDCkNoReach('Casino', [CSNO]),
    {29} wbFormIDCkNoReach('Cell', [CELL]),
    {30} wbFormIDCkNoReach('Challenge', [CHAL]),
    {31} wbFormIDCkNoReach('Class', [CLAS]),
    {32} wbFormIDCkNoReach('Effect Item', [ALCH, ENCH, INGR, SPEL]),
    {33} wbFormIDCkNoReach('Encounter Zone', [ECZN]),
    {34} wbFormIDCkNoReach('Faction', [FACT]),
    {35} wbFormIDCkNoReach('Form List', [FLST]),
    {36} wbFormIDCkNoReach('Furniture', [FURN, FLST]),
    {37} wbFormIDCkNoReach('Global', [GLOB]),
    {38} wbFormIDCkNoReach('Idle', [IDLE]),
    {39} wbFormIDCkNoReach('Inventory Object', [ALCH, AMMO, ARMO, BOOK, CCRD, CHIP, CMNY, FLST, IMOD, KEYM, MISC, NOTE, WEAP]),
    {40} wbFormIDCkNoReach('Note', [NOTE]),
    {41} wbFormIDCkNoReach('Owner', [FACT,NPC_,NULL]).SetToStr(wbConditionOwnerToStr),
    {42} wbFormIDCkNoReach('Package', [PACK]),
    {43} wbFormIDCkNoReach('Perk', [PERK]),
    {44} wbFormIDCkNoReach('Quest', [QUST]),
    {45} wbFormIDCkNoReach('Race', [RACE]),
    {46} wbFormIDCkNoReach('Reference', [ACHR, ACRE, PBEA, PGRE, PLYR, PMIS, REFR, TRGT], True),
    {47} wbFormIDCkNoReach('Region', [REGN]),
    {48} wbFormIDCkNoReach('Reputation', [REPU]),
    {49} wbFormIDCkNoReach('Voice Type', [VTYP]),
    {50} wbFormIDCkNoReach('Weapon', [WEAP]),
    {51} wbFormIDCkNoReach('Weather', [WTHR]),
    {52} wbFormIDCkNoReach('Worldspace', [WRLD])
  ];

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
      {7} wbUnion('Run On', wbConditionRunOnDecider, [
          {0} wbInteger('Run On', itU32,
                wbEnum([
                {0} 'Subject',
                {1} 'Target',
                {2} 'Reference',
                {3} 'Combat Target',
                {4} 'Linked Reference'
                ])).SetAfterSet(wbConditionRunOnAfterSet),
          {1} wbInteger('Run On', itU32,
                wbEnum([], [
                0, 'Idle',
                1, 'Movement',
                2, 'Left Arm',
                3, 'Left Hand',
                4, 'Weapon',
                5, 'Weapon Up',
                6, 'Weapon Down',
                7, 'Special Idle',
                20, 'Whole Body',
                21, 'Upper Body'
                ]))
          ]),
      {8} wbUnion('Reference', wbConditionReferenceDecider, [
          {0} wbInteger('Unused', itU32, nil, cpIgnore),
          {1} wbFormIDCkNoReach('Reference', [PLYR, ACHR, ACRE, REFR, PMIS, PBEA, PGRE, NULL], True)    // Can end up NULL if the original function requiring a reference is replaced by another who has no Run on prerequisite
          ])
      ]).SetOptionalFrom(7)
        .SetAfterLoad(wbConditionAfterLoad)
        .SetToStr(wbConditionToStr)
        .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse));

  wbEffect :=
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
    wbRArray('Effects', wbEffect, cpNormal, True);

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
    wbFloat(DATA, 'Weight', cpNormal, True),
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Value', itS32),
      wbInteger('Flags?', itU8, wbFlags([
        'No Auto-Calc (Unused)',
        'Food Item',
        'Medicine'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbFormIDCk('Withdrawal Effect', [SPEL, NULL]),
      wbFloat('Addiction Chance'),
      wbFormIDCk('Sound - Consume', [SOUN, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 4, 3, 5, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbEffectsReq
  ]);

  RegisterRecordDef(AMMO, 'Ammunition', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULLReq,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, 'Data', [
      wbFloat('Speed'),
      wbInteger('Flags', itU8, wbFlags([
        'Ignores Normal Weapon Resistance',
        'Non-Playable'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbInteger('Value', itS32),
      wbInteger('Clip Rounds', itU8)
    ], cpNormal, True).SetSummaryKeyOnValue([3, 4, 0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(DAT2, 'Data 2', [
      wbInteger('Proj. per Shot', itU32),
      wbFormIDCk('Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFloat('Weight'),
      wbFormIDCk('Consumed Ammo', [AMMO, MISC, NULL]),
      wbFloat('Consumed Percentage')
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([2, 0, 4, 3, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStringKC(ONAM, 'Short Name', 0, cpTranslate),
    wbStringKC(QNAM, 'Abbrev.', 0, cpTranslate),
    wbRArray('Ammo Effects',
      wbFormIDCk(RCIL, 'Effect', [AMEF])
    )
  ]);

  RegisterRecordDef(ANIO, 'Animated Object', [
    wbEDIDReq,
    wbGenericModel(True),
    wbFormIDCk(DATA, 'Animation', [IDLE], False, cpNormal, True)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  wbBMDT := wbStruct(BMDT, 'Biped Data', [
      wbInteger('Biped Flags', itU32, wbFlags([
        {0x00000001} 'Head',
        {0x00000002} 'Hair',
        {0x00000004} 'Upper Body',
        {0x00000008} 'Left Hand',
        {0x00000010} 'Right Hand',
        {0x00000020} 'Weapon',
        {0x00000040} 'PipBoy',
        {0x00000080} 'Backpack',
        {0x00000100} 'Necklace',
        {0x00000200} 'Headband',
        {0x00000400} 'Hat',
        {0x00000800} 'Eye Glasses',
        {0x00001000} 'Nose Ring',
        {0x00002000} 'Earrings',
        {0x00004000} 'Mask',
        {0x00008000} 'Choker',
        {0x00010000} 'Mouth Object',
        {0x00020000} 'Body AddOn 1',
        {0x00040000} 'Body AddOn 2',
        {0x00080000} 'Body AddOn 3'
      ])).IncludeFlag(dfSummaryNoName).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('General Flags', itU8, wbFlags([
        {0x0001} '1',
        {0x0002} '2',
        {0x0004} 'Has Backpack',
        {0x0008} 'Medium',
        {0x0010} '5',
        {0x0020} 'Power Armor',
        {0x0040} 'Non-Playable',
        {0x0080} 'Heavy'
      ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse);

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
      wbInteger('Health', itS32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 2, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(DNAM, '', [
      wbInteger('DR', itS16, wbDiv(100)),
      wbUnused(2),
      wbFloat('DT'),
      wbInteger('Flags', itU16, wbFlags([
        'Modulates Voice'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2)
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([0, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(BNAM, 'Overrides Animation Sounds', itU32, wbBoolEnum),
    wbRArray('Animation Sounds',
      wbStruct(SNAM, 'Animation Sound', [
        wbFormIDCk('Sound', [SOUN]).IncludeFlag(dfSummaryNoName),
        wbInteger('Chance', itU8),
        wbUnused(3),
        wbInteger('Type', itU32, wbEnum([], [
          19, 'Run',
          21, 'Run (Armor)',
          18, 'Sneak',
          20, 'Sneak (Armor)',
          17, 'Walk',
          22, 'Walk (Armor)'
        ])).IncludeFlag(dfSummaryNoName)
      ]).SetSummaryKeyOnValue([3, 0, 1])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    ),
    wbFormIDCk(TNAM, 'Animation Sounds Template', [ARMO])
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
    ], cpNormal, True).SetSummaryKeyOnValue([1, 0, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(DNAM, '', [
      wbInteger('DR', itS16, wbDiv(100)),
      wbInteger('Flags', itU16, wbFlags([ // Only a byte or 2 distincts byte
        'Modulates Voice'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('DT'),
      wbUnused(4)
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([0, 2, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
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
      wbInteger('Flags', itU8, wbFlags([
        'Scroll',
        'Can''t be Taken'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Skill', itS8, wbSkillEnum),
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([1, 2, 3, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]);

  wbSPLO := wbFormIDCk(SPLO, 'Actor Effect', [SPEL]);
  wbSPLOs := wbRArrayS('Actor Effects', wbSPLO).SetDontShow(wbActorTemplateUseActorEffectList);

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
      {5} 'Public place',
      {6} 'Hand changed',
      {7} 'Behave like exterior'
      ])
    ).SetRequired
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
      wbInteger(LNAM, 'Inherit', itU32, wbFlags([
        {0x00000001}'Ambient Color',
        {0x00000002}'Directional Color',
        {0x00000004}'Fog Color',
        {0x00000008}'Fog Near',
        {0x00000010}'Fog Far',
        {0x00000020}'Directional Rotation',
        {0x00000040}'Directional Fade',
        {0x00000080}'Clip Distance',
        {0x00000100}'Fog Power'
      ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ], [], cpNormal, True ).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(1, 'Inherit {', '}')
      .IncludeFlag(dfSummaryMembersAsList),
    wbFloat(XCLW, 'Water Height'),
    wbString(XNAM, 'Water Noise Texture'),
    wbArrayS(XCLR, 'Regions',
      wbFormIDCk('Region', [REGN], False, IsHNVSE(cpBenign, cpNormal))
        .SetFormIDFilter(wbCELLRegionFilter)
        .SetToStr(wbCELLRegionToStr)
    ).SetDontShow(wbCellInteriorDontSHow),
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
      wbInteger('Flags', itU32, wbFlags(['Playable', 'Guard'], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Buys/Sells and Services', itU32, wbServiceFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Teaches', itS8, wbSkillEnum),
      wbInteger('Maximum training level', itU8).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbTrainingLevelToStr),
      wbUnused(2)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 4, 1, 2])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .SetSummaryPrefixSuffixOnValue(2, 'Services {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse),
    wbArray(ATTR, 'Attributes', wbInteger('Attribute', itU8), [
      'Strength',
      'Perception',
      'Endurance',
      'Charisma',
      'Intelligence',
      'Agility',
      'Luck'
    ], cpNormal, True)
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

  wbCNTO :=
    wbRStructExSK([0], [1], 'Item', [
      wbStructExSK(CNTO, [0], [1], 'Item', [
        wbFormIDCk('Item', [ARMO, AMMO, MISC, WEAP, BOOK, LVLI, KEYM, ALCH, NOTE, IMOD, CMNY, CCRD, LIGH, CHIP{, MSTT{?}{, STAT{?}]),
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
    ]).IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse);

  wbCNTOs := wbRArrayS('Items', wbCNTO);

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
      wbInteger('Flags', itU8, wbFlags(['', 'Respawns'])),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbFormIDCk(SNAM, 'Sound - Open', [SOUN]),
    wbFormIDCk(QNAM, 'Sound - Close', [SOUN]),
    wbFormIDCk(RNAM, 'Sound - Random/Looping', [SOUN])
  ]).SetUnordered;

  wbCSDT := wbRStructSK([0], 'Sound Type', [
    wbInteger(CSDT, 'Type', itU32,wbEnum([
      {00} 'Left Foot',
      {01} 'Right Foot',
      {02} 'Left Back Foot',
      {03} 'Right Back Foot',
      {04} 'Idle',
      {05} 'Aware',
      {06} 'Attack',
      {07} 'Hit',
      {08} 'Death',
      {09} 'Weapon',
      {10} 'Movement Loop',
      {11} 'Conscious Loop',
      {12} 'Auxiliary 1',
      {13} 'Auxiliary 2',
      {14} 'Auxiliary 3',
      {15} 'Auxiliary 4',
      {16} 'Auxiliary 5',
      {17} 'Auxiliary 6',
      {18} 'Auxiliary 7',
      {19} 'Auxiliary 8',
      {20} 'Jump',
      {21} 'PlayRandom/Loop'
    ])),
    wbSoundTypeSounds
  ]).SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, ': ', '')
    .SetSummaryDelimiter('')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfSummaryNoSortKey)
    .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse);

  wbCSDTs := wbRArrayS('Sound Types', wbCSDT).SetDontShow(wbCREASoundsDontShow);

  wbAIDT :=
    wbStruct(AIDT, 'AI Data', [
     {00} wbInteger('Aggression', itU8, wbAggressionEnum).IncludeFlag(dfSummaryNoName),
     {01} wbInteger('Confidence', itU8, wbConfidenceEnum).IncludeFlag(dfSummaryNoName),
     {02} wbInteger('Energy Level', itU8),
     {03} wbInteger('Responsibility', itU8),
     {04} wbInteger('Mood', itU8, wbMoodEnum),
     {05} wbUnused(3),   // Mood is stored as a DWord as shown by endianSwapping but is truncated to byte during load :)
     {08} wbInteger('Buys/Sells and Services', itU32, wbServiceFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
     {0C} wbInteger('Teaches', itS8, wbSkillEnum),
     {0D} wbInteger('Maximum training level', itU8).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbTrainingLevelToStr),
     {0E} wbInteger('Assistance', itS8, wbAssistanceEnum).IncludeFlag(dfSummaryNoName),
     {0F} wbInteger('Aggro Radius Behavior', itU8, wbBoolEnum).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbAggroRadiusToStr),
     {10} wbInteger('Aggro Radius', itS32)
    ]).SetSummaryKeyOnValue([0, 1, 9, 2, 3, 4, 10, 8, 6])
      .SetSummaryPrefixSuffixOnValue(6, 'Services {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetDontShow(wbActorTemplateUseAIData)
      .SetRequired;

  RegisterRecordDef(CREA, 'Creature',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      19, 'Unknown 19',
      29, 'Unknown 29'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULLActor,
    wbGenericModel(False, wbActorTemplateUseModelAnimation),
    wbSPLOs,
    wbFormIDCk(EITM, 'Unarmed Attack Effect', [ENCH, SPEL]).SetDontShow(wbActorTemplateUseActorEffectList),
    wbInteger(EAMT, 'Unarmed Attack Animation', itU16, wbAttackAnimationEnum)
      .SetDontShow(wbActorTemplateUseActorEffectList)
      .SetRequired,
    wbArrayS(NIFZ, 'Model List',
      wbStringLC('Model')
    ).SetDontShow(wbActorTemplateUseModelAnimation).SetSummaryName('Models'),
    wbModelInfos(NIFT, 'Model List Textures', wbActorTemplateUseModelAnimation),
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
    ], cpNormal, True).SetSummaryKeyOnValue([3, 0, 9])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .SetSummaryPrefixSuffixOnValue(9, 'Template Flags: {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbRArrayS('Factions', wbFaction).SetDontShow(wbActorTemplateUseFactions),
    wbFormIDCk(INAM, 'Death item', [LVLI]).SetDontShow(wbActorTemplateUseTraits),
    wbFormIDCk(VTCK, 'Voice', [VTYP]).SetDontShow(wbActorTemplateUseTraits),
    wbFormIDCk(TPLT, 'Template', [CREA, LVLC]),
    wbDESTActor,
    wbSCRIActor,
    wbRArrayS('Items', wbCNTO).SetDontShow(wbActorTemplateUseInventory),
    wbAIDT,
    wbRArray('Packages',
      wbFormIDCk(PKID, 'Package', [PACK])
    ).SetDontShow(wbActorTemplateUseAIPackages),
    wbArrayS(KFFZ, 'Animations',
      wbStringLC('Animation')
    ).SetDontShow(wbActorTemplateUseModelAnimation),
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
    wbFormIDCk(PNAM, 'Body Part Data', [BPTD])
      .SetDontShow(wbActorTemplateUseModelAnimation)
      .SetRequired,
    wbFloat(TNAM, 'Turning Speed')
      .SetDontShow(wbActorTemplateUseStats)
      .SetRequired,
    wbFloat(BNAM, 'Base Scale')
      .SetDontShow(wbActorTemplateUseStats).SetRequired,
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
    wbCSDTs,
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
      {080}wbInteger('Flags', itU16, wbFlags([
             'Choose Attack using % Chance',
             'Melee Alert OK',
             'Flee Based on Personal Survival',
             '',
             'Ignore Threats',
             'Ignore Damaging Self',
             'Ignore Damaging Group',
             'Ignore Damaging Spectators',
             'Cannot Use Stealthboy'
           ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {082}wbUnused(2),
      {085}wbInteger('Maneuver Decision - Acrobatic Dodge % Chance', itU8),
      {085}wbInteger('Melee Decision - Power Attacks - Rushing Attack % Chance', itU8),
      {086}wbUnused(2),
      {088}wbFloat('Melee Decision - Power Attacks - Rushing Attack Distance Mult')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 11, 12, 17, 29])
      .SetSummaryPrefixSuffixOnValue(0, 'Dodge % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(11, 'Block % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(12, 'Attack % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(17, 'Power Attack % Chance ', '')
      .SetSummaryPrefixSuffixOnValue(29, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 19, 20])
      .IncludeFlagOnValue(dfSummaryMembersAsList),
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
      {40} wbInteger('Weapon Restrictions', itU32, wbEnum([
        'None',
        'Melee Only',
        'Ranged Only'
      ])),
      {44} wbFloat('Ranged Weapon Range Mult (max)'),
      {48} wbFloat('Max Targeting FOV'),
      {52} wbFloat('Combat Radius'),
      {56} wbFloat('Semi-Auto Firing Delay Mult (min)'),
      {60} wbFloat('Semi-Auto Firing Delay Mult (max)')
    ], cpNormal, True).SetSummaryKeyOnValue([10, 13, 0, 1, 12])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(DIAL, 'Dialog Topic',
    wbFlags(wbFlagsList([
    14, 'Partial Form'
    ]), [14]), [
    wbEDIDReqKC,
    wbRArrayS('Added Quests',
      wbRStructSK([0], 'Added Quest', [
        wbFormIDCkNoReach(QSTI, 'Quest', [QUST], False, cpBenign),
        wbRArray('Shared Infos',
          wbRStruct('Shared Info', [
            wbFormIDCk(INFC, 'Info Connection', [INFO], False, cpBenign),
            wbInteger(INFX, 'Info Index', itS32, nil, cpBenign)
          ]).SetSummaryKey([1, 0])
            .SetSummaryMemberPrefixSuffix(1, '[', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
      ])),
    // no QSTR in FNV, but keep it just in case
    wbQSTR,
    // some records have INFC INFX (with absent formids) but no QSTI, probably error in GECK
    // i.e. [DIAL:001287C6] and [DIAL:000E9084]
    wbRArray('Unused',
      wbRStruct('Unused', [
        wbUnknown(INFC, cpIgnore),
        wbUnknown(INFX, cpIgnore)
      ]), cpIgnore).SetDontShow(wbNeverShow),
    wbFULL.IncludeFlagOnValue(dfStringTrim),
    wbFloat(PNAM, 'Priority')
      .SetDefaultNativeValue(50)
      .SetRequired,
    wbStringKC(TDUM, 'Dumb Response'),
    wbStruct(DATA, '', [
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
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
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
    wbInteger(FNAM, 'Flags', itU8, wbFlags([
      '',
      'Automatic Door',
      'Hidden',
      'Minimal Use',
      'Sliding Door'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(EFSH, 'Effect Shader', [
    wbEDID,
    wbString(ICON, 'Fill Texture'),
    wbString(ICO2, 'Particle Shader Texture'),
    wbString(NAM7, 'Holes Texture'),
    wbStruct(DATA, '', [
      wbInteger('Flags', itU8, wbFlags([
        {0} 'No Membrane Shader',
        {1} '',
        {2} '',
        {3} 'No Particle Shader',
        {4} 'Edge Effect - Inverse',
        {5} 'Membrane Shader - Affect Skin Only'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
      wbInteger('Type', itU32, wbEnum([
        {0} '',
        {1} '',
        {2} 'Weapon',
        {3} 'Apparel'
      ])).IncludeFlag(dfSummaryNoName),
      wbUnused(4),
      wbUnused(4),
      wbInteger('Flags', itU8, wbFlags([
        'No Auto-Calc',
        'Auto Calculate',
        'Hide Effect'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbEffectsReq
  ]);

  RegisterRecordDef(EYES, 'Eyes', [
    wbEDIDReq,
    wbFULLReq,
    wbString(ICON, 'Texture', 0{, cpNormal, True??}),
    wbInteger(DATA, 'Flags', itU8, wbFlags([
      'Playable',
      'Not Male',
      'Not Female'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]);

  wbFactionRank :=
    wbRStructSK([0], 'Rank', [
      wbInteger(RNAM, 'Rank#', itS32),
      wbString(MNAM, 'Male', 0, cpTranslate),
      wbString(FNAM, 'Female', 0, cpTranslate),
      wbString(INAM, 'Insignia (Unused)')
    ]).SetSummaryKey([0,1,2])
      .SetSummaryMemberPrefixSuffix(0, 'Rank: ', '')
      .SetSummaryMemberPrefixSuffix(1, 'M-Title: "', '"')
      .SetSummaryMemberPrefixSuffix(2, 'F-Title: "', '"')
      .SetSummaryDelimiter(', ')
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpFactionRanks in DefineOptions.Collapse);

  RegisterRecordDef(FACT, 'Faction', [
    wbEDIDReq,
    wbFULL,
    wbFactionRelations,
    wbStruct(DATA, '', [
      wbInteger('Flags 1', itU8, wbFlags([
        'Hidden from PC',
        'Evil',
        'Special Combat'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Flags 2', itU8, wbFlags([
        'Track Crime',
        'Allow Sell'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(', ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbFloat(CNAM, 'Unused'),
    wbRArrayS('Ranks', wbFactionRank),
    wbFormIDCk(WMI1, 'Reputation', [REPU])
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
      ])
    ).SetDefaultEditValue('Float')
     .SetRequired,
    wbFloat(FLTV, 'Value').SetRequired
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(GMST, 'Game Setting', [
    wbString(EDID, 'Editor ID', 0, cpCritical, True).SetAfterSet(wbGMSTEDIDAfterSet),
    wbUnion(DATA, 'Value', wbGMSTUnionDecider, [
      wbString('Name', 0, cpTranslate),
      wbInteger('Int', itS32),
      wbFloat('Float')
    ]).SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfIndexEditorID);

  wbDODT := wbStruct(DODT, 'Decal Data', [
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
              wbInteger('Flags', itU8, wbFlags([
                'Parallax',
                'Alpha - Blending',
                'Alpha - Testing'
              ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
    wbInteger(DNAM, 'Flags', itU16, wbFlags([
      'No Specular Map'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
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

    wbFormIDCk(SNAM, 'Dawn / Default Loop', [NULL, SOUN], False, cpNormal, True),
    wbFormIDCk(SNAM, 'Afternoon', [NULL, SOUN], False, cpNormal, True),
    wbFormIDCk(SNAM, 'Dusk', [NULL, SOUN], False, cpNormal, True),
    wbFormIDCk(SNAM, 'Night', [NULL, SOUN], False, cpNormal, True),
    wbFormIDCk(SNAM, 'Walla', [NULL, SOUN], False, cpNormal, True),

    wbInteger(WNAM, 'Walla Trigger Count', itU32, nil, cpNormal, True),
    wbFormIDCk(RDAT, 'Use Sound from Region (Interiors Only)', [REGN]),
    wbInteger(ANAM, 'Environment Type', itU32, wbEnum([
      'None',
      'Default',
      'Generic',
      'Padded Cell',
      'Room',
      'Bathroom',
      'Livingroom',
      'Stone Room',
      'Auditorium',
      'Concerthall',
      'Cave',
      'Arena',
      'Hangar',
      'Carpeted Hallway',
      'Hallway',
      'Stone Corridor',
      'Alley',
      'Forest',
      'City',
      'Mountains',
      'Quarry',
      'Plain',
      'Parkinglot',
      'Sewerpipe',
      'Underwater',
      'Small Room',
      'Medium Room',
      'Large Room',
      'Medium Hall',
      'Large Hall',
      'Plate'
    ]), cpNormal, True),
    wbInteger(INAM, 'Is Interior', itU32, wbBoolEnum, cpNormal, True)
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
    wbFormIDCk(SNAM, 'Looping Sound', [SOUN]),
    wbFormIDCk(VNAM, 'Voice Type', [VTYP]),
    wbFormIDCk(INAM, 'Radio Template', [SOUN])
  ]);

  RegisterRecordDef(SCPT, 'Script', [
    wbEDIDReq,
    wbSCHRReq,
    wbByteArray(SCDA, 'Compiled Script'),
    wbStringScript(SCTX, 'Script Source', 0, cpNormal{, True}).IncludeFlagOnValue(dfNoZeroTerminator),
    wbRArrayS('Local Variables', wbRStructSK([0], 'Local Variable', [
      wbSLSD,
      wbString(SCVR, 'Name', 0, cpCritical, True)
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
      wbInteger('Base Hacking Difficulty', itU8, wbEnum([
        'Very Easy',
        'Easy',
        'Average',
        'Hard',
        'Very Hard',
        'Requires Key'
      ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Flags', itU8, wbFlags([
        'Leveled',
        'Unlocked',
        'Alternate Colors',
        'Hide Welcome Text when displaying Image'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('ServerType', itU8, wbEnum([
        '-Server 1-',
        '-Server 2-',
        '-Server 3-',
        '-Server 4-',
        '-Server 5-',
        '-Server 6-',
        '-Server 7-',
        '-Server 8-',
        '-Server 9-',
        '-Server 10-'
      ])).IncludeFlag(dfSummaryNoName),
      wbUnused(1)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 2, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbRArray('Menu Items',
      wbRStruct('Menu Item', [
        wbStringKC(ITXT, 'Item Text', 0, cpTranslate),
        wbStringKC(RNAM, 'Result Text', 0, cpTranslate, True),
        wbInteger(ANAM, 'Flags', itU8, wbFlags([
          'Add Note',
          'Force Redraw'
        ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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

  wbStaticPart :=
    wbRStruct('Part', [
      wbFormIDCk(ONAM, 'Static', [STAT]),
      wbStaticPartPlacements
    ], [], cpNormal, True).SetSummaryKey([0, 1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse);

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
    wbRArray('Parts', wbStaticPart)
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
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001}'Reflects',
        {0x00000002}'Reflects - Actors',
        {0x00000004}'Reflects - Land',
        {0x00000008}'Reflects - LOD Land',
        {0x00000010}'Reflects - LOD Buildings',
        {0x00000020}'Reflects - Trees',
        {0x00000040}'Reflects - Sky',
        {0x00000080}'Reflects - Dynamic Objects',
        {0x00000100}'Reflects - Dead Bodies',
        {0x00000200}'Refracts',
        {0x00000400}'Refracts - Actors',
        {0x00000800}'Refracts - Land',
        {0x00001000}'',
        {0x00002000}'',
        {0x00004000}'',
        {0x00008000}'',
        {0x00010000}'Refracts - Dynamic Objects',
        {0x00020000}'Refracts - Dead Bodies',
        {0x00040000}'Silhouette Reflections',
        {0x00080000}'',
        {0x00100000}'',
        {0x00200000}'',
        {0x00400000}'',
        {0x00800000}'',
        {0x01000000}'',
        {0x02000000}'',
        {0x03000000}'',
        {0x08000000}'',
        {0x10000000}'Depth',
        {0x20000000}'Object Texture Coordinates',
        {0x40000000}'',
        {0x80000000}'No Underwater Fog'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFormIDCk('Water', [WATR]).IncludeFlag(dfSummaryNoName)
    ], cpNormal, True).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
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
    wbInteger(DATA, 'Type', itU8, wbEnum([
      'Sound',
      'Text',
      'Image',
      'Voice'
    ]), cpNormal, True),
    wbRArrayS('Quests',
      wbFormIDCkNoReach(ONAM, 'Quest', [QUST])
    ),
    wbString(XNAM, 'Texture'),
    wbUnion(TNAM, 'Text / Topic', wbNOTETNAMDecide, [
      wbStringKC('Text'),
      wbFormIDCk('Topic', [DIAL])
    ]),
    wbUnion(SNAM, 'Sound / NPC', wbNOTESNAMDecide, [
      wbFormIDCk('Sound', [SOUN]),
      wbFormIDCk('Actor', [NPC_, CREA])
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
      {00} wbInteger('Flags', itU16, wbFlags([
        'Hitscan',
        'Explosion',
        'Alt. Trigger',
        'Muzzle Flash',
        '',
        'Can Be Disabled',
        'Can Be Picked Up',
        'Supersonic',
        'Pins Limbs',
        'Pass Through Small Transparent',
        'Detonates',
        'Rotation'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {02} wbInteger('Type', itU16, wbEnum([
        {00} '',
        {01} 'Missile',
        {02} 'Lobber',
        {03} '',
        {04} 'Beam',
        {05} '',
        {06} '',
        {07} '',
        {08} 'Flame',
        {09} '',
        {10} '',
        {11} '',
        {12} '',
        {13} '',
        {14} '',
        {15} '',
        {16} 'Continuous Beam'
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
      {64} wbFormIDCk('Default Weapon Source', [WEAP, NULL]),
      {68} wbVec3('Rotation'),
      {80} wbFloat('Bouncy Mult')
    ]).SetOptionalFrom(18)
      .SetSummaryKeyOnValue([1, 3, 4, 2, 10, 0])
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
      26, 'AutoGen'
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
    wbFormIDCk(NAME, 'Base', [PROJ], False, cpNormal, True),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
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
        wbInteger('Type', itU32, wbFlags([
          'Reflection',
          'Refraction'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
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

    wbStringKC(XATO, 'Activation Prompt'),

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
    wbFormIDCk(NAME, 'Base', [PROJ], False, cpNormal, True),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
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
        wbInteger('Type', itU32, wbFlags([
          'Reflection',
          'Refraction'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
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

    wbStringKC(XATO, 'Activation Prompt'),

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
    wbFormIDCk(NAME, 'Base', [PROJ], False, cpNormal, True),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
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
        wbInteger('Type', itU32, wbFlags([
          'Reflection',
          'Refraction'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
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

    wbStringKC(XATO, 'Activation Prompt'),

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
      wbFormIDCk('Light', [LIGH,NULL]),
      wbFormIDCk('Sound 1', [SOUN,NULL]),
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Radius in BS Units',
        {1} 'Always Uses World Orientation',
        {2} 'Knock Down - Always',
        {3} 'Knock Down - By Formula',
        {4} 'Ignore LOS Check',
        {5} 'Push Explosion Source Ref Only',
        {6} 'Ignore Image Space Swap'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('IS Radius'),
      wbFormIDCk('Impact DataSet', [IPDS,NULL]),
      wbFormIDCk('Sound 2', [SOUN,NULL]),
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
    wbFormIDCk(INAM, 'Placed Impact Object', [ACTI,ALCH,AMMO,ARMA,ARMO,ASPC,BOOK,CCRD,CHIP,CMNY,CONT,DOOR,FURN,GRAS,IDLM,IMOD,KEYM,LIGH,LVLC,LVLN,MISC,MSTT,NOTE,PWAT,SCOL,SOUN,STAT,TACT,TERM,TREE,TXST,WEAP])
  ]);

  RegisterRecordDef(DEBR, 'Debris', [
    wbEDIDReq,
    wbRArray('Models', wbDebrisModel(wbModelInfo(MODT)), cpNormal, True)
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
      wbFromVersion(13, wbInteger('Flags', itU8, wbFlags([
        'Saturation',
        'Contrast',
        'Tint',
        'Brightness'
      ], True))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
    ]).SetRequired,
    wbFormIDCk(RDSD, 'Sound - Intro', [SOUN]),
    wbFormIDCk(RDSI, 'Sound - Outro', [SOUN])
  ]);

  RegisterRecordDef(FLST, 'FormID List', [
    wbString(EDID, 'Editor ID', 0, cpBenign, True).SetAfterSet(wbFLSTEDIDAfterSet),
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
              {36} 'Modify Enemy Critical Hit Chance',
              {37} 'Reload Speed',
              {38} 'Equip Speed',
              {39} 'Action Point Regen',
              {40} 'Action Point Cost',
              {41} 'Miss Fortune',
              {42} 'Modify Run Speed',
              {43} 'Modify Attack Speed',
              {44} 'Modify Radiation Consumed',
              {45} 'Has Pip Hacker',
              {46} 'Has Meltdown',
              {47} 'See Enemy Health',
              {48} 'Has Jury Rigging',
              {49} 'Modify Threat Range',
              {50} 'Modify Thread',
              {51} 'Has Fast Travel Always',
              {52} 'Knockdown Chance',
              {53} 'Modify Weapon Strength Req',
              {54} 'Modify Aiming Move Speed',
              {55} 'Modify Light Items',
              {56} 'Modify Damage Threshold (defender)',
              {57} 'Modify Chance for Ammo Item',
              {58} 'Modify Damage Threshold (attacker)',
              {59} 'Modify Throwing Velocity',
              {60} 'Chance for Item on Fire',
              {61} 'Has Unarmed Forward Power Attack',
              {62} 'Has Unarmed Back Power Attack',
              {63} 'Has Unarmed Crouched Power Attack',
              {64} 'Has Unarmed Counter Attack',
              {65} 'Has Unarmed Left Power Attack',
              {66} 'Has Unarmed Right Power Attack',
              {67} 'VATS HelperChance',
              {68} 'Modify Item Damage',
              {69} 'Has Improved Detection',
              {70} 'Has Improved Spotting',
              {71} 'Has Improved Item Detection',
              {72} 'Adjust Explosion Radius',
              {73} 'Reserved'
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
          wbEmbeddedScriptPerk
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
    wbInteger(DATA, 'Node Index', itS32, nil, cpNormal, True),
    wbFormIDCk(SNAM, 'Sound', [SOUN]),
    wbStruct(DNAM, 'Data', [
      wbInteger('Master Particle System Cap', itU16),
      wbByteArray('Unknown', 2)
    ], cpNormal, True).SetSummaryKeyOnValue([0])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(CAMS, 'Camera Shot', [
    wbEDIDReq,
    wbGenericModel,
    wbStruct(DATA, 'Data', [
      {00} wbInteger('Action', itU32, wbEnum([
        'Shoot',
        'Fly',
        'Hit',
        'Zoom'
      ])),
      {04} wbInteger('Location', itU32, wbEnum([
        'Attacker',
        'Projectile',
        'Target'
      ])),
      {08} wbInteger('Target', itU32, wbEnum([
        'Attacker',
        'Projectile',
        'Target'
      ])),
      {12} wbInteger('Flags', itU32, wbFlags([
        'Position Follows Location',
        'Rotation Follows Target',
        'Don''t Follow Bone',
        'First Person Camera',
        'No Tracer',
        'Start At Time Zero'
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
    wbInteger(DATA, 'Camera Zoom', itU8, wbEnum([
      'Default',
      'Disable',
      'Shot List'
    ]), cpNormal, True),
    wbRArray('Camera Shots', wbFormIDCk(SNAM, 'Camera Shot', [CAMS]))
  ]).SetSummaryKey([1, 4])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(VTYP, 'Voice Type', [
    wbEDIDReq,
    wbInteger(DNAM, 'Flags', itU8, wbFlags([
      'Allow Default Dialog',
      'Female'
    ]), cpNormal, False).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IPCT, 'Impact', [
    wbEDIDReq,
    wbGenericModel,
    wbStruct(DATA, '', [
      wbFloat('Effect - Duration'),
      wbInteger('Effect - Orientation', itU32, wbEnum([
        'Surface Normal',
        'Projectile Vector',
        'Projectile Reflection'
      ])).IncludeFlag(dfSummaryNoName),
      wbFloat('Angle Threshold'),
      wbFloat('Placement Radius'),
      wbInteger('Sound Level', itU32, wbSoundLevelEnum),
      wbInteger('Flags', itU32, wbFlags([
        'No Decal Data'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5])
      .SetSummaryPrefixSuffixOnValue(5, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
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
      wbInteger('Flags', itU8, wbFlags([
        'Never Resets',
        'Match PC Below Minimum Level'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(1)
    ], cpNormal, True).SetSummaryKeyOnValue([2, 0, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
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
    wbInteger(NVER, 'Version', itU32, nil, cpNormal, True),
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 2])
      .SetSummaryPrefixSuffixOnValue(2, 'Enabled (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCk(XNAM, 'Actor Base', [CREA, NPC_], False, cpNormal, True),
    wbFormIDCk(TNAM, 'Body Part Data', [BPTD], False, cpNormal, True),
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
    ], cpNormal, False).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
      .SetSummaryPrefixSuffixOnValue(7, 'Snap Max Settings (', ')')
      .SetSummaryPrefixSuffixOnValue(8, 'Position Max Velocity (', ')')
      .SetSummaryPrefixSuffixOnValue(9, 'Position Max Velocity (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbArray(RAFB, 'Feedback Dynamic Bones', wbInteger('Bone', itU16)),
    wbStruct(RAPS, 'Pose Matching Data', [
    {00} wbArray('Match Bones', wbInteger('Bone', itU16, wbHideFFFF), 3).SetSummaryPassthroughMaxCount(3),
    {06} wbInteger('Flags', itU8, wbFlags([
           'Disable On Move'
         ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    {07} wbUnused(1),
    {08} wbFloat('Motors Strength'),
    {12} wbFloat('Pose Activation Delay Time'),
    {16} wbFloat('Match Error Allowance'),
    {20} wbFloat('Displacement To Disable')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 3, 4, 5, 6])
      .SetSummaryPrefixSuffixOnValue(0, 'Match Bones (', ')')
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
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
      wbFormIDCk('Drug Wears Off Image Space', [IMAD,NULL]),
      wbFormIDCk('Doctor''s Bag', [ALCH,NULL]),
      wbFormIDCk('Miss Fortune NPC', [NPC_,NULL]),
      wbFormIDCk('Miss Fortune Faction', [FACT,NULL]),
      wbFormIDCk('Meltdown Explosion', [EXPL,NULL]),
      wbFormIDCk('Unarmed Forward PA', [SPEL,NULL]),
      wbFormIDCk('Unarmed Backward PA', [SPEL,NULL]),
      wbFormIDCk('Unarmed Left PA', [SPEL,NULL]),
      wbFormIDCk('Unarmed Right PA', [SPEL,NULL]),
      wbFormIDCk('Unarmed Crouch PA', [SPEL,NULL]),
      wbFormIDCk('Unarmed Counter PA', [SPEL,NULL]),
      wbFormIDCk('Spotter Effect', [EFSH,NULL]),
      wbFormIDCk('Item  Detected Effect', [EFSH,NULL]),
      wbFormIDCk('Cateye Mobile Effect (NYI)', [EFSH,NULL])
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(MUSC, 'Music Type', [
    wbEDIDReq,
    wbString(FNAM, 'FileName'),
    wbFloat(ANAM, 'dB (positive = Loop)')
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
      wbInteger('Unit from water type', itU32, wbEnum([
        'Above - At Least',
        'Above - At Most',
        'Below - At Least',
        'Below - At Most',
        'Either - At Least',
        'Either - At Most',
        'Either - At Most Above',
        'Either - At Most Below'
      ])).IncludeFlag(dfSummaryNoName),
      wbFloat('Position Range'),
      wbFloat('Height Range'),
      wbFloat('Color Range'),
      wbFloat('Wave Period'),
      wbInteger('Flags', itU8, wbFlags([
        'Vertex Lighting',
        'Uniform Scaling',
        'Fit to Slope'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 4, 6, 11])
      .SetSummaryPrefixSuffixOnValue(11, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(HAIR, 'Hair', [
    wbEDIDReq,
    wbFULLReq,
    wbGenericModel(True),
    wbString(ICON, 'Texture', 0, cpNormal, True),
    wbInteger(DATA, 'Flags', itU8, wbFlags([
      'Playable',
      'Not Male',
      'Not Female',
      'Fixed'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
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
      wbInteger('Flags', itU8, wbFlags([
        'No attacking'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(1)
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 1, 3, 4])
      .SetSummaryPrefixSuffixOnValue(4, '{', '}')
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
        {1} 'Always Darken',
        {2} 'Unknown 2',
        {3} 'Unknown 3',
        {4} 'Low Intelligence',
        {5} 'High Intelligence'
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
    wbFormIDCkNoReach(TPIC, 'Previous Topic', [DIAL]),  // The GECK ignores it for ESM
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
          wbFormIDCk('Sound', [SOUN, NULL]).IncludeFlag(dfSummaryExcludeNULL),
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
    wbRArray('Link To', wbFormIDCk(TCLT, 'Topic', [DIAL])).SetSummaryName('Topics'),
    wbRArray('Link From', wbFormIDCk(TCLF, 'Topic', [DIAL])).SetSummaryName('Topics'),
    wbRArray('Follow Up', wbFormIDCk(TCFU, 'Info', [INFO] )).SetSummaryName('Infos'),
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
    wbFloat(DATA, 'Weight', cpNormal, True),
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Value', itS32),
      wbInteger('Flags', itU8, wbFlags(['No auto-calculation', 'Food item'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbFormIDCk(RNAM, 'Sound - Random/Looping', [SOUN])
  ]);

  RegisterRecordDef(LAND, 'Landscape',
    wbFlags(wbFlagsList([
      18, 'Compressed'
    ])), [
    wbInteger(DATA, 'Flags', itU32, wbFlags([
      {0x001} 'Has Vertex Normals/Height Map',
      {0x002} 'Has Vertex Colours',
      {0x004} 'Has Layers',
      {0x008} 'Unknown 4',
      {0x010} 'Auto-Calc Normals',
      {0x020} '',
      {0x040} '',
      {0x080} '',
      {0x100} '',
      {0x200} '',
      {0x400} 'Ignored'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Dynamic',
        {0x00000002} 'Can be Carried',
        {0x00000004} 'Negative',
        {0x00000008} 'Flicker',
        {0x00000010} 'Unused',
        {0x00000020} 'Off By Default',
        {0x00000040} 'Flicker Slow',
        {0x00000080} 'Pulse',
        {0x00000100} 'Pulse Slow',
        {0x00000200} 'Spot Light',
        {0x00000400} 'Spot Shadow'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Falloff Exponent')
        .SetDefaultNativeValue(1),
      wbFloat('FOV')
        .SetDefaultNativeValue(90),
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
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
    wbLoadScreenLocations,
    wbFormIDCk(WMI1, 'Load Screen Type', [LSCT])
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LTEX, 'Landscape Texture', [
    wbEDIDReq,
    wbICON,
    wbFormIDCk(TNAM, 'Texture', [TXST], False, cpNormal, True).IncludeFlag(dfSummaryExcludeNULL),
    wbStruct(HNAM, 'Havok Data', [
      wbInteger('Material Type', itU8, wbEnum([
        {00} 'STONE',
        {01} 'CLOTH',
        {02} 'DIRT',
        {03} 'GLASS',
        {04} 'GRASS',
        {05} 'METAL',
        {06} 'ORGANIC',
        {07} 'SKIN',
        {08} 'WATER',
        {09} 'WOOD',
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger(SNAM, 'Texture Specular Exponent', itU8, nil, cpNormal, True),
    wbRArrayS('Grasses', wbFormIDCk(GNAM, 'Grass', [GRAS]))
  ]).SetSummaryKey([1, 2])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LVLC, 'Leveled Creature', [
    wbEDIDReq,
    wbObjectBounds,
    wbInteger(LVLD, 'Chance none', itU8, nil, cpNormal, True),
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
    wbInteger(LVLD, 'Chance none', itU8, nil, cpNormal, True),
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
    wbInteger(LVLD, 'Chance none', itU8, nil, cpNormal, True),
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count',
      {0x04} 'Use All'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(LVLG, 'Global', [GLOB]),
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('Item', [ALCH, AMMO, ARMO, BOOK, CCRD, CHIP, CMNY, IMOD, KEYM, LVLI, MISC, NOTE, WEAP]),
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
           ], False, 30))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbFormIDCk(RNAM, 'Sound - Random/Looping', [SOUN])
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(NPC_, 'Non-Player Character',
    wbFlags(wbFlagsList([
      10, 'Quest Item',
      18, 'Compressed',
      19, 'Unknown 19'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbFULLActor,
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
        23, 'Autocalc Service',
        26, 'No Knockdowns',
        27, 'Not Pushable',
        28, 'Unknown 28',
        30, 'No Rotating To Head-track'
        ])).SetFlagHasDontShow(0,  wbActorTemplateUseTraits)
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
      {04} wbInteger('Fatigue', itU16)
             .SetDontShow(wbActorTemplateUseStats),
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
    wbDESTActor,
    wbSCRIActor,
    wbRArrayS('Items', wbCNTO).SetDontShow(wbActorTemplateUseInventory),
    wbAIDT,
    wbRArray('Packages',
      wbFormIDCk(PKID, 'Package', [PACK])
    ).SetDontShow(wbActorTemplateUseAIPackages),
    wbArrayS(KFFZ, 'Animations',
      wbStringLC('Animation')
    ).SetDontShow(wbActorTemplateUseModelAnimation),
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
             'Guns',
             'Sneak',
             'Speech',
             'Survival',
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
             'Guns',
             'Sneak',
             'Speech',
             'Survival',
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
    wbInteger(NAM4, 'Impact Material Type', itU32, wbActorImpactMaterialEnum)
      .SetDontShow(wbActorTemplateUseModelAnimation)
      .SetRequired,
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

  wbObjectTypeEnum := wbEnum([
          ' NONE',
          'Activators',
          'Armor',
          'Books',
          'Clothing',
          'Containers',
          'Doors',
          'Ingredients',
          'Lights',
          'Misc',
          'Flora',
          'Furniture',
          'Weapons: Any',
          'Ammo',
          'NPCs',
          'Creatures',
          'Keys',
          'Alchemy',
          'Food',
          ' All: Combat Wearable',
          ' All: Wearable',
          'Weapons: Ranged',
          'Weapons: Melee',
          'Weapons: NONE',
          'Actor Effects: Any',
          'Actor Effects: Range Target',
          'Actor Effects: Range Touch',
          'Actor Effects: Range Self',
//          '',
          'Actors: Any'
        ]);

  RegisterRecordDef(PACK, 'Package',
    wbFlags(wbFlagsList([
      27, 'Unknown 27'
    ])), [
    wbEDIDReq,
    wbStruct(PKDT, 'General', [
      wbInteger('General Flags', itU32, wbPackageFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU8, wbPackageTypeEnum),
      wbUnused(1),
      wbInteger('Fallout Behavior Flags', itU16, wbFlags([
        {0x00000001}'Hellos To Player',
        {0x00000002}'Random Conversations',
        {0x00000004}'Observe Combat Behavior',
        {0x00000008}'Unknown 4',
        {0x00000010}'Reaction To Player Actions',
        {0x00000020}'Friendly Fire Comments',
        {0x00000040}'Aggro Radius Behavior',
        {0x00000080}'Allow Idle Chatter',
        {0x00000100}'Avoid Radiation'
      ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnion('Type Specific Flags', wbPKDTSpecificFlagsDecider, [
        wbEmpty('Type Specific Flags (missing)', cpIgnore, False, True),
        wbInteger('Type Specific Flags - Find', itU16,
          wbFlags(wbSparseFlags([
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
        ], False, 11), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Follow', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Escort', itU16,
          wbFlags(wbSparseFlags([
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
        ], False, 11), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Eat', itU16,
          wbFlags(wbSparseFlags([
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
        ], False, 11), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Sleep', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Wander', itU16,
          wbFlags(wbSparseFlags([
            0, 'No Eating',
            1, 'No Sleeping',
            2, 'No Conversation',
            3, 'No Idle Markers',
            4, 'No Furniture',
            5, 'No Wandering'
        ], False, 6), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Travel', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Accompany', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Use Item At', itU16,
          wbFlags(wbSparseFlags([
            1, 'Sit Down',
            8, 'Allow Buying',
            9, 'Allow Killing',
           10, 'Allow Stealing'
        ], False, 11), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Ambush', itU16,
          wbFlags(wbSparseFlags([
            0, 'Hide While Ambushing'
        ], False, 1), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Flee Not Combat', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Cast Magic', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Sandbox', itU16,
          wbFlags(wbSparseFlags([
            0, 'No Eating',
            1, 'No Sleeping',
            2, 'No Conversation',
            3, 'No Idle Markers',
            4, 'No Furniture',
            5, 'No Wandering'
        ], False, 6), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Patrol', itU16, wbFlags([], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Type Specific Flags - Guard', itU16,
          wbFlags(wbSparseFlags([
            2, 'Remain Near Reference to Guard'
        ], False, 3), True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
        wbInteger('Type', itS32, wbEnum([     // Byte + filler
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
          wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, CHIP, CMNY, CCRD, IMOD]),
          wbInteger('Object Type', itU32, wbObjectTypeEnum),
          wbUnused(4),
          wbUnused(4)
        ]),
        wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty)
      ], cpNormal{, True}).SetSummaryKeyOnValue([0, 1, 2])
        .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
      wbStruct(PLD2, 'Location 2', [
        wbInteger('Type', itS32, wbEnum([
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
          wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, CHIP, CMNY, CCRD, IMOD]),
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
      wbInteger('Type', itS32, wbEnum([
        {0} 'Specific Reference',
        {1} 'Object ID',
        {2} 'Object Type',
        {3} 'Linked Reference'
        ])
      ).SetDefaultNativeValue(2),
      wbUnion('Target', wbPxDTLocationDecider, [
        wbFormIDCkNoReach('Reference', [ACHR, ACRE, REFR, PGRE, PMIS, PBEA, PLYR], True),
        wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, LVLN, LVLC, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, FACT, FLST, IDLM, CHIP, CMNY, CCRD, IMOD]),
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
      wbInteger('Flags', itU32, wbFlags([
        'Always Hit',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        'Do No Damage',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        'Crouch To Reload',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        'Hold Fire When Blocked'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Fire Rate', itU8, wbEnum([
        'Auto Fire',
        'Volley Fire'
      ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Fire Count', itU8, wbEnum([
        'Number of Bursts',
        'Repeat Fire'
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
      wbInteger('Type', itS32, wbEnum([
        {0} 'Specific reference',
        {1} 'Object ID',
        {2} 'Object Type',
        {3} 'Linked Reference'
      ])),
      wbUnion('Target', wbPxDTLocationDecider, [
        wbFormIDCkNoReach('Reference', [ACHR, ACRE, REFR, PGRE, PMIS, PBEA, PLYR], True),
        wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, LVLN, LVLC, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, FACT, FLST, CHIP, CMNY, CCRD, IMOD]),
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
      wbInteger('Flags', itU32, wbFlags([
        'No Headtracking',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        'Don''t Control Target Movement'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(4),
      wbInteger('Dialogue Type', itU32, wbEnum([
        'Conversation',
        'Say To'
      ])).IncludeFlag(dfSummaryNoName),
      wbUnknown(4)
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([4, 1, 0, 2])
      .SetSummaryPrefixSuffixOnValue(2, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbStruct(PLD2, 'Location 2 (again??)', [
      wbInteger('Type', itS32, wbEnum([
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
        wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, FURN, CREA, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, CHIP, CMNY, CCRD, IMOD]),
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
      wbEmpty(POBA, 'OnBegin Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
    ], [], cpNormal, True)
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbRStruct('OnEnd', [
      wbEmpty(POEA, 'OnEnd Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
    ], [], cpNormal, True)
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbRStruct('OnChange', [
      wbEmpty(POCA, 'OnChange Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
    ], [], cpNormal, True)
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
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'Start game enabled',
        {0x02} '',
        {0x04} 'Allow repeated conversation topics',
        {0x08} 'Allow repeated stages',
        {0x10} 'Default Script Processing Delay'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
        wbInteger(QSDT, 'Stage Flags', itU8, wbFlags([
          {0x01} 'Complete Quest',
          {0x02} 'Fail Quest'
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
      wbStringKC(NNAM, 'Description', 0, cpNormal, True),
      wbRArray('Targets', wbRStruct('Target', [
        wbStruct(QSTA, 'Target', [
          wbFormIDCkNoReach('Target', [REFR, PGRE, PMIS, PBEA, ACRE, ACHR], True),
          wbInteger('Flags', itU8, wbFlags([
            {0x01} 'Compass Marker Ignores Locks'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbUnused(3)
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '{', '}')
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

  wbHeadPartIndexEnum := wbEnum([
    'Head',
    'Ears',
    'Mouth',
    'Teeth Lower',
    'Teeth Upper',
    'Tongue',
    'Left Eye',
    'Right Eye'
  ]);

  var wbHeadParts :=
    wbRArrayS('Parts', wbHeadPart(wbHeadPartIndexEnum, wbGenericModel(True), wbHeadPartsAfterSet), cpNormal, True);

  var wbBodyParts :=
    wbRArrayS('Parts',
      wbRStructSK([0], 'Part', [
        wbInteger(INDX, 'Index', itU32, wbBodyPartIndexEnum),
        wbICON,
        wbGenericModel(True)
      ])
      .SetSummaryKey([0, 2])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse)
    , cpNormal, True);

  RegisterRecordDef(RACE, 'Race', [
    wbEDIDReq,
    wbFULLReq,
    wbDESCReq,
    wbFactionRelations,
    wbStruct(DATA, '', [
      wbArrayS('Skill Boosts', wbStructSK([0], 'Skill Boost', [
        wbInteger('Skill', itS8, ActorValueEnum),
        wbInteger('Boost', itS8).SetToStr(wbSignedToStr)
      ])
      .SetSummaryKey([1, 0])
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
      wbInteger('Flags', itU32, wbFlags([
        'Playable',
        '',
        'Child'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ], cpNormal, True).SetSummaryKeyOnValue([2, 3, 4, 5, 6])
      .SetSummaryPrefixSuffixOnValue(6, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbFormIDCk(ONAM, 'Older', [RACE]),
    wbFormIDCk(YNAM, 'Younger', [RACE]),
    wbEmpty(NAM2, 'Unknown Marker', cpNormal, True),
    wbArray(VTCK, 'Voices', wbFormIDCk('Voice', [VTYP]), ['Male', 'Female'], cpNormal, True),
    wbArray(DNAM, 'Default Hair Styles', wbFormIDCk('Default Hair Style', [HAIR, NULL]), ['Male', 'Female'], cpNormal, True),
    wbArray(CNAM, 'Default Hair Colors', wbInteger('Default Hair Color', itU8, wbEnum([
      'Bleached',
      'Brown',
      'Chocolate',
      'Platinum',
      'Cornsilk',
      'Suede',
      'Pecan',
      'Auburn',
      'Ginger',
      'Honey',
      'Gold',
      'Rosewood',
      'Black',
      'Chestnut',
      'Steel',
      'Champagne'
    ])), ['Male', 'Female'], cpNormal, True),
    wbFloat(PNAM, 'FaceGen - Main clamp', cpNormal, True),
    wbFloat(UNAM, 'FaceGen - Face clamp', cpNormal, True),
    wbByteArray(ATTR, 'Unused', 0, cpNormal, True),
    wbRStruct('Head Data', [
      wbEmpty(NAM0, 'Head Data Marker', cpNormal, True),
      wbRStruct('Male Head Data', [
        wbEmpty(MNAM, 'Male Data Marker', cpNormal, True),
        wbHeadParts
      ], [], cpNormal, True).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName),
      wbRStruct('Female Head Data', [
        wbEmpty(FNAM, 'Female Data Marker', cpNormal, True),
        wbHeadParts
      ], [], cpNormal, True).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    ], [], cpNormal, True).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersAsList),
    wbRStruct('Body Data', [
      wbEmpty(NAM1, 'Body Data Marker', cpNormal, True),
      wbRStruct('Male Body Data', [
        wbEmpty(MNAM, 'Male Data Marker'),
        wbBodyParts
      ], [], cpNormal, True).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse),
      wbRStruct('Female Body Data', [
        wbEmpty(FNAM, 'Female Data Marker', cpNormal, True),
        wbBodyParts
      ], [], cpNormal, True).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse)
    ], [], cpNormal, True).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersAsList),
    wbArrayS(HNAM, 'Hairs', wbFormIDCk('Hair', [HAIR]), 0, cpNormal, True),
    wbArrayS(ENAM, 'Eyes', wbFormIDCk('Eye', [EYES]),  0,  cpNormal, True),
    wbRStruct('FaceGen Data', [
      wbRStruct('Male FaceGen Data', [
        wbEmpty(MNAM, 'Male Data Marker', cpNormal, True),
        wbFaceGen,
        wbInteger(SNAM, 'Unknown', itU16, nil, cpNormal, True)
      ], [], cpNormal, True),
      wbRStruct('Female FaceGen Data', [
        wbEmpty(FNAM, 'Female Data Marker', cpNormal, True),
        wbFaceGen,
        wbInteger(SNAM, 'Unknown', itU16, nil, cpNormal, True)  // will effectivly overwrite the SNAM from the male :)
      ], [], cpNormal, True)
    ], [], cpNormal, True)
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
                              MISC, WEAP, BOOK, KEYM, ALCH, LIGH, GRAS, ASPC, IDLM, ARMA, CHIP,
                              MSTT, NOTE, PWAT, SCOL, TACT, TERM, TXST, CCRD, IMOD, CMNY], False, cpNormal, True),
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
    wbInteger(XTRI, 'Collision Layer', itU32, wbEnum([
      'Unidentified',
      'Static',
      'AnimStatic',
      'Transparent',
      'Clutter',
      'Weapon',
      'Projectile',
      'Spell',
      'Biped',
      'Trees',
      'Props',
      'Water',
      'Trigger',
      'Terrain',
      'Trap',
      'Non Collidable',
      'Cloud Trap',
      'Ground',
      'Portal',
      'Debris Small',
      'Debris Large',
      'Acoustic Space',
      'Actor Zone',
      'Projectile Zone',
      'Gas Trap',
      'Shell Casing',
      'Transparent Small',
      'Invisible Wall',
      'Transparent Small Anim',
      'Dead Bip',
      'Char Controller',
      'Avoid Box',
      'Collision Box',
      'Camera Sphere',
      'Door Detection',
      'Camera Pick',
      'Item Pick',
      'Line Of Sight',
      'Path Pick',
      'Custom Pick 1',
      'Custom Pick 2',
      'Spell Explosion',
      'Dropping Pick'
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
      wbInteger('No Alarm', itU32, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 2])
      .SetSummaryPrefixSuffixOnValue(2, '{No Alarm: ', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpTeleport in DefineOptions.Collapse),

    {--- Map Data ---}
    wbRStruct('Map Marker', [
      wbEmpty(XMRK, 'Map Marker Data'),
      wbInteger(FNAM, 'Flags', itU8, wbFlags([
        {0x01} 'Visible',
        {0x02} 'Can Travel To',
        {0x04} '"Show All" Hidden'
      ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFULLReq,
      wbStruct(TNAM, '', [
        wbInteger('Type', itU8, wbEnum([
          'None',
          'City',
          'Settlement',
          'Encampment',
          'Natural Landmark',
          'Cave',
          'Factory',
          'Monument',
          'Military',
          'Office',
          'Town Ruins',
          'Urban Ruins',
          'Sewer Ruins',
          'Metro',
          'Vault'
        ])),
        wbUnused(1)
      ], cpNormal, True)
        .SetSummaryKeyOnValue([0])
        .IncludeFlagOnValue(dfSummaryMembersNoName),
      wbFormIDCk(WMI1, 'Reputation', [REPU])
    ]).SetSummaryKey([2, 3, 1, 4])
      .SetSummaryMemberPrefixSuffix(3, '(', ')')
      .SetSummaryMemberPrefixSuffix(1, '{', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpMapMarker in DefineOptions.Collapse),

    {--- Audio Data ---}
    wbRStruct('Audio Data', [
      wbEmpty(MMRK, 'Audio Marker'),
      wbString(FULL, 'Audio Marker Location Name'),
      wbFormIDCk(CNAM, 'Audio Location', [ALOC]).IncludeFlag(dfSummaryNoName),
      wbInteger(BNAM, 'Flags', itU32, wbFlags(['Use Controller Values'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat(MNAM, 'Layer 2 Trigger %', cpNormal, True, 100),
      wbFloat(NNAM, 'Layer 3 Trigger %', cpNormal, True, 100)
    ]).SetSummaryKey([1, 2, 4, 5, 3])
      .SetSummaryMemberPrefixSuffix(1, '"', '"')
      .SetSummaryMemberPrefixSuffix(3, '{', '}')
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    wbInteger(XSRF, 'Special Rendering Flags', itU32,
      wbFlags(wbSparseFlags([
        1, 'Imposter',
        2, 'Use Full Shader in LOD'
      ], True))
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbByteArray(XSRD, 'Special Rendering Data', 4),

    {--- X Target Data ---}
    wbFormIDCk(XTRG, 'Target', [REFR, ACRE, ACHR, PGRE, PMIS, PBEA], True),

    {--- Leveled Actor ----}
    wbXLCM,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbEmbeddedScriptReq,
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal, True)
    ])
      .SetToStr(wbIdleScriptTopicToStr)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Radio ---}
    wbStruct(XRDO, 'Radio Data', [
      wbFloat('Range Radius'),
      wbInteger('Broadcast Range Type', itU32, wbEnum([
        'Radius',
        'Everywhere',
        'Worldspace and Linked Interiors',
        'Linked Interiors',
        'Current Cell Only'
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
      wbInteger('Flags', itU8, wbFlags(['', '', 'Leveled Lock'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbUnknown(8)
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
      wbFormIDCk(XAMT, 'Type', [AMMO], False, cpNormal, True),
      wbInteger(XAMC, 'Count', itS32, nil, cpNormal, True)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(1, '', 'x')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    {--- Reflected By / Refracted By ---}
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [REFR]),
        wbInteger('Type', itU32, wbFlags([
          'Reflection',
          'Refraction'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).SetSummaryName('References'),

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

    wbStringKC(XATO, 'Activation Prompt'),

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
    wbByteColors(RCLR, 'Map Color'),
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
            7, 'Sound',
            8, 'Imposter'
          ])
        ),
        wbInteger('Override', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
        wbInteger('Priority', itU8),
        wbUnknown(2)
      ]).SetSummaryKeyOnValue([0, 2, 1])
        .SetSummaryPrefixSuffixOnValue(2, '(priority ', ')')
        .SetSummaryPrefixSuffixOnValue(1, '{Override: ', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        .SetRequired,

      {followed by one of these: }

      {--- Objects ---}
      wbArray(RDOT, 'Objects', wbStruct('Object', [
        wbFormIDCk('Object', [TREE, STAT, LTEX]).IncludeFlag(dfSummaryNoName),
        wbInteger('Parent Index', itU16, wbHideFFFF),
        wbUnused(2),
        wbFloat('Density'),
        wbInteger('Clustering', itU8),
        wbInteger('Min Slope', itU8),
        wbInteger('Max Slope', itU8),
        wbInteger('Flags', itU8, wbFlags([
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
        ]).SetToStr(wbVec3ToStr).IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse),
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
      wbFormIDCk(RDSI, 'Incidental MediaSet', [MSET]).SetDontShow(wbREGNSoundDontShow),
      wbRArray('Battle MediaSets',
        wbFormIDCk(RDSB, 'Battle MediaSet', [MSET])
      ).SetDontShow(wbREGNSoundDontShow),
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
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetDontShow(wbREGNWeatherDontShow),

      {--- Imposter ---}
      wbArrayS(RDID, 'Imposters',
        wbFormIDCk('Imposter', [REFR])
      ).SetDontShow(wbREGNImposterDontShow)
    ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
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
    wbInteger(RNAM, 'Random Chance %', itU8),
    wbRUnion('Sound Data', [
      wbStruct(SNDD, 'Sound Data', [
        wbInteger('Minimum Attenuation Distance', itU8, wbMul(5)),
        wbInteger('Maximum Attenuation Distance', itU8, wbMul(100)),
        wbInteger('Frequency Adjustment %', itS8),
        wbUnused(1),
        wbInteger('Flags', itU32, wbFlags([
          {0x0001} 'Random Frequency Shift',
          {0x0002} 'Play At Random',
          {0x0004} 'Environment Ignored',
          {0x0008} 'Random Location',
          {0x0010} 'Loop',
          {0x0020} 'Menu Sound',
          {0x0040} '2D',
          {0x0080} '360 LFE',
          {0x0100} 'Dialogue Sound',
          {0x0200} 'Envelope Fast',
          {0x0400} 'Envelope Slow',
          {0x0800} '2D Radius',
          {0x1000} 'Mute When Submerged',
          {0x2000} 'Start at Random Position'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Static attenuation cdB', itS16),
        wbInteger('Stop time ', itU8, wbAlocTime),
        wbInteger('Start time ', itU8, wbAlocTime),
        wbArray('Attenuation Curve', wbInteger('Point', itS16), 5).SetSummaryPassthroughMaxCount(5),
        wbInteger('Reverb Attenuation Control', itS16),
        wbInteger('Priority', itS32),
        wbStruct('Loop Points', [
          wbInteger('Begin', itS32),
          wbInteger('End', itS32)
        ]).SetSummaryKey([0, 1])
          .SetSummaryDelimiter(' to ')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)

      ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 5, 6, 7, 9, 10, 8, 11, 4])
        .SetSummaryPrefixSuffixOnValue(6, 'Stop time ', '')
        .SetSummaryPrefixSuffixOnValue(7, 'Start time ', '')
        .SetSummaryPrefixSuffixOnValue(8, 'Curve (', ')')
        .SetSummaryPrefixSuffixOnValue(4, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
      wbStruct(SNDX, 'Sound Data', [
        wbInteger('Minimum attenuation distance', itU8, wbMul(5)),
        wbInteger('Maximum attenuation distance', itU8, wbMul(100)),
        wbInteger('Frequency adjustment %', itS8),
        wbUnused(1),
        wbInteger('Flags', itU32, wbFlags([
          {0x0001} 'Random Frequency Shift',
          {0x0002} 'Play At Random',
          {0x0004} 'Environment Ignored',
          {0x0008} 'Random Location',
          {0x0010} 'Loop',
          {0x0020} 'Menu Sound',
          {0x0040} '2D',
          {0x0080} '360 LFE',
          {0x0100} 'Dialogue Sound',
          {0x0200} 'Envelope Fast',
          {0x0400} 'Envelope Slow',
          {0x0800} '2D Radius',
          {0x1000} 'Mute When Submerged'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Static attenuation cdB', itS16),
        wbInteger('Stop time ', itU8),
        wbInteger('Start time ', itU8)
      ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 5, 6, 7, 4])
        .SetSummaryPrefixSuffixOnValue(6, 'Stop time ', '')
        .SetSummaryPrefixSuffixOnValue(7, 'Start time ', '')
        .SetSummaryPrefixSuffixOnValue(4, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    ], [], cpNormal, True),
    wbArray(ANAM, 'Attenuation Curve',
      wbInteger('Point', itS16),
    5).SetDontShow(wbNeverShow),
    wbInteger(GNAM, 'Reverb Attenuation Control', itS16).SetDontShow(wbNeverShow),
    wbInteger(HNAM, 'Priority', itS32).SetDontShow(wbNeverShow)
  ]).SetSummaryKey([2])
    .SetAfterLoad(wbSOUNAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SPEL, 'Actor Effect', [
    wbEDIDReq,
    wbFULL,
    wbStruct(SPIT, '', [
      wbInteger('Type', itU32, wbEnum([
        {0} 'Actor Effect',
        {1} 'Disease',
        {2} 'Power',
        {3} 'Lesser Power',
        {4} 'Ability',
        {5} 'Poison',
        {6} '',
        {7} '',
        {8} '',
        {9} '',
       {10} 'Addiction'
      ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Cost (Unused)', itU32),
      wbInteger('Level (Unused)', itU32, wbEnum([
        {0} 'Unused'
      ])),
      wbInteger('Flags', itU8, wbFlags([
        {0x00000001} 'No Auto-Calc',
        {0x00000002} 'Immune to Silence 1?',
        {0x00000004} 'PC Start Effect',
        {0x00000008} 'Immune to Silence 2?',
        {0x00000010} 'Area Effect Ignores LOS',
        {0x00000020} 'Script Effect Always Applies',
        {0x00000040} 'Disable Absorb/Reflect',
        {0x00000080} 'Force Touch Explode'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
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
    wbGenericModel,
    wbInteger(BRUS, 'Passthrough Sound', itS8, wbEnum([
      'BushA',
      'BushB',
      'BushC',
      'BushD',
      'BushE',
      'BushF',
      'BushG',
      'BushH',
      'BushI',
      'BushJ'
    ], [
      -1, 'NONE',
      11, 'Unknown 11'
    ])),
    wbFormIDCk(RNAM, 'Sound - Looping/Random', [SOUN])
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(TES4, 'Main File Header',
    wbFlags(wbFlagsList([
      0, 'ESM',
      4, 'Optimized',
      8, wb<string>.Iff(gcLightPlugins in Capabilities, 'ESL', ''),
      9, wb<string>.Iff(gcUpdatePlugins in Capabilities, 'Update', '')
    ])), [
    wbHEDR,
    wbByteArray(OFST, 'Unknown', 0, cpIgnore),
    wbByteArray(DELE, 'Unknown', 0, cpIgnore),
    wbString(CNAM, 'Author', 0, cpTranslate, True),
    wbString(SNAM, 'Description', 0, cpTranslate),
    wbRArray('Master Files', wbRStruct('Master File', [
      wbStringForward(MAST, 'FileName', 0, cpNormal, True),
      wbByteArray(DATA, 'Unused', 8, cpIgnore, True)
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
    wbFormID(PLYR, 'Player', cpNormal, True).SetDefaultNativeValue($7)
  ]).IncludeFlag(dfInternalEditOnly);

  RegisterRecordDef(TREE, 'Tree',
    wbFlags(wbFlagsList([
      6, 'Has Tree LOD'
    ])), [
    wbEDIDReq,
    wbObjectBounds,
    wbGenericModel(True),
    wbICONReq,
    wbDEST,
    wbArrayS(SNAM, 'SpeedTree Seeds', wbInteger('SpeedTree Seed', itU32), 0, cpNormal, True),
    wbStruct(CNAM, 'Tree Data', [
      wbFloat('Leaf Curvature'),
      wbFloat('Minimum Leaf Angle'),
      wbFloat('Maximum Leaf Angle'),
      wbFloat('Branch Dimming Value'),
      wbFloat('Leaf Dimming Value'),
      wbInteger('Shadow Radius', itS32),
      wbFloat('Rock Speed'),
      wbFloat('Rustle Speed')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(BNAM, 'Billboard Dimensions', [
      wbFloat('Width'),
      wbFloat('Height')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IMOD, 'Item Mod', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbDESC,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(ALOC, 'Media Location Controller', [
    wbEDIDReq,
    wbFULL,
    wbByteArray(NAM1, 'Flags and Enums, messily combined'),
    wbUnknown(NAM2),
    wbUnknown(NAM3),
    wbFloat(NAM4, 'Location Delay'),
    wbInteger(NAM5, 'Day Start', itU32, wbAlocTime),
    wbInteger(NAM6, 'Night Start', itU32, wbAlocTime),
    wbFloat(NAM7, 'Retrigger Delay'),
    wbRArrayS('Neutral Sets',
      wbFormIDCk(HNAM, 'Media Set', [MSET])
    ),
    wbRArrayS('Ally Sets',
      wbFormIDCk(ZNAM, 'Media Set', [MSET])
    ),
    wbRArrayS('Friend Sets',
      wbFormIDCk(XNAM, 'Media Set', [MSET])
    ),
    wbRArrayS('Enemy Sets',
      wbFormIDCk(YNAM, 'Media Set', [MSET])
    ),
    wbRArrayS('Location Sets',
      wbFormIDCk(LNAM, 'Media Set', [MSET])
    ),
    wbRArrayS('Battle Sets',
      wbFormIDCk(GNAM, 'Media Set', [MSET])
    ),
    wbFormIDCk(RNAM, 'Conditional Faction', [FACT]),
    wbUnknown(FNAM)
  ]);

  RegisterRecordDef(MSET, 'Media Set', [
    wbEDIDReq,
    wbFULL,
    wbInteger(NAM1, 'Type', itU32, wbEnum([
      'Battle Set',
      'Location Set',
      'Dungeon Set',
      'Incidental Set'
    ], [
      -1, 'No Set'
    ])),
    wbString(NAM2, 'Loop (B) / Battle (D) / Day Outer (L)'),
    wbString(NAM3, 'Explore (D) / Day Middle (L)'),
    wbString(NAM4, 'Suspense (D) / Day Inner (L)'),
    wbString(NAM5, 'Night Outer (L)'),
    wbString(NAM6, 'Night Middle (L)'),
    wbString(NAM7, 'Night Inner (L)'),
    wbFloat(NAM8, 'Loop dB (B) / Battle dB (D) / Day Outer dB (L)'),
    wbFloat(NAM9, 'Explore dB (D) / Day Middle dB (L)'),
    wbFloat(NAM0, 'Suspense dB (D) / Day Inner dB (L)'),
    wbFloat(ANAM, 'Night Outer dB (L)'),
    wbFloat(BNAM, 'Night Middle dB (L)'),
    wbFloat(CNAM, 'Night Inner dB (L)'),
    wbFloat(JNAM, 'Day Outer Boundary % (L)'),
    wbFloat(KNAM, 'Day Middle Boundary % (L)'),
    wbFloat(LNAM, 'Day Inner Boundary % (L)'),
    wbFloat(MNAM, 'Night Outer Boundary % (L)'),
    wbFloat(NNAM, 'Night Middle Boundary % (L)'),
    wbFloat(ONAM, 'Night Inner Boundary % (L)'),
    wbInteger(PNAM, 'Enable Flags', itU8,
      wbFlags(wbSparseFlags([
        0, 'Day Outer',
        1, 'Day Middle',
        2, 'Day Inner',
        3, 'Night Outer',
        4, 'Night Middle',
        5, 'Night Inner',
        6, 'Unknown 6',
        7, 'Unknown 7'
    ]))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFloat(DNAM, 'Wait Time (B) / Minimum Time On (D,L) / Daytime Min (I)'),
    wbFloat(ENAM, 'Loop Fade Out (B) / Looping/Random Crossfade Overlap (D,L) / Nighttime Min (I)'),
    wbFloat(FNAM, 'Recovery Time (B) / Layer Crossfade Time (D,L) / Daytime Max (I)'),
    wbFloat(GNAM, 'Nighttime Max (I)'),
    wbFormIDCk(HNAM, 'Intro (B,D) / Daytime (I)', [SOUN]),
    wbFormIDCk(INAM, 'Outro (B,D) / Nighttime (I)', [SOUN]),
    wbUnknown(DATA)
  ]);

  RegisterRecordDef(AMEF, 'Ammo Effect', [
    wbEDIDReq,
    wbFULL,
    wbStruct(DATA, 'Data', [
      wbInteger('Type', itU32, wbEnum([
        'Damage Mod',
        'DR Mod',
        'DT Mod',
        'Spread Mod',
        'Weapon Condition Mod',
        'Fatigue Mod'
      ])),
      wbInteger('Operation', itU32, wbEnum([
        'Add',
        'Multiply',
        'Subtract'
      ])),
      wbFloat('Value')
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(0, '', ':')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(CCRD, 'Caravan Card', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbSCRI,
    wbYNAM,
    wbZNAM,
    wbRStruct('High Res Image', [
      wbString(TX00, 'Face'),
      wbString(TX01, 'Back')
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbRStruct('Card', [
      wbInteger(INTV, 'Suit', itU32, wbEnum([
        '',
        'Hearts',
        'Spades',
        'Diamonds',
        'Clubs',
        'Joker'
      ])),
      wbInteger(INTV, 'Value', itU32, wbEnum([
        '',
        'Ace',
        '2',
        '3',
        '4',
        '5',
        '6',
        '7',
        '8',
        '9',
        '10',
        '',
        'Jack',
        'Queen',
        'King',
        'Joker'
      ]))
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbInteger(DATA, 'Value', itU32)
  ]);

  RegisterRecordDef(CDCK, 'Caravan Deck', [
    wbEDIDReq,
    wbFULL,
    wbRArrayS('Cards',
      wbFormIDCk(CARD, 'Card', [CCRD])
    ),
    wbInteger(DATA, 'Count (broken)', itU32)
  ]);

  RegisterRecordDef(CHAL, 'Challenge', [
    wbEDIDReq,
    wbFULL,
    wbICON,
    wbSCRI,
    wbDESC,
    wbStruct(DATA, 'Data', [
      wbInteger('Type', itU32,
        wbEnum([
        {0}  'Kill from a Form List',
        {1}  'Kill a specific FormID',
        {2}  'Kill any in a category',
        {3}  'Hit an Enemy',
        {4}  'Discover a Map Marker',
        {5}  'Use an Item',
        {6}  'Acquire an Item',
        {7}  'Use a Skill',
        {8}  'Do Damage',
        {9}  'Use an Item from a List',
        {10} 'Acquire an Item from a List',
        {11} 'Miscellaneous Stat',
        {12} 'Craft Using an Item',
        {13} 'Scripted Challenge'
        ])
      ).IncludeFlag(dfSummaryNoName)
       .SetAfterSet(wbCHALTypeAfterSet),
      wbInteger('Threshold', itU32),
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Start Disabled',
        {1} 'Recurring',
        {2} 'Show Zero Progress'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Interval', itU32),
      wbUnion('Value 1', wbCHALValue1Decider, [
      {0} wbUnused(2),
      {1} wbInteger('Body Part', itU16,
            wbEnum([
            {0} 'None',
            {1} 'Head',
            {2} 'Chest',
            {3} 'Left Arm',
            {4} 'Right Arm',
            {5} 'Legs',
            {6} 'Weapon'
            ])),
      {2} wbInteger('Skill Result', itU16,
            wbEnum([
            {0} 'None',
            {1} 'Success',
            {2} 'Failure'
            ])),
      {3} wbInteger('Misc Stat', itU16, wbMiscStatEnum)
      ]),
      wbUnion('Value 2', wbCHALValue2Decider, [
      {0} wbUnused(2),
      {1} wbInteger('Weapon Actor Value', itU16,
            wbEnum([], [
            0,  'None',
            1,  'Confidence',
            2,  'Energy',
            3,  'Responsibility',
            4,  'Mood',
            5,  'Strength',
            6,  'Perception',
            7,  'Endurance',
            8,  'Charisma',
            9,  'Intelligence',
            10, 'Agility',
            11, 'Luck',
            12, 'Action Points',
            13, 'Carry Weight',
            14, 'Critical Chance',
            15, 'Heal Rate',
            16, 'Health',
            17, 'Melee Damage',
            18, 'Damage Resistance',
            19, 'Poison Resistance',
            20, 'Rad Resistance',
            21, 'Speed Multiplier',
            22, 'Fatigue',
            23, 'Karma',
            24, 'XP',
            25, 'Perception Condition',
            26, 'Endurance Condition',
            27, 'Left Attack Condition',
            28, 'Right Attack Condition',
            29, 'Left Mobility Condition',
            30, 'Right Mobility Condition',
            31, 'Brain Condition',
            32, 'Barter',
            34, 'Energy Weapons',
            35, 'Explosives',
            36, 'Lockpick',
            37, 'Medicine',
            38, 'Melee Weapons',
            39, 'Repair',
            40, 'Science',
            41, 'Guns',
            42, 'Sneak',
            43, 'Speech',
            44, 'Survival',
            45, 'Unarmed',
            46, 'Inventory Weight',
            47, 'Paralysis',
            48, 'Invisibility',
            49, 'Chameleon',
            50, 'Night Eye',
            51, 'Turbo',
            52, 'Fire Resistance',
            53, 'Water Breathing',
            54, 'Rad Level',
            55, 'Bloody Mess',
            56, 'Unarmed Damage',
            57, 'Assistance',
            58, 'Electric Resistance',
            59, 'Frost Resistance',
            60, 'Energy Resistance',
            61, 'EMP Resistance',
            62, 'Variable01',
            63, 'Variable02',
            64, 'Variable03',
            65, 'Variable04',
            66, 'Variable05',
            67, 'Variable06',
            68, 'Variable07',
            69, 'Variable08',
            70, 'Variable09',
            71, 'Variable10',
            72, 'Ignore Crippled Limbs',
            73, 'Dehydration',
            74, 'Hunger',
            75, 'Sleep Deprivation',
            76, 'Damage Threshold'
            ])),
      {2} wbInteger('Creature Type', itU16,
            wbEnum([
            {0} 'None',
            {1} 'Animal',
            {2} 'Mutated Animal',
            {3} 'Mutated Insect',
            {4} 'Abomination',
            {5} 'Super Mutant',
            {6} 'Feral Ghoul',
            {7} 'Robot',
            {8} 'Giant'
            ])),
      {3} wbInteger('Type of Hit', itU16,
            wbEnum([
            {0} 'None',
            {1} 'Critical Hit',
            {2} 'Knockdown',
            {3} 'Cripple Limb'
            ])),
      {4} wbInteger('Difficulty', itU16,
            wbEnum([
            {0} 'None',
            {1} 'Very Easy',
            {2} 'Easy',
            {3} 'Average',
            {4} 'Hard',
            {5} 'Very Hard'
            ]))
      ]),
      wbUnion('Value 3', wbCHALValue3Decider, [
      {0} wbUnused(2),
      {1} wbInteger('Weapon Category', itU16,
            wbEnum([
            {0}  'None',
            {1}  'Hand to Hand',
            {2}  'Melee (1 Hand)',
            {3}  'Melee (2 Hand)',
            {4}  'Pistol - Ballistic (1 Hand)',
            {5}  'Pistol - Energy (1 Hand)',
            {6}  'Rifle - Ballistic (2 Hand)',
            {7}  'Rifle - Automatic (2 Hand)',
            {8}  'Rifle - Energy (2 Hand)',
            {9}  'Handle (2 Hand)',
            {10} 'Launcher (2 Hand)',
            {11} 'Grenade Throw (1 Hand)',
            {12} 'Land Mine (1 Hand)',
            {13} 'Mine Drop (1 Hand)',
            {14} 'Thrown (1 Hand)'
          ]))
      ]),
      wbUnused(2)
    ]).SetSummaryKeyOnValue([0, 1, 3, 2])
      .SetSummaryPrefixSuffixOnValue(2, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbUnion(SNAM, 'Target / Item', wbCHALSNAMDecider, [
    {0} wbFormID('Unused'),
    {1} wbFormIDCk('Form List', [FLST]),
    {2} wbFormIDCk('Actor', [CREA,NPC_]),
    {3} wbFormIDCk('Map Marker', [REFR]),
    {4} wbFormIDCk('Ingestible', [ALCH]),
    {5} wbFormIDCk('Object', [ALCH,ARMO,IMOD,MISC,WEAP]),
    {6} wbFormIDCk('Creature', [CREA]),
    {7} wbFormIDCk('Object', [ALCH,CHIP,MISC])
    ]).SetDontShow(wbCHALSNAMDontShow),
    wbUnion(XNAM, 'Weapon / Location List', wbCHALXNAMDecider, [
    {0} wbFormID('Unused'),
    {1} wbFormIDCk('Weapon List', [FLST]),
    {2} wbFormIDCk('Location List', [FLST])
    ]).SetDontShow(wbCHALXNAMDontShow)
  ]);

  RegisterRecordDef(CHIP, 'Casino Chip', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbYNAM,
    wbZNAM
  ]);

  RegisterRecordDef(CMNY, 'Caravan Money', [
    wbEDIDReq,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbYNAM,
    wbZNAM,
    wbInteger(DATA, 'Absolute Value', itU32)
  ]);

  RegisterRecordDef(CSNO, 'Casino', [
    wbEDIDReq,
    wbFULL,
    wbStruct(DATA, 'Data', [
      wbFloat('Decks % Before Shuffle'),
      wbFloat('BlackJack Payout Ratio'),
      wbArray('Slot Reel Stops', wbInteger('Reel', itU32),[
        'Symbol 1',
        'Symbol 2',
        'Symbol 3',
        'Symbol 4',
        'Symbol 5',
        'Symbol 6',
        'Symbol W'
      ]),
      wbInteger('Number of Decks', itU32),
      wbInteger('Max Winnings', itU32),
      wbFormIDCk('Currency', [CHIP]),
      wbFormIDCk('Casino Winnings Quest', [QUST]),
      wbInteger('Flags', itU32, wbFlags([
        'Dealer Stay on Soft 17'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([3, 0, 1, 4, 5, 6, 7])
      .SetSummaryPrefixSuffixOnValue(7, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbRStruct('Casino Chip Models', [
      wbString(MODL, '$1 Chip'),
      wbString(MODL, '$5 Chip'),
      wbString(MODL, '$10 Chip'),
      wbString(MODL, '$25 Chip'),
      wbString(MODL, '$100 Chip'),
      wbString(MODL, '$500 Chip'),
      wbString(MODL, 'Roulette Chip')
    ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6])
      .IncludeFlag(dfSummaryMembersAsList),
    wbString(MODL, 'Slot Machine Model'),
    wbString(MOD2, 'Slot Machine Model (again?)'),
    wbString(MOD3, 'BlackJack Table Model'),
    wbString(MODT, 'BlackJack Table Model related'),
    wbString(MOD4, 'Roulette Table Model'),
    wbRStruct('Slot Reel Textures', [
      wbString(ICON, 'Symbol 1'),
      wbString(ICON, 'Symbol 2'),
      wbString(ICON, 'Symbol 3'),
      wbString(ICON, 'Symbol 4'),
      wbString(ICON, 'Symbol 5'),
      wbString(ICON, 'Symbol 6'),
      wbString(ICON, 'Symbol W')
    ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6])
      .IncludeFlag(dfSummaryMembersAsList),
      wbRStruct('BlackJack Decks', [
      wbString(ICO2, 'Deck 1'),
      wbString(ICO2, 'Deck 2'),
      wbString(ICO2, 'Deck 3'),
      wbString(ICO2, 'Deck 4')
    ]).SetSummaryKey([0, 1, 2, 3])
      .IncludeFlag(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(DEHY, 'Dehydration Stage', [
    wbEDIDReq,
    wbStruct(DATA, '', [
      wbInteger('Trigger Threshold', itU32),
      wbFormIDCk('Actor Effect', [SPEL])
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(HUNG, 'Hunger Stage', [
    wbEDIDReq,
    wbStruct(DATA, '', [
      wbInteger('Trigger Threshold', itU32),
      wbFormIDCk('Actor Effect', [SPEL])
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(LSCT, 'Load Screen Type', [
    wbEDIDReq,
    wbStruct(DATA, 'Data', [
      wbInteger('Type', itU32, wbEnum([
        'None',
        'XP Progress',
        'Objective',
        'Tip',
        'Stats'
      ])),
      wbStruct('Data 1', [
        wbInteger('X', itU32),
        wbInteger('Y', itU32),
        wbInteger('Width', itU32),
        wbInteger('Height', itU32),
        wbFloatAngle('Orientation', cpNormal, True),
        wbInteger('Font', itU32, wbEnum([
          '',
          '2',
          '3',
          '4',
          '5',
          '6',
          '7',
          '8'
        ])),
        wbStruct('Font Color', [
          wbFloat('R'),
          wbFloat('G'),
          wbFloat('B')
        ]).SetSummaryKey([0, 1, 2])
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        wbInteger('Font', itU32, wbEnum([
          '',
          'Left',
          'Center',
          '',
          'Right'
        ]))
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 7, 6])
        .SetSummaryMemberPrefixSuffix(7, 'Alignment ', '')
        .SetSummaryMemberPrefixSuffix(6, 'Font Color (', ')')
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbByteArray('Unknown', 20),
      wbStruct('Data 2', [
        wbInteger('Font', itU32, wbEnum([
          '',
          '2',
          '3',
          '4',
          '5',
          '6',
          '7',
          '8'
        ])),
        wbStruct('Font Color', [
          wbFloat('R'),
          wbFloat('G'),
          wbFloat('B')
        ]).SetSummaryKey([0, 1, 2])
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        wbByteArray('', 4),
        wbInteger('Stats', itU32, wbEnum([
          '',
          '2',
          '3',
          '4',
          '5',
          '6',
          '7',
          '8'
        ]))
      ]).SetSummaryKey([0, 3, 1])
        .SetSummaryMemberPrefixSuffix(1, 'Font Color (', ')')
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
  ]);

  RegisterRecordDef(RCCT, 'Recipe Category', [
    wbEDIDReq,
    wbFULL,
    wbSubRecord(DATA, 'Subcategory', wbInteger('', itU8, wbBoolEnum).AddOverlay(wbReadAs(wbReadLowestBit))).SetAfterLoad(wbRecipeCategoryDataAfterLoad)
  ]);

  wbIngredient :=
    wbRStruct('Ingredient', [
      wbFormIDCk(RCIL, 'Item', [ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, NOTE, IMOD, CMNY, CCRD, CHIP, LIGH], False, cpNormal, True),
      wbInteger(RCQY, 'Quantity', itU32, nil, cpNormal, True)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(1, '', 'x')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse);

  wbOutput :=
    wbRStruct('Output', [
      wbFormIDCk(RCOD, 'Item', [ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, NOTE, IMOD, CMNY, CCRD, CHIP, LIGH], False, cpNormal, True),
      wbInteger(RCQY, 'Quantity', itU32, nil, cpNormal, True)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(1, '', 'x')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse);

  RegisterRecordDef(RCPE, 'Recipe', [
    wbEDIDReq,
    wbFULL,
    wbConditions,
    wbStruct(DATA, 'Data', [
      wbInteger('Skill', itS32, ActorValueEnum),
      wbInteger('Level', itU32),
      wbFormIDCk('Category', [RCCT, NULL]).IncludeFlag(dfSummaryExcludeNULL),   // Some of DeadMoney are NULL
      wbFormIDCk('Sub-Category', [RCCT]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbRArray('Ingredients', wbIngredient),
    wbRArray('Outputs', wbOutput)
  ]);

  RegisterRecordDef(REPU, 'Reputation', [
    wbEDIDReq,
    wbFULL,
    wbICON,
    wbFloat(DATA, 'Value')
  ]);

  RegisterRecordDef(SLPD, 'Sleep Deprivation Stage', [
    wbEDIDReq,
    wbStruct(DATA, '', [
      wbInteger('Trigger Threshold', itU32),
      wbFormIDCk('Actor Effect', [SPEL])
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(WATR, 'Water', [
    wbEDIDReq,
    wbFULL,
    wbString(NNAM, 'Noise Map', 0, cpNormal, True),
    wbInteger(ANAM, 'Opacity', itU8, nil, cpNormal, True),
    wbInteger(FNAM, 'Flags', itU8, wbFlags([
      {0}'Causes Damage',
      {1}'Reflective'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbString(MNAM, 'Material ID', 0, cpNormal, True),
    wbFormIDCk(SNAM, 'Sound', [SOUN]),
    wbFormIDCk(XNAM, 'Actor Effect', [SPEL]),
    wbInteger(DATA, 'Damage', itU16)
      .SetSizeMatch
      .SetRequired,
    wbRUnion('Visual Data', [
      wbStruct(DNAM, 'Visual Data', [
        wbFloat('Unknown'),
        wbFloat('Unknown'),
        wbFloat('Unknown'),
        wbFloat('Unknown'),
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
        wbFloat('Noise Properties - Noise Layer One - Amplitude Scale'),
        wbFloat('Noise Properties - Noise Layer Two - Amplitude Scale'),
        wbFloat('Noise Properties - Noise Layer Three - Amplitude Scale')
      ]).SetOptionalFrom(46)
        .SetSummaryKeyOnValue([10, 11, 12])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .SetRequired,
      wbStruct(DATA, 'Visual Data', [
        wbFloat('Unknown'),
        wbFloat('Unknown'),
        wbFloat('Unknown'),
        wbFloat('Unknown'),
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
        wbEmpty('Noise Properties - Noise Layer One - Amplitude Scale'),
        wbEmpty('Noise Properties - Noise Layer Two - Amplitude Scale'),
        wbEmpty('Noise Properties - Noise Layer Three - Amplitude Scale'),
        wbInteger('Damage (Old Format)', itU16)
      ], cpNormal, True)
    ], [], cpNormal, True),
    wbStruct(GNAM, 'Related Waters (Unused)', [
      wbFormIDCk('Daytime', [WATR, NULL]),
      wbFormIDCk('Nighttime', [WATR, NULL]),
      wbFormIDCk('Underwater', [WATR, NULL])
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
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
    wbTexturedModel('Shell Casing Model', [MOD2, MO2T], [wbMO2S, nil]),
    wbTexturedModel('Scope Model', [MOD3, MO3T], [wbMO3S, nil]),
    wbFormIDCK(EFSD, 'Scope Effect', [EFSH]),
    wbTexturedModel('World Model', [MOD4, MO4T], [wbMO4S, nil]),
    wbString(MWD1, 'Model - Mod 1'),
    wbString(MWD2, 'Model - Mod 2'),
    wbString(MWD3, 'Model - Mod 1 and 2'),
    wbString(MWD4, 'Model - Mod 3'),
    wbString(MWD5, 'Model - Mod 1 and 3'),
    wbString(MWD6, 'Model - Mod 2 and 3'),
    wbString(MWD7, 'Model - Mod 1, 2 and 3'),
    {wbRStruct( 'Model with Mods', [
      wbString(MWD1, 'Mod 1'),
      wbString(MWD2, 'Mod 2'),
      wbString(MWD3, 'Mod 1 and 2'),
      wbString(MWD4, 'Mod 3'),
      wbString(MWD5, 'Mod 1 and 3'),
      wbString(MWD6, 'Mod 2 and 3'),
      wbString(MWD7, 'Mod 1, 2 and 3')
    ], [], cpNormal, False, nil, True),}

    wbString(VANM, 'VATS Attack Name', 0, cpTranslate),
    wbString(NNAM, 'Embedded Weapon Node'),

    wbFormIDCk(INAM, 'Impact DataSet', [IPDS]),
    wbFormIDCk(WNAM, '1st Person Model', [STAT]),
    wbFormIDCk(WNM1, '1st Person Model - Mod 1', [STAT]),
    wbFormIDCk(WNM2, '1st Person Model - Mod 2', [STAT]),
    wbFormIDCk(WNM3, '1st Person Model - Mod 1 and 2', [STAT]),
    wbFormIDCk(WNM4, '1st Person Model - Mod 3', [STAT]),
    wbFormIDCk(WNM5, '1st Person Model - Mod 1 and 3', [STAT]),
    wbFormIDCk(WNM6, '1st Person Model - Mod 2 and 3', [STAT]),
    wbFormIDCk(WNM7, '1st Person Model - Mod 1, 2 and 3', [STAT]),
    {wbRStruct('1st Person Models with Mods', [
      wbFormIDCk(WNM1, 'Mod 1', [STAT]),
      wbFormIDCk(WNM2, 'Mod 2', [STAT]),
      wbFormIDCk(WNM3, 'Mod 1 and 2', [STAT]),
      wbFormIDCk(WNM4, 'Mod 3', [STAT]),
      wbFormIDCk(WNM5, 'Mod 1 and 3', [STAT]),
      wbFormIDCk(WNM6, 'Mod 2 and 3', [STAT]),
      wbFormIDCk(WNM7, 'Mod 1, 2 and 3', [STAT])
    ], [], cpNormal, False, nil, True),}
    wbFormIDCk(WMI1, 'Weapon Mod 1', [IMOD]),
    wbFormIDCk(WMI2, 'Weapon Mod 2', [IMOD]),
    wbFormIDCk(WMI3, 'Weapon Mod 3', [IMOD]),
    {wbRStruct('Weapon Mods', [
      wbFormIDCk(WMI1, 'Mod 1', [IMOD]),
      wbFormIDCk(WMI2, 'Mod 2', [IMOD]),
      wbFormIDCk(WMI3, 'Mod 3', [IMOD])
    ], [], cpNormal, False, nil, True),}
    wbRStruct('Sound - Gun', [
      wbFormIDCk(SNAM, 'Shoot 3D', [SOUN]),
      wbFormIDCk(SNAM, 'Shoot Dist', [SOUN])
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    //wbFormIDCk(SNAM, 'Sound - Gun - Shoot 3D', [SOUN]),
    //wbFormIDCk(SNAM, 'Sound - Gun - Shoot Dist', [SOUN]),
    wbFormIDCk(XNAM, 'Sound - Gun - Shoot 2D', [SOUN]),
    wbFormIDCk(NAM7, 'Sound - Gun - Shoot 3D Looping', [SOUN]),
    wbFormIDCk(TNAM, 'Sound - Melee - Swing / Gun - No Ammo', [SOUN]),
    wbFormIDCk(NAM6, 'Sound - Block', [SOUN]),
    wbFormIDCk(UNAM, 'Sound - Idle', [SOUN]),
    wbFormIDCk(NAM9, 'Sound - Equip', [SOUN]),
    wbFormIDCk(NAM8, 'Sound - Unequip', [SOUN]),
    wbRStruct('Sound - Mod 1', [
      wbFormIDCk(WMS1, 'Shoot 3D', [SOUN]),
      wbFormIDCk(WMS1, 'Shoot Dist', [SOUN])
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    //wbFormIDCk(WMS1, 'Sound - Mod 1 - Shoot 3D', [SOUN]),
    //wbFormIDCk(WMS1, 'Sound - Mod 1 - Shoot Dist', [SOUN]),
    wbFormIDCk(WMS2, 'Sound - Mod 1 - Shoot 2D', [SOUN]),
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbInteger('Health', itS32),
      wbFloat('Weight'),
      wbInteger('Base Damage', itS16),
      wbInteger('Clip Size', itU8)
    ], cpNormal, True).SetSummaryKeyOnValue([3, 4, 0, 2, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(DNAM, '', [
      {00} wbInteger('Animation Type', itU32, wbWeaponAnimTypeEnum).IncludeFlag(dfSummaryNoName),
      {04} wbFloat('Animation Multiplier'),
      {08} wbFloat('Reach'),
      {12} wbInteger('Flags 1', itU8, wbFlags([
        'Ignores Normal Weapon Resistance',
        'Is Automatic',
        'Has Scope',
        'Can''t Drop',
        'Hide Backpack',
        'Embedded Weapon',
        'Don''t Use 1st Person IS Animations',
        'Non-Playable'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {13} wbInteger('Grip Animation', itU8, wbEnum([
      ], [
        172, 'Unknown 172',
        230, 'HandGrip1',
        231, 'HandGrip2',
        232, 'HandGrip3',
        233, 'HandGrip4',
        234, 'HandGrip5',
        235, 'HandGrip6',
        255, 'DEFAULT'
      ])),
      {14} wbInteger('Ammo Use', itU8),
      {15} wbInteger('Reload Animation', itU8, wbReloadAnimEnum),
      {16} wbFloat('Min Spread'),
      {20} wbFloat('Spread'),
      {24} wbUnused(4),
      {28} wbFloat('Sight FOV'),
      {32} wbUnused(4),
      {36} wbFormIDCk('Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      {40} wbInteger('Base VATS To-Hit Chance', itU8),
      {41} wbInteger('Attack Animation', itU8, wbEnum([
           ], [
             26, 'AttackLeft',
             32, 'AttackRight',
             38, 'Attack3',
             44, 'Attack4',
             50, 'Attack5',
             56, 'Attack6',
             62, 'Attack7',
             68, 'Attack8',
             74, 'AttackLoop',
             80, 'AttackSpin',
             86, 'AttackSpin2',
            102, 'PlaceMine',
            108, 'PlaceMine2',
            114, 'AttackThrow',
            120, 'AttackThrow2',
            126, 'AttackThrow3',
            132, 'AttackThrow4',
            138, 'AttackThrow5',
            144, 'Attack9',
            150, 'AttackThrow6',
            156, 'AttackThrow7',
            162, 'AttackThrow8',
            255, 'DEFAULT'
           ])),
      {42} wbInteger('Projectile Count', itU8),
      {43} wbInteger('Embedded Weapon - Actor Value', itU8, wbEnum([
        {00} 'Perception',
        {01} 'Endurance',
        {02} 'Left Attack',
        {03} 'Right Attack',
        {04} 'Left Mobility',
        {05} 'Right Mobility',
        {06} 'Brain'
      ])),
      {44} wbFloat('Min Range'),
      {48} wbFloat('Max Range'),
      {52} wbInteger('On Hit', itU32, wbEnum([
        'Normal formula behavior',
        'Dismember Only',
        'Explode Only',
        'No Dismember/Explode'
      ])),
      {56} wbInteger('Flags 2', itU32, wbFlags([
        {0x00000001}'Player Only',
        {0x00000002}'NPCs Use Ammo',
        {0x00000004}'No Jam After Reload',
        {0x00000008}'Override - Action Points',
        {0x00000010}'Minor Crime',
        {0x00000020}'Range - Fixed',
        {0x00000040}'Not Used In Normal Combat',
        {0x00000080}'Override - Damage to Weapon Mult',
        {0x00000100}'Don''t Use 3rd Person IS Animations',
        {0x00000200}'Short Burst',
        {0x00000400}'Rumble Alternate',
        {0x00000800}'Long Burst',
        {0x00001000}'Scope has NightVision',
        {0x00002000}'Scope from Mod'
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
     {108} wbInteger('Rumble - Pattern', itU32, wbEnum([
       'Constant',
       'Square',
       'Triangle',
       'Sawtooth'
     ])),
     {112} wbFloat('Rumble - Wavelength'),
     {116} wbFloat('Limb Dmg Mult'),
     {120} wbInteger('Resist Type', itS32, ActorValueEnum),
     {124} wbFloat('Sight Usage'),
     {128} wbFloat('Semi-Automatic Fire Delay Min'),
     {132} wbFloat('Semi-Automatic Fire Delay Max'),
     wbFloat,
     wbInteger('Effect - Mod 1', itU32, wbModEffectEnum),
     wbInteger('Effect - Mod 2', itU32, wbModEffectEnum),
     wbInteger('Effect - Mod 3', itU32, wbModEffectEnum),
     wbFloat('Value A - Mod 1'),
     wbFloat('Value A - Mod 2'),
     wbFloat('Value A - Mod 3'),
     wbInteger('Power Attack Animation Override', itU32, wbEnum([
     ], [
        0, '0?',
       97, 'AttackCustom1Power',
       98, 'AttackCustom2Power',
       99, 'AttackCustom3Power',
      100, 'AttackCustom4Power',
      101, 'AttackCustom5Power',
      255, 'DEFAULT'
     ])),
     wbInteger('Strength Req', itU32),
     wbByteArray('Unknown', 1),
     wbInteger('Reload Animation - Mod', itU8, wbReloadAnimEnum),
     wbByteArray('Unknown', 2),
     wbFloat('Regen Rate'),
     wbFloat('Kill Impulse'),
     wbFloat('Value B - Mod 1'),
     wbFloat('Value B - Mod 2'),
     wbFloat('Value B - Mod 3'),
     wbFloat('Impulse Dist'),
     wbInteger('Skill Req', itU32)
    ]).SetOptionalFrom(36)
      .SetSummaryKeyOnValue([0, 32, 12, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,

   wbStruct(CRDT, 'Critical Data', [
      {00} wbInteger('Critical Damage', itU16),
      {09} wbUnused(2),
      {04} wbFloat('Crit % Mult'),
      {08} wbInteger('Flags', itU8, wbFlags([
        'On Death'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {09} wbUnused(3),
      {12} wbFormIDCk('Effect', [SPEL, NULL])
    ], cpNormal, True).SetSummaryKeyOnValue([0, 2, 5, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(VATS, 'VATS', [
      wbFormIDCk('Effect', [SPEL, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFloat('Skill'),
      wbFloat('Dam. Mult'),
      wbFloat('AP'),
      wbInteger('Silent', itU8, wbBoolEnum),
      wbInteger('Mod Required', itU8, wbBoolEnum),
      wbUnused(2)
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([3, 2, 1, 0, 4, 5])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbInteger(VNAM, 'Sound Level', itU32, wbSoundLevelEnum, cpNormal, True)
  ]).SetUnordered
    .SetAfterLoad(wbWEAPAfterLoad);

  RegisterRecordDef(WTHR, 'Weather', [
    wbEDIDReq,
    wbFormIDCk(_00_IAD, 'Sunrise Image Space Adapter', [IMAD]),
    wbFormIDCk(_01_IAD, 'Day Image Space Adapter', [IMAD]),
    wbFormIDCk(_02_IAD, 'Sunset Image Space Adapter', [IMAD]),
    wbFormIDCk(_03_IAD, 'Night Image Space Adapter', [IMAD]),
    wbFormIDCk(_04_IAD, 'High Noon Image Space Adapter', [IMAD]),
    wbFormIDCk(_05_IAD, 'Midnight Image Space Adapter', [IMAD]),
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
    wbUnused(INAM, 304, True),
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
        wbFlags(wbSparseFlags([
          0, 'Weather - Pleasant',
          1, 'Weather - Cloudy',
          2, 'Weather - Rainy',
          3, 'Weather - Snow'
        ], False, 4), True)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbWeatherLightningColor
    ]).SetSummaryKeyOnValue([10, 0, 2, 3, 4])
      .SetSummaryPrefixSuffixOnValue(10, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbWeatherSounds
  ]).SetSummaryKey([15])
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
    wbFormIDCk(INAM, 'Image Space', [IMGS])
      .SetDefaultNativeValue(353),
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
    wbString(NNAM, 'Canopy Shadow')
      .SetRequired,
    wbString(XNAM, 'Water Noise Texture')
      .SetRequired,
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
  AddGroupOrder(IMOD);
  AddGroupOrder(CHIP);
  AddGroupOrder(CCRD);
  AddGroupOrder(CMNY);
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
  //wbAddGroupOrder(IMOD);
  AddGroupOrder(REPU);
  //wbAddGroupOrder(PCBE);
  AddGroupOrder(RCPE);
  AddGroupOrder(RCCT);
  //wbAddGroupOrder(CHIP);
  AddGroupOrder(CSNO);
  AddGroupOrder(LSCT);
  AddGroupOrder(MSET);
  AddGroupOrder(ALOC);
  AddGroupOrder(CHAL);
  AddGroupOrder(AMEF);
  //wbAddGroupOrder(CCRD);
  //wbAddGroupOrder(CMNY);
  AddGroupOrder(CDCK);
  AddGroupOrder(DEHY);
  AddGroupOrder(HUNG);
  AddGroupOrder(SLPD);
  gdNexusModsUrl := 'https://www.nexusmods.com/newvegas/mods/34703';
  gdLODGenNexusModsUrl := 'https://www.nexusmods.com/newvegas/mods/58562';
  gdHEDRVersion := 1.34;
  gdDefaultFormVersion := 15;
  gdDefaultLandTexture := 'LDirtWasteland01';
  gdLightFlag := $00000100;
  gdUpdateFlag := $00000200;
end;

initialization
  wbRegisterGameDef([gmFNV], TwbGameDefFNV);
end.

