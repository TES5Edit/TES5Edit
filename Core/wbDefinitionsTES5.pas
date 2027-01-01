{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbDefinitionsTES5;

{$I wbDefines.inc}

interface

uses
  wbDefinitionsCommon,
  wbInterface;

type
  TwbGameDefTES5 = class(TwbGameDefCommon)
  private
    wbBipedObjectFlags: IwbFlagsDef;
    wbPKDTInterruptFlags: IwbFlagsDef;

    wbPlayerActionEnum: IwbEnumDef;
    wbArmorTypeEnum: IwbEnumDef;
    wbAttackAnimationEnum: IwbEnumDef;
    wbBipedObjectEnum: IwbEnumDef;
    wbCastEnum: IwbEnumDef;
    wbCastingSourceEnum: IwbEnumDef;
    wbDeliveryEnum: IwbEnumDef;
    wbEmotionTypeEnum: IwbEnumDef;
    wbEntryPointsEnum: IwbEnumDef;
    wbFormTypeEnum: IwbEnumDef;
    wbFurnitureAnimEnum: IwbEnumDef;
    wbLocationEnum: IwbEnumDef;
    wbMapMarkerEnum: IwbEnumDef;
    wbMiscStatEnum: IwbEnumDef;
    wbObjectTypeEnum: IwbEnumDef;
    wbQuestTypeEnum: IwbEnumDef;
    wbSkillEnum: IwbEnumDef;
    wbSoundLevelEnum: IwbEnumDef;
    wbTintMaskTypeEnum: IwbEnumDef;
    wbVatsValueFunctionEnum: IwbEnumDef;
    wbWardStateEnum: IwbEnumDef;
    wbWeaponAnimTypeEnum: IwbEnumDef;

    wbEDID: IwbSubRecordDef;
    wbCOED: IwbRecordMemberDef;
    wbXLCM: IwbSubRecordDef;
    wbDEST: IwbRecordMemberDef;
    wbDODT: IwbRecordMemberDef;
    wbSPLO: IwbSubRecordDef;
    wbSPLOs: IwbSubRecordArrayDef;
    wbCNTO: IwbRecordMemberDef;
    wbCNTOs: IwbSubRecordArrayDef;
    wbCNTONoReach: IwbRecordMemberDef;
    wbCNTOsNoReach: IwbSubRecordArrayDef;
    wbAIDT: IwbRecordMemberDef;
    wbFULL: IwbSubRecordDef;
    wbFULLReq: IwbSubRecordDef;
    wbDESC: IwbSubRecordDef;
    wbDESCReq: IwbSubRecordDef;
    wbXSCL: IwbSubRecordDef;
    wbMODD: IwbRecordMemberDef;
    wbMODS: IwbSubRecordDef;
    wbMO2S: IwbSubRecordDef;
    wbMO3S: IwbSubRecordDef;
    wbMO4S: IwbSubRecordDef;
    wbConditions: IwbRecordMemberDef;
    wbXESP: IwbRecordMemberDef;
    wbICON: IwbRecordMemberDef;
    wbICONReq: IwbRecordMemberDef;
    wbICO2: IwbRecordMemberDef;
    wbActorValue: IwbIntegerDef;
    wbETYP: IwbSubRecordDef;
    wbETYPReq: IwbSubRecordDef;
    wbEFID: IwbSubRecordDef;
    wbEFIT: IwbRecordMemberDef;
    wbEffectsReq: IwbSubRecordArrayDef;
    wbFirstPersonFlagsU32: IwbValueDef;
    wbBODT: IwbRecordMemberDef;
    wbBOD2: IwbSubRecordDef;
    wbBODTBOD2: IwbRecordMemberDef;
    wbScriptEntry: IwbValueDef;
    wbScriptPropertyObject: IwbUnionDef;
    wbPLDT: IwbRecordMemberDef;
    wbPLVD: IwbRecordMemberDef;
    wbAttackData: IwbRecordMemberDef;
    wbLLCT: IwbSubRecordDef;
    wbLVLD: IwbSubRecordDef;
    wbVMAD: IwbSubRecordDef;
    wbVMADFragmentedPERK: IwbSubRecordDef;
    wbVMADFragmentedPACK: IwbSubRecordDef;
    wbVMADFragmentedQUST: IwbSubRecordDef;
    wbVMADFragmentedSCEN: IwbSubRecordDef;
    wbVMADFragmentedINFO: IwbSubRecordDef;
    wbCOCT: IwbSubRecordDef;
    wbCITC: IwbSubRecordDef;
    wbCITCReq: IwbSubRecordDef;
    wbDMDSs: IwbSubRecordDef;
    wbMO5S: IwbSubRecordDef;
    wbSPCT: IwbSubRecordDef;
    wbTints: IwbSubRecordArrayDef;
    wbRACE_DATAFlags01: IwbValueDef;
    wbPhonemeTargets: IwbSubRecordDef;
    wbNoseMorphFlags: IwbValueDef;
    wbBrowMorphFlags: IwbValueDef;
    wbEyesMorphFlags01: IwbValueDef;
    wbEyesMorphFlags02: IwbValueDef;
    wbLipMorphFlags: IwbValueDef;
    wbPHWT: IwbSubRecordStructDef;
    wbMorphs: IwbSubRecordStructDef;
    wbPDTO: IwbRecordMemberDef;
    wbPDTOs: IwbRecordMemberDef;
    wbNull: IwbValueDef;
    wbYNAM: IwbSubRecordDef;
    wbZNAM: IwbSubRecordDef;
    wbNVNM: IwbSubRecordDef;
    wbFactionRank: IwbRecordMemberDef;
    wbSubtypeNamesEnum: IwbEnumDef;
  protected
    gdEventFunctionEnum : IwbEnumDef;
    gdEventMemberEnum   : IwbEnumDef;

    function ConditionEventToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
    function ConditionEventToInt(const aString: string; const aElement: IwbElement): Int64;
    function EPFDActorValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
    function EPFDActorValueToInt(const aString: string; const aElement: IwbElement): Int64;

    function wbGenericModel(aRequired: Boolean = False; aDontShow: TwbDontShowCallback = nil): IwbRecordMemberDef;
    procedure ReferenceRecord(const aSignature: TwbSignature; const aName: string);

    procedure Define; override; final;
  end;

implementation

uses
  System.Classes,
  System.IOUtils,
  System.SysUtils,
  System.Variants,

  wbDefinitionsSignatures,
  wbHelpers;

type
  TVarRecs = array of TVarRec;

type
  TConditionParameterType = (
    //Misc
    {1} ptNone,
    {2} ptFloat,
    {3} ptInteger,
    {4} ptString,
    {5} ptAlias,
    {6} ptEvent,
    {7} ptPackdata,
    {8} ptQuestStage,
    {9} ptVATSValueParam,

    //Enums
    {10} ptActorValue,        //wbActorValueEnum
    {11} ptAlignment,         //wbAlignmentEnum
    {12} ptAxis,              //wbAxisEnum
    {13} ptCastingSource,     //wbCastingSourceEnum
    {14} ptCrimeType,         //wbCrimeTypeEnum
    {15} ptCriticalStage,     //wbCriticalStageEnum
    {16} ptFormType,          //wbFormTypeEnum
    {17} ptFurnitureAnim,     //wbFurnitureAnimEnum
    {18} ptFurnitureEntry,    //wbFurnitureEntryEnum
    {19} ptMiscStat,          //wbMiscStatEnum
    {20} ptPlayerAction,      //wbPlayerActionEnum
    {21} ptSex,               //wbSexEnum
    {22} ptVATSValueFunction, //wbVATSValueFunctionEnum
    {23} ptWardState,         //wbWardStateEnum


    //FormIDs
    {24} ptActor,           //ACHR,PLYR,REFR,
    {25} ptActorBase,       //NPC_
    {26} ptAssociationType, //ASTP
    {27} ptBaseObject,      //ACTI,ALCH,AMMO,ARMA,ARMO,ASPC,BOOK,CONT,DOOR,ENCH,FLOR,FURN,GRAS,HAZD,IDLM,KEYM,LIGH,LVLI,LVSP,MISC,MSTT,NPC_,PROJ,SCRL,SHOU,SLGM,SOUN,SPEL,STAT,TACT,TREE,WEAP
    {28} ptCell,            //CELL
    {29} ptClass,           //CLAS
    {30} ptEffectItem,      //SPEL
    {31} ptEncounterZone,   //ECZN
    {32} ptEquipType,       //EQUP
    {33} ptEventData,       //FLST,LCTN,KYWD
    {34} ptFaction,         //FACT
    {35} ptFactionNull,     //FACT,NULL
    {36} ptFormList,        //FLST
    {37} ptFurniture,       //FURN
    {38} ptGlobal,          //GLOB
    {39} ptIdleForm,        //IDLE
    {40} ptInventoryObject, //ALCH,AMMO,ARMO,BOOK,COBJ,FLST,INGR,KEYM,LIGH,LVLI,MISC,SCRL,SLGM,WEAP
    {41} ptKeyword,         //KYWD
    {42} ptKnowable,        //ENCH,MGEF,WOOP
    {43} ptLocation,        //LCTN
    {44} ptLocationRefType, //LCRT
    {45} ptMagicEffect,     //MGEF
    {46} ptOwner,           //FACT,NPC_
    {47} ptPackage,         //PACK
    {48} ptPerk,            //PERK
    {49} ptQuest,           //QUST
    {50} ptRace,            //RACE
    {51} ptReference,       //ACHR,PARW,PBAR,PBEA,PCON,PFLA,PGRE,PHZD,PLYR,PMIS,REFR
    {52} ptRegion,          //REGN
    {53} ptScene,           //SCEN
    {54} ptShout,           //SHOU
    {55} ptVoiceType,       //FLST,VTYP
    {56} ptWeather,         //WTHR
    {57} ptWorldspace       //WRLD
  );

  PConditionFunction = ^TConditionFunction;
  TConditionFunction = record
    Index: Integer;
    Name: string;
    ParamType1: TConditionParameterType;
    ParamType2: TConditionParameterType;
    ParamType3: TConditionParameterType;
  end;

const
  wbConditionFunctions : array[0..401] of TConditionFunction = (
    (Index:   0; Name: 'GetWantBlocking'),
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
    (Index:  36; Name: 'MenuMode'; ParamType1: ptInteger),
    (Index:  39; Name: 'GetDisease'),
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
    (Index:  53; Name: 'GetScriptVariable'; ParamType1: ptReference; ParamType2: ptString),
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
    (Index:  77; Name: 'GetRandomPercent'),
    (Index:  79; Name: 'GetQuestVariable'; ParamType1: ptQuest; ParamType2: ptString),
    (Index:  80; Name: 'GetLevel'),
    (Index:  81; Name: 'IsRotating'),
    (Index:  84; Name: 'GetDeadCount'; ParamType1: ptActorBase),
    (Index:  91; Name: 'GetIsAlerted'),
    (Index:  98; Name: 'GetPlayerControlsDisabled'; ParamType1: ptInteger; ParamType2: ptInteger),
    (Index:  99; Name: 'GetHeadingAngle'; ParamType1: ptReference),
    (Index: 101; Name: 'IsWeaponMagicOut'),
    (Index: 102; Name: 'IsTorchOut'),
    (Index: 103; Name: 'IsShieldOut'),
    (Index: 106; Name: 'IsFacingUp'),
    (Index: 107; Name: 'GetKnockedState'),
    (Index: 108; Name: 'GetWeaponAnimType'),
    (Index: 109; Name: 'IsWeaponSkillType'; ParamType1: ptActorValue),
    (Index: 110; Name: 'GetCurrentAIPackage'),
    (Index: 111; Name: 'IsWaiting'),
    (Index: 112; Name: 'IsIdlePlaying'),
    (Index: 116; Name: 'IsIntimidatedbyPlayer'),
    (Index: 117; Name: 'IsPlayerInRegion'; ParamType1: ptRegion),
    (Index: 118; Name: 'GetActorAggroRadiusViolated'),
    (Index: 122; Name: 'GetCrime'; ParamType1: ptActor; ParamType2: ptCrimeType),
    (Index: 123; Name: 'IsGreetingPlayer'),
    (Index: 125; Name: 'IsGuard'),
    (Index: 127; Name: 'HasBeenEaten'),
    (Index: 128; Name: 'GetStaminaPercentage'),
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
    (Index: 152; Name: 'GetIsCrimeFaction'; ParamType1: ptFaction),
    (Index: 153; Name: 'CanHaveFlames'),
    (Index: 154; Name: 'HasFlames'),
    (Index: 157; Name: 'GetOpenState'),
    (Index: 159; Name: 'GetSitting'),
    (Index: 161; Name: 'GetIsCurrentPackage'; ParamType1: ptPackage),
    (Index: 162; Name: 'IsCurrentFurnitureRef'; ParamType1: ptReference),
    (Index: 163; Name: 'IsCurrentFurnitureObj'; ParamType1: ptFurniture),
    (Index: 170; Name: 'GetDayOfWeek'),
    (Index: 172; Name: 'GetTalkedToPCParam'; ParamType1: ptActor),
    (Index: 175; Name: 'IsPCSleeping'),
    (Index: 176; Name: 'IsPCAMurderer'),
    (Index: 180; Name: 'HasSameEditorLocAsRef'; ParamType1: ptReference; ParamType2: ptKeyword),
    (Index: 181; Name: 'HasSameEditorLocAsRefAlias'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 182; Name: 'GetEquipped'; ParamType1: ptInventoryObject),
    (Index: 185; Name: 'IsSwimming'),
    (Index: 190; Name: 'GetAmountSoldStolen'),
    (Index: 192; Name: 'GetIgnoreCrime'),
    (Index: 193; Name: 'GetPCExpelled'; ParamType1: ptFaction),
    (Index: 195; Name: 'GetPCFactionMurder'; ParamType1: ptFaction),
    (Index: 197; Name: 'GetPCEnemyofFaction'; ParamType1: ptFaction),
    (Index: 199; Name: 'GetPCFactionAttack'; ParamType1: ptFaction),
    (Index: 203; Name: 'GetDestroyed'),
    (Index: 214; Name: 'HasMagicEffect'; ParamType1: ptMagicEffect),
    (Index: 215; Name: 'GetDefaultOpen'),
    (Index: 219; Name: 'GetAnimAction'),
    (Index: 223; Name: 'IsSpellTarget'; ParamType1: ptEffectItem),
    (Index: 224; Name: 'GetVATSMode'),
    (Index: 225; Name: 'GetPersuasionNumber'),
    (Index: 226; Name: 'GetVampireFeed'),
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
    (Index: 248; Name: 'IsScenePlaying'; ParamType1: ptScene),
    (Index: 249; Name: 'IsInDialogueWithPlayer'),
    (Index: 250; Name: 'GetLocationCleared'; ParamType1: ptLocation),
    (Index: 254; Name: 'GetIsPlayableRace'),
    (Index: 255; Name: 'GetOffersServicesNow'),
    (Index: 258; Name: 'HasAssociationType'; ParamType1: ptActor; ParamType2: ptAssociationType),
    (Index: 259; Name: 'HasFamilyRelationship'; ParamType1: ptActor),
    (Index: 261; Name: 'HasParentRelationship'; ParamType1: ptActor),
    (Index: 262; Name: 'IsWarningAbout'; ParamType1: ptFormList),
    (Index: 263; Name: 'IsWeaponOut'),
    (Index: 264; Name: 'HasSpell'; ParamType1: ptEffectItem),
    (Index: 265; Name: 'IsTimePassing'),
    (Index: 266; Name: 'IsPleasant'),
    (Index: 267; Name: 'IsCloudy'),
    (Index: 274; Name: 'IsSmallBump'),
    (Index: 277; Name: 'GetBaseActorValue'; ParamType1: ptActorValue),
    (Index: 278; Name: 'IsOwner'; ParamType1: ptOwner),
    (Index: 280; Name: 'IsCellOwner'; ParamType1: ptCell; ParamType2: ptOwner),
    (Index: 282; Name: 'IsHorseStolen'),
    (Index: 285; Name: 'IsLeftUp'),
    (Index: 286; Name: 'IsSneaking'),
    (Index: 287; Name: 'IsRunning'),
    (Index: 288; Name: 'GetFriendHit'),
    (Index: 289; Name: 'IsInCombat'; ParamType1: ptInteger),
    (Index: 300; Name: 'IsInInterior'),
    (Index: 304; Name: 'IsWaterObject'),
    (Index: 305; Name: 'GetPlayerAction'),
    (Index: 306; Name: 'IsActorUsingATorch'),
    (Index: 309; Name: 'IsXBox'),
    (Index: 310; Name: 'GetInWorldspace'; ParamType1: ptWorldSpace),
    (Index: 312; Name: 'GetPCMiscStat'; ParamType1: ptMiscStat),
    (Index: 313; Name: 'GetPairedAnimation'),
    (Index: 314; Name: 'IsActorAVictim'),
    (Index: 315; Name: 'GetTotalPersuasionNumber'),
    (Index: 318; Name: 'GetIdleDoneOnce'),
    (Index: 320; Name: 'GetNoRumors'),
    (Index: 323; Name: 'GetCombatState'),
    (Index: 325; Name: 'GetWithinPackageLocation'; ParamType1: ptPackdata),
    (Index: 327; Name: 'IsRidingMount'),
    (Index: 329; Name: 'IsFleeing'),
    (Index: 332; Name: 'IsInDangerousWater'),
    (Index: 338; Name: 'GetIgnoreFriendlyHits'),
    (Index: 339; Name: 'IsPlayersLastRiddenMount'),
    (Index: 353; Name: 'IsActor'),
    (Index: 354; Name: 'IsEssential'),
    (Index: 358; Name: 'IsPlayerMovingIntoNewSpace'),
    (Index: 359; Name: 'GetInCurrentLoc'; ParamType1: ptLocation),
    (Index: 360; Name: 'GetInCurrentLocAlias'; ParamType1: ptAlias),
    (Index: 361; Name: 'GetTimeDead'),
    (Index: 362; Name: 'HasLinkedRef'; ParamType1: ptKeyword),
    (Index: 365; Name: 'IsChild'),
    (Index: 366; Name: 'GetStolenItemValueNoCrime'; ParamType1: ptFaction),
    (Index: 367; Name: 'GetLastPlayerAction'),
    (Index: 368; Name: 'IsPlayerActionActive'; ParamType1: ptInteger),
    (Index: 370; Name: 'IsTalkingActivatorActor'; ParamType1: ptActor),
    (Index: 372; Name: 'IsInList'; ParamType1: ptFormList),
    (Index: 373; Name: 'GetStolenItemValue'; ParamType1: ptFaction),
    (Index: 375; Name: 'GetCrimeGoldViolent'; ParamType1: ptFactionNull),
    (Index: 376; Name: 'GetCrimeGoldNonviolent'; ParamType1: ptFactionNull),
    (Index: 378; Name: 'HasShout'; ParamType1: ptShout),
    (Index: 381; Name: 'GetHasNote'; ParamType1: ptInteger),
    (Index: 390; Name: 'GetHitLocation'),
    (Index: 391; Name: 'IsPC1stPerson'),
    (Index: 396; Name: 'GetCauseofDeath'),
    (Index: 397; Name: 'IsLimbGone'; ParamType1: ptInteger),
    (Index: 398; Name: 'IsWeaponInList'; ParamType1: ptFormList),
    (Index: 402; Name: 'IsBribedbyPlayer'),
    (Index: 403; Name: 'GetRelationshipRank'; ParamType1: ptReference),
    (Index: 407; Name: 'GetVATSValue'; ParamType1: ptVATSValueFunction; ParamType2: ptVATSValueParam),
    (Index: 408; Name: 'IsKiller'; ParamType1: ptActor),
    (Index: 409; Name: 'IsKillerObject'; ParamType1: ptFormList),
    (Index: 410; Name: 'GetFactionCombatReaction'; ParamType1: ptFaction; ParamType2: ptFaction),
    (Index: 414; Name: 'Exists'; ParamType1: ptReference),
    (Index: 415; Name: 'GetGroupMemberCount'),
    (Index: 416; Name: 'GetGroupTargetCount'),
    (Index: 426; Name: 'GetIsVoiceType'; ParamType1: ptVoiceType),
    (Index: 427; Name: 'GetPlantedExplosive'),
    (Index: 429; Name: 'IsScenePackageRunning'),
    (Index: 430; Name: 'GetHealthPercentage'),
    (Index: 432; Name: 'GetIsObjectType'; ParamType1: ptFormType),
    (Index: 434; Name: 'GetDialogueEmotion'),
    (Index: 435; Name: 'GetDialogueEmotionValue'),
    (Index: 437; Name: 'GetIsCreatureType'; ParamType1: ptInteger),
    (Index: 444; Name: 'GetInCurrentLocFormList'; ParamType1: ptFormList),
    (Index: 445; Name: 'GetInZone'; ParamType1: ptEncounterZone),
    (Index: 446; Name: 'GetVelocity'; ParamType1: ptAxis),
    (Index: 447; Name: 'GetGraphVariableFloat'; ParamType1: ptString),
    (Index: 448; Name: 'HasPerk'; ParamType1: ptPerk; ParamType2: ptInteger),
    (Index: 449; Name: 'GetFactionRelation'; ParamType1: ptActor),
    (Index: 450; Name: 'IsLastIdlePlayed'; ParamType1: ptIdleForm),
    (Index: 453; Name: 'GetPlayerTeammate'),
    (Index: 454; Name: 'GetPlayerTeammateCount'),
    (Index: 458; Name: 'GetActorCrimePlayerEnemy'),
    (Index: 459; Name: 'GetCrimeGold'; ParamType1: ptFactionNull),
    (Index: 463; Name: 'IsPlayerGrabbedRef'; ParamType1: ptReference),
    (Index: 465; Name: 'GetKeywordItemCount'; ParamType1: ptKeyword),
    (Index: 470; Name: 'GetDestructionStage'),
    (Index: 473; Name: 'GetIsAlignment'; ParamType1: ptAlignment),
    (Index: 476; Name: 'IsProtected'),
    (Index: 477; Name: 'GetThreatRatio'; ParamType1: ptActor),
    (Index: 479; Name: 'GetIsUsedItemEquipType'; ParamType1: ptEquipType),
    (Index: 487; Name: 'IsCarryable'),
    (Index: 488; Name: 'GetConcussed'),
    (Index: 491; Name: 'GetMapMarkerVisible'),
    (Index: 493; Name: 'PlayerKnows'; ParamType1: ptKnowable),
    (Index: 494; Name: 'GetPermanentActorValue'; ParamType1: ptActorValue),
    (Index: 495; Name: 'GetKillingBlowLimb'),
    (Index: 497; Name: 'CanPayCrimeGold'),
    (Index: 499; Name: 'GetDaysInJail'),
    (Index: 500; Name: 'EPAlchemyGetMakingPoison'),
    (Index: 501; Name: 'EPAlchemyEffectHasKeyword'; ParamType1: ptKeyword),
    (Index: 503; Name: 'GetAllowWorldInteractions'),
    (Index: 508; Name: 'GetLastHitCritical'),
    (Index: 513; Name: 'IsCombatTarget'; ParamType1: ptActor),
    (Index: 515; Name: 'GetVATSRightAreaFree'; ParamType1: ptReference),
    (Index: 516; Name: 'GetVATSLeftAreaFree'; ParamType1: ptReference),
    (Index: 517; Name: 'GetVATSBackAreaFree'; ParamType1: ptReference),
    (Index: 518; Name: 'GetVATSFrontAreaFree'; ParamType1: ptReference),
    (Index: 519; Name: 'GetLockIsBroken'),
    (Index: 520; Name: 'IsPS3'),
    (Index: 521; Name: 'IsWin32'),
    (Index: 522; Name: 'GetVATSRightTargetVisible'; ParamType1: ptReference),
    (Index: 523; Name: 'GetVATSLeftTargetVisible'; ParamType1: ptReference),
    (Index: 524; Name: 'GetVATSBackTargetVisible'; ParamType1: ptReference),
    (Index: 525; Name: 'GetVATSFrontTargetVisible'; ParamType1: ptReference),
    (Index: 528; Name: 'IsInCriticalStage'; ParamType1: ptCriticalStage),
    (Index: 530; Name: 'GetXPForNextLevel'),
    (Index: 533; Name: 'GetInfamy'; ParamType1: ptFactionNull),
    (Index: 534; Name: 'GetInfamyViolent'; ParamType1: ptFactionNull),
    (Index: 535; Name: 'GetInfamyNonViolent'; ParamType1: ptFactionNull),
    (Index: 543; Name: 'GetQuestCompleted'; ParamType1: ptQuest),
    (Index: 547; Name: 'IsGoreDisabled'),
    (Index: 550; Name: 'IsSceneActionComplete'; ParamType1: ptScene; ParamType2: ptInteger),
    (Index: 552; Name: 'GetSpellUsageNum'; ParamType1: ptEffectItem),
    (Index: 554; Name: 'GetActorsInHigh'),
    (Index: 555; Name: 'HasLoaded3D'),
    (Index: 560; Name: 'HasKeyword'; ParamType1: ptKeyword),
    (Index: 561; Name: 'HasRefType'; ParamType1: ptLocationRefType),
    (Index: 562; Name: 'LocationHasKeyword'; ParamType1: ptKeyword),
    (Index: 563; Name: 'LocationHasRefType'; ParamType1: ptLocationRefType),
    (Index: 565; Name: 'GetIsEditorLocation'; ParamType1: ptLocation),
    (Index: 566; Name: 'GetIsAliasRef'; ParamType1: ptAlias),
    (Index: 567; Name: 'GetIsEditorLocAlias'; ParamType1: ptAlias),
    (Index: 568; Name: 'IsSprinting'),
    (Index: 569; Name: 'IsBlocking'),
    (Index: 570; Name: 'HasEquippedSpell'; ParamType1: ptCastingSource),
    (Index: 571; Name: 'GetCurrentCastingType'; ParamType1: ptCastingSource),
    (Index: 572; Name: 'GetCurrentDeliveryType'; ParamType1: ptCastingSource),
    (Index: 574; Name: 'GetAttackState'),
    (Index: 576; Name: 'GetEventData'; ParamType1: ptEvent; ParamType2: ptEventData; ParamType3: ptNone),
    (Index: 577; Name: 'IsCloserToAThanB'; ParamType1: ptReference; ParamType2: ptReference),
    (Index: 579; Name: 'GetEquippedShout'; ParamType1: ptShout),
    (Index: 580; Name: 'IsBleedingOut'),
    (Index: 584; Name: 'GetRelativeAngle'; ParamType1: ptReference; ParamType2: ptAxis),
    (Index: 589; Name: 'GetMovementDirection'),
    (Index: 590; Name: 'IsInScene'),
    (Index: 591; Name: 'GetRefTypeDeadCount'; ParamType1: ptLocation; ParamType2: ptLocationRefType),
    (Index: 592; Name: 'GetRefTypeAliveCount'; ParamType1: ptLocation; ParamType2: ptLocationRefType),
    (Index: 594; Name: 'GetIsFlying'),
    (Index: 595; Name: 'IsCurrentSpell'; ParamType1: ptEffectItem; ParamType2: ptCastingSource),
    (Index: 596; Name: 'SpellHasKeyword'; ParamType1: ptCastingSource; ParamType2: ptKeyword),
    (Index: 597; Name: 'GetEquippedItemType'; ParamType1: ptCastingSource),
    (Index: 598; Name: 'GetLocationAliasCleared'; ParamType1: ptAlias),
    (Index: 600; Name: 'GetLocAliasRefTypeDeadCount'; ParamType1: ptAlias; ParamType2: ptLocationRefType),
    (Index: 601; Name: 'GetLocAliasRefTypeAliveCount'; ParamType1: ptAlias; ParamType2: ptLocationRefType),
    (Index: 602; Name: 'IsWardState'; ParamType1: ptWardState),
    (Index: 603; Name: 'IsInSameCurrentLocAsRef'; ParamType1: ptReference; ParamType2: ptKeyword),
    (Index: 604; Name: 'IsInSameCurrentLocAsRefAlias'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 605; Name: 'LocAliasIsLocation'; ParamType1: ptAlias; ParamType2: ptLocation),
    (Index: 606; Name: 'GetKeywordDataForLocation'; ParamType1: ptLocation; ParamType2: ptKeyword),
    (Index: 608; Name: 'GetKeywordDataForAlias'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 610; Name: 'LocAliasHasKeyword'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 611; Name: 'IsNullPackageData'; ParamType1: ptPackdata),
    (Index: 612; Name: 'GetNumericPackageData'; ParamType1: ptInteger),
    (Index: 613; Name: 'IsFurnitureAnimType'; ParamType1: ptFurnitureAnim),
    (Index: 614; Name: 'IsFurnitureEntryType'; ParamType1: ptFurnitureEntry),
    (Index: 615; Name: 'GetHighestRelationshipRank'),
    (Index: 616; Name: 'GetLowestRelationshipRank'),
    (Index: 617; Name: 'HasAssociationTypeAny'; ParamType1: ptAssociationType),
    (Index: 618; Name: 'HasFamilyRelationshipAny'),
    (Index: 619; Name: 'GetPathingTargetOffset'; ParamType1: ptAxis),
    (Index: 620; Name: 'GetPathingTargetAngleOffset'; ParamType1: ptAxis),
    (Index: 621; Name: 'GetPathingTargetSpeed'),
    (Index: 622; Name: 'GetPathingTargetSpeedAngle'; ParamType1: ptAxis),
    (Index: 623; Name: 'GetMovementSpeed'),
    (Index: 624; Name: 'GetInContainer'; ParamType1: ptReference),
    (Index: 625; Name: 'IsLocationLoaded'; ParamType1: ptLocation),
    (Index: 626; Name: 'IsLocAliasLoaded'; ParamType1: ptAlias),
    (Index: 627; Name: 'IsDualCasting'),
    (Index: 629; Name: 'GetVMQuestVariable'; ParamType1: ptQuest; ParamType2: ptString),
    (Index: 630; Name: 'GetVMScriptVariable'; ParamType1: ptReference; ParamType2: ptString),
    (Index: 631; Name: 'IsEnteringInteractionQuick'),
    (Index: 632; Name: 'IsCasting'),
    (Index: 633; Name: 'GetFlyingState'),
    (Index: 635; Name: 'IsInFavorState'),
    (Index: 636; Name: 'HasTwoHandedWeaponEquipped'),
    (Index: 637; Name: 'IsExitingInstant'),
    (Index: 638; Name: 'IsInFriendStateWithPlayer'),
    (Index: 639; Name: 'GetWithinDistance'; ParamType1: ptReference; ParamType2: ptFloat),
    (Index: 640; Name: 'GetActorValuePercent'; ParamType1: ptActorValue),
    (Index: 641; Name: 'IsUnique'),
    (Index: 642; Name: 'GetLastBumpDirection'),
    (Index: 644; Name: 'IsInFurnitureState'; ParamType1: ptFurnitureAnim),
    (Index: 645; Name: 'GetIsInjured'),
    (Index: 646; Name: 'GetIsCrashLandRequest'),
    (Index: 647; Name: 'GetIsHastyLandRequest'),
    (Index: 650; Name: 'IsLinkedTo'; ParamType1: ptReference; ParamType2: ptKeyword),
    (Index: 651; Name: 'GetKeywordDataForCurrentLocation'; ParamType1: ptKeyword),
    (Index: 652; Name: 'GetInSharedCrimeFaction'; ParamType1: ptReference),
    (Index: 654; Name: 'GetBribeSuccess'),
    (Index: 655; Name: 'GetIntimidateSuccess'),
    (Index: 656; Name: 'GetArrestedState'),
    (Index: 657; Name: 'GetArrestingActor'),
    (Index: 659; Name: 'EPTemperingItemIsEnchanted'),
    (Index: 660; Name: 'EPTemperingItemHasKeyword'; ParamType1: ptKeyword),
    (Index: 664; Name: 'GetReplacedItemType'; ParamType1: ptCastingSource),
    (Index: 672; Name: 'IsAttacking'),
    (Index: 673; Name: 'IsPowerAttacking'),
    (Index: 674; Name: 'IsLastHostileActor'),
    (Index: 675; Name: 'GetGraphVariableInt'; ParamType1: ptString),
    (Index: 676; Name: 'GetCurrentShoutVariation'),
    (Index: 678; Name: 'ShouldAttackKill'; ParamType1: ptActor),
    (Index: 680; Name: 'GetActivatorHeight'),
    (Index: 681; Name: 'EPMagic_IsAdvanceSkill'; ParamType1: ptActorValue),
    (Index: 682; Name: 'WornHasKeyword'; ParamType1: ptKeyword),
    (Index: 683; Name: 'GetPathingCurrentSpeed'),
    (Index: 684; Name: 'GetPathingCurrentSpeedAngle'; ParamType1: ptAxis),
    (Index: 691; Name: 'EPModSkillUsage_AdvanceObjectHasKeyword'; ParamType1: ptKeyword),
    (Index: 692; Name: 'EPModSkillUsage_IsAdvanceAction'; ParamType1: ptPlayerAction),
    (Index: 693; Name: 'EPMagic_SpellHasKeyword'; ParamType1: ptKeyword),
    (Index: 694; Name: 'GetNoBleedoutRecovery'),
    (Index: 696; Name: 'EPMagic_SpellHasSkill'; ParamType1: ptActorValue),
    (Index: 697; Name: 'IsAttackType'; ParamType1: ptKeyword),
    (Index: 698; Name: 'IsAllowedToFly'),
    (Index: 699; Name: 'HasMagicEffectKeyword'; ParamType1: ptKeyword),
    (Index: 700; Name: 'IsCommandedActor'),
    (Index: 701; Name: 'IsStaggered'),
    (Index: 702; Name: 'IsRecoiling'),
    (Index: 703; Name: 'IsExitingInteractionQuick'),
    (Index: 704; Name: 'IsPathing'),
    (Index: 705; Name: 'GetShouldHelp'; ParamType1: ptActor),
    (Index: 706; Name: 'HasBoundWeaponEquipped'; ParamType1: ptCastingSource),
    (Index: 707; Name: 'GetCombatTargetHasKeyword'; ParamType1: ptKeyword),
    (Index: 709; Name: 'GetCombatGroupMemberCount'),
    (Index: 710; Name: 'IsIgnoringCombat'),
    (Index: 711; Name: 'GetLightLevel'),
    (Index: 713; Name: 'SpellHasCastingPerk'; ParamType1: ptPerk),
    (Index: 714; Name: 'IsBeingRidden'),
    (Index: 715; Name: 'IsUndead'),
    (Index: 716; Name: 'GetRealHoursPassed'),
    (Index: 718; Name: 'IsUnlockedDoor'),
    (Index: 719; Name: 'IsHostileToActor'; ParamType1: ptActor),
    (Index: 720; Name: 'GetTargetHeight'; ParamType1: ptReference),
    (Index: 721; Name: 'IsPoison'),
    (Index: 722; Name: 'WornApparelHasKeywordCount'; ParamType1: ptKeyword),
    (Index: 723; Name: 'GetItemHealthPercent'),
    (Index: 724; Name: 'EffectWasDualCast'),
    (Index: 725; Name: 'GetKnockedStateEnum'),
    (Index: 726; Name: 'DoesNotExist'),
    (Index: 730; Name: 'IsOnFlyingMount'),
    (Index: 731; Name: 'CanFlyHere'),
    (Index: 732; Name: 'IsFlyingMountPatrolQueud'),
    (Index: 733; Name: 'IsFlyingMountFastTravelling'),
    (Index: 734; Name: 'IsOverEncumbered'),
    (Index: 735; Name: 'GetActorWarmth'),

    // Added by SKSE
    (Index: 1024; Name: 'GetSKSEVersion'; ),
    (Index: 1025; Name: 'GetSKSEVersionMinor'; ),
    (Index: 1026; Name: 'GetSKSEVersionBeta'; ),
    (Index: 1027; Name: 'GetSKSERelease'; ),
    (Index: 1028; Name: 'ClearInvalidRegistrations'; )
  );

const
  // the tabs of a perk's conditions, by entry point
  wbPerkConditionTabs : TArray<string> = [
    { 0 Calculate Weapon Damage} 'Perk Owner,Weapon,Target',
    { 1 Calculate My Critical Hit Chance} 'Perk Owner,Weapon,Target',
    { 2 Calculate My Critical Hit Damage} 'Perk Owner,Weapon,Target',
    { 3 Calculate Mine Explode Chance} 'Perk Owner,Item',
    { 4 Adjust Limb Damage} 'Perk Owner,Attacker,Attacker Weapon',
    { 5 Adjust Book Skill Points} 'Perk Owner',
    { 6 Mod Recovered Health} 'Perk Owner',
    { 7 Get Should Attack} 'Perk Owner,Attacker',
    { 8 Mod Buy Prices} 'Perk Owner,Target',
    { 9 Add Leveled List On Death} 'Perk Owner,Target',
    {10 Get Max Carry Weight} 'Perk Owner',
    {11 Mod Addiction Chance} 'Perk Owner',
    {12 Mod Addiction Duration} 'Perk Owner',
    {13 Mod Positive Chem Duration} 'Perk Owner',
    {14 Activate} 'Perk Owner,Target',
    {15 Ignore Running During Detection} 'Perk Owner',
    {16 Ignore Broken Lock} 'Perk Owner',
    {17 Mod Enemy Critical Hit Chance} 'Perk Owner,Weapon,Target',
    {18 Mod Sneak Attack Mult} 'Perk Owner,Weapon,Target',
    {19 Mod Max Placeable Mines} 'Perk Owner',
    {20 Mod Bow Zoom} 'Perk Owner,Weapon',
    {21 Mod Recover Arrow Chance} 'Perk Owner',
    {22 Mod Skill Use} 'Perk Owner',
    {23 Mod Telekinesis Distance} 'Perk Owner',
    {24 Mod Telekinesis Damage Mult} 'Perk Owner',
    {25 Mod Telekinesis Damage} 'Perk Owner,Target',
    {26 Mod Bashing Damage} 'Perk Owner,Target',
    {27 Mod Power Attack Stamina} 'Perk Owner,Weapon',
    {28 Mod Power Attack Damage} 'Perk Owner,Weapon,Target',
    {29 Mod Spell Magnitude} 'Perk Owner,Spell,Target',
    {30 Mod Spell Duration} 'Perk Owner,Spell,Target',
    {31 Mod Secondary Value Weight} 'Perk Owner,Spell,Target',
    {32 Mod Armor Weight} 'Perk Owner,Item',
    {33 Mod Incoming Stagger} 'Perk Owner,Attacker',
    {34 Mod Target Stagger} 'Perk Owner,Target',
    {35 Mod Attack Damage} 'Perk Owner,Weapon,Target',
    {36 Mod Incoming Damage} 'Perk Owner,Attacker,Attacker Weapon',
    {37 Mod Target Damage Resistance} 'Perk Owner,Weapon,Target',
    {38 Mod Spell Cost} 'Perk Owner,Spell',
    {39 Mod Percent Blocked} 'Perk Owner',
    {40 Mod Shield Deflect Arrow Chance} 'Perk Owner',
    {41 Mod Incoming Spell Magnitude} 'Perk Owner,Spell,Target',
    {42 Mod Incoming Spell Duration} 'Perk Owner,Spell,Target',
    {43 Mod Player Intimidation} 'Perk Owner,Target',
    {44 Mod Player Reputation} 'Perk Owner',
    {45 Mod Favor Points} 'Perk Owner,Target',
    {46 Mod Bribe Amount} 'Perk Owner,Target',
    {47 Mod Detection Light} 'Perk Owner,Target',
    {48 Mod Detection Movement} 'Perk Owner,Target',
    {49 Mod Soul Gem Recharge} 'Perk Owner,Item',
    {50 Set Sweep Attack} 'Perk Owner,Weapon',
    {51 Apply Combat Hit Spell} 'Perk Owner,Weapon,Target',
    {52 Apply Bashing Spell} 'Perk Owner,Target',
    {53 Apply Reanimate Spell} 'Perk Owner,Spell,Target',
    {54 Set Boolean Graph Variable} 'Perk Owner',
    {55 Mod Spell Casting Sound Event} 'Perk Owner,Spell',
    {56 Mod Pickpocket Chance} 'Perk Owner,Target,Item',
    {57 Mod Detection Sneak Skill} 'Perk Owner,Target',
    {58 Mod Falling Damage} 'Perk Owner',
    {59 Mod Lockpick Sweet Spot} 'Perk Owner,Locked Ref',
    {60 Mod Sell Prices} 'Perk Owner,Target',
    {61 Can Pickpocket Equipped Item} 'Perk Owner,Target,Item',
    {62 Mod Lockpick Level Allowed} 'Perk Owner',
    {63 Set Lockpick Starting Arc} 'Perk Owner',
    {64 Set Progression Picking} 'Perk Owner',
    {65 Make Lockpicks Unbreakable} 'Perk Owner',
    {66 Mod Alchemy Effectiveness} 'Perk Owner',
    {67 Apply Weapon Swing Spell} 'Perk Owner,Attacker,Attacker Weapon',
    {68 Mod Commanded Actor Limit} 'Perk Owner,Spell',
    {69 Apply Sneaking Spell} 'Perk Owner',
    {70 Mod Player Magic Slowdown} 'Perk Owner,Spell',
    {71 Mod Ward Magicka Absorption Pct} 'Perk Owner,Spell',
    {72 Mod Initial Ingredient Effects Learned} 'Perk Owner,Spell',
    {73 Purify Alchemy Ingredients} 'Perk Owner',
    {74 Filter Activation} 'Perk Owner,Target',
    {75 Can Dual Cast Spell} 'Perk Owner,Spell',
    {76 Mod Tempering Health} 'Perk Owner,Item',
    {77 Mod Enchantment Power} 'Perk Owner,Enchantment,Item',
    {78 Mod Soul Pct Captured to Weapon} 'Perk Owner,Target,Item',
    {79 Mod Soul Gem Enchanting} 'Perk Owner,Enchantment,Item',
    {80 Mod # Applied Enchantments Allowed} 'Perk Owner',
    {81 Set Activate Label} 'Perk Owner,Target',
    {82 Mod Shout OK} 'Perk Owner',
    {83 Mod Poison Dose Count} 'Perk Owner,Weapon,Spell',
    {84 Should Apply Placed Item} 'Perk Owner,Target,Item',
    {85 Mod Armor Rating} 'Perk Owner,Item',
    {86 Mod Lockpicking Crime Chance} 'Perk Owner,Locked Ref',
    {87 Mod Ingredients Harvested} 'Perk Owner,Item',
    {88 Mod Spell Range (Target Loc.)} 'Perk Owner,Spell',
    {89 Mod Potions Created} 'Perk Owner,Spell',
    {90 Mod Lockpicking Key Reward Chance} 'Perk Owner,Locked Ref',
    {91 Allow Mount Actor} 'Perk Owner,Target'
  ];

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
      if SameText(Name, aString) then Exit(Index);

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
  if Assigned(Desc) then begin
    var ParamType := Desc.ParamType1;
    var ParamFlag := Container.ElementByName['Type'].NativeValue;
    if ParamType in [ptReference, ptActor, ptPackage] then begin
      if ParamFlag and $02 > 0 then ParamType := ptAlias else {>>> 'use aliases' is set <<<}
      if ParamFlag and $08 > 0 then ParamType := ptPackdata;  {>>> 'use packdata' is set <<<}
    end;
    Result := Succ(Integer(ParamType));
  end;
end;

function wbConditionParam2Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  var Desc := wbConditionDescFromIndex(Container.ElementByName['Function'].NativeValue);
  if Assigned(Desc) then begin
    var ParamType := Desc.ParamType2;
    var ParamFlag := Container.ElementByName['Type'].NativeValue;
    if ParamType in [ptReference, ptActor, ptPackage] then begin
      if ParamFlag and $02 > 0 then ParamType := ptAlias else {>>> 'use aliases' is set <<<}
      if ParamFlag and $08 > 0 then ParamType := ptPackdata;  {>>> 'use packdata' is set <<<}
    end;
    Result := Succ(Integer(ParamType));
  end;
end;

function TwbGameDefTES5.ConditionEventToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  slMember: TStringList;
begin
  Result := '';
  var EventFunction := aInt and $FFFF;
  var EventMember := aInt shr 16;
  case aType of
    ctEditType: Result := 'ComboBox';
    ctToSortKey: Result := IntToHex(aInt, 8);
    ctToStr, ctToSummary, ctToEditValue: begin
      Result := gdEventFunctionEnum.ToEditValue(EventFunction, nil);
      Result := Result + ':' + gdEventMemberEnum.ToEditValue(EventMember, nil);
    end;
    ctCheck: begin
      var s1 := gdEventFunctionEnum.Check(EventFunction, nil);
      if s1 <> '' then
        s1 := 'EventFunction' + s1;
      var s2 := gdEventMemberEnum.Check(EventMember, nil);
      if s2 <> '' then
        s2 := 'EventMember' + s2;
      if (s1 <> '') or (s2 <> '') then
        Result := s1 + ':' + s2;
    end;
    ctEditInfo: begin
      slMember := TStringList.Create;
      slMember.AddStrings(gdEventMemberEnum.EditInfo[nil]);
      with TStringList.Create do try
        for var i := 0 to Pred(gdEventFunctionEnum.NameCount) do
          for var j := 0 to Pred(slMember.Count) do
            Add(gdEventFunctionEnum.Names[i] + ':' + slMember[j]);
        Sort;
        Result := CommaText;
      finally
        Free;
      end;
    end;
  end;
end;

function TwbGameDefTES5.ConditionEventToInt(const aString: string; const aElement: IwbElement): Int64;
var
  EventFunction: Integer;
  EventMember: Integer;
begin
  var i := Pos(':', aString);
  if i > 0 then begin
    EventFunction := gdEventFunctionEnum.FromEditValue(Copy(aString, 1, i-1), nil);
    EventMember := gdEventMemberEnum.FromEditValue(Copy(aString, i+1, Length(aString)), nil);
  end
  else begin
    EventFunction := 0;
    EventMember := 0;
  end;
  Result := EventMember shl 16 + EventFunction;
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
  if MainRecord.Signature <> QUST then
  begin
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
        var j := Stage.ElementNativeValues['INDX\Stage Index'];
        var s := Trim(Stage.ElementValues['Log Entries\Log Entry\CNAM']);
        var t: string := IntToStr(j);
        while Length(t) < 3 do
          t := '0' + t;
        if s <> '' then
          t := t + ' ' + s;
        if Assigned(EditInfos) then
          EditInfos.AddObject(t, TObject(Integer(j)));
        if j = aInt then begin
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

function wbConditionVATSValueParamDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container : IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Result := Container.ElementByName['Parameter #1'].NativeValue;
end;

function TwbGameDefTES5.wbGenericModel(aRequired: Boolean = False; aDontShow: TwbDontShowCallback = nil): IwbRecordMemberDef;
begin
  Result :=
    wbRStructSK([0], 'Model', [
      wbString(MODL, 'Model FileName', 0, cpNormal, True),
      wbModelInfo(MODT),
      wbMODS
    ]).SetSummaryKey([0])
      .SetUnordered
      .SetDontShow(aDontShow)
      .SetRequired(aRequired)
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse);
end;

function TwbGameDefTES5.EPFDActorValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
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

function TwbGameDefTES5.EPFDActorValueToInt(const aString: string; const aElement: IwbElement): Int64;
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
  MainRecord : IwbMainRecord;
  EditInfos  : TStringList;
  Stages     : IwbContainerElementRef;
  Stage      : IwbContainerElementRef;
begin
  case aType of
    ctToEditValue, ctToSummary: Result := aInt.ToString;
    ctToStr: Result := aInt.ToString + ' <Warning: Could not resolve Quest>';
    ctToSortKey: Exit(IntToHex64(aInt, 8));
    ctCheck: Result := '<Warning: Could not resolve Quest>';
    ctEditInfo, ctEditType: Result := '';
  end;

  if not wbTryGetContainerRefFromUnionOrValue(aElement, Container) then
    Exit;

  if not wbTryGetMainRecord(Container.ElementByName['Quest'], MainRecord) then
    Exit;

  MainRecord := MainRecord.WinningOverride;
  if MainRecord.Signature <> QUST then
  begin
    case aType of
      ctToStr: Result := aInt.ToString + ' <Warning: "' + MainRecord.ShortName + '" is not a Quest record>';
      ctCheck: Result := '<Warning: "' + MainRecord.ShortName + '" is not a Quest record>';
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
          var j := Stage.ElementNativeValues['INDX\Stage Index'];
          var s := Trim(Stage.ElementValues['Log Entries\Log Entry\CNAM']);
          var t := IntToStr(j);
          while Length(t) < 3 do
            t := '0' + t;
          if s <> '' then
            t := t + ' ' + s;
          if Assigned(EditInfos) then
            EditInfos.AddObject(t, TObject(Integer(j)));
          if j = aInt then begin
            case aType of
              ctToStr, ctToSummary, ctToEditValue: Result := t;
              ctCheck: Result := '';
            end;
            Exit;
          end;
        end;
    end;

    case aType of
      ctToStr: Result := aInt.ToString + ' <Warning: Quest Stage [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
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

procedure wbINFOPNAMAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  Container : IwbContainer;
  Group     : IwbGroupRecord;
begin
  if not Assigned(aElement) then
    Exit;

  if not aElement.ContextObj.Settings.SortINFO then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  Container := aElement.Container;
  while Assigned(Container) do begin
    if Supports(Container, IwbGroupRecord, Group) then begin
      Group.Sort(True);
      Exit;
    end;
    Container := Container.Container;
  end;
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

{>>> Needs revision for Skyrim <<<}
//function wbIdleAnam(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
//begin
//  Result := '';
//  case aType of
//    ctToStr, ctToSummary: begin
//      case aInt and not $C0 of
//        0: Result := 'Idle';
//        1: Result := 'Movement';
//        2: Result := 'Left Arm';
//        3: Result := 'Left Hand';
//        4: Result := 'Weapon';
//        5: Result := 'Weapon Up';
//        6: Result := 'Weapon Down';
//        7: Result := 'Special Idle';
//       20: Result := 'Whole Body';
//       21: Result := 'Upper Body';
//      else
//        Result := '<Unknown: '+IntToStr(aInt and not $C0)+'>';
//      end;
//
//      if (aInt and $80) = 0 then
//        Result := Result + ', Must return a file';
//      if (aInt and $40) = 1 then
//        Result := Result + ', Unknown Flag';
//    end;
//    ctToSortKey: begin
//      Result := IntToHex64(aInt, 2);
//    end;
//    ctCheck: begin
//      case aInt and not $C0 of
//        0..7, 20, 21: Result := '';
//      else
//        Result := '<Unknown: '+IntToStr(aInt and not $C0)+'>';
//      end;
//    end;
//  end;
//end;

function wbShortXYtoStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  x, y: SmallInt;
begin
  y := aInt and $FFFF;
  x := aInt shr 16 and $FFFF;
  Result := '';
  case aType of
    ctToStr, ctToSummary, ctToEditValue: Result := Format('%d, %d', [x, y]);
    ctCheck: Result := '';
  end;
end;

function wbStrToShortXY(const aString: string; const aElement: IwbElement): Int64;
var
  x, y: SmallInt;
  Value: Cardinal;
begin
  y := StrToIntDef(Copy(aString, 1, Pred(Pos(', ', aString))), 0);
  x := StrToIntDef(Copy(aString, Pos(', ', aString) + 2, Length(aString)), 0);
  PWord(@Value)^ := x;
  PWord(Cardinal(@Value) + SizeOf(SmallInt))^ := y;
  Result := Value;
end;

function wbMGEFAssocItemDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;
  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lArchetype := lContainer.ElementNativeValues['Archetype'];
  case Integer(lArcheType) of
    12: Result := 1; // Light
    17: Result := 2; // Bound Item
    18: Result := 3; // Summon Creature
    25: Result := 4; // Guide
    34: Result := 8; // Peak Mod
    35: Result := 5; // Cloak
    36: Result := 6; // Werewolf
    39: Result := 7; // Enhance Weapon
    40: Result := 4; // Spawn Hazard
    46: Result := 6; // Vampire Lord
  end;
end;

function wbFLSTLNAMIsSorted(const aContainer: IwbContainer): Boolean;
var
  rEDID      : IwbRecord;
  s          : string;
const
  OrderedList = 'OrderedList';
begin
  Result := False; {>>> Should not be sorted according to Arthmoor and JustinOther <<<}
  rEDID := aContainer.RecordBySignature[EDID];
  if not Assigned(rEDID) then
    Exit;

  s := rEDID.Value;
  if Length(s) > Length(OrderedList) then
    Delete(s, 1, Length(s)-Length(OrderedList));

  if SameText(s, OrderedList) then
    Result := False;
end;

function wbEXPLDATADecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 1;
  if not Assigned(aElement) then
    Exit;

  var lRecord := aElement.ContainingMainRecord;
  if Assigned(lRecord) and (lRecord.Version in [1..29]) and (not Assigned(aBasePtr) or (NativeUInt(aEndPtr) - NativeUInt(aBasePtr) < 48)) then
    Result := 0;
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
    case Integer(Container.ElementNativeValues['..\DATA\Entry Point\Function']) of
      5, 12, 13, 14: Result := 8;
    end;
end;


{>>> For VMAD <<<}
function wbScriptPropertyDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container     : IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  case Integer(Container.ElementNativeValues['Type']) of
     1: Result := 1;
     2: Result := 2;
     3: Result := 3;
     4: Result := 4;
     5: Result := 5;
    11: Result := 6;
    12: Result := 7;
    13: Result := 8;
    14: Result := 9;
    15: Result := 10;
  end;
end;

function wbBOOKTeachesDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;
  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lFlagsValue : Int64 := lContainer.ElementByName['Flags'].NativeValue;
  if (lFlagsValue and $1) <> 0 then
  begin
    aElement.Def.Name := 'Skill';
    Exit(1);
  end
  else if (lFlagsValue and $4) <> 0 then
  begin
    aElement.Def.Name := 'Spell';
    Exit(2);
  end;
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

function wbActorTemplateUseTraits(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000001) <> 0;
end;

function wbActorTemplateUseStats(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000002) <> 0;
end;

function wbActorAutoCalcDontShow(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Flags'];
  Result := (i and $00000010) <> 0;
end;

function wbActorTemplateUseStatsAutoCalc(const aElement: IwbElement): Boolean;
begin
  Result := wbActorTemplateUseStats(aElement) or wbActorAutoCalcDontShow(aElement);
end;

function wbActorTemplateUseFactions(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000004) <> 0;
end;

function wbActorTemplateUseActorEffectList(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000008) <> 0;
end;

function wbActorTemplateUseAIData(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000010) <> 0;
end;

function wbActorTemplateUseAIPackages(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000020) <> 0;
end;

function wbActorTemplateUseModelAnimation(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000040) <> 0;
end;

function wbActorTemplateUseBaseData(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000080) <> 0;
end;

function wbActorTemplateUseInventory(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000100) <> 0;
end;

function wbActorTemplateUseScript(const aElement: IwbElement): Boolean;
var
  Element    : IwbElement;
  MainRecord : IwbMainRecord;
  i          : Int64;
begin
  Result := False;
  Element := aElement;
  MainRecord := nil;

  while Assigned(Element) and not Supports(Element, IwbMainRecord, MainRecord) do
    Element := Element.Container;

  if not Assigned(MainRecord) then
    Exit;

  i := MainRecord.ElementNativeValues['ACBS\Template Flags'];
  Result := (i and $00000200) <> 0;
end;

procedure wbReplaceBODTwithBOD2(const aElement: IwbElement);
var
  MainRecord    : IwbMainRecord;
  ContainerBOD2 : IwbContainerElementRef;
  ContainerBODT : IwbContainerElementRef;
begin
  Exit; {>>> Looks like causes problems with Dawnguard.esm <<<}

  if aElement.ContextObj.BeginInternalEdit then try
    if not Supports(aElement, IwbMainRecord, MainRecord) then
      Exit;

    if not Supports(MainRecord.ElementBySignature[BODT], IwbContainerElementRef, ContainerBODT) then
      Exit;

    if not Supports(MainRecord.Add('BOD2', True), IwbContainerElementRef, ContainerBOD2) then
      Exit;

    ContainerBOD2.ElementNativeValues['First Person Flags'] := ContainerBODT.ElementNativeValues['First Person Flags'];
    ContainerBOD2.ElementNativeValues['Armor Type'] := ContainerBODT.ElementNativeValues['Armor Type'];
    MainRecord.RemoveElement(BODT);
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbARMOAfterLoad(const aElement: IwbElement);
begin
  wbReplaceBODTwithBOD2(aElement);
end;

procedure wbARMAAfterLoad(const aElement: IwbElement);
{var
  MainRecord    : IwbMainRecord;}
begin
  wbReplaceBODTwithBOD2(aElement);
  {if aElement.ContextObj.BeginInternalEdit then try
    if not Supports(aElement, IwbMainRecord, MainRecord) then
      Exit;
    if MainRecord.ElementNativeValues['DNAM\Weight slider - Male'] = 0 then
      MainRecord.ElementNativeValues['DNAM\Weight slider - Male'] := 2;
    if MainRecord.ElementNativeValues['DNAM\Weight slider - Female'] = 0 then
      MainRecord.ElementNativeValues['DNAM\Weight slider - Female'] := 2;
  finally
    wbEndInternalEdit;
  end;}
end;

procedure wbREFRAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if not Container.ElementExists['XLOC'] then
      Exit;

    if Container.ElementNativeValues['XLOC - Lock Data\Level'] = 0 then
      Container.ElementNativeValues['XLOC - Lock Data\Level'] := 1;

    Container.RemoveElement('XPTL');
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbRACEAfterLoad(const aElement: IwbElement);
begin
  wbReplaceBODTwithBOD2(aElement);
end;

procedure wbWEAPAfterLoad(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  Flags      : Cardinal;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Supports(aElement, IwbContainerElementRef, Container) then
      Exit;

    if Container.ElementCount < 1 then
      Exit;

    if not Supports(aElement, IwbMainRecord, MainRecord) then
      Exit;

    if MainRecord.IsDeleted then
      Exit;

    // clear IronSights flags which are randomly assigned in CK
    if not Container.ElementExists['DNAM'] then
      Exit;

    Flags := Container.ElementNativeValues['DNAM - Data\Flags'];
    if Flags and $0040 <> 0 then
      Container.ElementNativeValues['DNAM - Data\Flags'] := Flags and ($FFFF xor $0040);

    Flags := Container.ElementNativeValues['DNAM - Data\Flags2'];
    if Flags and $0100 <> 0 then
      Container.ElementNativeValues['DNAM - Data\Flags2'] := Flags and ($FFFFFFFF xor $0100);

  finally
    wbEndInternalEdit;
  end;
end;

procedure wbCELLXCLWGetConflictPriority(const aElement: IwbElement; var aCP: TwbConflictPriority);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  DataRec    : IwbElement;
  Flags      : Cardinal;
begin
  if not Assigned(aElement) then
    Exit;

  if not Supports(aElement.Container, IwbContainerElementRef, Container) then
    Exit;

  if Container.ElementCount < 1 then
    Exit;

  if not Supports(Container, IwbMainRecord, MainRecord) then
    Exit;

  if MainRecord.IsDeleted then
    Exit;

  DataRec := MainRecord.ElementBySignature[DATA];

  if not Assigned(DataRec) then
    Exit;

  Flags := DataRec.NativeValue;

  {0x0001 Is Interior Cell}
  if (Flags and 1) = 1 then
    {Interior cells don't use water level in Skyrim at all}
    aCP := cpIgnore;
end;

procedure wbCELLDATAAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  Container : IwbContainer;
begin
  if not Assigned(aElement) then
    Exit;

  Container := aElement.Container;

  while Assigned(Container) and not (Container.Def.DefType = dtRecord) do
    Container := Container.Container;

  if Assigned(Container) then
    Container.ResetConflict;
end;

procedure wbCELLAfterLoad(const aElement: IwbElement);
var
  Container    : IwbContainerElementRef;
//  Container2   : IwbContainerElementRef;
  MainRecord   : IwbMainRecord;
  DataSubRec   : IwbSubrecord;
  Flags        : Byte;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    if Supports(Container.ElementBySignature['DATA'] , IwbSubRecord, DataSubRec) then begin
      // expand legacy itU8 flags to itU16
      if DataSubRec.SubRecordHeaderSize = 1 then begin
        Flags := PByte(DataSubRec.DataBasePtr)^;
        DataSubRec.SetToDefault;
        DataSubRec.NativeValue := Flags;
      end;
      // 'Default' water height for exterior cells if not set (so water height will be taken from WRLD by game)
      if (not Container.ElementExists['XCLW']) and ((Integer(DataSubRec.NativeValue) and $02) <> 0) then begin
        Container.Add('XCLW', True);
        Container.ElementEditValues['XCLW'] := 'Default';
      end;
    end;

    // Min (-0 as in CK) water height is set to 0 when saving in CK
    if Container.ElementEditValues['XCLW'] = 'Min' then
      Container.ElementEditValues['XCLW'] := '0.0';

//    if Supports(Container.ElementBySignature[XCLR], IwbContainerElementRef, Container2) then begin
//      for i := Pred(Container2.ElementCount) downto 0 do
//        if not Supports(Container2.Elements[i].LinksTo, IwbMainRecord, MainRecord) or (MainRecord.Signature <> 'REGN') then
//          Container2.RemoveElement(i);
//      if Container2.ElementCount < 1 then
//        Container2.Remove;
//    end;
  finally
    wbEndInternalEdit;
  end;
end;

{>>>
  Updated, but not called for Skyrim
  Why is it required to fix particle counts? Because 1 pass = 79 particles?
>>>}
//procedure wbEFSHAfterLoad(const aElement: IwbElement);
//var
//  Container: IwbContainerElementRef;
//  MainRecord   : IwbMainRecord;
//  FullParticleBirthRatio : Extended;
//  PersistantParticleCount : Extended;
//begin
//  if aElement.ContextObj.BeginInternalEdit then try
//    if not Supports(aElement, IwbContainerElementRef, Container) then
//      Exit;
//
//    if Container.ElementCount < 1 then
//      Exit;
//
//    if not Supports(aElement, IwbMainRecord, MainRecord) then
//      Exit;
//
//    if MainRecord.IsDeleted then
//      Exit;
//
//    if not Container.ElementExists['DATA'] then
//      Exit;
//
//    FullParticleBirthRatio := Container.ElementNativeValues['DATA\Particle Shader - Full Particle Birth Ratio'];
//    PersistantParticleCount := Container.ElementNativeValues['DATA\Particle Shader - Persistant Particle Count'];
//
//    if ((FullParticleBirthRatio <> 0) and (FullParticleBirthRatio <= 1)) then begin
//      FullParticleBirthRatio := FullParticleBirthRatio * 78.0;
//      Container.ElementNativeValues['DATA\Particle Shader - Full Particle Birth Ratio'] := FullParticleBirthRatio;
//    end;
//
//    if ((PersistantParticleCount <> 0) and (PersistantParticleCount <= 1)) then begin
//      PersistantParticleCount := PersistantParticleCount * 78.0;
//      Container.ElementNativeValues['DATA\Particle Shader - Persistant Particle Count'] := PersistantParticleCount;
//    end;
//
//  finally
//    wbEndInternalEdit;
//  end;
//end;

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

function wbPubPackCNAMDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  rANAM: IwbRecord;
  ctype: string;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  rANAM := aElement.Container.RecordBySignature[ANAM];
  if not Assigned(rANAM) then
    Exit;

    ctype := rANAM.NativeValue;
    if ctype = 'Bool' then Result := 1 else
    if ctype = 'Int' then Result := 2 else
    if ctype = 'Float' then Result := 3 else
    if ctype = 'ObjectList' then Result := 3;
end;

function wbTypeDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container : IwbContainer;
  Element   : IwbElement;
begin
  Result := 0;

  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Element := Container.ElementByName['Type'];

  if Assigned(Element) then
    Result := Element.NativeValue
  else if wbMoreInfoForDecider then
    wbProgressCallback('"'+Container.Name+'" does not contain an element named Type');
end;

function wbREFRRecordFlagsDecider(const aElement: IwbElement): Integer;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lNAME := lMainRecord.ElementBySignature[NAME];
  if not Assigned(lNAME) then
    Exit;

  if not Supports(lNAME.LinksTo, IwbMainRecord, lMainRecord) then
    Exit;

  var lSig := lMainRecord.Signature;
  if lSig = ACTI then
    Result := 1
  else if (lSig = ADDN) or
          (lSig = ARTO) or
          (lSig = ASPC) or
          (lSig = FLOR) or
          (lSig = FURN) or
          (lSig = IDLM) or
          (lSig = SOUN) or
          (lSig = TACT) or
          (lSig = TXST)
  then
    Result := 2
  else if (lSig = ALCH) or
          (lSig = AMMO) or
          (lSig = APPA) or
          (lSig = ARMO) or
          (lSig = BOOK) or
          (lSig = INGR) or
          (lSig = KEYM) or
          (lSig = MISC) or
          (lSig = SCRL) or
          (lSig = SLGM) or
          (lSig = WEAP)
  then
    Result := 3
  else if lSig = CONT then
    Result := 4
  else if lSig = DOOR then
    Result := 5
  else if lSig = LIGH then
    Result := 6
  else if lSig = MSTT then
    Result := 7
  else if lSig = SCOL then
    Result := 8
  else if lSig = STAT then
    Result := 9
  else if lSig = TREE then
    Result := 10;
end;

function wbTintLayerToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;

  function GetCached(const aRaceID: string; aFemale: boolean): PwbFaceGenFeature;
  begin
    Result := aElement.ContextObj.FaceGenCache.Cached(fgkTintLayers, aRaceID, aFemale);
  end;

var
  Actor, Race       : IwbMainRecord;
  Element           : IwbElement;
  Container, Entry  : IwbContainerElementRef;
  Female, Female2   : Boolean;
  RaceID, EntryName : string;
  s                 : string;
  Cache             : PwbFaceGenFeature;
  Index             : Cardinal;
  i, j              : integer;
begin
  // defaults
  case aType of
    ctToStr, ctToSummary: Result := aInt.ToString;
    ctToEditValue: begin
      Result := aInt.ToString;
      Exit;
    end;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctCheck: Result := '<Warning: Could not resolve tint layer index ' + aInt.ToString + '>';
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;

  Actor := aElement.ContainingMainRecord;
  if not Assigned(Actor) then
    Exit;

  Female := Actor.ElementEditValues['ACBS\Flags\Female'] = '1';

  Element := Actor.ElementBySignature['RNAM'];
  if not Assigned(Element) then
    Exit;

  Element := Element.LinksTo;
  if not Supports(Element, IwbMainRecord, Race) then
    Exit;

  Race := Race.WinningOverride;
  RaceID := Race.EditorID;

  Cache := GetCached(RaceID, Female);

  // cache not found, fill with data from RACE
  if not Assigned(Cache) then begin

    for i := 0 to 1 do begin

      Female2 := i = 1;
      Cache := aElement.ContextObj.FaceGenCache.Append(fgkTintLayers, RaceID, Female2);

      if not Female2 then
        Element := Race.ElementByPath['Head Data\Male Head Data\Tint Masks']
      else
        Element := Race.ElementByPath['Head Data\Female Head Data\Tint Masks'];

      if not Supports(Element, IwbContainerElementRef, Container) then
        Continue;

      SetLength(Cache.Entries, Container.ElementCount);

      for j := 0 to Pred(Container.ElementCount) do begin
        // should never be false
        if not Supports(Container.Elements[j], IwbContainerElementRef, Entry) then
          Continue;
        Cache.Entries[j].Index := Entry.ElementNativeValues['Tint Layer\TINI'];
        s := Entry.ElementEditValues['Tint Layer\TINP'];
        // add texture name
        if s <> '' then
          s := '[' + s + '] ';
        s := s + ChangeFileExt(ExtractFileName(Entry.ElementEditValues['Tint Layer\TINT']), '');
        Cache.Entries[j].Name := s;
      end;
    end;

    Cache := GetCached(RaceID, Female);
  end;

  if not Assigned(Cache) then
    Exit;

  EntryName := '';
  Index := Cardinal(aInt);
  if Length(Cache.Entries) <> 0 then
    for i := Low(Cache.Entries) to High(Cache.Entries) do
      if Cache.Entries[i].Index = Index then begin
        EntryName := Cache.Entries[i].Name;
        Break;
      end;

  case aType of
    ctToStr, ctToSummary: begin
      if EntryName <> '' then
        Result := aInt.ToString + ' ' + EntryName
      else begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Tint Layer Index [' + aInt.ToString + '] not found in ' + Race.Name + '>';
      end;
    end;
    ctCheck: begin
      if EntryName = '' then
        Result := '<Tint Layer Index [' + aInt.ToString + '] not found in ' + Race.Name + '>'
      else
        Result := '';
    end;
    ctEditType: Result := 'ComboBox';
    ctEditInfo: begin
      Result := '';
      if Length(Cache.Entries) <> 0 then
        for i := Low(Cache.Entries) to High(Cache.Entries) do begin
          if Result <> '' then Result := Result + ',';
          Result := Result + '"' + IntToStr(Cache.Entries[i].Index) + ' ' + Cache.Entries[i].Name + '"';
        end;
    end;
  end;
end;

function CombineVarRecs(const a, b : array of const)
                                   : TVarRecs;
begin
  SetLength(Result, Length(a) + Length(b));
  if Length(a) > 0 then
    Move(a[0], Result[0], SizeOf(TVarRec) * Length(a));
  if Length(b) > 0 then
    Move(b[0], Result[Length(a)], SizeOf(TVarRec) * Length(b));
end;

function MakeVarRecs(const a : array of const)
                             : TVarRecs;
begin
  SetLength(Result, Length(a));
  if Length(a) > 0 then
    Move(a[0], Result[0], SizeOf(TVarRec) * Length(a));
end;

procedure wbLIGHDataFlagsAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if not (gcCommunityShaders in aElement.GameDefObj.Capabilities) then
    Exit;

  if VarSameValue(aOldValue and $4000, aNewValue and $4000) then
    Exit;

  var lContainer := aElement.Container as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lFalloff := lContainer.ElementByMemoryOrder[4];
  var lFOV := lContainer.ElementByMemoryOrder[5];
  var lFNAM := lMainRecord.ElementBySignature[FNAM];

  if (aNewValue and $4000) = 0 then begin
    lFalloff.Def.Name := 'Falloff Exponent';
    lFOV.Def.Name := 'FOV';
    if Assigned(lFNAM) then
      lFNAM.Def.Name := 'Fade Value';
  end else begin
    lFalloff.Def.Name := 'Inverse Square Falloff';
    lFOV.Def.Name := 'Size';
    if Assigned(lFNAM) then
      lFNAM.Def.Name := 'Intensity';
  end;
end;

function wbLIGHInverseSquareDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  if not (gcCommunityShaders in aElement.GameDefObj.Capabilities) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lDATA := lMainRecord.ElementBySignature[DATA] as IwbContainerElementRef;
  if not Assigned(lDATA) then
    Exit;

  var lFlags := lDATA.ElementByName['Flags'];
  if not Assigned(lFlags) then
    Exit;

  if (lFlags.NativeValue and $4000) <> 0 then
    Exit(1);
end;

procedure TwbGameDefTES5.ReferenceRecord(const aSignature: TwbSignature; const aName: string);
begin
  RegisterRefRecordDef(aSignature, aName,
    wbFlags(wbFlagsList([
    7,  'Turn Off Fire',
    10, 'Persistent',
    11, 'Initially Disabled',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'No Respawn'
    ], True, True)), [
    wbEDID,
    wbVMAD,
    wbFormIDCk(NAME, 'Projectile', [PROJ, HAZD]),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),
    wbOwnership([XRGD]),
    wbFloat(XHTW, 'Head-Tracking Weight'),
    wbFloat(XFVC, 'Favor Cost'),
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [REFR]),
        wbInteger('Type', itU32, wbFlags([
          'Reflection',
          'Refraction'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetOptionalFrom(1)
        .SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).SetSummaryName('References'),
    wbRArrayS('Linked References', wbStructSK(XLKR, [0], 'Linked Reference', [
      wbFormIDCk('Keyword/Ref', [KYWD, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA])
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(': ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),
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
    wbXESP,
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),
    wbEmpty(XIS2, 'Ignored by Sandbox'),
    wbFormIDCk(XLRT, 'Location Ref Type', [LCRT, NULL]),
    wbFormIDCk(XLRL, 'Location Reference', [LCRT, LCTN, NULL], False, cpBenignIfAdded),
    wbXLOD,
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;
end;

procedure TwbGameDefTES5.Define;
var
  s: string;
begin
  gdRecordFlags := wbInteger('Record Flags', itU32, wbFlags(wbFlagsList([])));

  gdMainRecordHeader := wbRecordHeader(RecordFlags);

  gdSizeOfMainRecordStruct := 24;

  wbNull := wbUnused(-255);
  wbLLCT := wbInteger(LLCT, 'Count', itU8, nil, cpBenign);
  wbCITC := wbInteger(CITC, 'Condition Count', itU32, nil, cpBenign);
  wbCITCReq := wbInteger( CITC, 'Condition Count', itU32, nil, cpBenign, True);
  wbLVLD := wbInteger(LVLD, 'Chance None', itU8, nil, cpNormal, True);

  wbSPCT := wbInteger(SPCT, 'Count', itU32, nil, cpBenign);
  wbSPLO := wbFormIDCk(SPLO, 'Actor Effect', [SPEL, SHOU, LVSP]);
  wbSPLOs := wbRArrayS('Actor Effects', wbSPLO).SetCountPath(SPCT);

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

  wbCNTO :=
    wbRStructExSK([0], [1], 'Item', [
      wbStructExSK(CNTO, [0], [1], 'Item', [
        wbFormIDCk('Item', [ARMO, AMMO, APPA, MISC, WEAP, BOOK, LVLI, KEYM, ALCH, INGR, LIGH, SLGM, SCRL]),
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
  wbCOCT := wbInteger(COCT, 'Count', itU32, nil, cpBenign);
  wbCNTOs := wbRArrayS('Items', wbCNTO).SetCountPath('COCT');

  wbCNTONoReach :=
    wbRStructExSK([0], [1], 'Item', [
      wbStructExSK(CNTO, [0], [1], 'Item', [
        wbFormIDCkNoReach('Item', [ARMO, AMMO, APPA, MISC, WEAP, BOOK, LVLI, KEYM, ALCH, INGR, LIGH, SLGM, SCRL]),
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
  wbCNTOsNoReach := wbRArrayS('Items', wbCNTONoReach).SetCountPath('COCT');

  wbArmorTypeEnum := wbEnum([
    'Light Armor',
    'Heavy Armor',
    'Clothing'
  ]);

  {>>> When NAME is user defined these will be incorrect <<<}
  wbBipedObjectEnum := wbEnum([
    '30 - Head',
    '31 - Hair',
    '32 - Body',
    '33 - Hands',
    '34 - Forearms',
    '35 - Amulet',
    '36 - Ring',
    '37 - Feet',
    '38 - Calves',
    '39 - Shield',
    '40 - Tail',
    '41 - LongHair',
    '42 - Circlet',
    '43 - Ears',
    '44 - Unnamed',
    '45 - Unnamed',
    '46 - Unnamed',
    '47 - Unnamed',
    '48 - Unnamed',
    '49 - Unnamed',
    '50 - DecapitateHead',
    '51 - Decapitate',
    '52 - Unnamed',
    '53 - Unnamed',
    '54 - Unnamed',
    '55 - Unnamed',
    '56 - Unnamed',
    '57 - Unnamed',
    '58 - Unnamed',
    '59 - Unnamed',
    '60 - Unnamed',
    '61 - FX01'
  ], [
    -1, 'None'
  ]);

  wbBipedObjectFlags := wbFlags([
    {0x00000001} '30 - Head',
    {0x00000002} '31 - Hair',
    {0x00000004} '32 - Body',
    {0x00000008} '33 - Hands',
    {0x00000010} '34 - Forearms',
    {0x00000020} '35 - Amulet',
    {0x00000040} '36 - Ring',
    {0x00000080} '37 - Feet',
    {0x00000100} '38 - Calves',
    {0x00000200} '39 - Shield',
    {0x00000400} '40 - Tail',
    {0x00000800} '41 - LongHair',
    {0x00001000} '42 - Circlet',
    {0x00002000} '43 - Ears',
    {0x00004000} '44 - Unnamed',
    {0x00008000} '45 - Unnamed',
    {0x00010000} '46 - Unnamed',
    {0x00020000} '47 - Unnamed',
    {0x00040000} '48 - Unnamed',
    {0x00080000} '49 - Unnamed',
    {0x00100000} '50 - DecapitateHead',
    {0x00200000} '51 - Decapitate',
    {0x00400000} '52 - Unnamed',
    {0x00800000} '53 - Unnamed',
    {0x01000000} '54 - Unnamed',
    {0x02000000} '55 - Unnamed',
    {0x04000000} '56 - Unnamed',
    {0x08000000} '57 - Unnamed',
    {0x10000000} '58 - Unnamed',
    {0x20000000} '59 - Unnamed',
    {0x40000000} '60 - Unnamed',
    {0x80000000} '61 - FX01'
  ], True);

  wbFirstPersonFlagsU32 := wbInteger('First Person Flags', itU32, wbBipedObjectFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbBODT := wbStruct(BODT, 'Body Template', [
    wbFirstPersonFlagsU32.IncludeFlag(dfSummaryNoName),
    wbInteger('General Flags', itU8, wbFlags([
      {0x00000001}'(ARMA)Modulates Voice', {>>> From ARMA <<<}
      {0x00000002}'Unknown 2',
      {0x00000004}'Unknown 3',
      {0x00000008}'Unknown 4',
      {0x00000010}'(ARMO)Non-Playable', {>>> From ARMO <<<}
      {0x00000020}'Unknown 6',
      {0x00000040}'Unknown 7',
      {0x00000080}'Unknown 8'
    ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbUnused(3),
    wbInteger('Armor Type', itU32, wbArmorTypeEnum).IncludeFlag(dfSummaryNoName)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([0, 3, 1])
    .SetSummaryPrefixSuffixOnValue(1, '{', '}')
    .IncludeFlagOnValue(dfSummaryMembersAsList)
    .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse);

  wbBOD2 := wbStruct(BOD2, 'Biped Body Template', [
    wbFirstPersonFlagsU32,
    wbInteger('Armor Type', itU32, wbArmorTypeEnum)
  ], cpNormal, False)
  .SetSummaryKeyOnValue([1, 0])
  .SetSummaryPrefixSuffixOnValue(0, '(', ')')
  .IncludeFlagOnValue(dfSummaryMembersNoName);

  wbBODTBOD2 :=
    wbRUnion('Biped Body Template', [
      wbStruct(BOD2, 'Biped Body Template', [
        wbFirstPersonFlagsU32,
        wbInteger('General Flags', it0, wbFlags([
          {0x00000001}'(ARMA)Modulates Voice', {>>> From ARMA <<<}
          {0x00000002}'Unknown 2',
          {0x00000004}'Unknown 3',
          {0x00000008}'Unknown 4',
          {0x00000010}'(ARMO)Non-Playable', {>>> From ARMO <<<}
          {0x00000020}'Unknown 6',
          {0x00000040}'Unknown 7',
          {0x00000080}'Unknown 8'
        ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbUnused,
        wbInteger('Armor Type', itU32, wbArmorTypeEnum)
      ], cpNormal, True)
        .SetSummaryKeyOnValue([3, 0])
        .SetSummaryPrefixSuffixOnValue(0, '(', ')')
        .IncludeFlagOnValue(dfSummaryMembersNoName),
      wbStruct(BODT, 'Body Template', [
        wbFirstPersonFlagsU32,
        wbInteger('General Flags', itU8, wbFlags([
          {0x00000001}'(ARMA)Modulates Voice', {>>> From ARMA <<<}
          {0x00000002}'Unknown 2',
          {0x00000004}'Unknown 3',
          {0x00000008}'Unknown 4',
          {0x00000010}'(ARMO)Non-Playable', {>>> From ARMO <<<}
          {0x00000020}'Unknown 6',
          {0x00000040}'Unknown 7',
          {0x00000080}'Unknown 8'
        ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbUnused(3),
        wbInteger('Armor Type', itU32, wbArmorTypeEnum)
      ]).SetOptionalFrom(3)
        .SetSummaryKeyOnValue([3, 0])
        .SetSummaryPrefixSuffixOnValue(0, '(', ')')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .SetRequired
    ]).SetRequired;

  wbDODT := wbStruct(DODT, 'Decal Data', [
    wbFloat('Min Width'),
    wbFloat('Max Width'),
    wbFloat('Min Height'),
    wbFloat('Max Height'),
    wbFloat('Depth'),
    wbFloat('Shininess'),
    wbStruct('Parallax', [
      wbFloat('Scale'),
      wbInteger('Passes', itU8) {>>> This can't be higher than 30 <<<}
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger('Flags', itU8, wbFlags([
      {0x01}'Parallax',
      {0x02}'Alpha - Blending',
      {0x04}'Alpha - Testing',
      {0x08}'No Subtextures'
    ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbByteArray('Unknown', 2),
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

  IgnoreRecords.Add(XXXX);

  wbSoundLevelEnum := wbEnum([
     'Loud',
     'Normal',
     'Silent',
     'Very Loud'
    ]);

  wbEntryPointsEnum := wbEnum([
    { 0} 'Calculate Weapon Damage',
    { 1} 'Calculate My Critical Hit Chance',
    { 2} 'Calculate My Critical Hit Damage',
    { 3} 'Calculate Mine Explode Chance',
    { 4} 'Adjust Limb Damage',
    { 5} 'Adjust Book Skill Points',
    { 6} 'Mod Recovered Health',
    { 7} 'Get Should Attack',
    { 8} 'Mod Buy Prices',
    { 9} 'Add Leveled List On Death',
    {10} 'Get Max Carry Weight',
    {11} 'Mod Addiction Chance',
    {12} 'Mod Addiction Duration',
    {13} 'Mod Positive Chem Duration',
    {14} 'Activate',
    {15} 'Ignore Running During Detection',
    {16} 'Ignore Broken Lock',
    {17} 'Mod Enemy Critical Hit Chance',
    {18} 'Mod Sneak Attack Mult',
    {19} 'Mod Max Placeable Mines',
    {20} 'Mod Bow Zoom',
    {21} 'Mod Recover Arrow Chance',
    {22} 'Mod Skill Use',
    {23} 'Mod Telekinesis Distance',
    {24} 'Mod Telekinesis Damage Mult',
    {25} 'Mod Telekinesis Damage',
    {26} 'Mod Bashing Damage',
    {27} 'Mod Power Attack Stamina',
    {28} 'Mod Power Attack Damage',
    {29} 'Mod Spell Magnitude',
    {30} 'Mod Spell Duration',
    {31} 'Mod Secondary Value Weight',
    {32} 'Mod Armor Weight',
    {33} 'Mod Incoming Stagger',
    {34} 'Mod Target Stagger',
    {35} 'Mod Attack Damage',
    {36} 'Mod Incoming Damage',
    {37} 'Mod Target Damage Resistance',
    {38} 'Mod Spell Cost',
    {39} 'Mod Percent Blocked',
    {40} 'Mod Shield Deflect Arrow Chance',
    {41} 'Mod Incoming Spell Magnitude',
    {42} 'Mod Incoming Spell Duration',
    {43} 'Mod Player Intimidation',
    {44} 'Mod Player Reputation',
    {45} 'Mod Favor Points',
    {46} 'Mod Bribe Amount',
    {47} 'Mod Detection Light',
    {48} 'Mod Detection Movement',
    {49} 'Mod Soul Gem Recharge',
    {50} 'Set Sweep Attack',
    {51} 'Apply Combat Hit Spell',
    {52} 'Apply Bashing Spell',
    {53} 'Apply Reanimate Spell',
    {54} 'Set Boolean Graph Variable',
    {55} 'Mod Spell Casting Sound Event',
    {56} 'Mod Pickpocket Chance',
    {57} 'Mod Detection Sneak Skill',
    {58} 'Mod Falling Damage',
    {59} 'Mod Lockpick Sweet Spot',
    {60} 'Mod Sell Prices',
    {61} 'Can Pickpocket Equipped Item',
    {62} 'Mod Lockpick Level Allowed',
    {63} 'Set Lockpick Starting Arc',
    {64} 'Set Progression Picking',
    {65} 'Make Lockpicks Unbreakable',
    {66} 'Mod Alchemy Effectiveness',
    {67} 'Apply Weapon Swing Spell',
    {68} 'Mod Commanded Actor Limit',
    {69} 'Apply Sneaking Spell',
    {70} 'Mod Player Magic Slowdown',
    {71} 'Mod Ward Magicka Absorption Pct',
    {72} 'Mod Initial Ingredient Effects Learned',
    {73} 'Purify Alchemy Ingredients',
    {74} 'Filter Activation',
    {75} 'Can Dual Cast Spell',
    {76} 'Mod Tempering Health',
    {77} 'Mod Enchantment Power',
    {78} 'Mod Soul Pct Captured to Weapon',
    {79} 'Mod Soul Gem Enchanting',
    {80} 'Mod # Applied Enchantments Allowed',
    {81} 'Set Activate Label',
    {82} 'Mod Shout OK',
    {83} 'Mod Poison Dose Count',
    {84} 'Should Apply Placed Item',
    {85} 'Mod Armor Rating',
    {86} 'Mod Lockpicking Crime Chance',
    {87} 'Mod Ingredients Harvested',
    {88} 'Mod Spell Range (Target Loc.)',
    {89} 'Mod Potions Created',
    {90} 'Mod Lockpicking Key Reward Chance',
    {91} 'Allow Mount Actor'
  ]);

  wbLocationEnum := wbEnum([
    {0} 'Near reference',
    {1} 'In cell',
    {2} 'Near package start location',
    {3} 'Near editor location',
    {4} 'Object ID',
    {5} 'Object Type',
    {6} 'Near linked reference',
    {7} 'At package location',
    {8} 'Alias (reference)',
    {9} 'Alias (location)',
   {10} 'Unknown 10',
   {11} 'Unknown 11',
   {12} 'Near self'
  ]);

  wbObjectTypeEnum :=
    wbEnum([
    {0}  'None',
    {1}  'Activators',
    {2}  'Armor',
    {3}  'Books',
    {4}  'Containers',
    {5}  'Doors',
    {6}  'Ingredients',
    {7}  'Lights',
    {8}  'Miscellaneous',
    {9}  'Flora',
    {10} 'Furniture',
    {11} 'Weapons: Any',
    {12} 'Ammo',
    {13} 'Keys',
    {14} 'Alchemy',
    {15} 'Food',
    {16} 'All: Combat Wearable',
    {17} 'All: Wearable',
    {18} 'Weapons: None',
    {19} 'Weapons: Melee',
    {20} 'Weapons: Ranged',
    {21} 'Spells: Any',
    {22} 'Spells: Range Target',
    {23} 'Spells: Range Touch',
    {24} 'Spells: Range Self',
    {25} 'Actors: Any',
    {26} 'Furniture: Beds',
    {27} 'Furniture: Chairs',
    {28} 'Shouts'
    ]);

  wbEmotionTypeEnum := wbEnum([
    {0} 'Neutral',
    {1} 'Anger',
    {2} 'Disgust',
    {3} 'Fear',
    {4} 'Sad',
    {5} 'Happy',
    {6} 'Surprise',
    {7} 'Puzzled'
  ]);

  wbFurnitureAnimEnum := wbEnum([
    {0} '',
    {1} 'Sit',
    {2} 'Lay',
    {3} '',
    {4} 'Lean'
  ]);

  wbWardStateEnum := wbEnum([
    'None',
    'Absorb',
    'Break'
  ]);

  gdEventFunctionEnum := wbEnum([
    'GetIsID',
    'IsInList',
    'GetValue',
    'HasKeyword',
    'GetItemValue'
  ]);

  // Event member names and availability are different depending on event type
  // Using generic names for the last 3 of them: Form, Value1, Value2
  gdEventMemberEnum := wbEnum([], [
    $0000, 'None',
    $3152, 'Actor 1',        //R1
    $3252, 'Actor 2',        //R2
    $314F, 'Created Object', //O1
    $3146, 'Form',           //F1
    $314B, 'Keyword',        //K1
    $314C, 'Location 1',     //L1
    $324C, 'Location 2',     //L2
    $3151, 'Quest',          //Q1
    $3156, 'Value 1',        //V1
    $3256, 'Value 2'         //V2
  ]);

  wbWeaponAnimTypeEnum := wbEnum([
    {0} 'HandToHandMelee',
    {1} 'OneHandSword',
    {2} 'OneHandDagger',
    {3} 'OneHandAxe',
    {4} 'OneHandMace',
    {5} 'TwoHandSword',
    {6} 'TwoHandAxe',
    {7} 'Bow',
    {8} 'Staff',
    {9} 'Crossbow'
  ]);

  wbEDID := wbStringKC(EDID, 'Editor ID', 0, cpOverride).IncludeFlag(dfKeepInPartialForm) as IwbSubRecordDef;
  wbFULL := wbLStringKC(FULL, 'Name', 0, cpTranslate);
  wbFULLReq := wbLStringKC(FULL, 'Name', 0, cpTranslate, True);
  wbDESC := wbLStringKC(DESC, 'Description', 0, cpTranslate);
  wbDESCReq := wbLStringKC(DESC, 'Description', 0, cpTranslate, True);
  wbXSCL := wbFloat(XSCL, 'Scale').SetNormalizer(wbNormalizeToRange(0.0, 10.0));

  var wbScriptObjectSignatures : TwbSignatures := [
    AACT,ACHR,ACTI,ALCH,AMMO,APPA,ARMO,ASTP,AVIF,BOOK,CELL,CLAS,CONT,DIAL,DOOR,ECZN,EFSH,ENCH,EXPL,FACT,FLOR,FLST,FURN,GLOB,HAZD,IDLE,IMAD,INGR,IPDS,KEYM,KYWD,LCRT,LCTN,LIGH,LVLI,LVLN,MESG,MGEF,MISC,MSTT,MUSC,NPC_,OTFT,PACK,PERK,PGRE,PHZD,PLYR,PROJ,QUST,RACE,REFR,RFCT,SCEN,SCRL,SHOU,SLGM,SNCT,SNDR,SOUN,SPEL,SPGD,STAT,TACT,TREE,TXST,VTYP,WEAP,WOOP,WRLD,WTHR,NULL
  ];

  wbScriptPropertyObject := wbUnion('Object Union', wbScriptObjFormatDecider, [
    wbStructSK([2, 1], 'Object v2', [
      wbUnused(2),
      wbInteger('Alias', itS16, wbScriptObjectAliasToStr, wbAliasToInt)
        .SetDefaultEditValue('None')
        .SetLinksToCallback(wbScriptObjectAliasLinksTo)
        .SetToStr(wbScriptObjectAliasSummary)
        .IncludeFlag(dfSummaryExcludeEmpty),
      wbFormIDCk('FormID', wbScriptObjectSignatures, True).SetFormIDFilter(wbVMADObjectFilter)
    ], [2, 1, 0])
      .SetSummaryKey([1, 2])
      .SetSummaryMemberPrefixSuffix(2, '', '')
      .SetSummaryMemberPrefixSuffix(1, 'Alias[', '] on')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey),
    wbStructSK([0, 1], 'Object v1', [
      wbFormIDCk('FormID', wbScriptObjectSignatures, True).SetFormIDFilter(wbVMADObjectFilter),
      wbInteger('Alias', itS16, wbScriptObjectAliasToStr, wbAliasToInt)
        .SetDefaultEditValue('None')
        .SetLinksToCallback(wbScriptObjectAliasLinksTo)
        .SetToStr(wbScriptObjectAliasSummary)
        .IncludeFlag(dfSummaryExcludeEmpty),
      wbUnused(2)
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '', '')
      .SetSummaryMemberPrefixSuffix(1, 'Alias[', '] on')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
  ]);

  wbScriptEntry := wbStructSK([0], 'Script', [
    wbLenString('ScriptName', 2),
    wbInteger('Flags', itU8,
      wbEnum([
      {0} 'Local',
      {1} 'Inherited',
      {2} 'Removed',
      {3} 'Inherited and Removed'
      ])),
    wbArrayS('Properties',
      wbStructSK([0], 'Property', [
        wbLenString('propertyName', 2),
        wbInteger('Type', itU8,
          wbEnumSummary([
          {0} 'None', '',
          {1} 'Object', '',
          {2} 'String', '',
          {3} 'Int32', '',
          {4} 'Float', '',
          {5} 'Bool', ''
          ], [
          11, 'Array of Object', 'Object[]',
          12, 'Array of String', 'String[]',
          13, 'Array of Int32', 'Int32[]',
          14, 'Array of Float', 'Float[]',
          15, 'Array of Bool', 'Bool[]'
          ])
        ).SetAfterSet(wbScriptPropertyTypeAfterSet),
        wbInteger('Flags', itU8,
          wbEnum([
          {0} '',
          {1} 'Edited',
          {2} '',
          {3} 'Removed'
          ])
        ).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbScriptPropertyFlagsToStr).SetDefaultEditValue('Edited'),
        wbUnion('Value', wbScriptPropertyDecider, [
         {0}  wbNull,
         {1}  wbScriptPropertyObject,
         {2}  wbLenString('String', 2).OverrideEncoding(wbEncodingVMAD),
         {3}  wbInteger('Int32', itS32),
         {4}  wbFloat('Float'),
         {5}  wbInteger('Bool', itU8, wbBoolEnum),
         {11} wbArray('Array of Object', wbScriptPropertyObject, -1).SetSummaryName('Objects'),
         {12} wbArray('Array of String', wbLenString('Element', 2).OverrideEncoding(wbEncodingVMAD), -1).SetSummaryName('Strings'),
         {13} wbArray('Array of Int32', wbInteger('Element', itS32), -1).SetSummaryName('Integers'),
         {14} wbArray('Array of Float', wbFloat('Element'), -1).SetSummaryName('Floats'),
         {15} wbArray('Array of Bool', wbInteger('Element', itU8, wbBoolEnum), -1).SetSummaryName('Bools')
        ])
      ]).SetSummaryKey([1, 3, 2])
        .SetSummaryMemberPrefixSuffix(2, '{', '}')
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(3, '= ', '')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpScriptProperties in DefineOptions.Collapse),
    -2).SetSummaryPassthroughMaxLength(80)
       .SetSummaryPassthroughMaxDepth(1)
  ]).SetSummaryKey([2])
    .SetSummaryMemberPrefixSuffix(2, '(', ')')
    .SetSummaryDelimiter('')
    .IncludeFlag(dfCollapsed, clpScriptEntry in DefineOptions.Collapse)
    .IncludeFlag(dfSummaryMembersNoName);

  {>>> http://www.uesp.net/wiki/Tes5Mod:Mod_File_Format/VMAD_Field <<<}
  var wbVMADVersion :=
    wbInteger('Version', itS16, nil, cpIgnore)
      .SetDefaultNativeValue(5)
      .IncludeFlag(dfSkipImplicitEdit);

  var wbVMADObjectFormat :=
    wbInteger('Object Format', itS16, nil, cpIgnore)
      .SetDefaultNativeValue(2)
      .IncludeFlag(dfSkipImplicitEdit);

  var wbVMADScripts :=
    wbArrayS('Scripts', wbScriptEntry, -2).SetSummaryPassthroughMaxLength(100);

  wbVMAD := wbStruct(VMAD, 'Virtual Machine Adapter', [
    wbVMADVersion,
    wbVMADObjectFormat,
    wbVMADScripts
  ]).SetSummaryKeyOnValue([2]);

  wbVMADFragmentedINFO := wbStruct(VMAD, 'Virtual Machine Adapter', [
    wbVMADVersion,
    wbVMADObjectFormat,
    wbVMADScripts,
    wbStruct('Script Fragments', [
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(2),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'OnBegin',
        {1} 'OnEnd'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbLenString('FileName', 2),
      wbArray('Fragments',  // Do NOT sort, ordered OnBegin, OnEnd
        wbStruct('Fragment', [
          wbUnknown(1),
          wbLenString('ScriptName', 2),
          wbLenString('FragmentName', 2)
        ]).SetSummaryKey([1, 2])
          .SetSummaryMemberPrefixSuffix(1, '', ':')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpFragments in DefineOptions.Collapse),
      [], wbScriptFragmentsInfoCounter).IncludeFlag(dfNoMove)
    ]).SetSummaryKey([1, 2, 3])
      .IncludeFlag(dfSummaryMembersNoName)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([2, 3]);

  wbVMADFragmentedPACK := wbStruct(VMAD, 'Virtual Machine Adapter', [
    wbVMADVersion,
    wbVMADObjectFormat,
    wbVMADScripts,
    wbStruct('Script Fragments', [
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(2),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'OnBegin',
        {1} 'OnEnd',
        {2} 'OnChange'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbLenString('FileName', 2),
      wbArray('Fragments',  // Do NOT sort, ordered OnBegin, OnEnd, OnChange
        wbStruct('Fragment', [
          wbUnknown(1),
          wbLenString('ScriptName', 2),
          wbLenString('FragmentName', 2)
        ]).SetSummaryKey([1, 2])
          .SetSummaryMemberPrefixSuffix(1, '', ':')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpFragments in DefineOptions.Collapse),
      [], wbScriptFragmentsPackCounter).IncludeFlag(dfNoMove)
    ]).SetSummaryKey([1, 2, 3])
      .IncludeFlag(dfSummaryMembersNoName)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([2, 3]);

  wbVMADFragmentedPERK := wbStruct(VMAD, 'Virtual Machine Adapter', [
    wbVMADVersion,
    wbVMADObjectFormat,
    wbVMADScripts,
    wbStruct('Script Fragments', [
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(2),
      wbLenString('FileName', 2),
      wbArrayS('Fragments',
        wbStructSK([0], 'Fragment', [
          wbInteger('Fragment Index', itU32),
          wbUnknown(1),
          wbLenString('ScriptName', 2),
          wbLenString('FragmentName', 2)
        ]).SetSummaryKey([2, 3])
          .SetSummaryMemberPrefixSuffix(0, '[', ']')
          .SetSummaryMemberPrefixSuffix(2, ' ', ':')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfArrayCanBeEmpty)
          .IncludeFlag(dfCollapsed, clpFragments in DefineOptions.Collapse)
          .IncludeFlag(dfSummaryMembersNoName),
      -2)
    ]).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersNoName)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([2, 3]);

  wbVMADFragmentedQUST := wbStruct(VMAD, 'Virtual Machine Adapter', [
    wbVMADVersion,
    wbVMADObjectFormat,
    wbVMADScripts,
    wbStruct('Script Fragments', [
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(2),
      wbInteger('FragmentCount', itU16, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),
      wbLenString('FileName', 2),
      wbArrayS('Fragments',
        wbStructSK([0, 1], 'Fragment', [
          wbInteger('Quest Stage', itU32),
          wbInteger('Log Entry', itU32),
          wbUnknown(1),
          wbLenString('ScriptName', 2),
          wbLenString('FragmentName', 2)
        ]).SetSummaryKey([3, 4])
          .SetSummaryMemberPrefixSuffix(0, '[', '/')
          .SetSummaryMemberPrefixSuffix(1, '', ']')
          .SetSummaryMemberPrefixSuffix(3, ' ', ':')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpFragments in DefineOptions.Collapse)
      ).SetCountPath('FragmentCount', True)
    ]).SetSummaryKey([2, 3])
      .IncludeFlag(dfSummaryMembersNoName),
    wbArrayS('Aliases',
      wbStructSK([0], 'Alias', [
        wbScriptPropertyObject.IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        wbVMADVersion,
        wbVMADObjectFormat,
        wbArrayS('Alias Scripts', wbScriptEntry, -2)
      ]).SetSummaryKey([0, 3])
        .SetSummaryMemberPrefixSuffix(3, 'Script:(', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName),
    -2)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([2, 3, 4]);

  wbVMADFragmentedSCEN := wbStruct(VMAD, 'Virtual Machine Adapter', [
    wbVMADVersion,
    wbVMADObjectFormat,
    wbVMADScripts,
    wbStruct('Script Fragments', [
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(2),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'OnBegin',
        {1} 'OnEnd'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbLenString('FileName', 2),
      wbArray('Fragments',  // Do NOT sort, ordered OnBegin, OnEnd
        wbStruct('Fragment', [
          wbUnknown(1),
          wbLenString('ScriptName', 2),
          wbLenString('FragmentName', 2)
        ]).SetSummaryKey([1, 2])
          .SetSummaryMemberPrefixSuffix(1, '', ':')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpFragments in DefineOptions.Collapse),
      [], wbScriptFragmentsSceneCounter).IncludeFlag(dfNoMove),
      wbArrayS('Phase Fragments',
        wbStructSK([1, 0], 'Phase Fragment', [
          wbInteger('Phase Flag', itU8,
            wbFlags([
            {0} 'OnStart',
            {1} 'OnCompletion'
            ])
          ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbInteger('Phase Index', itU32),
          wbUnknown(1),
          wbLenString('ScriptName', 2),
          wbLenString('FragmentName', 2)
        ]).SetSummaryKey([3, 4])
          .SetSummaryMemberPrefixSuffix(0, '', ']')
          .SetSummaryMemberPrefixSuffix(1, '[', ':')
          .SetSummaryMemberPrefixSuffix(3, ' ', ':')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpFragments in DefineOptions.Collapse),
      -2)
    ]).SetSummaryKey([1, 2, 3, 4])
      .IncludeFlag(dfSummaryMembersNoName)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([2, 3]);

  wbAttackData := wbRStructSK([1], 'Attack', [
    wbStruct(ATKD, 'Attack Data', [
      wbFloat('Damage Mult'),
      wbFloat('Attack Chance'),
      wbFormIDCk('Attack Spell', [SPEL, SHOU, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Attack Flags', itU32, wbFlags([
        {0x00000001} 'Ignore Weapon',
        {0x00000002} 'Bash Attack',
        {0x00000004} 'Power Attack',
        {0x00000008} 'Left Attack',
        {0x00000010} 'Rotating Attack',
        {0x00000020} 'Unknown 5',
        {0x00000040} 'Unknown 6',
        {0x00000080} 'Unknown 7',
        {0x00000100} 'Unknown 8',
        {0x00000200} 'Unknown 9',
        {0x00000400} 'Unknown 10',
        {0x00000800} 'Unknown 11',
        {0x00001000} 'Unknown 12',
        {0x00002000} 'Unknown 13',
        {0x00004000} 'Unknown 14',
        {0x00008000} 'Unknown 15',
        {0x00010000} 'Unknown 16',
        {0x00020000} 'Unknown 17',
        {0x00040000} 'Unknown 18',
        {0x00080000} 'Unknown 19',
        {0x00100000} 'Unknown 20',
        {0x00200000} 'Unknown 21',
        {0x00400000} 'Unknown 22',
        {0x00800000} 'Unknown 23',
        {0x01000000} 'Unknown 24',
        {0x02000000} 'Unknown 25',
        {0x04000000} 'Unknown 26',
        {0x08000000} 'Unknown 27',
        {0x10000000} 'Unknown 28',
        {0x20000000} 'Unknown 29',
        {0x40000000} 'Unknown 30',
        {0x80000000} 'Override Data'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Attack Angle'),
      wbFloat('Strike Angle'),
      wbFloat('Stagger'),
      wbFormIDCk('Attack Type', [KYWD, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFloat('Knockdown'),
      wbFloat('Recovery Time'),
      wbFloat('Stamina Mult')
    ]).SetSummaryKeyOnValue([0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse),
    wbString(ATKE, 'Attack Event')
  ]).SetSummaryKey([1, 0])
    .SetSummaryMemberPrefixSuffix(1, '', ':')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse);

  wbPLDT := wbStruct(PLDT, 'Location', [
    wbInteger('Type', itS32, wbLocationEnum),
    wbUnion('Location Value', wbTypeDecider, [
      {0} wbFormIDCkNoReach('Reference', [DOOR, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),
      {1} wbFormIDCkNoReach('Cell', [CELL]),
      {2} wbByteArray('Near Package Start Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {3} wbByteArray('Near Editor Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {4} wbFormIDCkNoReach('Object ID', [ACTI, DOOR, STAT, MSTT, FURN, SPEL, SCRL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, BOOK, KEYM, ALCH, LIGH, FACT, FLST, IDLM, SHOU]),
      {5} wbInteger('Object Type', itU32, wbObjectTypeEnum),
      {6} wbFormIDCk('Keyword', [KYWD,NULL]),
      {7} wbUnused(4).SetToStr(wbNothingWithout([])),
      {8} wbInteger('Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
      {9} wbInteger('Reference', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
     {10} wbByteArray('Unknown', 4, cpIgnore),
     {11} wbByteArray('Unknown', 4, cpIgnore),
     {12} wbByteArray('Unknown', 4, cpIgnore).SetToStr(wbNothingWithout([]))
    ]).IncludeFlag(dfSummaryExcludeEmpty),
    wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty)
  ]).SetSummaryKeyOnValue([0, 1, 2])
    .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
    .SetSummaryDelimiterOnValue(' ')
    .IncludeFlagOnValue(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  wbPLVD := wbStruct(PLVD, 'Location', [
    wbInteger('Type', itS32, wbLocationEnum),
    wbUnion('Location Value', wbTypeDecider, [
      {0} wbFormIDCkNoReach('Reference', [ACHR, DOOR, PARW, PBAR, PBEA, PCON, PFLA, PGRE, PHZD, PLYR, PMIS, REFR]),
      {1} wbFormIDCkNoReach('Cell', [CELL]),
      {2} wbByteArray('Near Package Start Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {3} wbByteArray('Near Editor Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {4} wbFormIDCkNoReach('Object ID', [ACTI, ALCH, AMMO, ARMO, BOOK, CONT, DOOR, FACT, FLST, FURN, IDLM, INGR, KEYM, LIGH, MISC, MSTT, NPC_, SCRL, SHOU, SPEL, STAT, WEAP]),
      {5} wbInteger('Object Type', itU32, wbObjectTypeEnum),
      {6} wbFormIDCk('Keyword', [KYWD,NULL]),
      {7} wbUnused(4).SetToStr(wbNothingWithout([])),
      {8} wbInteger('Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
      {9} wbInteger('Reference', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
     {10} wbByteArray('Unknown', 4, cpIgnore),
     {11} wbByteArray('Unknown', 4, cpIgnore),
     {12} wbByteArray('Unknown', 4, cpIgnore).SetToStr(wbNothingWithout([]))
    ]).IncludeFlag(dfSummaryExcludeEmpty),
    wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty)
  ]).SetSummaryKeyOnValue([0, 1, 2])
    .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
    .SetSummaryDelimiterOnValue(' ')
    .IncludeFlagOnValue(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  wbMO2S := wbArrayS(MO2S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO3S := wbArrayS(MO3S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO4S := wbArrayS(MO4S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMO5S := wbArrayS(MO5S, 'Alternate Textures', wbAlternateTexture, -1);
  wbMODS := wbArrayS(MODS, 'Alternate Textures', wbAlternateTexture, -1);

  wbMODD :=
    wbInteger(MODD, 'FaceGen Model Flags', itU8, wbFlags([
      'Head',
      'Torso',
      'Right Hand',
      'Left Hand'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbDMDSs := wbArrayS(DMDS, 'Alternate Textures', wbAlternateTexture, -1);

  wbDEST := wbRStruct('Destructible', [
    wbStruct(DEST, 'Header', [
      wbInteger('Health', itS32),
      wbInteger('DEST Count', itU8),
      wbInteger('VATS Targetable', itU8, wbBoolEnum),
      wbByteArray('Unknown', 2)
    ]).SetSummaryKeyOnValue([0])
      .SetSummaryPrefixSuffixOnValue(0,'Health ','')
      .IncludeFlag(dfCollapsed, clpDestruction in DefineOptions.Collapse),
    wbRArray('Stages',
      wbRStruct('Stage', [
        wbStruct(DSTD, 'Destruction Stage Data', [
          wbInteger('Health %', itU8),
          wbInteger('Index', itU8),
          wbInteger('Model Damage Stage', itU8),
          wbInteger('Flags', itU8, wbFlags([
            'Cap Damage',
            'Disable',
            'Destroy',
            'Ignore External Dmg'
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
          wbModelInfo(DMDT),
          wbDMDSs
        ]).SetSummaryKey([0])
          .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
        wbEmpty(DSTF, 'End Marker', cpNormal, True)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersNoName)
    )
  ]).SetSummaryKey([0, 1])
    .SetSummaryDelimiter(': ')
    .IncludeFlag(dfSummaryMembersNoName);

  wbXESP := wbStruct(XESP, 'Enable Parent', [
    wbFormIDCk('Reference', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),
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

  wbSubtypeNamesEnum := wbEnum([], [
    Sig2Int('ACAC'), 'ActorCollidewithActor',
    Sig2Int('ACYI'), 'AcceptYield',
    Sig2Int('AGRE'), 'Agree',
    Sig2Int('ALIL'), 'AlertIdle',
    Sig2Int('ALKL'), 'AllyKilled',
    Sig2Int('ALTC'), 'AlertToCombat',
    Sig2Int('ALTN'), 'AlertToNormal',
    Sig2Int('ASKF'), 'Ask Favor',
    Sig2Int('ASKG'), 'Ask Gift',
    Sig2Int('ASNC'), 'AssaultNC',
    Sig2Int('ASSA'), 'Assault',
    Sig2Int('ATCK'), 'Attack',
    Sig2Int('AVTH'), 'AvoidThreat',
    Sig2Int('BAEX'), 'BarterExit',
    Sig2Int('BASH'), 'Bash',
    Sig2Int('BLED'), 'BleedOut',
    Sig2Int('BLOC'), 'Block',
    Sig2Int('BREA'), 'EnterSprintBreath',
    Sig2Int('BRIB'), 'Bribe',
    Sig2Int('COLO'), 'CombatToLost',
    Sig2Int('COTN'), 'CombatToNormal',
    Sig2Int('CUST'), 'Custom',
    Sig2Int('DEOB'), 'DestroyObject',
    Sig2Int('DETH'), 'Death',
    Sig2Int('DFDA'), 'DetectFriendDie',
    Sig2Int('ENBZ'), 'EnterBowZoomBreath',
    Sig2Int('EXBZ'), 'ExitBowZoomBreath',
    Sig2Int('FAVO'), 'Favor',
    Sig2Int('FEXT'), 'ExitFavorState',
    Sig2Int('FIWE'), 'ShootBow',
    Sig2Int('FLAT'), 'Flatter',
    Sig2Int('FLEE'), 'Flee',
    Sig2Int('FMAT'), 'FlyingMountAcceptTarget',
    Sig2Int('FMDR'), 'FlyingMountDestinationReached',
    Sig2Int('FMLX'), 'FlyingMountLand',
    Sig2Int('FMNT'), 'FlyingMountNoTarget',
    Sig2Int('FMRT'), 'FlyingMountRejectTarget',
    Sig2Int('FMXL'), 'FlyingMountCancelLand',
    Sig2Int('FOLL'), 'Follow',
    Sig2Int('FRJT'), 'Reject',
    Sig2Int('FVDL'), 'Custom?',
    Sig2Int('GBYE'), 'Goodbye',
    Sig2Int('GIFF'), 'Gift',
    Sig2Int('GRNT'), 'CombatGrunt',
    Sig2Int('GRST'), 'GroupStrategy',
    Sig2Int('HELO'), 'Hello',
    Sig2Int('HIT_'), 'Hit',
    Sig2Int('IDAT'), 'SharedInfo',
    Sig2Int('IDLE'), 'Idle',
    Sig2Int('INTI'), 'Intimidate',
    Sig2Int('JUMP'), 'Jump',
    Sig2Int('KNOO'), 'KnockOverObject',
    Sig2Int('LOIL'), 'LostIdle',
    Sig2Int('LOOB'), 'LockedObject',
    Sig2Int('LOTC'), 'LostToCombat',
    Sig2Int('LOTN'), 'LostToNormal',
    Sig2Int('LWBS'), 'LeaveWaterBreath',
    Sig2Int('MREF'), 'MoralRefusal',
    Sig2Int('MUNC'), 'MurderNC',
    Sig2Int('MURD'), 'Murder',
    Sig2Int('NOTA'), 'NormalToAlert',
    Sig2Int('NOTC'), 'NormalToCombat',
    Sig2Int('NOTI'), 'NoticeCorpse',
    Sig2Int('OBCO'), 'ObserveCombat',
    Sig2Int('OUTB'), 'OutofBreath',
    Sig2Int('PCPS'), 'PlayerCastProjectileSpell',
    Sig2Int('PCSH'), 'PlayerShout',
    Sig2Int('PCSS'), 'PlayerCastSelfSpell',
    Sig2Int('PFGT'), 'ForceGreet',
    Sig2Int('PICC'), 'PickpocketCombat',
    Sig2Int('PICN'), 'PickpocketNC',
    Sig2Int('PICT'), 'PickpocketTopic',
    Sig2Int('PIRN'), 'PlayerinIronSights',
    Sig2Int('POAT'), 'PowerAttack',
    Sig2Int('PURS'), 'PursueIdleTopic',
    Sig2Int('RCEX'), 'RechargeExit',
    Sig2Int('RECH'), 'Recharge',
    Sig2Int('REEX'), 'RepairExit',
    Sig2Int('REFU'), 'Refuse',
    Sig2Int('REPA'), 'Repair',
    Sig2Int('RUMO'), 'Rumors',
    Sig2Int('SCEN'), 'Scene',
    Sig2Int('SERU'), 'ServiceRefusal',
    Sig2Int('SHOW'), 'Show',
    Sig2Int('SHRE'), 'Show Relationships',
    Sig2Int('STEA'), 'Steal',
    Sig2Int('STFN'), 'StealFromNC',
    Sig2Int('STOF'), 'StandonFurniture',
    Sig2Int('SWMW'), 'SwingMeleeWeapon',
    Sig2Int('TAUT'), 'Taunt',
    Sig2Int('TITG'), 'TimeToGo',
    Sig2Int('TRAI'), 'Training',
    Sig2Int('TRAN'), 'TrespassAgainstNC',
    Sig2Int('TRAV'), 'Travel',
    Sig2Int('TRES'), 'Trespass',
    Sig2Int('TREX'), 'TrainingExit',
    Sig2Int('VPEL'), 'VoicePowerEndLong',
    Sig2Int('VPES'), 'VoicePowerEndShort',
    Sig2Int('VPSL'), 'VoicePowerStartLong',
    Sig2Int('VPSS'), 'VoicePowerStartShort',
    Sig2Int('WTCR'), 'WereTransformCrime',
    Sig2Int('YIEL'), 'Yield',
    Sig2Int('ZKEY'), 'ZKeyObject'
  ]);

  wbPDTO :=
    wbStruct(PDTO, 'Topic Data', [
      wbInteger('Type', itU32,
        wbEnum([
        {0} 'Topic Ref',
        {1} 'Topic Subtype'
        ])),
      wbUnion('Data', wbTypeDecider, [
        wbFormIDCk('Topic', [DIAL, NULL]),
        wbInteger('Subtype', itU32, wbSubtypeNamesEnum)
      ])
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  wbPDTOs := wbRArray('Topic', wbPDTO).SetSummaryName('Entries');

  wbXLCM := wbInteger(XLCM, 'Level Modifier', itS32, wbEnum([
    'Easy',
    'Medium',
    'Hard',
    'Very Hard'
  ]));

  RegisterRefRecordDef(ACHR, 'Placed NPC',
    wbFlags(wbFlagsList([
      9, 'Starts Dead',
     10, 'Persistent',
     11, 'Initially Disabled',
     15, 'Visible When Distant',
     25, 'No AI Acquire',
     29, 'Don''t Havok Settle'
    ], True, True)), [
    wbEDID,
    wbVMAD,
    wbFormIDCk(NAME, 'Base', [NPC_], False, cpNormal, True),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    {--- Ragdoll ---}
    wbRagdoll,

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True).IncludeFlag(dfSummaryExcludeNULL),
      {>>> BEGIN leftover from earlier CK versions <<<}
      wbRStruct('Unused', [
        wbUnused(SCHR, 0),
        wbUnused(SCDA, 0),
        wbUnused(SCTX, 0),
        wbUnused(QNAM, 0),
        wbUnused(SCRO, 0)
      ]).IncludeFlag(dfInternalEditOnly)
        .SetDontShow(wbNeverShow),
      {>>> END leftover from earlier CK versions <<<}
      wbPDTOs.IncludeFlag(dfSummaryNoName),
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKey([0, 2, 4, 5])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Leveled Actor ----}
    wbXLCM,

    {--- Merchant Container ----}
    wbFormIDCk(XMRC, 'Merchant Container', [REFR], True),

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2),
    wbFloat(XHLP, 'Health'),

    wbRArrayS('Linked References', wbStructSK(XLKR, [0], 'Linked Reference', [
      wbFormIDCk('Keyword/Ref', [KYWD, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA])
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(': ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),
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

    {--- Linked Ref ---}
    wbStruct(XCLP, 'Linked Reference Color', [
      wbByteColors('Link Start Color'),
      wbByteColors('Link End Color')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbXLOD,
    wbFormIDCk(XLCN, 'Persist Location', [LCTN]).SetToStr(wbREFRPersistLocToStr),
    wbFormIDCk(XLRL, 'Location Reference', [LCRT, LCTN, NULL], False, cpBenignIfAdded),
    wbEmpty(XIS2, 'Ignored by Sandbox'),
    wbFormIDCk(XLRT, 'Location Ref Type', [LCRT, NULL]),
    wbFormIDCk(XHOR, 'Horse', [ACHR]),
    wbFloat(XHTW, 'Head-Tracking Weight'),
    wbFloat(XFVC, 'Favor Cost'),

    {--- Enable Parent ---}
    wbXESP,

    {--- Ownership ---}
    wbOwnership([XRGD]),

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),

    {--- Flags ---}
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- 3D Data ---}
    wbXSCL,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetToStr(wbACHRToStr)
    .SetUnordered;

  RegisterRecordDef(ACTI, 'Activator',
    wbFlags(wbFlagsList([
      6, 'Has Tree LOD',
      8, 'Must Update Anims',
      9, 'Hidden From Local Map',
     15, 'Has Distant LOD',
     16, 'Random Anim Start',
     17, 'Dangerous',
     20, 'Ignore Object Interaction',
     23, 'Is Marker',
     25, 'Obstacle',
     26, 'Navmesh - Filter',
     27, 'Navmesh - Bounding Box',
     29, 'Child Can Use',
     30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbByteColors(PNAM, 'Marker Color').SetRequired,
    wbFormIDCk(SNAM, 'Sound - Looping', [SNDR]),
    wbFormIDCk(VNAM, 'Sound - Activation', [SNDR]),
    wbFormIDCk(WNAM, 'Water Type', [WATR]),
    wbLString(RNAM, 'Activate Text Override', 0, cpTranslate),
    wbInteger(FNAM, 'Flags', itU16, wbFlags([
      'No Displacement',
      'Ignored by Sandbox'
    ])).SetRequired.IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(KNAM, 'Interaction Keyword', [KYWD])
  ]);

  RegisterRecordDef(TACT, 'Talking Activator',
    wbFlags(wbFlagsList([
      9, 'Hidden From Local Map',
     16, 'Random Anim Start',
     17, 'Radio Station'
    ]), [17]), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbUnknown(PNAM, cpIgnore, True),
    wbFormIDCk(SNAM, 'Looping Sound', [SNDR]),
    wbUnknown(FNAM, cpIgnore, True),
    wbFormIDCk(VNAM, 'Voice Type', [VTYP])
  ]);

  wbICON := wbRStruct('Icon', [
    wbString(ICON, 'Large Icon FileName', 0, cpNormal, True),
    wbString(MICO, 'Small Icon FileName')
  ]).SetUnordered
    .SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, 'small: ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpIcon in DefineOptions.Collapse);

  wbICONReq := wbRStruct('Icon', [
    wbString(ICON, 'Large Icon FileName', 0, cpNormal, True),
    wbString(MICO, 'Small Icon FileName')
  ]).SetUnordered
    .SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, 'small: ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpIcon in DefineOptions.Collapse)
    .SetRequired;

  wbICO2 := wbRStruct('Icon 2 (female)', [
    wbString(ICO2, 'Large Icon FileName', 0, cpNormal, True),
    wbString(MIC2, 'Small Icon FileName')
  ]).SetUnordered
    .SetSummaryKey([0, 1])
    .SetSummaryMemberPrefixSuffix(1, 'small: ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpIcon in DefineOptions.Collapse);

  wbVatsValueFunctionEnum :=
    wbEnum([
      { 0} 'Weapon Is',
      { 1} 'Weapon In List',
      { 2} 'Target Is',
      { 3} 'Target In List',
      { 4} 'Target Distance',
      { 5} 'Target Part',
      { 6} 'VATS Action',
      { 7} 'Is Success',
      { 8} 'Is Critical',
      { 9} 'Critical Effect Is',
      {10} 'Critical Effect In List',
      {11} 'Is Fatal',
      {12} 'Explode Part',
      {13} 'Dismember Part',
      {14} 'Cripple Part',
      {15} 'Weapon Type Is',
      {16} 'Is Stranger',
      {17} 'Is Paralyzing Palm',
      {18} 'Projectile Type Is',
      {19} 'Delivery Type Is',
      {20} 'Casting Type Is'
    ]);

  gdActorValueEnum :=
    wbEnum([
    {00} 'Aggression',
    {01} 'Confidence',
    {02} 'Energy',
    {03} 'Morality',
    {04} 'Mood',
    {05} 'Assistance',
    {06} 'One-Handed',
    {07} 'Two-Handed',
    {08} 'Archery',
    {09} 'Block',
    {10} 'Smithing',
    {11} 'Heavy Armor',
    {12} 'Light Armor',
    {13} 'Pickpocket',
    {14} 'Lockpicking',
    {15} 'Sneak',
    {16} 'Alchemy',
    {17} 'Speech',
    {18} 'Alteration',
    {19} 'Conjuration',
    {20} 'Destruction',
    {21} 'Illusion',
    {22} 'Restoration',
    {23} 'Enchanting',
    {24} 'Health',
    {25} 'Magicka',
    {26} 'Stamina',
    {27} 'Heal Rate',
    {28} 'Magicka Rate',
    {29} 'Stamina Rate',
    {30} 'Speed Mult',
    {31} 'Inventory Weight',
    {32} 'Carry Weight',
    {33} 'Critical Chance',
    {34} 'Melee Damage',
    {35} 'Unarmed Damage',
    {36} 'Mass',
    {37} 'Voice Points',
    {38} 'Voice Rate',
    {39} 'Damage Resist',
    {40} 'Poison Resist',
    {41} 'Resist Fire',
    {42} 'Resist Shock',
    {43} 'Resist Frost',
    {44} 'Resist Magic',
    {45} 'Resist Disease',
    {46} 'Unknown 46',
    {47} 'Unknown 47',
    {48} 'Unknown 48',
    {49} 'Unknown 49',
    {50} 'Unknown 50',
    {51} 'Unknown 51',
    {52} 'Unknown 52',
    {53} 'Paralysis',
    {54} 'Invisibility',
    {55} 'Night Eye',
    {56} 'Detect Life Range',
    {57} 'Water Breathing',
    {58} 'Water Walking',
    {59} 'Unknown 59',
    {60} 'Fame',
    {61} 'Infamy',
    {62} 'Jumping Bonus',
    {63} 'Ward Power',
    {64} 'Right Item Charge',
    {65} 'Armor Perks',
    {66} 'Shield Perks',
    {67} 'Ward Deflection',
    {68} 'Variable01',
    {69} 'Variable02',
    {70} 'Variable03',
    {71} 'Variable04',
    {72} 'Variable05',
    {73} 'Variable06',
    {74} 'Variable07',
    {75} 'Variable08',
    {76} 'Variable09',
    {77} 'Variable10',
    {78} 'Bow Speed Bonus',
    {79} 'Favor Active',
    {80} 'Favors Per Day',
    {81} 'Favors Per Day Timer',
    {82} 'Left Item Charge',
    {83} 'Absorb Chance',
    {84} 'Blindness',
    {85} 'Weapon Speed Mult',
    {86} 'Shout Recovery Mult',
    {87} 'Bow Stagger Bonus',
    {88} 'Telekinesis',
    {89} 'Favor Points Bonus',
    {90} 'Last Bribed Intimidated',
    {91} 'Last Flattered',
    {92} 'Movement Noise Mult',
    {93} 'Bypass Vendor Stolen Check',
    {94} 'Bypass Vendor Keyword Check',
    {95} 'Waiting For Player',
    {96} 'One-Handed Modifier',
    {97} 'Two-Handed Modifier',
    {98} 'Marksman Modifier',
    {99} 'Block Modifier',
   {100} 'Smithing Modifier',
   {101} 'Heavy Armor Modifier',
   {102} 'Light Armor Modifier',
   {103} 'Pickpocket Modifier',
   {104} 'Lockpicking Modifier',
   {105} 'Sneaking Modifier',
   {106} 'Alchemy Modifier',
   {107} 'Speechcraft Modifier',
   {108} 'Alteration Modifier',
   {109} 'Conjuration Modifier',
   {110} 'Destruction Modifier',
   {111} 'Illusion Modifier',
   {112} 'Restoration Modifier',
   {113} 'Enchanting Modifier',
   {114} 'One-Handed Skill Advance',
   {115} 'Two-Handed Skill Advance',
   {116} 'Marksman Skill Advance',
   {117} 'Block Skill Advance',
   {118} 'Smithing Skill Advance',
   {119} 'Heavy Armor Skill Advance',
   {120} 'Light Armor Skill Advance',
   {121} 'Pickpocket Skill Advance',
   {122} 'Lockpicking Skill Advance',
   {123} 'Sneaking Skill Advance',
   {124} 'Alchemy Skill Advance',
   {125} 'Speechcraft Skill Advance',
   {126} 'Alteration Skill Advance',
   {127} 'Conjuration Skill Advance',
   {128} 'Destruction Skill Advance',
   {129} 'Illusion Skill Advance',
   {130} 'Restoration Skill Advance',
   {131} 'Enchanting Skill Advance',
   {132} 'Left Weapon Speed Multiply',
   {133} 'Dragon Souls',
   {134} 'Combat Health Regen Multiply',
   {135} 'One-Handed Power Modifier',
   {136} 'Two-Handed Power Modifier',
   {137} 'Marksman Power Modifier',
   {138} 'Block Power Modifier',
   {139} 'Smithing Power Modifier',
   {140} 'Heavy Armor Power Modifier',
   {141} 'Light Armor Power Modifier',
   {142} 'Pickpocket Power Modifier',
   {143} 'Lockpicking Power Modifier',
   {144} 'Sneaking Power Modifier',
   {145} 'Alchemy Power Modifier',
   {146} 'Speechcraft Power Modifier',
   {147} 'Alteration Power Modifier',
   {148} 'Conjuration Power Modifier',
   {149} 'Destruction Power Modifier',
   {150} 'Illusion Power Modifier',
   {151} 'Restoration Power Modifier',
   {152} 'Enchanting Power Modifier',
   {153} 'Dragon Rend',
   {154} 'Attack Damage Mult',
   {155} 'Heal Rate Mult',
   {156} 'Magicka Rate Mult',
   {157} 'Stamina Rate Mult',
   {158} 'Werewolf Perks',
   {159} 'Vampire Perks',
   {160} 'Grab Actor Offset',
   {161} 'Grabbed',
   {162} 'Unknown 162',
   {163} 'Reflect Damage'
      ], [
        -1, 'None'
      ]);

  wbSkillEnum :=
    wbEnum([], [
    -1, 'None',
    6,  'One Handed',
    7,  'Two Handed',
    8,  'Archery',
    9,  'Block',
    10, 'Smithing',
    11, 'Heavy Armor',
    12, 'Light Armor',
    13, 'Pickpocket',
    14, 'Lockpicking',
    15, 'Sneak',
    16, 'Alchemy',
    17, 'Speech',
    18, 'Alteration',
    19, 'Conjuration',
    20, 'Destruction',
    21, 'Illusion',
    22, 'Restoration',
    23, 'Enchanting'
    ]);

  wbCastEnum := wbEnum([
    {0} 'Constant Effect',
    {1} 'Fire and Forget',
    {2} 'Concentration'
  ]);

  wbDeliveryEnum := wbEnum([
    {0} 'Self',
    {1} 'Touch',
    {2} 'Aimed',
    {3} 'Target Actor',
    {4} 'Target Location'
  ]);

  wbCastingSourceEnum := wbEnum([
    'Left',
    'Right',
    'Voice',
    'Instant'
  ]);

  wbActorValue := wbInteger('Actor Value', itS32, ActorValueEnum);

  wbETYP := wbFormIDCk(ETYP, 'Equipment Type', [EQUP, NULL]);
  wbETYPReq := wbFormIDCk(ETYP, 'Equipment Type', [EQUP, NULL], False, cpNormal, True);

  wbFormTypeEnum := wbEnum([], [
     0, 'Activator',
     1, 'Armor',
     2, 'Book',
     3, 'Container',
     4, 'Door',
     5, 'Ingredient',
     6, 'Light',
     7, 'MiscItem',
     8, 'Static',
     9, 'Grass',
    10, 'Tree',
    12, 'Weapon',
    13, 'Actor',
    14, 'LeveledCharacter',
    15, 'Spell',
    16, 'Enchantment',
    17, 'Potion',
    18, 'LeveledItem',
    19, 'Key',
    20, 'Ammo',
    21, 'Flora',
    22, 'Furniture',
    23, 'Sound Marker',
    24, 'LandTexture',
    25, 'CombatStyle',
    26, 'LoadScreen',
    27, 'LeveledSpell',
    28, 'AnimObject',
    29, 'WaterType',
    30, 'IdleMarker',
    31, 'EffectShader',
    32, 'Projectile',
    33, 'TalkingActivator',
    34, 'Explosion',
    35, 'TextureSet',
    36, 'Debris',
    37, 'MenuIcon',
    38, 'FormList',
    39, 'Perk',
    40, 'BodyPartData',
    41, 'AddOnNode',
    42, 'MovableStatic',
    43, 'CameraShot',
    44, 'ImpactData',
    45, 'ImpactDataSet',
    46, 'Quest',
    47, 'Package',
    48, 'VoiceType',
    49, 'Class',
    50, 'Race',
    51, 'Eyes',
    52, 'HeadPart',
    53, 'Faction',
    54, 'Note',
    55, 'Weather',
    56, 'Climate',
    57, 'ArmorAddon',
    58, 'Global',
    59, 'Imagespace',
    60, 'Imagespace Modifier',
    61, 'Encounter Zone',
    62, 'Message',
    63, 'Constructible Object',
    64, 'Acoustic Space',
    65, 'Ragdoll',
    66, 'Script',
    67, 'Magic Effect',
    68, 'Music Type',
    69, 'Static Collection',
    70, 'Keyword',
    71, 'Location',
    72, 'Location Ref Type',
    73, 'Footstep',
    74, 'Footstep Set',
    75, 'Material Type',
    76, 'Actor Action',
    77, 'Music Track',
    78, 'Word of Power',
    79, 'Shout',
    80, 'Relationship',
    81, 'Equip Slot',
    82, 'Association Type',
    83, 'Outfit',
    84, 'Art Object',
    85, 'Material Object',
    87, 'Lighting Template',
    88, 'Shader Particle Geometry',
    89, 'Visual Effect',
    90, 'Apparatus',
    91, 'Movement Type',
    92, 'Hazard',
    93, 'SM Event Node',
    94, 'Sound Descriptor',
    95, 'Dual Cast Data',
    96, 'Sound Category',
    97, 'Soul Gem',
    98, 'Sound Output Model',
    99, 'Collision Layer',
   100, 'Scroll',
   101, 'ColorForm',
   102, 'Reverb Parameters'
  ]);

  wbMiscStatEnum := wbEnum([], [
    Int64($FCDD5011), 'Animals Killed',
    Int64($366D84CF), 'Armor Improved',
    Int64($023497E6), 'Armor Made',
    Int64($8E20D7C9), 'Assaults',
    Int64($579FFA75), 'Automations Killed',
    Int64($B9B50725), 'Backstabs',
    Int64($ED6A0EF2), 'Barters',
    Int64($CCB952CE), 'Books Read',
    Int64($317E8B4C), 'Brawls Won',
    Int64($1D79006B), 'Bribes',
    Int64($3602DE8F), 'Bunnies Slaughtered',
    Int64($53D9E9B5), 'Chests Looted',
    Int64($683C1980), 'Civil War Quests Completed',
    Int64($66CCC50A), 'College of Winterhold Quests Completed',
    Int64($40B11EFE), 'Creatures Killed',
    Int64($22D5BA38), 'Critical Strikes',
    Int64($A930980F), 'Daedra Killed',
    Int64($3558374B), 'Daedric Quests Completed',
    Int64($37A76425), 'Dawnguard Quests Completed',
    Int64($2BDAC36F), 'Days as a Vampire',
    Int64($6E684590), 'Days as a Werewolf',
    Int64($B6F118DB), 'Days Jailed',
    Int64($3C626A90), 'Days Passed',
    Int64($8556AD88), 'Diseases Contracted',
    Int64($46D6FBBC), 'Dragon Souls Collected',
    Int64($AA444695), 'Dungeons Cleared',
    Int64($1A37F336), 'Eastmarch Bounty',
    Int64($5AC3A8ED), 'Falkreath Bounty',
    Int64($87B12ECC), 'Favorite School',
    Int64($518BBC4E), 'Favorite Shout',
    Int64($41DD77A6), 'Favorite Spell',
    Int64($171C5391), 'Favorite Weapon',
    Int64($4F041AA2), 'Fines Paid',
    Int64($9311B22B), 'Food Eaten',
    Int64($57C089F7), 'Gold Found',
    Int64($D20EDA4F), 'Haafingar Bounty',
    Int64($516C486D), 'Hjaalmarch Bounty',
    Int64($B0A1E32E), 'Horses Owned',
    Int64($EBAE35E8), 'Horses Stolen',
    Int64($FA024018), 'Hours Slept',
    Int64($CAD2ECA1), 'Hours Waiting',
    Int64($527DF857), 'Houses Owned',
    Int64($47B4A015), 'Ingredients Eaten',
    Int64($CE842356), 'Ingredients Harvested',
    Int64($7D2E57C0), 'Intimidations',
    Int64($C21702B5), 'Items Pickpocketed',
    Int64($82F190C2), 'Items Stolen',
    Int64($6627464B), 'Jail Escapes',
    Int64($3520E710), 'Largest Bounty',
    Int64($8A24FDE2), 'Locations Discovered',
    Int64($5829CC2E), 'Locks Picked',
    Int64($88089979), 'Magic Items Made',
    Int64($7EA26C2D), 'Main Quests Completed',
    Int64($7187A208), 'Mauls',
    Int64($98EE55DC), 'Misc Objectives Completed',
    Int64($FA06230B), 'Most Gold Carried',
    Int64($D37C6909), 'Murders',
    Int64($22C2CBD0), 'Necks Bitten',
    Int64($BEEBCC87), 'Nirnroots Found',
    Int64($56CCFC54), 'NumVampirePerks',
    Int64($76A1A5C0), 'NumWerewolfPerks',
    Int64($F22A8133), 'People Killed',
    Int64($47A78467), 'Persuasions',
    Int64($F2BAC234), 'Pockets Picked',
    Int64($17C64668), 'Poisons Mixed',
    Int64($7D8F2EA6), 'Poisons Used',
    Int64($4228DE85), 'Potions Mixed',
    Int64($9631EC11), 'Potions Used',
    Int64($DE6C73FE), 'Questlines Completed',
    Int64($0D7B8B16), 'Quests Completed',
    Int64($BB39399E), 'Shouts Learned',
    Int64($731B5333), 'Shouts Mastered',
    Int64($F921D8BA), 'Shouts Unlocked',
    Int64($B1AE4792), 'Side Quests Completed',
    Int64($ACE470D7), 'Skill Books Read',
    Int64($F33130CE), 'Skill Increases',
    Int64($B556CC52), 'Sneak Attacks',
    Int64($A74CBE83), 'Soul Gems Used',
    Int64($C2C9E233), 'Souls Trapped',
    Int64($5EC89F1A), 'Spells Learned',
    Int64($B251A346), 'Standing Stones Found',
    Int64($05D45702), 'Stores Invested In',
    Int64($D0FE7031), 'The Companions Quests Completed',
    Int64($52BA68CB), 'The Dark Brotherhood Quests Completed',
    Int64($3E267D77), 'The Pale Bounty',
    Int64($69B48177), 'The Reach Bounty',
    Int64($50A23F69), 'The Rift Bounty',
    Int64($62B2E95D), 'Thieves'' Guild Quests Completed',
    Int64($944CEA93), 'Times Jailed',
    Int64($50AAB633), 'Times Shouted',
    Int64($99BB86D8), 'Total Lifetime Bounty',
    Int64($4C252391), 'Training Sessions',
    Int64($7AEA9C2B), 'Trespasses',
    Int64($A67626F4), 'Tribal Orcs Bounty',
    Int64($41D4BC0F), 'Undead Killed',
    Int64($F39260A1), 'Vampirism Cures',
    Int64($61A5C5A9), 'Weapons Disarmed',
    Int64($1D3BA844), 'Weapons Improved',
    Int64($25F1EA25), 'Weapons Made',
    Int64($38A2DD66), 'Werewolf Transformations',
    Int64($4231FA4F), 'Whiterun Bounty',
    Int64($92565767), 'Wings Plucked',
    Int64($C7FC518D), 'Winterhold Bounty',
    Int64($949FA7BC), 'Words of Power Learned',
    Int64($2C6E3FC0), 'Words of Power Unlocked'
  ]);

  wbPlayerActionEnum := wbEnum([
    'Normal Usage',
    'Power Attack',
    'Bash',
    'Lockpick Success',
    'Lockpick Broken'
  ]);

  wbEFID := wbFormIDCk(EFID, 'Base Effect', [MGEF]);

  wbEFIT :=
    wbStructSK(EFIT, [0,1,2], '', [
      wbFloat('Magnitude', cpNormal, True),
      wbInteger('Area', itU32),
      wbInteger('Duration', itU32)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryMemberMaxDepthOnValue(0, 1)
      .SetSummaryMemberMaxDepthOnValue(1, 1)
      .SetSummaryMemberMaxDepthOnValue(2, 1)
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlagOnValue(dfSummaryNoSortKey)
      .SetToStr(wbEFITToStr)
      .SetAfterLoad(wbEFITAfterLoad)
      .SetRequired;

  var wbConditionVATSValueParameters : array of IwbValueDef := [
    {0}  wbFormIDCkNoReach('Weapon', [WEAP]),
    {1}  wbFormIDCkNoReach('Weapon List', [FLST], [WEAP]),
    {2}  wbFormIDCkNoReach('Target', [NPC_]),
    {3}  wbFormIDCkNoReach('Target List', [FLST], [NPC_]),
    {4}  wbByteArray('Unknown', 4, cpIgnore),
    {5}  wbInteger('Target Part', itS32, ActorValueEnum),
    {6}  wbInteger('VATS Action', itU32,
           wbEnum([
             {0}  'Unarmed Attack',
             {1}  'One Hand Melee Attack',
             {2}  'Two Hand Melee Attack',
             {3}  'Magic Attack',
             {4}  'Ranged Attack',
             {5}  'Reload',
             {6}  'Crouch',
             {7}  'Stand',
             {8}  'Switch Weapon',
             {9}  'Toggle Weapon Drawn',
             {10} 'Heal',
             {11} 'Player Death'
           ])),
    {7}  wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {8}  wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {9}  wbFormIDCkNoReach('Critical Effect', [SPEL]),
    {10} wbFormIDCkNoReach('Critical Effect List', [FLST], [SPEL]),
    {11} wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {12} wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {13} wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {14} wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {15} wbInteger('Weapon Type', itU32, wbWeaponAnimTypeEnum),
    {16} wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {17} wbByteArray('Unknown', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {18} wbInteger('Projectile Type', itU32,
           wbEnum([
             {0} 'Missile',
             {1} 'Lobber',
             {2} 'Beam',
             {3} 'Flame',
             {4} 'Cone',
             {5} 'Barrier',
             {6} 'Arrow'
           ])),
    {19} wbInteger('Delivery', itU32, wbDeliveryEnum),
    {20} wbInteger('Casting Type', itU32, wbCastEnum)
  ];

  var wbConditionBaseObjects : TwbSignatures := [
    ACTI, ALCH, AMMO, ARMA, ARMO, ASPC, BOOK, CONT, DOOR, ENCH,
    FLOR, FURN, GRAS, HAZD, IDLM, KEYM, LIGH, LVLI, LVSP, MISC,
    MSTT, NPC_, PROJ, SCRL, SHOU, SLGM, SOUN, SPEL, STAT, TACT,
    TREE, WEAP];

  var wbFurnitureEntryEnum : IwbEnumDef :=
    wbEnum([], [
      $010000, 'Front',
      $020000, 'Behind',
      $040000, 'Right',
      $080000, 'Left',
      $100000, 'Up']);

  var wbConditionParameters := [
    //Misc
    {0} wbByteArray('Unknown', 4),
    {1} wbByteArray('None', 4, cpIgnore).IncludeFlag(dfZeroSortKey),
    {2} wbFloat('Float'),
    {3} wbInteger('Integer', itS32),
    {4} wbInteger('String', itU32, wbConditionStringToStr, wbConditionStringToInt, cpIgnore),
    {5} wbInteger('Alias', itS32, wbConditionAliasToStr, wbAliasToInt),
    {6} wbInteger('Event', itU32, ConditionEventToStr, ConditionEventToInt),
    {7} wbInteger('Packdata ID', itU32),
    {8} wbInteger('Quest Stage', itS32, wbConditionQuestStageToStr, wbQuestStageToInt),
    {9} wbUnion('VATS Value Param', wbConditionVATSValueParamDecider, wbConditionVATSValueParameters),

    //Enums
    {10} wbInteger('Actor Value', itS32, ActorValueEnum),
    {11} wbInteger('Alignment', itU32, wbAlignmentEnum),
    {12} wbInteger('Axis', itU32, wbAxisEnum),
    {13} wbInteger('Casting Source', itU32, wbCastingSourceEnum),
    {14} wbInteger('Crime Type', itU32, wbCrimeTypeEnum),
    {15} wbInteger('Critical Stage', itU32, wbCriticalStageEnum),
    {16} wbInteger('Form Type', itU32, wbFormTypeEnum),
    {17} wbInteger('Furniture Anim', itU32, wbFurnitureAnimEnum),
    {18} wbInteger('Furniture Entry', itU32, wbFurnitureEntryEnum),
    {19} wbInteger('Misc Stat', itU32, wbMiscStatEnum),
    {20} wbInteger('Player Action', itU32, wbPlayerActionEnum),
    {21} wbInteger('Sex', itU32, wbSexEnum),
    {22} wbInteger('VATS Value Function', itU32, wbVATSValueFunctionEnum),
    {23} wbInteger('Ward State', itU32, wbWardStateEnum),

    //FormIDs
    {24} wbFormIDCkNoReach('Actor', [ACHR,PLYR,REFR,TRGT], True),
    {25} wbFormIDCkNoReach('Actor Base', [NPC_]),
    {26} wbFormIDCkNoReach('Association Type', [ASTP]),
    {27} wbFormIDCkNoReach('Base Object', wbConditionBaseObjects + [FLST, NULL], wbConditionBaseObjects),
    {28} wbFormIDCkNoReach('Cell', [CELL]),
    {29} wbFormIDCkNoReach('Class', [CLAS]),
    {30} wbFormIDCkNoReach('Effect Item', [ALCH, ENCH, INGR, SCRL, SPEL]),
    {31} wbFormIDCkNoReach('Encounter Zone', [ECZN]),
    {32} wbFormIDCkNoReach('Equip Type', [EQUP]),
    {33} wbFormID('Event Data'),
    {34} wbFormIDCkNoReach('Faction', [FACT]),
    {35} wbFormIDCkNoReach('Faction', [FACT,NULL]),
    {36} wbFormIDCkNoReach('Form List', [FLST]),
    {37} wbFormIDCkNoReach('Furniture', [FLST,FURN], [FURN]),
    {38} wbFormIDCkNoReach('Global', [GLOB]),
    {39} wbFormIDCkNoReach('Idle', [IDLE]),
    {40} wbFormIDCkNoReach('Inventory Object', [ALCH,AMMO,ARMO,BOOK,COBJ,FLST,INGR,KEYM,LIGH,LVLI,MISC,SCRL,SLGM,WEAP]),
    {41} wbFormIDCkNoReach('Keyword', [KYWD, NULL]),
    {42} wbFormIDCkNoReach('Knowable', [ENCH, MGEF, WOOP]),
    {43} wbFormIDCkNoReach('Location', [LCTN]),
    {44} wbFormIDCkNoReach('Location Ref Type', [LCRT]),
    {45} wbFormIDCkNoReach('Magic Effect', [MGEF]),
    {46} wbFormIDCkNoReach('Owner', [FACT,NPC_,NULL]).SetToStr(wbConditionOwnerToStr),
    {47} wbFormIDCkNoReach('Package', [PACK]),
    {48} wbFormIDCkNoReach('Perk', [PERK]),
    {49} wbFormIDCkNoReach('Quest', [QUST]),
    {50} wbFormIDCkNoReach('Race', [RACE]),
    {51} wbFormIDCkNoReach('Reference', [ACHR,PARW,PBAR,PBEA,PCON,PFLA,PGRE,PHZD,PLYR,PMIS,REFR,TRGT], True),
    {52} wbFormIDCkNoReach('Region', [REGN]),
    {53} wbFormIDCkNoReach('Scene', [SCEN]),
    {54} wbFormIDCkNoReach('Shout', [SHOU]),
    {55} wbFormIDCkNoReach('Voice Type', [FLST,VTYP], [VTYP]),
    {56} wbFormIDCkNoReach('Weather', [WTHR]),
    {57} wbFormIDCkNoReach('Worldspace', [FLST,WRLD], [WRLD])
  ];

  wbConditions :=
    wbRArray('Conditions',
      wbRStructSK([0,1,2], 'Condition', [
      {0} wbStructExSK(CTDA, [3,5,6,7], [2], '', [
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
                {4} 'Linked Reference',
                {5} 'Quest Alias',
                {6} 'Package Data',
                {7} 'Event Data'
                ])).SetAfterSet(wbConditionRunOnAfterSet),
          {8} wbUnion('Reference', wbConditionReferenceDecider, [
              {0} wbInteger('Unused', itU32, nil, cpIgnore),
              {1} wbFormIDCkNoReach('Reference', [NULL, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False)
              ]),
          {9} wbUnion('Parameter #3', wbConditionParam3Decider, [
              {0} wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {1} wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {2} wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {3} wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {4} wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {5} wbInteger('Quest Alias', itS32, wbConditionAliasToStr, wbAliasToInt).SetDefaultNativeValue(-1),
              {6} wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {7} wbInteger('Event Data', itS32,
                    wbEnum([], [
                    -1,    'None',
                    $3152, 'Actor 1',        //R1
                    $3252, 'Actor 2',        //R2
                    $314F, 'Created Object', //O1
                    $3146, 'Form',           //F1
                    $314B, 'Keyword',        //K1
                    $314C, 'Location 1',     //L1
                    $324C, 'Location 2',     //L2
                    $3151, 'Quest',          //Q1
                    $3156, 'Value 1',        //V1
                    $3256, 'Value 2'         //V2
                    ])).SetDefaultNativeValue(-1)
              ])
          ]),
      {1} wbString(CIS1, 'Parameter #1'),
      {2} wbString(CIS2, 'Parameter #2')
      ]).SetToStr(wbConditionToStr)
        .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse)
    ).SetCountPath(CITC);

  wbYNAM := wbFormIDCk(YNAM, 'Sound - Pick Up', [SNDR]);
  wbZNAM := wbFormIDCk(ZNAM, 'Sound - Put Down', [SNDR]);

  var wbEffect :=
    wbRStruct('Effect', [
      wbEFID,
      wbEFIT,
      wbConditions
    ], [], cpNormal, True).SetSummaryKey([0, 1, 2])
      .SetSummaryMemberPrefixSuffix(2, 'if ', '')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpEffects in DefineOptions.Collapse);

  wbEffectsReq :=
    wbRArray('Effects', wbEffect, cpNormal, True);

  RegisterRecordDef(ALCH, 'Ingestible',
    wbFlags(wbFlagsList([
      29, 'Medicine'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbKeywords,
    wbDESC,
    wbGenericModel,
    wbDEST,
    wbICON,
    wbYNAM,
    wbZNAM,
    wbETYP,
    wbFloat(DATA, 'Weight', cpNormal, True),
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Value', itS32),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'No Auto-Calc',
        {0x00000002} 'Food Item',
        {0x00000004} 'Unknown 3',
        {0x00000008} 'Unknown 4',
        {0x00000010} 'Unknown 5',
        {0x00000020} 'Unknown 6',
        {0x00000040} 'Unknown 7',
        {0x00000080} 'Unknown 8',
        {0x00000100} 'Unknown 9',
        {0x00000200} 'Unknown 10',
        {0x00000400} 'Unknown 11',
        {0x00000800} 'Unknown 12',
        {0x00001000} 'Unknown 13',
        {0x00002000} 'Unknown 14',
        {0x00004000} 'Unknown 15',
        {0x00008000} 'Unknown 16',
        {0x00010000} 'Medicine',
        {0x00020000} 'Poison'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFormIDCk('Addiction', [SPEL,NULL]).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Addiction Chance', 'Addiction'])),
      wbFloat('Addiction Chance').IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Addiction Chance', 'Addiction'])),
      wbFormIDCk('Sound - Consume', [SNDR,NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 3, 2, 4, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbEffectsReq
  ]);

  RegisterRecordDef(AMMO, 'Ammunition',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbDESC,
    wbKeywords,
    IsSSE(
      wbStruct(DATA, 'Data', [
        wbFormIDCk('Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbInteger('Flags', itU32, wbFlags([
          'Ignores Normal Weapon Resistance',
          'Non-Playable',
          'Non-Bolt'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbFloat('Damage'),
        wbInteger('Value', itU32),
        wbFloat('Weight')
      ]).SetOptionalFrom(4)
        .SetSummaryKeyOnValue([2, 3, 4, 0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
      wbStruct(DATA, 'Data', [
        wbFormIDCk('Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbInteger('Flags', itU32, wbFlags([
          'Ignores Normal Weapon Resistance',
          'Non-Playable',
          'Non-Bolt'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbFloat('Damage'),
        wbInteger('Value', itU32)
      ]).SetSummaryKeyOnValue([2, 3, 0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
    ).SetRequired,
    wbString(ONAM, 'Short Name')
  ]);

  RegisterRecordDef(ANIO, 'Animated Object',
    wbFlags(wbFlagsList([
      9, 'Unknown 9' // always present in updated records, not in Skyrim.esm
    ]), [9]), [
    wbEDID,
    wbGenericModel,
    wbString(BNAM, 'Unload Event')
  ]).SetSummaryKey([1]);

  RegisterRecordDef(ARMO, 'Armor',
    wbFlags(wbFlagsList([
      2, 'Non-Playable',
      6, 'Shield',
     10, 'Unknown 10',
     15, 'Visible When Distant'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbEnchantment,
    wbRStruct('Male', [
      wbTexturedModel('World Model', [MOD2, MO2T], [wbMO2S]),
      wbString(ICON, 'Icon Image'),
      wbString(MICO, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbRStruct('Female', [
      wbTexturedModel('World Model', [MOD4, MO4T], [wbMO4S]),
      wbString(ICO2, 'Icon Image'),
      wbString(MIC2, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbBODTBOD2,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbString(BMCT, 'Ragdoll Constraint Template'),
    wbETYP,
    wbFormIDCk(BIDS, 'Bash Impact Data Set', [IPDS]),
    wbFormIDCk(BAMT, 'Alternate Block Material', [MATT]),
    wbFormIDCk(RNAM, 'Race', [RACE]),
    wbKeywords,
    wbDESC.SetRequired,
    wbRArray('Armature', wbFormIDCK(MODL, 'Model Filename', [ARMA, NULL])).SetSummaryName('Armor Addons'),
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbInteger(DNAM, 'Armor Rating', itS32, wbDiv(100), cpNormal, True),
    wbFormIDCk(TNAM, 'Template Armor', [ARMO])
  ]).SetAfterLoad(wbARMOAfterLoad);

  RegisterRecordDef(ARMA, 'Armor Addon', [
    wbEDID,
    wbBODTBOD2,
    wbFormIDCk(RNAM, 'Race', [RACE]),
    wbStruct(DNAM, 'Data', [
      wbInteger('Male Priority', itU8),
      wbInteger('Female Priority', itU8),
      // essentialy a number of world models for different weights (Enabled = 2 models _0.nif and _1.nif)
      wbInteger('Weight slider - Male', itU8, wbFlags([
        {0x01} 'Unknown 0',
        {0x02} 'Enabled'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Weight slider - Female', itU8, wbFlags([
        {0x01} 'Unknown 0',
        {0x02} 'Enabled'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbByteArray('Unknown', 2),
      wbInteger('Detection Sound Value', itU8),
      wbByteArray('Unknown', 1),
      wbFloat('Weapon Adjust')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 5, 7])
      .SetSummaryPrefixSuffixOnValue(2, 'Weight slider - Male {', '}')
      .SetSummaryPrefixSuffixOnValue(3, 'Weight slider - Female {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbRStruct('Biped Model', [
      wbTexturedModel('Male', [MOD2, MO2T], [wbMO2S]),
      wbTexturedModel('Female', [MOD3, MO3T], [wbMO3S])
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbRStruct('1st Person', [
      wbTexturedModel('Male', [MOD4, MO4T], [wbMO4S]),
      wbTexturedModel('Female', [MOD5, MO5T], [wbMO5S])
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbFormIDCK(NAM0, 'Male Skin Texture', [TXST, NULL]),
    wbFormIDCK(NAM1, 'Female Skin texture', [TXST, NULL]),
    wbFormIDCK(NAM2, 'Male Skin Texture Swap List', [FLST, NULL]),
    wbFormIDCK(NAM3, 'Female Skin Texture Swap List', [FLST, NULL]),
    wbRArrayS('Additional Races', wbFormIDCK(MODL, 'Race', [RACE, NULL])),
    wbFormIDCk(SNDD, 'Footstep Sound', [FSTS, NULL]),
    wbFormIDCk(ONAM, 'Art Object', [ARTO])
  ]).SetSummaryKey([4])
    .SetAfterLoad(wbARMAAfterLoad);

  RegisterRecordDef(BOOK, 'Book', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbLStringKC(DESC, 'Book Text', 0, cpTranslate, True),
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbStruct(DATA, 'Data', [
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'Teaches Skill',
        {1} 'Can''t be Taken',
        {2} 'Teaches Spell'
        ])
      ).SetAfterSet(wbBOOKDataFlagsAfterSet)
       .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU8,
        wbEnum([], [
        0, 'Book/Tome',
        255, 'Note/Scroll'
        ])).IncludeFlag(dfSummaryNoName),
      wbUnused(2),
      wbUnion('Teaches', wbBOOKTeachesDecider, [
        wbUnused(4),
        wbInteger('Skill', itS32, wbSkillEnum).SetDefaultNativeValue(-1),
        wbFormIDCk('Spell', [SPEL])
      ]).SetDontShow(wbBookTeachesDontSHow),
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([1, 3, 4, 5, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(INAM, 'Inventory Art', [STAT]),
    wbLString(CNAM, 'Description', 0, cpTranslate)
  ]);

{>>>
  Skrim has its own ref record for every projectile type
  PARW 'Arrow'
  PBEA 'Beam'
  PFLA 'Flame'
  PCON 'Cone' (voice)
  PBAR 'Barrier'
  PGRE 'Traps'
  PHZD 'Hazards'
  I guess all of them have the same structure
<<<}
  ReferenceRecord(PARW, 'Placed Arrow');
  ReferenceRecord(PBAR, 'Placed Barrier');
  ReferenceRecord(PBEA, 'Placed Beam');
  ReferenceRecord(PCON, 'Placed Cone/Voice');
  ReferenceRecord(PFLA, 'Placed Flame');
  ReferenceRecord(PGRE, 'Placed Projectile');
  ReferenceRecord(PHZD, 'Placed Hazard');
  ReferenceRecord(PMIS, 'Placed Missile');

  RegisterRecordDef(CELL, 'Cell',
    wbFlags(wbFlagsList([
      10, 'Persistent',
      14, 'Partial Form',
      17, 'Off Limits',
      18, 'Compressed',
      19, 'Can''t Wait'
    ]), [14, 18])
      .SetFlagHasDontShow(14, wbFlagPartialFormDontShow),
  [
    wbEDID,
    wbFULL,
    {>>>
    Flags can be itU8, but CELL\DATA has a critical role in various wbImplementation.pas routines
    and replacing it with wbUnion generates error when setting for example persistent flag in REFR.
    So let it always be an integer
    <<<}
    wbInteger(DATA, 'Flags', itU16,
      wbFlags(wbSparseFlags([
      0, 'Is Interior Cell',
      1, 'Has Water',
      2, 'Can''t Travel From Here',
      3, 'No LOD Water',
      5, 'Public Area',
      6, 'Hand Changed',
      7, 'Show Sky',
      8, 'Use Sky Lighting',
      15, IsCS('Sunlight Shadows', '')
      ], False, 16))
    ).SetAfterSet(wbCELLDATAAfterSet)
     .SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbCellGrid,
    wbStruct(XCLL, 'Lighting', [
      wbByteColors('Ambient Color'),
      wbByteColors('Directional Color'),
      wbByteColors('Fog Color Near'),
      wbFloat('Fog Near'),
      wbFloat('Fog Far'),
      wbInteger('Directional Rotation XY', itS32),
      wbInteger('Directional Rotation Z', itS32),
      wbFloat('Directional Fade'),
      wbFloat('Fog Clip Distance'),
      wbFloat('Fog Power'),
      wbAmbientColors('Ambient Colors'),
      wbByteColors('Fog Color Far'),
      wbFloat('Fog Max'),
      wbFloat('Light Fade Begin'),
      wbFloat('Light Fade End'),
      wbInteger('Inherits', itU32, wbFlags([
        {0x00000001}'Ambient Color',
        {0x00000002}'Directional Color',
        {0x00000004}'Fog Color',
        {0x00000008}'Fog Near',
        {0x00000010}'Fog Far',
        {0x00000020}'Directional Rotation',
        {0x00000040}'Directional Fade',
        {0x00000080}'Clip Distance',
        {0x00000100}'Fog Power',
        {0x00000200}'Fog Max',
        {0x00000400}'Light Fade Distances'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetOptionalFrom(11)
      .SetSummaryKeyOnValue([0, 1, 2, 11, 3, 4, 15])
      .SetSummaryPrefixSuffixOnValue(15, 'Inherits {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetDontShow(wbCellExteriorDontShow)
      .SetIsRemovable(wbCellLightingIsRemovable),

    wbByteArray(TVDT, 'Terrain Visibility Data'),
    wbMHDTCELL,
    wbFormIDCk(LTMP, 'Lighting Template', [LGTM, NULL], False, cpNormal, True),
    wbByteArray(LNAM, 'Unknown', 0, cpIgnore), // leftover flags, they are now in XCLC

    {>>> XCLW sometimes has $FF7FFFFF and causes invalid floation point <<<}
    wbFloat(XCLW, 'Water Height').SetGetCP(wbCELLXCLWGetConflictPriority),
    //wbByteArray(XCLW, 'Water Height', 4),
    wbString(XNAM, 'Water Noise Texture'),
    wbArrayS(XCLR, 'Regions',
      wbFormIDCk('Region', [REGN])
        .SetFormIDFilter(wbCELLRegionFilter)
        .SetToStr(wbCELLRegionToStr)
    ).SetDontShow(wbCellInteriorDontShow),
    wbFormIDCk(XLCN, 'Location', [LCTN]),
    wbRStruct('Water Current Velocities', [
      wbRUnion('', [
        wbInteger(XWCN, 'Velocity Count', itU32, nil, cpBenign),
        wbInteger(XWCS, 'Velocity Count', itU32, nil, cpBenign)
      ]).IncludeFlag(dfUnionStaticResolve),
      wbArray(XWCU, 'Velocities',
        wbStruct('Current', [
          wbVec3('Velocity'),
          wbFloat
        ])
      ).SetCountPathOnValue('[0]', False)
       .SetRequired
       .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
       .IncludeFlag(dfNotAlignable)
    ]),
    wbFormIDCk(XCWT, 'Water', [WATR]),
    wbOwnership([XRGD]),
    wbFormIDCk(XILL, 'Lock List', [FLST, NPC_]),
    wbString(XWEM, 'Water Environment Map').SetDontShow(wbCellExteriorDontShow),
    wbFormIDCk(XCCM, 'Sky/Weather from Region', [REGN]),
    wbFormIDCk(XCAS, 'Acoustic Space', [ASPC]),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),
    wbFormIDCk(XCMO, 'Music Type', [MUSC]),
    wbFormIDCk(XCIM, 'Image Space', [IMGS])
  ]).SetAddInfo(wbCellAddInfo)
    .SetUnordered
    .SetAfterLoad(wbCELLAfterLoad);


  RegisterRecordDef(CLAS, 'Class', [
    wbEDID,
    wbFULLReq,
    wbDESCReq,
    wbICON,
    wbStruct(DATA, '', [
      wbByteArray('Unknown', 4),
      wbInteger('Teaches', itS8, wbEnum([
        'One Handed',
        'Two Handed',
        'Archery',
        'Block',
        'Smithing',
        'Heavy Armor',
        'Light Armor',
        'Pickpocket',
        'Lockpicking',
        'Sneak',
        'Alchemy',
        'Speech',
        'Alteration',
        'Conjuration',
        'Destruction',
        'Illusion',
        'Restoration',
        'Enchanting'
      ])),
      wbInteger('Maximum training level', itU8).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbTrainingLevelToStr),
      wbArray('Skill Weights', wbInteger('Weight', itU8), [
        'One Handed',
        'Two Handed',
        'Archery',
        'Block',
        'Smithing',
        'Heavy Armor',
        'Light Armor',
        'Pickpocket',
        'Lockpicking',
        'Sneak',
        'Alchemy',
        'Speech',
        'Alteration',
        'Conjuration',
        'Destruction',
        'Illusion',
        'Restoration',
        'Enchanting'
      ]),
      wbFloat('Bleedout Default'),
      wbInteger('Voice Points', itU32),
      wbArray('Attribute Weights', wbInteger('Weight', itU8), [
        'Health',
        'Magicka',
        'Stamina',
        'Unknown'
      ])
    ], cpNormal, True).SetSummaryKeyOnValue([2, 4, 5])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(CLMT, 'Climate', [
    wbEDID,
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

  RegisterRecordDef(SPGD, 'Shader Particle Geometry', [
    wbEDID,
    wbStruct(DATA, 'Data', [
      wbFloat('Gravity Velocity'),
      wbFloat('Rotation Velocity'),
      wbFloat('Particle Size X'),
      wbFloat('Particle Size Y'),
      wbFloat('Center Offset Min'),
      wbFloat('Center Offset Max'),
      wbFloat('Initial Rotation Range'),
      wbInteger('# of Subtextures X', itU32),
      wbInteger('# of Subtextures Y', itU32),
      wbInteger('Type', itU32, wbEnum([
        'Rain',
        'Snow'
      ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Box Size', itU32),
      wbFloat('Particle Density')
    ]).SetOptionalFrom(10)
      .SetSummaryKeyOnValue([9, 11, 2, 3, 0, 1, 10])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbString(ICON, 'Particle Texture')
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(RFCT, 'Visual Effect', [
    wbEDID,
    wbStruct(DATA, 'Effect Data', [
      wbFormIDCK('Effect Art', [ARTO, NULL]),
      wbFormIDCK('Shader', [EFSH, NULL]),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001}'Rotate to Face Target',
        {0x00000002}'Attach to Camera',
        {0x00000004}'Inherit Rotation'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(2, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(CONT, 'Container',
    wbFlags(wbFlagsList([
      15, 'Has Distant LOD',
      16, 'Random Anim Start',
      25, 'Obstacle',
      26, 'Navmesh - Filter',
      27, 'Navmesh - Bounding Box',
      30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbCOCT,
    wbCNTOs,
    wbDEST,
    wbStruct(DATA, '', [
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'Allow Sounds When Animation',
        {0x02} 'Respawns',
        {0x04} 'Show Owner'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbFormIDCk(SNAM, 'Sound - Open', [SNDR]),
    wbFormIDCk(QNAM, 'Sound - Close', [SNDR])
  ]);

  wbAIDT :=
    wbStruct(AIDT, 'AI Data', [
     {00} wbInteger('Aggression', itU8, wbAggressionEnum).IncludeFlag(dfSummaryNoName),
     {01} wbInteger('Confidence', itU8, wbConfidenceEnum).IncludeFlag(dfSummaryNoName),
     {02} wbInteger('Energy Level', itU8),
     {03} wbInteger('Morality', itU8, wbMoralityEnum),
     {04} wbInteger('Mood', itU8, wbMoodEnum),
          wbInteger('Assistance', itU8, wbAssistanceEnum).IncludeFlag(dfSummaryNoName),
          wbStruct('Aggro', [
            wbInteger('Aggro Radius Behavior', itU8, wbBoolEnum),
            wbInteger('Unused', itU8, nil, nil, cpIgnore),
            wbInteger('Warn', itU32).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Aggro Radius Behavior'])),
            wbInteger('Warn/Attack', itU32).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Aggro Radius Behavior'])),
            wbInteger('Attack', itU32).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Aggro Radius Behavior']))
          ]).SetSummaryKey([0, 2, 3, 4])
            .SetSummaryMemberMaxDepth(0, 1)
            .IncludeFlag(dfSummaryMembersAsList)
            .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1, 5, 2, 3, 4, 6])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetRequired;

  wbAttackAnimationEnum := wbEnum([], [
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
     97, 'PlaceMine',
    103, 'PlaceMine2',
    109, 'AttackThrow',
    115, 'AttackThrow2',
    121, 'AttackThrow3',
    127, 'AttackThrow4',
    133, 'AttackThrow5',
    255, ' DEFAULT'
  ]);

  RegisterRecordDef(CSTY, 'Combat Style',
    wbFlags(wbFlagsList([
      19, 'Allow Dual Wielding'
    ])), [
    wbEDID,
    wbStruct(CSGD, 'General', [
      wbFloat('Offensive Mult'),
      wbFloat('Defensive Mult'),
      wbFloat('Group Offensive Mult'),
      // keep as separate floats, some elements can be omitted
      wbFloat('Equipment Score Mult - Melee'),
      wbFloat('Equipment Score Mult - Magic'),
      wbFloat('Equipment Score Mult - Ranged'),
      wbFloat('Equipment Score Mult - Shout'),
      wbFloat('Equipment Score Mult - Unarmed'),
      wbFloat('Equipment Score Mult - Staff'),
      wbFloat('Avoid Threat Chance')
    ]).SetOptionalFrom(0)
      .SetSummaryKeyOnValue([0, 1, 2, 9, 3, 4, 5, 6, 7, 8])
      .SetSummaryPrefixSuffixOnValue(3, 'Equipment Score Mult: Melee ', '')
      .SetSummaryPrefixSuffixOnValue(4, 'Magic ', '')
      .SetSummaryPrefixSuffixOnValue(5, 'Ranged ', '')
      .SetSummaryPrefixSuffixOnValue(6, 'Shout ', '')
      .SetSummaryPrefixSuffixOnValue(7, 'Unarmed ', '')
      .SetSummaryPrefixSuffixOnValue(8, 'Staff ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbUnknown(CSMD, cpIgnore),
    wbStruct(CSME, 'Melee', [
      wbFloat('Attack Staggered Mult'),
      wbFloat('Power Attack Staggered Mult'),
      wbFloat('Power Attack Blocking Mult'),
      wbFloat('Bash Mult'),
      wbFloat('Bash Recoil Mult'),
      wbFloat('Bash Attack Mult'),
      wbFloat('Bash Power Attack Mult'),
      wbFloat('Special Attack Mult')
    ]).SetOptionalFrom(0)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(CSCR, 'Close Range', [
      wbFloat('Circle Mult'),
      wbFloat('Fallback Mult'),
      wbFloat('Flank Distance'),
      wbFloat('Stalk Time')
    ]).SetOptionalFrom(0)
      .SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(CSLR, 'Long Range', [
      wbFloat('Strafe Mult')
    ]).SetSummaryKeyOnValue([0])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(CSFL, 'Flight', [
      wbFloat('Hover Chance'),
      wbFloat('Dive Bomb Chance'),
      wbFloat('Ground Attack Chance'),
      wbFloat('Hover Time'),
      wbFloat('Ground Attack Time'),
      wbFloat('Perch Attack Chance'),
      wbFloat('Perch Attack Time'),
      wbFloat('Flying Attack Chance')
    ]).SetOptionalFrom(0)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(DATA, 'Flags', itU32, wbFlags([
      {0x01} 'Dueling',
      {0x02} 'Flanking',
      {0x04} 'Allow Dual Wielding'
    ])).SetRequired.IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(DIAL, 'Dialog Topic',
    wbFlags(wbFlagsList([
      14, 'Partial Form'
    ]), [14]), [
    wbEDID,
    wbFULL.IncludeFlagOnValue(dfStringTrim),
    wbFloat(PNAM, 'Priority')
      .SetDefaultNativeValue(50)
      .SetRequired,
    wbFormIDCk(BNAM, 'Branch', [DLBR]),
    wbFormIDCkNoReach(QNAM, 'Quest', [QUST]).IncludeFlag(dfSummaryExcludeNULL).SetToStr(wbDIALQuestToStr),
    wbStruct(DATA, 'Data', [
      wbInteger('Do All Before Repeating', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbInteger('Category', itU8,
        wbEnum([
        {0} 'Player',
        {1} 'Favor',
        {2} 'Scene',
        {3} 'Combat',
        {4} 'Favors',
        {5} 'Detection',
        {6} 'Service',
        {7} 'Miscellaneous'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Subtype', itU16,
        wbEnum([
        {0}   'Custom',
        {1}   'ForceGreet',
        {2}   'Rumors',
        {3}   'Custom?',
        {4}   'Intimidate',
        {5}   'Flatter',
        {6}   'Bribe',
        {7}   'Ask Gift',
        {8}   'Gift',
        {9}   'Ask Favor',
        {10}  'Favor',
        {11}  'Show Relationships',
        {12}  'Follow',
        {13}  'Reject',
        {14}  'Scene',
        {15}  'Show',
        {16}  'Agree',
        {17}  'Refuse',
        {18}  'ExitFavorState',
        {19}  'MoralRefusal',
        {20}  'FlyingMountLand',
        {21}  'FlyingMountCancelLand',
        {22}  'FlyingMountAcceptTarget',
        {23}  'FlyingMountRejectTarget',
        {24}  'FlyingMountNoTarget',
        {25}  'FlyingMountDestinationReached',
        {26}  'Attack',
        {27}  'PowerAttack',
        {28}  'Bash',
        {29}  'Hit',
        {30}  'Flee',
        {31}  'Bleedout',
        {32}  'AvoidThreat',
        {33}  'Death',
        {34}  'GroupStrategy',
        {35}  'Block',
        {36}  'Taunt',
        {37}  'AllyKilled',
        {38}  'Steal',
        {39}  'Yield',
        {40}  'AcceptYield',
        {41}  'PickpocketCombat',
        {42}  'Assault',
        {43}  'Murder',
        {44}  'AssaultNC',
        {45}  'MurderNC',
        {46}  'PickpocketNC',
        {47}  'StealFromNC',
        {48}  'TrespassAgainstNC',
        {49}  'Trespass',
        {50}  'WereTransformCrime',
        {51}  'VoicePowerStartShort',
        {52}  'VoicePowerStartLong',
        {53}  'VoicePowerEndShort',
        {54}  'VoicePowerEndLong',
        {55}  'AlertIdle',
        {56}  'LostIdle',
        {57}  'NormalToAlert',
        {58}  'AlertToCombat',
        {59}  'NormalToCombat',
        {60}  'AlertToNormal',
        {61}  'CombatToNormal',
        {62}  'CombatToLost',
        {63}  'LostToNormal',
        {64}  'LostToCombat',
        {65}  'DetectFriendDie',
        {66}  'ServiceRefusal',
        {67}  'Repair',
        {68}  'Travel',
        {69}  'Training',
        {70}  'BarterExit',
        {71}  'RepairExit',
        {72}  'Recharge',
        {73}  'RechargeExit',
        {74}  'TrainingExit',
        {75}  'ObserveCombat',
        {76}  'NoticeCorpse',
        {77}  'TimeToGo',
        {78}  'GoodBye',
        {79}  'Hello',
        {80}  'SwingMeleeWeapon',
        {81}  'ShootBow',
        {82}  'ZKeyObject',
        {83}  'Jump',
        {84}  'KnockOverObject',
        {85}  'DestroyObject',
        {86}  'StandonFurniture',
        {87}  'LockedObject',
        {88}  'PickpocketTopic',
        {89}  'PursueIdleTopic',
        {90}  'SharedInfo',
        {91}  'PlayerCastProjectileSpell',
        {92}  'PlayerCastSelfSpell',
        {93}  'PlayerShout',
        {94}  'Idle',
        {95}  'EnterSprintBreath',
        {96}  'EnterBowZoomBreath',
        {97}  'ExitBowZoomBreath',
        {98}  'ActorCollidewithActor',
        {99}  'PlayerinIronSights',
        {100} 'OutofBreath',
        {101} 'CombatGrunt',
        {102} 'LeaveWaterBreath'
        ]),
      cpIgnore).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([1, 2, 0])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger(SNAM, 'Subtype Name', itU32, wbSubtypeNamesEnum)
      .SetDefaultNativeValue(Sig2Int('CUST'))
      .SetAfterSet(procedure(const aElement: IwbElement; const aOldValue, aNewValue: Variant)
        begin
          var lContainer: IwbContainer;
          if (wbAssignDepth > 1) or not Supports(aElement, IwbContainer, lContainer) then
            Exit;

          var lSubtype := lContainer.ElementByPath['..\DATA\Subtype'];
          if not Assigned(lSubtype) then
            Exit;

          lSubtype.EditValue := aElement.EditValue;
        end)
       .SetRequired,
    wbInteger(TIFC, 'Info Count', itU32, nil, cpIgnore),
    wbINOM,
    wbINOA
  ]).SetSummaryKey([4, 5])
    .SetSummaryMemberPrefixSuffix(4, '', ':')
    .SetSummaryDelimiter(' ')
    .SetAddInfo(wbDIALAddInfo)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DOOR, 'Door',
    wbFlags(wbFlagsList([
      15, 'Has Distant LOD',
      16, 'Random Anim Start',
      23, 'Is Marker',
      25, 'Obstacle'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbFormIDCk(SNAM, 'Sound - Open', [SNDR]),
    wbFormIDCk(ANAM, 'Sound - Close', [SNDR]),
    wbFormIDCk(BNAM, 'Sound - Loop', [SNDR]),
    wbInteger(FNAM, 'Flags', itU8, wbFlags([
      '',
      'Automatic',
      'Hidden',
      'Minimal Use',
      'Sliding',
      'Do Not Open in Combat Search'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArrayS('Random teleport destinations', wbFormIDCk(TNAM, 'Destination', [CELL, WRLD]))
  ]);

  RegisterRecordDef(EFSH, 'Effect Shader', [
    wbEDID,
    wbString(ICON, 'Fill Texture'),
    wbString(ICO2, 'Particle Shader Texture'),
    wbString(NAM7, 'Holes Texture'),
    wbString(NAM8, 'Membrane Palette Texture'),
    wbString(NAM9, 'Particle Palette Texture'),
    wbStruct(DATA, '', [
      wbInteger('Flags (Unused)', itU8,
        wbFlags([
        {0} 'No Membrane Shader',
        {1} 'Membrane Grayscale Color',
        {2} 'Membrane Grayscale Alpha',
        {3} 'No Particle Shader',
        {4} 'Edge Effect Inverse',
        {5} 'Affect Skin Only',
        {6} 'Ignore Alpha',
        {7} 'Project UVs'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbInteger('Membrane Shader - Source Blend Mode', itU32, wbBlendModeEnum),
      wbInteger('Membrane Shader - Blend Operation', itU32, wbBlendOpEnum),
      wbInteger('Membrane Shader - Z Test Function', itU32, wbZTestFuncEnum),
      wbByteColors('Fill/Texture Effect - Color Key 1'),
      wbFloat('Fill/Texture Effect - Alpha Fade In Time'),
      wbFloat('Fill/Texture Effect - Full Alpha Time'),
      wbFloat('Fill/Texture Effect - Alpha Fade Out Time'),
      wbFloat('Fill/Texture Effect - Persistent Alpha Ratio'),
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
      wbFloat('Edge Effect - Alpha Pulse Frequency'),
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
      wbFloat('Particle Shader - Persistant Particle Count'),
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
      wbFloat('Addon Models - Scale Out Time'),
      wbUnion('Ambient Sound', wbFormVersionDecider(37), [
        wbFormIDCk('Ambient Sound', [SOUN, NULL]),
        wbFormIDCk('Ambient Sound', [SNDR, NULL])
      ]).IncludeFlag(dfUnionStaticResolve),
      wbByteColors('Fill/Texture Effect - Color Key 2'),
      wbByteColors('Fill/Texture Effect - Color Key 3'),
      wbStruct('Fill/Texture Effect - Color Key Scale/Time', [
        wbFloat('Color Key 1 - Scale'),
        wbFloat('Color Key 2 - Scale'),
        wbFloat('Color Key 3 - Scale'),
        wbFloat('Color Key 1 - Time'),
        wbFloat('Color Key 2 - Time'),
        wbFloat('Color Key 3 - Time')
      ]).SetSummaryKey([0, 3, 1, 4, 2, 5])
        .SetSummaryMemberPrefixSuffix(0, 'Key 1: Scale ', '')
        .SetSummaryMemberPrefixSuffix(3, 'Time ', '')
        .SetSummaryMemberPrefixSuffix(1, 'Key 2: Scale ', '')
        .SetSummaryMemberPrefixSuffix(4, 'Time ', '')
        .SetSummaryMemberPrefixSuffix(2, 'Key 3: Scale ', '')
        .SetSummaryMemberPrefixSuffix(5, 'Time ', '')
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat('Color Scale'),
      wbFloat('Birth Position Offset'),
      wbFloat('Birth Position Offset Range +/-'),
      wbStruct('Particle Shader Animated', [
        wbInteger('Start Frame', itU32),
        wbInteger('Start Frame Variation', itU32),
        wbInteger('End Frame', itU32),
        wbInteger('Loop Start Frame', itU32),
        wbInteger('Loop Start Variation', itU32),
        wbInteger('Frame Count', itU32),
        wbInteger('Frame Count Variation', itU32)
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbInteger('Flags', itU32,
        wbFlags([
        {0}  'No Membrane Shader',
        {1}  'Membrane Grayscale Color',
        {2}  'Membrane Grayscale Alpha',
        {3}  'No Particle Shader',
        {4}  'Edge Effect Inverse',
        {5}  'Affect Skin Only',
        {6}  'Ignore Alpha',
        {7}  'Project UVs',
        {8}  'Ignore Base Geometry Alpha',
        {9}  'Lighting',
        {10} 'No Weapons',
        {11} 'Unknown 11',
        {12} 'Unknown 12',
        {13} 'Unknown 13',
        {14} 'Unknown 14',
        {15} 'Particle Animated',
        {16} 'Particle Grayscale Color',
        {17} 'Particle Grayscale Alpha',
        {18} 'Unknown 18',
        {19} 'Unknown 19',
        {20} 'Unknown 20',
        {21} 'Unknown 21',
        {22} 'Unknown 22',
        {23} 'Unknown 23',
        {24} 'Use Blood Geometry'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Fill/Texture Effect - Texture Scale (U)'),
      wbFloat('Fill/Texture Effect - Texture Scale (V)'),
      wbInteger('Scene Graph Emit Depth Limit (unused)', itU16),
      wbUnused(2)
    ]).SetOptionalFrom(0)
      .SetSummaryKeyOnValue([5, 15])
      .SetSummaryPrefixSuffixOnValue(5, 'Fill Color ', '')
      .SetSummaryPrefixSuffixOnValue(15, 'Edge Color ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]).SetSummaryKey([1, 2, 3])
    .SetSummaryDelimiter(', ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ENCH, 'Enchantment', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Enchantment Cost', itS32),
      wbInteger('Flags', itU32,
         wbFlags([
        'No Auto-Calc',
        '',
        'Extend Duration On Recast'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Cast Type', itU32, wbCastEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Enchantment Amount', itS32),
      wbInteger('Delivery', itU32, wbDeliveryEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Enchant Type', itU32,
        wbEnum([], [
        $06, 'Enchantment',
        $0C, 'Staff Enchantment'
        ])).IncludeFlag(dfSummaryNoName),
      wbFloat('Charge Time'),
      wbFormIDCk('Base Enchantment', [ENCH, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Worn Restrictions', [FLST, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetOptionalFrom(8)
      .SetSummaryKeyOnValue([5, 2, 4, 0, 3, 6, 7, 8, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbEffectsReq
  ]);

  RegisterRecordDef(EYES, 'Eyes',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbFULLReq,
    wbString(ICON, 'Texture', 0, cpNormal, True),
    wbInteger(DATA, 'Flags', itU8, wbFlags([
      {0x01}'Playable',
      {0x02}'Not Male',
      {0x04}'Not Female',
      {0x08}'Unknown 4',
      {0x10}'Unknown 5',
      {0x20}'Unknown 6',
      {0x40}'Unknown 7',
      {0x80}'Unknown 8'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]);

  wbFactionRank :=
    wbRStructSK([0], 'Rank', [
      wbInteger(RNAM, 'Rank#', itU32),
      wbLString(MNAM, 'Male Title', 0, cpTranslate),
      wbLString(FNAM, 'Female Title', 0, cpTranslate),
      wbString(INAM, 'Insignia Unused')
    ]).SetSummaryKey([0,1,2])
      .SetSummaryMemberPrefixSuffix(0, 'Rank: ', '')
      .SetSummaryMemberPrefixSuffix(1, 'M-Title: "', '"')
      .SetSummaryMemberPrefixSuffix(2, 'F-Title: "', '"')
      .SetSummaryDelimiter(', ')
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpFactionRanks in DefineOptions.Collapse);

  RegisterRecordDef(FACT, 'Faction', [
    wbEDID,
    wbFULL,
    wbFactionRelations,
    wbInteger(DATA, 'Flags', itU32,
      wbFlags(wbSparseFlags([
      0,  'Hidden from PC',
      1,  'Special Combat',
      6,  'Track Crime',
      7,  'Ignore Crimes: Murder',
      8,  'Ignore Crimes: Assault',
      9,  'Ignore Crimes: Stealing',
      10, 'Ignore Crimes: Trespass',
      11, 'Do Not Report Crimes Against Members',
      12, 'Crime Gold - Use Defaults',
      13, 'Ignore Crimes: Pickpocket',
      14, 'Vendor',
      15, 'Can Be Owner',
      16, 'Ignore Crimes: Werewolf'
      ], False, 17))
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(JAIL, 'Exterior Jail Marker', [REFR]),
    wbFormIDCk(WAIT, 'Follower Wait Marker', [REFR]),
    wbFormIDCk(STOL, 'Stolen Goods Container', [REFR]),
    wbFormIDCk(PLCN, 'Player Inventory Container', [REFR]),
    wbFormIDCk(CRGR, 'Shared Crime Faction List', [FLST]),
    wbFormIDCk(JOUT, 'Jail Outfit', [OTFT]),
    wbStruct(CRVA, 'Crime Values', [
      {01} wbInteger('Arrest', itU8, wbBoolEnum),
      {02} wbInteger('Attack On Sight', itU8, wbBoolEnum),
      {02} wbInteger('Murder', itU16),
      {02} wbInteger('Assault', itU16),
      {02} wbInteger('Trespass', itU16),
      {02} wbInteger('Pickpocket', itU16),
      {02} wbInteger('Unknown', itU16),
      {02} wbFloat('Steal Multiplier'),
      {02} wbInteger('Escape', itU16),
      {02} wbInteger('Werewolf', itU16)
      ]).SetOptionalFrom(7)
        .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 7, 8, 9])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
        .SetRequired,
    wbRArrayS('Ranks', wbFactionRank),
    wbFormIDCk(VEND, 'Vendor Buy/Sell List', [FLST]),
    wbFormIDCk(VENC, 'Merchant Container', [REFR]),
    wbStruct(VENV, 'Vendor Values', [
      {01} wbInteger('Start Hour', itU16),
      {02} wbInteger('End Hour', itU16),
      {02} wbInteger('Radius', itU16),
      {02} wbByteArray('Unknown 1', 2),
           wbInteger('Only Buys Stolen Items', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
           wbInteger('Not Sell/Buy', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      {02} wbByteArray('Unknown 2', 2)
      ]).SetSummaryKeyOnValue([0, 1, 2, 4, 5])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
        .SetRequired,
    wbPLVD,
    wbCITC,
    wbConditions
  ]);

  RegisterRecordDef(FURN, 'Furniture',
    wbFlags(wbFlagsList([
      7, 'Is Perch',
     15, 'Has Distant LOD',
     16, 'Random Anim Start',
     23, 'Is Marker',
     25, 'Obstacle',
     28, 'Must Exit To Talk',
     29, 'Child Can Use'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbByteColors(PNAM, 'Marker Color (Unused)'),
    wbInteger(FNAM, 'Flags', itU16, wbFlags([
      {0x0001} 'Unknown 0',
      {0x0002} 'Ignored By Sandbox'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(KNAM, 'Interaction Keyword', [KYWD, NULL]),
    wbInteger(MNAM, 'Active Markers / Flags', itU32, wbFlags([
      {0x00000001} 'Sit 0',
      {0x00000002} 'Sit 1',
      {0x00000004} 'Sit 2',
      {0x00000008} 'Sit 3',
      {0x00000010} 'Sit 4',
      {0x00000020} 'Sit 5',
      {0x00000040} 'Sit 6',
      {0x00000080} 'Sit 7',
      {0x00000100} 'Sit 8',
      {0x00000200} 'Sit 9',
      {0x00000400} 'Sit 10',
      {0x00000800} 'Sit 11',
      {0x00001000} 'Sit 12',
      {0x00002000} 'Sit 13',
      {0x00004000} 'Sit 14',
      {0x00008000} 'Sit 15',
      {0x00010000} 'Sit 16',
      {0x00020000} 'Sit 17',
      {0x00040000} 'Sit 18',
      {0x00080000} 'Sit 19',
      {0x00100000} 'Sit 20',
      {0x00200000} 'Sit 21',
      {0x00400000} 'Sit 22',
      {0x00800000} 'Sit 23',
      {0x01000000} 'Unknown 25',
      {0x02000000} 'Disables Activation',
      {0x04000000} 'Is Perch',
      {0x08000000} 'Must Exit to Talk',
      {0x10000000} 'Has Lean Marker',
      {0x20000000} 'Unknown 30',
      {0x40000000} 'Has Sit Marker',
      {0x80000000} 'Has Sleep Marker'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbStruct(WBDT, 'Workbench Data', [
      wbInteger('Bench Type', itU8, wbEnum([
        {0} 'None',
        {1} 'Create object',
        {2} 'Smithing Weapon',
        {3} 'Enchanting',
        {4} 'Enchanting Experiment',
        {5} 'Alchemy',
        {6} 'Alchemy Experiment',
        {7} 'Smithing Armor'
      ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Uses Skill', itS8, wbSkillEnum)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCk(NAM1, 'Associated Spell', [SPEL]),
    wbRArray('Markers', wbRStruct('Marker', [
      wbInteger(ENAM, 'Marker Index', itU32),
      wbStruct(NAM0, 'Disabled Entry Points', [
        wbByteArray('Unknown', 2),
        wbInteger('Disabled Points', itU16, wbFurnitureEntryTypeFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([1])
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFormIDCk(FNMK, 'Marker Keyword', [KYWD, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKey([0, 2, 1])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryMemberPrefixSuffix(1, 'Disabled Entry Points {', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbRArray('Marker Entry Points', wbStruct(FNPR, 'Marker', [
      wbInteger('Type', itU16, wbFurnitureAnimEnum),
      wbInteger('Entry Points', itU16, wbFurnitureEntryTypeFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfNoMove),
    wbString(XMRK, 'Model FileName')
  ]);

//----------------------------------------------------------------------------
// For expansion to use wbGLOBUnionDecider to display Short, Long, Float
// correctly without making a signed float by default
//----------------------------------------------------------------------------
  RegisterRecordDef(GLOB, 'Global',
    wbFlags(wbFlagsList([
      6, 'Constant'
    ])), [
    wbEDID,
    wbInteger(FNAM, 'Type', itU8, wbEnum([], [
      Ord('s'), 'Short',
      Ord('l'), 'Long',
      Ord('f'), 'Float'
    ]), cpNormal, True).SetDefaultEditValue('Float'),
    wbFloat(FLTV, 'Value', cpNormal, True)
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(GMST, 'Game Setting', [
    wbString(EDID, 'Editor ID', 0, cpCritical, True).SetAfterSet(wbGMSTEDIDAfterSet).IncludeFlag(dfKeepInPartialForm),
    wbUnion(DATA, 'Value', wbGMSTUnionDecider, [
      wbLString('Name', 0, cpTranslate),
      wbInteger('Int', itS32),
      wbFloat('Float'),
      wbInteger('Bool', itU32, wbBoolEnum)
    ]).SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfIndexEditorID);

  RegisterRecordDef(KYWD, 'Keyword', [
    wbEDID,
    wbByteRGBA(CNAM).SetRequired
  ]);

  RegisterRecordDef(LCRT, 'Location Reference Type', [
    wbEDID,
    wbByteRGBA(CNAM).SetRequired
  ]);

  RegisterRecordDef(AACT, 'Action', [
    wbEDID,
    wbByteRGBA(CNAM).SetRequired
  ]);

  RegisterRecordDef(TXST, 'Texture Set', [
    wbEDID,
    wbObjectBounds,
    wbRStruct('Textures (RGB/A)', [
      wbString(TX00,'Diffuse'),
      wbString(TX01,'Normal/Gloss'),
      wbString(TX02,'Environment Mask/Subsurface Tint'),
      wbString(TX03,'Glow/Detail Map'),
      wbString(TX04,'Height'),
      wbString(TX05,'Environment'),
      wbString(TX06,'Multilayer'),
      wbString(TX07,'Backlight Mask/Specular')
    ]).SetSummaryKey([0])
      .IncludeFlag(dfSummaryMembersNoName),
    wbDODT,
    wbInteger(DNAM, 'Flags', itU16, wbFlags([
      {0x0001}'No Specular Map',
      {0x0002}'Facegen Textures',
      {0x0004}'Has Model Space Normal Map'
    ]), cpNormal, False).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]).SetSummaryKey([2, 3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(HDPT, 'Head Part',
    wbFlags(wbFlagsList([
    2, 'Non-Playable'
    ])), [
    wbEDID,
    wbFULL,
    wbGenericModel,
    wbInteger(DATA, 'Flags', itU8,
      wbFlags([
      {0} 'Playable',
      {1} 'Male',
      {2} 'Female',
      {3} 'Is Extra Part',
      {4} 'Use Solid Tint'
      ])
    ).SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(PNAM, 'Type', itU32,
      wbEnum([
      {0} 'Misc',
      {1} 'Face',
      {2} 'Eyes',
      {3} 'Hair',
      {4} 'Facial Hair',
      {5} 'Scar',
      {6} 'Eyebrows'
      ])
    ).SetRequired,
    wbRArrayS('Extra Parts',
      wbFormIDCk(HNAM, 'Part', [HDPT])
    ),
    wbRArray('Parts',
      wbRStruct('Part', [
        wbInteger(NAM0, 'Part Type', itU32,
          wbEnum([
          {0} 'Race Morph',
          {1} 'Tri',
          {2} 'Chargen Morph'
        ])),
        wbString(NAM1, 'Filename').SetRequired
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)),
    wbFormIDCk(TNAM, 'Texture Set', [TXST]),
    wbFormIDCk(CNAM, 'Color', [CLFM]),
    wbFormIDCk(RNAM, 'Valid Races', [FLST])
  ]);

  RegisterRecordDef(ASPC, 'Acoustic Space', [
    wbEDID,
    wbObjectBounds,
    wbFormIDCk(SNAM, 'Ambient Sound', [SNDR]),
    wbFormIDCk(RDAT, 'Use Sound from Region (Interiors Only)', [REGN]),
    wbFormIDCk(BNAM, 'Environment Type (reverb)', [REVB])
  ]);

  RegisterRecordDef(MSTT, 'Moveable Static',
    wbFlags(wbFlagsList([
      2, 'Never Fades',
      8, 'Must Update Anims',
      9, 'Hidden From Local Map',
     15, 'Has Distant LOD',
     16, 'Random Anim Start',
     19, 'Has Currents',
     25, 'Obstacle',
     26, 'Navmesh - Filter',
     27, 'Navmesh - Bounding Box',
     30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbInteger(DATA, 'Flags', itU8,
      wbFlags([
      {0} 'On Local Map',
      {1} 'Unknown 1',
      {2} 'Static'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
         .SetRequired,
    wbFormIDCk(SNAM, 'Looping Sound', [SNDR])
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IDLM, 'Idle Marker',
    wbFlags(wbFlagsList([
    29, 'Child Can Use'
    ])), [
    wbEDID,
    wbObjectBounds,
    wbIdleAnimation,
    wbGenericModel
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(PROJ, 'Projectile', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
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
        'Disable Combat Aim Correction',
        'Rotation'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      {02} wbInteger('Type', itU16, wbEnum([], [
        $01, 'Missile',
        $02, 'Lobber',
        $04, 'Beam',
        $08, 'Flame',
        $10, 'Cone',
        $20, 'Barrier',
        $40, 'Arrow'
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
      {40} wbFormIDCk('Sound', [SNDR,NULL]),
      {44} wbFloat('Muzzle Flash - Duration'),
      {48} wbFloat('Fade Duration'),
      {52} wbFloat('Impact Force'),
      {56} wbFormIDCk('Sound - Countdown', [SNDR,NULL]),
      {60} wbFormIDCk('Sound - Disable', [SNDR,NULL]),
      {64} wbFormIDCk('Default Weapon Source', [WEAP, NULL]),
      {68} wbFloat('Cone Spread'),
      {72} wbFloat('Collision Radius'),
      {76} wbFloat('Lifetime'),
      {80} wbFloat('Relaunch Interval'),
           wbFormIDCk('Decal Data', [TXST, NULL]),
           wbFormIDCk('Collision Layer', [COLL, NULL])
    ]).SetOptionalFrom(22)
      .SetSummaryKeyOnValue([1, 3, 4, 2, 10, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbRStructSK([0], 'Muzzle Flash Model', [
      wbString(NAM1, 'Model FileName'),
      wbModelInfo(NAM2)
    ], [], cpNormal, True),
    wbInteger(VNAM, 'Sound Level', itU32, wbSoundLevelEnum, cpNormal, True)
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(HAZD, 'Hazard', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD, NULL]),
    wbStruct(DATA, 'Data', [
      wbInteger('Limit', itU32),
      wbFloat('Radius'),
      wbFloat('Lifetime'),
      wbFloat('Image Space Radius'),
      wbFloat('Target Interval'),
      wbInteger('Flags', itU32, wbFlags([
        {0x01} 'Affects Player Only',
        {0x02} 'Inherit Duration from Spawn Spell',
        {0x04} 'Align to Impact Normal',
        {0x08} 'Inherit Radius from Spawn Spell',
        {0x10} 'Drop to Ground'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFormIDCk('Spell', [SPEL, ENCH, NULL]),
      wbFormIDCk('Light', [LIGH, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Impact Data Set', [IPDS, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Sound', [SNDR,NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([6, 0, 1, 2, 4, 3, 7, 8, 9, 5])
      .SetSummaryPrefixSuffixOnValue(5, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(SLGM, 'Soul Gem',
    wbFlags(wbFlagsList([
      17, 'Can Hold NPC Soul'
    ])), [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbStruct(DATA, '', [
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbInteger(SOUL, 'Contained Soul', itU8, wbSoulGemEnum, cpNormal, True),
    wbInteger(SLCP, 'Maximum Capacity', itU8, wbSoulGemEnum, cpNormal, True),
    wbFormIDCk(NAM0, 'Linked To', [SLGM])
  ]);

  wbNVNM :=
    wbStruct(NVNM, 'Geometry', [
      wbInteger('Version', itU32).SetDefaultNativeValue(12),
      wbStruct('Pathing Cell', [
        wbInteger('CRC Hash', itU32, wbCRCValuesEnum).SetDefaultEditValue('PathingCell'),
        wbFormIDCk('Parent World', [WRLD, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbUnion('Parent Cell', wbNVNMParentDecider, [
          wbStruct('Coordinates', [
            wbInteger('Grid Y', itS16),
            wbInteger('Grid X', itS16)
          ]).SetSummaryKey([1, 0])
            .SetSummaryMemberPrefixSuffix(1, '<X: ', ',')
            .SetSummaryMemberPrefixSuffix(0, 'Y: ', '>')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse),
          wbFormIDCk('Parent Cell', [CELL])
        ])
      ]).SetSummaryKey([2,1])
        .IncludeFlag(dfSummaryMembersNoName).IncludeFlag(dfSummaryNoName),
      IfThen(DefineOptions.SimpleRecords,
        wbArray('Vertices',
          wbByteArray('Vertex', 12),
        -1).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
        wbArray('Vertices',
          wbVec3('Vertex'),
        -1).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
      ),
      IfThen(DefineOptions.SimpleRecords,
        wbArray('Triangles',
          wbByteArray('Triangles', 16),
        -1).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
        wbArray('Triangles',
          wbStruct('Triangle', [
            wbInteger('Vertex 0', itU16, wbVertexToStr0, wbVertexToInt0).SetLinksToCallback(wbVertexLinksTo),
            wbInteger('Vertex 1', itU16, wbVertexToStr1, wbVertexToInt1).SetLinksToCallback(wbVertexLinksTo),
            wbInteger('Vertex 2', itU16, wbVertexToStr2, wbVertexToInt2).SetLinksToCallback(wbVertexLinksTo),
            wbInteger('Edge 0-1', itS16, wbEdgeToStr0, wbEdgeToInt0).SetLinksToCallback(wbEdgeLinksTo0),
            wbInteger('Edge 1-2', itS16, wbEdgeToStr1, wbEdgeToInt1).SetLinksToCallback(wbEdgeLinksTo1),
            wbInteger('Edge 2-0', itS16, wbEdgeToStr2, wbEdgeToInt2).SetLinksToCallback(wbEdgeLinksTo2),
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
            .IncludeFlag(dfSummaryMembersNoName),
        -1).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
      ),
      wbArray('Edge Links',
        wbStruct('Edge Link', [
          wbInteger('Type', itU32, wbNavmeshEdgeLinkEnum).SetGetCP(wbNAVMEdgeLinksGetCP),
          wbFormIDCk('Navmesh', [NAVM]).SetGetCP(wbNAVMEdgeLinksGetCP),
          wbInteger('Triangle', itS16).SetGetCP(wbNAVMEdgeLinksGetCP)
        ]).SetSummaryKey([2, 1])
          .SetSummaryMemberPrefixSuffix(2, 'Tri: [', ']')
          .SetSummaryMemberPrefixSuffix(1, 'Nav: ', '')
          .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
      -1).IncludeFlag(dfSummaryNoName).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
      wbArrayS('Door Links',
        wbStructSK([0, 2], 'Door Link', [
          wbInteger('Triangle', itS16).SetLinksToCallback(wbTriangleLinksTo),
          wbInteger('CRC Hash', itU32, wbCRCValuesEnum)
            .SetDefaultEditValue('PathingDoor'),
          wbFormIDCk('Door Ref', [REFR])
        ]).SetSummaryKey([0, 2])
          .SetSummaryMemberPrefixSuffix(0, 'Tri: [', ']')
          .SetSummaryMemberPrefixSuffix(2, 'Door: ', '')
          .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
      -1).IncludeFlag(dfSummaryNoName),
      IfThen(DefineOptions.SimpleRecords,
        wbArray('Cover Triangles',
          wbByteArray('Triangle', 2),
        -1).IncludeFlag(dfNotAlignable),
        wbArray('Cover Triangles',
          wbInteger('Triange', itS16).SetLinksToCallback(wbTriangleLinksTo),
        -1).IncludeFlag(dfNotAlignable)
      ),
      wbStruct('Navmesh Grid', [
        wbInteger('Divisor', itU32),
        wbStruct('Grid Size', [
          wbFloat('X'),
          wbFloat('Y')
        ]).SetSummaryKey([0, 1])
          .IncludeFlag(dfSummaryMembersAsList),
        wbStruct('Navmesh Bounds', [
          wbVec3('Min'),
          wbVec3('Max')
        ]).SetSummaryKey([0, 1])
          .IncludeFlag(dfSummaryMembersAsList),
        IfThen(DefineOptions.SimpleRecords,
          wbArray('Cells',
            wbArray('Cell',
              wbByteArray('Triangle', 2),
            -1).SetSummaryName('Triangles')
               .IncludeFlag(dfNotAlignable),
          wbNavmeshGridCounter).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
          wbArray('Cells',
            wbArray('Cell',
              wbInteger('Triangle', itS16).SetLinksToCallback(wbTriangleLinksTo),
            -1).SetSummaryName('Triangles')
               .IncludeFlag(dfNotAlignable),
          wbNavmeshGridCounter).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
        )
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
    ]).SetSummaryKeyOnValue([1, 4, 5])
      .IncludeFlagOnValue(dfSummaryMembersAsList);

  RegisterRecordDef(NAVM, 'Navmesh',
    wbFlags(wbFlagsList([
      11, 'Initially Disabled',
      18, 'Compressed',
      26, 'AutoGen',
      31, 'Navmesh Gen Cell'
    ]), [18]), [
    wbEDID,
    wbNVNM,
    wbArray(ONAM,'Base Objects',
      wbFormID('Base Object')),
    wbArray(PNAM, 'Preferred Connectors',
      wbInteger('Vertex', itU16)),
    wbArray(NNAM, 'Non Connectors',
      wbInteger('Vertex', itU16))
  ]).SetAddInfo(wbNAVMAddInfo);

  RegisterRecordDef(NAVI, 'Navmesh Info Map', [
    wbEDID,
    wbInteger(NVER, 'Version', itU32),
    wbRArrayS('Navmesh Infos',
      wbStructSK(NVMI, [0], 'Navmesh Info', [
        wbFormIDCk('Navmesh', [NAVM]).IncludeFlag(dfSummaryNoName),
        wbInteger('Flags', itU32,
          wbFlags(wbSparseFlags([
          5, 'Is Island',
          6, 'Not Edited'
          ], False, 7))
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbVec3('Approx Location'),
        wbFloat('Preferred %'),
        wbArrayS('Edge Links', wbFormIDCk('Navmesh', [NAVM]), -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
        wbArrayS('Preferred Edge Links', wbFormIDCk('Navmesh', [NAVM]), -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
        wbArrayS('Door Links',
          wbStructSK([1], 'Door Link', [
            wbInteger('CRC Hash', itU32, wbCRCValuesEnum).SetDefaultEditValue('PathingDoor'),
            wbFormIDCk('Door Ref', [REFR])
          ]).SetSummaryKey([1])
            .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
            .IncludeFlag(dfSummaryMembersNoName),
        -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
        wbStruct('Optional Island Data', [
          wbInteger('Has Island Data', itU8, wbBoolEnum).SetAfterSet(wbUpdateSameParentUnions),
          wbUnion('Island Data', wbNAVIIslandDataDecider, [
            wbStruct('Unused', [wbEmpty('Unused')]).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
            wbStruct('Island Data', [
              wbStruct('Navmesh Bounds', [
                wbVec3('Min'),
                wbVec3('Max')
              ]).SetSummaryKey([0, 1])
                .IncludeFlag(dfSummaryMembersAsList)
                .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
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
                  .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse),
              -1).IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
                 .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
              wbArray('Vertices',
                wbVec3('Vertex'),
              -1).IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
                 .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
            ]).SetSummaryKey([1])
              .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
              .IncludeFlag(dfSummaryMembersNoName)
          ]).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
        ]).SetSummaryKey([1])
          .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
          .IncludeFlag(dfSummaryMembersNoName),
        wbStruct('Pathing Cell', [
          wbInteger('CRC Hash', itU32, wbCRCValuesEnum).SetDefaultEditValue('PathingCell'),
          wbFormIDCk('Parent World', [WRLD, NULL]).IncludeFlag(dfSummaryExcludeNull),
          wbUnion('', wbNAVIParentDecider, [
            wbStruct('Coordinates', [
              wbInteger('Grid Y', itS16),
              wbInteger('Grid X', itS16)
            ]).SetSummaryKey([1, 0])
              .SetSummaryMemberPrefixSuffix(0, 'Y: ', '>')
              .SetSummaryMemberPrefixSuffix(1, '<X: ', '')
              .SetSummaryDelimiter(', ')
              .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
              .IncludeFlag(dfSummaryMembersNoName),
            wbFormIDCk('Parent Cell', [CELL])
          ]).IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
        ]).SetSummaryKey([1, 2])
          .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
          .IncludeFlag(dfSummaryMembersNoName)
      ]).SetSummaryKeyOnValue([0, 8, 7])
        .SetSummaryPrefixSuffixOnValue(0, '', '')
        .SetSummaryPrefixSuffixOnValue(8, 'in ', '')
        .SetSummaryPrefixSuffixOnValue(7, 'is island with ', '')
        .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
        .IncludeFlag(dfSummaryMembersNoName)
    ).SetAfterLoad(wbNAVINavmeshInfosAfterLoad)
     .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
    wbStruct(NVPP, 'Precomputed Pathing', [
      wbArray('Precomputed Paths',
        wbArray('Path', wbFormIDCk('Navmesh', [NAVM]), -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse).SetSummaryName('Navmeshes'),
      -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
      wbArrayS('Road Marker Index',
        wbStructSK([1], 'Road Marker', [
          wbFormIDCk('Navmesh', [NAVM]),
          wbInteger('Index', itU32)
        ]).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
      -1).SetSummaryName('Road Markers')
        .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(', ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
    wbArrayS(NVSI, 'Deleted Navmeshes', wbFormIDCk('Navmesh', [NAVM])).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
  ]);

   RegisterRecordDef(EXPL, 'Explosion', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbEnchantment,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD]),
    wbUnion(DATA, 'Data', wbEXPLDATADecider, [
      wbStruct('Data', [
        wbFloat('Force'),
        wbFloat('Damage'),
        wbFloat('Radius'),
        wbFormIDCk('Light', [LIGH, NULL]),
        wbFormIDCk('Sound 1', [SOUN, SNDR, NULL]),
        wbInteger('Flags', itU32, wbFlags([
          'Unknown 0',
          'Always Uses World Orientation',
          'Knock Down - Always',
          'Knock Down - By Formula',
          'Ignore LOS Check',
          'Push Explosion Source Ref Only',
          'Ignore Image Space Swap',
          'Chain',
          'No Controller Vibration'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbFloat('IS Radius'),
        wbFormIDCk('Impact Data Set', [IPDS, NULL]),
        wbFormIDCk('Sound 2', [SOUN, SNDR, NULL]),
        wbInteger('Sound Level', itU32, wbSoundLevelEnum),
        wbUnknown(4)
      ]).SetOptionalFrom(10)
        .SetSummaryKey([1, 2, 0, 5])
        .SetSummaryMemberPrefixSuffix(5, '{', '}')
        .IncludeFlag(dfSummaryMembersAsList),
      wbStruct('Data', [
        wbFormIDCk('Light', [LIGH, NULL]),
        wbFormIDCk('Sound 1', [SNDR,NULL]),
        wbFormIDCk('Sound 2', [SNDR,NULL]),
        wbFormIDCk('Impact Data Set', [IPDS, NULL]),
        wbFormID('Placed Object'),
        wbFormIDCk('Spawn Projectile', [PROJ, NULL]),
        wbFloat('Force'),
        wbFloat('Damage'),
        wbFloat('Radius'),
        wbFloat('IS Radius'),
        wbFromSize(52, wbFloat('Vertical Offset Mult'), False),
        wbInteger('Flags', itU32, wbFlags([
          'Unknown 0',
          'Always Uses World Orientation',
          'Knock Down - Always',
          'Knock Down - By Formula',
          'Ignore LOS Check',
          'Push Explosion Source Ref Only',
          'Ignore Image Space Swap',
          'Chain',
          'No Controller Vibration'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Sound Level', itU32, wbSoundLevelEnum, cpNormal, True)
      ]).SetOptionalFrom(10)
        .SetSummaryKey([7, 8, 6, 11])
        .SetSummaryMemberPrefixSuffix(11, '{', '}')
        .IncludeFlag(dfSummaryMembersAsList)
    ]).IncludeFlagOnValue(dfUnionStaticResolve)
      .SetRequired
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DEBR, 'Debris', [
    wbEDID,
    wbRArray('Models', wbDebrisModel(wbModelInfo(MODT)), cpNormal, True)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IMGS, 'Image Space', [
    wbEDID,
    wbStruct(ENAM, 'Data', [
      wbStruct('HDR', [
        wbFloat('Eye Adapt Speed'),
        wbFloat('Bloom Blur Radius'),
        wbFloat('Bloom Threshold'),
        wbFloat('Bloom Scale'),
        wbFloat('Receive Bloom Threshold'),
        wbFloat('Sunlight Scale'),
        wbFloat('Sky Scale')
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6])
        .IncludeFlag(dfSummaryMembersAsList),
      wbStruct('Cinematic', [
        wbFloat('Saturation'),
        wbFloat('Brightness'),
        wbFloat('Contrast')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Tint', [
        wbFloat('Amount'),
        wbFloatColors
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([1, 2])
      .SetSummaryPrefixSuffixOnValue(1, 'Cinematic (', ')')
      .SetSummaryPrefixSuffixOnValue(2, 'Tint (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(HNAM, 'HDR', [
      wbFloat('Eye Adapt Speed'),
      wbFloat('Bloom Blur Radius'),
      wbFloat('Bloom Threshold'),
      wbFloat('Bloom Scale'),
      wbFloat('Receive Bloom Threshold'),
      wbFloat('White'),
      wbFloat('Sunlight Scale'),
      wbFloat('Sky Scale'),
      wbFloat('Eye Adapt Strength')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8])
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(CNAM, 'Cinematic', [
      wbFloat('Saturation'),
      wbFloat('Brightness'),
      wbFloat('Contrast')
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(TNAM, 'Tint', [
      wbFloat('Amount'),
      wbFloatColors
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(DNAM, 'Depth of Field', [
      wbFloat('Strength'),
      wbFloat('Distance'),
      wbFloat('Range'),
      wbUnused(2),
      wbInteger('Sky / Blur Radius', itU16, wbEnum([], [
        16384, 'Radius 0',
        16672, 'Radius 1',
        16784, 'Radius 2',
        16848, 'Radius 3',
        16904, 'Radius 4',
        16936, 'Radius 5',
        16968, 'Radius 6',
        17000, 'Radius 7',
        16576, 'No Sky, Radius 0',
        16736, 'No Sky, Radius 1',
        16816, 'No Sky, Radius 2',
        16880, 'No Sky, Radius 3',
        16920, 'No Sky, Radius 4',
        16952, 'No Sky, Radius 5',
        16984, 'No Sky, Radius 6',
        17016, 'No Sky, Radius 7'
      ])).IncludeFlag(dfSummaryNoName)
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([0, 1, 2, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(IMAD, 'Image Space Adapter', [
    wbEDID.SetRequired,
    wbStruct(DNAM, 'Data', [
      wbInteger('Animatable', itU32, wbBoolEnum),
      wbFloat('Duration'),
      wbStruct('HDR', [
        wbIMADMultAddCount('Eye Adapt Speed'),
        wbIMADMultAddCount('Bloom Blur Radius'),
        wbIMADMultAddCount('Bloom Threshold'),
        wbIMADMultAddCount('Scale'),
        wbIMADMultAddCount('Target Lum Min'),
        wbIMADMultAddCount('Target Lum Max'),
        wbIMADMultAddCount('Sunlight Scale'),
        wbIMADMultAddCount('Sky Scale'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused'),
        wbIMADMultAddCount('Unused')
      ]),
      wbStruct('Cinematic', [
        wbIMADMultAddCount('Saturation'),
        wbIMADMultAddCount('Brightness'),
        wbIMADMultAddCount('Contrast'),
        wbIMADMultAddCount('Unused')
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
        {3} 'Blur Radius Bit 0',
        {4} 'Blur Radius Bit 1',
        {5} 'Blur Radius Bit 2'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2),
      wbInteger('Radial Blur Ramp Down', itU32),
      wbInteger('Radial Blur Down Start', itU32),
      wbInteger('Fade Color', itU32),
      wbInteger('Motion Blur Strength', itU32)
    ]).SetSummaryKeyOnValue([1, 0])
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
      wbTimeInterpolatorsMultAdd(_01_IAD, _41_IAD, 'Bloom Blur Radius'),
      wbTimeInterpolatorsMultAdd(_02_IAD, _42_IAD, 'Bloom Threshold'),
      wbTimeInterpolatorsMultAdd(_03_IAD, _43_IAD, 'Bloom Scale'),
      wbTimeInterpolatorsMultAdd(_04_IAD, _44_IAD, 'Target Lum Min'),
      wbTimeInterpolatorsMultAdd(_05_IAD, _45_IAD, 'Target Lum Max'),
      wbTimeInterpolatorsMultAdd(_06_IAD, _46_IAD, 'Sunlight Scale'),
      wbTimeInterpolatorsMultAdd(_07_IAD, _47_IAD, 'Sky Scale'),
      wbTimeInterpolatorsMultAdd(_08_IAD, _48_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_09_IAD, _49_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_0A_IAD, _4A_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_0B_IAD, _4B_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_0C_IAD, _4C_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_0D_IAD, _4D_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_0E_IAD, _4E_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_0F_IAD, _4F_IAD, 'Unused'),
      wbTimeInterpolatorsMultAdd(_10_IAD, _50_IAD, 'Unused')
    ]).SetRequired,
    wbRStruct('Cinematic', [
      wbTimeInterpolatorsMultAdd(_11_IAD, _51_IAD, 'Saturation'),
      wbTimeInterpolatorsMultAdd(_12_IAD, _52_IAD, 'Brightness'),
      wbTimeInterpolatorsMultAdd(_13_IAD, _53_IAD, 'Contrast'),
      wbTimeInterpolatorsMultAdd(_14_IAD, _54_IAD, 'Unused')
    ]).SetRequired
  ]);

  RegisterRecordDef(FLST, 'FormID List', [
    wbString(EDID, 'Editor ID', 0, cpBenign)
      .SetAfterSet(wbFLSTEDIDAfterSet)
      .SetRequired
      .IncludeFlag(dfKeepInPartialForm),
    wbRArrayS('FormIDs',
      wbFormID(LNAM, 'FormID')
    ).SetIsSorted(wbFLSTLNAMIsSorted).SetSummaryName('Forms')
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(PERK, 'Perk',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbVMADFragmentedPERK,
    wbFULL,
    wbDESCReq,
    wbICON,
    wbConditions,
    wbStruct(DATA, 'Data', [
      wbInteger('Trait', itU8, wbBoolEnum),
      wbInteger('Level', itU8),
      wbInteger('Num Ranks', itU8)
        .SetAfterLoad(wbPERKNumRanksAfterLoad)
        .SetAfterSet(wbPERKNumRanksAfterSet)
        .SetDefaultNativeValue(1),
      wbInteger('Playable', itU8, wbBoolEnum),
      wbInteger('Hidden', itU8, wbBoolEnum)
    ]).SetSummaryKeyOnValue([1, 2, 0, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCK(NNAM, 'Next Perk', [PERK, NULL]),
    wbRArrayS('Effects',
      wbRStructExSK([0,1,3], [2], 'Effect', [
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
            wbInteger('Quest Stage', itU16, wbPerkDATAQuestStageToStr, wbQuestStageToInt),
            wbUnused(2)
          ]).SetSummaryKey([0, 1])
            .IncludeFlag(dfSummaryMembersAsList),
          wbFormIDCk('Ability', [SPEL]),
          wbStructExSK([0], [1], 'Entry Point', [
            wbInteger('Entry Point', itU8, wbEntryPointsEnum).IncludeFlag(dfSummaryNoName),
            wbInteger('Function', itU8,
              wbEnum([
              {0}  'Unknown 0',
              {1}  'Set Value', // EPFT=1
              {2}  'Add Value', // EPFT=1
              {3}  'Multiply Value', // EPFT=1
              {4}  'Add Range To Value', // EPFT=2
              {5}  'Add Actor Value Mult', // EPFT=2
              {6}  'Absolute Value', // no params
              {7}  'Negative Absolute Value', // no params
              {8}  'Add Leveled List', // EPFT=3
              {9}  'Add Activate Choice', // EPFT=4
              {10} 'Select Spell', // EPFT=5
              {11} 'Select Text', // EPFT=6
              {12} 'Set to Actor Value Mult', // EPFT=2
              {13} 'Multiply Actor Value Mult', // EPFT=2
              {14} 'Multiply 1 + Actor Value Mult', // EPFT=2
              {15} 'Set Text' // EPFT=7
              ])).IncludeFlag(dfSummaryNoName),
            wbInteger('Perk Condition Tab Count', itU8, nil, cpIgnore)
          ]).SetSummaryKey([0, 1, 2])
            .SetSummaryMemberMaxDepth(2, 1)
            .IncludeFlag(dfSummaryMembersAsList)
            .IncludeFlag(dfSummaryNoSortKey)
        ]).SetRequired,
        wbRArrayS('Perk Conditions',
          wbRStructExSK([0], [1], 'Perk Condition', [
            wbInteger(PRKC, 'Run On (Tab Index)', itS8).SetToStr(wbPerkConditionTabToStr(wbPerkConditionTabs)),
            wbConditions.SetRequired
          ]).SetSummaryKey([0, 1])
            .SetSummaryMemberPrefixSuffix(0, '[', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)),
        wbRStructExSK([0,2], [3], 'Function Parameters', [
          wbInteger(EPFT, 'Type', itU8,
            wbEnum([
            {0} 'None',
            {1} 'Float',              // 1: EPFD=float
            {2} 'Float/AV,Float',     // 2: EPFD=float,float
            {3} 'LVLI',               // 3: EPFD=LVLI
            {4} 'SPEL,lstring,flags', // 4: EPFD=SPEL, EPF2=lstring, EPF3=int32 flags
            {5} 'SPEL',               // 5: EPFD=SPEL
            {6} 'string',             // 6: EPFD=string
            {7} 'lstring'             // 7: EPFD=lstring
          ])),
          wbLString(EPF2, 'Button Label', 0, cpTranslate),
          wbStructSK(EPF3, [1], 'Script Flags', [
            wbInteger('Script Flags', itU16,
              wbFlags([
              {0} 'Run Immediately',
              {1} 'Replace Default'
              ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger('Fragment Index', itU16)
          ]).SetSummaryKeyOnValue([0, 1])
            .SetSummaryPrefixSuffixOnValue(0, '{', '}')
            .IncludeFlagOnValue(dfSummaryMembersAsList)
            .IncludeFlagOnValue(dfSummaryNoSortKey)
            .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse).IncludeFlag(dfSummaryNoName),
          wbUnion(EPFD, 'Data', wbEPFDDecider, [
          {0} wbByteArray('Unknown'),
          {1} wbFloat('Float'),
          {2} wbStruct('Float, Float', [
                wbFloat('Float 1'),
                wbFloat('Float 2')
              ]).SetSummaryKey([0, 1])
                .SetSummaryDelimiter(', ')
                .IncludeFlag(dfSummaryMembersNoName),
          {3} wbFormIDCk('Leveled Item', [LVLI]),
          {4} wbFormIDCk('Spell', [SPEL]),
          {5} wbFormIDCk('Spell', [SPEL]),
          {6} wbString('Text', 0, cpTranslate),
          {7} wbLString('Text', 0, cpTranslate),
          {8} wbStruct('Actor Value, Float', [
                wbInteger('Actor Value', itU32, EPFDActorValueToStr, EPFDActorValueToInt),
                wbFloat('Float')
              ]).SetSummaryKey([0, 1])
                .SetSummaryDelimiter(' ')
                .IncludeFlag(dfSummaryMembersNoName)
          ]).IncludeFlag(dfSummaryNoName)
        ]).SetSummaryKey([0, 1, 3, 2])
          .SetSummaryMemberPrefixSuffix(1, '"', '"')
          .SetSummaryMemberMaxDepth(0, 1)
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfSummaryNoSortKey)
          .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse),
        wbEmpty(PRKF, 'End Marker', cpIgnore).SetRequired
      ]).SetSummaryKey([0, 1, 3, 2])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(2, 'if ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName))
  ]);

  RegisterRecordDef(BPTD, 'Body Part Data', [
    wbEDID,
    wbGenericModel,
    wbRArrayS('Body Parts',
      wbRStructSK([2], 'Body Part', [
        wbLString(BPTN, 'Part Name', 0, cpTranslate),
        wbString(PNAM, 'Pose Matching'),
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
          wbInteger('Part Type', itU8,
            wbEnum([
              {0} 'Torso',
              {1} 'Head',
              {2} 'Eye',
              {3} 'LookAt',
              {4} 'Fly Grab',
              {5} 'Saddle'
            ])).IncludeFlag(dfSummaryNoName),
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
          wbByteArray('Unknown', 2),
          wbFloat('Limb Replacement Scale')
        ]).SetSummaryKeyOnValue([2, 0, 3, 5, 1])
          .SetSummaryPrefixSuffixOnValue(1, '{', '}')
          .IncludeFlagOnValue(dfSummaryMembersAsList)
          .SetRequired,
        wbString(NAM1, 'Limb Replacement Model').SetRequired,
        wbString(NAM4, 'Gore Effects - Target Bone').SetRequired,
        wbModelInfo(NAM5)
      ]).SetSummaryKey([2])
        .IncludeFlag(dfAllowAnyMember)
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfStructFirstNotRequired)
    ).SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ADDN, 'Addon Node', [
    wbEDID,
    wbObjectBounds,
    wbGenericModel,
    wbInteger(DATA, 'Index', itU32).SetRequired,
    wbFormIDCk(SNAM, 'Sound', [SNDR,NULL]),
    wbStruct(DNAM, 'Data', [
      wbInteger('Master Particle System Cap', itU16),
      wbInteger('Flags', itU16, wbEnum([], [
        {>>> Value Must be 1 or 3 <<<}
        1, 'Master Particle System',    // {0x0001}'Unknown 0', : The Check-Box is Unchecked in the CK
        3, 'Always Loaded' // {0x0002}'Always Loaded' : The Check-Box is Unchecked in the CK
      ]))
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]).SetBuildIndexKeys(procedure(const aMainRecord: IwbMainRecord; var aIndexKeys: TwbIndexKeys)
    begin
      if not Assigned(aMainRecord) then
        Exit;

      var lDATA := aMainRecord.ElementNativeValues[DATA];
      if not VarIsOrdinal(lDATA) then
        Exit;

      aIndexKeys.Keys[wbIdxAddonNode] := lDATA;
    end)
    .SetSummaryKey([2]);

  RegisterRecordDef(AVIF, 'Actor Value Information', [
    wbEDID,
    wbFULL,
    wbDESCReq,
    wbString(ICON, 'Image FileName'),
    wbString(ANAM, 'Abbreviation'),
    wbSubRecord(CNAM, 'Skill Category', wbInteger('', itU32, wbEnum([
      'None',
      'Combat',
      'Magic',
      'Stealth'
    ])).AddOverlay(wbReadAs(
      function(aInt: Int64): Int64
      begin
        if aInt > 3 then
          Result := 0
        else
          Result := aInt;
      end))).SetAfterLoad(wbAVIFSkillAfterLoad),
    wbStruct(AVSK, 'Skill', [
      wbFloat('Skill Use Mult'),
      wbFloat('Skill Offset Mult'),
      wbFloat('Skill Improve Mult'),
      wbFloat('Skill Improve Offset')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbRArray('Perk Tree',
      wbRStruct('Node', [
        wbFormIDCk(PNAM, 'Perk', [PERK, NULL], False, cpNormal, True),
        wbInteger(FNAM, 'Parent Required', itU32, wbBoolEnum, cpNormal, True)
          .SetDefaultNativeValue(1)
          .SetDontShow(function(const aElement: IwbElement): Boolean
            begin
              if not Assigned(aElement) then
                Exit(True);

              var lContainer := aElement.Container;
              // only worry about the root array node where the INAM index is 0 and the PNAM is NULL
              Result := lContainer.Container.Elements[0].Equals(lContainer) and (lContainer.ElementNativeValues['PNAM'] = 0) and (lContainer.ElementNativeValues['INAM'] = 0);
            end),
        wbInteger(XNAM, 'Perk-Grid X', itU32, nil, cpNormal, True),
        wbInteger(YNAM, 'Perk-Grid Y', itU32, nil, cpNormal, True),
        wbFloat(HNAM, 'Horizontal Position', cpNormal, True),
        wbFloat(VNAM, 'Vertical Position', cpNormal, True),
        wbFormIDCk(SNAM, 'Associated Skill', [AVIF, NULL], False, cpNormal, True),
        wbRArray('Connections', wbInteger(CNAM, 'Line to Index', itU32)),
        wbInteger(INAM, 'Index', itU32, nil, cpNormal, True)
      ]).SetSummaryKey([8, 0, 7])
        .SetSummaryMemberPrefixSuffix(8, '[', ']')
        .SetSummaryMemberPrefixSuffix(7, '-> ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).IncludeFlag(dfNoMove).SetSummaryName('Nodes')
  ]);

  RegisterRecordDef(CAMS, 'Camera Shot', [
    wbEDID,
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
        'Target',
        'Lead Actor'
      ])),
      {08} wbInteger('Target', itU32, wbEnum([
        'Attacker',
        'Projectile',
        'Target',
        'Lead Actor'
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
      {36} wbFloat('Target % Between Actors'),
      {40} wbFloat('Near Target Distance')
    ]).SetOptionalFrom(8)
      .SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(0, '', ',')
      .SetSummaryPrefixSuffixOnValue(1, '', ' ->')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD])
  ]).SetSummaryKey([1, 2])
    .SetSummaryMemberPrefixSuffix(2, '[', ']')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(CPTH, 'Camera Path', [
    wbEDID,
    wbConditions,
    wbStruct(ANAM, 'Camera Paths', [
      wbFormIDCk('Parent', [CPTH, NULL], False, cpBenign),
      wbFormIDCk('Previous', [CPTH, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(DATA, 'Camera Zoom', itU8, wbEnum([], [
      0, 'Default, Must Have Camera Shots',
      1, 'Disable, Must Have Camera Shots',
      2, 'Shot List, Must Have Camera Shots',
      128, 'Default',
      129, 'Disable',
      130, 'Shot List'
    ]), cpNormal, True),
    wbRArray('Camera Shots', wbFormIDCk(SNAM, 'Camera Shot', [CAMS]))
  ]).SetSummaryKey([1, 4]).IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(VTYP, 'Voice Type', [
    wbEDID,
    wbInteger(DNAM, 'Flags', itU8, wbFlags([
      'Allow Default Dialog',
      'Female'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MATT, 'Material Type', [
    wbEDID,
    wbFormIDCk(PNAM, 'Material Parent', [MATT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
    wbString(MNAM, 'Material Name'),
    wbFloatColors(CNAM, 'Havok Display Color'),
    wbFloat(BNAM, 'Buoyancy'),
    wbInteger(FNAM, 'Flags', itU32, wbFlags([
      'Stair Material',
      'Arrows Stick'
    ], False)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(HNAM, 'Havok Impact Data Set', [IPDS, NULL])
  ]).SetSummaryKey([2, 1])
    .SetSummaryMemberPrefixSuffix(1, '(parent ', ')')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IPCT, 'Impact', [
    wbEDID,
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
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'No Decal Data'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Impact Result', itU8, wbEnum([
         {0} 'Default',
         {1} 'Destroy',
         {2} 'Bounce',
         {3} 'Impale',
         {4} 'Stick'
      ])),
      wbByteArray('Unknown', 2)
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 6, 5])
      .SetSummaryPrefixSuffixOnValue(5, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbDODT,
    wbFormIDCk(DNAM, 'Texture Set', [TXST]).IncludeFlag(dfSummaryExcludeNULL),
    wbFormIDCk(ENAM, 'Secondary Texture Set', [TXST]),
    wbUnion(SNAM, 'Sound 1', wbFormVersionDecider(27), [
      wbFormIDCk('Sound 1', [SOUN,NULL]),
      wbFormIDCk('Sound 1', [SNDR,NULL])
    ]).IncludeFlagOnValue(dfUnionStaticResolve),
    wbUnion(NAM1, 'Sound 2', wbFormVersionDecider(27), [
      wbFormIDCk('Sound 2', [SOUN,NULL]),
      wbFormIDCk('Sound 2', [SNDR,NULL])
    ]).IncludeFlagOnValue(dfUnionStaticResolve),
    wbFormIDCk(NAM2, 'Hazard', [HAZD, NULL]).IncludeFlag(dfSummaryExcludeNULL)
  ]).SetSummaryKey([1, 4, 8])
    .SetSummaryDelimiter(', ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IPDS, 'Impact Data Set', [
    wbEDID,
    wbRArrayS('Data', wbStructSK(PNAM, [0], '', [
      wbFormIDCk('Material', [MATT]),
      wbFormIDCk('Impact', [IPCT])
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(0, '', ':')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('Impacts')
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ECZN, 'Encounter Zone', [
    wbEDID,
    wbUnion(DATA, '', wbFormVersionDecider(34), [
      wbStruct('', [
        wbFormIDCkNoReach('Owner', [NPC_, FACT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbFormIDCk('Location', [LCTN, NULL])
      ], cpNormal, True).SetSummaryKey([1, 0])
        .IncludeFlag(dfSummaryMembersAsList),
      wbStruct('', [
        wbFormIDCkNoReach('Owner', [NPC_, FACT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbFormIDCk('Location', [LCTN, NULL]),
        wbInteger('Rank', itS8).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Owner'])),
        wbInteger('Min Level', itS8),
        wbInteger('Flags', itU8, wbFlags([
          'Never Resets',
          'Match PC Below Minimum Level',
          'Disable Combat Boundary'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Max Level', itS8)
      ], cpNormal, True).SetSummaryKey([3, 5, 1, 0, 2, 4])
        .SetSummaryMemberPrefixSuffix(4, '{', '}')
        .IncludeFlag(dfSummaryMembersAsList)
    ]).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LCTN, 'Location', [
    wbEDID,
    wbArrayS(ACPR, 'Added Persist Location References',
      wbStructSK([0], 'Reference', [
        wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbFormIDCk('World/Cell', [WRLD, CELL], False, cpBenign).SetAfterSet(wbLCTNCellAfterSet),
        wbInteger('Grid Y', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow),
        wbInteger('Grid X', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow)
      ], cpBenign).SetSummaryKey([0, 1, 3, 2])
        .SetSummaryMemberPrefixSuffix(1, 'in ', '')
        .SetSummaryMemberPrefixSuffix(3, '(', ',')
        .SetSummaryMemberPrefixSuffix(2, '', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbArrayS(LCPR, 'Master Persist Location References',
      wbStructSK([0], 'Reference', [
        wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbFormIDCk('World/Cell', [WRLD, CELL], False, cpBenign).SetAfterSet(wbLCTNCellAfterSet),
        wbInteger('Grid Y', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow),
        wbInteger('Grid X', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow)
      ], cpBenign).SetSummaryKey([0, 1, 3, 2])
        .SetSummaryMemberPrefixSuffix(1, 'in ', '')
        .SetSummaryMemberPrefixSuffix(3, '(', ',')
        .SetSummaryMemberPrefixSuffix(2, '', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbArrayS(RCPR, 'Removed Persist Location References',
      wbFormIDCk('Reference', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
    0, cpBenign),
    wbArrayS(ACUN, 'Added Unique NPCs',
      wbStructSK([1], 'Actor', [
        wbFormIDCk('NPC', [NPC_], False, cpBenign).SetToStr(wbLCTNUniqueNPCToStr),
        wbFormIDCk('Actor Ref', [ACHR], False, cpBenign),
        wbFormIDCk('Location', [LCTN, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
      ], cpBenign).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(2, 'in ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbArrayS(LCUN, 'Master Unique NPCs',
      wbStructSK([1], 'Actor', [
        wbFormIDCk('NPC', [NPC_], False, cpBenign).SetToStr(wbLCTNUniqueNPCToStr),
        wbFormIDCk('Actor Ref', [ACHR], False, cpBenign),
        wbFormIDCk('Location', [LCTN, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
      ], cpBenign).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(2, 'in ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbArrayS(RCUN, 'Removed Unique NPCs',
      wbFormIDCk('Actor', [NPC_], False, cpBenign),
    0, cpBenign),
    wbArrayS(ACSR, 'Added Special References',
      wbStructSK([1], 'Reference', [
        wbFormIDCk('Loc Ref Type', [LCRT], False, cpBenign),
        wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbFormIDCk('World/Cell', [WRLD, CELL], False, cpBenign).SetAfterSet(wbLCTNCellAfterSet),
        wbInteger('Grid Y', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow),
        wbInteger('Grid X', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow)
      ], cpBenign).SetSummaryKey([0, 1, 2, 4, 3])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(2, 'in ', '')
        .SetSummaryMemberPrefixSuffix(4, '(', ',')
        .SetSummaryMemberPrefixSuffix(3, '', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbArrayS(LCSR, 'Master Special References',
      wbStructSK([1], 'Reference', [
        wbFormIDCk('Loc Ref Type', [LCRT], False, cpBenign),
        wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbFormIDCk('World/Cell', [WRLD, CELL], False, cpBenign).SetAfterSet(wbLCTNCellAfterSet),
        wbInteger('Grid Y', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow),
        wbInteger('Grid X', itS16, nil, cpBenign)
          .SetAfterLoad(wbLCTNCellAfterLoad)
          .SetDontShow(wbLCTNCellDontShow)
      ], cpBenign).SetSummaryKey([0, 1, 2, 4, 3])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(2, 'in ', '')
        .SetSummaryMemberPrefixSuffix(4, '(', ',')
        .SetSummaryMemberPrefixSuffix(3, '', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbArrayS(RCSR, 'Removed Special References',
      wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
    0, cpBenign),
    wbRArrayS('Added Worldspace Cells',
      wbStructSK(ACEC,[0],'Worldspace', [
        wbFormIDCk('World', [WRLD], False, cpBenign),
        wbArrayS('Cells',
          wbStructSK([0,1],'Coords', [
            wbInteger('Grid Y', itS16, nil, cpBenign),
            wbInteger('Grid X', itS16, nil, cpBenign)
          ], cpBenign),
        0, cpBenign)
      ], cpBenign),
    cpBenign),
    wbRArrayS('Master Worldspace Cells',
      wbStructSK(LCEC, [0], 'Worldspace', [
        wbFormIDCk('World', [WRLD], False, cpBenign),
        wbArrayS('Cells',
          wbStructSK([0,1], 'Coords', [
            wbInteger('Grid Y', itS16, nil, cpBenign),
            wbInteger('Grid X', itS16, nil, cpBenign)
          ], cpBenign),
        0, cpBenign)
      ], cpBenign),
    cpBenign),
    wbRArrayS('Removed Worldspace Cells',
      wbStructSK(RCEC,[0], 'Worldspace', [
        wbFormIDCk('World', [WRLD], False, cpBenign),
        wbArrayS('Cells',
          wbStructSK([0,1],'Coords', [
            wbInteger('Grid Y', itS16, nil, cpBenign),
            wbInteger('Grid X', itS16, nil, cpBenign)
          ], cpBenign),
        0, cpBenign)
      ], cpBenign),
    cpBenign),
    wbArrayS(ACID,'Added Initially Disabled References',
      wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
    0, cpBenign),
    wbArrayS(LCID,'Master Initially Disabled References',
      wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
    0, cpBenign),
    wbArrayS(ACEP,'Added Enable Parent References',
      wbStructSK([0],'Reference', [
        wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbFormIDCk('Enable Parent', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbInteger('Flags', itU8,
          wbFlags([
          {0} 'Set Enable State to Opposite of Parent',
          {1} 'Pop In'
          ]),
        cpBenign).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbUnused(3)
      ], cpBenign).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(1, 'parent ', '')
        .SetSummaryMemberPrefixSuffix(2, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbArrayS(LCEP,'Master Enable Point References',
      wbStructSK([0],'Reference', [
        wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbFormIDCk('Enable Parent', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA], False, cpBenign),
        wbInteger('Flags', itU8,
          wbFlags([
          {0} 'Set Enable State to Opposite of Parent',
          {1} 'Pop In'
          ]),
        cpBenign).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbUnused(3)
      ], cpBenign).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(1, 'parent ', '')
        .SetSummaryMemberPrefixSuffix(2, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign),
    wbFULL,
    wbKeywords,
    wbFormIDCk(PNAM, 'Parent Location', [LCTN, NULL]),
    wbFormIDCk(NAM1, 'Music', [MUSC, NULL]),
    wbFormIDCk(FNAM, 'Unreported Crime Faction', [FACT]),
    wbFormIDCk(MNAM, 'World Location Marker Ref', [REFR, ACHR]),
    wbFloat(RNAM, 'World Location Radius'),
    wbFormIDCk(NAM0, 'Horse Marker Ref', [REFR]),
    wbByteRGBA(CNAM)
  ]);

  // load map markes list from external file if present
  s := ExtractFilePath(ParamStr(0)) + AppName +'MapMarkers.txt';
  if FileExists(s) then try
    wbMapMarkerEnum := wbEnum(TFile.ReadAllLines(s));
  except end;

  if not Assigned(wbMapMarkerEnum) then
    wbMapMarkerEnum := wbEnum([
      { 0} 'None',
      { 1} 'City',
      { 2} 'Town',
      { 3} 'Settlement',
      { 4} 'Cave',
      { 5} 'Camp',
      { 6} 'Fort',
      { 7} 'Nordic Ruins',
      { 8} 'Dwemer Ruin',
      { 9} 'Shipwreck',
      {10} 'Grove',
      {11} 'Landmark',
      {12} 'Dragon Lair',
      {13} 'Farm',
      {14} 'Wood Mill',
      {15} 'Mine',
      {16} 'Imperial Camp',
      {17} 'Stormcloak Camp',
      {18} 'Doomstone',
      {19} 'Wheat Mill',
      {20} 'Smelter',
      {21} 'Stable',
      {22} 'Imperial Tower',
      {23} 'Clearing',
      {24} 'Pass',
      {25} 'Altar',
      {26} 'Rock',
      {27} 'Lighthouse',
      {28} 'Orc Stronghold',
      {29} 'Giant Camp',
      {30} 'Shack',
      {31} 'Nordic Tower',
      {32} 'Nordic Dwelling',
      {33} 'Docks',
      {34} 'Shrine',
      {35} 'Riften Castle',
      {36} 'Riften Capitol',
      {37} 'Windhelm Castle',
      {38} 'Windhelm Capitol',
      {39} 'Whiterun Castle',
      {40} 'Whiterun Capitol',
      {41} 'Solitude Castle',
      {42} 'Solitude Capitol',
      {43} 'Markarth Castle',
      {44} 'Markarth Capitol',
      {45} 'Winterhold Castle',
      {46} 'Winterhold Capitol',
      {47} 'Morthal Castle',
      {48} 'Morthal Capitol',
      {49} 'Falkreath Castle',
      {50} 'Falkreath Capitol',
      {51} 'Dawnstar Castle',
      {52} 'Dawnstar Capitol',
      {53} 'DLC02 - Temple of Miraak',
      {54} 'DLC02 - Raven Rock',
      {55} 'DLC02 - Beast Stone',
      {56} 'DLC02 - Tel Mithryn',
      {57} 'DLC02 - To Skyrim',
      {58} 'DLC02 - To Solstheim',
      {59} 'DLC02 - Castle Karstaag'
    ]);

  // load quest types list from external file if present
  s := ExtractFilePath(ParamStr(0)) + AppName +'QuestTypes.txt';
  if FileExists(s) then try
    wbQuestTypeEnum := wbEnum(TFile.ReadAllLines(s));
  except end;

  if not Assigned(wbQuestTypeEnum) then
    wbQuestTypeEnum := wbEnum([
      {0} 'None',
      {1} 'Main Quest',
      {2} 'Mages'' Guild',
      {3} 'Thieves'' Guild',
      {4} 'Dark Brotherhood',
      {5} 'Companion Quests',
      {6} 'Miscellaneous',
      {7} 'Daedric',
      {8} 'Side Quest',
      {9} 'Civil War',
     {10} 'DLC01 - Vampire',
     {11} 'DLC02 - Dragonborn'
    ]);

  RegisterRecordDef(MESG, 'Message', [
    wbEDID,
    wbDESCReq,
    wbFULL,
    wbFormIDCk(INAM, 'Icon (unused)', [NULL], False, cpIgnore).SetRequired(), // leftover
    wbFormIDCk(QNAM, 'Owner Quest', [QUST]),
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
        wbLString(ITXT, 'Button Text', 0, cpTranslate),
        wbConditions
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
  ]).SetSummaryKey([1])
    .SetAfterLoad(wbMESGAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  var wbDOBJObjectsTES5 := wbMakeVarRecs([
                  0, 'None',
    Sig2Int('AAAC'), 'Action - Activate',
    Sig2Int('AAB1'), 'Action - Bleedout Start',
    Sig2Int('AAB2'), 'Action - Bleedout Stop',
    Sig2Int('AABA'), 'Action - Block Anticipate',
    Sig2Int('AABH'), 'Action - Block Hit',
    Sig2Int('AABI'), 'Action - Bumped Into',
    Sig2Int('AADE'), 'Action - Death',
    Sig2Int('AADW'), 'Action - Death Wait',
    Sig2Int('AADR'), 'Action - Draw',
    Sig2Int('ADPA'), 'Action - Dual Power Attack',
    Sig2Int('AADA'), 'Action - Dual Attack',
    Sig2Int('AADL'), 'Action - Dual Release',
    Sig2Int('AAFA'), 'Action - Fall',
    Sig2Int('AAF1'), 'Action - Fly Start',
    Sig2Int('AAF2'), 'Action - Fly Stop',
    Sig2Int('AAFQ'), 'Action - Force Equip',
    Sig2Int('AAGU'), 'Action - Get Up',
    Sig2Int('AAH1'), 'Action - Hover Start',
    Sig2Int('AAH2'), 'Action - Hover Stop',
    Sig2Int('AAID'), 'Action - Idle',
    Sig2Int('AAIS'), 'Action - Idle Stop',
    Sig2Int('ASID'), 'Action - Idle Stop Instant',
    Sig2Int('AIDW'), 'Action - Idle Warn',
    Sig2Int('AAJP'), 'Action - Jump',
    Sig2Int('AKDN'), 'Action - Knockdown',
    Sig2Int('AALN'), 'Action - Land',
    Sig2Int('AALM'), 'Action - Large Movement Delta',
    Sig2Int('AAR2'), 'Action - Large Recoil',
    Sig2Int('ALPA'), 'Action - Left Power Attack',
    Sig2Int('AALA'), 'Action - Left Attack',
    Sig2Int('AALI'), 'Action - Left Interrupt',
    Sig2Int('AALD'), 'Action - Left Ready',
    Sig2Int('AALR'), 'Action - Left Release',
    Sig2Int('ALTI'), 'Action - Listen Idle',
    Sig2Int('AALK'), 'Action - Look',
    Sig2Int('AMBK'), 'Action - Move Backward',
    Sig2Int('AMFD'), 'Action - Move Forward',
    Sig2Int('AMLT'), 'Action - Move Left',
    Sig2Int('AMRT'), 'Action - Move Right',
    Sig2Int('AMST'), 'Action - Move Start',
    Sig2Int('AMSP'), 'Action - Move Stop',
    Sig2Int('AAPE'), 'Action - Path End',
    Sig2Int('AAPS'), 'Action - Path Start',
    Sig2Int('ARGI'), 'Action - Ragdoll Instant',
    Sig2Int('AARC'), 'Action - Recoil',
    Sig2Int('AREL'), 'Action - Reload',
    Sig2Int('ARAG'), 'Action - Reset Animation Graph',
    Sig2Int('AAPA'), 'Action - Right Power Attack',
    Sig2Int('AARA'), 'Action - Right Attack',
    Sig2Int('AARI'), 'Action - Right Interrupt',
    Sig2Int('AARD'), 'Action - Right Ready',
    Sig2Int('AARR'), 'Action - Right Release',
    Sig2Int('AASH'), 'Action - Sheath',
    Sig2Int('AASC'), 'Action - Shield Change',
    Sig2Int('AASN'), 'Action - Sneak',
    Sig2Int('AAST'), 'Action - Sprint Start',
    Sig2Int('AASP'), 'Action - Sprint Stop',
    Sig2Int('AAS1'), 'Action - Stagger Start',
    Sig2Int('AASS'), 'Action - Summoned Start',
    Sig2Int('AASW'), 'Action - Swim State Change',
    Sig2Int('ATKI'), 'Action - Talking Idle',
    Sig2Int('ATLE'), 'Action - Turn Left',
    Sig2Int('ATRI'), 'Action - Turn Right',
    Sig2Int('ATSP'), 'Action - Turn Stop',
    Sig2Int('AAVC'), 'Action - Voice',
    Sig2Int('AAVI'), 'Action - Voice Interrupt',
    Sig2Int('AAVD'), 'Action - Voice Ready',
    Sig2Int('AAVR'), 'Action - Voice Release',
    Sig2Int('AAWH'), 'Action - Ward Hit',
    Sig2Int('AWWS'), 'Action - Waterwalk Start',
    Sig2Int('APSH'), 'Allow Player Shout',
    Sig2Int('ARTL'), 'Armor Material List',
    Sig2Int('ABSE'), 'Art Object - Absorb Effect',
    Sig2Int('ALDM'), 'Ash LOD Material',
    Sig2Int('ALHD'), 'Ash LOD Material (HD)',
    Sig2Int('BENA'), 'Base Armor Enchantment',
    Sig2Int('BAPS'), 'Base Poison',
    Sig2Int('BAPO'), 'Base Potion',
    Sig2Int('BENW'), 'Base Weapon Enchantment',
    Sig2Int('AWWW'), 'Bunny Faction',
    Sig2Int('CSTY'), 'Combat Style',
    Sig2Int('CACA'), 'Commanded Actor Ability',
    Sig2Int('CMPX'), 'Complex Scene Object',
    Sig2Int('DBHF'), 'Dark Brotherhood Faction',
    Sig2Int('DMFL'), 'Default MovementType - Fly',
    Sig2Int('DMRN'), 'Default MovementType - Run',
    Sig2Int('DMSN'), 'Default MovementType - Sneak',
    Sig2Int('DMSP'), 'Default MovementType - Sprint',
    Sig2Int('DMSW'), 'Default MovementType - Swim',
    Sig2Int('DMWL'), 'Default MovementType - Walk',
    Sig2Int('PLST'), 'Default Pack List',
    Sig2Int('DOP2'), 'Dialogue Output Model (2D)',
    Sig2Int('DOP3'), 'Dialogue Output Model (3D)',
    Sig2Int('DDSC'), 'Dialogue Voice Category',
    Sig2Int('DGFL'), 'Dialogue Follower Quest',
    Sig2Int('DCZM'), 'Dragon Crash Zone Marker',
    Sig2Int('DLZM'), 'Dragon Land Zone Marker',
    Sig2Int('DMXL'), 'Dragon Mount No Land List',
    Sig2Int('DEIS'), 'Drug Wears Off Image Space',
    Sig2Int('EPDF'), 'Eat Package Default Food',
    Sig2Int('EHEQ'), 'Equip - Either Hand',
    Sig2Int('LHEQ'), 'Equip - Left Hand',
    Sig2Int('POEQ'), 'Equip - Potion',
    Sig2Int('RHEQ'), 'Equip - Right Hand',
    Sig2Int('VOEQ'), 'Equip - Voice',
    Sig2Int('EACA'), 'Every Actor Ability',
    Sig2Int('FPCL'), 'Favor - Cost Large',
    Sig2Int('FPCM'), 'Favor - Cost Medium',
    Sig2Int('FPCS'), 'Favor - Cost Small',
    Sig2Int('FGPD'), 'Favor - Gifts Per Day',
    Sig2Int('FTML'), 'Favor - Travel Marker Location',
    Sig2Int('FTRF'), 'Female Face Texture Set: Eyes',
    Sig2Int('FTHF'), 'Female Face Texture Set: Head',
    Sig2Int('FTMF'), 'Female Face Texture Set: Mouth',
    Sig2Int('FTGF'), 'Fighters'' Guild Faction',
    Sig2Int('FMYS'), 'Flying Mount - Allowed Spells',
    Sig2Int('FMNS'), 'Flying Mount - Disallowed Spells',
    Sig2Int('FMFF'), 'Flying Mount - Fly Fast Worldspaces',
    Sig2Int('DFTS'), 'Footstep Set',
    Sig2Int('HCLL'), 'FormList - Hair Color List',
    Sig2Int('FTNP'), 'Furniture Test NPC',
    Sig2Int('GOLD'), 'Gold',
    Sig2Int('GFAC'), 'Guard Faction',
    Sig2Int('HVFS'), 'Harvest Failed Sound',
    Sig2Int('HVSS'), 'Harvest Sound',
    Sig2Int('HFSD'), 'Heartbeat Sound Fast',
    Sig2Int('HSSD'), 'Heartbeat Sound Slow',
    Sig2Int('HBAT'), 'Help - Attack Target',
    Sig2Int('HBBR'), 'Help - Barter',
    Sig2Int('HBAL'), 'Help - Basic Alchemy',
    Sig2Int('HBCO'), 'Help - Basic Cooking',
    Sig2Int('HBEC'), 'Help - Basic Enchanting',
    Sig2Int('HBFG'), 'Help - Basic Forging',
    Sig2Int('HBLX'), 'Help - Basic Lockpicking (Console)',
    Sig2Int('HBLK'), 'Help - Basic Lockpicking (PC)',
    Sig2Int('HBOC'), 'Help - Basic Object Creation',
    Sig2Int('HBML'), 'Help - Basic Smelting',
    Sig2Int('HBSA'), 'Help - Basic Smithing Armor',
    Sig2Int('HBSM'), 'Help - Basic Smithing Weapon',
    Sig2Int('HBTA'), 'Help - Basic Tanning',
    Sig2Int('HBFS'), 'Help - Favorites',
    Sig2Int('HBFM'), 'Help - Flying Mount',
    Sig2Int('HBHJ'), 'Help - Jail',
    Sig2Int('HBJL'), 'Help - Journal',
    Sig2Int('HBLU'), 'Help - Leveling up',
    Sig2Int('HBLH'), 'Help - Low Health',
    Sig2Int('HBLM'), 'Help - Low Magicka',
    Sig2Int('HBLS'), 'Help - Low Stamina',
    Sig2Int('HBMM'), 'Help - Map Menu',
    Sig2Int('HBSK'), 'Help - Skills Menu',
    Sig2Int('HBTL'), 'Help - Target Lock',
    Sig2Int('HBFT'), 'Help - Teammate Favor',
    Sig2Int('HBWC'), 'Help - Weapon Charge',
    Sig2Int('HMAE'), 'Help Manual - Creation Club AE',
    Sig2Int('HMCC'), 'Help Manual - Creation Club',
    Sig2Int('HMPC'), 'Help Manual - PC',
    Sig2Int('HMXB'), 'Help Manual - XBox',
    Sig2Int('IMID'), 'ImageSpaceModifier For Inventory Menu.',
    Sig2Int('LSIS'), 'Imagespace: Load screen',
    Sig2Int('IMLH'), 'Imagespace: Low Health',
    Sig2Int('IOPM'), 'Interface Output Model',
    Sig2Int('INVP'), 'Inventory Player',
    Sig2Int('JRLF'), 'Jarl Faction',
    Sig2Int('AFNP'), 'Keyword - Activator Furniture No Player',
    Sig2Int('ANML'), 'Keyword - Animal',
    Sig2Int('AODA'), 'Keyword - Armor Material Daedric',
    Sig2Int('AODB'), 'Keyword - Armor Material Dragonbone',
    Sig2Int('AODP'), 'Keyword - Armor Material Dragonplate',
    Sig2Int('AODS'), 'Keyword - Armor Material Dragonscale',
    Sig2Int('AODW'), 'Keyword - Armor Material Dwarven',
    Sig2Int('AOEB'), 'Keyword - Armor Material Ebony',
    Sig2Int('AOEL'), 'Keyword - Armor Material Elven',
    Sig2Int('AOES'), 'Keyword - Armor Material Elven Splinted',
    Sig2Int('AOFL'), 'Keyword - Armor Material FullLeather',
    Sig2Int('AOGL'), 'Keyword - Armor Material Glass',
    Sig2Int('AHBM'), 'Keyword - Armor Material Heavy Bonemold',
    Sig2Int('AHCH'), 'Keyword - Armor Material Heavy Chitin',
    Sig2Int('AHNC'), 'Keyword - Armor Material Heavy Nordic',
    Sig2Int('AHSM'), 'Keyword - Armor Material Heavy Stalhrim',
    Sig2Int('AOHI'), 'Keyword - Armor Material Hide',
    Sig2Int('AOIM'), 'Keyword - Armor Material Imperial',
    Sig2Int('AOIH'), 'Keyword - Armor Material Imperial Heavy',
    Sig2Int('AOIR'), 'Keyword - Armor Material Imperial Reinforced',
    Sig2Int('AOFE'), 'Keyword - Armor Material Iron',
    Sig2Int('AOIB'), 'Keyword - Armor Material Iron Banded',
    Sig2Int('ALBM'), 'Keyword - Armor Material Light Bonemold',
    Sig2Int('ALCH'), 'Keyword - Armor Material Light Chitin',
    Sig2Int('ALNC'), 'Keyword - Armor Material Light Nordic',
    Sig2Int('ALSM'), 'Keyword - Armor Material Light Stalhrim',
    Sig2Int('AOOR'), 'Keyword - Armor Material Orcish',
    Sig2Int('AOSC'), 'Keyword - Armor Material Scaled',
    Sig2Int('AOST'), 'Keyword - Armor Material Steel',
    Sig2Int('AOSP'), 'Keyword - Armor Material Steel Plate',
    Sig2Int('AOSK'), 'Keyword - Armor Material Stormcloak',
    Sig2Int('AOSD'), 'Keyword - Armor Material Studded',
    Sig2Int('KWBR'), 'Keyword - BeastRace',
    Sig2Int('CWNE'), 'Keyword - Civil War Neutral',
    Sig2Int('CWOK'), 'Keyword - Civil War Owner',
    Sig2Int('KWDO'), 'Keyword - ClearableLocation',
    Sig2Int('COEX'), 'Keyword - Conditional Explosion',
    Sig2Int('COOK'), 'Keyword - Cooking Pot',
    Sig2Int('KWCU'), 'Keyword - Cuirass',
    Sig2Int('DAED'), 'Keyword - Daedra',
    Sig2Int('DIEN'), 'Keyword - Disallow Enchanting',
    Sig2Int('DRAK'), 'Keyword - Dragon',
    Sig2Int('KWDM'), 'Keyword - Dummy Object',
    Sig2Int('FORG'), 'Keyword - Forge',
    Sig2Int('FFFP'), 'Keyword - Furniture Forces 1st Person',
    Sig2Int('FFTP'), 'Keyword - Furniture Forces 3rd Person',
    Sig2Int('GCK1'), 'Keyword - Generic Craftable Keyword 01',
    Sig2Int('GCK2'), 'Keyword - Generic Craftable Keyword 02',
    Sig2Int('GCK3'), 'Keyword - Generic Craftable Keyword 03',
    Sig2Int('GCK4'), 'Keyword - Generic Craftable Keyword 04',
    Sig2Int('GCK5'), 'Keyword - Generic Craftable Keyword 05',
    Sig2Int('GCK6'), 'Keyword - Generic Craftable Keyword 06',
    Sig2Int('GCK7'), 'Keyword - Generic Craftable Keyword 07',
    Sig2Int('GCK8'), 'Keyword - Generic Craftable Keyword 08',
    Sig2Int('GCK9'), 'Keyword - Generic Craftable Keyword 09',
    Sig2Int('GCKX'), 'Keyword - Generic Craftable Keyword 10',
    Sig2Int('LKHO'), 'Keyword - Hold Location',
    Sig2Int('HRSK'), 'Keyword - Horse',
    Sig2Int('JWLR'), 'Keyword - Jewelry',
    Sig2Int('MNTK'), 'Keyword - Mount',
    Sig2Int('MNT2'), 'Keyword - Mount Dragon',
    Sig2Int('MVBL'), 'Keyword - Movable',
    Sig2Int('KWMS'), 'Keyword - Must Stop',
    Sig2Int('NPCK'), 'Keyword - NPC',
    Sig2Int('NRNT'), 'Keyword - Nirnroot',
    Sig2Int('RUSG'), 'Keyword - Reusable SoulGem',
    Sig2Int('BEEP'), 'Keyword - Robot',
    Sig2Int('SAT1'), 'Keyword - Scale Actor To 1.0',
    Sig2Int('KWOT'), 'Keyword - Skip Outfit Items',
    Sig2Int('SMLT'), 'Keyword - Smelter',
    Sig2Int('SPFK'), 'Keyword - Special Furniture',
    Sig2Int('TANN'), 'Keyword - Tanning Rack',
    Sig2Int('TKAM'), 'Keyword - Type Ammo',
    Sig2Int('TKAR'), 'Keyword - Type Armor',
    Sig2Int('TKBK'), 'Keyword - Type Book',
    Sig2Int('TKIG'), 'Keyword - Type Ingredient',
    Sig2Int('TKKY'), 'Keyword - Type Key',
    Sig2Int('TKMS'), 'Keyword - Type Misc',
    Sig2Int('TKPT'), 'Keyword - Type Potion',
    Sig2Int('TKSG'), 'Keyword - Type Soul Gem',
    Sig2Int('TKWP'), 'Keyword - Type Weapon',
    Sig2Int('UNDK'), 'Keyword - Undead',
    Sig2Int('KWUA'), 'Keyword - Update During Archery',
    Sig2Int('KWGE'), 'Keyword - Use Geometry Emitter',
    Sig2Int('VAMP'), 'Keyword - Vampire',
    Sig2Int('WMDA'), 'Keyword - Weapon Material Daedric',
    Sig2Int('WMDR'), 'Keyword - Weapon Material Draugr',
    Sig2Int('WMDH'), 'Keyword - Weapon Material Draugr Honed',
    Sig2Int('WMDW'), 'Keyword - Weapon Material Dwarven',
    Sig2Int('WMEB'), 'Keyword - Weapon Material Ebony',
    Sig2Int('WMEL'), 'Keyword - Weapon Material Elven',
    Sig2Int('WMFA'), 'Keyword - Weapon Material Falmer',
    Sig2Int('WMFH'), 'Keyword - Weapon Material Falmer Honed',
    Sig2Int('WMGL'), 'Keyword - Weapon Material Glass',
    Sig2Int('WMIM'), 'Keyword - Weapon Material Imperial',
    Sig2Int('WMIR'), 'Keyword - Weapon Material Iron',
    Sig2Int('WPNC'), 'Keyword - Weapon Material Nordic',
    Sig2Int('WMOR'), 'Keyword - Weapon Material Orcish',
    Sig2Int('WPSM'), 'Keyword - Weapon Material Stalhrim',
    Sig2Int('WMST'), 'Keyword - Weapon Material Steel',
    Sig2Int('WMWO'), 'Keyword - Weapon Material Wood',
    Sig2Int('WTBA'), 'Keyword - Weapon Type Bound Arrow',
    Sig2Int('KHFL'), 'Kinect Help FormList',
    Sig2Int('DLMT'), 'Landscape Material',
    Sig2Int('LRSO'), 'LocRefType - Civil War Soldier',
    Sig2Int('LRRD'), 'LocRefType - Resource Destructible',
    Sig2Int('LRTB'), 'LocRefType - Boss',
    Sig2Int('LMHP'), 'Local Map Hide Plane',
    Sig2Int('LKPK'), 'Lockpick',
    Sig2Int('MGGF'), 'Mages'' Guild Faction',
    Sig2Int('MFSN'), 'Magic Fail Sound',
    Sig2Int('MMCL'), 'Main Menu Cell',
    Sig2Int('FTEL'), 'Male Face Texture Set: Eyes',
    Sig2Int('FTHD'), 'Male Face Texture Set: Head',
    Sig2Int('FTMO'), 'Male Face Texture Set: Mouth',
    Sig2Int('MMSD'), 'Map Menu Looping Sound',
    Sig2Int('MTSC'), 'Master Sound Category',
    Sig2Int('MHFL'), 'Mods Help Form List',
    Sig2Int('BTMS'), 'Music - Battle',
    Sig2Int('DTMS'), 'Music - Death',
    Sig2Int('DFMS'), 'Music - Default',
    Sig2Int('DCMS'), 'Music - Dungeon Cleared',
    Sig2Int('LUMS'), 'Music - Level Up',
    Sig2Int('MDSC'), 'Music - Sound Category',
    Sig2Int('SSSC'), 'Music - Stats',
    Sig2Int('SCMS'), 'Music - Success',
    Sig2Int('NASD'), 'No-Activation Sound',
    Sig2Int('NDSC'), 'Non-Dialogue Voice Category',
    Sig2Int('PTEM'), 'Package Template',
    Sig2Int('PTNP'), 'Pathing Test NPC',
    Sig2Int('PDLC'), 'Pause During Loading Menu Category',
    Sig2Int('PDMC'), 'Pause During Menu Category (Fade)',
    Sig2Int('PIMC'), 'Pause During Menu Category (Immediate)',
    Sig2Int('PLOC'), 'PersistAll Location',
    Sig2Int('PUSA'), 'Pickup Sound Armor',
    Sig2Int('PUSB'), 'Pickup Sound Book',
    Sig2Int('PUSG'), 'Pickup Sound Generic',
    Sig2Int('PUSI'), 'Pickup Sound Ingredient',
    Sig2Int('PUSW'), 'Pickup Sound Weapon',
    Sig2Int('PCMD'), 'Player Can Mount Dragon Here List',
    Sig2Int('PFAC'), 'Player Faction',
    Sig2Int('PIVV'), 'Player Is Vampire Variable',
    Sig2Int('PIWV'), 'Player Is Werewolf Variable',
    Sig2Int('PVFA'), 'Player Voice (Female)',
    Sig2Int('PVFC'), 'Player Voice (Female Child)',
    Sig2Int('PVMA'), 'Player Voice (Male)',
    Sig2Int('PVMC'), 'Player Voice (Male Child)',
    Sig2Int('POPM'), 'Player''s Output Model (1st Person)',
    Sig2Int('P3OM'), 'Player''s Output Model (3rd Person)',
    Sig2Int('PTFR'), 'Potential Follower Faction',
    Sig2Int('PDSA'), 'Putdown Sound Armor',
    Sig2Int('PDSB'), 'Putdown Sound Book',
    Sig2Int('PDSG'), 'Putdown Sound Generic',
    Sig2Int('PDSI'), 'Putdown Sound Ingredient',
    Sig2Int('PDSW'), 'Putdown Sound Weapon',
    Sig2Int('RVBT'), 'Reverb Type',
    Sig2Int('NMRD'), 'Road Marker',
    Sig2Int('SFDC'), 'SFX To Fade In Dialogue Category',
    Sig2Int('SFSN'), 'Shout Fail Sound',
    Sig2Int('SALT'), 'Sitting Angle Limit',
    Sig2Int('SKLK'), 'Skeleton Key',
    Sig2Int('KWSP'), 'Skyrim - Worldspace',
    Sig2Int('SLDM'), 'Snow LOD Material',
    Sig2Int('SLHD'), 'Snow LOD Material (HD)',
    Sig2Int('SCSD'), 'Soul Captured Sound',
    Sig2Int('SMSC'), 'Stats Mute Category',
    Sig2Int('SRCP'), 'Survival - Cold Penalty',
    Sig2Int('SRHP'), 'Survival - Hunger Penalty',
    Sig2Int('SKAB'), 'Survival - Keyword Armor Body',
    Sig2Int('SKAF'), 'Survival - Keyword Armor Feet',
    Sig2Int('SKAH'), 'Survival - Keyword Armor Hands',
    Sig2Int('SKAO'), 'Survival - Keyword Armor Head',
    Sig2Int('SKCB'), 'Survival - Keyword Clothing Body',
    Sig2Int('SKCF'), 'Survival - Keyword Clothing Feet',
    Sig2Int('SKCH'), 'Survival - Keyword Clothing Hands',
    Sig2Int('SKCO'), 'Survival - Keyword Clothing Head',
    Sig2Int('SKCD'), 'Survival - Keyword Cold',
    Sig2Int('SKWM'), 'Survival - Keyword Warm',
    Sig2Int('SRSP'), 'Survival - Sleep Penalty',
    Sig2Int('SRTP'), 'Survival - Temperature',
    Sig2Int('SRVE'), 'Survival Mode - Enabled',
    Sig2Int('SRVS'), 'Survival Mode - Show Option',
    Sig2Int('SRVT'), 'Survival Mode - Toggle',
    Sig2Int('TKGS'), 'Telekinesis Grab Sound',
    Sig2Int('TKTS'), 'Telekinesis Throw Sound',
    Sig2Int('TVGF'), 'Thieves'' Guild Faction',
    Sig2Int('TSSC'), 'Time Sensitive Sound Category',
    Sig2Int('UWLS'), 'Underwater Loop Sound',
    Sig2Int('URVT'), 'Underwater Reverb Type',
    Sig2Int('AVVP'), 'Vampire Available Perks',
    Sig2Int('VFNC'), 'Vampire Feed No Crime Faction',
    Sig2Int('RIVR'), 'Vampire Race',
    Sig2Int('RIVS'), 'Vampire Spells',
    Sig2Int('AIVC'), 'Verlet Cape',
    Sig2Int('VLOC'), 'Virtual Location',
    Sig2Int('PWFD'), 'Wait-For-Dialogue Package',
    Sig2Int('WASN'), 'Ward Absorb Sound',
    Sig2Int('WBSN'), 'Ward Break Sound',
    Sig2Int('WDSN'), 'Ward Deflect Sound',
    Sig2Int('WEML'), 'Weapon Material List',
    Sig2Int('AVWP'), 'Werewolf Available Perks',
    Sig2Int('RIWR'), 'Werewolf Race',
    Sig2Int('WWSP'), 'Werewolf Spell',
    Sig2Int('WMWE'), 'World Map Weather',
    Sig2Int('MORP'), 'Unused - MORP',
    Sig2Int('MYSF'), 'Unused - MYSF',
    Sig2Int('MYSN'), 'Unused - MYSN',
    Sig2Int('PPAR'), 'Unused - PPAR',
    Sig2Int('RADA'), 'Unused - RADA'
  ]);

  var wbDOBJObjects := wbDOBJOBjectsTES5;

  var wbDOBJObjectsTES5VR := wbMakeVarRecs([
    Sig2Int('CBIT'), 'CBIT',
    Sig2Int('CBLT'), 'CBLT',
    Sig2Int('CBST'), 'CBST',
    Sig2Int('CBTR'), 'CBTR',
    Sig2Int('CBTT'), 'CBTT',
    Sig2Int('FASF'), 'FASF',
    Sig2Int('FIJC'), 'FIJC',
    Sig2Int('FISC'), 'FISC',
    Sig2Int('FSIT'), 'FSIT',
    Sig2Int('HATV'), 'HATV',
    Sig2Int('HBVM'), 'HBVM',
    Sig2Int('HFMV'), 'HFMV',
    Sig2Int('HMMC'), 'HMMC',
    Sig2Int('HMOV'), 'HMOV',
    Sig2Int('HSVM'), 'HSVM',
    Sig2Int('HTLV'), 'HTLV',
    Sig2Int('PSIS'), 'PSIS',
    Sig2Int('VRPR'), 'VRPR',
    Sig2Int('VRRR'), 'VRRR',
    Sig2Int('VRWS'), 'VRWS'
  ]);

  if GameMode = gmTES5VR then
    wbDOBJObjects := wbCombineVarRecs(wbDOBJObjectsTES5, wbDOBJObjectsTES5VR);

  RegisterRecordDef(DOBJ, 'Default Object Manager', [
    wbEDID
      .SetDefaultNativeValue('DefaultObjectManager')
      .SetRequired
      .IncludeFlag(dfInternalEditOnly),
    wbArrayS(DNAM, 'Objects',
      wbStructSK([0], 'Object', [
        wbInteger('Use', itU32, wbEnum([], wbDOBJObjects), cpNormalIgnoreEmpty),
        wbFormID('Object ID', cpNormalIgnoreEmpty)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).SetAfterLoad(wbDOBJObjectsAfterLoad)
     .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LGTM, 'Lighting Template', [
    wbEDID,
    wbStruct(DATA, 'Lighting', [
      wbByteColors('Ambient Color'),
      wbByteColors('Directional Color'),
      wbByteColors('Fog Color Near'),
      wbFloat('Fog Near'),
      wbFloat('Fog Far'),
      wbInteger('Directional Rotation XY', itS32),
      wbInteger('Directional Rotation Z', itS32),
      wbFloat('Directional Fade'),
      wbFloat('Fog Clip Dist'),
      wbFloat('Fog Power'),
      wbAmbientColors('Unused'), // WindhelmLightingTemplate [LGTM:0007BA87] only find 24 !
      wbFromVersion(34, wbByteColors('Fog Color Far')),
      wbFromVersion(34, wbFloat('Fog Max')),
      wbFromVersion(34, wbStruct('Light Fade Distances', [
        wbFloat('Start'),
        wbFloat('End')
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
      wbFromVersion(34, wbUnused(4))
    ]).SetSummaryKeyOnValue([0, 1, 2, 11, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbAmbientColors(DALC)
  ]);

  RegisterRecordDef(MUSC, 'Music Type', [
    wbEDID,
    wbInteger(FNAM, 'Flags', itU32, wbFlags([
      {0x01} 'Plays One Selection',
      {0x02} 'Abrupt Transition',
      {0x04} 'Cycle Tracks',
      {0x08} 'Maintain Track Order',
      {0x10} 'Unknown 4',
      {0x20} 'Ducks Current Track',
      {0x40} IsSSE('Doesn''t Queue', 'Unknown 6')
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbStruct(PNAM, 'Data', [
      wbInteger('Priority', itU16),
      wbInteger('Ducking (dB)', itU16, wbDiv(100))
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFloat(WNAM, 'Fade Duration'),
    wbArray(TNAM, 'Music Tracks', wbFormIDCk('Track', [MUST, NULL]))
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(FSTP, 'Footstep', [
    wbEDID,
    wbFormIDCk(DATA, 'Impact Data Set', [IPDS, NULL], False, cpNormal, True),
    wbString(ANAM, 'Tag', 0, cpNormal, True)
  ]).SetSummaryKey([2, 1])
    .SetSummaryMemberPrefixSuffix(2, '', ':')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(FSTS, 'Footstep Set', [
    wbEDID,
    wbStruct(XCNT, 'Footstep Counts', [
      wbInteger('Walking Count', itU32),
      wbInteger('Running Count', itU32),
      wbInteger('Sprinting Count', itU32),
      wbInteger('Sneaking Count', itU32),
      wbInteger('Swimming Count', itU32)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .SetSummaryPrefixSuffixOnValue(0, 'Walking ', '')
      .SetSummaryPrefixSuffixOnValue(1, 'Running ', '')
      .SetSummaryPrefixSuffixOnValue(2, 'Sprinting ', '')
      .SetSummaryPrefixSuffixOnValue(3, 'Sneaking ', '')
      .SetSummaryPrefixSuffixOnValue(4, 'Swimming ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DATA, 'Footsteps', [
      wbArray('Swimming Footsteps',
        wbFormIDCk('Footstep', [FSTP])
      ).SetCountPath('..\XCNT\Swimming Count', True),
      wbArray('Sneaking Footsteps',
        wbFormIDCk('Footstep', [FSTP])
      ).SetCountPath('..\XCNT\Sneaking Count', True),
      wbArray('Sprinting Footsteps',
        wbFormIDCk('Footstep', [FSTP])
      ).SetCountPath('..\XCNT\Sprinting Count', True),
      wbArray('Running Footsteps',
        wbFormIDCk('Footstep', [FSTP])
      ).SetCountPath('..\XCNT\Running Count', True),
      wbArray('Walking Footsteps',
        wbFormIDCk('Footstep', [FSTP])
      ).SetCountPath('..\XCNT\Walking Count', True)
    ]).SetSummaryKeyOnValue([4, 3, 2, 1, 0])
      .SetSummaryPrefixSuffixOnValue(4, 'Walking ', '')
      .SetSummaryPrefixSuffixOnValue(3, 'Running ', '')
      .SetSummaryPrefixSuffixOnValue(2, 'Sprinting ', '')
      .SetSummaryPrefixSuffixOnValue(1, 'Sneaking ', '')
      .SetSummaryPrefixSuffixOnValue(0, 'Swimming ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]);

  RegisterRecordDef(SMBN, 'Story Manager Branch Node', [
    wbEDID,
    wbFormIDCkNoReach(PNAM, 'Parent Node', [SMQN, SMBN, SMEN, NULL]),
    wbFormIDCkNoReach(SNAM, 'Previous Node', [SMQN, SMBN, SMEN, NULL], False, cpBenign),
    wbCITCReq,
    wbConditions,
    wbInteger(DNAM, 'Flags', itU32,
      wbFlags([
        'Random',
        'Warn if no child quest started'
      ])
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(XNAM, 'Max concurrent quests', itU32)
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SMQN, 'Story Manager Quest Node', [
    wbEDID,
    wbFormIDCkNoReach(PNAM, 'Parent Node', [SMQN, SMBN, SMEN, NULL]),
    wbFormIDCkNoReach(SNAM, 'Previous Node ', [SMQN, SMBN, SMEN, NULL], False, cpBenign),
    wbCITCReq,
    wbConditions,
    wbInteger(DNAM, 'Flags', itU32,
      wbFlags(wbSparseFlags([
        0, 'Random',
        1, 'Warn if no child quest started',
       16, 'Do all before repeating',
       17, 'Shares event',
       18, 'Num quests to run'
      ]))
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(XNAM, 'Max concurrent quests', itU32),
    wbInteger(MNAM, 'Num quests to run', itU32),
    wbInteger(QNAM, 'Quest Count', itU32, nil, cpBenign, True),
    wbRArray('Quests',
      wbRStructSK([0], 'Quest', [
        wbFormIDCk(NNAM, 'Quest', [QUST], False),
        wbInteger(FNAM, '24 Hours Till Reset', itU32, wbBoolEnum),
        wbFloat(RNAM, 'Hours until reset', cpNormal, False, 1/24)
      ])
    ).SetCountPath(QNAM)
  ]).SetSummaryKey([9])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SMEN, 'Story Manager Event Node', [
    wbEDID,
    wbFormIDCkNoReach(PNAM, 'Parent Node', [SMQN, SMBN, SMEN, NULL]),
    wbFormIDCkNoReach(SNAM, 'Previous Node', [SMQN, SMBN, SMEN, NULL], False, cpBenign),
    wbCITCReq,
    wbConditions,
    wbInteger(DNAM, 'Flags', itU32,
      wbFlags([
        'Random',
        'Warn if no child quest started'
      ])
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(XNAM, 'Max concurrent quests', itU32),
    wbInteger(ENAM, 'Type', itU32, wbQuestEventEnum)
  ]).SetSummaryKey([7]);

  RegisterRecordDef(DLBR, 'Dialog Branch', [
    wbEDID,
    wbFormIDCkNoReach(QNAM, 'Quest', [QUST]).SetRequired,
    wbInteger(TNAM, 'Category', itU32,
      wbEnum([
      {0} 'Player',
      {1} 'Favor'
      ])),
    wbInteger(DNAM, 'Flags', itU32,
      wbFlags([
      {0} 'Top-Level',
      {1} 'Blocking',
      {2} 'Exclusive'
      ])
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(SNAM, 'Starting Topic', [DIAL]).IncludeFlag(dfSummaryExcludeNULL).SetRequired
  ]).SetSummaryKey([1, 4])
    .SetSummaryMemberPrefixSuffix(4, '-> ', '')
    .SetSummaryDelimiter(' ')
    .SetAddInfo(wbDLBRAddInfo)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MUST, 'Music Track', [
    wbEDID,
    wbInteger(CNAM, 'Track Type', itU32, wbEnum([], [
      Int64($23F678C3), 'Palette',
      Int64($6ED7E048), 'Single Track',
      Int64($A1A9C4D5), 'Silent Track'
    ]), cpNormal, True),
    wbFloat(FLTV, 'Duration'),
    wbFloat(DNAM, 'Fade-Out'),
    wbString(ANAM, 'Track FileName'),
    wbString(BNAM, 'Finale FileName'),
    wbStruct(LNAM, 'Loop Data', [
      wbFloat('Loop Begins'),
      wbFloat('Loop Ends'),
      wbInteger('Loop Count', itU32)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbArray(FNAM, 'Cue Points', wbFloat('Point')).IncludeFlag(dfNotAlignable),
    wbCITC,
    wbConditions,
    wbArray(SNAM, 'Tracks', wbFormIDCk('Track', [MUST, NULL]))
  ]).SetSummaryKey([4, 5, 10])
    .SetSummaryDelimiter(', ')
    .SetUnordered
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DLVW, 'Dialog View', [
    wbEDID,
    wbFormIDCkNoReach(QNAM, 'Quest', [QUST]).SetRequired,
    wbRArray('Branches', wbFormIDCkNoReach(BNAM, 'Branch', [DLBR])),
    wbRArray('Topics', wbFormIDCKNoReach(TNAM, 'Topic', [DIAL])),
    wbInteger(ENAM, 'Topic Type', itU32,
      wbEnum([
      {0} 'Player',
      {1} 'Favor',
      {2} 'Scene',
      {3} 'Combat',
      {4} 'Favors',
      {5} 'Detection',
      {6} 'Service',
      {7} 'Misc'
      ])).SetRequired,
    wbInteger(DNAM, 'Show All Text', itU8, wbBoolEnum).SetRequired
  ]).SetSummaryKey([1, 2])
    .SetSummaryMemberPrefixSuffix(2, '-> ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SHOU, 'Shout',
    wbFlags(wbFlagsList([
      7, 'Treat spells as powers'
    ])), [
    wbEDID,
    wbFULL,
    wbMDOB,
    wbETYP,
    wbDESC,
    {>>> Don't sort <<<}
    wbRArray('Words of Power',
      wbStruct(SNAM, '', [
        wbFormIDCk('Word', [WOOP, NULL]),
        wbFormIDCk('Spell', [SPEL, NULL]),
        wbFloat('Recovery Time')
      ]).SetSummaryKeyOnValue([0, 1, 2])
        .SetSummaryPrefixSuffixOnValue(0, '', ':')
        .SetSummaryPrefixSuffixOnValue(2, '(recovery time ', ')')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).IncludeFlag(dfNotAlignable)
  ]);

  RegisterRecordDef(EQUP, 'Equip Type', [
    wbEDID,
    wbArray(PNAM, 'Slot Parents', wbFormID('Can Be Equipped')),
    wbInteger(DATA, 'Use All Parents', itU32, wbBoolEnum)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(RELA, 'Relationship',
    wbFlags(wbFlagsList([
      6, 'Secret'
    ])), [
    wbEDID,
    wbStruct(DATA, 'Data', [
      wbFormIDCkNoReach('Parent', [NPC_, NULL]),
      wbFormIDCkNoReach('Child', [NPC_, NULL]),
      wbInteger('Rank', itU16, wbEnum([
        'Lover',
        'Ally',
        'Confidant',
        'Friend',
        'Acquaintance',
        'Rival',
        'Foe',
        'Enemy',
        'Archnemesis'
      ])),
      wbByteArray('Unknown', 1),
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'Unknown 1',
        {0x02} 'Unknown 2',
        {0x04} 'Unknown 3',
        {0x08} 'Unknown 4',
        {0x10} 'Unknown 5',
        {0x20} 'Unknown 6',
        {0x40} 'Unknown 7',
        {0x80} 'Secret'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFormIDCk('Association Type', [ASTP, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1, 2, 5, 4])
      .SetSummaryPrefixSuffixOnValue(4, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SCEN, 'Scene', [
    wbEDID,
    wbVMADFragmentedSCEN,
    wbInteger(FNAM, 'Flags', itU32,
      wbFlags([
      {0} 'Begin on Quest Start',
      {1} 'Stop Quest on End',
      {2} 'Show All Text',
      {3} 'Repeat Conditions While True',
      {4} 'Interruptible'
      ])
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArray('Phases',
      wbRStruct('Phase', [
        wbEmpty(HNAM, 'Marker Phase Start').SetRequired,
        wbString(NAM0, 'Name').SetRequired,
        wbRStruct('Start Conditions', [wbConditions]).SetSummaryKey([0])
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
        wbEmpty(NEXT, 'Marker').SetRequired,
        wbRStruct('Completion Conditions', [wbConditions]).SetSummaryKey([0])
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
        {>>> BEGIN leftover from earlier CK versions <<<}
        wbRStruct('Unused', [
          wbUnused(SCHR, 0),
          wbUnused(SCDA, 0),
          wbUnused(SCTX, 0),
          wbUnused(QNAM, 0),
          wbUnused(SCRO, 0)
        ]).IncludeFlag(dfInternalEditOnly)
          .SetDontShow(wbNeverShow),
        wbEmpty(NEXT, 'Marker').SetRequired,
        wbRStruct('Unused', [
          wbUnused(SCHR, 0),
          wbUnused(SCDA, 0),
          wbUnused(SCTX, 0),
          wbUnused(QNAM, 0),
          wbUnused(SCRO, 0)
        ]).IncludeFlag(dfInternalEditOnly)
          .SetDontShow(wbNeverShow),
        {>>> END leftover from earlier CK versions begin <<<}
        wbInteger(WNAM, 'Editor Width', itU32)
          .SetDefaultNativeValue(200)
          .SetRequired,
        wbEmpty(HNAM, 'Marker Phase End').SetRequired
      ]).SetSummaryKey([1, 2, 4, 8])
        .SetSummaryMemberPrefixSuffix(1, '"', '"')
        .SetSummaryMemberPrefixSuffix(2, 'Start Conditions: [', ']')
        .SetSummaryMemberPrefixSuffix(4, 'Completion Conditions: [', ']')
        .SetSummaryMemberPrefixSuffix(8, 'Editor Width ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfNoMove),
    wbRArray('Actors',
      wbRStruct('Actor', [
        wbInteger(ALID, 'Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
          .SetDefaultNativeValue(-1)
          .SetLinksToCallbackOnValue(wbSCENAliasLinksTo)
          .SetRequired,
        wbInteger(LNAM, 'Flags', itU32,
          wbFlags([
          {0} 'No Player Activation',
          {1} 'Optional'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
         .SetRequired,
        wbInteger(DNAM, 'Behaviour Flags', itU32,
          wbFlags([
          {0} 'Death Pause (unused)',
          {1} 'Death End',
          {2} 'Combat Pause',
          {3} 'Combat End',
          {4} 'Dialogue Pause',
          {5} 'Dialogue End',
          {6} 'OBS_COM Pause',
          {7} 'OBS_COM End'
          ])
        ).SetDefaultNativeValue(26)
         .SetRequired
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(1, '{', '}')
        .SetSummaryMemberPrefixSuffix(2, 'Behaviour {', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbRArray('Actions',
      wbRStructSK([0, 1, 3, 4], 'Action', [
        wbInteger(ANAM, 'Type', itU16,
          wbEnum([
          {0} 'Dialogue',
          {1} 'Package',
          {2} 'Timer'
          ])
        ).IncludeFlag(dfIncludeValueInDisplaySignature)
         .SetAfterSet(wbSceneActionTypeAfterSet)
         .SetRequired,
        wbString(NAM0, 'Name'),
        wbInteger(ALID, 'Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
          .SetDefaultNativeValue(-1)
          .SetLinksToCallbackOnValue(wbSCENAliasLinksTo)
          .SetRequired,
        wbUnknown(LNAM),
        wbInteger(INAM, 'Index', itU32),
        wbInteger(FNAM, 'Flags', itU32,
          wbFlags([
          {0}  'Unknown 0',
          {1}  'Unknown 1',
          {2}  'Unknown 2',
          {3}  'Unknown 3',
          {4}  'Unknown 4',
          {5}  'Unknown 5',
          {6}  'Unknown 6',
          {7}  'Unknown 7',
          {8}  'Unknown 8',
          {9}  'Unknown 9',
          {10} 'Unknown 10',
          {11} 'Unknown 11',
          {12} 'Unknown 12',
          {13} 'Unknown 13',
          {14} 'Unknown 14',
          {15} 'Face Target',
          {16} 'Looping',
          {17} 'Headtrack Player'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger(SNAM, 'Start Phase', itU32),
        wbInteger(ENAM, 'End Phase', itU32),
        wbRUnion('Type Specific Action', wbSceneActionTypeDecider, [
        {0} wbRStruct('Dialogue', [
              wbFormIDCk(DATA, 'Topic', [DIAL, NULL]).IncludeFlag(dfSummaryNoName),
              wbInteger(HTID, 'Headtrack Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
                .SetDefaultNativeValue(-1)
                .SetLinksToCallbackOnValue(wbSCENAliasLinksTo)
                .SetRequired,
              wbFloat(DMAX, 'Looping - Max'),
              wbFloat(DMIN, 'Looping - Min'),
              wbInteger(DEMO, 'Emotion Type', itU32, wbEmotionTypeEnum),
              wbInteger(DEVA, 'Emotion Value', itU32)
            ]).SetSummaryKey([0, 1, 4, 5, 3, 2])
              .SetSummaryMemberMaxDepth(1, 1)
              .SetSummaryMemberMaxDepth(4, 1)
              .SetSummaryMemberMaxDepth(5, 1)
              .SetSummaryMemberMaxDepth(3, 1)
              .SetSummaryMemberMaxDepth(2, 1)
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        {1} wbRStruct('Package', [
              wbRArray('Packages', wbFormIDCk(PNAM, 'Package', [PACK]))
            ]).SetSummaryKey([0])
              .SetSummaryDelimiter(' ')
              .IncludeFlag(dfSummaryMembersNoName)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        {2} wbRStruct('Timer', [
              wbFloat(SNAM, 'Duration (Seconds)')
            ]).SetSummaryKey([0])
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        ]),
        {>>> BEGIN leftover from earlier CK versions <<<}
        wbRStruct('Unused', [
          wbUnused(SCHR, 0),
          wbUnused(SCDA, 0),
          wbUnused(SCTX, 0),
          wbUnused(QNAM, 0),
          wbUnused(SCRO, 0)
        ]).IncludeFlag(dfInternalEditOnly)
          .SetDontShow(wbNeverShow),
        {>>> END leftover from earlier CK versions <<<}
        wbMarkerReq(ANAM)
      ]).SetSummaryKey([4, 0, 1, 2, 6, 7, 8, 5])
        .SetSummaryMemberPrefixSuffix(4, '[', ']')
        .SetSummaryMemberPrefixSuffix(1, '"', '"')
        .SetSummaryMemberPrefixSuffix(6, '(phase ', '')
        .SetSummaryMemberPrefixSuffix(7, 'to ', ')')
        .SetSummaryMemberPrefixSuffix(5, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey))
     .SetAfterAdd(wbSCENActionAfterAdd),
    {>>> BEGIN leftover from earlier CK versions <<<}
    wbRStruct('Unused', [
      wbUnused(SCHR, 0),
      wbUnused(SCDA, 0),
      wbUnused(SCTX, 0),
      wbUnused(QNAM, 0),
      wbUnused(SCRO, 0)
    ]).IncludeFlag(dfInternalEditOnly)
      .SetDontShow(wbNeverShow),
    wbEmpty(NEXT, 'Unused')
      .IncludeFlag(dfInternalEditOnly)
      .SetDontShow(wbNeverShow),
    wbRStruct('Unused', [
      wbUnused(SCHR, 0),
      wbUnused(SCDA, 0),
      wbUnused(SCTX, 0),
      wbUnused(QNAM, 0),
      wbUnused(SCRO, 0)
    ]).IncludeFlag(dfInternalEditOnly)
      .SetDontShow(wbNeverShow),
    {>>> END leftover from earlier CK versions <<<}
    wbFormIDCk(PNAM, 'Parent Quest', [QUST]).SetRequired,
    wbInteger(INAM, 'Last Action Index', itU32),
    wbStruct(VNAM, 'Actor Behavior Settings', [
      wbInteger('Death', itU32,
        wbEnum([
        {0} 'Set All Normal',
        {1} '',
        {2} 'Set All End',
        {3} 'Don''t Set All'
        ])),
      wbInteger('Combat', itU32,
        wbEnum([
        {0} 'Set All Normal',
        {1} 'Set All Pause',
        {2} 'Set All End',
        {3} 'Don''t Set All'
        ])),
      wbInteger('Dialogue', itU32,
        wbEnum([
        {0} 'Set All Normal',
        {1} 'Set All Pause',
        {2} 'Set All End',
        {3} 'Don''t Set All'
        ])),
      wbInteger('Observe Combat', itU32,
        wbEnum([
        {0} 'Set All Normal',
        {1} 'Set All Pause',
        {2} 'Set All End',
        {3} 'Don''t Set All'
        ]))
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbConditions
  ]).SetSummaryKey([9])
    .SetAddInfo(wbSCENAddInfo)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ASTP, 'Association Type', [
    wbEDID,
    wbString(MPRT, 'Male Parent Title'),
    wbString(FPRT, 'Female Parent Title'),
    wbString(MCHT, 'Male Child Title'),
    wbString(FCHT, 'Female Child Title'),
    wbInteger(DATA, 'Flags', itU32, wbFlags([
      'Family Association'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]).SetSummaryKey([1, 2, 3, 4])
    .SetSummaryMemberPrefixSuffix(2, '/ ', '')
    .SetSummaryMemberPrefixSuffix(3, '-> ', '')
    .SetSummaryMemberPrefixSuffix(4, '/ ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(OTFT, 'Outfit', [
    wbEDID,
    wbArrayS(INAM, 'Items', wbFormIDCk('Item', [ARMO, LVLI]))
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ARTO, 'Art Object', [
    wbEDID,
    wbObjectBounds,
    wbGenericModel,
    wbInteger(DNAM, 'Art Type', itU32, wbEnum([
      'Magic Casting',
      'Magic Hit Effect',
      'Enchantment Effect'
    ]))
  ]).SetSummaryKey([2]);

  RegisterRecordDef(MATO, 'Material Object', [
    wbEDID,
    wbGenericModel,
    wbRArray('Property Data',
      wbByteArray(DNAM, 'Data', 0, cpIgnore)
    ).SetDontShow(wbNeverShow),
    wbStruct(DATA, 'Directional Material Data', [
      wbFloat('Falloff Scale'),
      wbFloat('Falloff Bias'),
      wbFloat('Noise UV Scale'),
      wbFloat('Material UV Scale'),
      wbVec3('Projection Vector'),
      wbFromVersion(19, wbFloat('Normal Dampener')),
      wbFromVersion(25, wbFloatColors('Single Pass Color')),
      wbFromVersion(25, wbInteger('Single Pass', itU32, wbBoolEnum)),
      IsSSE(
        wbFromVersion(43, wbInteger('Is Snow', itU32, wbBoolEnum)),
        nil
      )
    ]).SetOptionalFrom(8)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MOVT, 'Movement Type', [
    wbEDID,
    wbString(MNAM, 'Name'),
    wbStruct(SPED, 'Default Data', [
      wbFloat('Left Walk', cpNormal, True, 1, 2),
      wbFloat('Left Run', cpNormal, True, 1, 2),
      wbFloat('Right Walk', cpNormal, True, 1, 2),
      wbFloat('Right Run', cpNormal, True, 1, 2),
      wbFloat('Forward Walk', cpNormal, True, 1, 2),
      wbFloat('Forward Run', cpNormal, True, 1, 2),
      wbFloat('Back Walk', cpNormal, True, 1, 2),
      wbFloat('Back Run', cpNormal, True, 1, 2),
      wbFloat('Rotate In Place Walk', cpNormal, True, 180/pi, 2),
      wbFloat('Rotate In Place Run', cpNormal, True, 180/pi, 2),
      wbFromVersion(28, wbFloat('Rotate while Moving Run', cpNormal, True, 180/pi, 2))
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
      .SetSummaryPrefixSuffixOnValue(0, 'Walk/Run: Left ', '/')
      .SetSummaryPrefixSuffixOnValue(2, ', Right ', '/')
      .SetSummaryPrefixSuffixOnValue(4, ', Forward ', '/')
      .SetSummaryPrefixSuffixOnValue(6, ', Back ', '/')
      .SetSummaryPrefixSuffixOnValue(8, ', Rotate In Place ', '/')
      .SetSummaryPrefixSuffixOnValue(10, ', Rotate while Moving Run ', '')
      .SetSummaryDelimiterOnValue('')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(INAM, 'Anim Change Thresholds', [
      wbFloat('Directional', cpNormal, True, 180/Pi, 4),
      wbFloat('Movement Speed', cpNormal, True, 1, 4),
      wbFloat('Rotation Speed', cpNormal, True, 180/Pi, 4)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SNDR, 'Sound Descriptor', [
    wbEDID,
    wbInteger(CNAM, 'Descriptor Type', itU32,
      wbEnum([], [
      Int64($1EEF540A), 'Standard'
      ])
    ).SetDefaultNativeValue($1EEF540A)
     .SetRequired,
    wbFormIDCk(GNAM, 'Category', [SNCT]),
    wbFormIDCk(SNAM, 'Alternate Sound For', [SNDR,NULL]),
    wbSoundDescriptorSounds,
    wbFormIDCk(ONAM, 'Output Model', [SOPM, NULL]),
    wbBelowVersion(35, FNAM,
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
        0, 'Unknown 0',
        1, 'Unknown 1',
        2, 'Unknown 2',
        4, 'Loop'
        ], False, 5))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)),
    wbConditions,
    wbFromVersion(34, LNAM,
      wbStruct('Values', [
        wbByteArray('Unknown', 1),
        wbInteger('Looping', itU8, wbEnum([], [
        0,  'None',
        8,  'Loop',
        16, 'Envelope Fast',
        32, 'Envelope Slow'
        ])),
        wbByteArray('Unknown', 1),
        wbInteger('Rumble Send Value = (Small / 7) + ((Big / 7) * 16)', itU8)
      ]).SetSummaryKey([1, 3])
        .SetSummaryMemberPrefixSuffix(3, 'Rumble Send Value ', '')
        .IncludeFlag(dfSummaryMembersAsList)).IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    wbStruct(BNAM, 'Values', [
      wbInteger('% Frequency Shift', itS8),
      wbInteger('% Frequency Variance', itS8),
      wbInteger('Priority', itU8),
      wbInteger('db Variance', itU8),
      wbInteger('Static Attenuation (db)', itU16, wbDiv(100))
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DUAL, 'Dual Cast Data', [
    wbEDID,
    wbObjectBounds,
    wbStruct(DATA, 'Data', [
      wbFormIDCk('Projectile', [PROJ, NULL]),
      wbFormIDCk('Explosion', [EXPL, NULL]),
      wbFormIDCk('Effect Shader', [EFSH, NULL]),
      wbFormIDCk('Hit Effect Art', [ARTO, NULL]),
      wbFormIDCk('Impact Data Set', [IPDS, NULL]),
      wbInteger('Inherit Scale', itU32, wbFlags([
        'Hit Effect Art',
        'Projectile',
        'Explosion'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5])
      .SetSummaryPrefixSuffixOnValue(5, 'Inherit Scale {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(SNCT, 'Sound Category', [
    wbEDID,
    wbFULL,
    wbInteger(FNAM, 'Flags', itU32, wbFlags([
      'Mute When Submerged',
      'Should Appear on Menu'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(PNAM, 'Parent', [SNCT]),
    wbInteger(VNAM, 'Static Volume Multiplier', itU16, wbDiv(65535)),
    wbInteger(UNAM, 'Default Menu Value', itU16, wbDiv(65535))
  ]);

  RegisterRecordDef(SOPM, 'Sound Output Model', [
    wbEDID,
    wbStruct(NAM1, 'Data', [
      wbInteger('Flags', itU8, wbFlags([
        'Attenuates With Distance',
        'Allows Rumble'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbByteArray('Unknown', 2),
      wbInteger('Reverb Send %', itU8)
    ]).SetSummaryKeyOnValue([2, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    wbUnknown(FNAM), // leftover, unused
    wbInteger(MNAM, 'Type', itU32, wbEnum([
      'Uses HRTF',
      'Defined Speaker Output'
    ])),
    wbUnused(CNAM, 0), // leftover, unused
    wbUnknown(SNAM), // leftover, unused
    wbStruct(ONAM, 'Output Values', [
      wbArray('Channels', wbStruct('', [
        wbInteger('L', itU8),
        wbInteger('R', itU8),
        wbInteger('C', itU8),
        wbInteger('LFE', itU8),
        wbInteger('RL', itU8),
        wbInteger('RR', itU8),
        wbInteger('BL', itU8),
        wbInteger('BR', itU8)
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse), [
        'Mono',
        'Stereo Left',
        'Stereo Right'
      ])
    ]),
    wbStruct(ANAM, 'Attenuation Values', [
      wbUnused(4),
      wbFloat('Min Distance'),
      wbFloat('Max Distance'),
      wbArray('Curve', wbInteger('Value', itU8), 5).SetSummaryPassthroughMaxCount(5),
      wbByteArray('Unknown', 3)
    ]).SetSummaryKeyOnValue([1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, 'Curve (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(COLL, 'Collision Layer', [
    wbEDID,
    wbDESCReq,
    wbInteger(BNAM, 'Index', itU32, nil, cpNormal, True),
    wbByteColors(FNAM, 'Debug Color'),
    wbInteger(GNAM, 'Flags', itU32, wbFlags([
      {0x00000001} 'Trigger Volume',
      {0x00000002} 'Sensor',
      {0x00000004} 'Navmesh Obstacle'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbString(MNAM, 'Name', 0, cpNormal, True),
    wbInteger(INTV, 'Interactables Count', itU32, nil, cpNormal, True),
    wbArrayS(CNAM, 'Collides With', wbFormIDCk('Forms', [COLL]), 0, cpNormal, False).SetSummaryName('Collision Layers')
  ]).SetSummaryKey([1])
    .SetBuildIndexKeys(procedure(const aMainRecord: IwbMainRecord; var aIndexKeys: TwbIndexKeys)
    begin
      if not Assigned(aMainRecord) then
        Exit;

      var lBNAM := aMainRecord.ElementNativeValues[BNAM];
      if not VarIsOrdinal(lBNAM) then
        Exit;

      aIndexKeys.Keys[wbIdxCollisionLayer] := lBNAM;
    end)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(CLFM, 'Color',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbFULL,
    wbByteRGBA(CNAM).SetRequired,
    wbInteger(FNAM, 'Playable', itU32, wbBoolEnum, cpNormal, True)
  ]);

  RegisterRecordDef(REVB, 'Reverb Parameters', [
    wbEDID,
    wbStruct(DATA, 'Data', [
      wbInteger('Decay Time (ms)', itU16),
      wbInteger('HF Reference (Hz)', itU16),
      wbInteger('Room Filter', itS8),
      wbInteger('Room HF Filter', itS8),
      wbInteger('Reflections', itS8),
      wbInteger('Reverb Amp', itS8),
      wbInteger('Decay HF Ratio', itU8, wbDiv(100)),
      wbInteger('Reflect Delay (ms), scaled', itU8),
      wbInteger('Reverb Delay (ms)', itU8),
      wbInteger('Diffusion %', itU8),
      wbInteger('Density %', itU8),
      wbInteger('Unknown', itU8)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(GRAS, 'Grass', [
    wbEDID,
    wbObjectBounds,
    wbGenericModel,
    wbStruct(DATA, '', [
      wbInteger('Density', itU8),
      wbInteger('Min Slope', itU8),
      wbInteger('Max Slope', itU8),
      wbUnused(1),
      wbInteger('Units From Water', itU16),
      wbUnused(2),
      wbInteger('Units From Water Type', itU32, wbEnum([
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

  RegisterRecordDef(IDLE, 'Idle Animation', [
    wbEDID,
    wbConditions,
    wbString(DNAM, 'FileName'),
    wbString(ENAM, 'Animation Event'),
    wbStruct(ANAM, 'Animations', [
      wbFormIDCk('Parent', [AACT, IDLE, NULL], False, cpBenign),
      wbFormIDCk('Previous', [AACT, IDLE, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DATA, 'Data (unused)', [
      wbStruct('Looping seconds (both 255 forever)', [
        wbInteger('Min', itU8),
        wbInteger('Max', itU8)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' to ')
        .IncludeFlag(dfSummaryMembersNoName),
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'Loose',
        {0x02} 'Sequence',
        {0x04} 'No Attacking',
        {0x04} 'Blocking'
      ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Animation Group Section', itU8{, wbIdleAnam}),
      wbInteger('Replay Delay', itU16)
    ], cpIgnore, True).SetSummaryKeyOnValue([0, 2, 3, 1])
      .SetSummaryPrefixSuffixOnValue(0, 'Looping ', '')
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]).SetSummaryKey([3, 2])
    .SetSummaryMemberPrefixSuffix(3, '(', ')')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(INFO, 'Dialog response',
    wbFlags(wbFlagsList([
    13, 'Actor Changed'
    ])), [
    wbEDID,
    wbVMADFragmentedINFO,
    wbStruct(DATA, 'Data', [
      wbInteger('Quest Dialogue Tab', itU16,
        wbEnum([
        {0} 'Player Dialogue',
        {1} 'Favor Dialogue',
        {2} 'Scenes',
        {3} 'Combat',
        {4} 'Favors',
        {5} 'Detection',
        {6} 'Service',
        {7} 'Misc'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Response Flags', itU16,
        wbFlags([
        {0}  'Goodbye',
        {1}  'Random',
        {2}  'Say Once',
        {3}  'Requires Player Activation',
        {4}  'Info Refusal',
        {5}  'Random End',
        {6}  'Invisible Continue',
        {7}  'Walk Away',
        {8}  'Walk Away Invisible In Menu',
        {9}  'Force Subtitle',
        {10} 'Can Move While Greeting',
        {11} 'No LIP File',
        {12} 'Requires Post-Processing',
        {13} 'Audio Output Override',
        {14} 'Spends Favor Points'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Reset Days')
    ]).SetSummaryKeyOnValue([0, 2, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(ENAM, 'Data', [
      wbInteger('Response Flags', itU16,
        wbFlags([
        {0}  'Goodbye',
        {1}  'Random',
        {2}  'Say once',
        {3}  'Requires Player Activation',
        {4}  'Info Refusal',
        {5}  'Random end',
        {6}  'Invisible continue',
        {7}  'Walk Away',
        {8}  'Walk Away Invisible in Menu',
        {9}  'Force subtitle',
        {10} 'Can move while greeting',
        {11} 'No LIP File',
        {12} 'Requires post-processing',
        {13} 'Audio Output Override',
        {14} 'Spends favor points'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Reset Hours', itU16, wbDivF(2730.625, 2))
    ]).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCkNoReach(TPIC, 'Previous Topic', [DIAL]),
    wbFormIDCkNoReach(PNAM, 'Previous INFO', [INFO,NULL], False, cpBenign).SetAfterSet(wbINFOPNAMAfterSet),
    wbInteger(CNAM, 'Favor Level', itU8,
      wbEnum([
      {0} 'None',
      {1} 'Small',
      {2} 'Medium',
      {3} 'Large'
      ])
    ).SetRequired,
    wbRArray('Link To', wbFormIDCk(TCLT, 'Topic', [DIAL])).SetSummaryName('Topics'),
    wbFormIDCk(DNAM, 'Shared Info', [INFO]).IncludeFlag(dfSummaryExcludeNULL),
    wbRArray('Responses',
      wbRStruct('Response', [
        wbStruct(TRDT, 'Response Data', [
          wbEmpty('Voice Filename', cpIgnore)
            .SetToStr(wbINFOResponseFileNameToStr)
            .IncludeFlag(dfInternalEditOnly),
          wbInteger('Emotion Type', itU32, wbEmotionTypeEnum).IncludeFlag(dfSummaryNoName),
          wbInteger('Emotion Value', itU32),
          wbUnused(4),
          wbInteger('Response Number', itU8),
          wbUnused(3),
          wbFormIDCk('Sound', [SNDR,NULL]).IncludeFlag(dfSummaryExcludeNULL),
          wbInteger('Use Emotion Animation', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
          wbUnused(3)
        ]).SetSummaryKeyOnValue([1, 2, 6, 7])
          .IncludeFlagOnValue(dfSummaryMembersAsList),
        wbLStringKC(NAM1, 'Response Text', 0, cpTranslate).IncludeFlagOnValue(dfStringTrim),
        wbString(NAM2, 'Script Notes'),
        wbString(NAM3, 'Edits'),
        wbFormIDCk(SNAM, 'Idle Animations: Speaker', [IDLE]),
        wbFormIDCk(LNAM, 'Idle Animations: Listener', [IDLE])
      ]).SetSummaryKey([1])
        .IncludeFlag(dfCollapsed)
    ),
    wbConditions,
    {>>> BEGIN leftover from earlier CK versions <<<}
    wbRArray('Unused',
      wbRStruct('Unused', [
        wbUnused(SCHR, 0),
        wbUnused(QNAM, 0),
        wbEmpty(NEXT, 'Marker').SetRequired
      ])).IncludeFlag(dfInternalEditOnly)
         .SetDontShow(wbNeverShow),
    {>>> END leftover from earlier CK versions <<<}
    wbLStringKC(RNAM, 'Prompt', 0, cpTranslate).IncludeFlagOnValue(dfStringTrim),
    wbFormIDCkNoReach(ANAM, 'Speaker', [NPC_]),
    wbFormIDCk(TWAT, 'Walk Away Topic', [DIAL]),
    wbFormIDCk(ONAM, 'Audio Output Override', [SOPM])
  ]).SetSummaryKey([12, 8])
    .SetSummaryMemberPrefixSuffix(12, '"', '"')
    .SetSummaryMemberPrefixSuffix(8, '= ', '')
    .SetSummaryDelimiter(' ')
    .SetAddInfo(wbINFOAddInfo)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(INGR, 'Ingredient', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbKeywords,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbETYP,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Ingredient Value', itS32),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'No auto-calculation',
        {0x00000002} 'Food item',
        {0x00000004} 'Unknown 3',
        {0x00000008} 'Unknown 4',
        {0x00000010} 'Unknown 5',
        {0x00000020} 'Unknown 6',
        {0x00000040} 'Unknown 7',
        {0x00000080} 'Unknown 8',
        {0x00000100} 'References Persist'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbEffectsReq
  ]);

  RegisterRecordDef(KEYM, 'Key',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULLReq,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(LAND, 'Landscape',
    wbFlags(wbFlagsList([
      18, 'Compressed'
    ]), [18]), [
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
    wbLandLayers,
    wbRArray('Unknown', wbUnknown(MPCD))
  ]).SetAddInfo(wbLANDAddInfo);

  RegisterRecordDef(LIGH, 'Light',
    wbFlags(wbFlagsList([
    16, 'Random Anim Start',
    17, 'Portal-strict',
    25, 'Obstacle'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbGenericModel,
    wbDEST,
    wbFULL.SetDontShow(wbLIGHCarryDontShow),
    wbICON,
    wbStruct(DATA, 'Data', [
      wbInteger('Time', itS32)
        .SetDefaultNativeValue(-1)
        .SetDontShow(wbLIGHCarryDontShow),
      wbInteger('Radius', itU32).SetDefaultNativeValue(16),
      wbByteColors.IncludeFlag(dfSummaryNoName),
      wbInteger('Flags', itU32,
        wbFlags([
        {0}  'Dynamic',
        {1}  'Can be Carried',
        {2}  'Negative',
        {3}  'Flicker',
        {4}  'Unknown 4',
        {5}  'Off By Default',
        {6}  'Flicker Slow',
        {7}  'Pulse',
        {8}  'Pulse Slow',
        {9}  'Spot Light',
        {10} 'Shadow Spotlight',
        {11} 'Shadow Hemisphere',
        {12} 'Shadow Omnidirectional',
        {13} 'Portal-strict',
        {14} IsCS('Inverse Square', ''),
        {15} IsCS('Linear', '')
        ])
      ).SetAfterSet(wbLIGHDataFlagsAfterSet)
       .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Falloff Exponent', cpNormal, True, 1, 4).SetDontShow(wbLIGHFalloffDontShow),
      wbFloat('FOV', cpNormal, True, 1, 4)
        .SetNormalizer(wbNormalizeToRange(0.001, 160))
        .SetDefaultNativeValue(90)
        .SetDontShow(wbLIGHShadowSpotDontShow),
      wbFloat('Near Clip', cpNormal, True, 1, 4)
        .SetDefaultNativeValue(1)
        .SetDontShow(wbLIGHShadowSpotDontShow),
      wbStruct('Flicker Effect', [
        wbFloat('Period', cpNormal, True, 0.01, 4),
        wbFloat('Intensity Amplitude', cpNormal, True, 1, 4),
        wbFloat('Movement Amplitude', cpNormal, True, 1, 4)
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        .SetDontShow(wbLIGHFlickerDontShow),
      wbInteger('Value', itU32).SetDontShow(wbLIGHCarryDontShow),
      wbFloat('Weight', cpNormal, True, 1, 4).SetDontShow(wbLIGHCarryDontShow)
    ]).SetSummaryKeyOnValue([1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbFloat(FNAM, 'Fade Value', cpNormal, True, 1, 4)
      .SetNormalizer(wbNormalizeToRange(0, 10))
      .SetDefaultNativeValue(1),
    wbFormIDCk(SNAM, 'Sound', [SNDR]),
    IsSSE(
      wbFormIDCk(LNAM, 'Lens Flare', [LENS]),
      nil
    )
  ]).SetSummaryKey([7, 3])
    .SetSummaryDelimiter(', ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LSCR, 'Load Screen',
    wbFlags(wbFlagsList([
      10, 'Displays In Main Menu'
    ])), [
    wbEDID,
    wbDESCReq,
    wbConditions,
    wbFormIDCk(NNAM, 'Loading Screen NIF', [STAT, NULL]),
    wbFloat(SNAM, 'Initial Scale'),
    wbStruct(RNAM, 'Initial Rotation', [
      wbInteger('X', itS16),
      wbInteger('Y', itS16),
      wbInteger('Z', itS16)
    ]).SetToStr(wbVec3ToStr).IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse),
    wbStruct(ONAM, 'Rotation Offset Constraints', [
      wbInteger('Min', itS16),
      wbInteger('Max', itS16)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(' to ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbVec3(XNAM, 'Initial Translation Offset'),
    wbString(MOD2, 'Camera Path', 0, cpNormal, False)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LTEX, 'Landscape Texture', [
    wbEDID,
    wbFormIDCk(TNAM, 'Texture Set', [TXST], False, cpNormal, False),
    wbFormIDCk(MNAM, 'Material Type', [MATT, NULL], False, cpNormal, True),
    wbStruct(HNAM, 'Havok Data', [
      wbInteger('Friction', itU8),
      wbInteger('Restitution', itU8)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger(SNAM, 'Texture Specular Exponent', itU8, nil, cpNormal, True),
    wbRArrayS('Grasses', wbFormIDCk(GNAM, 'Grass', [GRAS])),
    // SSE
    IsSSE(
      wbInteger(INAM, 'Is Snow', itU32, wbBoolEnum).SetRequired,
      nil
    )
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LVLN, 'Leveled NPC', [
    wbEDID,
    wbObjectBounds,
    wbLVLD,
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(LVLG, 'Global', [GLOB]),
    wbLLCT,
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('NPC', [LVLN, NPC_]),
        wbCOED
      ]).SetSummaryMemberMaxDepth(0, 1)
        .SetSummaryMemberMaxDepth(1, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(LLCT).SetMaxCount(255),
    wbGenericModel
  ]).SetSummaryKey([6])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LVLI, 'Leveled Item', [
    wbEDID,
    wbObjectBounds,
    wbLVLD,
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count',
      {0x04} 'Use All',
      {0x08} 'Special Loot'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(LVLG, 'Global', [GLOB]),
    wbLLCT,
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('Item', [ALCH, AMMO, APPA, ARMO, BOOK, INGR, KEYM, LIGH, LVLI, MISC, SCRL, SLGM, WEAP]),
        wbCOED
      ]).SetSummaryMemberMaxDepth(0, 1)
        .SetSummaryMemberMaxDepth(1, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(LLCT).SetMaxCount(255)
  ]).SetSummaryKey([6])
    .IncludeFlag(dfSummaryMembersNoName);

   RegisterRecordDef(LVSP, 'Leveled Spell', [
    wbEDID,
    wbObjectBounds,
    wbLVLD,
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count',
      {0x04} 'Use All Spells'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbLLCT,
    wbRArrayS('Leveled List Entries',
      wbRStructSK([0], 'Leveled List Entry', [
        wbLeveledListEntry('Spell', [LVSP, SPEL])
      ]).SetSummaryMemberMaxDepth(0, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(LLCT).SetMaxCount(255)
  ]).SetSummaryKey([5])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MGEF, 'Magic Effect', [
    wbEDID,
    wbVMAD,
    wbFULL,
    wbMDOB,
    wbKeywords,
    wbStruct(DATA, 'Data', [
    {0}  wbInteger('Flags', itU32,
           wbFlags([
           {0}   'Hostile',
           {1}   'Recover',
           {2}   'Detrimental',
           {3}   'Snap to Navmesh',
           {4}   'No Hit Event',
           {5}   'Unknown 5',
           {6}   'Unknown 6',
           {7}   'Unknown 7',
           {8}   'Dispel with Keywords',
           {9}   'No Duration',
           {10}  'No Magnitude',
           {11}  'No Area',
           {12}  'FX Persist',
           {13}  'Unknown 13',
           {14}  'Gory Visuals',
           {15}  'Hide in UI',
           {16}  'Unknown 16',
           {17}  'No Recast',
           {18}  'Unknown 18',
           {19}  'Unknown 19',
           {20}  'Unknown 20',
           {21}  'Power Affects Magnitude',
           {22}  'Power Affects Duration',
           {23}  'Unknown 23',
           {24}  'No Spell Cost Contribution',
           {25}  'Unknown 25',
           {26}  'Painless',
           {27}  'No Hit Effect',
           {28}  'No Death Dispel',
           {29}  'Unknown 29',
           {30}  'Unknown 30',
           {31}  'Unknown 31'
           ])
         ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    {1}  wbFloat('Base Cost'),
    {2}  wbUnion('Assoc. Item', wbMGEFAssocItemDecider, [
         {0} wbFormIDCk('Unused', [NULL]),
         {1} wbFormIDCk('Assoc. Item', [LIGH, NULL]),
         {2} wbFormIDCk('Assoc. Item', [WEAP, ARMO, NULL]),
         {3} wbFormIDCk('Assoc. Item', [NPC_, NULL]),
         {4} wbFormIDCk('Assoc. Item', [HAZD, NULL]),
         {5} wbFormIDCk('Assoc. Item', [SPEL, NULL]),
         {6} wbFormIDCk('Assoc. Item', [RACE, NULL]),
         {7} wbFormIDCk('Assoc. Item', [ENCH, NULL]),
         {8} wbFormIDCk('Assoc. Item', [KYWD, NULL])
         ]).IncludeFlag(dfSummaryExcludeNULL),
    {3}  wbInteger('Magic Skill', itS32, ActorValueEnum),
    {4}  wbInteger('Resist Value', itS32, ActorValueEnum),
    {5}  wbInteger('Counter Effect Count', itU16),
    {6}  wbUnused(2),
    {7}  wbFormIDCk('Casting Light', [LIGH, NULL]),
    {8}  wbFloat('Taper Weight'),
    {9}  wbFormIDCk('Hit Shader', [EFSH, NULL]),
    {10} wbFormIDCk('Enchant Shader', [EFSH, NULL]),
    {11} wbInteger('Minimum Skill Level', itU32),
    {12} wbStruct('Spellmaking', [
           wbInteger('Area', itU32),
           wbFloat('Casting Time')
         ]).SetSummaryKey([0, 1])
           .IncludeFlag(dfSummaryMembersAsList)
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    {13} wbFloat('Taper Curve'),
    {14} wbFloat('Taper Duration'),
    {15} wbFloat('Second AV Weight'),
    {16} wbInteger('Archetype', itU32,
           wbEnum([
           {0}  'Value Modifier',
           {1}  'Script',
           {2}  'Dispel',
           {3}  'Cure Disease',
           {4}  'Absorb',
           {5}  'Dual Value Modifier',
           {6}  'Calm',
           {7}  'Demoralize',
           {8}  'Frenzy',
           {9}  'Disarm',
           {10} 'Command Summoned',
           {11} 'Invisibility',
           {12} 'Light',
           {13} 'Unknown 13',
           {14} 'Unknown 14',
           {15} 'Lock',
           {16} 'Open',
           {17} 'Bound Weapon',
           {18} 'Summon Creature',
           {19} 'Detect Life',
           {20} 'Telekinesis',
           {21} 'Paralysis',
           {22} 'Reanimate',
           {23} 'Soul Trap',
           {24} 'Turn Undead',
           {25} 'Guide',
           {26} 'Werewolf Feed',
           {27} 'Cure Paralysis',
           {28} 'Cure Addiction',
           {29} 'Cure Poison',
           {30} 'Concussion',
           {31} 'Value and Parts',
           {32} 'Accumulate Magnitude',
           {33} 'Stagger',
           {34} 'Peak Value Modifier',
           {35} 'Cloak',
           {36} 'Werewolf',
           {37} 'Slow Time',
           {38} 'Rally',
           {39} 'Enhance Weapon',
           {40} 'Spawn Hazard',
           {41} 'Etherealize',
           {42} 'Banish',
           {43} 'Spawn Scripted Ref',
           {44} 'Disguise',
           {45} 'Grab Actor',
           {46} 'Vampire Lord'
           ])).IncludeFlag(dfSummaryNoName),
    {17} wbActorValue,
    {18} wbFormIDCk('Projectile', [PROJ, NULL]),
    {19} wbFormIDCk('Explosion', [EXPL, NULL]),
    {20} wbInteger('Casting Type', itU32, wbCastEnum).IncludeFlag(dfSummaryNoName),
    {21} wbInteger('Delivery', itU32, wbDeliveryEnum).IncludeFlag(dfSummaryNoName),
    {22} wbInteger('Second Actor Value', itS32, ActorValueEnum),
    {23} wbFormIDCk('Casting Art', [ARTO, NULL]),
    {24} wbFormIDCk('Hit Effect Art', [ARTO, NULL]),
    {25} wbFormIDCk('Impact Data', [IPDS, NULL]),
    {26} wbFloat('Skill Usage Multiplier'),
    {27} wbStruct('Dual Casting', [
           wbFormIDCk('Art', [DUAL, NULL]),
           wbFloat('Scale')
         ]).SetSummaryKey([0, 1])
           .IncludeFlag(dfSummaryMembersAsList)
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    {28} wbFormIDCk('Enchant Art', [ARTO, NULL]),
    {29} wbFormIDCk('Hit Visuals', [RFCT, NULL]),
    {30} wbFormIDCk('Enchant Visuals', [RFCT, NULL]),
    {31} wbFormIDCk('Equip Ability', [SPEL, NULL]),
    {32} wbFormIDCk('Image Space Modifier', [IMAD, NULL]),
    {33} wbFormIDCk('Perk to Apply', [PERK, NULL]),
    {34} wbInteger('Casting Sound Level', itU32, wbSoundLevelEnum),
    {35} wbStruct('Script Effect AI', [
           wbFloat('Score'),
           wbFloat('Delay Time')
         ]).SetSummaryKey([0, 1])
           .IncludeFlag(dfSummaryMembersAsList)
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ], [0,1,16,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35]).SetSummaryKeyOnValue([16, 2, 17, 20, 21, 3, 1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbRArrayS('Counter Effects',
      wbFormIDCk(ESCE, 'Effect', [MGEF])
    ).SetCountPath('DATA\Counter Effect Count'),
    wbMagicEffectSounds,
    wbLStringKC(DNAM, 'Magic Item Description', 0, cpTranslate),
    wbConditions
  ]);

  RegisterRecordDef(MISC, 'Misc. Item',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(APPA, 'Alchemical Apparatus', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbInteger(QUAL, 'Quality', itS32, wbEnum([], [
      0, 'Novice',
      1, 'Apprentice',
      2, 'Journeyman',
      3, 'Expert',
      4, 'Master'
    ])),
    wbDESC,
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(COBJ, 'Constructible Object', [
    wbEDID,
    wbCOCT,
    wbCNTOsNoReach,
    wbConditions,
    wbFormIDCk(CNAM, 'Created Object', [ALCH,AMMO,ARMO,BOOK,INGR,KEYM,LIGH,MISC,SCRL,SLGM,WEAP]).SetRequired,
    wbFormIDCkNoReach(BNAM, 'Workbench Keyword', [KYWD]),
    wbInteger(NAM1, 'Created Object Count', itU16)
  ]).SetSummaryKey([6, 4, 2, 3, 5])
    .SetSummaryMemberPrefixSuffix(6, '(', 'x')
    .SetSummaryMemberPrefixSuffix(4, '', ')')
    .SetSummaryMemberPrefixSuffix(2, 'from (', ')')
    .SetSummaryMemberPrefixSuffix(3, 'when (', ')')
    .SetSummaryMemberPrefixSuffix(5, 'at (', ')');

  RegisterRecordDef(NPC_, 'Non-Player Character',
    wbFlags(wbFlagsList([
      10, 'Unknown 10',
      18, 'Compressed',
      19, 'Unknown 19',
      29, 'Bleedout Override'
    ]), [18]), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbStruct(ACBS, 'Configuration', [
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
        0,  'Female',
        1,  'Essential',
        2,  'Is CharGen Face Preset',
        3,  'Respawn',
        4,  'Auto-calc stats',
        5,  'Unique',
        6,  'Doesn''t affect stealth meter',
        7,  'PC Level Mult',
        8,  'Has Base Sounds',
        11, 'Protected',
        14, 'Summonable',
        16, 'Doesn''t bleed',
        18, 'Bleedout Override',
        19, 'Opposite Gender Anims',
        20, 'Simple Actor',
        21, 'looped script?',
        28, 'looped audio?',
        29, 'Is Ghost',
        31, 'Invulnerable'
        ]))
      ).SetToStr(wbACBSFlagsToStr)
       .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Magicka Offset', itS16),
      wbInteger('Stamina Offset', itS16),
      wbUnion('Level', wbACBSLevelDecider, [
        wbInteger('Level', itU16),
        wbInteger('Level Mult', itU16, wbDiv(1000, 2))
          .SetAfterLoad(wbACBSLevelMultAfterLoad)
      ]).SetAfterSet(wbACBSLevelMultAfterSet),
      wbInteger('Calc min level', itU16),
      wbInteger('Calc max level', itU16),
      wbInteger('Speed Multiplier', itU16),
      wbInteger('Disposition Base (unused)', itS16, nil, cpIgnore),
      wbInteger('Template Flags', itU16, wbTemplateFlags)
        .IncludeFlag(dfCollapsed,  clpFlags in DefineOptions.Collapse),
      wbInteger('Health Offset', itS16),
      wbInteger('Bleedout Override', itU16)
    ], cpNormal, True).SetSummaryKeyOnValue([3, 0, 8])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .SetSummaryPrefixSuffixOnValue(8, 'Template Flags: {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbRArrayS('Factions', wbFaction),
    wbFormIDCk(INAM, 'Death item', [LVLI]),
    wbFormIDCk(VTCK, 'Voice', [VTYP]),
    wbFormIDCk(TPLT, 'Template', [LVLN, NPC_]).SetToStr(wbNPCTemplateToStr),
    wbFormIDCk(RNAM, 'Race', [RACE]).SetRequired,
    wbSPCT,
    wbSPLOs,
    wbDEST,
    wbFormIDCk(WNAM, 'Skin', [ARMO], False, cpNormal, False),
    wbFormIDCk(ANAM, 'Far away model', [ARMO]),
    wbFormIDCk(ATKR, 'Attack Race', [RACE], False, cpNormal, False),
    wbRArrayS('Attacks', wbAttackData),
    wbFormIDCk(SPOR, 'Spectator override package list', [FLST], False, cpNormal, False),
    wbFormIDCk(OCOR, 'Observe dead body override package list', [FLST], False, cpNormal, False),
    wbFormIDCk(GWOR, 'Guard warn override package list', [FLST], False, cpNormal, False),
    wbFormIDCk(ECOR, 'Combat override package list', [FLST], False, cpNormal, False),
    wbInteger(PRKZ, 'Perk Count', itU32, nil, cpBenign),
    wbRArrayS('Perks',
      wbStructSK(PRKR, [0], 'Perk', [
        wbFormIDCk('Perk', [PERK]),
        wbInteger('Rank', itU8),
        wbUnused(3)
      ]).SetSummaryKeyOnValue([1])
        .SetSummaryPrefixSuffixOnValue(1, '{Rank: ', '}')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)
    ).SetCountPath(PRKZ),
    wbCOCT,
    wbCNTOs,
    wbAIDT,
    wbRArray('Packages',
      wbFormIDCk(PKID, 'Package', [PACK]).SetToStr(wbNPCPackageToStr)
    ),
    wbKeywords,
    wbFormIDCk(CNAM, 'Class', [CLAS], False, cpNormal, True),
    wbFULL,
    wbLString(SHRT, 'Short Name', 0, cpTranslate),
    wbEmpty(DATA, 'Marker', cpNormal, True),
    wbStruct(DNAM, 'Player Skills', [
      wbArray('Skill Values', wbInteger('Skill', itU8), [
        'OneHanded',
        'TwoHanded',
        'Marksman',
        'Block',
        'Smithing',
        'HeavyArmor',
        'LightArmor',
        'Pickpocket',
        'Lockpicking',
        'Sneak',
        'Alchemy',
        'Speechcraft',
        'Alteration',
        'Conjuration',
        'Destruction',
        'Illusion',
        'Restoration',
        'Enchanting'
      ]),
      wbArray('Skill Offsets', wbInteger('Skill', itU8), [
        'OneHanded',
        'TwoHanded',
        'Marksman',
        'Block',
        'Smithing',
        'HeavyArmor',
        'LightArmor',
        'Pickpocket',
        'Lockpicking',
        'Sneak',
        'Alchemy',
        'Speechcraft',
        'Alteration',
        'Conjuration',
        'Destruction',
        'Illusion',
        'Restoration',
        'Enchanting'
      ]),
      //wbByteArray('Unknown', 4),
      wbInteger('Health', itU16),
      wbInteger('Magicka', itU16),
      wbInteger('Stamina', itU16),
      wbUnused(2),
      wbFloat('Far away model distance'),
      wbInteger('Geared up weapons', itU8),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([2, 3, 4, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbRArrayS('Head Parts', wbFormIDCk(PNAM, 'Head Part', [HDPT])),
    wbFormIDCk(HCLF, 'Hair Color', [CLFM], False, cpNormal, False),
    wbFormIDCk(ZNAM, 'Combat Style', [CSTY], False, cpNormal, False),
    wbFormIDCk(GNAM, 'Gift Filter', [FLST], False, cpNormal, False),
    wbUnknown(NAM5, cpNormal, True),
    wbFloat(NAM6, 'Height', cpNormal, True),
    wbFloat(NAM7, 'Weight', cpNormal, True),
    wbInteger(NAM8, 'Sound Level', itU32, wbSoundLevelEnum, cpNormal, True),
    wbRArrayS('Sound Types',
      wbRStructSK([0], 'Sound Type', [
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
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    ).SetDontShow(wbActorSoundsDontShow),
    // When CSCR exists CSDT, CSDI, CSDC are not present
    wbFormIDCk(CSCR, 'Inherits Sounds From', [NPC_]).SetAfterSet(wbActorSoundsInheritAfterSet),
    wbFormIDCk(DOFT, 'Default outfit', [OTFT]),
    wbFormIDCk(SOFT, 'Sleeping outfit', [OTFT]),
    wbFormIDCk(DPLT, 'Default Package List', [FLST]),
    wbFormIDCk(CRIF, 'Crime faction', [FACT])
      .SetFormIDFilter(wbNPCCrimeFactionFilter)
      .SetToStr(wbNPCCrimeFactionToStr),
    wbFormIDCk(FTST, 'Head texture', [TXST]),
    wbFloatColors(QNAM, 'Texture lighting'),
    wbStruct(NAM9, 'Face morph', [
      wbFloat('Nose Long/Short'),
      wbFloat('Nose Up/Down'),
      wbFloat('Jaw Up/Down'),
      wbFloat('Jaw Narrow/Wide'),
      wbFloat('Jaw Farward/Back'),
      wbFloat('Cheeks Up/Down'),
      wbFloat('Cheeks Farward/Back'),
      wbFloat('Eyes Up/Down'),
      wbFloat('Eyes In/Out'),
      wbFloat('Brows Up/Down'),
      wbFloat('Brows In/Out'),
      wbFloat('Brows Farward/Back'),
      wbFloat('Lips Up/Down'),
      wbFloat('Lips In/Out'),
      wbFloat('Chin Narrow/Wide'),
      wbFloat('Chin Up/Down'),
      wbFloat('Chin Underbite/Overbite'),
      wbFloat('Eyes Farward/Back'),
      wbFloat('VampireMorph')
    ], cpNormal, False).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18])
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(NAMA, 'Face parts', [
      wbInteger('Nose', itU32),
      wbInteger('Unknown', itS32),
      wbInteger('Eyes', itU32),
      wbInteger('Mouth', itU32)
    ]).SetSummaryKeyOnValue([0, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbRArrayS('Tint Layers',
      wbRStructSK([0], 'Layer', [
        wbInteger(TINI, 'Tint Index', itU16, wbTintLayerToStr, wbStrToInt),
        wbByteRGBA(TINC, 'Tint Color'),
        wbInteger(TINV, 'Interpolation Value', itU32, wbDiv(100)),
        wbInteger(TIAS, 'Preset', itS16)
      ]))
  ]).SetAfterLoad(wbActorSoundsAfterLoad)
    .SetAfterSet(wbActorSoundsAfterSet);

  wbPKDTInterruptFlags :=
    wbFlags(wbSparseFlags([
    0, 'Hellos to player',
    1, 'Random conversations',
    2, 'Observe combat behavior',
    3, 'Greet corpse behavior',
    4, 'Reaction to player actions',
    5, 'Friendly fire comments',
    6, 'Aggro Radius Behavior',
    7, 'Allow Idle Chatter',
    9, 'World Interactions'
  ], False, 10), True);

  var wbPRCB :=
    wbStruct(PRCB, 'Root', [
      wbInteger('Branch Count', itU32, nil, cpBenign),
      wbInteger('Flags', itU32,
        wbFlags([
        {0} 'Repeat when Complete',
        {1} 'Run Until All Children Complete'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  var wbPFOR :=
    wbStruct(PFOR, 'Flags Override', [
      wbInteger('Set General Flags', itU32, wbPackageFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Clear General Flags', itU32, wbPackageFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Set Interrupt Flags', itU16, wbPKDTInterruptFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Clear Interrupt Flags', itU16, wbPKDTInterruptFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(0, 'Set General {', '}')
      .SetSummaryPrefixSuffixOnValue(1, 'Clear General {', '}')
      .SetSummaryPrefixSuffixOnValue(2, 'Set Interrupt {', '}')
      .SetSummaryPrefixSuffixOnValue(3, 'Clear Interrupt {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  var wbPFO2 :=
    wbStruct(PFO2, 'Flags Override', [
      wbInteger('Set General Flags', itU32, wbPackageFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Clear General Flags', itU32, wbPackageFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Set Interrupt Flags', itU16, wbPKDTInterruptFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Clear Interrupt Flags', itU16, wbPKDTInterruptFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Preferred Speed Override', itU8,
        wbEnum([
        {0} 'Walk',
        {1} 'Jog',
        {2} 'Run',
        {3} 'Fast Walk'
        ])),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .SetSummaryPrefixSuffixOnValue(0, 'Set General {', '}')
      .SetSummaryPrefixSuffixOnValue(1, 'Clear General {', '}')
      .SetSummaryPrefixSuffixOnValue(2, 'Set Interrupt {', '}')
      .SetSummaryPrefixSuffixOnValue(3, 'Clear Interrupt {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  RegisterRecordDef(PACK, 'Package', [
    wbEDID,
    wbVMADFragmentedPACK,
    wbStruct(PKDT, 'Pack Data', [
      wbInteger('General Flags', itU32, wbPackageFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU8,
        wbEnum ([], [
        18, 'Package',
        19, 'Package Template'
        ])).IncludeFlag(dfSummaryNoName).SetDefaultNativeValue(18),
      wbInteger('Interrupt Override', itU8,
        wbEnum([
        {0} 'None',
        {1} 'Spectator',
        {2} 'ObserveDead',
        {3} 'GuardWarn',
        {4} 'Combat'
      ])),
      wbInteger('Preferred Speed', itU8,
        wbEnum([
        {0} 'Walk',
        {1} 'Jog',
        {2} 'Run',
        {3} 'Fast Walk'
        ])).SetDefaultNativeValue(2),
      wbUnknown(1),
      wbInteger('Interrupt Flags', itU16, wbPKDTInterruptFlags)
        .SetDefaultNativeValue(365)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnknown(2)
    ]).SetSummaryKeyOnValue([1, 3, 2, 0, 5])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .SetSummaryPrefixSuffixOnValue(5, 'Interrupt {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbStruct(PSDT, 'Schedule', [
      wbInteger('Month', itS8,
        wbPackagePSDTMonthValueToStr,
        wbPackagePSDTMonthValueToInt
      ).SetDefaultEditValue('Any'),
      wbInteger('Day Of Week', itS8, wbPackageScheduleDayOfWeekEnum).SetDefaultNativeValue(-1),
      wbInteger('Date', itS8, wbPackageScheduleDayOfMonthEnum)
        .SetAfterLoad(wbPACKDateAfterLoad)
        .SetAfterSet(wbPACKDateAfterSet),
      wbInteger('Hour', itS8, wbPackageScheduleHoursEnum).SetDefaultNativeValue(-1),
      wbInteger('Minute', itS8, wbPackageScheduleMinutesEnum).SetDefaultNativeValue(-1),
      wbUnused(3),
      wbInteger('Duration (Hours)', itU32, wbDiv(60, 4))
    ], cpNormal, True).SetToStr(wbPACKScheduleToStr)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbConditions,
    wbIdleAnimation,
    wbFormIDCk(CNAM, 'Combat Style', [CSTY]),
    wbFormIDCk(QNAM, 'Owner Quest', [QUST]),
    wbStruct(PKCU, 'Counter', [
      wbInteger('Data Input Count', itU32),
      wbFormIDCk('Package Template', [PACK, NULL]).SetFormIDFilter(wbPACKTemplateFilter).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Version Counter (autoincremented)', itU32)
    ]).SetSummaryMemberMaxDepthOnValue(0, 1)
      .SetSummaryMemberMaxDepthOnValue(2, 1)
      .SetSummaryKeyOnValue([1, 0, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
      .SetRequired,
    wbRStruct('Package Data', [
      wbRArray('Data Input Values',
        wbRStruct('Value', [
          wbString(ANAM, 'Type')
            .SetFormaterOnValue(wbPACKDataInputTypeEnum)
            .SetAfterSet(wbPACKDataInputTypeAfterSet),
          wbRUnion('Data', wbPACKDataInputValueDecider, [
          {0} wbUnion(CNAM, 'Value', wbPubPackCNAMDecider, [
              {0} wbUnknown,
              {1} wbInteger('Bool', itU8, wbBoolEnum).AddOverlay(wbReadAs(wbReadAnyBit)).SetAfterLoad(wbPACKDataBoolAfterLoad),
              {2} wbInteger('Integer', itU32),
              {3} wbFloat('Float')
              ]).IncludeFlagOnValue(dfUnionStaticResolve),
          {1} wbPDTO,
          {2} wbPLDT,
          {3} wbStruct(PTDA, 'Target', [
                wbInteger('Type', itS32,
                  wbEnum([
                  {0} 'Specific Reference',
                  {1} 'Object ID',
                  {2} 'Object Type',
                  {3} 'Linked Reference',
                  {4} 'Ref Alias',
                  {5} 'Unknown 5',
                  {6} 'Self'
                  ])).SetDefaultNativeValue(2),
                wbUnion('Target', wbTypeDecider, [
                {0} wbFormIDCkNoReach('Reference', [ACHR, PARW, PBAR, PBEA, PCON, PFLA, PGRE, PHZD, PLYR, PMIS, REFR], True),
                {1} wbFormIDCkNoReach('Object ID', [ACTI, ALCH, AMMO, ARMO, BOOK, CONT, DOOR, FACT, FLST, FLOR, FURN, IDLM, INGR, KEYM, LIGH, MISC, MSTT, NPC_, PROJ, SCRL, SHOU, SLGM, SOUN, SPEL, STAT, TXST, WEAP]),
                {2} wbInteger('Object Type', itU32, wbObjectTypeEnum),
                {3} wbFormID('Reference'),
                {4} wbInteger('Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
                {5} wbByteArray('Unknown', 4, cpIgnore),
                {6} wbByteArray('Unknown', 4, cpIgnore).SetToStr(wbNothingWithout([]))
                ]).IncludeFlag(dfSummaryExcludeEmpty),
                wbInteger('Count / Distance', itS32).IncludeFlag(dfSummaryExcludeEmpty)
              ]).SetSummaryKeyOnValue([0, 1, 2])
                .SetSummaryPrefixSuffixOnValue(2, '(count / distance ', ')')
                .SetSummaryDelimiterOnValue(' ')
                .IncludeFlagOnValue(dfSummaryMembersNoName)
                .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
          {4} wbFormIDCK(TPIC, 'Dialogue Topic', [DIAL])
          ]).IncludeFlag(dfAllowAnyMember).SetRequired
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(1, ': ', '')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)).IncludeFlag(dfNoMove),
      wbRArray('Indexes',
        wbInteger(UNAM, 'Index', itU8).SetToStr(wbPACKDataInputIndexToStr)
      ).IncludeFlag(dfNoMove)
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName),
    wbInteger(XNAM, 'Next Index', itU8).SetRequired,
    wbRStruct('Procedure Tree', [
      wbString(ANAM, 'Branch Type')
        .SetFormaterOnValue(wbPACKProcedureTreeTypeEnum)
        .SetDefaultEditValue('Procedure')
        .SetAfterSet(wbPACKProcedureTreeTypeAfterSet),
      wbCITCReq,
      wbConditions,
      wbRUnion('Branch Data', wbPACKProcedureTreeBranchDecider, [
      {0} wbRStruct('Branch Data', [
            wbPRCB.SetRequired,
            wbRArray('Branches',
              wbRRecursive('Branch', 4)
            ).SetCountPath('PRCB\[0]', True)
          ]).SetSummaryKey([0])
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
      {1} wbRStruct('Branch Data', [
            wbPRCB.SetRequired,
            wbRArray('Branches',
              wbRRecursive('Branch', 4)
            ).SetCountPath('PRCB\[0]', True),
            wbRUnion('Flags Override', wbPACKProcedureTreePFODecider, [
            {0} wbPFOR.SetIsRemovable(wbPACKProcedureTreePFOIsRemovable),
            {1} wbPFO2.SetIsRemovable(wbPACKProcedureTreePFOIsRemovable)
            ]).IncludeFlag(dfAllowAnyMember).SetDontShow(wbPACKFlagOverridesDontShow)
          ]).SetSummaryKey([0, 2])
            .SetSummaryMemberPrefixSuffix(2, 'Override (', ')')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
      {2} wbRStruct('Branch Data', [
            wbString(PNAM, 'Procedure Type'),
            wbInteger(FNAM, 'Success Completes Package', itU32, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
            wbRArray('Data Input Indexes',
              wbInteger(PKC2, 'Index', itU8).SetToStr(wbPACKDataInputIndexToStr)
            ).SetSummaryName('Indexes'),
            wbRUnion('Flags Override', wbPACKProcedureTreePFODecider, [
            {0} wbPFOR.SetIsRemovable(wbPACKProcedureTreePFOIsRemovable),
            {1} wbPFO2.SetIsRemovable(wbPACKProcedureTreePFOIsRemovable)
            ]).IncludeFlag(dfAllowAnyMember)
          ]).SetSummaryKey([0, 2, 1, 3])
            .SetSummaryMemberPrefixSuffix(2, '(inputs ', ')')
            .SetSummaryMemberPrefixSuffix(1, '{Success Completes Package: ', '}')
            .SetSummaryMemberPrefixSuffix(3, 'Override (', ')')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
      ]).IncludeFlag(dfAllowAnyMember)
    ]).SetSummaryKey([0, 3, 2])
      .SetSummaryMemberPrefixSuffix(0, '', ':')
      .SetSummaryMemberPrefixSuffix(2, 'Conditions: [', ']')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .SetDontShow(wbPACKTemplateDontShow),
    wbRArray('Data Inputs',
      wbRStruct('Data Input', [
        wbInteger(UNAM, 'Index', itU8),
        wbString(BNAM, 'Name'),
        wbInteger(PNAM, 'Public', itU32, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty)
      ]).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, '[', ']')
        .SetSummaryMemberPrefixSuffix(2, '{Public: ', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
    ).SetDontShow(wbPACKTemplateDontShow),
    wbRStruct('OnBegin', [
      wbEmpty(POBA, 'OnBegin Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      {>>> BEGIN leftover from earlier CK versions <<<}
      wbRStruct('Unused', [
        wbUnused(SCHR, 0),
        wbUnused(SCTX, 0),
        wbUnused(QNAM, 0),
        wbUnused(TNAM, 0)
      ]).IncludeFlag(dfInternalEditOnly)
        .SetDontShow(wbNeverShow),
      {>>> END leftover from earlier CK versions <<<}
      wbPDTO.IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
      .SetRequired,
    wbRStruct('OnEnd', [
      wbEmpty(POEA, 'OnEnd Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      {>>> BEGIN leftover from earlier CK versions <<<}
      wbRStruct('Unused', [
        wbUnused(SCHR, 0),
        wbUnused(SCTX, 0),
        wbUnused(QNAM, 0),
        wbUnused(TNAM, 0)
      ]).IncludeFlag(dfInternalEditOnly)
        .SetDontShow(wbNeverShow),
      {>>> END leftover from earlier CK versions <<<}
      wbPDTO.IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
      .SetRequired,
    wbRStruct('OnChange', [
      wbEmpty(POCA, 'OnChange Marker').SetRequired,
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).SetRequired,
      {>>> BEGIN leftover from earlier CK versions <<<}
      wbRStruct('Unused', [
        wbUnused(SCHR, 0),
        wbUnused(SCDA, 0),
        wbUnused(SCTX, 0),
        wbUnused(QNAM, 0),
        wbUnused(TNAM, 0)
      ]).IncludeFlag(dfInternalEditOnly)
        .SetDontShow(wbNeverShow),
      {>>> END leftover from earlier CK versions <<<}
      wbPDTO.IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([1, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([8, 11, 4])
    .SetSummaryMemberPrefixSuffix(4, 'if ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(QUST, 'Quest', [
    wbEDID,
    wbVMADFragmentedQUST,
    wbFULL,
    wbStruct(DNAM, 'General', [
      wbInteger('Flags', itU16,
        wbFlags([
        {0}  'Start Game Enabled',
        {1}  'Completed',
        {2}  'Add Idle topic to Hello',
        {3}  'Allow repeated stages',
        {4}  'Starts Enabled',
        {5}  'Displayed In HUD',
        {6}  'Failed',
        {7}  'Stage Wait',
        {8}  'Run Once',
        {9}  'Exclude from dialogue export',
        {10} 'Warn on alias fill failure',
        {11} 'Active',
        {12} 'Repeats Conditions',
        {13} 'Keep Instance',
        {14} 'Want Dormant',
        {15} 'Has Dialogue Data'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Priority', itU8),
      wbInteger('Form Version', itU8, nil, cpIgnore),
      wbByteArray('Unknown', 4),
      wbInteger('Type', itU32, wbQuestTypeEnum)
    ]).SetSummaryKeyOnValue([4, 1, 2, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(ENAM, 'Event', itU32, wbQuestEventEnum).SetToStr(wbQUSTEventToStr),
    wbRArray('Text Display Globals', wbFormIDCk(QTGL, 'Global', [GLOB])),
    wbString(FLTR, 'Object Window Filter', 0, cpTranslate),
    wbRStruct('Quest Dialogue Conditions', [wbConditions]).SetSummaryKey([0])
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
    wbEmpty(NEXT, 'Marker').SetRequired,
    wbRStruct('Story Manager Conditions', [wbConditions]).SetSummaryKey([0])
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
    wbRArrayS('Stages',
      wbRStructSK([0], 'Stage', [
        wbStructSK(INDX, [0], 'Stage Index', [
          wbInteger('Stage Index', itU16),
          wbInteger('Flags', itU8,
            wbFlags([
            {0} 'Unknown 0',
            {1} 'Start Up Stage',
            {2} 'Shut Down Stage',
            {3} 'Keep Instance Data From Here On'
            ])
          ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbUnused(1)
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '{', '}')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        wbRArray('Log Entries',
          wbRStruct('Log Entry', [
            wbInteger(QSDT, 'Stage Flags', itU8,
              wbFlags([
              {0} 'Complete Quest',
              {1} 'Fail Quest'
              ])
            ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbConditions,
            wbLStringKC(CNAM, 'Log Entry', 0, cpTranslate),
            wbFormIDCk(NAM0, 'Next Quest', [QUST]).IncludeFlag(dfSummaryExcludeNULL),
            {>>> BEGIN leftover from earlier CK versions <<<}
            wbRStruct('Unused', [
              wbUnused(SCHR, 0),
              wbUnused(SCTX, 0),
              wbUnused(QNAM, 0)
            ]).IncludeFlag(dfInternalEditOnly)
              .SetDontShow(wbNeverShow)
            {>>> END leftover from earlier CK versions <<<}
          ]).SetSummaryKey([2, 0, 1, 3])
            .SetSummaryMemberPrefixSuffix(3, 'Next Quest: ', '')
            .SetSummaryMemberPrefixSuffix(0, 'Flags: {', '}')
            .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpQuestLog in DefineOptions.Collapse))
      ]).SetSummaryKey([1])
        .SetSummaryMemberPrefixSuffix(0, '[', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpQuestStage in DefineOptions.Collapse)),
    wbRArrayS('Objectives',
      wbRStructSK([0], 'Objective', [
        wbInteger(QOBJ, 'Objective Index', itU16),
        wbInteger(FNAM, 'ORed With Previous', itU32, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
        wbLStringKC(NNAM, 'Display Text', 0, cpTranslate).SetRequired,
        wbRArray('Targets',
          wbRStruct('Target', [
            wbStruct(QSTA, 'Target', [
              wbInteger('Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
              wbInteger('Compass Marker Ignores Locks', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
              wbUnused(3)
            ]).SetSummaryKeyOnValue([0, 1])
              .SetSummaryPrefixSuffixOnValue(0, 'Alias[', ']')
              .SetSummaryPrefixSuffixOnValue(1, '{Compass Marker Ignores Locks: ', '}')
              .SetSummaryDelimiterOnValue(' ')
              .IncludeFlagOnValue(dfSummaryMembersNoName),
            wbConditions
          ]).SetSummaryKey([0,1])
            .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpQuestObjectiveTarget in DefineOptions.Collapse))
    ]).SetSummaryKey([0, 2, 1, 3])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryMemberPrefixSuffix(1, '{ORed With Previous: ', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpQuestObjective in DefineOptions.Collapse)),
    wbInteger(ANAM, 'Next Alias ID', itU32).SetToStr(wbQUSTNextAliasIDToStr).SetRequired,
    wbRArray('Aliases',
      wbRUnion('', [
      {0} wbRStructSK([0], 'Reference Alias', [
            wbInteger(ALST, 'Alias ID', itU32).SetRequired,
            wbString(ALID, 'Alias Name').SetRequired,
            wbInteger(FNAM, 'Flags', itU32,
              wbFlags([
              {0}  'Reserves Reference',
              {1}  'Optional',
              {2}  'Quest Object',
              {3}  'Allow Reuse in Quest',
              {4}  'Allow Dead',
              {5}  'Matching Ref - In Loaded Area',
              {6}  'Essential',
              {7}  'Allow Disabled',
              {8}  'Stores Text',
              {9}  'Allow Reserved',
              {10} 'Protected',
              {11} 'Forced By Aliases',
              {12} 'Allow Destroyed',
              {13} 'Matching Ref - Closest',
              {14} 'Uses Stored Text',
              {15} 'Initially Disabled',
              {16} '',
              {17} 'Clear Names When Removed'
              ])
            ).SetRequired
             .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger(ALFI, 'Force Into Alias When Filled', itS32, wbQuestAliasToStr, wbAliasToInt),
            wbRUnion('Fill Type', [
            {0} wbRStruct('Specific Reference', [
                  wbFormIDCk(ALFR, 'Reference', [ACHR,PARW,PBAR,PBAR,PCON,PFLA,PGRE,PHZD,PLYR,PMIS,REFR], True)
                ]).SetSummaryKey([0])
                  .SetSummaryDelimiter(' ')
                  .IncludeFlag(dfSummaryMembersNoName)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {1} wbRStruct('Unique Actor', [
                  wbFormIDCk(ALUA, 'Actor', [NPC_])
                    .SetFormIDFilter(wbQUSTUniqueActorFilter)
                    .SetToStr(wbQUSTUniqueActorToStr)
                ]).SetSummaryKey([0])
                  .SetSummaryDelimiter(' ')
                  .IncludeFlag(dfSummaryMembersNoName)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {2} wbRStruct('Location Alias Reference', [
                  wbInteger(ALFA, 'Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
                  wbFormIDCk(ALRT, 'Ref Type', [LCRT])
                ]).SetSummaryKey([0, 1])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {3} wbRStruct('External Alias Reference', [
                  wbFormIDCk(ALEQ, 'Quest', [QUST]),
                  wbInteger(ALEA, 'Alias', itS32, wbQuestExternalAliasToStr, wbAliasToInt)
                ]).SetSummaryKey([0, 1])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {4} wbRStruct('Create Reference to Object', [
                  wbFormID(ALCO, 'Object'),
                  wbStruct(ALCA, 'Alias', [
                    wbInteger('Alias', itS16, wbQuestAliasToStr, wbAliasToInt),
                    wbInteger('Create', itU16,
                      wbEnum([] ,[
                      $0000, 'At',
                      $8000, 'In'
                      ])).IncludeFlag(dfSummaryNoName)
                  ]).SetSummaryKeyOnValue([1, 0])
                    .IncludeFlagOnValue(dfSummaryMembersAsList)
                    .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)
                    .IncludeFlag(dfSummaryNoName),
                  wbInteger(ALCL, 'Level', itU32,
                    wbEnum([
                    {0} 'Easy',
                    {1} 'Medium',
                    {2} 'Hard',
                    {3} 'Very Hard',
                    {4} 'None'
                    ]))
                ]).SetSummaryKey([0, 1, 2])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {5} wbRStruct('Find Matching Reference', [
                  wbRUnion('Match Type', [
                    wbRStruct('Near Alias', [
                      wbInteger(ALNA, 'Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
                      wbInteger(ALNT, 'Near Type', itU32,
                        wbEnum([
                        {0} 'Linked Ref Child'
                        ]))
                    ]).SetSummaryKey([1, 0])
                      .IncludeFlag(dfSummaryMembersAsList)
                      .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
                    wbRStruct('From Event', [
                      wbInteger(ALFE, 'Event', itU32, wbQuestEventEnum),
                      wbInteger(ALFD, 'Data', itU32, gdEventMemberEnum)
                    ]).SetSummaryKey([0, 1])
                      .IncludeFlag(dfSummaryMembersAsList)
                      .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)
                  ]).IncludeFlag(dfUnionStaticResolve)
                ]).SetSummaryKey([0])
                  .SetSummaryDelimiter(' ')
                  .IncludeFlag(dfSummaryMembersNoName)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)
                  .IncludeFlag(dfStructFirstNotRequired)
            ]).IncludeFlag(dfUnionStaticResolve),
            wbRStruct('Match Conditions', [
              wbConditions
            ]).SetSummaryKey([0])
              .IncludeFlag(dfSummaryMembersNoName)
              .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
            wbKeywords,
            wbCOCT,
            wbCNTOs,
            wbFormIDCk(SPOR, 'Spectator override package list', [FLST]),
            wbFormIDCk(OCOR, 'Observe dead body override package list', [FLST]),
            wbFormIDCk(GWOR, 'Guard warn override package list', [FLST]),
            wbFormIDCk(ECOR, 'Combat override package list', [FLST]),
            wbFormIDCk(ALDN, 'Display Name', [MESG]),
            wbRArray('Alias Spells', wbFormIDCk(ALSP, 'Spell', [SPEL])),
            wbRArray('Alias Factions', wbFormIDCk(ALFC, 'Faction', [FACT])),
            wbRArray('Alias Package Data', wbFormIDCk(ALPC, 'Package', [PACK])).SetSummaryName('Packages'),
            wbFormIDCk(VTCK, 'Voice Types', [FLST,NPC_,NULL]),
            wbEmpty(ALED, 'Alias End').SetRequired
          ]).SetSummaryKey([1, 4, 2, 5])
            .SetSummaryDelimiter(' ')
            .SetSummaryMemberPrefixSuffix(0, 'Ref [', ']')
            .SetSummaryMemberPrefixSuffix(4, '= ', '')
            .SetSummaryMemberPrefixSuffix(5, 'Conditions: [', ']')
            .SetSummaryMemberPrefixSuffix(1, '', '')
            .SetSummaryMemberPrefixSuffix(2, '{', '}')
            .SetToStr(wbQUSTAliasToStr)
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
      {1} wbRStructSK([0], 'Location Alias', [
            wbInteger(ALLS, 'Alias ID', itU32).SetRequired,
            wbString(ALID, 'Alias Name').SetRequired,
            wbInteger(FNAM, 'Flags', itU32,
              wbFlags(wbSparseFlags([
              0,  'Reserves Location',
              1,  'Optional',
              3,  'Allow Reuse in Quest',
              8,  'Stores Text',
              9,  'Allow Reserved',
              11, 'Forced by Aliases',
              16, 'Allow Cleared'
              ]))
            ).SetRequired
             .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger(ALFI, 'Force Into Alias When Filled', itS32, wbQuestAliasToStr, wbAliasToInt),
            wbRUnion('Fill Type', [
            {0} wbRStruct('Specific Location', [
                  wbFormIDCk(ALFL, 'Location', [LCTN])
                ]).SetSummaryKey([0])
                  .SetSummaryDelimiter(' ')
                  .IncludeFlag(dfSummaryMembersNoName)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {1} wbRStruct('Reference Alias Location', [
                  wbInteger(ALFA, 'Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
                  wbFormIDCk(KNAM, 'Keyword', [KYWD])
                ]).SetSummaryKey([0, 1])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {2} wbRStruct('External Alias Location', [
                  wbFormIDCk(ALEQ, 'Quest', [QUST]),
                  wbInteger(ALEA, 'Alias', itS32, wbQuestExternalAliasToStr, wbAliasToInt)
                ]).SetSummaryKey([0, 1])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {3} wbRStruct('Find Matching Location', [
                  wbInteger(ALFE, 'From Event', itU32, wbQuestEventEnum),
                  wbInteger(ALFD, 'Event Data', itU32, gdEventMemberEnum)
                ]).SetSummaryKey([0, 1])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)
            ]).IncludeFlag(dfUnionStaticResolve),
            wbRStruct('Match Conditions', [wbConditions]).SetSummaryKey([0])
              .IncludeFlag(dfSummaryMembersNoName)
              .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
            wbFormIDCk(ALDN, 'Display Name', [MESG]),
            wbEmpty(ALED, 'Alias End').SetRequired
          ]).SetSummaryKey([1, 4, 2, 5])
            .SetSummaryDelimiter(' ')
            .SetSummaryMemberPrefixSuffix(0, 'Loc [', ']')
            .SetSummaryMemberPrefixSuffix(4, '= ', '')
            .SetSummaryMemberPrefixSuffix(5, 'Conditions: [', ']')
            .SetSummaryMemberPrefixSuffix(1, '', '')
            .SetSummaryMemberPrefixSuffix(2, '{', '}')
            .SetToStr(wbQUSTAliasToStr)
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)
      ]).IncludeFlag(dfUnionStaticResolve))
     .SetAfterAdd(wbQUSTAliasAfterAdd)
     .SetAfterSet(wbQUSTAliasesAfterSet),
    wbString(NNAM, 'Description'),
    wbRArray('Targets',
      wbRStruct('Target', [
        wbStruct(QSTA, 'Target', [
          wbFormIDCkNoReach('Target', [ACHR,PARW,PBAR,PBEA,PFLA,PGRE,PHZD,PMIS,REFR], True),
          wbInteger('Compass Marker Ignores Locks', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
          wbUnknown(3)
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
  ]);

  wbNoseMorphFlags := wbInteger('Nose Morph Flags', itU32, wbFlags([
    {0x00000001}'NoseType0',
    {0x00000002}'NoseType1',
    {0x00000004}'NoseType2',
    {0x00000008}'NoseType3',
    {0x00000010}'NoseType4',
    {0x00000020}'NoseType5',
    {0x00000040}'NoseType6',
    {0x00000080}'NoseType7',
    {0x00000100}'NoseType8',
    {0x00000200}'NoseType9',
    {0x00000400}'NoseType10',
    {0x00000800}'NoseType11',
    {0x00001000}'NoseType12',
    {0x00002000}'NoseType13',
    {0x00004000}'NoseType14',
    {0x00008000}'NoseType15',
    {0x00010000}'NoseType16',
    {0x00020000}'NoseType17',
    {0x00040000}'NoseType18',
    {0x00080000}'NoseType19',
    {0x00100000}'NoseType20',
    {0x00200000}'NoseType21',
    {0x00400000}'NoseType22',
    {0x00800000}'NoseType23',
    {0x01000000}'NoseType24',
    {0x02000000}'NoseType25',
    {0x04000000}'NoseType26',
    {0x08000000}'NoseType27',
    {0x10000000}'NoseType28',
    {0x20000000}'NoseType29',
    {0x40000000}'NoseType30',
    {0x80000000}'NoseType31'
  ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbBrowMorphFlags := wbInteger('Brow Morph Flags', itU32, wbFlags([
    {0x00000001}'BrowType0',
    {0x00000002}'BrowType1',
    {0x00000004}'BrowType2',
    {0x00000008}'BrowType3',
    {0x00000010}'BrowType4',
    {0x00000020}'BrowType5',
    {0x00000040}'BrowType6',
    {0x00000080}'BrowType7',
    {0x00000100}'BrowType8',
    {0x00000200}'BrowType9',
    {0x00000400}'BrowType10',
    {0x00000800}'BrowType11',
    {0x00001000}'BrowType12',
    {0x00002000}'BrowType13',
    {0x00004000}'BrowType14',
    {0x00008000}'BrowType15',
    {0x00010000}'BrowType16',
    {0x00020000}'BrowType17',
    {0x00040000}'BrowType18',
    {0x00080000}'BrowType19',
    {0x00100000}'BrowType20'
  ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbEyesMorphFlags01 := wbInteger('Eye Morph Flags 1', itU32, wbFlags([
    {0x00000001}'EyesType0',
    {0x00000002}'EyesType1',
    {0x00000004}'EyesType2',
    {0x00000008}'EyesType3',
    {0x00000010}'EyesType4',
    {0x00000020}'EyesType5',
    {0x00000040}'EyesType6',
    {0x00000080}'EyesType7',
    {0x00000100}'EyesType8',
    {0x00000200}'EyesType9',
    {0x00000400}'EyesType10',
    {0x00000800}'EyesType11',
    {0x00001000}'EyesType12',
    {0x00002000}'EyesType13',
    {0x00004000}'EyesType14',
    {0x00008000}'EyesType15',
    {0x00010000}'EyesType16',
    {0x00020000}'EyesType17',
    {0x00040000}'EyesType18',
    {0x00080000}'EyesType19',
    {0x00100000}'EyesType20',
    {0x00200000}'EyesType21',
    {0x00400000}'EyesType22',
    {0x00800000}'EyesType23',
    {0x01000000}'EyesType24',
    {0x02000000}'EyesType25',
    {0x04000000}'EyesType26',
    {0x08000000}'EyesType27',
    {0x10000000}'EyesType28',
    {0x20000000}'EyesType29',
    {0x40000000}'EyesType30',
    {0x80000000}'EyesType31'
  ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbEyesMorphFlags02 := wbInteger('Eye Morph Flags 2', itU8, wbFlags([
    {0x00000001}'EyesType32',
    {0x00000002}'EyesType33',
    {0x00000004}'EyesType34',
    {0x00000008}'EyesType35',
    {0x00000010}'EyesType36',
    {0x00000020}'EyesType37',
    {0x00000040}'EyesType38'
  ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbLipMorphFlags := wbInteger('Lip Morph Flags', itU32, wbFlags([
    {0x00000001}'LipType0',
    {0x00000002}'LipType1',
    {0x00000004}'LipType2',
    {0x00000008}'LipType3',
    {0x00000010}'LipType4',
    {0x00000020}'LipType5',
    {0x00000040}'LipType6',
    {0x00000080}'LipType7',
    {0x00000100}'LipType8',
    {0x00000200}'LipType9',
    {0x00000400}'LipType10',
    {0x00000800}'LipType11',
    {0x00001000}'LipType12',
    {0x00002000}'LipType13',
    {0x00004000}'LipType14',
    {0x00008000}'LipType15',
    {0x00010000}'LipType16',
    {0x00020000}'LipType17',
    {0x00040000}'LipType18',
    {0x00080000}'LipType19',
    {0x00100000}'LipType20',
    {0x00200000}'LipType21',
    {0x00400000}'LipType22',
    {0x00800000}'LipType23',
    {0x01000000}'LipType24',
    {0x02000000}'LipType25',
    {0x04000000}'LipType26',
    {0x08000000}'LipType27',
    {0x10000000}'LipType28',
    {0x20000000}'LipType29',
    {0x40000000}'LipType30',
    {0x80000000}'LipType31'
  ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbTintMaskTypeEnum := wbEnum([
    'None',
    'Lip Color',
    'Cheek Color',
    'Eyeliner',
    'EyeSocket Upper',
    'EyeSocket Lower',
    'Skin Tone',
    'Paint',
    'Laugh Lines',
    'Cheek Color Lower',
    'Nose',
    'Chin',
    'Neck',
    'Forehead',
    'Dirt',
    'Unknown 16'
  ]);

  wbTints := wbRArray('Tint Masks', wbRStruct('Tint Assets', [
    wbRStruct('Tint Layer', [
      wbInteger(TINI, 'Index', itU16),
      wbString(TINT, 'File Name'),
      {>>> When set to None TINP does not exist Needs routine to add when
      changing the Mask Type <<<}
      wbInteger(TINP, 'Mask Type', itU16, wbTintMaskTypeEnum),
      wbFormIDCk(TIND, 'Preset Default', [CLFM, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKey([0, 2, 1, 3])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryMemberPrefixSuffix(1, '(', ')')
      .SetSummaryMemberPrefixSuffix(3, 'default ', '')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbRArray('Presets', wbRStruct('Preset', [
      wbFormIDCk(TINC, 'Color', [CLFM, NULL]),
      wbFloat(TINV, 'Default Value'),
      wbInteger(TIRS, 'Index', itU16)
    ]).SetSummaryKey([2, 0, 1])
      .SetSummaryMemberPrefixSuffix(2, '[', ']')
      .SetSummaryMemberPrefixSuffix(1, 'Default Value ', '')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
  ]).SetSummaryKey([0])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName));

  wbRACE_DATAFlags01 := wbInteger('Flags', itU32, wbFlags([
    {0x00000001}'Playable',
    {0x00000002}'FaceGen Head',
    {0x00000004}'Child',
    {0x00000008}'Tilt Front/Back',
    {0x00000010}'Tilt Left/Right',
    {0x00000020}'No Shadow',
    {0x00000040}'Swims',
    {0x00000080}'Flies',
    {0x00000100}'Walks',
    {0x00000200}'Immobile',
    {0x00000400}'Not Pushable',
    {0x00000800}'No Combat In Water',
    {0x00001000}'No Rotating to Head-Track',
    {0x00002000}'Don''t Show Blood Spray',
    {0x00004000}'Don''t Show Blood Decal',
    {0x00008000}'Uses Head Track Anims',
    {0x00010000}'Spells Align w/Magic Node',
    {0x00020000}'Use World Raycasts For FootIK',
    {0x00040000}'Allow Ragdoll Collision',
    {0x00080000}'Regen HP In Combat',
    {0x00100000}'Can''t Open Doors',
    {0x00200000}'Allow PC Dialogue',
    {0x00400000}'No Knockdowns',
    {0x00800000}'Allow Pickpocket',
    {0x01000000}'Always Use Proxy Controller',
    {0x02000000}'Don''t Show Weapon Blood',
    {0x04000000}'Overlay Head Part List', {>>>Only one can be active<<<}
    {0x08000000}'Override Head Part List', {>>>Only one can be active<<<}
    {0x10000000}'Can Pickup Items',
    {0x20000000}'Allow Multiple Membrane Shaders',
    {0x40000000}'Can Dual Wield',
    {0x80000000}'Avoids Roads'
  ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbPhonemeTargets := wbStruct(PHWT, 'Phoneme Target Weight', [
    wbFloat('Aah / LipBigAah'),
    wbFloat('BigAah / LipDST'),
    wbFloat('BMP / LipEee'),
    wbFloat('ChJsh / LipFV'),
    wbFloat('DST / LipK'),
    wbFloat('Eee / LipL'),
    wbFloat('Eh / LipR'),
    wbFloat('FV / LipTh'),
    wbFloat('I'),
    wbFloat('K'),
    wbFloat('N'),
    wbFloat('Oh'),
    wbFloat('OohQ'),
    wbFloat('R'),
    wbFloat('TH'),
    wbFloat('W')
  ]).SetOptionalFrom(8);

  wbPHWT := wbRStruct('FaceFX Phonemes', [
    wbRStruct('IY', [wbPhonemeTargets]),
    wbRStruct('IH', [wbPhonemeTargets]),
    wbRStruct('EH', [wbPhonemeTargets]),
    wbRStruct('EY', [wbPhonemeTargets]),
    wbRStruct('AE', [wbPhonemeTargets]),
    wbRStruct('AA', [wbPhonemeTargets]),
    wbRStruct('AW', [wbPhonemeTargets]),
    wbRStruct('AY', [wbPhonemeTargets]),
    wbRStruct('AH', [wbPhonemeTargets]),
    wbRStruct('AO', [wbPhonemeTargets]),
    wbRStruct('OY', [wbPhonemeTargets]),
    wbRStruct('OW', [wbPhonemeTargets]),
    wbRStruct('UH', [wbPhonemeTargets]),
    wbRStruct('UW', [wbPhonemeTargets]),
    wbRStruct('ER', [wbPhonemeTargets]),
    wbRStruct('AX', [wbPhonemeTargets]),
    wbRStruct('S',  [wbPhonemeTargets]),
    wbRStruct('SH', [wbPhonemeTargets]),
    wbRStruct('Z',  [wbPhonemeTargets]),
    wbRStruct('ZH', [wbPhonemeTargets]),
    wbRStruct('F',  [wbPhonemeTargets]),
    wbRStruct('TH', [wbPhonemeTargets]),
    wbRStruct('V',  [wbPhonemeTargets]),
    wbRStruct('DH', [wbPhonemeTargets]),
    wbRStruct('M',  [wbPhonemeTargets]),
    wbRStruct('N',  [wbPhonemeTargets]),
    wbRStruct('NG', [wbPhonemeTargets]),
    wbRStruct('L',  [wbPhonemeTargets]),
    wbRStruct('R',  [wbPhonemeTargets]),
    wbRStruct('W',  [wbPhonemeTargets]),
    wbRStruct('Y',  [wbPhonemeTargets]),
    wbRStruct('HH', [wbPhonemeTargets]),
    wbRStruct('B',  [wbPhonemeTargets]),
    wbRStruct('D',  [wbPhonemeTargets]),
    wbRStruct('JH', [wbPhonemeTargets]),
    wbRStruct('G',  [wbPhonemeTargets]),
    wbRStruct('P',  [wbPhonemeTargets]),
    wbRStruct('T',  [wbPhonemeTargets]),
    wbRStruct('K',  [wbPhonemeTargets]),
    wbRStruct('CH', [wbPhonemeTargets]),
    wbRStruct('SIL', [wbPhonemeTargets]),
    wbRStruct('SHOTSIL', [wbPhonemeTargets]),
    wbRStruct('FLAP', [wbPhonemeTargets])
  ]);

  wbMorphs := wbRStruct('Available Morphs', [
    wbInteger(MPAI, 'Index', itU32).SetDefaultNativeValue(0),
    wbStruct(MPAV, 'Nose Variants', [
      wbNoseMorphFlags,
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4)
    ]),
    wbInteger(MPAI, 'Index', itU32).SetDefaultNativeValue(1),
    wbStruct(MPAV, 'Brow Variants', [
      wbBrowMorphFlags,
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4)
    ]),
    wbInteger(MPAI, 'Index', itU32).SetDefaultNativeValue(2),
    wbStruct(MPAV, 'Eye Variants', [
      wbEyesMorphFlags01,
      wbEyesMorphFlags02,
      wbByteArray('Unknown', 3),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4)
    ]),
    wbInteger(MPAI, 'Index', itU32).SetDefaultNativeValue(3),
    wbStruct(MPAV, 'Lip Variants', [
      wbLipMorphFlags,
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4),
      wbByteArray('Unknown', 4)
    ])
  ]);

  var wbHeadParts :=
    wbRArrayS('Head Parts', wbHeadPart, cpNormal);

  var wbBodyParts :=
    wbRArrayS('Parts',
      wbRStructSK([0], 'Part', [
        wbUnused(INDX, 0),
        wbGenericModel
      ])
      .SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpBodyParts in DefineOptions.Collapse)
    , cpNormal, True);

  RegisterRecordDef(RACE, 'Race',
    wbFlags(wbFlagsList([
      19, 'Critter?'
    ])), [
    wbEDID,
    wbFULL,
    wbDESCReq,
    wbSPCT,
    wbSPLOs,
    wbFormIDCk(WNAM, 'Skin', [ARMO, NULL]),
    wbBODTBOD2,
    wbKeywords,
    wbStruct(DATA, '', [
      wbArrayS('Skill Boosts', wbStructSK([0], 'Skill Boost', [
        wbInteger('Skill', itS8, ActorValueEnum),
        wbInteger('Boost', itS8).SetToStr(wbSignedToStr)
      ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '', '')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfSummaryMembersNoName).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse), 7).SetSummaryPassthroughMaxCount(7),
      wbByteArray('Unknown', 2),
      wbFloat('Male Height'),
      wbFloat('Female Height'),
      wbFloat('Male Weight'),
      wbFloat('Female Weight'),
      wbRACE_DATAFlags01,
      wbFloat('Starting Health'),
      wbFloat('Starting Magicka'),
      wbFloat('Starting Stamina'),
      wbFloat('Base Carry Weight'),
      wbFloat('Base Mass'),
      wbFloat('Acceleration rate'),
      wbFloat('Deceleration rate'),
      wbInteger('Size', itU32, wbEnum([
        'Small',
        'Medium',
        'Large',
        'Extra Large'
      ])),
      wbInteger('Head Biped Object', itS32, wbBipedObjectEnum),
      wbInteger('Hair Biped Object', itS32, wbBipedObjectEnum),
      wbFloat('Injured Health Pct'),
      wbInteger('Shield Biped Object', itS32, wbBipedObjectEnum),
      wbFloat('Health Regen'),
      wbFloat('Magicka Regen'),
      wbFloat('Stamina Regen'),
      wbFloat('Unarmed Damage'),
      wbFloat('Unarmed Reach'),
      wbInteger('Body Biped Object', itS32, wbBipedObjectEnum),
      wbFloat('Aim Angle Tolerance'),
      wbFloat('Flight Radius'),
      wbFloat('Angular Acceleration Rate'),
      wbFloat('Angular Tolerance'),
      wbInteger('Flags 2', itU32, wbFlags([
        {0x00000001} 'Use Advanced Avoidance',
        {0x00000002} 'Non-Hostile',
        {0x00000004} 'Unknown 2',
        {0x00000008} 'Unknown 3',
        {0x00000010} 'Allow Mounted Combat'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbStruct('Mount Data', [
        wbFloat('Mount Offset X').SetDefaultNativeValue(-63.479000),
        wbFloat('Mount Offset Y').IncludeFlag(dfSummaryNoName),
        wbFloat('Mount Offset Z'),
        wbFloat('Dismount Offset X').SetDefaultNativeValue(-50.0),
        wbFloat('Dismount Offset Y').IncludeFlag(dfSummaryNoName),
        wbFloat('Dismount Offset Z').SetDefaultNativeValue(65.0),
        wbFloat('Mount Camera Offset X'),
        wbFloat('Mount Camera Offset Y').IncludeFlag(dfSummaryNoName).SetDefaultNativeValue(-300.0),
        wbFloat('Mount Camera Offset Z')
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7, 8])
        .SetSummaryMemberPrefixSuffix(0, 'Mount Offset (', '')
        .SetSummaryMemberPrefixSuffix(2, '', ')')
        .SetSummaryMemberPrefixSuffix(3, 'Dismount Offset (', '')
        .SetSummaryMemberPrefixSuffix(5, '', ')')
        .SetSummaryMemberPrefixSuffix(6, 'Mount Camera Offset (', '')
        .SetSummaryMemberPrefixSuffix(8, '', ')')
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      //wbByteArray('Unknown', 4*7)
    ]).SetOptionalFrom(29)
      .SetSummaryKeyOnValue([0, 2, 3, 4, 5, 7, 8, 9, 14])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbEmpty(MNAM, 'Male Marker').SetRequired,
    wbString(ANAM, 'Male Skeletal Model'),
    wbModelInfo(MODT),
    wbEmpty(FNAM, 'Female Marker').SetRequired,
    wbString(ANAM, 'Female Skeletal Model'),
    wbModelInfo(MODT),
    wbEmpty(NAM2, 'Marker NAM2 #1'),
    wbRArrayS('Movement Type Names', wbString(MTNM, 'Name', 4)).SetDefaultEditValues(['BLDO', 'RUN1', 'SNEK', 'SWIM', 'WALK']).SetRequired,
    wbArray(VTCK, 'Voices', wbFormIDCk('Voice', [VTYP]), ['Male', 'Female'], cpNormal, True).SetDefaultEditValues(['MaleUniqueMolagBal [VTYP:0000002D]', 'FemaleUniqueAzura [VTYP:0000002E]']),
    wbArray(DNAM, 'Decapitate Armors', wbFormIDCk('Decapitate Armor', [NULL, ARMO]), ['Male', 'Female'], cpNormal, False),
    wbArray(HCLF, 'Default Hair Colors', wbFormIDCk('Default Hair Color', [NULL, CLFM]), ['Male', 'Female'], cpNormal, False),
    wbInteger(TINL, 'Total Number of Tints in List', itU16, nil, nil, cpNormal, False), {>>> Needs Count Updated <<<}
    wbFloat(PNAM, 'FaceGen - Main clamp', cpNormal, True).SetDefaultNativeValue(5.0),
    wbFloat(UNAM, 'FaceGen - Face clamp', cpNormal, True).SetDefaultNativeValue(5.0),
    wbFormIDCk(ATKR, 'Attack Race', [RACE], False, cpNormal, False),
    wbRArrayS('Attacks', wbAttackData),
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
    wbArrayS(HNAM, 'Hairs', wbFormIDCk('Hair', [HDPT, NULL]), 0, cpNormal),
    wbArrayS(ENAM, 'Eyes', wbFormIDCk('Eye', [EYES, NULL]),  0,  cpNormal),
    wbFormIDCk(GNAM, 'Body Part Data', [BPTD, NULL]).SetDefaultEditValue('DefaultBodyPartData [BPTD:0000001D]').SetRequired,
    wbEmpty(NAM2, 'Marker NAM2 #2', cpNormal),
    wbEmpty(NAM3, 'Marker NAM3 #3', cpNormal, True),
    wbRStruct('Male Behavior Graph', [
      wbEmpty(MNAM, 'Male Data Marker'),
      wbGenericModel
    ], [], cpNormal, True)
    .SetSummaryKey([1])
    .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbRStruct('Female Behavior Graph', [
      wbEmpty(FNAM, 'Female Data Marker', cpNormal, True),
      wbGenericModel
    ], [], cpNormal, True)
    .SetSummaryKey([1])
    .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbFormIDCk(NAM4, 'Material Type', [MATT, NULL]),
    wbFormIDCk(NAM5, 'Impact Data Set', [IPDS, NULL]),
    wbFormIDCk(NAM7, 'Decapitation FX', [ARTO, NULL]),
    wbFormIDCk(ONAM, 'Open Loot Sound', [SNDR,NULL]),
    wbFormIDCk(LNAM, 'Close Loot Sound', [SNDR,NULL]),
    {>>> When NAME is user defined wbBipedObjectEnum will be incorrect <<<}
    wbRArray('Biped Object Names', wbString(NAME, 'Name'), 32).IncludeFlag(dfNotAlignable).SetRequired.IncludeFlag(dfNoMove),
    wbRArrayS('Movement Types', wbRStructSK([0], 'Movement Types', [
      wbFormIDCk(MTYP, 'Movement Type', [MOVT, NULL]),
      wbStruct(SPED, 'Override Values', [
        wbFloat('Left - Walk'),
        wbFloat('Left - Run'),
        wbFloat('Right - Walk'),
        wbFloat('Right - Run'),
        wbFloat('Forward - Walk'),
        wbFloat('Forward - Run'),
        wbFloat('Back - Walk'),
        wbFloat('Back - Run'),
        wbFloat('Rotate - Walk'),
        wbFloat('Rotate - Walk'),
        wbFloat('Unknown')
      ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
        .SetSummaryPrefixSuffixOnValue(0, 'Walk/Run: Left ', '/')
        .SetSummaryPrefixSuffixOnValue(2, ', Right ', '/')
        .SetSummaryPrefixSuffixOnValue(4, ', Forward ', '/')
        .SetSummaryPrefixSuffixOnValue(6, ', Back ', '/')
        .SetSummaryPrefixSuffixOnValue(8, ', Rotate ', '/')
        .SetSummaryDelimiterOnValue('')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
    ])),
    wbInteger(VNAM, 'Equipment Flags', itU32,
      wbFlags([
      {0}  'Hand To Hand Melee',
      {1}  'One Hand Sword',
      {2}  'One Hand Dagger',
      {3}  'One Hand Axe',
      {4}  'One Hand Mace',
      {5}  'Two Hand Sword',
      {6}  'Two Hand Axe',
      {7}  'Bow',
      {8}  'Staff',
      {9}  'Spell',
      {10} 'Shield',
      {11} 'Torch',
      {12} 'Crossbow'
      ], True)
    ).SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArrayS('Equip Slots', wbFormIDCk(QNAM, 'Equip Slot', [EQUP, NULL])),
    wbFormIDCk(UNES, 'Unarmed Equip Slot', [EQUP, NULL]),
    wbRArray('Phoneme Target Names', wbString(PHTN, 'Name')).IncludeFlag(dfNoMove),
    wbPHWT,
    wbFormIDCk(WKMV, 'Base Movement Default - Walk', [MOVT, NULL]),
    wbFormIDCk(RNMV, 'Base Movement Default - Run', [MOVT, NULL]),
    wbFormIDCk(SWMV, 'Base Movement Default - Swim', [MOVT, NULL]),
    wbFormIDCk(FLMV, 'Base Movement Default - Fly', [MOVT, NULL]),
    wbFormIDCk(SNMV, 'Base Movement Default - Sneak', [MOVT, NULL]),
    wbFormIDCk(SPMV, 'Base Movement Default - Sprint', [MOVT, NULL]),
    // Start Head Data
    wbRStruct('Head Data', [
      wbEmpty(NAM0, 'Male Head Data Marker').IncludeFlag(dfMarkerOfNextMember),
      wbRStruct('Male Head Data', [
        wbEmpty(MNAM, 'Male Data Marker').SetRequired,
          wbHeadParts,
          wbMorphs,
          wbRArrayS('Race Presets Male', wbFormIDCk(RPRM, 'Preset NPC', [NPC_, NULL])).SetSummaryName('Presets'),
          wbRArrayS('Available Hair Colors Male', wbFormIDCk(AHCM, 'Hair Color', [CLFM, NULL])).SetSummaryName('Hair Colors'),
          wbRArrayS('Face Details Texture Set List Male', wbFormIDCk(FTSM, 'Texture Set', [TXST, NULL])).SetSummaryName('Texture Sets'),
          wbFormIDCk(DFTM, 'Default Face Texture Male', [TXST, NULL]),
          wbTints,
          wbGenericModel
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName),
      wbEmpty(NAM0, 'Female Head Data Marker').IncludeFlag(dfMarkerOfNextMember),
      wbRStruct('Female Head Data', [
        wbEmpty(FNAM, 'Female Data Marker').SetRequired,
          wbHeadParts,
          wbMorphs,
          wbRArrayS('Race Presets Female', wbFormIDCk(RPRF, 'Preset NPC', [NPC_, NULL])).SetSummaryName('Presets'),
          wbRArrayS('Available Hair Colors Female', wbFormIDCk(AHCF, 'Hair Color', [CLFM, NULL])).SetSummaryName('Hair Colors'),
          wbRArrayS('Face Details Texture Set List Female', wbFormIDCk(FTSF, 'Texture Set', [TXST, NULL])).SetSummaryName('Texture Sets'),
          wbFormIDCk(DFTF, 'Default Face Texture Female', [TXST, NULL]),
          wbTints,
          wbGenericModel
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    ]).SetUnordered
      .SetAfterLoad(wbRACEHeadDataAfterLoad)
      .SetAfterSet(wbRACEHeadDataAfterSet)
      .IncludeFlag(dfStructFirstNotRequired),
    // End Head Data
    wbFormIDCk(NAM8, 'Morph race', [RACE, NULL]),
    wbFormIDCk(RNAM, 'Armor race', [RACE, NULL])
  ]).SetAfterLoad(wbRACEAfterLoad);

  RegisterRefRecordDef(REFR, 'Placed Object', wbFormaterUnion(wbREFRRecordFlagsDecider, [
    wbFlags(wbFlagsList([
    10, 'Persistent',
    11, 'Initially Disabled'
    ])),
    wbFlags(wbFlagsList([ //ACTI
    7,  'Turn Off Fire',
    9,  'Hidden From Local Map',
    10, 'Persistent',
    11, 'Initially Disabled',
    16, 'Is Full LOD',
    26, 'Navmesh - Filter (Collision Geometry)',
    27, 'Navmesh - Bounding Box (Collision Geometry)',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'Navmesh - Ground',
    31, 'Multibound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //ADDN ARTO ASPC FLOR FURN IDLM SOUN TACT TXST
    7,  'Turn Off Fire',
    10, 'Persistent',
    11, 'Initially Disabled',
    16, 'Is Full LOD',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'No Respawn',
    31, 'Multibound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //ALCH AMMO APPA ARMO BOOK INGR KEYM MISC SCRL SLGM WEAP
    7,  'Turn Off Fire',
    10, 'Persistent',
    11, 'Initially Disabled',
    16, 'Is Full LOD',
    25, 'No AI Acquire',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'No Respawn',
    31, 'Multibound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //CONT
    7,  'Turn Off Fire',
    10, 'Persistent',
    11, 'Initially Disabled',
    16, 'Is Full LOD',
    25, 'No AI Acquire',
    26, 'Navmesh - Filter',
    27, 'Navmesh - Bounding Box',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'Navmesh - Ground',
    31, 'Multibound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //DOOR
    6,  'Hidden From Local Map',
    7,  'Turn Off Fire',
    8,  'Inaccessible',
    10, 'Persistent',
    11, 'Initially Disabled',
    16, 'Is Full LOD',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'No Respawn',
    31, 'Multibound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //LIGH
    7,  'Turn Off Fire',
    8,  'Doesn''t Light Water',
    9,  'Cast Shadows',
    10, 'Persistent',
    11, 'Initially Disabled',
    16, 'Never Fades',
    17, 'Doesn''t Light Landscape',
    25, 'No AI Acquire',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'No Respawn',
    31, 'Multibound'
    ])).SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //MSTT
    7,  'Turn Off Fire',
    9,  'Motion Blur',
    10, 'Persistent',
    11, 'Initially Disabled',
    16, 'Is Full LOD',
    26, 'Navmesh - Filter (Collision Geometry)',
    27, 'Navmesh - Bounding Box (Collision Geometry)',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'Navmesh - Ground',
    31, 'Multibound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //SCOL
    7,  'Turn Off Fire',
    10, 'Persistent',
    11, 'Initially Disabled',
    15, 'Visible When Distant',
    16, 'Is Full LOD',
    26, 'Navmesh - Filter (Collision Geometry)',
    27, 'Navmesh - Bounding Box (Collision Geometry)',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'Navmesh - Ground',
    31, 'Multibound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags(wbFlagsList([ //STAT
    7,  'Turn Off Fire',
    9,  'Hidden From Local Map',
    10, 'Persistent',
    11, 'Initially Disabled',
    13, 'Sky Marker',
    15, 'Visible When Distant',
    16, 'Is Full LOD',
    26, 'Navmesh - Filter (Collision Geometry)',
    27, 'Navmesh - Bounding Box (Collision Geometry)',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'Navmesh - Ground',
    31, 'Multibound'
    ])).SetFlagHasDontShow(13, wbFlagREFRSkyMarkerDontShow)
       .SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow),
    wbFlags
    (wbFlagsList([ //TREE
    7,  'Turn Off Fire',
    9,  'Hidden From Local Map',
    10, 'Persistent',
    11, 'Initially Disabled',
    15, 'Visible When Distant',
    16, 'Is Full LOD',
    28, 'Reflected By Auto Water',
    29, 'Don''t Havok Settle',
    30, 'No Respawn',
    31, 'MultiBound'
    ])).SetFlagHasDontShow(16, wbFlagREFRInteriorDontShow)
       .SetFlagHasDontShow(28, wbFlagREFRInteriorDontShow)
  ]), [
    wbEDID,
    wbVMAD,
    wbFormIDCk(NAME, 'Base', [
      ACTI,ADDN,ALCH,AMMO,APPA,ARMO,ARTO,ASPC,BOOK,CONT,
      DOOR,FLOR,FURN,IDLM,INGR,KEYM,LIGH,MISC,MSTT,SCOL,
      SCRL,SLGM,SOUN,STAT,TACT,TREE,TXST,WEAP
    ]).SetRequired,

    {--- Bound Contents ---}
    {--- Bound Data ---}
    wbVec3(XMBO, 'Bound Half Extents'),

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
        {3} 'Portal Box',
        {4} 'Line'
        ])).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([2, 0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    // Copied from FO3; assuming that the order is the same
    wbStruct(XORD, 'Linked Occlusion Planes', [
      wbFormIDCk('Right Plane', [REFR, NULL]),
      wbFormIDCk('Left Plane', [REFR, NULL]),
      wbFormIDCk('Bottom Plane', [REFR, NULL]),
      wbFormIDCk('Top Plane', [REFR, NULL])
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbSizePosRot(XOCP, 'Occlusion Plane Data'),

    wbStruct(XPOD, 'Portal Data', [
      wbFormIDCk('Origin', [REFR]).SetFormIDFilter(wbREFRPortalFilter),
      wbFormIDCk('Destination', [REFR]).SetFormIDFilter(wbREFRPortalFilter)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbSizePosRot(XPTL, 'Room Portal (unused)', cpIgnore), // removed by CK

    wbRStruct('Bound Data', [
      wbStruct(XRMR, 'Header', [
        wbInteger('Linked Rooms Count', itU8),
        wbInteger('Flags', itU8, wbFlags([
          'Unknown 1',
          'Unknown 2',
          'Unknown 3',
          'Unknown 4',
          'Unknown 5',
          'Unknown 6',
          'Has Image Space',
          'Has Lighting Template'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Master Room', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
        wbUnused(1)
      ]).SetSummaryKeyOnValue([0, 2, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        .IncludeFlag(dfSummaryNoName),
      wbFormIDCk(LNAM, 'Lighting Template', [LGTM]),
      wbFormIDCk(INAM, 'Image Space', [IMGS]),
      wbRArrayS('Linked Rooms',
        wbFormIDCk(XLRM, 'Linked Room', [REFR])
      ).SetCountPath('XRMR\Linked Rooms Count')
    ]).SetSummaryKey([0, 1, 2])
      .IncludeFlag(dfSummaryMembersAsList),
    wbEmpty(XMBP, 'MultiBound Primitive Marker', cpIgnore),

    wbRagdoll,
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2).SetToStr(wbREFRRadiusToStr),

    {--- Reflected By / Refracted By ---}
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [REFR]),
        wbInteger('Type', itU32, wbFlags([
          'Reflection',
          'Refraction'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetOptionalFrom(1)
        .SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('References'),

    {--- Lit Water ---}
    wbRArrayS('Lit Water', wbFormIDCk(XLTW, 'Water', [REFR])).SetSummaryName('References'),

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),
    wbStruct(XLIG, 'Light Data', [
      wbFloat('FOV 90+/-'),
      wbFloat('Fade 1.35+/-'),
      wbFloat('End Distance Cap'),
      wbFloat('Shadow Depth Bias'),
      wbUnknown(4) // optional
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(XALP, 'Alpha', [
      wbInteger('Cutoff', itU8),
      wbInteger('Base', itU8)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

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
    wbFormIDCk(XTNM, 'Teleport Message Box', [MESG]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),
    wbRUnion('Water Current Velocities', [
      wbRStruct('Water Current Velocities', [
        wbInteger(XWCN, 'Velocity Count', itU32, nil, cpBenign),
        wbArray(XWCU, 'Velocities',
          wbStruct('Current', [
            wbVec3('Velocity'),
            wbFloat
          ])
        ).SetCountPathOnValue(XWCN, False)
         .SetRequired
      ]),
      wbRStruct('Water Current Velocities (Old)', [
        wbInteger(XWCS, 'Velocity Count', itU32, nil, cpBenign),
        wbArray(XWCU, 'Velocities',
          wbStruct('Current', [
            wbVec3('Velocity'),
            wbFloat
          ])
        ).SetCountPathOnValue(XWCS, False)
         .SetRequired
      ])
    ]),
    wbVec3(XCVL,'Water Current Linear Velocity'),
    wbVec3(XCVR,'Water Current Rotational Velocity'),
    wbRArray('Water Current Data',
      wbRStruct('Current', [
        wbRUnion('', [
          wbFormIDCk(XCZR, 'Reference', [ACHR,PARW,PBAR,PCON,PBEA,PFLA,PGRE,PHZD,PLYR,PMIS,REFR,NULL]),
          wbFormIDCk(XCZC, 'Cell', [CELL])
        ]),
        wbUnknown(XCZA)
      ])
    ).SetSummaryName('Currents'),
    wbXSCL,
    wbFormIDCk(XSPC, 'Spawn Container', [REFR]),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),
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

    wbFormIDCk(XLIB, 'Leveled Item Base Object', [LVLI]),
    wbXLCM,
    wbFormIDCk(XLCN, 'Persist Location', [LCTN]).SetToStr(wbREFRPersistLocToStr),

    {>>> COLL form Index value <<<}
    wbInteger(XTRI, 'Collision Layer', itU32)
      .SetLinksToCallbackOnValue(function(const aElement: IwbElement): IwbElement
      begin
        Result := nil;
        if not Assigned(aElement) then
          Exit;

        var lCollisionLayerIndex := aElement.NativeValue;
        if not VarIsOrdinal(lCollisionLayerIndex) then
          Exit;

        var lFile := aElement._File;
        if not Assigned(lFile) then
          Exit;

        Result := lFile.RecordFromIndexByKey[wbIdxCollisionLayer, lCollisionLayerIndex];
      end)
      .SetToStr(wbToStringFromLinksToMainRecordName),

    {--- Lock ---}
    {>>Lock Tab for REFR when 'Locked' is Unchecked this record is not present <<<}
    wbStruct(XLOC, 'Lock Data', [
      wbInteger('Level', itU8, wbEnum([], [
         1, 'Novice',
        25, 'Apprentice',
        50, 'Adept',
        75, 'Expert',
       100, 'Master',
       255, 'Requires Key'
      ])).AddOverlay(wbReadAs(
        function(aInt: Int64): Int64
        begin
          if aInt = 0 then
            Result := 1
          else
            Result := aInt;
        end)).IncludeFlag(dfSummaryNoName),
      wbUnused(3),
      wbFormIDCkNoReach('Key', [KEYM, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Flags', itU8, wbFlags(['', '', 'Leveled Lock'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbUnused(8)
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpLock in DefineOptions.Collapse),

    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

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

    wbFormIDCk(XLRT, 'Location Ref Type', [LCRT, NULL]),
    wbEmpty(XIS2, 'Ignored by Sandbox'),

    {--- Ownership ---}
    wbOwnership([XRGD]),

    wbInteger(XCNT, 'Item Count', itS32),
    wbFloat(XCHG, 'Charge'),
    wbFormIDCk(XLRL, 'Location Reference', [LCRT, LCTN, NULL], False, cpBenignIfAdded),

    wbXESP,
    wbRArray('Linked References', wbStruct(XLKR, 'Linked Reference', [
      wbFormIDCk('Keyword/Ref', [KYWD, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Ref', [PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA])
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(': ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),

    wbRArray('Patrol', wbRStruct('Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL]).IncludeFlag(dfSummaryExcludeNULL).SetRequired,
      wbByteArray(SCHR, 'Unused', 0, cpIgnore).SetDontShow(wbNeverShow),
      wbByteArray(SCTX, 'Unused', 0, cpIgnore).SetDontShow(wbNeverShow),
      wbPDTOs.IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([0, 2, 5])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse)).SetSummaryName('Patrols'),

    {--- Flags ---}
    wbActionFlag,

    wbFloat(XHTW, 'Head-Tracking Weight'),
    wbFloat(XFVC, 'Favor Cost'),

    wbEmpty(ONAM, 'Open by Default'),

    {--- Map Data ---}
    wbRStruct('Map Marker', [
      wbEmpty(XMRK, 'Map Marker Data'),
      wbInteger(FNAM, 'Map Flags', itU8, wbFlags([
        {0x01} 'Visible',
        {0x02} 'Can Travel To',
        {0x04} '"Show All" Hidden'
      ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFULLReq,
      wbStruct(TNAM, '', [
        wbInteger('Type', itU8, wbMapMarkerEnum),
        wbUnused(1)
      ], cpNormal, True).SetSummaryKeyOnValue([0])
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
    ]).SetSummaryKey([2, 3, 1])
      .SetSummaryMemberPrefixSuffix(3, '(', ')')
      .SetSummaryMemberPrefixSuffix(1, '{', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpMapMarker in DefineOptions.Collapse),
    {--- Attach reference ---}
    wbFormIDCk(XATR, 'Attach Ref', [REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),
    wbXLOD,
    wbVec3PosRot(DATA).SetRequired
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered
    .SetAfterLoad(wbREFRAfterLoad);

  RegisterRecordDef(REGN, 'Region',
    wbFlags(wbFlagsList([
      6, 'Border Region'
    ])), [
    wbEDID,
    wbByteColors(RCLR, 'Map Color'),
    {>>> Skyrim.esm has some incorrect FormIDs here, probably leftover <<<}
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

      {--- Icon ---}
      wbICON.SetDontShow(wbREGNLandDontShow),

      {--- Sound ---}
      wbFormIDCk(RDMO, 'Music', [MUSC]).SetDontShow(wbREGNSoundDontShow),
      wbRegionSounds,

      {--- Map ---}
      wbLString(RDMP, 'Map Name', 0, cpTranslate).SetDontShow(wbREGNMapDontShow),

      {followed by one of these: }

      {--- Objects ---}
      wbArray(RDOT, 'Objects', wbStruct('Object', [
        wbFormIDCk('Object', [TREE, FLOR, STAT, LTEX, MSTT]).IncludeFlag(dfSummaryNoName),
        wbInteger('Parent Index', itU16, wbHideFFFF),
        wbByteArray('Unknown', 2),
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
        ]).SetToStr(wbVec3ToStr)
          .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse),
        wbUnknown(2),
        wbUnknown(4)
      ]).SetSummaryKey([0, 3, 4, 5, 6, 9, 7])
        .SetSummaryMemberPrefixSuffix(7, '{', '}')
        .IncludeFlag(dfSummaryMembersAsList)).SetDontShow(wbREGNObjectsDontShow),

      {--- Grass ---}
      wbArrayS(RDGS, 'Grasses', wbStructSK([0], 'Grass', [
        wbFormIDCk('Grass', [GRAS]),
        wbFormIDCk('Landscape Texture', [LTEX])
      ])).SetDontShow(wbREGNGrassDontShow),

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
  ]).SetSummaryKey([2, 3])
    .SetSummaryDelimiter(' ')
    .SetUnordered
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SOUN, 'Sound Marker', [
    wbEDID,
    wbObjectBounds,
    wbUnknown(FNAM, cpIgnore), // leftover, unused
    wbUnknown(SNDD, cpIgnore), // leftover, unused
    wbFormIDCk(SDSC, 'Sound Descriptor', [SNDR]).SetRequired
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SPEL, 'Spell', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbKeywords,
    wbMDOB,
    wbETYP,
    wbDESCReq,
    wbStruct(SPIT, 'Data', [
      wbInteger('Base Cost', itU32),
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
        0,  'Manual Cost Calc',
        16, 'Unknown 16',
        17, 'PC Start Spell',
        18, 'Unknown 18',
        19, 'Area Effect Ignores LOS',
        20, 'Ignore Resistance',
        21, 'Disallow Absorb/Reflect',
        22, 'Unknown 22',
        23, 'No Dual Cast Modification'
        ], False, 24))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU32,
        wbEnum([
        {0} 'Spell',
        {1} 'Disease',
        {2} 'Power',
        {3} 'Lesser Power',
        {4} 'Ability',
        {5} 'Poison'
        ], [
        10, 'Addiction',
        11, 'Voice'
        ])).IncludeFlag(dfSummaryNoName),
      wbFloat('Charge Time'),
      wbInteger('Cast Type', itU32, wbCastEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Delivery', itU32, wbDeliveryEnum).IncludeFlag(dfSummaryNoName),
      wbFloat('Cast Duration'),
      wbFloat('Range'),
      wbFormIDCk('Half-cost Perk', [NULL, PERK]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([2, 4, 5, 0, 3, 6, 7, 8, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbEffectsReq
  ]);

  RegisterRecordDef(SCRL, 'Scroll', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbKeywords,
    wbMDOB,
    wbETYP,
    wbDESC,
    wbGenericModel,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbStruct(DATA, 'Item', [
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(SPIT, 'Data', [
      wbInteger('Base Cost', itU32),
      wbInteger('Flags', itU32,
        wbFlags(wbSparseFlags([
        0,  'Manual Cost Calc',
        19, 'Area Effect Ignores LOS',
        20, 'Script Effect Always Applies',
        21, 'Disallow Spell Absorb/Reflect'
        ], False, 22))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU32,
        wbEnum([], [
        0, 'Scroll'
        ])
      ).IncludeFlag(dfSummaryNoName).SetAfterLoad(wbScrollTypeAfterLoad)
       .IncludeFlag(dfInternalEditOnly),
      wbFloat('Charge Time'),
      wbInteger('Cast Type', itU32,
        wbEnum([
        {0} 'Constant Effect',
        {1} 'Fire and Forget',
        {2} 'Concentration',
        {3} 'Scroll'
        ])
      ).IncludeFlag(dfSummaryNoName).SetAfterLoad(wbScrollCastAfterLoad)
       .SetDefaultNativeValue(3)
       .IncludeFlag(dfInternalEditOnly),
      wbInteger('Delivery', itU32, wbDeliveryEnum).IncludeFlag(dfSummaryNoName),
      wbFloat('Cast Duration'),
      wbFloat('Range'),
      wbFormIDCk('Half-cost Perk', [NULL, PERK]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([2, 4, 5, 0, 3, 6, 7, 8, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbEffectsReq
  ]);

  RegisterRecordDef(STAT, 'Static',
    wbFlags(wbFlagsList([
      2, 'Never Fades',
      6, 'Has Tree LOD',
      7, 'Add-On LOD Object',
      9, 'Hidden From Local Map',
     11, 'Unknown 11', // present in Skyrim.esm but can't be set
     15, 'Has Distant LOD',
     16, 'Unknown 16', // present in Skyrim.esm but can't be set
     17, 'Uses HD LOD Texture',
     19, 'Has Currents',
     23, 'Is Marker',
     25, 'Obstacle',
     26, 'Navmesh - Filter',
     27, 'Navmesh - Bounding Box',
     28, 'Show In World Map',
     30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
    wbObjectBounds,
    wbGenericModel,
    wbStruct(DNAM, 'Direction Material', [
      wbFloat('Max Angle (30-120)').SetDefaultNativeValue(90),
      wbFormIDCk('Material', [MATO, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      IsSSE(
        wbInteger('Considered Snow', itU8, wbBoolEnum),
        nil),
      IsSSE(
        wbUnused(3),
        nil)
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(MNAM, 'Distant LOD', [ {>>> Contains null-terminated mesh FileName followed by random data up to 260 bytes <<<}
      wbStringForward('Level 0', 260),
      wbStringForward('Level 1', 260),
      wbStringForward('Level 2', 260),
      wbStringForward('Level 3', 260)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(TES4, 'Main File Header',
    wbFlags(wbFlagsList([
      0,  'ESM',
      1,  'Altered',
      2,  'Checked',
      3,  'Active',
      4,  'Optimized',
      5,  'Temp ID Owner',
      7,  'Localized',
      8,  'Precalc Data Only',
      9,  wb<string>.Iff(gcLightPlugins in Capabilities, 'ESL', ''),
      20, wb<string>.Iff(gcUpdatePlugins in Capabilities, 'Update', '')
    ], False), True), [
    wbHEDR,
    wbByteArray(OFST, 'Unknown', 0, cpIgnore),
    wbByteArray(DELE, 'Unknown', 0, cpIgnore),
    wbString(CNAM, 'Author', 0, cpTranslate, True),
    wbString(SNAM, 'Description', 0, cpTranslate),
    wbRArray('Master Files', wbRStruct('Master File', [
      wbStringForward(MAST, 'FileName', 0, cpNormal, True),
      wbByteArray(DATA, 'Unknown', 8, cpIgnore, True)
    ], [ONAM]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfInternalEditOnly, not DefineOptions.AllowMasterFilesEdit),
    IsSSE(
      wbArray(ONAM, 'Overridden Forms',
        wbFormIDCk('Form', [ACHR,DIAL,DLBR,INFO,LAND,NAVM,PARW,PBAR,PBEA,PCON,PFLA,PGRE,PHZD,PMIS,REFR,SCEN])
      ).IncludeFlag(dfExcludeFromBuildRef)
       .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbArray(ONAM, 'Overridden Forms',
        wbFormIDCk('Form', [ACHR,LAND,NAVM,PARW,PBAR,PBEA,PCON,PFLA,PGRE,PHZD,PMIS,REFR])
      ).IncludeFlag(dfExcludeFromBuildRef)
       .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ),
    wbByteArray(SCRN, 'Screenshot'),
    wbUnknown(INTV),
    wbByteArray(XEKD, 'Kept Deletions', 0, cpIgnore).SetDontShow(wbNeverShow).IncludeFlag(dfInternalEditOnly),
    wbInteger(INCC, 'Interior Cell Count', itU32).IncludeFlag(dfInNewRecord)
  ], cpNormal, True).SetUnordered;

  RegisterRecordDef(PLYR, 'Player Reference', [
    wbEDID,
    wbFormID(PLYR, 'Player', cpNormal, True).SetDefaultNativeValue($7)
  ]).IncludeFlag(dfInternalEditOnly);

  RegisterRecordDef(TREE, 'Tree',
    wbFlags(wbFlagsList([
      15, 'Has Distant LOD',
      25, 'Obstacle'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbGenericModel,
    wbFormIDCK(PFIG, 'Ingredient', [INGR, ALCH, MISC, LVLI, NULL]),
    wbFormIDCK(SNAM, 'Harvest Sound', [SNDR,NULL]),
    wbStruct(PFPC, 'Ingredient Production', [
      wbInteger('Spring', itU8),
      wbInteger('Summer', itU8),
      wbInteger('Fall', itU8),
      wbInteger('Winter', itU8)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFULL,
    wbStruct(CNAM, 'Tree Data', [
      wbFloat('Trunk Flexibility'),
      wbFloat('Branch Flexibility'),
      wbFloat('Trunk Amplitude'),
      wbFloat('Front Amplitude'),
      wbFloat('Back Amplitude'),
      wbFloat('Side Amplitude'),
      wbFloat('Front Frequency'),
      wbFloat('Back Frequency'),
      wbFloat('Side Frequency'),
      wbFloat('Leaf Flexibility'),
      wbFloat('Leaf Amplitude'),
      wbFloat('Leaf Frequency')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(FLOR, 'Flora', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULLReq,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbByteColors(PNAM, 'Marker Color (Unused)'),
    wbLString(RNAM, 'Activate Text Override', 0, cpTranslate),
    wbInteger(FNAM, 'Flags', itU16,
      wbFlags(wbSparseFlags([
        0, 'No Displacement',
        1, 'Ignored by Sandbox'
    ],False, 2))).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(PFIG, 'Ingredient', [ALCH, AMMO, APPA, ARMO, BOOK, INGR, KEYM, LIGH, LVLI, MISC, SCRL, SLGM, WEAP, NULL]),
    wbFormIDCK(SNAM, 'Harvest Sound', [SNDR,NULL]),
    wbSeasons.IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  if IsSkyrimSE then begin
    RegisterRecordDef(VOLI, 'Volumetric Lighting', [
      wbEDID,
      wbFloat(CNAM, 'Intensity'),
      wbFloat(DNAM, 'Custom Color - Contribution'),
      wbRFloatColors('Colors', [ENAM, FNAM, GNAM]),
      wbFloat(HNAM, 'Density - Contribution'),
      wbFloat(INAM, 'Density - Size'),
      wbFloat(JNAM, 'Density - Wind Speed'),
      wbFloat(KNAM, 'Density - Falling Speed'),
      wbFloat(LNAM, 'Phase Function - Contribution'),
      wbFloat(MNAM, 'Phase Function - Scattering'),
      wbFloat(NNAM, 'Sampling Repartition - Range Factor') { max 1.0 }
    ]);

    RegisterRecordDef(LENS, 'Lens Flare', [
      wbEDID,
      wbFloat(CNAM, 'Color Influence'),
      wbFloat(DNAM, 'Fade Distance Radius Scale'),
      wbInteger(LFSP, 'Count', itU32, nil, cpBenign),
      wbRArray('Lens Flare Sprites',
        wbRStruct('Flare', [
          wbString(DNAM, 'Lens Flare Sprite ID'),
          wbString(FNAM, 'Texture'),
          wbStruct(LFSD, 'Lens Flare Data', [
            wbFloatColors('Tint'),
            wbFloat('Width'),
            wbFloat('Height'),
            wbFloat('Position'),
            wbFloat('Angular Fade'),
            wbFloat('Opacity'),
            wbInteger('Flags', itU32, wbFlags([
              {0x01} 'Rotates',
              {0x02} 'Shrinks When Occluded'
            ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
          ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6])
            .SetSummaryPrefixSuffixOnValue(6, '{', '}')
            .IncludeFlagOnValue(dfSummaryMembersAsList)
            .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, '', ':')
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)).SetCountPath(LFSP)
    ]);

  end;

  RegisterRecordDef(RGDL, 'Ragdoll', [
    wbEDID,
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
      wbFloat('Dynamic/Keyframe Blend Amount'),
      wbFloat('Hierarchy Gain'),
      wbFloat('Position Gain'),
      wbFloat('Velocity Gain'),
      wbFloat('Acceleration Gain'),
      wbFloat('Snap Gain'),
      wbFloat('Velocity Damping'),
      wbStruct('Snap Max Settings', [
        wbFloat('Linear Velocity'),
        wbFloat('Angular Velocity'),
        wbFloat('Linear Distance'),
        wbFloat('Angular Distance')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Position Max Velocity', [
        wbFloat('Linear'),
        wbFloat('Angular')
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Position Max Velocity', [
        wbInteger('Projectile', itS32, wbDiv(1000)),
        wbInteger('Melee', itS32, wbDiv(1000))
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
      .SetSummaryPrefixSuffixOnValue(7, 'Snap Max Settings (', ')')
      .SetSummaryPrefixSuffixOnValue(8, 'Position Max Velocity (', ')')
      .SetSummaryPrefixSuffixOnValue(9, 'Position Max Velocity (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbArray(RAFB, 'Feedback Dynamic Bones',
      wbInteger('Bone', itU16)
    ).SetRequired,
    wbStruct(RAPS, 'Pose Matching Data', [
      wbArray('Match Bones',
        wbInteger('Bone', itU16, wbHideFFFF),
      3).SetSummaryPassthroughMaxCount(3),
      wbInteger('Disable On Move', itU8, wbBoolEnum),
      wbUnused(1),
      wbFloat('Motors Strength'),
      wbFloat('Pose Activation Delay Time'),
      wbFloat('Match Error Allowance'),
      wbFloat('Displacement To Disable')
    ]).SetSummaryKeyOnValue([0, 1, 3, 4, 5, 6])
      .SetSummaryPrefixSuffixOnValue(0, 'Match Bones (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbString(ANAM, 'Death Pose')
  ]);

  RegisterRecordDef(WATR, 'Water', [
    wbEDID.SetRequired,
    wbFULL,
    wbRStruct('Old Noise Textures', [
      wbString(NNAM, 'Layer One', 0),
      wbString(NNAM, 'Layer Two', 0),
      wbString(NNAM, 'Layer Three', 0)
    ]).SetSummaryKey([0, 1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger(ANAM, 'Opacity', itU8)
      .SetDefaultNativeValue(75)
      .SetRequired,
    wbInteger(FNAM, 'Flags', itU8,
      wbFlags(wbSparseFlags([
      0, 'Causes Damage',
      3, IsSSE('Enable Flowmap', 'Unknown 3'),
      4, IsSSE('Blend Normals', 'Unknown 4')
      ], False, 5))
    ).SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbByteArray(MNAM, 'Material ID (Unused)', 0, cpIgnore),
    wbFormIDCk(TNAM, 'Material', [MATT]),
    wbFormIDCk(SNAM, 'Open Sound', [SNDR,NULL]),
    wbFormIDCk(XNAM, 'Spell', [SPEL]),
    wbFormIDCk(INAM, 'Image Space', [IMGS]),
    wbInteger(DATA, 'Damage Per Second', itU16).SetRequired,
    wbStruct(DNAM, 'Data', [
      wbFloat('Wind Velocity (Unused)').SetDefaultNativeValue(0.1),
      wbFloat('Wind Direction (Unused)').SetDefaultNativeValue(90),
      wbFloat('Wave Amplitude (Unused)').SetDefaultNativeValue(0.5),
      wbFloat('Wave Frequency (Unused)').SetDefaultNativeValue(1),
      wbFloat('Specular Properties - Sun Specular Power').SetDefaultNativeValue(50),
      wbFloat('Water Properties - Reflectivity Amount').SetDefaultNativeValue(0.5),
      wbFloat('Water Properties - Fresnel Amount').SetDefaultNativeValue(0.02),
      wbFloat,
      wbFloat('Fog Properties - Above Water - Fog Distance - Near Plane'),
      wbFloat('Fog Properties - Above Water - Fog Distance - Far Plane'),
      wbStruct('Color Properties', [
        wbByteColors('Shallow Color', 0, 128, 128),
        wbByteColors('Deep Color', 0, 0, 25),
        wbByteColors('Reflection Color', 255, 255, 255)
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbInteger('Texture Blend', itU8),
      wbUnused(3),
      wbStruct('Rain Simulator (Unused)', [
        wbFloat('Force').SetDefaultNativeValue(0.1),
        wbFloat('Velocity').SetDefaultNativeValue(0.6),
        wbFloat('Falloff').SetDefaultNativeValue(0.985),
        wbFloat('Dampner').SetDefaultNativeValue(2)
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Displacement Simulator', [
        wbFloat('Starting Size').SetDefaultNativeValue(0.01),
        wbFloat('Force').SetDefaultNativeValue(0.4),
        wbFloat('Velocity').SetDefaultNativeValue(0.6),
        wbFloat('Falloff').SetDefaultNativeValue(0.985),
        wbFloat('Dampner').SetDefaultNativeValue(10)
      ]).SetSummaryKey([0, 1, 2, 3, 4])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat.SetDefaultNativeValue(0.05),
      wbFloat('Noise Properties - Noise Falloff').SetDefaultNativeValue(300),
      wbStruct('Noise Properties - Wind Direction', [
        wbFloat('Layer One'),
        wbFloat('Layer Two'),
        wbFloat('Layer Three')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Noise Properties - Wind Speed', [
        wbFloat('Layer One'),
        wbFloat('Layer Two'),
        wbFloat('Layer Three')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat.SetDefaultNativeValue(300),
      wbFloat.SetDefaultNativeValue(300),
      wbFloat('Fog Properties - Above Water - Fog Amount').SetDefaultNativeValue(1),
      wbFloat,
      wbStruct('Fog Properties - Under Water', [
        wbFloat('Fog Amount').SetDefaultNativeValue(1),
        wbFloat('Fog Distance - Near Plane'),
        wbFloat('Fog Distance - Far Plane').SetDefaultNativeValue(1000)
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat('Water Properties - Refraction Magnitude').SetDefaultNativeValue(100),
      wbFloat('Specular Properties - Specular Power').SetDefaultNativeValue(100),
      wbFloat.SetDefaultNativeValue(1),
      wbFloat('Specular Properties - Specular Radius').SetDefaultNativeValue(10000),
      wbFloat('Specular Properties - Specular Brightness').SetDefaultNativeValue(1),
      wbStruct('Noise Properties - UV Scale', [
        wbFloat('Layer One').SetDefaultNativeValue(100),
        wbFloat('Layer Two').SetDefaultNativeValue(100),
        wbFloat('Layer Three').SetDefaultNativeValue(100)
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Noise Properties - Amplitude Scale', [
        wbFloat('Layer One'),
        wbFloat('Layer Two'),
        wbFloat('Layer Three')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat('Water Properties - Reflection Magnitude').SetDefaultNativeValue(1),
      wbFloat('Specular Properties - Sun Sparkle Magnitude').SetDefaultNativeValue(1),
      wbFloat('Specular Properties - Sun Specular Magnitude').SetDefaultNativeValue(1),
      wbStruct('Depth Properties', [
        wbFloat('Reflections').SetDefaultNativeValue(1),
        wbFloat('Refraction').SetDefaultNativeValue(1),
        wbFloat('Normals').SetDefaultNativeValue(1),
        wbFloat('Specular Lighting').SetDefaultNativeValue(1)
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat('Specular Properties - Sun Sparkle Power').SetDefaultNativeValue(1),
      IsSSE(
        wbFloat('Noise Properties - Flowmap Scale').SetDefaultNativeValue(1),
        nil
      )
    ]).SetOptionalFrom(36)
      .SetSummaryKeyOnValue([10])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbStruct(GNAM, 'Related Waters (Unused)', [
      wbFormIDCk('Daytime', [WATR,NULL]),
      wbFormIDCk('Nighttime', [WATR,NULL]),
      wbFormIDCk('Underwater', [WATR,NULL])
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
      .IncludeFlag(dfCollapsed),
    wbVec3(NAM0, 'Linear Velocity').SetRequired,
    wbVec3(NAM1, 'Angular Velocity').SetRequired,
    wbRStruct('Noise Textures', [
      wbString(NAM2, 'Layer One').SetRequired,
      wbString(NAM3, 'Layer Two').SetRequired,
      wbString(NAM4, 'Layer Three').SetRequired
    ]).SetSummaryKey([0, 1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    IsSSE(
      wbString(NAM5, 'Flow Normals - Noise Texture').SetRequired,
      nil
    )
  ]);

  RegisterRecordDef(WEAP, 'Weapon',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbEnchantment(True),
    wbDEST,
    wbETYP,
    wbFormIDCk(BIDS, 'Block Bash Impact Data Set', [IPDS, NULL]),
    wbFormIDCk(BAMT, 'Alternate Block Material', [MATT, NULL]),
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbDESC,
    wbTexturedModel('Has Scope', [MOD3, MO3T], [wbMO3S]),
    wbFormIDCK(EFSD, 'Scope Effect', [EFSH]),
    wbString(NNAM, 'Embedded Weapon Node'),
    wbFormIDCk(INAM, 'Impact Data Set', [IPDS, NULL]),
    wbFormIDCk(WNAM, '1st Person Model Object', [STAT, NULL]),
    wbFormIDCk(SNAM, 'Attack Sound', [SNDR]),
    wbFormIDCk(XNAM, 'Attack Sound 2D', [SNDR]),
    wbFormIDCk(NAM7, 'Attack Loop Sound', [SNDR]),
    wbFormIDCk(TNAM, 'Attack Fail Sound', [SNDR]),
    wbFormIDCk(UNAM, 'Idle Sound', [SNDR]),
    wbFormIDCk(NAM9, 'Equip Sound', [SNDR]),
    wbFormIDCk(NAM8, 'Unequip Sound', [SNDR]),
    wbStruct(DATA, 'Game Data', [
      wbInteger('Value', itU32),
      wbFloat('Weight'),
      wbInteger('Damage', itU16)
    ]).SetSummaryKeyOnValue([2, 0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(DNAM, 'Data', [
      wbInteger('Animation Type', itU8, wbWeaponAnimTypeEnum).IncludeFlag(dfSummaryNoName),
      wbUnused(3),
      wbFloat('Speed'),
      wbFloat('Reach'),
      wbInteger('Flags', itU16, wbFlags([
        {0x0001}'Ignores Normal Weapon Resistance',
        {0x0002}'Automatic (unused)',
        {0x0004}'Has Scope (unused)',
        {0x0008}'Can''t Drop',
        {0x0010}'Hide Backpack (unused)',
        {0x0020}'Embedded Weapon',
        {0x0040}'Don''t Use 1st Person IS Anim (unused)',
        {0x0080}'Non-playable'
      ], [1, 2, 4, 6])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(2),
      wbFloat('Sight FOV'),
      wbByteArray('Unknown', 4),
      wbInteger('Base VATS To-Hit Chance', itU8),
      wbInteger('Attack Animation', itU8, wbAttackAnimationEnum),
      wbInteger('# Projectiles', itU8),
      wbInteger('Embedded Weapon Actor Value', itU8, 
        wbEnum([
        {0} 'Perception Condition',
        {1} 'Endurance Condition',
        {2} 'Left Attack Condition',
        {3} 'Right Attack Condition',
        {4} 'Left Mobility Condition',
        {5} 'Right Mobility Condition',
        {6} 'Brain Condition'
        ])),
      wbFloat('Range Min'),
      wbFloat('Range Max'),
      wbInteger('On Hit', itU32, wbEnum([
        'No formula behaviour',
        'Dismember only',
        'Explode only',
        'No dismember/explode'
      ])),
      wbInteger('Flags2', itU32, wbFlags([
        {0x00000001} 'Player Only',
        {0x00000002} 'NPCs Use Ammo',
        {0x00000004} 'No Jam After Reload (unused)',
        {0x00000008} 'Unknown 4',
        {0x00000010} 'Minor Crime',
        {0x00000020} 'Range Fixed',
        {0x00000040} 'Not Used in Normal Combat',
        {0x00000080} 'Override - Damage to Weapon Mult',
        {0x00000100} 'Don''t Use 3rd Person IS Anim (unused)',
        {0x00000200} 'Burst Shot',
        {0x00000400} 'Rumble - Alternate',
        {0x00000800} 'Long Bursts',
        {0x00001000} 'Non-hostile',
        {0x00002000} 'Bound Weapon'
      ], [2, 8])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Animation Attack Mult'),
      wbFloat('Fire Rate'),
      wbFloat('Rumble - Left Motor Strength'),
      wbFloat('Rumble - Right Motor Strength'),
      wbFloat('Rumble - Duration'),
      wbFloat('Override - Damage to Weapon Mult'),
      wbFloat('Attack Shots/Sec'),
      wbByteArray('Unknown', 4),
      wbInteger('Skill', itS32, wbSkillEnum),
      wbByteArray('Unknown', 8),
      wbInteger('Resist', itS32, ActorValueEnum),
      wbByteArray('Unknown', 4),
      wbFloat('Stagger')
    ]).SetSummaryKeyOnValue([0, 24, 2, 3, 28, 4, 15])
      .SetSummaryPrefixSuffixOnValue(4, '{', '}')
      .SetSummaryPrefixSuffixOnValue(15, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(CRDT, 'Critical Data', [
      wbInteger('Damage', itU16),
      wbUnused(2),
      wbFloat('% Mult'),
      wbInteger('On Death', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      IsSSE(
        wbUnused(7),
        wbUnused(3)
      ),
      wbFormIDCk('Effect', [SPEL, NULL]),
      IsSSE(
        wbUnused(4),
        nil
      )
    ]).SetSummaryKeyOnValue([0, 2, 5, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbInteger(VNAM, 'Detection Sound Level', itU32, wbSoundlevelEnum),
    wbFormIDCk(CNAM, 'Template', [WEAP])
  ]).SetAfterLoad(wbWEAPAfterLoad);

  RegisterRecordDef(WTHR, 'Weather', [
    wbEDID,
    wbRStruct('Old Cloud Textures', [
      wbString(DNAM, 'Layer #0', 0),
      wbString(CNAM, 'Layer #1', 0),
      wbString(ANAM, 'Layer #2', 0),
      wbString(BNAM, 'Layer #3', 0)
    ]).SetSummaryKey([0, 1, 2, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbWeatherCloudTextures,
    wbInteger(LNAM, 'Max Cloud Layers', itU32)
      .SetDefaultNativeValue(29)
      .SetRequired,
    wbFormIDCK(MNAM, 'Precipitation Type', [SPGD, NULL])
      .SetRequired,
    wbFormIDCK(NNAM, 'Visual Effect', [RFCT, NULL])
      .SetRequired,
    wbArray(ONAM, 'Old Cloud Speeds (Unused)',
      wbInteger('Layer', itU8),
    4).SetSummaryName('Layers'),
    wbWeatherCloudSpeed,
    wbWeatherCloudColors,
    wbWeatherCloudAlphas,
    wbWeatherColors,
    wbWeatherFogDistance,
    wbStruct(DATA, 'Data', [
      wbInteger('Wind Speed', itU8), // scaled 0..1
      wbUnused(2),
      wbInteger('Trans Delta', itU8), // scaled 0..0,25
      wbInteger('Sun Glare', itU8), // scaled 0..1
      wbInteger('Sun Damage', itU8), // scaled 0..1
      wbInteger('Precipitation - Begin Fade In', itU8), // scaled 0..1
      wbInteger('Precipitation - End Fade Out', itU8), // scaled 0..1
      wbInteger('Thunder/Lightning - Begin Fade In', itU8),
      wbInteger('Thunder/Lightning - End Fade Out', itU8),
      wbInteger('Thunder/Lightning - Frequency', itU8),
      wbInteger('Flags', itU8,
        wbFlags(wbSparseFlags([
          0, 'Weather - Pleasant',
          1, 'Weather - Cloudy',
          2, 'Weather - Rainy',
          3, 'Weather - Snow',
          4, 'Aurora - Always Visible',
          5, 'Aurora - Follows Sun Position'
        ], False, 6))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbWeatherLightningColor,
      wbInteger('Visual Effect - Begin', itU8), // scaled 0..1
      wbInteger('Visual Effect - End', itU8), // scaled 0..1
      wbInteger('Wind Direction', itU8), // scaled 0..360
      wbInteger('Wind Direction Range', itU8) // scaled 0..180
    ]).SetSummaryKeyOnValue([10, 0, 2, 3, 4])
      .SetSummaryPrefixSuffixOnValue(10, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbWeatherDisabledLayers,
    wbWeatherSounds,
    wbRArrayS('Sky Statics',
      wbFormIDCk(TNAM, 'Static', [STAT, NULL])
    ),
    wbWeatherImageSpaces,
    IsSSE(
      wbWeatherVolumetricLighting.IncludeFlag(dfInNewRecord),
      nil
     ),
    wbWeatherDirectionalLighting,
    wbStruct(NAM2, 'Sun Glare', [
      wbByteColors('Sunrise'),
      wbByteColors('Day'),
      wbByteColors('Sunset'),
      wbByteColors('Night')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpWeatherTimeOfDay in DefineOptions.Collapse),
    wbStruct(NAM3, 'Moon Glare', [
      wbByteColors('Sunrise'),
      wbByteColors('Day'),
      wbByteColors('Sunset'),
      wbByteColors('Night')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpWeatherTimeOfDay in DefineOptions.Collapse),
    wbRStruct('Aurora', [
      wbGenericModel
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    IsSSE(
      wbFormIDCk(GNAM, 'Sun Glare Lens Flare', [LENS]),
      nil
    )
  ]).SetSummaryKey([12])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(WOOP, 'Word of Power', [
    wbEDID,
    wbFULL,
    wbLString(TNAM, 'Translation', 0, cpTranslate, True)
  ]);

  RegisterRecordDef(WRLD, 'Worldspace',
    wbFlags(wbFlagsList([
      14, 'Partial Form',
      19, 'Can''t Wait'
    ]), [14]), [
    wbEDID,
    wbWorldLargeRefs,
    wbWorldMaxHeight,
    wbFULL,
    wbWorldFixedCenter,
    wbFormIDCk(LTMP, 'Interior Lighting', [LGTM])
      .SetDefaultNativeValue(196834),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),
    wbFormIDCk(XLCN, 'Location', [LCTN]),
    wbRStruct('Parent Worldspace', [
      wbFormIDCk(WNAM, 'World', [WRLD]),
      wbInteger(PNAM, 'Flags', itU16,
        wbFlags(wbSparseFlags([
          0, 'Use Land Data',
          1, 'Use LOD Data',
          2, 'Use Map Data',
          3, 'Use Water Data',
          4, 'Use Climate Data',
          6, 'Use Sky Cell'
        ], False, 7), True)
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
       .SetRequired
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
    wbString(ICON, 'Map Image'),
    wbRStruct('Cloud Model', [
      wbGenericModel
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbWorldMapData,
    wbWorldMapOffset,
    wbFloat(NAMA, 'Distant LOD Multiplier')
      .SetDefaultNativeValue(1)
      .SetRequired,
    wbInteger(DATA, 'Flags', itU8,
      wbFlags(wbSparseFlags([
        0, 'Small World',
        1, 'Can''t Fast Travel',
        3, 'No LOD Water',
        4, 'No Landscape',
        5, 'No Sky',
        6, 'Fixed Dimensions',
        7, 'No Grass'
      ], False, 8), True)
    ).SetDefaultNativeValue(1)
     .SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbWorldObjectBounds,
    wbFormIDCk(ZNAM, 'Music', [MUSC]),
    wbString(NNAM, 'Canopy Shadow (unused)', 0, cpIgnore),
    wbString(XNAM, 'Water Noise Texture'),
    wbString(XWEM, 'Water Environment Map').SetDontShow(wbWorldXWEMDontShow),
    wbString(TNAM, 'HD LOD Diffuse Texture'),
    wbString(UNAM, 'HD LOD Normal Texture'),
    wbWorldOffsetData
  ]).SetAfterLoad(wbWorldAfterLoad)
    .SetAfterSet(wbWorldAfterSet);

{>>> Unused records, they have empty GRUP in skyrim.esm <<<}

  RegisterRecordDef(CLDC, 'CLDC', [
    wbEDID
  ]);
  RegisterRecordDef(HAIR, 'HAIR', [
    wbEDID
  ]);
  RegisterRecordDef(PWAT, 'PWAT', [
    wbEDID
  ]);

  RegisterRecordDef(SCOL, 'Static Collection',
    wbFlags(wbFlagsList([
    6,  'Has Tree LOD',
    9,  'Hidden From Local Map',
    25, 'Obstacle',
    26, 'Navmesh - Filter',
    27, 'Navmesh - Bounding Box',
    30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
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
    )
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SCPT, 'SCPT', [
    wbEDID
  ]);

   AddGroupOrder(GMST);
   AddGroupOrder(KYWD);
   AddGroupOrder(LCRT);
   AddGroupOrder(AACT);
   AddGroupOrder(TXST);
   //wbAddGroupOrder(MICN);
   AddGroupOrder(GLOB);
   AddGroupOrder(CLAS);
   AddGroupOrder(FACT);
   AddGroupOrder(HDPT);
   AddGroupOrder(HAIR);{>>> Unused in Skyrim, but contained in Skyrim.esm <<<}
   AddGroupOrder(EYES);
   AddGroupOrder(RACE);
   AddGroupOrder(SOUN);
   AddGroupOrder(ASPC);
   AddGroupOrder(MGEF);
   AddGroupOrder(SCPT);{>>> Unused in Skyrim, but contained in Skyrim.esm <<<}
   AddGroupOrder(LTEX);
   AddGroupOrder(ENCH);
   AddGroupOrder(SPEL);
   AddGroupOrder(SCRL);
   AddGroupOrder(ACTI);
   AddGroupOrder(TACT);
   AddGroupOrder(ARMO);
   AddGroupOrder(BOOK);
   AddGroupOrder(CONT);
   AddGroupOrder(DOOR);
   AddGroupOrder(INGR);
   AddGroupOrder(LIGH);
   AddGroupOrder(MISC);
   AddGroupOrder(APPA);
   AddGroupOrder(STAT);
   AddGroupOrder(SCOL);{>>> Unused in Skyrim, but contained in Skyrim.esm <<<}
   AddGroupOrder(MSTT);
   AddGroupOrder(PWAT);{>>> Unused in Skyrim, but contained in Skyrim.esm <<<}
   AddGroupOrder(GRAS);
   AddGroupOrder(TREE);
   AddGroupOrder(CLDC);{>>> Unused in Skyrim, but contained in Skyrim.esm <<<}
   AddGroupOrder(FLOR);
   AddGroupOrder(FURN);
   AddGroupOrder(WEAP);
   AddGroupOrder(AMMO);
   AddGroupOrder(NPC_);
   AddGroupOrder(PLYR);
   AddGroupOrder(LVLN);
   AddGroupOrder(KEYM);
   AddGroupOrder(ALCH);
   AddGroupOrder(IDLM);
   //wbAddGroupOrder(NOTE);
   AddGroupOrder(COBJ);
   AddGroupOrder(PROJ);
   AddGroupOrder(HAZD);
   AddGroupOrder(SLGM);
   AddGroupOrder(LVLI);
   AddGroupOrder(WTHR);
   AddGroupOrder(CLMT);
   AddGroupOrder(SPGD);
   AddGroupOrder(RFCT);
   AddGroupOrder(REGN);
   AddGroupOrder(NAVI);
   AddGroupOrder(CELL);
   //wbAddGroupOrder(REFR);
   //wbAddGroupOrder(ACHR);
   //wbAddGroupOrder(PMIS);
   //wbAddGroupOrder(PARW);
   //wbAddGroupOrder(PGRE);
   //wbAddGroupOrder(PBEA);
   //wbAddGroupOrder(PFLA);
   //wbAddGroupOrder(PCON);
   //wbAddGroupOrder(PBAR);
   //wbAddGroupOrder(PHZD);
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
   AddGroupOrder(LVSP);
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
   AddGroupOrder(CAMS);
   AddGroupOrder(CPTH);
   AddGroupOrder(VTYP);
   AddGroupOrder(MATT);
   AddGroupOrder(IPCT);
   AddGroupOrder(IPDS);
   AddGroupOrder(ARMA);
   AddGroupOrder(ECZN);
   AddGroupOrder(LCTN);
   AddGroupOrder(MESG);
   AddGroupOrder(RGDL);{>>> Unused in Skyrim, but contained in Skyrim.esm <<<}
   AddGroupOrder(DOBJ);
   AddGroupOrder(LGTM);
   AddGroupOrder(MUSC);
   AddGroupOrder(FSTP);
   AddGroupOrder(FSTS);
   AddGroupOrder(SMBN);
   AddGroupOrder(SMQN);
   AddGroupOrder(SMEN);
   AddGroupOrder(DLBR);
   AddGroupOrder(MUST);
   AddGroupOrder(DLVW);
   AddGroupOrder(WOOP);
   AddGroupOrder(SHOU);
   AddGroupOrder(EQUP);
   AddGroupOrder(RELA);
   AddGroupOrder(SCEN);
   AddGroupOrder(ASTP);
   AddGroupOrder(OTFT);
   AddGroupOrder(ARTO);
   AddGroupOrder(MATO);
   AddGroupOrder(MOVT);
   AddGroupOrder(SNDR);
   AddGroupOrder(DUAL);
   AddGroupOrder(SNCT);
   AddGroupOrder(SOPM);
   AddGroupOrder(COLL);
   AddGroupOrder(CLFM);
   AddGroupOrder(REVB);
   if IsSkyrimSE then AddGroupOrder(LENS); {New to SSE}
   //wbAddGroupOrder(LSPR);
   if IsSkyrimSE then AddGroupOrder(VOLI); {New to SSE}
  if IsSkyrimSE then begin
    gdNexusModsUrl := 'https://www.nexusmods.com/skyrimspecialedition/mods/164';
    gdLODGenNexusModsUrl := 'https://www.nexusmods.com/skyrimspecialedition/mods/6642';
  end else begin
    gdNexusModsUrl := 'https://www.nexusmods.com/skyrim/mods/25859';
    gdLODGenNexusModsUrl := 'https://www.nexusmods.com/skyrim/mods/62698';
  end;
  case GameMode of
    gmEnderal: begin
      gdNexusModsUrl := 'https://www.nexusmods.com/enderal/mods/23';
      gdLODGenNexusModsUrl := '';
    end;
    gmEnderalSE: begin
      gdNexusModsUrl := 'https://www.nexusmods.com/enderalspecialedition/mods/78';
      gdLODGenNexusModsUrl := '';
    end;
  end;
  if IsSkyrimSE then begin
    gdOfficialDLC := ['Dawnguard.esm', 'HearthFires.esm', 'Dragonborn.esm'];

    if GameMode = gmTES5VR then begin
      // new VR esm is loaded after DLCs
      gdOfficialDLC := OfficialDLC + ['SkyrimVR.esm'];
    end else
      gdCreationClubContentFileName := 'Skyrim.ccc';
  end;
  gdHEDRVersion := 1.7;
  if GameMode in [gmSSE, gmEnderalSE] then
    gdHEDRVersion := 1.71;
  if GameMode in [gmSSE, gmTES5VR, gmEnderalSE] then
    gdDefaultFormVersion := 44
  else
    gdDefaultFormVersion := 43;
  gdQuestFlagsSignature := 'DNAM';
  if GameMode in [gmTES5, gmTES5VR, gmSSE] then
    gdDefaultLandTexture := 'LDirt02';
  if GameMode in [gmSSE, gmTES5VR, gmEnderalSE] then begin
    gdHardcodedRangeAdmitted := (GameMode <> gmTES5VR) or (gcLightPlugins in Capabilities);
    gdHardcodedRangeMinVersion := 1.709;
  end;
end;

initialization
  wbRegisterGameDef([gmTES5, gmTES5VR, gmEnderal, gmSSE, gmEnderalSE], TwbGameDefTES5);
end.
