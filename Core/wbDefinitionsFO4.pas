{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License, 
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain 
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbDefinitionsFO4;

{$I wbDefines.inc}

interface

uses
  wbDefinitionsCommon,
  wbInterface;

type
  TwbGameDefFO4 = class(TwbGameDefCommon)
  private
    wbBipedObjectFlags: IwbFlagsDef;
    wbEquipType: IwbFlagsDef;
    wbPKDTInterruptFlags: IwbFlagsDef;

    wbActorBehaviorEnum: IwbEnumDef;
    wbAdvanceActionEnum: IwbEnumDef;
    wbStaggerEnum: IwbEnumDef;
    wbBipedObjectEnum: IwbEnumDef;
    wbCastEnum: IwbEnumDef;
    wbCastingSourceEnum: IwbEnumDef;
    wbEmotionTypeEnum: IwbEnumDef;
    wbEntryPointsEnum: IwbEnumDef;
    wbFormTypeEnum: IwbEnumDef;
    wbFurnitureAnimTypeEnum: IwbEnumDef;
    wbLocationEnum: IwbEnumDef;
    wbMiscStatEnum: IwbEnumDef;
    wbObjectModProperties: IwbArrayDef;
    wbObjectTypeEnum: IwbEnumDef;
    wbPropTypeEnum: IwbEnumDef;
    wbSoundLevelEnum: IwbEnumDef;
    wbTargetEnum: IwbEnumDef;
    wbVatsValueFunctionEnum: IwbEnumDef;
    wbWardStateEnum: IwbEnumDef;
    wbKeywordTypeEnum: IwbEnumDef;
    wbReverbClassEnum: IwbEnumDef;
    wbObjectModOverlayEnum: IwbEnumDef;
    wbHitBehaviourEnum: IwbEnumDef;
    wbWeaponAnimTypeEnum: IwbEnumDef;
    wbBodyPartTypeEnum: IwbEnumDef;

    wbEDID: IwbSubRecordDef;
    wbCOED: IwbRecordMemberDef;
    wbXLCM: IwbSubRecordDef;
    wbDEST: IwbRecordMemberDef;
    wbDODT: IwbRecordMemberDef;
    wbSPLO: IwbSubRecordDef;
    wbSPLOs: IwbSubRecordArrayDef;
    wbCNTO: IwbRecordMemberDef;
    wbCNTOs: IwbSubRecordArrayDef;
    wbAIDT: IwbRecordMemberDef;
    wbFULL: IwbSubRecordDef;
    wbFULLReq: IwbSubRecordDef;
    wbDESC: IwbSubRecordDef;
    wbDESCReq: IwbSubRecordDef;
    wbXSCL: IwbSubRecordDef;
    wbMODC: IwbSubRecordDef;
    wbModelFlags: IwbFlagsDef;
    wbMODF: IwbRecordMemberDef;
    wbMODS: IwbSubRecordDef;
    wbMO2S: IwbSubRecordDef;
    wbMO3S: IwbSubRecordDef;
    wbMO4S: IwbSubRecordDef;
    wbMO2F: IwbRecordMemberDef;
    wbMO3F: IwbRecordMemberDef;
    wbMO4F: IwbRecordMemberDef;
    wbMO5F: IwbRecordMemberDef;
    wbMO2C: IwbSubRecordDef;
    wbMO3C: IwbSubRecordDef;
    wbMO4C: IwbSubRecordDef;
    wbMO5C: IwbSubRecordDef;
    wbComponent: IwbValueDef;
    wbComponents: IwbSubRecordDef;
    wbConditions: IwbRecordMemberDef;
    wbXESP: IwbRecordMemberDef;
    wbICON: IwbSubRecordDef;
    wbMICO: IwbSubRecordDef;
    wbActorValue: IwbIntegerDef;
    wbETYP: IwbSubRecordDef;
    wbETYPReq: IwbSubRecordDef;
    wbEFID: IwbSubRecordDef;
    wbEFIT: IwbRecordMemberDef;
    wbEffectsReq: IwbSubRecordArrayDef;
    wbFirstPersonFlagsU32: IwbValueDef;
    wbBOD2: IwbSubRecordDef;
    wbScriptEntry: IwbValueDef;
    wbScriptFlags: IwbIntegerDef;
    wbScriptPropertyObject: IwbUnionDef;
    wbScriptPropertyStruct: IwbValueDef;
    wbScriptProperty: IwbValueDef;
    wbScriptProperties: IwbArrayDef;
    wbPLDT: IwbRecordMemberDef;
    wbPLVD: IwbRecordMemberDef;
    wbTargetData: IwbValueDef;
    wbAttackData: IwbRecordMemberDef;
    wbLLCT: IwbSubRecordDef;
    wbLVLD: IwbSubRecordDef;
    wbVMAD: IwbSubRecordDef;
    wbVMADFragmentedPERK: IwbSubRecordDef;
    wbVMADFragmentedPACK: IwbSubRecordDef;
    wbVMADFragmentedQUST: IwbRecordMemberDef;
    wbVMADFragmentedSCEN: IwbSubRecordDef;
    wbVMADFragmentedINFO: IwbSubRecordDef;
    wbCOCT: IwbSubRecordDef;
    wbCITC: IwbSubRecordDef;
    wbCITCReq: IwbSubRecordDef;
    wbSPIT: IwbRecordMemberDef;
    wbDMDC: IwbSubRecordDef;
    wbDMDS: IwbSubRecordDef;
    wbMO5S: IwbSubRecordDef;
    wbSPCT: IwbSubRecordDef;
    wbPhonemeTargets: IwbSubRecordDef;
    wbPHWT: IwbSubRecordStructDef;
    wbQUSTAliasFlags: IwbRecordMemberDef;
    wbPDTO: IwbRecordMemberDef;
    wbPDTOs: IwbRecordMemberDef;
    wbUNAMs: IwbRecordMemberDef;
    wbNull: IwbValueDef;
    wbYNAM: IwbSubRecordDef;
    wbZNAM: IwbSubRecordDef;
    wbSPED: IwbRecordMemberDef;
    wbCUSD: IwbSubRecordDef;
    wbINRD: IwbSubRecordDef;
    wbPTRN: IwbSubRecordDef;
    wbSTCP: IwbSubRecordDef;
    wbNTRM: IwbSubRecordDef;
    wbPRPS: IwbSubRecordDef;
    wbObjectProperty: IwbValueDef;
    wbFLTR: IwbSubRecordDef;
    wbAPPR: IwbSubRecordDef;
    wbObjectTemplate: IwbRecordMemberDef;
    wbBSMPSequence: IwbRecordMemberDef;
    wbArmorAddonBSMPSequence: IwbRecordMemberDef;
    wbFTYP: IwbSubRecordDef;
    wbATTX: IwbSubRecordDef;
    wbMNAMFurnitureMarker: IwbRecordMemberDef;
    wbSNAMMarkerParams: IwbSubRecordDef;
    wbOBTSReq: IwbRecordMemberDef;
    //wbTintTemplateGroups: IwbSubrecordArrayDef;
    //wbMorphGroups: IwbSubrecordArrayDef;
    //wbRaceFRMI: IwbSubrecordArrayDef;
    wbRaceRBPC: IwbRecordMemberDef;
    wbNVNM: IwbRecordMemberDef;
    wbBlendOperationEnum: IwbEnumDef;
  protected
    gdActorPropertyEnum  : IwbEnumDef;
    gdArmorPropertyEnum  : IwbEnumDef;
    gdWeaponPropertyEnum : IwbEnumDef;
    gdEventFunctionEnum  : IwbEnumDef;
    gdEventMemberEnum    : IwbEnumDef;

    function ConditionEventToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
    function ConditionEventToInt(const aString: string; const aElement: IwbElement): Int64;
    function ObjectModPropertyEnum(const aElement: IwbElement): IwbEnumDef;
    function ObjectModPropertyToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
    function ObjectModPropertyToInt(const aString: string; const aElement: IwbElement): Int64;
    function ObjectModValueEnum(const aElement: IwbElement): IwbEnumDef;
    function ObjectModValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
    function ObjectModValueToInt(const aString: string; const aElement: IwbElement): Int64;

    function wbGenericModel(aRequired: Boolean = False; aDontShow: TwbDontShowCallback = nil): IwbRecordMemberDef;
    function wbFaceMorphs(const aName: string): IwbSubRecordArrayDef;
    function wbTintTemplateGroups(const aName: string): IwbSubRecordArrayDef;
    procedure ReferenceRecord(const aSignature: TwbSignature; const aName: string);

    procedure Define; override; final;
  end;

implementation

uses
  System.Classes,
  System.StrUtils,
  System.SysUtils,
  System.Variants,

  wbDefinitionsSignatures,
  wbHelpers;

type
  TVarRecs = array of TVarRec;

const
  // signatures of reference records
  sigReferences : TwbSignatures = [
    'NULL', 'PLYR', 'ACHR', 'REFR', 'PGRE', 'PHZD',
    'PMIS', 'PARW', 'PBAR', 'PBEA', 'PCON', 'PFLA'
  ]
  ;

  // signatures of referenceable records (placed by references or constructable)
  sigBaseObjects : TwbSignatures = [
    'NULL', 'ACTI', 'ADDN', 'ALCH', 'AMMO', 'ARMO',
    'ARTO', 'ASPC', 'BNDS', 'BOOK', 'CMPO', 'COBJ',
    'CONT', 'DEBR', 'DOOR', 'EXPL', 'FLST', 'FLOR',
    'FURN', 'HAZD', 'IDLM', 'INGR', 'KEYM', 'LIGH',
    'LVLI', 'LVLN', 'LVSP', 'MISC', 'MSTT', 'NOTE',
    'NPC_', 'OMOD', 'PROJ', 'SCOL', 'SCRL', 'SOUN',
    'SPEL', 'STAT', 'TACT', 'TERM', 'TREE', 'TXST',
    'WATR', 'WEAP', 'ENCH'
  ];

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

	  //Enums
    {9}  ptAlignment,     //wbAlignmentEnum
	  {10} ptAxis,          //wbAxisEnum
	  {11} ptCastingSource, //wbCastingSourceEnum
	  {12} ptCrimeType,     //wbCrimeTypeEnum
	  {13} ptCriticalStage, //wbCriticalStageEnum
	  {14} ptFormType,      //wbFormTypeEnum
	  {15} ptMiscStat,      //wbMiscStatEnum
	  {16} ptSex,           //wbSexEnum
	  {17} ptWardState,     //wbWardStateEnum

	  //FormIDs
	  {18} ptActor,           //ACHR
    {19} ptActorBase,       //NPC_
    {20} ptActorValue,      //AVIF
	  {21} ptAssociationType, //ASTP
	  {22} ptBaseEffect,      //MGEF
	  {23} ptBaseObject,      //SigBaseObjects
	  {24} ptCell,            //CELL
	  {25} ptClass,           //CLAS
    {26} ptDamageType,      //DMGT
	  {27} ptEffectItem,      //ALCH, ENCH, INGR, SCRL, SPEL
	  {28} ptEncounterZone,   //ECZN
    {29} ptEquipType,       //EQUP
    {30} ptEventData,       //LCTN, KYWD, FLST or nothing
    {31} ptFaction,         //FACT
    {32} ptFactionNull,     //FACT,NULL
    {33} ptFormList,        //FLST
    {34} ptFurniture,       //FURN
    {35} ptGlobal,          //GLOB
    {36} ptIdleForm,        //IDLE
    {37} ptKeyword,         //KYWD
    {38} ptLocation,        //LCTN
    {39} ptLocationRefType, //LCRT
    {40} ptOwner,           //FACT, NPC_
    {41} ptPackage,         //PACK
    {42} ptPerk,            //PERK
    {43} ptQuest,           //QUST
    {44} ptRace,            //RACE
    {45} ptReference,       //REFR, ACHR
    {46} ptRegion,          //REGN
    {47} ptScene,           //SCEN
    {48} ptVoiceType,       //VTYP
    {49} ptWeather,         //WTHR
    {50} ptWorldspace       //WRLD
  );

  PConditionFunction = ^TConditionFunction;
  TConditionFunction = record
    Index: Integer;
    Name: string;
    Desc: string;
    ParamType1: TConditionParameterType;
    ParamType2: TConditionParameterType;
    ParamType3: TConditionParameterType;
  end;

const
  wbConditionFunctions : array[0..478] of TConditionFunction = (
    (Index:   0; Name: 'GetWantBlocking'),
    (Index:   1; Name: 'GetDistance'; ParamType1: ptReference),
    (Index:   5; Name: 'GetLocked'),
    (Index:   6; Name: 'GetPos'; Paramtype1: ptAxis),
    (Index:   8; Name: 'GetAngle'; Paramtype1: ptAxis),
    (Index:  10; Name: 'GetStartingPos'; Paramtype1: ptAxis),
    (Index:  11; Name: 'GetStartingAngle'; Paramtype1: ptAxis),
    (Index:  12; Name: 'GetSecondsPassed'),
    (Index:  14; Name: 'GetValue'; Paramtype1: ptActorValue),
    (Index:  18; Name: 'GetCurrentTime'),
    (Index:  24; Name: 'GetScale'),
    (Index:  25; Name: 'IsMoving'),
    (Index:  26; Name: 'IsTurning'),
    (Index:  27; Name: 'GetLineOfSight'; ParamType1: ptReference),
    (Index:  32; Name: 'GetInSameCell'; ParamType1: ptReference),
    (Index:  35; Name: 'GetDisabled'),
    (Index:  36; Name: 'MenuMode'; Paramtype1: ptInteger),
    (Index:  39; Name: 'GetDisease'),
    (Index:  41; Name: 'GetClothingValue'),
    (Index:  42; Name: 'SameFaction'; Paramtype1: ptActor),
    (Index:  43; Name: 'SameRace'; Paramtype1: ptActor),
    (Index:  44; Name: 'SameSex'; Paramtype1: ptActor),
    (Index:  45; Name: 'GetDetected'; Paramtype1: ptActor),
    (Index:  46; Name: 'GetDead'),
    (Index:  47; Name: 'GetItemCount'; ParamType1: ptBaseObject),
    (Index:  48; Name: 'GetGold'),
    (Index:  49; Name: 'GetSleeping'),
    (Index:  50; Name: 'GetTalkedToPC'),
    (Index:  56; Name: 'GetQuestRunning'; Paramtype1: ptQuest),
    (Index:  58; Name: 'GetStage'; Paramtype1: ptQuest),
    (Index:  59; Name: 'GetStageDone'; ParamType1: ptQuest; ParamType2: ptQuestStage),
    (Index:  60; Name: 'GetFactionRankDifference'; Paramtype1: ptFaction; Paramtype2: ptActor),
    (Index:  61; Name: 'GetAlarmed'),
    (Index:  62; Name: 'IsRaining'),
    (Index:  63; Name: 'GetAttacked'),
    (Index:  64; Name: 'GetIsCreature'),
    (Index:  65; Name: 'GetLockLevel'),
    (Index:  66; Name: 'GetShouldAttack'; Paramtype1: ptActor),
    (Index:  67; Name: 'GetInCell'; Paramtype1: ptCell),
    (Index:  68; Name: 'GetIsClass'; Paramtype1: ptClass),
    (Index:  69; Name: 'GetIsRace'; Paramtype1: ptRace),
    (Index:  70; Name: 'GetIsSex'; Paramtype1: ptSex),
    (Index:  71; Name: 'GetInFaction'; Paramtype1: ptFaction),
    (Index:  72; Name: 'GetIsID'; ParamType1: ptBaseObject),
    (Index:  73; Name: 'GetFactionRank'; Paramtype1: ptFaction),
    (Index:  74; Name: 'GetGlobalValue'; Paramtype1: ptGlobal),
    (Index:  75; Name: 'IsSnowing'),
    (Index:  77; Name: 'GetRandomPercent'),
    (Index:  79; Name: 'WouldBeStealing'; ParamType1: ptReference),
    (Index:  80; Name: 'GetLevel'),
    (Index:  81; Name: 'IsRotating'),
    (Index:  84; Name: 'GetDeadCount'; ParamType1: ptActorBase),
    (Index:  91; Name: 'GetIsAlerted'),
    (Index:  98; Name: 'GetPlayerControlsDisabled'; Paramtype1: ptInteger; Paramtype2: ptInteger; Paramtype3: ptInteger),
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
    (Index: 117; Name: 'IsPlayerInRegion'; Paramtype1: ptRegion),
    (Index: 118; Name: 'GetActorAggroRadiusViolated'),
    (Index: 122; Name: 'GetCrime'; ParamType1: ptActor; ParamType2: ptCrimeType),
    (Index: 123; Name: 'IsGreetingPlayer'),
    (Index: 125; Name: 'IsGuard'),
    (Index: 127; Name: 'HasBeenEaten'),
    (Index: 128; Name: 'GetStaminaPercentage'),
    (Index: 129; Name: 'HasBeenRead'),
    (Index: 130; Name: 'GetDying'),
    (Index: 131; Name: 'GetSceneActionPercent'; ParamType1: ptScene; ParamType2: ptInteger),
    (Index: 132; Name: 'WouldRefuseCommand'; ParamType1: ptReference),
    (Index: 133; Name: 'SameFactionAsPC'),
    (Index: 134; Name: 'SameRaceAsPC'),
    (Index: 135; Name: 'SameSexAsPC'),
    (Index: 136; Name: 'GetIsReference'; ParamType1: ptReference),
    (Index: 141; Name: 'IsTalking'),
    (Index: 142; Name: 'GetComponentCount'; ParamType1: ptBaseObject),
    (Index: 143; Name: 'GetCurrentAIProcedure'),
    (Index: 144; Name: 'GetTrespassWarningLevel'),
    (Index: 145; Name: 'IsTrespassing'),
    (Index: 146; Name: 'IsInMyOwnedCell'),
    (Index: 147; Name: 'GetWindSpeed'),
    (Index: 148; Name: 'GetCurrentWeatherPercent'),
    (Index: 149; Name: 'GetIsCurrentWeather'; ParamType1: ptWeather),
    (Index: 150; Name: 'IsContinuingPackagePCNear'),
    (Index: 152; Name: 'GetIsCrimeFaction'; Paramtype1: ptFaction),
    (Index: 153; Name: 'CanHaveFlames'),
    (Index: 154; Name: 'HasFlames'),
    (Index: 157; Name: 'GetOpenState'),
    (Index: 159; Name: 'GetSitting'),
    (Index: 161; Name: 'GetIsCurrentPackage'; Paramtype1: ptPackage),
    (Index: 162; Name: 'IsCurrentFurnitureRef'; ParamType1: ptReference),
    (Index: 163; Name: 'IsCurrentFurnitureObj'; Paramtype1: ptFurniture),
    (Index: 170; Name: 'GetDayOfWeek'),
    (Index: 172; Name: 'GetTalkedToPCParam'; Paramtype1: ptActor),
    (Index: 175; Name: 'IsPCSleeping'),
    (Index: 176; Name: 'IsPCAMurderer'),
    (Index: 180; Name: 'HasSameEditorLocationAsRef'; ParamType1: ptReference; ParamType2: ptKeyword),
    (Index: 181; Name: 'HasSameEditorLocationAsRefAlias'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 182; Name: 'GetEquipped'; ParamType1: ptBaseObject),
    (Index: 185; Name: 'IsSwimming'),
    (Index: 190; Name: 'GetAmountSoldStolen'),
    (Index: 192; Name: 'GetIgnoreCrime'),
    (Index: 193; Name: 'GetPCExpelled'; Paramtype1: ptFaction),
    (Index: 195; Name: 'GetPCFactionMurder'; Paramtype1: ptFaction),
    (Index: 197; Name: 'GetPCEnemyofFaction'; Paramtype1: ptFaction),
    (Index: 199; Name: 'GetPCFactionAttack'; Paramtype1: ptFaction),
    (Index: 203; Name: 'GetDestroyed'),
    (Index: 214; Name: 'HasMagicEffect'; ParamType1: ptBaseEffect),
    (Index: 215; Name: 'GetDefaultOpen'),
    (Index: 223; Name: 'IsSpellTarget'; ParamType1: ptEffectItem),
    (Index: 224; Name: 'GetVATSMode'),
    (Index: 225; Name: 'GetPersuasionNumber'),
    (Index: 226; Name: 'GetVampireFeed'),
    (Index: 227; Name: 'GetCannibal'),
    (Index: 228; Name: 'GetIsClassDefault'; Paramtype1: ptClass),
    (Index: 229; Name: 'GetClassDefaultMatch'),
    (Index: 230; Name: 'GetInCellParam'; ParamType1: ptCell; ParamType2: ptReference),
    (Index: 231; Name: 'GetPlayerDialogueInput'),
    (Index: 235; Name: 'GetVatsTargetHeight'),
    (Index: 237; Name: 'GetIsGhost'),
    (Index: 242; Name: 'GetUnconscious'),
    (Index: 244; Name: 'GetRestrained'),
    (Index: 246; Name: 'GetIsUsedItem'; ParamType1: ptBaseObject),
    (Index: 247; Name: 'GetIsUsedItemType'; ParamType1: ptFormType),
    (Index: 248; Name: 'IsScenePlaying'; Paramtype1: ptScene),
    (Index: 249; Name: 'IsInDialogueWithPlayer'),
    (Index: 250; Name: 'GetLocationCleared'; Paramtype1: ptLocation),
    (Index: 254; Name: 'GetIsPlayableRace'),
    (Index: 255; Name: 'GetOffersServicesNow'),
    (Index: 258; Name: 'HasAssociationType'; Paramtype1: ptActor; Paramtype2: ptAssociationType),
    (Index: 259; Name: 'HasFamilyRelationship'; Paramtype1: ptActor),
    (Index: 261; Name: 'HasParentRelationship'; Paramtype1: ptActor),
    (Index: 262; Name: 'IsWarningAbout'; ParamType1: ptFormList),
    (Index: 263; Name: 'IsWeaponOut'),
    (Index: 264; Name: 'HasSpell'; ParamType1: ptEffectItem),
    (Index: 265; Name: 'IsTimePassing'),
    (Index: 266; Name: 'IsPleasant'),
    (Index: 267; Name: 'IsCloudy'),
    (Index: 274; Name: 'IsSmallBump'),
    (Index: 277; Name: 'GetBaseValue'; ParamType1: ptActorValue),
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
    (Index: 310; Name: 'GetInWorldspace'; Paramtype1: ptWorldSpace),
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
    (Index: 359; Name: 'GetInCurrentLocation'; Paramtype1: ptLocation),
    (Index: 360; Name: 'GetInCurrentLocationAlias'; ParamType1: ptAlias),
    (Index: 361; Name: 'GetTimeDead'),
    (Index: 362; Name: 'HasLinkedRef'; Paramtype1: ptKeyword),
    (Index: 365; Name: 'IsChild'),
    (Index: 366; Name: 'GetStolenItemValueNoCrime'; Paramtype1: ptFaction),
    (Index: 367; Name: 'GetLastPlayerAction'),
    (Index: 368; Name: 'IsPlayerActionActive'; Paramtype1: ptInteger),
    (Index: 370; Name: 'IsTalkingActivatorActor'; Paramtype1: ptActor),
    (Index: 372; Name: 'IsInList'; ParamType1: ptFormList),
    (Index: 373; Name: 'GetStolenItemValue'; Paramtype1: ptFaction),
    (Index: 375; Name: 'GetCrimeGoldViolent'; ParamType1: ptFactionNull),
    (Index: 376; Name: 'GetCrimeGoldNonviolent'; ParamType1: ptFactionNull),
    (Index: 378; Name: 'IsOwnedBy'; Paramtype1: ptActor),
    (Index: 380; Name: 'GetCommandDistance'),
    (Index: 381; Name: 'GetCommandLocationDistance'),
    (Index: 390; Name: 'GetHitLocation'),
    (Index: 391; Name: 'IsPC1stPerson'),
    (Index: 396; Name: 'GetCauseofDeath'),
    (Index: 397; Name: 'IsLimbGone'; Paramtype1: ptInteger),
    (Index: 398; Name: 'IsWeaponInList'; ParamType1: ptFormList),
    (Index: 402; Name: 'IsBribedbyPlayer'),
    (Index: 403; Name: 'GetRelationshipRank'; Paramtype1: ptActor),
    (Index: 407; Name: 'GetVATSValue'; ParamType1: ptInteger; ParamType2: ptInteger),
    (Index: 408; Name: 'IsKiller'; Paramtype1: ptActor),
    (Index: 409; Name: 'IsKillerObject'; ParamType1: ptFormList),
    (Index: 410; Name: 'GetFactionCombatReaction'; Paramtype1: ptFaction; Paramtype2: ptFaction),
    (Index: 414; Name: 'Exists'; ParamType1: ptReference),
    (Index: 415; Name: 'GetGroupMemberCount'),
    (Index: 416; Name: 'GetGroupTargetCount'),
    (Index: 426; Name: 'GetIsVoiceType'; Paramtype1: ptVoiceType),
    (Index: 427; Name: 'GetPlantedExplosive'),
    (Index: 429; Name: 'IsScenePackageRunning'),
    (Index: 430; Name: 'GetHealthPercentage'),
    (Index: 432; Name: 'GetIsObjectType'; ParamType1: ptFormType),
    (Index: 434; Name: 'PlayerVisualDetection'),
    (Index: 435; Name: 'PlayerAudioDetection'),
    (Index: 437; Name: 'GetIsCreatureType'; Paramtype1: ptInteger),
    (Index: 438; Name: 'HasKey'; ParamType1: ptReference),
    (Index: 439; Name: 'IsFurnitureEntryType'; ParamType1: ptBaseObject),
    (Index: 444; Name: 'GetInCurrentLocationFormList'; ParamType1: ptFormList),
    (Index: 445; Name: 'GetInZone'; Paramtype1: ptEncounterZone),
    (Index: 446; Name: 'GetVelocity'; Paramtype1: ptAxis),
    (Index: 447; Name: 'GetGraphVariableFloat'; Paramtype1: ptString),
    (Index: 448; Name: 'HasPerk'; Paramtype1: ptPerk),
    (Index: 449; Name: 'GetFactionRelation'; Paramtype1: ptActor),
    (Index: 450; Name: 'IsLastIdlePlayed'; ParamType1: ptIdleForm),
    (Index: 453; Name: 'GetPlayerTeammate'),
    (Index: 454; Name: 'GetPlayerTeammateCount'),
    (Index: 458; Name: 'GetActorCrimePlayerEnemy'),
    (Index: 459; Name: 'GetCrimeGold'; ParamType1: ptFactionNull),
    (Index: 463; Name: 'IsPlayerGrabbedRef'; ParamType1: ptReference),
    (Index: 465; Name: 'GetKeywordItemCount'; Paramtype1: ptKeyword),
    (Index: 470; Name: 'GetDestructionStage'),
    (Index: 473; Name: 'GetIsAlignment'; Paramtype1: ptAlignment),
    (Index: 476; Name: 'IsProtected'),
    (Index: 477; Name: 'GetThreatRatio'; Paramtype1: ptActor),
    (Index: 479; Name: 'GetIsUsedItemEquipType'; Paramtype1: ptEquipType),
    (Index: 483; Name: 'GetPlayerActivated'),
    (Index: 485; Name: 'GetFullyEnabledActorsInHigh'),
    (Index: 487; Name: 'IsCarryable'),
    (Index: 488; Name: 'GetConcussed'),
    (Index: 491; Name: 'GetMapMarkerVisible'),
    (Index: 493; Name: 'PlayerKnows'; ParamType1: ptBaseObject),
    (Index: 494; Name: 'GetPermanentValue'; ParamType1: ptActorValue),
    (Index: 495; Name: 'GetKillingBlowLimb'),
    (Index: 497; Name: 'CanPayCrimeGold'; ParamType1: ptFaction),
    (Index: 499; Name: 'GetDaysInJail'),
    (Index: 500; Name: 'EPAlchemyGetMakingPoison'),
    (Index: 501; Name: 'EPAlchemyEffectHasKeyword'; Paramtype1: ptKeyword),
    (Index: 503; Name: 'GetAllowWorldInteractions'),
    (Index: 506; Name: 'DialogueGetAv'; ParamType1: ptActorValue),
    (Index: 507; Name: 'DialogueHasPerk'; Paramtype1: ptPerk),
    (Index: 508; Name: 'GetLastHitCritical'),
    (Index: 510; Name: 'DialogueGetItemCount'; ParamType1: ptBaseObject),
    (Index: 511; Name: 'LastCrippledCondition'; ParamType1: ptActorValue),
    (Index: 512; Name: 'HasSharedPowerGrid'; ParamType1: ptReference),
    (Index: 513; Name: 'IsCombatTarget'; Paramtype1: ptActor),
    (Index: 515; Name: 'GetVATSRightAreaFree'; ParamType1: ptReference),
    (Index: 516; Name: 'GetVATSLeftAreaFree'; ParamType1: ptReference),
    (Index: 517; Name: 'GetVATSBackAreaFree'; ParamType1: ptReference),
    (Index: 518; Name: 'GetVATSFrontAreaFree'; ParamType1: ptReference),
    (Index: 519; Name: 'GetIsLockBroken'),
    (Index: 520; Name: 'IsPS3'),
    (Index: 521; Name: 'IsWindowsPC'),
    (Index: 522; Name: 'GetVATSRightTargetVisible'; ParamType1: ptReference),
    (Index: 523; Name: 'GetVATSLeftTargetVisible'; ParamType1: ptReference),
    (Index: 524; Name: 'GetVATSBackTargetVisible'; ParamType1: ptReference),
    (Index: 525; Name: 'GetVATSFrontTargetVisible'; ParamType1: ptReference),
    (Index: 528; Name: 'IsInCriticalStage'; Paramtype1: ptCriticalStage),
    (Index: 530; Name: 'GetXPForNextLevel'),
    (Index: 533; Name: 'GetInfamy'; ParamType1: ptFactionNull),
    (Index: 534; Name: 'GetInfamyViolent'; ParamType1: ptFactionNull),
    (Index: 535; Name: 'GetInfamyNonViolent'; ParamType1: ptFactionNull),
    (Index: 536; Name: 'GetTypeCommandPerforming'),
    (Index: 543; Name: 'GetQuestCompleted'; Paramtype1: ptQuest),
    (Index: 544; Name: 'GetSpeechChallengeSuccessLevel'),
    (Index: 547; Name: 'IsGoreDisabled'),
    (Index: 550; Name: 'IsSceneActionComplete'; ParamType1: ptScene; ParamType2: ptInteger),
    (Index: 552; Name: 'GetSpellUsageNum'; ParamType1: ptEffectItem),
    (Index: 554; Name: 'GetActorsInHigh'),
    (Index: 555; Name: 'HasLoaded3D'),
    (Index: 560; Name: 'HasKeyword'; Paramtype1: ptKeyword),
    (Index: 561; Name: 'HasRefType'; Paramtype1: ptLocationRefType),
    (Index: 562; Name: 'LocationHasKeyword'; Paramtype1: ptKeyword),
    (Index: 563; Name: 'LocationHasRefType'; Paramtype1: ptLocationRefType),
    (Index: 565; Name: 'GetIsEditorLocation'; Paramtype1: ptLocation),
    (Index: 566; Name: 'GetIsAliasRef'; ParamType1: ptAlias),
    (Index: 567; Name: 'GetIsEditorLocationAlias'; ParamType1: ptAlias),
    (Index: 568; Name: 'IsSprinting'),
    (Index: 569; Name: 'IsBlocking'),
    (Index: 570; Name: 'HasEquippedSpell'; ParamType1: ptCastingSource),
    (Index: 571; Name: 'GetCurrentCastingType'; ParamType1: ptCastingSource),
    (Index: 572; Name: 'GetCurrentDeliveryType'; ParamType1: ptCastingSource),
    (Index: 574; Name: 'GetAttackState'),
    (Index: 576; Name: 'GetEventData'; ParamType1: ptEvent; ParamType2: ptEventData),
    (Index: 577; Name: 'IsCloserToAThanB'; ParamType1: ptReference; ParamType2: ptReference),
    (Index: 578; Name: 'LevelMinusPCLevel'),
    (Index: 580; Name: 'IsBleedingOut'),
    (Index: 584; Name: 'GetRelativeAngle'; ParamType1: ptReference; ParamType2: ptAxis),
    (Index: 589; Name: 'GetMovementDirection'),
    (Index: 590; Name: 'IsInScene'),
    (Index: 591; Name: 'GetRefTypeDeadCount'; Paramtype1: ptLocation; Paramtype2: ptLocationRefType),
    (Index: 592; Name: 'GetRefTypeAliveCount'; Paramtype1: ptLocation; Paramtype2: ptLocationRefType),
    (Index: 594; Name: 'GetIsFlying'),
    (Index: 595; Name: 'IsCurrentSpell'; ParamType1: ptEffectItem; ParamType2: ptCastingSource),
    (Index: 596; Name: 'SpellHasKeyword'; ParamType1: ptCastingSource; ParamType2: ptKeyword),
    (Index: 597; Name: 'GetEquippedItemType'; ParamType1: ptCastingSource),
    (Index: 598; Name: 'GetLocationAliasCleared'; ParamType1: ptAlias),
    (Index: 600; Name: 'GetLocationAliasRefTypeDeadCount'; ParamType1: ptAlias; ParamType2: ptLocationRefType),
    (Index: 601; Name: 'GetLocationAliasRefTypeAliveCount'; ParamType1: ptAlias; ParamType2: ptLocationRefType),
    (Index: 602; Name: 'IsWardState'; ParamType1: ptWardState),
    (Index: 603; Name: 'IsInSameCurrentLocationAsRef'; ParamType1: ptReference; ParamType2: ptKeyword),
    (Index: 604; Name: 'IsInSameCurrentLocationAsRefAlias'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 605; Name: 'LocationAliasIsLocation'; ParamType1: ptAlias; ParamType2: ptLocation),
    (Index: 606; Name: 'GetKeywordDataForLocation'; Paramtype1: ptLocation; Paramtype2: ptKeyword),
    (Index: 608; Name: 'GetKeywordDataForAlias'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 610; Name: 'LocationAliasHasKeyword'; ParamType1: ptAlias; ParamType2: ptKeyword),
    (Index: 611; Name: 'IsNullPackageData'; ParamType1: ptPackdata),
    (Index: 612; Name: 'GetNumericPackageData'; ParamType1: ptPackdata),
    (Index: 613; Name: 'IsPlayerRadioOn'),
    (Index: 614; Name: 'GetPlayerRadioFrequency'),
    (Index: 615; Name: 'GetHighestRelationshipRank'),
    (Index: 616; Name: 'GetLowestRelationshipRank'),
    (Index: 617; Name: 'HasAssociationTypeAny'; Paramtype1: ptAssociationType),
    (Index: 618; Name: 'HasFamilyRelationshipAny'),
    (Index: 619; Name: 'GetPathingTargetOffset'; Paramtype1: ptAxis),
    (Index: 620; Name: 'GetPathingTargetAngleOffset'; Paramtype1: ptAxis),
    (Index: 621; Name: 'GetPathingTargetSpeed'),
    (Index: 622; Name: 'GetPathingTargetSpeedAngle'; Paramtype1: ptAxis),
    (Index: 623; Name: 'GetMovementSpeed'),
    (Index: 624; Name: 'GetInContainer'; ParamType1: ptReference),
    (Index: 625; Name: 'IsLocationLoaded'; Paramtype1: ptLocation),
    (Index: 626; Name: 'IsLocationAliasLoaded'; ParamType1: ptAlias),
    (Index: 627; Name: 'IsDualCasting'),
    (Index: 629; Name: 'GetVMQuestVariable'; ParamType1: ptQuest; ParamType2: ptString),
    (Index: 630; Name: 'GetCombatAudioDetection'),
    (Index: 631; Name: 'GetCombatVisualDetection'),
    (Index: 632; Name: 'IsCasting'),
    (Index: 633; Name: 'GetFlyingState'),
    (Index: 635; Name: 'IsInFavorState'),
    (Index: 636; Name: 'HasTwoHandedWeaponEquipped'),
    (Index: 637; Name: 'IsFurnitureExitType'; ParamType1: ptBaseObject),
    (Index: 638; Name: 'IsInFriendStatewithPlayer'),
    (Index: 639; Name: 'GetWithinDistance'; ParamType1: ptReference; ParamType2: ptFloat),
    (Index: 640; Name: 'GetValuePercent'; ParamType1: ptActorValue),
    (Index: 641; Name: 'IsUnique'),
    (Index: 642; Name: 'GetLastBumpDirection'),
    (Index: 644; Name: 'GetInfoChallangeSuccess'),
    (Index: 645; Name: 'GetIsInjured'),
    (Index: 646; Name: 'GetIsCrashLandRequest'),
    (Index: 647; Name: 'GetIsHastyLandRequest'),
    (Index: 650; Name: 'IsLinkedTo'; ParamType1: ptReference; ParamType2: ptKeyword),
    (Index: 651; Name: 'GetKeywordDataForCurrentLocation'; Paramtype1: ptKeyword),
    (Index: 652; Name: 'GetInSharedCrimeFaction'; ParamType1: ptReference),
    (Index: 654; Name: 'GetBribeSuccess'),
    (Index: 655; Name: 'GetIntimidateSuccess'),
    (Index: 656; Name: 'GetArrestedState'),
    (Index: 657; Name: 'GetArrestingActor'),
    (Index: 659; Name: 'HasVMScript'; ParamType1: ptString),
    (Index: 660; Name: 'GetVMScriptVariable'; ParamType1: ptString; ParamType2: ptString),
    (Index: 661; Name: 'GetWorkshopResourceDamage'; ParamType1: ptActorValue),
    (Index: 664; Name: 'HasValidRumorTopic'; ParamType1: ptQuest),
    (Index: 672; Name: 'IsAttacking'),
    (Index: 673; Name: 'IsPowerAttacking'),
    (Index: 674; Name: 'IsLastHostileActor'),
    (Index: 675; Name: 'GetGraphVariableInt'; ParamType1: ptString),
    (Index: 678; Name: 'ShouldAttackKill'; Paramtype1: ptActor),
    (Index: 680; Name: 'GetActivationHeight'),
    (Index: 682; Name: 'WornHasKeyword'; Paramtype1: ptKeyword),
    (Index: 683; Name: 'GetPathingCurrentSpeed'),
    (Index: 684; Name: 'GetPathingCurrentSpeedAngle'; Paramtype1: ptAxis),
    (Index: 691; Name: 'GetWorkshopObjectCount'; ParamType1: ptBaseObject),
    (Index: 693; Name: 'EPMagic_SpellHasKeyword'; Paramtype1: ptKeyword),
    (Index: 694; Name: 'GetNoBleedoutRecovery'),
    (Index: 696; Name: 'EPMagic_SpellHasSkill'; ParamType1: ptActorValue),
    (Index: 697; Name: 'IsAttackType'; Paramtype1: ptKeyword),
    (Index: 698; Name: 'IsAllowedToFly'),
    (Index: 699; Name: 'HasMagicEffectKeyword'; Paramtype1: ptKeyword),
    (Index: 700; Name: 'IsCommandedActor'),
    (Index: 701; Name: 'IsStaggered'),
    (Index: 702; Name: 'IsRecoiling'),
    (Index: 703; Name: 'HasScopeWeaponEquipped'),
    (Index: 704; Name: 'IsPathing'),
    (Index: 705; Name: 'GetShouldHelp'; Paramtype1: ptActor),
    (Index: 706; Name: 'HasBoundWeaponEquipped'; ParamType1: ptCastingSource),
    (Index: 707; Name: 'GetCombatTargetHasKeyword'; Paramtype1: ptKeyword),
    (Index: 709; Name: 'GetCombatGroupMemberCount'),
    (Index: 710; Name: 'IsIgnoringCombat'),
    (Index: 711; Name: 'GetLightLevel'),
    (Index: 713; Name: 'SpellHasCastingPerk'; Paramtype1: ptPerk),
    (Index: 714; Name: 'IsBeingRidden'),
    (Index: 715; Name: 'IsUndead'),
    (Index: 716; Name: 'GetRealHoursPassed'),
    (Index: 718; Name: 'IsUnlockedDoor'),
    (Index: 719; Name: 'IsHostileToActor'; Paramtype1: ptActor),
    (Index: 720; Name: 'GetTargetHeight'; ParamType1: ptReference),
    (Index: 721; Name: 'IsPoison'),
    (Index: 722; Name: 'WornApparelHasKeywordCount'; Paramtype1: ptKeyword),
    (Index: 723; Name: 'GetItemHealthPercent'),
    (Index: 724; Name: 'EffectWasDualCast'),
    (Index: 725; Name: 'GetKnockStateEnum'),
    (Index: 726; Name: 'DoesNotExist'),
    (Index: 728; Name: 'GetPlayerWalkAwayFromDialogueScene'),
    (Index: 729; Name: 'GetActorStance'),
    (Index: 734; Name: 'CanProduceForWorkshop'),
    (Index: 735; Name: 'CanFlyHere'),
    (Index: 736; Name: 'EPIsDamageType'; ParamType1: ptDamageType),
    (Index: 738; Name: 'GetActorGunState'),
    (Index: 739; Name: 'GetVoiceLineLength'),
    (Index: 741; Name: 'ObjectTemplateItem_HasKeyword'; Paramtype1: ptKeyword),
    (Index: 742; Name: 'ObjectTemplateItem_HasUniqueKeyword'; Paramtype1: ptKeyword),
    (Index: 743; Name: 'ObjectTemplateItem_GetLevel'),
    (Index: 744; Name: 'MovementIdleMatches'; ParamType1: ptInteger; ParamType2: ptInteger),
    (Index: 745; Name: 'GetActionData'),
    (Index: 746; Name: 'GetActionDataShort'; Paramtype1: ptInteger),
    (Index: 747; Name: 'GetActionDataByte'; Paramtype1: ptInteger),
    (Index: 748; Name: 'GetActionDataFlag'; Paramtype1: ptInteger),
    (Index: 749; Name: 'ModdedItemHasKeyword'; Paramtype1: ptKeyword),
    (Index: 750; Name: 'GetAngryWithPlayer'),
    (Index: 751; Name: 'IsCameraUnderWater'),
    (Index: 753; Name: 'IsActorRefOwner'; ParamType1: ptActor),
    (Index: 754; Name: 'HasActorRefOwner'; ParamType1: ptActor),
    (Index: 756; Name: 'GetLoadedAmmoCount'),
    (Index: 757; Name: 'IsTimeSpanSunrise'),
    (Index: 758; Name: 'IsTimeSpanMorning'),
    (Index: 759; Name: 'IsTimeSpanAfternoon'),
    (Index: 760; Name: 'IsTimeSpanEvening'),
    (Index: 761; Name: 'IsTimeSpanSunset'),
    (Index: 762; Name: 'IsTimeSpanNight'),
    (Index: 763; Name: 'IsTimeSpanMidnight'),
    (Index: 764; Name: 'IsTimeSpanAnyDay'),
    (Index: 765; Name: 'IsTimeSpanAnyNight'),
    (Index: 766; Name: 'CurrentFurnitureHasKeyword'; Paramtype1: ptKeyword),
    (Index: 767; Name: 'GetWeaponEquipIndex'),
    (Index: 769; Name: 'IsOverEncumbered'),
    (Index: 770; Name: 'IsPackageRequestingBlockedIdles'),
    (Index: 771; Name: 'GetActionDataInt'),
    (Index: 772; Name: 'GetVATSRightMinusLeftAreaFree'; ParamType1: ptReference),
    (Index: 773; Name: 'GetInIronSights'; ParamType1: ptReference),
    (Index: 774; Name: 'GetActorStaggerDirection'),
    (Index: 775; Name: 'GetActorStaggerMagnitude'),
    (Index: 776; Name: 'WornCoversBipedSlot'; Paramtype1: ptInteger),
    (Index: 777; Name: 'GetInventoryValue'),
    (Index: 778; Name: 'IsPlayerInConversation'),
    (Index: 779; Name: 'IsInDialogueCamera'),
    (Index: 780; Name: 'IsMyDialogueTargetPlayer'),
    (Index: 781; Name: 'IsMyDialogueTargetActor'),
    (Index: 782; Name: 'GetMyDialogueTargetDistance'),
    (Index: 783; Name: 'IsSeatOccupied'; Paramtype1: ptKeyword),
    (Index: 784; Name: 'IsPlayerRiding'),
    (Index: 785; Name: 'IsTryingEventCamera'),
    (Index: 786; Name: 'UseLeftSideCamera'),
    (Index: 787; Name: 'GetNoteType'),
    (Index: 788; Name: 'LocationHasPlayerOwnedWorkshop'),
    (Index: 789; Name: 'IsStartingAction'),
    (Index: 790; Name: 'IsMidAction'),
    (Index: 791; Name: 'IsWeaponChargeAttack'),
    (Index: 792; Name: 'IsInWorkshopMode'),
    (Index: 793; Name: 'IsWeaponChargingHoldAttack'),
    (Index: 794; Name: 'IsEncounterAbovePlayerLevel'),
    (Index: 795; Name: 'IsMeleeAttacking'),
    (Index: 796; Name: 'GetVATSQueuedTargetsUnique'),
    (Index: 797; Name: 'GetCurrentLocationCleared'),
    (Index: 798; Name: 'IsPowered'),
    (Index: 799; Name: 'GetTransmitterDistance'),
    (Index: 800; Name: 'GetCameraPlaybackTime'),
    (Index: 801; Name: 'IsInWater'),
    (Index: 802; Name: 'GetWithinActivateDistance'; ParamType1: ptReference),
    (Index: 803; Name: 'IsUnderWater'),
    (Index: 804; Name: 'IsInSameSpace'; ParamType1: ptReference),
    (Index: 805; Name: 'LocationAllowsReset'),
    (Index: 806; Name: 'GetVATSBackRightAreaFree'; ParamType1: ptReference),
    (Index: 807; Name: 'GetVATSBackLeftAreaFree'; ParamType1: ptReference),
    (Index: 808; Name: 'GetVATSBackRightTargetVisible'; ParamType1: ptReference),
    (Index: 809; Name: 'GetVATSBackLeftTargetVisible'; ParamType1: ptReference),
    (Index: 810; Name: 'GetVATSTargetLimbVisible'; ParamType1: ptReference),
    (Index: 811; Name: 'IsPlayerListening'; Paramtype1: ptFloat),
    (Index: 812; Name: 'GetPathingRequestedQuickTurn'),
    (Index: 813; Name: 'EPIsCalculatingBaseDamage'),
    (Index: 814; Name: 'GetReanimating'),
    (Index: 817; Name: 'IsInRobotWorkbench')
  );

const
  // the tabs of a perk's conditions, by entry point
  wbPerkConditionTabs : TArray<string> = [
    { 0 Mod Breath Timer} 'Perk Owner',
    { 1 Mod My Critical Hit Chance} 'Perk Owner,Weapon,Target',
    { 2 Mod My Critical Hit Damage Mult} 'Perk Owner,Weapon,Target',
    { 3 Mod Mine Explode Chance} 'Perk Owner,Item',
    { 4 Mod Incoming Limb Damage} 'Perk Owner,Attacker,Attacker Weapon',
    { 5 Mod Book Actor Value Bonus} 'Perk Owner',
    { 6 Mod Recovered Health} 'Perk Owner',
    { 7 Set Should Attack} 'Perk Owner,Attacker',
    { 8 Mod Buy Prices} 'Perk Owner,Target',
    { 9 Add Leveled List On Death} 'Perk Owner,Target',
    {10 Set Max Carry Weight} 'Perk Owner',
    {11 Mod Addiction Chance} 'Perk Owner,Spell',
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
    {22 Mod Exp} 'Perk Owner,Weapon,Target',
    {23 Mod Telekinesis Distance} 'Perk Owner',
    {24 Mod Telekinesis Damage Mult} 'Perk Owner',
    {25 Mod Telekinesis Damage} 'Perk Owner,Target',
    {26 Mod Bashing Damage} 'Perk Owner,Target',
    {27 Mod Power Attack Action Points} 'Perk Owner,Weapon',
    {28 Mod Power Attack Damage} 'Perk Owner,Weapon,Target',
    {29 Mod Spell Magnitude} 'Perk Owner,Spell,Target',
    {30 Mod Spell Duration} 'Perk Owner,Spell,Target',
    {31 Mod Secondary Value Weight} 'Perk Owner,Spell,Target',
    {32 Mod Armor Weight} 'Perk Owner,Item',
    {33 Mod Incoming Stagger} 'Perk Owner,Attacker',
    {34 Mod Target Stagger} 'Perk Owner,Target',
    {35 Mod Weapon Attack Damage} 'Perk Owner,Weapon,Target',
    {36 Mod Incoming Weapon Damage} 'Perk Owner,Attacker,Attacker Weapon',
    {37 Mod Target Damage Resistance} 'Perk Owner,Weapon,Target',
    {38 Mod Spell Cost} 'Perk Owner,Spell',
    {39 Mod Percent Blocked} 'Perk Owner',
    {40 Mod Shield Deflect Arrow Chance} 'Perk Owner',
    {41 Mod Incoming Spell Magnitude} 'Perk Owner,Spell',
    {42 Mod Incoming Spell Duration} 'Perk Owner,Spell',
    {43 Mod Player Intimidation} 'Perk Owner,Target',
    {44 Mod Ricochet Chance} 'Perk Owner,Weapon,Target',
    {45 Mod Ricochet Damage} 'Perk Owner,Weapon,Target',
    {46 Mod Bribe Amount} 'Perk Owner,Target',
    {47 Mod Detection Light} 'Perk Owner,Target',
    {48 Mod Detection Movement} 'Perk Owner,Target',
    {49 Mod Scrap Reward Mult} 'Perk Owner',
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
    {61 Set Pickpocket Equipped Item} 'Perk Owner,Target,Item',
    {62 Set Player Gate Lockpick} 'Perk Owner',
    {63 Set Lockpick Starting Arc} 'Perk Owner',
    {64 Set Progression Picking} 'Perk Owner',
    {65 Set Lockpicks Unbreakable} 'Perk Owner',
    {66 Mod Alchemy Effectiveness} 'Perk Owner',
    {67 Apply Weapon Swing Spell} 'Perk Owner,Attacker,Attacker Weapon',
    {68 Mod Commanded Actor Limit} 'Perk Owner,Spell',
    {69 Apply Sneaking Spell} 'Perk Owner',
    {70 Mod Player Magic Slowdown} 'Perk Owner,Spell',
    {71 Mod Ward Magicka Absorption Pct} 'Perk Owner,Spell',
    {72 Mod Initial Ingredient Effects Learned} 'Perk Owner,Spell',
    {73 Purify Alchemy Ingredients} 'Perk Owner',
    {74 Set Filter Activation} 'Perk Owner,Target',
    {75 Set Dual Cast} 'Perk Owner,Spell',
    {76 Mod Outgoing Explosion Limb Damage} 'Perk Owner,Target',
    {77 Mod Enchantment Power} 'Perk Owner,Enchantment,Item',
    {78 Mod Soul Pct Captured to Weapon} 'Perk Owner,Target,Item',
    {79 Mod VATS Attack Action Points} 'Perk Owner,Weapon,Target',
    {80 Mod Reflect Damage Chance} 'Perk Owner,Weapon,Target',
    {81 Set Activate Label} 'Perk Owner,Target',
    {82 Mod Kill Experience} 'Perk Owner,Target',
    {83 Mod Poison Dose Count} 'Perk Owner,Weapon,Spell',
    {84 Set Apply Placed Item} 'Perk Owner,Target,Item',
    {85 Mod Armor Rating} 'Perk Owner,Item',
    {86 Mod lockpicking crime chance} 'Perk Owner,Locked Ref',
    {87 Mod ingredients harvested} 'Perk Owner,Item',
    {88 Mod Spell Range (Target Loc.)} 'Perk Owner,Spell',
    {89 Mod Critical Charge Mult on Ricochet} 'Perk Owner,Target',
    {90 Mod lockpicking key reward chance} 'Perk Owner,Locked Ref',
    {91 Mod Auto Lockpicking Chance} 'Perk Owner,Locked Ref',
    {92 Mod Auto Hacking Chance} 'Perk Owner,Locked Ref',
    {93 Mod Typed Weapon Attack Damage} 'Perk Owner,Weapon,Damage Type,Target',
    {94 Mod Typed Incoming Weapon Damage} 'Perk Owner,Attacker,Attacker Weapon,Damage Type',
    {95 Mod Charisma Challenge Chance} 'Perk Owner,Target',
    {96 Mod Sprint AP Drain Rate} 'Perk Owner',
    {97 Mod Drawn Weapon Weight Speed Effect} 'Perk Owner',
    {98 Set Player Gate Hacking} 'Perk Owner',
    {99 Mod Player Explosion Damage} 'Perk Owner,Weapon',
    {100 Mod Player Explosion Scale} 'Perk Owner',
    {101 Set Rads To Health Mult} 'Perk Owner',
    {102 Mod Actor Scope Stability} 'Perk Owner',
    {103 Mod Actor Grenade Speed Mult} 'Perk Owner',
    {104 Mod Explosion Force} 'Perk Owner',
    {105 Mod VATS Penetration Min Visibility} 'Perk Owner,Weapon',
    {106 Mod Rads for Rad Health Max} 'Perk Owner',
    {107 Mod VATS Player AP On Kill Chance} 'Perk Owner,Weapon,Target',
    {108 Set VATS Fill Critical Bar On Hit} 'Perk Owner,Weapon',
    {109 Mod VATS Concentrated Fire Chance Bonus} 'Perk Owner,Weapon,Target',
    {110 Mod VATS Critical Count} 'Perk Owner',
    {111 Mod VATS Hold Em Steady Bonus} 'Perk Owner,Weapon,Target',
    {112 Mod Typed Spell Magnitude} 'Perk Owner,Target,Spell,Damage Type',
    {113 Mod Typed Incoming Spell Magnitude} 'Perk Owner,Caster,Spell,Damage Type',
    {114 Set VATS Gun-Fu Num Targets For Crits} 'Perk Owner,Weapon',
    {115 Mod Outgoing Limb Damage} 'Perk Owner,Attacker,Attacker Weapon',
    {116 Mod Restore Action Cost Value} 'Perk Owner',
    {117 Mod VATS Reload Action Points} 'Perk Owner',
    {118 Mod Incoming Battery Damage} 'Perk Owner,Attacker,Attacker Weapon',
    {119 Mod VATS Critical Charge} 'Perk Owner',
    {120 Mod Exp Location} 'Perk Owner',
    {121 Mod Exp Speech} 'Perk Owner,Target',
    {122 Mod VATS Head Shot Chance} 'Perk Owner,Weapon',
    {123 Mod VATS Hit Chance} 'Perk Owner',
    {124 Mod Incoming Explosion Damage} 'Perk Owner',
    {125 Mod Ammo Health Mult} 'Perk Owner,Target',
    {126 Mod Hacking Guesses} 'Perk Owner',
    {127 Mod Terminal Lockout Time} 'Perk Owner',
    {128 Set Undetectable} 'Perk Owner,Target',
    {129 Invest In Vendor} 'Perk Owner,Target',
    {130 Mod Outgoing Limb Bash Damage} 'Perk Owner,Weapon,Target',
    {131 Set Run While Over Encumbered} 'Perk Owner',
    {132 Get Component Radar Distance} 'Perk Owner',
    {133 Show Grenade Trajectory} 'Perk Owner',
    {134 Mod Cone-of-fire Mult} 'Perk Owner,Weapon',
    {135 Mod VATS Concentrated Fire Damage Mult} 'Perk Owner',
    {136 Apply Bloody Mess Spell} 'Perk Owner,Weapon,Target',
    {137 Mod VATS Critical Fill Chance On Bank} 'Perk Owner',
    {138 Mod VATS Critical Fill Chance On Use} 'Perk Owner',
    {139 Set VATS Critical Fill On AP Reward} 'Perk Owner',
    {140 Set VATS Critical Fill On Stranger} 'Perk Owner',
    {141 Mod Gun Range Mult} 'Perk Owner,Weapon',
    {142 Mod Scope Hold Breath AP Drain Mult} 'Perk Owner',
    {143 Set Force Decapitate} 'Perk Owner,Weapon,Target',
    {144 Mod VATS Shoot Explosive Damage Mult} 'Perk Owner',
    {145 Mod Scrounger Fill Ammo Chance} 'Perk Owner,Weapon',
    {146 Set Can Explode Pants} 'Perk Owner,Target',
    {147 Set VATS Penetration Full Damage} 'Perk Owner,Weapon',
    {148 Mod VATS Gun-Fu 2nd Target Dmg Mult} 'Perk Owner,Weapon',
    {149 Mod VATS Gun-Fu 3rd Target Dmg Mult} 'Perk Owner,Weapon',
    {150 Mod VATS Gun-Fu 4th+ Target Dmg Mult} 'Perk Owner,Weapon',
    {151 Mod VATS Blitz Max Distance} 'Perk Owner,Weapon',
    {152 Set VATS Blitz Max Dmg Mult} 'Perk Owner,Weapon',
    {153 Mod VATS Blitz Dmg Bonus Dist} 'Perk Owner,Weapon',
    {154 Mod Bash Critical Chance} 'Perk Owner,Weapon',
    {155 VATS Apply Paralyzing Palm Spell} 'Perk Owner,Weapon,Target',
    {156 Null Function} ''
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
    ctCheck: if not Assigned(Desc) then Result := '<Unknown: '+aInt.ToString+'>';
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

  if Assigned(Desc) then begin
    case aType of
      ctToEditValue, ctToStr, ctToSummary: Result := Desc.Name;
    end;
  end else begin
    case aType of
      ctToEditValue, ctToSummary: Result := aInt.ToString;
      ctToStr: Result := '<Unknown: '+aInt.ToString+'>';
    end;
  end;
end;

function wbConditionFunctionToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  for var i := Low(wbConditionFunctions) to High(wbConditionFunctions) do
    with wbConditionFunctions[i] do
      if SameText(Name, aString) then begin
        Result := Index;
        Exit;
      end;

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
  if not Assigned(Desc) then
    Exit;

  var ParamType := Desc.ParamType1;
  var ParamFlag := Container.ElementByName['Type'].NativeValue;

  if ParamType in [ptReference, ptActor, ptPackage] then begin
    if ParamFlag and $02 > 0 then begin
      // except for this func when Run On = Quest Alias, then alias is param3 and package is param1
      // [INFO:00020D3C]
      if not ((Container.ElementByName['Run On'].NativeValue = 5) and (Desc.Name = 'GetIsCurrentPackage')) then
        ParamType := ptAlias;    {>>> 'use aliases' is set <<<}
      end
      else if ParamFlag and $08 > 0 then
        ParamType := ptPackdata;  {>>> 'use packdata' is set <<<}
  end;

  Result := Succ(Integer(ParamType));
end;

function wbConditionParam2Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  var Desc := wbConditionDescFromIndex(Container.ElementByName['Function'].NativeValue);
  if not Assigned(Desc) then
    Exit;

  var ParamType := Desc.ParamType2;
  var ParamFlag := Container.ElementByName['Type'].NativeValue;

  if ParamType in [ptReference, ptActor, ptPackage] then begin
    if ParamFlag and $02 > 0 then ParamType := ptAlias else {>>> 'use aliases' is set <<<}
    if ParamFlag and $08 > 0 then ParamType := ptPackdata;  {>>> 'use packdata' is set <<<}
  end;

  Result := Succ(Integer(ParamType));
end;

function TwbGameDefFO4.ConditionEventToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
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
      var slMember := TStringList.Create;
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

function TwbGameDefFO4.ConditionEventToInt(const aString: string; const aElement: IwbElement): Int64;
var
  EventFunction, EventMember: Integer;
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

  // get winning quest override except for partial forms
  if MainRecord.WinningOverride.Flags._Flags and $00004000 = 0 then
    MainRecord := MainRecord.WinningOverride
  else if MainRecord.Flags._Flags and $00004000 <> 0 then
    MainRecord := MainRecord.MasterOrSelf;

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
          var j := Stage.ElementNativeValues['INDX\Stage Index'];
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

function wbConditionQuestOverlay(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): Int64;
var
  GroupRecord: IwbGroupRecord;
  Element    : IwbElement;
begin
  Result := aInt;
  if (aInt = 0) and (aType in [ctCheck, ctLinksTo, ctToSortKey, ctToStr, ctToSummary]) then begin
    if not Assigned(aElement) then
      Exit;

    var MainRecord := aElement.ContainingMainRecord;
    if not Assigned(MainRecord) then
      Exit;

    if MainRecord.Signature = QUST then
      Result := MainRecord.FixedFormID.ToCardinal
    else if MainRecord.Signature = SCEN then begin
      Element := MainRecord.ElementBySignature[PNAM];
      if Assigned(Element) then
        Result := Element.NativeValue;
    end else if MainRecord.Signature = PACK then begin
      Element := MainRecord.ElementBySignature[QNAM];
      if Assigned(Element) then
        Result := Element.NativeValue;
    end else if MainRecord.Signature = INFO then begin
      // get DIAL for INFO
      if Supports(MainRecord.Container, IwbGroupRecord, GroupRecord) then
        if Supports(GroupRecord.ChildrenOf, IwbMainRecord, MainRecord) then
          if MainRecord.Signature = DIAL then begin
            Element := MainRecord.ElementBySignature[QNAM];
            if Assigned(Element) then
              Result := Element.NativeValue;
          end;
    end;
  end;
end;

function TwbGameDefFO4.wbGenericModel(aRequired: Boolean = False; aDontShow: TwbDontShowCallback = nil): IwbRecordMemberDef;
begin
  Result :=
    wbRStructSK([0], 'Model', [
      wbString(MODL, 'Model FileName'),
      wbModelInfo(MODT),
      wbMODC,
      wbMODS,
      wbMODF
    ]).SetSummaryKey([0])
      .SetDontShow(aDontShow)
      .SetRequired(aRequired)
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember);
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

  // get winning quest override except for partial forms
  if MainRecord.WinningOverride.Flags._Flags and $00004000 = 0 then
    MainRecord := MainRecord.WinningOverride
  else if MainRecord.Flags._Flags and $00004000 <> 0 then
    MainRecord := MainRecord.MasterOrSelf;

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
          j := Stage.ElementNativeValues['INDX\Stage Index'];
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

function wbOBTEAddonIndexToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  MainRecord, OMOD: IwbMainRecord;
  Includes, Include: IwbContainer;
  Entries, Entry: IwbContainerElementRef;
  i, j, AddonIndex: Integer;
  bFoundOverride: Boolean;
begin
  Result := '';
  case aType of
    ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
    ctCheck: begin

      AddonIndex := aInt;

      // check index override from "AddonIndex" property of Includes
      bFoundOverride := False;
      if Assigned(aElement.Container) and Supports(aElement.Container.ElementByName['Includes'], IwbContainer, Includes) then
        for i := 0 to Pred(Includes.ElementCount) do begin
          if not Supports(Includes.Elements[i], IwbContainer, Include) then
            Continue;
          if not Supports(Include.ElementLinksTo['Mod'], IwbMainRecord, OMOD) then
            Continue;
          if not Supports(OMOD.ElementByPath['DATA\Properties'], IwbContainerElementRef, Entries) then
            Continue;
          for j := 0 to Pred(Entries.ElementCount) do
            if Supports(Entries.Elements[j], IwbContainerElementRef, Entry) then
              if Entry.ElementEditValues['Property'] = 'AddonIndex' then begin
                AddonIndex := Entry.ElementNativeValues['Value 1 - Int'];
                bFoundOverride := True;
                Break;
              end;

          if bFoundOverride then
            Break;
        end;

      if AddonIndex = -1 then
        Exit;

      MainRecord := aElement.ContainingMainRecord;
      if not Assigned(MainRecord) then
        Exit;

      if Supports(MainRecord.ElementByName['Models'], IwbContainerElementRef, Entries) then
        for i := 0 to Pred(Entries.ElementCount) do
          if Supports(Entries.Elements[i], IwbContainerElementRef, Entry) then
            if Entry.ElementNativeValues['INDX'] = AddonIndex then
              Exit;

      Result := '<Warning: Invalid Addon Index ' + IntToStr(AddonIndex) + '>';
    end;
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

function wbINFOGroupDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  MainRecord: IwbMainRecord;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;
  MainRecord := aElement.GetContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  if (MainRecord.Flags._Flags and $40) > 0 then
    Result := 1;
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
    45: Result := 9; // Damage Type
    46: Result := 9; // Immunity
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

function wbSceneActionSoundDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainerElementRef;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  if not Supports(aElement.Container, IwbContainerElementRef, Container) then
    Exit;

  if Container.ElementNativeValues['ANAM'] <> 4 then
    Result := 1;
end;

function wbAECHDataDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container  : IwbContainer;
  rKNAM      : IwbElement;
  s: string;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Container := Container.Container;
  if not Assigned(Container) then
    Exit;

  rKNAM := Container.ElementBySignature['KNAM'];
  if not Assigned(rKNAM) then
    Exit;

  s := rKNAM.EditValue;

  // TODO: is using EditValue the best way to do this?
  if s = 'BSOverdrive' then
    Result := 0
  else if s = 'BSStateVariableFilter' then
    Result := 1
  else if s = 'BSDelayEffect' then
    Result := 2;
end;

function wbCLFMColorToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container  : IwbContainer;
  rFNAM      : IwbElement;
  i          : Integer;
  s          : string;
begin
  i := 0;
  Container := aElement.Container;
  if Assigned(Container) then begin
    rFNAM := Container.ElementBySignature['FNAM'];
    if Assigned(rFNAM) then
      i := rFNAM.NativeValue;
  end;

  if i and 2 <> 0 then
    s := FloatToStrF(PSingle(@aInt)^, ffFixed, 99, wbFloatDigits)
  else
    s := 'rgba(' + IntToStr(aInt and $FF) + ', ' +
                   IntToStr(aInt shr 8 and $FF) + ', ' +
                   IntToStr(aInt shr 16 and $FF) + ', ' +
                   IntToStr(aInt shr 24 and $FF) + ')';

  case aType of
    ctToStr, ctToSummary: Result := s;
    ctToSortKey: Result := IntToHex(aInt, 8);
    ctToEditValue: Result := s;
  end;
end;

function wbCLFMColorToInt(const aString: string; const aElement: IwbElement): Int64;
var
  s: string;
  value: Single;
begin
  if SameText(Copy(aString, 1, 5), 'rgba(') then begin
    s := Copy(aString, 6, Pos(')', aString) - 6);
    with TStringList.Create do try
      Delimiter := ',';
      StrictDelimiter := True;
      DelimitedText := s;
      Result := 0;
      if Count = 4 then begin
        PByte(@Result)[0] := StrToIntDef(Strings[0], 0);
        PByte(@Result)[1] := StrToIntDef(Strings[1], 0);
        PByte(@Result)[2] := StrToIntDef(Strings[2], 0);
        PByte(@Result)[3] := StrToIntDef(Strings[3], 0);
      end;
    finally
      Free;
    end;
    Exit;
  end;

  try
    value := StrToFloat(aString);
  except
    value := 0.0;
  end;

  Result := PInteger(@value)^;
end;

function wbSNDRDataDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container  : IwbContainer;
  rCNAM      : IwbElement;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Container := Container.Container;
  if not Assigned(Container) then
    Exit;

  rCNAM := Container.ElementBySignature['CNAM'];
  if not Assigned(rCNAM) then
    Exit;

  // TODO: F076 definition uses rCNAM.NativeValue = Int64($ED157AE3)
  if rCNAM.EditValue = 'AutoWeapon' then
    Result := 1;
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
     6: Result := 6;
     7: Result := 7;
    11: Result := 8;
    12: Result := 9;
    13: Result := 10;
    14: Result := 11;
    15: Result := 12;
    16: Result := 13;
    17: Result := 14;
  end;
end;

procedure wbAECHTypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  Container      : IwbContainerElementRef;
  ValueContainer : IwbContainerElementRef;
begin
  if aOldValue <> aNewValue then
    if Supports(aElement.Container, IwbContainerElementRef, Container) then
      if Supports(Container.ElementByPath['DNAM\Value'], IwbContainerElementRef, ValueContainer) then
        ValueContainer.SetToDefault;
end;

function wbBOOKTeachesDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
  i: Int64;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  i := Container.ElementByName['Flags'].NativeValue;
  if i and $01 <> 0 then
    Result := 1
  else if i and $04 <> 0 then
    Result := 2
  else if i and $10 <> 0 then
    Result := 3
  else
    Result := 0;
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

procedure wbCheckMorphKeyOrder(const aElement: IwbElement);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  Master     : IwbMainRecord;
  MasterContainer : IwbContainerElementRef;
  lKeys       : IwbContainerElementRef;
  lMasterKeys : IwbContainerElementRef;
  lValues     : IwbContainerElementRef;
  i, j, k    : Integer;
  NeedsSort  : Boolean;
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not wbTryGetContainerWithValidMainRecord(aElement, Container, MainRecord) then
      Exit;

    Master := MainRecord.Master;
    if not Assigned(Master) then
      Exit;

    if not Supports(Master, IwbContainerElementRef, MasterContainer) then
      Exit;

    if not Supports(Container.ElementBySignature['MSDK'], IwbContainerElementRef, lKeys) then
      Exit;

    if not Supports(MasterContainer.ElementBySignature['MSDK'], IwbContainerElementRef, lMasterKeys) then
      Exit;

    if lKeys.ElementCount < lMasterKeys.ElementCount then
      Exit;

    if not Supports(Container.ElementBySignature['MSDV'], IwbContainerElementRef, lValues) then
      Exit;

    if lKeys.ElementCount <> lValues.ElementCount then
      Exit;

    with TStringList.Create do try
      for i := 0 to Pred(lMasterKeys.ElementCount) do
        AddObject(lMasterKeys.Elements[i].SortKey[True], Pointer(i));
      Sorted := True;

      NeedsSort := False;
      j := lMasterKeys.ElementCount;
      for i := 0 to Pred(lKeys.ElementCount) do
        if Find(lKeys.Elements[i].SortKey[True], k) then begin
          k := Integer(Objects[k]);
          if k <> i then
            NeedsSort := True;
          lKeys.Elements[i].SortOrder := k;
          lValues.Elements[i].SortOrder := k;
        end else begin
          lKeys.Elements[i].SortOrder := j;
          lValues.Elements[i].SortOrder := j;
          Inc(j);
        end;

      if not NeedsSort then
        Exit;

      if j <> lKeys.ElementCount then
        Exit;

      lKeys.SortBySortOrder;
      lKeys.ResetMemoryOrder;
      lValues.SortBySortOrder;
      lValues.ResetMemoryOrder;
    finally
      Free;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbNPCAfterLoad(const aElement: IwbElement);
begin
  wbActorSoundsAfterLoad(aElement);
  wbCheckMorphKeyOrder(aElement);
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
  finally
    wbEndInternalEdit;
  end;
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
    Flags := Flags and ($FFFF xor $0040);
    Container.ElementNativeValues['DNAM - Data\Flags'] := Flags;

    Flags := Container.ElementNativeValues['DNAM - Data\Flags2'];
    Flags := Flags and ($FFFFFFFF xor $0100);
    Container.ElementNativeValues['DNAM - Data\Flags2'] := Flags;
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
      // expand itU8 flags to itU16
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

function TwbGameDefFO4.ObjectModPropertyEnum(const aElement: IwbElement): IwbEnumDef;
var
  MainRecord: IwbMainRecord;
  rDATA: IwbContainer;
  Signature: TwbSignature;
  FormType: Cardinal;
begin
  Result := nil;

  MainRecord := aElement.ContainingMainRecord;

  if not Assigned(MainRecord) then
    Exit;

  Signature := MainRecord.Signature;

  if Signature = OMOD then
    if Supports(MainRecord.ElementBySignature['DATA'], IwbContainer, rDATA) then begin
      FormType := rDATA.ElementNativeValues['Form Type'];
      Signature := PwbSignature(@FormType)^;
    end;

  if Signature = ARMO then
    Result := gdArmorPropertyEnum
  else if Signature = WEAP then
    Result := gdWeaponPropertyEnum
  else if Signature = NPC_ then
    Result := gdActorPropertyEnum;
end;

function ObjectModEnumToStr(const aEnum: IwbEnumDef; aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';

  if not Assigned(aEnum) then begin
    case aType of
      ctToStr, ctToSummary, ctToSortKey, ctToEditValue: Result := aInt.ToString;
    end;
    Exit;
  end;

  case aType of
    ctToStr, ctToSummary: Result := aEnum.ToString(aInt, aElement, aType = ctToSummary);
    ctToSortKey: Result := aEnum.ToSortKey(aInt, aElement);
    ctCheck: Result := aEnum.Check(aInt, aElement);
    ctToEditValue: Result := aEnum.ToEditValue(aInt, aElement);
    ctEditType: Result := 'ComboBox';
    ctEditInfo: Result := aEnum.EditInfo[aElement].ToCommaText;
  end;
end;

function TwbGameDefFO4.ObjectModPropertyToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := ObjectModEnumToStr(ObjectModPropertyEnum(aElement), aInt, aElement, aType);
end;

function TwbGameDefFO4.ObjectModPropertyToInt(const aString: string; const aElement: IwbElement): Int64;
var
  PropEnum: IwbEnumDef;
begin
  PropEnum := ObjectModPropertyEnum(aElement);

  if not Assigned(PropEnum) then begin
    Result := StrToIntDef(aString, 0);
    Exit;
  end;

  Result := PropEnum.FromEditValue(aString, aElement);
end;

function TwbGameDefFO4.ObjectModValueEnum(const aElement: IwbElement): IwbEnumDef;
begin
  Result := nil;

  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lPropName := lContainer.ElementEditValues['Property'];

  if lPropName = 'BodyPart' then
    Result := wbBodyPartTypeEnum
  else if lPropName = 'Type' then
    Result := wbWeaponAnimTypeEnum
  else if lPropName = 'ZoomDataOverlay' then
    Result := wbObjectModOverlayEnum;
end;

function TwbGameDefFO4.ObjectModValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := ObjectModEnumToStr(ObjectModValueEnum(aElement), aInt, aElement, aType);
end;

function TwbGameDefFO4.ObjectModValueToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  var lEnum := ObjectModValueEnum(aElement);
  if Assigned(lEnum) then
    Result := lEnum.FromEditValue(aString, aElement)
  else
    Result := StrToInt64(aString);
end;

function wbOMODDataFunctionTypeDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container     : IwbContainer;
  ValueType      : Integer;
begin
  Result := 0;

  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  ValueType := Container.ElementNativeValues['Value Type'];

  case ValueType of
    0: Result := 0;
    1: Result := 0;
    2: Result := 1;
    4: Result := 3;
    5: Result := 2;
    6: Result := 0;
  end;
end;

// names a record of a kind the property can not take
procedure wbOMODPropertyFormIDToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if (aType <> ctCheck) or (aValue <> '') then
    Exit;

  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lRecord: IwbMainRecord;
  if not Supports(aElement.LinksTo, IwbMainRecord, lRecord) then
    Exit;

  var lPropName := lContainer.ElementEditValues['Property'];
  var lKinds := '';

  if lPropName = 'Keywords' then
    lKinds := 'KYWD'
  else if lPropName = 'MaterialSwaps' then
    lKinds := 'MSWP'
  else if lPropName = 'Enchantments' then
    lKinds := 'ENCH'
  else if MatchStr(lPropName, ['DamageTypeValue', 'DamageTypeValues']) then
    lKinds := 'DMGT'
  else if lPropName = 'ActorValues' then
    lKinds := 'AVIF'
  else if lPropName = 'BlockMaterial' then
    lKinds := 'MATT'
  else if MatchStr(lPropName, ['BashImpactDataSet', 'ImpactDataSet']) then
    lKinds := 'IPDS'
  else if lPropName = 'ForcedInventory' then
    lKinds := 'ALCH,AMMO,ARMO,BOOK,COBJ,INGR,KEYM,LIGH,LVLI,MISC,NOTE,WEAP'
  else if lPropName = 'ZoomData' then
    lKinds := 'ZOOM'
  else if lPropName = 'ZoomDataImageSpace' then
    lKinds := 'IMAD,IMGS'
  else if lPropName = 'EquipSlot' then
    lKinds := 'EQUP'
  else if MatchStr(lPropName, ['AttackSound', 'AttackSound2D', 'AttackLoop', 'AttackFailSound', 'IdleSound', 'EquipSound', 'UnEquipSound', 'FastEquipSound']) then
    lKinds := 'SNDR'
  else if lPropName = 'OverrideProjectile' then
    lKinds := 'PROJ'
  else if lPropName = 'Ammo' then
    lKinds := 'AMMO'
  else if lPropName = 'NPCAmmoList' then
    lKinds := 'LVLI'
  else if lPropName = 'CritEffect' then
    lKinds := 'SPEL'
  else if lPropName = 'AimModel' then
    lKinds := 'AMDL';

  if (lKinds <> '') and not MatchStr(string(lRecord.Signature), lKinds.Split([','])) then
    aValue := Format('Found a %s reference, expected for %s: %s', [string(lRecord.Signature), lPropName, lKinds]);
end;

function wbOMODDataPropertyValue1Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lContainer: IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  var lValueType := lContainer.ElementNativeValues['Value Type'];

  case lValueType of
    0: Result := 1;
    1: Result := 2;
    2: Result := 3;
    4, 6: Result := 4;
    5: begin
      var lPropName := lContainer.ElementEditValues['Property'];

      if lPropName = 'SoundLevel'    then Result := 6 else
      if lPropName = 'StaggerValue'  then Result := 7 else
      if lPropName = 'HitBehaviour'  then Result := 8 else
                                          Result := 5;
    end;
  end;
end;

function wbOMODDataPropertyValue2Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container     : IwbContainer;
  ValueType      : Integer;
begin
  Result := 0;

  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  ValueType := Container.ElementNativeValues['Value Type'];

  case ValueType of
    0: Result := 1;
    1: Result := 2;
    2: Result := 3;
    4: Result := 1;
    6: Result := 2;
  end;
end;

function wbCELLCombinedRefsCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
var
  Container       : IwbContainer;
begin
  Result := 0;
  // the counter is double of entries (each member of struct is counted)
  if Supports(aElement.Container, IwbContainer, Container) then
    Result := Container.ElementNativeValues['References Count'] div 2;
end;

procedure wbCELLCombinedRefsAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  Element         : IwbElement;
  Container       : IwbContainer;
  SelfAsContainer : IwbContainer;
begin
  // the counter is double of entries (each member of struct is counted)
  if aElement.ContextObj.BeginInternalEdit(True) then try
    if not Supports(aElement.Container, IwbContainer, Container) then
      Exit;

    if not Supports(aElement, IwbContainer, SelfAsContainer) then
      Exit;

    Element := Container.ElementByName['References Count'];
    if Assigned(Element) then try
      if (Element.GetNativeValue <> (SelfAsContainer.GetElementCount * 2)) then
        Element.SetNativeValue(SelfAsContainer.GetElementCount * 2);
    except
      // TODO: yikes, suppressing exceptions?
    end;
  finally
    wbEndInternalEdit;
  end;
end;

function wbCombinedMeshIDToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Cell: IwbMainRecord;
  MasterFolder: string;
begin
  Result := IntToHex(aInt, 8);

  case aType of
    ctToStr, ctToSummary, ctToEditValue: begin
      Cell := aElement.ContainingMainRecord;
      if not Assigned(Cell) then
        Exit;

      Cell := Cell.MasterOrSelf;
      MasterFolder := '';
      if Assigned(Cell._File) and (Cell._File.LoadOrder > 0) then
        MasterFolder := Cell._File.FileName + '\';

      Result := 'Precombined\' + MasterFolder + Cell.FormID.ChangeFileID(aElement.ContextObj.SlotLayout, TwbFileID.CreateFull(0)).ToString + '_' + Result + '_OC.nif';
    end;
    ctCheck: Result := '';
  end;
end;

function wbCombinedMeshIDToInt(const aString: string; const aElement: IwbElement): Int64;
var
  s, f: string;
  i: Integer;
begin
  Result := 0;

  // hex number between first and second underscore in the file name
  f := ExtractFileName(aString);
  i := Pos('_', f);
  if not (i <> 0) then
    Exit;

  s := Copy(f, i + 1, Length(f) - i);
  i := Pos('_', s);
  if not (i <> 0) then
    Exit;

  s := Copy(s, 1, i - 1);
  if Length(s) = 8 then try
    Result := StrToInt64('$' + s);
  except
    // TODO: yikes, suppressing exceptions?
  end;
end;

function wbREFRRecordFlagsDecider(const aElement: IwbElement): Integer;
var
  MainRecord : IwbMainRecord;
  NameRec    : IwbElement;
begin
  Result := 0;

  if not wbTryGetContainingMainRecord(aElement, MainRecord) then
    Exit;

  NameRec := MainRecord.ElementBySignature[NAME];
  if not wbTryGetMainRecord(NameRec, MainRecord) then
    Exit;

  if (MainRecord.Signature = ACTI) or
     (MainRecord.Signature = STAT) or
     (MainRecord.Signature = SCOL) or
     (MainRecord.Signature = TREE)
  then
    Result := 1
  else if
     (MainRecord.Signature = CONT) or
     (MainRecord.Signature = TERM)
  then
    Result := 2
  else if MainRecord.Signature = DOOR then
    Result := 3
  else if MainRecord.Signature = LIGH then
    Result := 4
  else if MainRecord.Signature = MSTT then
    Result := 5
  else if MainRecord.Signature = ADDN then
    Result := 6
  else if
     (MainRecord.Signature = SCRL) or
     (MainRecord.Signature = AMMO) or
     (MainRecord.Signature = ARMO) or
     (MainRecord.Signature = BOOK) or
     (MainRecord.Signature = INGR) or
     (MainRecord.Signature = KEYM) or
     (MainRecord.Signature = MISC) or
     (MainRecord.Signature = FURN) or
     (MainRecord.Signature = WEAP) or
     (MainRecord.Signature = ALCH)
  then
    Result := 7;
end;

function wbIntToHexStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  case aType of
    ctToStr, ctToSummary, ctToSortKey, ctToEditValue: Result := IntToHex(aInt, 8);
  else
    Result := '';
  end;
end;

function wbHexStrToInt(const aString: string; const aElement: IwbElement): Int64;
var
  s: string;
  i: integer;
begin
  // ignore anything after space or :
  i := Pos(' ', aString);
  if i = 0 then
    i := Pos(':', aString);

  if i <> 0 then
    s := Copy(aString, 1, i - 1)
  else
    s := aString;

  try
    Result := StrToInt64('$' + s);
  except
    Result := 0;
  end;
end;

function wbMorphValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;

  function GetCached(const aRaceID: string; aFemale: boolean): PwbFaceGenFeature;
  begin
    Result := aElement.ContextObj.FaceGenCache.Cached(fgkMorphValues, aRaceID, aFemale);
  end;

var
  Actor, Race       : IwbMainRecord;
  Element           : IwbElement;
  Container, Entry  : IwbContainerElementRef;
  Container2, Entry2: IwbContainerElementRef;
  Female, Female2   : Boolean;
  RaceID, EntryName : string;
  Cache             : PwbFaceGenFeature;
  Index             : Cardinal;
  i, j, k           : integer;
  slList            : TStringList;
begin
  // defaults
  case aType of
    ctToStr, ctToSummary: Result := IntToHex64(aInt, 8);
    ctToEditValue: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctCheck: Result := '<Warning: Could not resolve morph index ' + IntToHex64(aInt, 8) + '>';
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

    slList := TStringList.Create;

    for i := 0 to 1 do begin

      Female2 := i = 1;
      Cache := aElement.ContextObj.FaceGenCache.Append(fgkMorphValues, RaceID, Female2);

      slList.Clear;

      if not Female2 then
        Element := Race.ElementByName['Male Morph Groups']
      else
        Element := Race.ElementByName['Female Morph Groups'];

      // iterate over morph groups
      if Supports(Element, IwbContainerElementRef, Container) then
        for j := 0 to Pred(Container.ElementCount) do begin
          if not Supports(Container.Elements[j], IwbContainerElementRef, Entry) then
            Break;

          // group name
          EntryName := Entry.ElementEditValues['MPGN'];

          // iterate over morph group presets
          if not Supports(Entry.ElementByName['Morph Presets'], IwbContainerElementRef, Container2) then
            Continue;

          for k := 0 to Pred(Container2.ElementCount) do
            if Supports(Container2.Elements[k], IwbContainerElementRef, Entry2) then
              slList.AddObject(
                EntryName + ' - ' + Entry2.ElementEditValues['MPPN'],
                TObject(Cardinal(Int64(Entry2.ElementNativeValues['MPPI'])))
              );
        end;

      // append morph values, same for both sexes
      if Supports(Race.ElementByName['Morph Values'], IwbContainerElementRef, Container) then
        for j := 0 to Pred(Container.ElementCount) do
          if Supports(Container.Elements[j], IwbContainerElementRef, Entry) then
            slList.AddObject(
              Entry.ElementEditValues['MSM0'] + '/' + Entry.ElementEditValues['MSM1'],
              TObject(Cardinal(Int64(Entry.ElementNativeValues['MSID'])))
            );

      SetLength(Cache.Entries, slList.Count);

      for j := 0 to Pred(slList.Count) do begin
        Cache.Entries[j].Index := Cardinal(slList.Objects[j]);
        Cache.Entries[j].Name := slList[j];
      end;

    end;

    slList.Free;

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
        Result := IntToHex64(aInt, 8) + ' ' + EntryName
      else begin
        Result := IntToHex64(aInt, 8);
        if aType = ctToStr then
          Result := Result  + ' <Morph index [' + IntToHex64(aInt, 8) + '] not found in ' + Race.Name + '>';
      end;
    end;
    ctCheck: begin
      if EntryName = '' then
        Result := '<Morph index [' + IntToHex(aInt, 8) + '] not found in ' + Race.Name + '>'
      else
        Result := '';
    end;
    ctEditType: Result := 'ComboBox';
    ctEditInfo: begin
      Result := '';
      if Length(Cache.Entries) <> 0 then
        for i := Low(Cache.Entries) to High(Cache.Entries) do begin
          if Result <> '' then Result := Result + ',';
          Result := Result +  '"' + IntToHex(Cache.Entries[i].Index, 8) + ' ' + Cache.Entries[i].Name + '"';
        end;
    end;
  end;
end;

function wbFaceMorphToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
  function GetCached(const aRaceID: string; aFemale: boolean): PwbFaceGenFeature;
  begin
    Result := aElement.ContextObj.FaceGenCache.Cached(fgkFaceMorphs, aRaceID, aFemale);
  end;

var
  Actor, Race       : IwbMainRecord;
  Element           : IwbElement;
  Container, Entry  : IwbContainerElementRef;
  Female, Female2   : Boolean;
  RaceID, EntryName : string;
  Cache             : PwbFaceGenFeature;
  Index             : Cardinal;
  i, j              : integer;
begin
  // defaults
  case aType of
    ctToStr, ctToSummary: Result := IntToHex64(aInt, 8);
    ctToEditValue: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctCheck: Result := '<Warning: Could not resolve face morph index ' + IntToHex64(aInt, 8) + '>';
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
      Cache := aElement.ContextObj.FaceGenCache.Append(fgkFaceMorphs, RaceID, Female2);

      if not Female2 then
        Element := Race.ElementByName['Male Face Morphs']
      else
        Element := Race.ElementByName['Female Face Morphs'];

      if not Supports(Element, IwbContainerElementRef, Container) then
        Continue;

      SetLength(Cache.Entries, Container.ElementCount);

      for j := 0 to Pred(Container.ElementCount) do begin
        if not Supports(Container.Elements[j], IwbContainerElementRef, Entry) then
          Break;
        Cache.Entries[j].Index := Entry.ElementNativeValues['FMRI'];
        Cache.Entries[j].Name := Entry.ElementEditValues['FMRN'];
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
        Result := IntToHex64(aInt, 8) + ' ' + EntryName
      else begin
        Result := IntToHex64(aInt, 8);
        if aType = ctToStr then
          Result := Result + ' <Face morph index [' + IntToHex64(aInt,8) + '] not found in ' + Race.Name + '>';
      end;
    end;
    ctCheck: begin
      if EntryName = '' then
        Result := '<Face morph index [' + IntToHex(aInt, 8) + '] not found in ' + Race.Name + '>'
      else
        Result := '';
    end;
    ctEditType: Result := 'ComboBox';
    ctEditInfo: begin
      Result := '';
      if Length(Cache.Entries) <> 0 then
        for i := Low(Cache.Entries) to High(Cache.Entries) do begin
          if Result <> '' then Result := Result + ',';
          Result := Result +  '"' + IntToHex(Cache.Entries[i].Index, 8) + ' ' + Cache.Entries[i].Name + '"';
        end;
    end;
  end;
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
  Container2, Entry2: IwbContainerElementRef;
  Female, Female2   : Boolean;
  RaceID, EntryName : string;
  Cache             : PwbFaceGenFeature;
  Index             : Cardinal;
  i, j, k           : integer;
  slList            : TStringList;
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

    slList := TStringList.Create;

    for i := 0 to 1 do begin
      Female2 := i = 1;
      Cache := aElement.ContextObj.FaceGenCache.Append(fgkTintLayers, RaceID, Female2);

      if not Female2 then
        Element := Race.ElementByName['Male Tint Layers']
      else
        Element := Race.ElementByName['Female Tint Layers'];

      if not Supports(Element, IwbContainerElementRef, Container) then
        Continue;

      slList.Clear;

      // iterate over tint groups
      for j := 0 to Pred(Container.ElementCount) do begin
        if not Supports(Container.Elements[j], IwbContainerElementRef, Entry) then
          Continue;

        // iterate over tint group options
        if not Supports(Entry.ElementByName['Options'], IwbContainerElementRef, Container2) then
          Continue;

        for k := 0 to Pred(Container2.ElementCount) do
          if Supports(Container2.Elements[k], IwbContainerElementRef, Entry2) then
            slList.AddObject(
              Entry.ElementEditValues['TTGP'] + ' - ' + Entry2.ElementEditValues['TTGP'],
              TObject(Cardinal(Entry2.ElementNativeValues['TETI\Index']))
            );
      end;

      SetLength(Cache.Entries, slList.Count);

      for j := 0 to Pred(slList.Count) do begin
        Cache.Entries[j].Index := Cardinal(slList.Objects[j]);
        Cache.Entries[j].Name := slList[j];
      end;
    end;

    slList.Free;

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

// Do this terribleness because fallout4.esm has some junk values
function wbReadBehavior(aInt: Int64): Int64;
begin
  if aInt > 3 then
    Result := 3
  else
    Result := aInt;
end;

procedure wbSCENBehaviorEnumAfterLoad(const aElement: IwbElement);
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if aElement.GetNativeValue > $00000003 then
      aElement.SetNativeValue($00000003);
  finally
    wbEndInternalEdit;
  end;
end;

function TwbGameDefFO4.wbTintTemplateGroups(const aName: string): IwbSubRecordArrayDef;
var
  wbTintTemplateGroup: IwbRecordMemberDef;
  wbTintTemplateOption: IwbRecordMemberDef;
begin
  wbTintTemplateOption :=
    wbRStruct('Option', [
      wbStruct(TETI, 'Index', [
        wbInteger('Slot', itU16, wbEnum([
          'Forehead Mask',
          'Eyes Mask',
          'Nose Mask',
          'Ears Mask',
          'Cheeks Mask',
          'Mouth Mask',
          'Neck Mask',
          'Lip Color',
          'Cheek Color',
          'Eyeliner',
          'Eye Socket Upper',
          'Eye Socket Lower',
          'Skin Tone',
          'Paint',
          'Laugh Lines',
          'Cheek Color Lower',
          'Nose',
          'Chin',
          'Neck',
          'Forehead',
          'Dirt',
          'Scars',
          'Face Detail',
          'Brows',
          'Wrinkles',
          'Beards'
        ])).IncludeFlag(dfSummaryNoName),
        wbInteger('Index', itU16)
      ]).SetSummaryKeyOnValue([0, 1])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbLString(TTGP, 'Name', 0, cpTranslate),
      wbInteger(TTEF, 'Flags', itU16, wbFlags([
        'On/Off only',
        'Chargen Detail',
        'Takes Skin Tone'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbConditions,
      wbRArray('Textures', wbString(TTET, 'Texture')),
      wbInteger(TTEB, 'Blend Operation', itU32, wbBlendOperationEnum),
      wbArray(TTEC, 'Template Colors', wbStruct('Template Color', [
        wbFormIDCk('Color', [CLFM]),
        wbFloat('Alpha'),
        wbInteger('Template Index', itU16),
        wbInteger('Blend Operation', itU32, wbBlendOperationEnum)
      ]).SetSummaryKey([2, 0, 1, 3])
        .SetSummaryMemberPrefixSuffix(2, '[', ']')
        .SetSummaryMemberPrefixSuffix(1, 'Alpha ', ',')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
      wbFloat(TTED, 'Default')
    ]).SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '(', ')')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName);

  wbTintTemplateGroup :=
    wbRStruct('Group', [
      wbLString(TTGP, 'Group Name', 0, cpTranslate),
      wbRArray('Options', wbTintTemplateOption),
      wbInteger(TTGE, 'Category Index', itU32)
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName);

  Result := wbRArray(aName, wbTintTemplateGroup);
end;

function wbMorphGroups(const aName: string): IwbSubRecordArrayDef;
begin
  Result :=
    wbRArray(aName,
      wbRStruct('Morph Group', [
        wbString(MPGN, 'Name'),
        wbInteger(MPPC, 'Count', itU32, nil, cpBenign),
        wbRArray('Morph Presets',
          wbRStruct('Morph Preset', [
            wbInteger(MPPI, 'Index', itU32, wbIntToHexStr, wbHexStrToInt),
            wbLString(MPPN, 'Name', 0, cpTranslate),
            wbString(MPPM, 'Morph'),
            wbFormIDCk(MPPT, 'Texture', [TXST]),
            wbInteger(MPPF, 'Playable', itU8, wbBoolEnum)
          ]).SetSummaryKey([0, 1])
            .SetSummaryMemberPrefixSuffix(0, '[', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)).SetCountPath(MPPC),
        wbInteger(MPPK, 'Mask', itU16, wbEnum ([], [                                                       //Maps to Faceregion tint groups (male and female)

      //Male
      1171, 'Male Forehead Mask',
      1172, 'Male Eyes Mask',
      1173, 'Male Nose Mask',
      1174, 'Male Ears Mask',
      1175, 'Male Cheeks Mask',
      1176, 'Male Mouth Mask',
      1177, 'Male Neck Mask',
      //Female
      1221, 'Female Forehead Mask',
      1222, 'Female Eyes Mask',
      1223, 'Female Nose Mask',
      1224, 'Female Ears Mask',
      1225, 'Female Cheeks Mask',
      1226, 'Female Mouth Mask',
      1227, 'Female Neck Mask',
      65535, 'None'
    ])),
        wbArray(MPGS, 'Morph Group Sliders', wbInteger('Index', itU32, wbIntToHexStr, wbHexStrToInt))
      ]).SetSummaryKey([0])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    );
end;

function TwbGameDefFO4.wbFaceMorphs(const aName: string): IwbSubRecordArrayDef;
begin
  Result :=
    wbRArray(aName,
      wbRStruct('Face Morph', [
        wbInteger(FMRI, 'Index', itU32, wbIntToHexStr, wbHexStrToInt),
        wbLString(FMRN, 'Name')
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '[', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    );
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


procedure TwbGameDefFO4.ReferenceRecord(const aSignature: TwbSignature; const aName: string);
begin
  RegisterRefRecordDef(aSignature, aName,
    wbFlags(wbFlagsList([
      {0x00000080}  7, 'Turn Off Fire',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x10000000} 28, 'Reflected By Auto Water',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'No Respawn'
    ], True, True)), [
    wbEDID,
    wbVMAD,
    wbFormIDCk(NAME, 'Projectile', [PROJ, HAZD]),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),
    wbFloat(XHTW, 'Head-Tracking Weight'),
    wbFloat(XFVC, 'Favor Cost'),
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [ACHR, REFR]),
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
    wbRArrayS('Linked References',
      wbStructSK(XLKR, [0], 'Linked Reference', [
        wbFormIDCk('Keyword/Ref', [KYWD, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbFormIDCk('Ref', sigReferences)
      ]).SetOptionalFrom(1)
        .SetSummaryKeyOnValue([0, 1])
        .SetSummaryDelimiterOnValue(': ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', sigReferences),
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
    wbFormIDCk(XASP, 'Acoustic Parent', [REFR]),
    wbEmpty(XATP, 'Activation Point'),
    wbInteger(XAMC, 'Ammo Count', itU32),
    wbEmpty(XLKT, 'Linked Ref Transient'),
    wbFormIDCk(XLYR, 'Layer', [LAYR]),
    wbFormIDCk(XMSP, 'Material Swap', [MSWP]),
    wbFormIDCk(XRFG, 'Reference Group', [RFGP]),
    wbStruct(XCVR, 'Water Current Zone Data', [
      wbFloat('Unknown'),
      wbFloat('Unknown'),
      wbFloat('Unknown')
    ]),
    wbXESP,
    wbOwnership,
    wbRagdoll,
    wbInteger(XHLT, 'Health %', itU32),
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),
    wbEmpty(XIS2, 'Ignored by Sandbox'),
    wbArray(XLRT, 'Location Ref Type', wbFormIDCk('Ref', [LCRT, NULL])).SetSummaryName('Location Ref Types'),
    wbFormIDCk(XLRL, 'Location Reference', [LCRT, LCTN, NULL], False, cpBenignIfAdded),
    wbXSCL,
    wbXLOD,
    wbVec3PosRot(DATA).SetRequired,
    wbString(MNAM, 'Comments')
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;
end;

procedure TwbGameDefFO4.Define;
var
  a, b, c: TVarRecs;
begin
  gdRecordFlags := wbInteger('Record Flags', itU32, wbFlags(wbFlagsList([])));

  gdMainRecordHeader := wbRecordHeader(RecordFlags);

  gdSizeOfMainRecordStruct := 24;

  wbNull := wbUnused(-255);
  wbLLCT := wbInteger(LLCT, 'Count', itU8, nil, cpBenign);
  wbCITC := wbInteger(CITC, 'Condition Count', itU32, nil, cpBenign);
  wbCITCReq := wbInteger(CITC, 'Condition Count', itU32, nil, cpBenign, True);
  wbLVLD := wbInteger(LVLD, 'Chance None', itU8, nil, cpNormal, True);

  wbSPCT := wbInteger(SPCT, 'Count', itU32, nil, cpBenign);
  wbSPLO := wbFormIDCk(SPLO, 'Actor Effect', [SPEL, LVSP]);
  wbSPLOs := wbRArrayS('Actor Effects', wbSPLO).SetCountPath(SPCT);

  //wbActorValue := wbInteger('Actor Value', itS32, wbActorValueEnum);
  wbActorValue := wbFormIDCkNoReach('Actor Value', [AVIF, NULL]);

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
        wbFormIDCk('Item', sigBaseObjects),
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
  wbCNTOs := wbRArrayS('Items', wbCNTO).SetCountPath(COCT);

  {>>> When NAME is user defined these will be incorrect <<<}
  wbBipedObjectEnum := wbEnum([
    '30 - Hair Top',
    '31 - Hair Long',
    '32 - FaceGen Head',
    '33 - BODY',
    '34 - L Hand',
    '35 - R Hand',
    '36 - [U] Torso',
    '37 - [U] L Arm',
    '38 - [U] R Arm',
    '39 - [U] L Leg',
    '40 - [U] R Leg',
    '41 - [A] Torso',
    '42 - [A] L Arm',
    '43 - [A] R Arm',
    '44 - [A] L Leg',
    '45 - [A] R Leg',
    '46 - Headband',
    '47 - Eyes',
    '48 - Beard',
    '49 - Mouth',
    '50 - Neck',
    '51 - Ring',
    '52 - Scalp',
    '53 - Decapitation',
    '54 - Unnamed',
    '55 - Unnamed',
    '56 - Unnamed',
    '57 - Unnamed',
    '58 - Unnamed',
    '59 - Shield',
    '60 - Pipboy',
    '61 - FX'
  ], [
    -1, 'None'
  ]);

  wbBipedObjectFlags := wbFlags([
    {0x00000001} '30 - Hair Top',
    {0x00000002} '31 - Hair Long',
    {0x00000004} '32 - FaceGen Head',
    {0x00000008} '33 - BODY',
    {0x00000010} '34 - L Hand',
    {0x00000020} '35 - R Hand',
    {0x00000040} '36 - [U] Torso',
    {0x00000080} '37 - [U] L Arm',
    {0x00000100} '38 - [U] R Arm',
    {0x00000200} '39 - [U] L Leg',
    {0x00000400} '40 - [U] R Leg',
    {0x00000800} '41 - [A] Torso',
    {0x00001000} '42 - [A] L Arm',
    {0x00002000} '43 - [A] R Arm',
    {0x00004000} '44 - [A] L Leg',
    {0x00008000} '45 - [A] R Leg',
    {0x00010000} '46 - Headband',
    {0x00020000} '47 - Eyes',
    {0x00040000} '48 - Beard',
    {0x00080000} '49 - Mouth',
    {0x00100000} '50 - Neck',
    {0x00200000} '51 - Ring',
    {0x00400000} '52 - Scalp',
    {0x00800000} '53 - Decapitation',
    {0x01000000} '54 - Unnamed',
    {0x02000000} '55 - Unnamed',
    {0x04000000} '56 - Unnamed',
    {0x08000000} '57 - Unnamed',
    {0x10000000} '58 - Unnamed',
    {0x20000000} '59 - Shield',
    {0x40000000} '60 - Pipboy',
    {0x80000000} '61 - FX'
  ], True);

  wbFirstPersonFlagsU32 := wbInteger('First Person Flags', itU32, wbBipedObjectFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbBOD2 := wbStruct(BOD2, 'Biped Body Template', [
    wbFirstPersonFlagsU32
  ], cpNormal, False)
  .SetSummaryKeyOnValue([0])
  .SetSummaryPrefixSuffixOnValue(0, '(', ')')
  .IncludeFlagOnValue(dfSummaryMembersNoName);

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
      {0x01} 'POM Shadows',
      {0x02} 'Alpha - Blending',
      {0x04} 'Alpha - Testing',
      {0x08} 'No Subtextures',
      {0x10} 'Multiplicative Blending'
    ], True)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger('Alpha Threshold?', itU16),
    wbByteColors('Color')
  ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 8, 9, 7])
    .SetSummaryPrefixSuffixOnValue(0, 'Width ', '')
    .SetSummaryPrefixSuffixOnValue(1, 'to ', ',')
    .SetSummaryPrefixSuffixOnValue(2, 'Height ', '')
    .SetSummaryPrefixSuffixOnValue(3, 'to ', ',')
    .SetSummaryPrefixSuffixOnValue(4, 'Depth ', ',')
    .SetSummaryPrefixSuffixOnValue(5, 'Shininess ', ',')
    .SetSummaryPrefixSuffixOnValue(6, 'Parallax (', '),')
    .SetSummaryPrefixSuffixOnValue(8, 'Alpha Threshold? ', ',')
    .SetSummaryPrefixSuffixOnValue(7, '{', '}')
    .SetSummaryDelimiterOnValue(' ')
    .IncludeFlagOnValue(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);

  IgnoreRecords.Add(XXXX);

  wbSoundLevelEnum := wbEnum([
     'Loud',
     'Normal',
     'Silent',
     'Very Loud',
     'Quiet'
    ]);

  wbEntryPointsEnum := wbEnum([
    { 0} 'Mod Breath Timer',
    { 1} 'Mod My Critical Hit Chance',
    { 2} 'Mod My Critical Hit Damage Mult',
    { 3} 'Mod Mine Explode Chance',
    { 4} 'Mod Incoming Limb Damage',
    { 5} 'Mod Book Actor Value Bonus',
    { 6} 'Mod Recovered Health',
    { 7} 'Set Should Attack',
    { 8} 'Mod Buy Prices',
    { 9} 'Add Leveled List On Death',
    {10} 'Set Max Carry Weight',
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
    {22} 'Mod Exp',
    {23} 'Mod Telekinesis Distance',
    {24} 'Mod Telekinesis Damage Mult',
    {25} 'Mod Telekinesis Damage',
    {26} 'Mod Bashing Damage',
    {27} 'Mod Power Attack Action Points',
    {28} 'Mod Power Attack Damage',
    {29} 'Mod Spell Magnitude',
    {30} 'Mod Spell Duration',
    {31} 'Mod Secondary Value Weight',
    {32} 'Mod Armor Weight',
    {33} 'Mod Incoming Stagger',
    {34} 'Mod Target Stagger',
    {35} 'Mod Weapon Attack Damage',
    {36} 'Mod Incoming Weapon Damage',
    {37} 'Mod Target Damage Resistance',
    {38} 'Mod Spell Cost',
    {39} 'Mod Percent Blocked',
    {40} 'Mod Shield Deflect Arrow Chance',
    {41} 'Mod Incoming Spell Magnitude',
    {42} 'Mod Incoming Spell Duration',
    {43} 'Mod Player Intimidation',
    {44} 'Mod Ricochet Chance',
    {45} 'Mod Ricochet Damage',
    {46} 'Mod Bribe Amount',
    {47} 'Mod Detection Light',
    {48} 'Mod Detection Movement',
    {49} 'Mod Scrap Reward Mult',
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
    {61} 'Set Pickpocket Equipped Item',
    {62} 'Set Player Gate Lockpick',
    {63} 'Set Lockpick Starting Arc',
    {64} 'Set Progression Picking',
    {65} 'Set Lockpicks Unbreakable',
    {66} 'Mod Alchemy Effectiveness',
    {67} 'Apply Weapon Swing Spell',
    {68} 'Mod Commanded Actor Limit',
    {69} 'Apply Sneaking Spell',
    {70} 'Mod Player Magic Slowdown',
    {71} 'Mod Ward Magicka Absorption Pct',
    {72} 'Mod Initial Ingredient Effects Learned',
    {73} 'Purify Alchemy Ingredients',
    {74} 'Set Filter Activation',
    {75} 'Set Dual Cast',
    {76} 'Mod Outgoing Explosion Limb Damage',
    {77} 'Mod Enchantment Power',
    {78} 'Mod Soul Pct Captured to Weapon',
    {79} 'Mod VATS Attack Action Points',
    {80} 'Mod Reflect Damage Chance',
    {81} 'Set Activate Label',
    {82} 'Mod Kill Experience',
    {83} 'Mod Poison Dose Count',
    {84} 'Set Apply Placed Item',
    {85} 'Mod Armor Rating',
    {86} 'Mod lockpicking crime chance',
    {87} 'Mod ingredients harvested',
    {88} 'Mod Spell Range (Target Loc.)',
    {89} 'Mod Critical Charge Mult on Ricochet',
    {90} 'Mod lockpicking key reward chance',
    {91} 'Mod Auto Lockpicking Chance',
    {92} 'Mod Auto Hacking Chance',
    {93} 'Mod Typed Weapon Attack Damage',
    {94} 'Mod Typed Incoming Weapon Damage',
    {95} 'Mod Charisma Challenge Chance',
    {96} 'Mod Sprint AP Drain Rate',
    {97} 'Mod Drawn Weapon Weight Speed Effect',
    {98} 'Set Player Gate Hacking',
    {99} 'Mod Player Explosion Damage',
   {100} 'Mod Player Explosion Scale',
   {101} 'Set Rads To Health Mult',
   {102} 'Mod Actor Scope Stability',
   {103} 'Mod Actor Grenade Speed Mult',
   {104} 'Mod Explosion Force',
   {105} 'Mod VATS Penetration Min Visibility',
   {106} 'Mod Rads for Rad Health Max',
   {107} 'Mod VATS Player AP On Kill Chance',
   {108} 'Set VATS Fill Critical Bar On Hit',
   {109} 'Mod VATS Concentrated Fire Chance Bonus',
   {110} 'Mod VATS Critical Count',
   {111} 'Mod VATS Hold Em Steady Bonus',
   {112} 'Mod Typed Spell Magnitude',
   {113} 'Mod Typed Incoming Spell Magnitude',
   {114} 'Set VATS Gun-Fu Num Targets For Crits',
   {115} 'Mod Outgoing Limb Damage',
   {116} 'Mod Restore Action Cost Value',
   {117} 'Mod VATS Reload Action Points',
   {118} 'Mod Incoming Battery Damage',
   {119} 'Mod VATS Critical Charge',
   {120} 'Mod Exp Location',
   {121} 'Mod Exp Speech',
   {122} 'Mod VATS Head Shot Chance',
   {123} 'Mod VATS Hit Chance',
   {124} 'Mod Incoming Explosion Damage',
   {125} 'Mod Ammo Health Mult',
   {126} 'Mod Hacking Guesses',
   {127} 'Mod Terminal Lockout Time',
   {128} 'Set Undetectable',
   {129} 'Invest In Vendor',
   {130} 'Mod Outgoing Limb Bash Damage',
   {131} 'Set Run While Over Encumbered',
   {132} 'Get Component Radar Distance',
   {133} 'Show Grenade Trajectory',
   {134} 'Mod Cone-of-fire Mult',
   {135} 'Mod VATS Concentrated Fire Damage Mult',
   {136} 'Apply Bloody Mess Spell',
   {137} 'Mod VATS Critical Fill Chance On Bank',
   {138} 'Mod VATS Critical Fill Chance On Use',
   {139} 'Set VATS Critical Fill On AP Reward',
   {140} 'Set VATS Critical Fill On Stranger',
   {141} 'Mod Gun Range Mult',
   {142} 'Mod Scope Hold Breath AP Drain Mult',
   {143} 'Set Force Decapitate',
   {144} 'Mod VATS Shoot Explosive Damage Mult',
   {145} 'Mod Scrounger Fill Ammo Chance',
   {146} 'Set Can Explode Pants',
   {147} 'Set VATS Penetration Full Damage',
   {148} 'Mod VATS Gun-Fu 2nd Target Dmg Mult',
   {149} 'Mod VATS Gun-Fu 3rd Target Dmg Mult',
   {150} 'Mod VATS Gun-Fu 4th+ Target Dmg Mult',
   {151} 'Mod VATS Blitz Max Distance',
   {152} 'Set VATS Blitz Max Dmg Mult',
   {153} 'Mod VATS Blitz Dmg Bonus Dist',
   {154} 'Mod Bash Critical Chance',
   {155} 'VATS Apply Paralyzing Palm Spell',
   {156} 'Mod Fatigue for Fatigue AP Max',
   {157} 'Set Fatigue to AP Mult'
  ]);

  wbEquipType := wbFlags([
    {0x00000001} 'Hand To Hand Melee',
    {0x00000002} 'One Hand Sword',
    {0x00000004} 'One Hand Dagger',
    {0x00000008} 'One Hand Axe',
    {0x00000010} 'One Hand Mace',
    {0x00000020} 'Two Hand Sword',
    {0x00000040} 'Two Hand Axe',
    {0x00000080} 'Bow',
    {0x00000100} 'Staff',
    {0x00000200} 'Gun',
    {0x00000400} 'Grenade',
    {0x00000800} 'Mine',
    {0x00001000} 'Spell',
    {0x00002000} 'Shield',
    {0x00004000} 'Torch'
  ], True);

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

  wbFurnitureAnimTypeEnum := wbEnum([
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
    $314F, 'CreatedObject', //O1
    $3146, 'Form',          //F1
    $3147, 'Global',        //G1
    $3149, 'Identifier',    //I1
    $314B, 'Keyword1',      //K1
    $324B, 'Keyword2',      //K2
    $334B, 'Keyword3',      //K3
    $314C, 'Location1',     //L1
    $324C, 'Location2',     //L2
    $3150, 'Player1',       //P1
    $3250, 'Player2',       //P2
    $3251, 'Quest',         //Q1
    $3152, 'Reference1',    //R1
    $3252, 'Reference2',    //R2
    $3352, 'Reference3',    //R3
    $3156, 'Value1',        //V1
    $3256, 'Value2',        //V2
    $7FFFFFFF, 'All'
  ]);

  wbReverbClassEnum := wbEnum([
    'Default',
    'Class A',
    'Class B',
    'Class C',
    'Class D',
    'Class E'
  ]);

  wbBodyPartTypeEnum := wbEnum([
    {0}  'Torso',
    {1}  'Head1',
    {2}  'Eye',
    {3}  'LookAt',
    {4}  'Fly Grab',
    {5}  'Head2',
    {6}  'LeftArm1',
    {7}  'LeftArm2',
    {8}  'RightArm1',
    {9}  'RightArm2',
    {10} 'LeftLeg1',
    {11} 'LeftLeg2',
    {12} 'LeftLeg3',
    {13} 'RightLeg1',
    {14} 'RightLeg2',
    {15} 'RightLeg3',
    {16} 'Brain',
    {17} 'Weapon',
    {18} 'Root',
    {19} 'COM',
    {20} 'Pelvis',
    {21} 'Camera',
    {22} 'Offset Root',
    {23} 'Left Foot',
    {24} 'Right Foot',
    {25} 'Face Target Source'
  ]);

  wbWeaponAnimTypeEnum := wbEnum([
    'HandToHandMelee',
    'OneHandSword',
    'OneHandDagger',
    'OneHandAxe',
    'OneHandMace',
    'TwoHandSword',
    'TwoHandAxe',
    'Bow',
    'Staff',
    'Gun',
    'Grenade',
    'Mine'
  ]);

  wbObjectModOverlayEnum := wbZoomOverlayEnum;

  wbHitBehaviourEnum := wbEnum([
    'Normal formula behaviour',
    'Dismember only',
    'Explode only',
    'No dismember/explode'
  ]);

  wbActorBehaviorEnum := wbEnum([
    'Set All Normal',
    'Set All Pause',
    'Set All End',
    'Don''t Set All'
  ]);

  wbEDID := wbStringKC(EDID, 'Editor ID', 0, cpOverride).IncludeFlag(dfKeepInPartialForm) as IwbSubRecordDef;
  wbFULL := wbLStringKC(FULL, 'Name', 0, cpTranslate);
  wbFULLReq := wbLStringKC(FULL, 'Name', 0, cpTranslate, True);
  wbDESC := wbLStringKC(DESC, 'Description', 0, cpTranslate);
  wbDESCReq := wbLStringKC(DESC, 'Description', 0, cpTranslate, True);
  wbXSCL := wbFloat(XSCL, 'Scale');

  wbPropTypeEnum := wbEnumSummary([
    {0} 'None',     '',
    {1} 'Object',   '',
    {2} 'String',   '',
    {3} 'Int32',    '',
    {4} 'Float',    '',
    {5} 'Bool',     '',
    {6} 'Variable', '',
    {7} 'Struct',   ''
    ], [
    11, 'Array of Object',   'Object[]',
    12, 'Array of String',   'String[]',
    13, 'Array of Int32',    'Int32[]',
    14, 'Array of Float',    'Float[]',
    15, 'Array of Bool',     'Bool[]',
    16, 'Array of Variable', 'Var[]',
    17, 'Array of Struct',   'Struct[]'
  ]);

  wbScriptFlags := wbInteger('Flags', itU8, wbEnum([
    {0} 'Local',
    {1} 'Inherited',
    {2} 'Removed',
    {3} 'Inherited and Removed'
  ]));

  var wbScriptObjectSignatures : TwbSignatures := [
    AACT,ACHR,ACTI,ALCH,AMMO,ARMO,AVIF,BOOK,CAMS,CELL,CMPO,COBJ,CONT,CSTY,DIAL,DOOR,ECZN,EFSH,EXPL,FACT,FLOR,FLST,FURN,GLOB,HAZD,IDLE,IDLM,IMAD,INNR,IPDS,KEYM,KYWD,LCRT,LCTN,LIGH,LVLI,LVLN,MESG,MGEF,MISC,MSTT,MSWP,MUSC,NOTE,NPC_,OMOD,OTFT,PACK,PERK,PGRE,PHZD,PLYR,PROJ,QUST,RACE,REFR,RFCT,RFGP,SCEN,SCSN,SNCT,SNCT,SNDR,SOPM,SPEL,STAT,TACT,TERM,VTYP,WEAP,WRLD,WTHR,NULL
  ];

  wbScriptPropertyObject := wbUnion('Object Union', wbScriptObjFormatDecider, [
    wbStructSK([1], 'Object v2', [
      wbUnused(2),
      wbInteger('Alias', itS16, wbScriptObjectAliasToStr, wbAliasToInt)
        .SetDefaultEditValue('None')
        .SetLinksToCallback(wbScriptObjectAliasLinksTo)
        .SetToStr(wbScriptObjectAliasSummary)
        .IncludeFlag(dfSummaryExcludeEmpty),
      wbFormIDCk('FormID', wbScriptObjectSignatures).SetFormIDFilter(wbVMADObjectFilter)
    ], [2, 1, 0])
      .SetSummaryKey([2, 1])
      .SetSummaryMemberPrefixSuffix(2, '', '')
      .SetSummaryMemberPrefixSuffix(1, ', Alias[', ']')
      .SetSummaryDelimiter('')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey),
    wbStructSK([0], 'Object v1', [
      wbFormIDCk('FormID', wbScriptObjectSignatures).SetFormIDFilter(wbVMADObjectFilter),
      wbInteger('Alias', itS16, wbScriptObjectAliasToStr, wbAliasToInt)
        .SetDefaultEditValue('None')
        .SetLinksToCallback(wbScriptObjectAliasLinksTo)
        .SetToStr(wbScriptObjectAliasSummary)
        .IncludeFlag(dfSummaryExcludeEmpty),
      wbUnused(2)
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '', '')
      .SetSummaryMemberPrefixSuffix(1, ', Alias[', ']')
      .SetSummaryDelimiter('')
      .IncludeFlag(dfSummaryMembersNoName)
  ]);

  wbScriptPropertyStruct :=
    wbArrayS('Struct',
      wbStructSK([0], 'Member', [
        wbLenString('memberName', 2),
        wbInteger('Type', itU8, wbPropTypeEnum).SetAfterSet(wbScriptPropertyTypeAfterSet),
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
          {6}  wbNull,
          {7}  wbRecursive('Struct', 3),
          {11} wbArray('Array of Object', wbScriptPropertyObject, -1).SetSummaryName('Objects'),
          {12} wbArray('Array of String', wbLenString('Element', 2).OverrideEncoding(wbEncodingVMAD), -1).SetSummaryName('Strings'),
          {13} wbArray('Array of Int32', wbInteger('Element', itS32), -1).SetSummaryName('Integers'),
          {14} wbArray('Array of Float', wbFloat('Element'), -1).SetSummaryName('Floats'),
          {15} wbArray('Array of Bool', wbInteger('Element', itU8, wbBoolEnum), -1).SetSummaryName('Bools'),
          {16} wbStruct('Array of Variable', [wbInteger('Element Count', itU32)]),
          {17} wbArray('Array of Struct', wbRecursive('Struct', 4), -1).SetToStr(wbScriptStructsToStr).SetSummaryName('Structs')
        ])
      ]).SetSummaryKey([0, 1, 3, 2])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(3, '= ', '')
        .SetSummaryMemberPrefixSuffix(2, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpScriptProperties in DefineOptions.Collapse),
    -1).SetSummaryName('Members');

  wbScriptProperty :=
    wbStructSK([0], 'Property', [
      wbLenString('propertyName', 2),
      wbInteger('Type', itU8, wbPropTypeEnum).SetAfterSet(wbScriptPropertyTypeAfterSet),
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
       {6}  wbNull,
       {7}  wbScriptPropertyStruct,
       {11} wbArray('Array of Object', wbScriptPropertyObject, -1).SetSummaryName('Objects'),
       {12} wbArray('Array of String', wbLenString('Element', 2).OverrideEncoding(wbEncodingVMAD), -1).SetSummaryName('Strings'),
       {13} wbArray('Array of Int32', wbInteger('Element', itS32), -1).SetSummaryName('Integers'),
       {14} wbArray('Array of Float', wbFloat('Element'), -1).SetSummaryName('Floats'),
       {15} wbArray('Array of Bool', wbInteger('Element', itU8, wbBoolEnum), -1).SetSummaryName('Bools'),
       {16} wbStruct('Array of Variable', [wbInteger('Element Count', itU32)]),
       {17} wbArray('Array of Struct', wbScriptPropertyStruct, -1).SetToStr(wbScriptStructsToStr).SetSummaryName('Structs')
      ])
    ]).SetSummaryKey([1, 3, 2])
      .SetSummaryMemberPrefixSuffix(2, '{', '}')
      .SetSummaryMemberPrefixSuffix(0, '', ':')
      .SetSummaryMemberPrefixSuffix(3, '= ', '')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpScriptProperties in DefineOptions.Collapse);

  wbScriptProperties :=
    wbArrayS('Properties',
      wbStructSK([0], 'Property', [
        wbLenString('propertyName', 2),
        wbInteger('Type', itU8, wbPropTypeEnum).SetAfterSet(wbScriptPropertyTypeAfterSet),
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
         {6}  wbNull,
         {7}  wbScriptPropertyStruct,
         {11} wbArray('Array of Object', wbScriptPropertyObject, -1).SetSummaryName('Objects'),
         {12} wbArray('Array of String', wbLenString('Element', 2).OverrideEncoding(wbEncodingVMAD), -1).SetSummaryName('Strings'),
         {13} wbArray('Array of Int32', wbInteger('Element', itS32), -1).SetSummaryName('Integers'),
         {14} wbArray('Array of Float', wbFloat('Element'), -1).SetSummaryName('Floats'),
         {15} wbArray('Array of Bool', wbInteger('Element', itU8, wbBoolEnum), -1).SetSummaryName('Bools'),
         {16} wbStruct('Array of Variable', [wbInteger('Element Count', itU32)]),
         {17} wbArray('Array of Struct', wbScriptPropertyStruct, -1).SetToStr(wbScriptStructsToStr).SetSummaryName('Structs')
        ])
      ]).SetSummaryKey([1, 3, 2])
        .SetSummaryMemberPrefixSuffix(2, '{', '}')
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(3, '= ', '')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpScriptProperties in DefineOptions.Collapse),
    -2).SetSummaryPassthroughMaxLength(80)
       .SetSummaryPassthroughMaxDepth(1);

  wbScriptEntry := wbStructSK([0], 'Script', [
    wbLenString('ScriptName', 2),
    wbScriptFlags,
    wbScriptProperties
  ]).SetSummaryKey([2])
    .SetSummaryMemberPrefixSuffix(2, '(', ')')
    .SetSummaryDelimiter('')
    .IncludeFlag(dfCollapsed, clpScriptEntry in DefineOptions.Collapse)
    .IncludeFlag(dfSummaryMembersNoName);

  {>>> http://www.uesp.net/wiki/Tes5Mod:Mod_File_Format/VMAD_Field <<<}

  var wbVMADVersion :=
    wbInteger('Version', itS16, nil, cpIgnore)
      .SetDefaultNativeValue(6)
      .IncludeFlag(dfSkipImplicitEdit);

  var wbVMADObjectFormat :=
    wbInteger('Object Format', itS16, nil, cpIgnore)
      .SetDefaultNativeValue(2)
      .IncludeFlag(dfSkipImplicitEdit);

  var wbVMADScripts :=
    wbArrayS('Scripts', wbScriptEntry, -2)
    .SetSummaryPassthroughMaxLength(100);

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
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(3),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'OnBegin',
        {1} 'OnEnd'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbScriptEntry,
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
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(3),
      wbInteger('Flags', itU8,
        wbFlags([
        {0} 'OnBegin',
        {1} 'OnEnd',
        {2} 'OnChange'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbScriptEntry,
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
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(3),
      wbScriptEntry,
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
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpFragments in DefineOptions.Collapse),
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
      wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(3),
      wbInteger('FragmentCount', itU16, nil, cpBenign),
      wbLenString('ScriptName', 2).SetAfterSet(wbScriptFragmentsQuestScriptNameAfterSet),
      // if ScriptName = "" then no Flags and Properties
      wbUnion('Script', wbScriptFragmentsEmptyScriptDecider, [
        wbStruct('Script Data', [
          wbScriptFlags,
          wbScriptProperties
        ]).SetSummaryKey([1])
          .SetSummaryMemberPrefixSuffix(1, '(', ')')
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName),
        wbNull
      ]),
      wbArrayS('Fragments',
        wbStructSK([0, 1], 'Fragment', [
          wbInteger('Quest Stage', itU32),
          wbInteger('Quest Stage Index', itU32),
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
    ]).SetSummaryKey([2, 3, 4])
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
    .SetSummaryKeyOnValue([2, 3, 4])
    .IncludeFlag(dfKeepInPartialForm);

  wbVMADFragmentedSCEN := wbStruct(VMAD, 'Virtual Machine Adapter', [
    wbVMADVersion,
    wbVMADObjectFormat,
    wbVMADScripts,
    wbStruct('Script Fragments', [
    wbInteger('Extra bind data version', itS8).SetDefaultNativeValue(3),
    wbInteger('Flags', itU8,
      wbFlags([
      {1} 'OnBegin',
      {2} 'OnEnd'
      ])
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbScriptEntry,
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
          {1} 'OnStart',
          {2} 'OnCompletion'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Phase Index', itU32),
        wbInteger('Unknown', itS8),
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
      wbFormIDCk('Attack Spell', [SPEL, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Attack Flags', itU32, wbFlags([
        {0x00000001} 'Ignore Weapon',
        {0x00000002} 'Bash Attack',
        {0x00000004} 'Power Attack',
        {0x00000008} 'Charge Attack',
        {0x00000010} 'Rotating Attack',
        {0x00000020} 'Continuous Attack',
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
      wbFloat('Knockdown'),
      wbFloat('Recovery Time'),
      wbFloat('Action Points Mult'),
      wbInteger('Stagger Offset', itS32)
    ]).SetSummaryKeyOnValue([0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse),
    wbString(ATKE, 'Attack Event'),
    wbFormIDCk(ATKW, 'Weapon Slot', [EQUP]),
    wbFormIDCk(ATKS, 'Required Slot', [EQUP]),
    wbString(ATKT, 'Description')
  ]).SetSummaryKey([1, 0, 2, 3, 4])
    .SetSummaryMemberPrefixSuffix(1, '', ':')
    .SetSummaryMemberPrefixSuffix(2, 'Weapon Slot ', '')
    .SetSummaryMemberPrefixSuffix(3, 'Required Slot ', '')
    .SetSummaryMemberPrefixSuffix(4, '"', '"')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse);

  wbLocationEnum := wbEnum([
    {0} 'Near reference', // string dump: '%s' in '%s' radius %u
    {1} 'In cell', // string dump: In cell '%s'
    {2} 'Near package start location', // string dump: Near package start location, radius %u
    {3} 'Near editor location', // string dump: Near editor location, radius %u
    {4} 'Object ID',
    {5} 'Object Type',
    {6} 'Near linked reference', // string dump: Near linked reference, radius %u%s%s
    {7} 'At package location', // string dump: At package location, radius %u
    {8} 'Alias (reference)', // string dump: Alias: %s [item #%u], radius %u
    {9} 'Alias (location)', // string dump: Alias: %s, radius %u
   {10} 'Target', // string dump: <Target>
   {11} 'Target (location)', // string dump: Target: %s, radius %u
   {12} 'Near self', // Near Self, radius %u
   {13} 'Near Editor Location Cell',
   {14} 'Alias (ref collection)'
  ]);

  wbObjectTypeEnum := wbEnum([
    { 0} ' NONE',
    { 1} 'Activators',
    { 2} 'Armor',
    { 3} 'Books',
    { 4} 'Containers',
    { 5} 'Doors',
    { 6} 'Ingredients',
    { 7} 'Lights',
    { 8} 'Miscellaneous',
    { 9} 'Flora',
    {10} 'Furniture',
    {11} 'Weapons: Any',
    {12} 'Ammo',
    {13} 'Keys',
    {14} 'Alchemy',
    {15} 'Food',
    {16} 'Clothing',
    {17} 'All: Wearable',
    {18} 'Weapons: NONE',
    {19} 'Weapons: Melee',
    {20} 'Weapons: Ranged',
    {21} 'Spells: Any',
    {22} 'Spells: Range Target',
    {23} 'Spells: Range Touch',
    {24} 'Spells: Range Self',
    {25} 'Actors: Any',
    {26} 'Furniture: Beds',
    {27} 'Furniture: Chairs',
    {28} 'Shouts',
    {29} 'Headtrack Markers'
  ]);

  wbPLDT := wbStruct(PLDT, 'Location', [
    wbInteger('Type', itS32, wbLocationEnum),
    wbUnion('Location Value', wbTypeDecider, [
      {0} wbFormIDCkNoReach('Reference', sigReferences),
      {1} wbFormIDCkNoReach('Cell', [NULL, CELL]),
      {2} wbByteArray('Near Package Start Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {3} wbByteArray('Near Editor Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {4} wbFormIDCkNoReach('Object ID', [NULL, ACTI, DOOR, STAT, MSTT, FURN, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, OMOD, BOOK, NOTE, KEYM, ALCH, INGR, LIGH, FACT, FLST, IDLM, TXST, PROJ]),
      {5} wbInteger('Object Type', itU32, wbObjectTypeEnum),
      {6} wbFormIDCk('Keyword', [NULL, KYWD]),
      {7} wbUnused(4).SetToStr(wbNothingWithout([])),
      {8} wbInteger('Ref Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
      {9} wbInteger('Loc Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
     {10} wbInteger('Interrupt Data', itU32),
     {11} wbInteger('Packdata Target', itU32),
     {12} wbByteArray('Unknown', 4, cpIgnore).SetToStr(wbNothingWithout([])),
     {13} wbByteArray('Unknown', 4),
     {14} wbInteger('Ref Collection Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt)
    ]).IncludeFlag(dfSummaryExcludeEmpty),
    wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty),
    wbInteger('Collection Index', itU32).IncludeFlag(dfSummaryExcludeEmpty)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([0, 1, 2, 3])
    .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
    .SetSummaryPrefixSuffixOnValue(3, '(collection index ', ')')
    .SetSummaryDelimiterOnValue(' ')
    .IncludeFlagOnValue(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  wbPLVD := wbStruct(PLVD, 'Location', [
    wbInteger('Type', itS32, wbLocationEnum),
    wbUnion('Location Value', wbTypeDecider, [
      {0} wbFormIDCkNoReach('Reference', sigReferences),
      {1} wbFormIDCkNoReach('Cell', [NULL, CELL]),
      {2} wbByteArray('Near Package Start Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {3} wbByteArray('Near Editor Location', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {4} wbFormIDCkNoReach('Object ID', [NULL, ACTI, DOOR, STAT, MSTT, FURN, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, OMOD, BOOK, NOTE, KEYM, ALCH, INGR, LIGH, FACT, FLST, IDLM, TXST, PROJ]),
      {5} wbInteger('Object Type', itU32, wbObjectTypeEnum),
      {6} wbFormIDCk('Keyword', [NULL, KYWD]),
      {7} wbUnused(4).SetToStr(wbNothingWithout([])),
      {8} wbInteger('Ref Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
      {9} wbInteger('Loc Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
     {10} wbInteger('Interrupt Data', itU32),
     {11} wbInteger('Packdata Target', itU32),
     {12} wbByteArray('Unknown', 4, cpIgnore).SetToStr(wbNothingWithout([])),
     {13} wbByteArray('Unknown', 4),
     {14} wbInteger('Ref Collection Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt)
    ]).IncludeFlag(dfSummaryExcludeEmpty),
    wbInteger('Radius', itS32).IncludeFlag(dfSummaryExcludeEmpty),
    wbInteger('Collection Index', itU32).IncludeFlag(dfSummaryExcludeEmpty)
  ]).SetOptionalFrom(3)
    .SetSummaryKeyOnValue([0, 1, 2, 3])
    .SetSummaryPrefixSuffixOnValue(2, '(radius ', ')')
    .SetSummaryPrefixSuffixOnValue(3, '(collection index ', ')')
    .SetSummaryDelimiterOnValue(' ')
    .IncludeFlagOnValue(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  wbTargetData := wbStruct('Target Data', [
    wbInteger('Type', itS32, wbEnum([
      {0} 'Specific Reference',
      {1} 'Object ID',
      {2} 'Object Type',
      {3} 'Linked Reference',
      {4} 'Ref Alias',
      {5} 'Interrupt Data',
      {6} 'Self',
      {7} 'Keyword',
      {8} 'Unknown 8'
      ])
    ).SetDefaultNativeValue(2),
    wbUnion('Target', wbTypeDecider, [
      {0} wbFormIDCkNoReach('Reference', sigReferences, True),
      {1} wbFormIDCkNoReach('Object ID', [NULL, ACTI, DOOR, STAT, MSTT, FURN, SPEL, NPC_, CONT, ARMO, AMMO, MISC, WEAP, OMOD, BOOK, NOTE, KEYM, ALCH, INGR, LIGH, FACT, FLST, IDLM, TXST, PROJ]),
      {2} wbInteger('Object Type', itU32, wbObjectTypeEnum),
      {3} wbFormIDCk('Keyword', [KYWD, NULL]),
      {4} wbInteger('Alias', itS32, wbPackageLocationAliasToStr, wbAliasToInt),
      {5} wbInteger('Interrupt Data', itU32),
      {6} wbByteArray('Unknown', 4, cpIgnore).SetToStr(wbNothingWithout([])),
      {7} wbFormIDCk('Keyword', [KYWD, NULL]),
      {8} wbByteArray('Unknown', 4, cpIgnore).SetToStr(wbNothingWithout([]))
    ]).IncludeFlag(dfSummaryExcludeEmpty),
    wbInteger('Count / Distance', itS32).IncludeFlag(dfSummaryExcludeEmpty)
  ]).SetSummaryKey([0, 1, 2])
    .SetSummaryMemberPrefixSuffix(2, '(count / distance ', ')')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse);

  wbMODS := wbFormIDCk(MODS, 'Material Swap', [MSWP]);
  wbMO2S := wbFormIDCk(MO2S, 'Material Swap', [MSWP]);
  wbMO3S := wbFormIDCk(MO3S, 'Material Swap', [MSWP]);
  wbMO4S := wbFormIDCk(MO4S, 'Material Swap', [MSWP]);
  wbMO5S := wbFormIDCk(MO5S, 'Material Swap', [MSWP]);

  wbModelFlags := wbFlags([
    'Has FaceBones Model',
    'Has 1stPerson Model'
  ]);
  wbMODF := wbInteger(MODF, 'Flags', itU8, wbModelFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);
  wbMO2F := wbInteger(MO2F, 'Flags', itU8, wbModelFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);
  wbMO3F := wbInteger(MO3F, 'Flags', itU8, wbModelFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);
  wbMO4F := wbInteger(MO4F, 'Flags', itU8, wbModelFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);
  wbMO5F := wbInteger(MO5F, 'Flags', itU8, wbModelFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbMODC := wbFloat(MODC, 'Color Remapping Index');
  wbMO2C := wbFloat(MO2C, 'Color Remapping Index');
  wbMO3C := wbFloat(MO3C, 'Color Remapping Index');
  wbMO4C := wbFloat(MO4C, 'Color Remapping Index');
  wbMO5C := wbFloat(MO5C, 'Color Remapping Index');

  wbDMDS := wbFormIDCk(DMDS, 'Material Swap', [MSWP]);
  wbDMDC := wbFloat(DMDC, 'Color Remapping Index');

  wbDEST := wbRStruct('Destructible', [
    wbStruct(DEST, 'Header', [
      wbInteger('Health', itS32),
      wbInteger('DEST Count', itU8),
      wbInteger('Flags', itU8, wbFlags([
        'VATS Targetable',
        'Large Actor Destroys'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbByteArray('Unknown', 2)
    ]).SetSummaryKeyOnValue([0, 2])
      .SetSummaryPrefixSuffixOnValue(0,'Health ','')
      .SetSummaryPrefixSuffixOnValue(2,'{','}')
      .IncludeFlag(dfCollapsed, clpDestruction in DefineOptions.Collapse),
    wbArrayS(DAMC, 'Resistances', wbStructSK([0], 'Resistance', [
      wbFormIDCk('Damage Type', [DMGT]),
      wbInteger('Value', itU32)
    ]).SetSummaryKey([0, 1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpDestruction in DefineOptions.Collapse)),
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
            'Ignore External Dmg',
            'Becomes Dynamic'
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
        wbString(DSTA, 'Sequence Name'),
        wbRStructSK([0], 'Model', [
          wbString(DMDL, 'Model FileName', 0, cpNormal, True),
          wbModelInfo(DMDT),
          wbDMDC,
          wbDMDS
        ]).SetSummaryKey([0])
          .SetUnordered
          .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
        wbEmpty(DSTF, 'End Marker', cpNormal, True)
      ]).SetSummaryKey([0, 2])
        .IncludeFlag(dfSummaryMembersNoName))
  ]).SetSummaryKey([0, 1, 2])
    .SetSummaryMemberPrefixSuffix(1, ' (resistances: ', ')')
    .SetSummaryMemberPrefixSuffix(2, ': ', '')
    .SetSummaryDelimiter('')
    .IncludeFlag(dfSummaryMembersNoName);

  wbXESP := wbStruct(XESP, 'Enable Parent', [
    wbFormIDCk('Reference', sigReferences),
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

  wbPDTO :=
    wbStruct(PDTO, 'Topic Data', [
      wbInteger('Type', itU32, wbEnum([
        'Topic Ref',
        'Topic Subtype'
      ])),
      wbUnion('Data', wbTypeDecider, [
        wbFormIDCk('Topic', [DIAL, NULL]),
        wbString('Subtype', 4)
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

	wbNVNM :=
    wbStruct(NVNM, 'Navmesh Geometry', [
	    wbInteger('Version', itU32).SetDefaultNativeValue(15),
	    wbStruct('Pathing Cell', [
        wbInteger('CRC Hash', itU32, wbCRCValuesEnum).SetDefaultEditValue('PathingCell'),
        wbFormIDCk('Parent World', [WRLD, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbUnion('Parent', wbNVNMParentDecider, [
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
          wbByteArray('Triangle', 21),
        -1).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
        wbArray('Triangles',
			    wbStruct('Triangle', [
				    wbInteger('Vertex 0', itU16, wbVertexToStr0, wbVertexToInt0).SetLinksToCallback(wbVertexLinksTo),
				    wbInteger('Vertex 1', itU16, wbVertexToStr1, wbVertexToInt1).SetLinksToCallback(wbVertexLinksTo),
				    wbInteger('Vertex 2', itU16, wbVertexToStr2, wbVertexToInt2).SetLinksToCallback(wbVertexLinksTo),
				    wbInteger('Edge 0-1', itS16, wbEdgeToStr0, wbEdgeToInt0).SetLinksToCallback(wbEdgeLinksTo0),
				    wbInteger('Edge 1-2', itS16, wbEdgeToStr1, wbEdgeToInt1).SetLinksToCallback(wbEdgeLinksTo1),
				    wbInteger('Edge 2-0', itS16, wbEdgeToStr2, wbEdgeToInt2).SetLinksToCallback(wbEdgeLinksTo2),
				    wbFloat('Height'),
				    wbInteger('Unknown', itU8),
				    wbInteger('Flags', itU16, wbNavmeshTriangleFlags)
              .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
				    wbInteger('Cover Flags', itU16, wbNavmeshCoverFlags)
              .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
			    ]).SetSummaryKey([0, 1, 2, 6, 8, 9])
            .SetSummaryMemberPrefixSuffix(0, '', ',')
            .SetSummaryMemberPrefixSuffix(1, '', ',')
            .SetSummaryMemberPrefixSuffix(6, 'height ', '')
            .SetSummaryMemberPrefixSuffix(8, '{', '}')
            .SetSummaryMemberPrefixSuffix(9, 'Cover {', '}')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName),
        -1).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
      ),
	    wbArray('Edge Links',
		    wbStruct('Edge Link', [
			    wbInteger('Type', itU32, wbNavmeshEdgeLinkEnum).IncludeFlag(dfSummaryNoName).SetGetCP(wbNAVMEdgeLinksGetCP),
			    wbFormIDCk('Navmesh', [NAVM]).SetGetCP(wbNAVMEdgeLinksGetCP),
			    wbInteger('Triangle', itS16).SetGetCP(wbNAVMEdgeLinksGetCP),
			    wbByteArray('Edge Index', 1).SetGetCP(wbNAVMEdgeLinksGetCP)
		    ], cpIgnore).SetSummaryKey([0, 2, 3, 1])
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
      -1, cpIgnore).IncludeFlag(dfSummaryNoName).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
	    wbArrayS('Door Links',
		    wbStructSK([0, 2], 'Door Link', [
			    wbInteger('Triangle', itS16).SetLinksToCallback(wbTriangleLinksTo),
			    wbInteger('CRC Hash', itU32, wbCRCValuesEnum).SetDefaultEditValue('PathingDoor'),
			    wbFormIDCk('Door Ref', [REFR])
		    ]),
      -1).IncludeFlag(dfSummaryNoName),
	    IfThen(DefineOptions.SimpleRecords,
        wbArray('Cover Array',
          wbByteArray('Cover', 8),
        -1).IncludeFlag(dfNotAlignable).SetSummaryName('Covers').IncludeFlag(dfNoMove),
        wbArray('Cover Array',  // if navmesh version gt 12
			    wbStruct('Cover', [
				    wbInteger('Vertex 1', itU16).SetLinksToCallback(wbVertexLinksTo),
				    wbInteger('Vertex 2', itU16).SetLinksToCallback(wbVertexLinksTo),
				    wbByteArray('Data', 4 {, wbFlags([]) ? })
			    ]).SetSummaryKey([0, 1])
            .SetSummaryDelimiter(', ')
            .IncludeFlag(dfSummaryMembersNoName),
        -1).IncludeFlag(dfNotAlignable).SetSummaryName('Covers').IncludeFlag(dfNoMove)
      ),
	    IfThen(DefineOptions.SimpleRecords,
        wbArray('Cover Triangle Mappings',
          wbByteArray('Cover Triangle', 4),
        -1).IncludeFlag(dfNotAlignable),
        wbArray('Cover Triangle Mappings',
			    wbStruct('Cover Triangle Map', [
				    wbInteger('Cover', itU16).SetLinksToCallback(wbCoverLinksTo),
				    wbInteger('Triangle', itS16).SetLinksToCallback(wbTriangleLinksTo)
			    ]).SetSummaryKey([0, 1])
            .IncludeFlag(dfSummaryMembersAsList)
            .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
        -1).IncludeFlag(dfNotAlignable)
      ),
	    IfThen(DefineOptions.SimpleRecords,
        wbArray('Waypoints',
          wbByteArray('Waypoint', 18),
        -1).IncludeFlag(dfNotAlignable),
        wbArray('Waypoints',  // if navmesh version gt 11
			    wbStruct('Waypoint', [
				    wbFloat('X'),
				    wbFloat('Y'),
			   	  wbFloat('Z'),
			   	  wbInteger('Triangle', itS16).SetLinksToCallback(wbTriangleLinksTo),
			   	  wbInteger('Flags', itU32)
			    ]).SetSummaryKey([0, 1, 2, 3, 4])
            .SetSummaryMemberPrefixSuffix(0, '(', ',')
            .SetSummaryMemberPrefixSuffix(1, '', ',')
            .SetSummaryMemberPrefixSuffix(2, '', ')')
            .SetSummaryMemberPrefixSuffix(3, 'Tri: [', ']')
            .SetSummaryMemberPrefixSuffix(4, '{', '}')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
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

  RegisterRefRecordDef(ACHR, 'Placed NPC',
    wbFlags(wbFlagsList([
      9, 'Starts Dead',
     10, 'Persistent',
     11, 'Initially Disabled',
     13, 'Starts Unconscious',
     25, 'No AI Acquire',
     29, 'Don''t Havok Settle'
    ], True, True)), [
    wbEDID,
    wbVMAD,
    wbFormIDCk(NAME, 'Base', [NPC_], False, cpNormal, True),
    wbActionFlag,
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),

    {--- Ragdoll ---}
    wbRagdoll,

    {--- Lock ---}
    wbStruct(XLOC, 'Lock Data', [
      wbInteger('Level', itU8, wbEnum([], [
         0, 'None',
         1, 'Novice 1',
        25, 'Novice 25',
        50, 'Advanced',
        75, 'Expert',
       100, 'Master',
       253, 'Requires Terminal',
       251, 'Barred',
       252, 'Chained',
       254, 'Inaccessible',
       255, 'Requires Key'
      ])).IncludeFlag(dfSummaryNoName),
      wbUnused(3),
      wbFormIDCkNoReach('Key', [KEYM, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Flags', itU8, wbFlags(['', '', 'Leveled Lock'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbUnknown
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpLock in DefineOptions.Collapse),

    {--- Lit Water ---}
    wbRArrayS('Lit Water',
      wbFormIDCk(XLTW, 'Water', [REFR, ACHR])
    ).SetSummaryName('References'),
    wbRArrayS('Reflected/Refracted By',
      wbStructSK(XPWR, [0], 'Water', [
        wbFormIDCk('Reference', [ACHR, REFR]),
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

    {--- Patrol Data ---}
    wbRStruct('Patrol Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True).IncludeFlag(dfSummaryExcludeNULL),
      wbPDTOs.IncludeFlag(dfSummaryNoName),
      wbFormIDCk(TNAM, 'Topic', [DIAL, NULL], False, cpNormal).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKey([0, 2, 3, 4])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPatrol in DefineOptions.Collapse),

    {--- Leveled Actor ----}
    wbXLCM,

    {--- Extra ---}
    wbInteger(XCNT, 'Count', itS32),
    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2),
    wbInteger(XHLT, 'Health %', itU32),

    wbRArrayS('Linked References',
      wbStructSK(XLKR, [0], 'Linked Reference', [
        wbFormIDCk('Keyword/Ref', [KYWD, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbFormIDCk('Ref', sigReferences)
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
          wbFormIDCk('Reference', sigReferences),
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
    wbEmpty(XATP, 'Activation Point'),

    wbEmpty(XLKT, 'Linked Ref Transient'),
    wbFormIDCk(XRFG, 'Reference Group', [RFGP]),
    wbFormIDCk(XLYR, 'Layer', [LAYR]),
    wbFormIDCk(XMSP, 'Material Swap', [MSWP]),

    {--- Attach reference ---}
    wbFormIDCk(XATR, 'Attach Ref', [REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, ACHR]),

    wbFormIDCk(XLCN, 'Persist Location', [LCTN]).SetToStr(wbREFRPersistLocToStr),
    wbFormIDCk(XLRL, 'Location Reference', [LCRT, LCTN, NULL], False, cpBenignIfAdded),
    wbArray(XLRT, 'Location Ref Type', wbFormIDCk('Ref', [LCRT, NULL])).SetSummaryName('Location Ref Types'),

    wbRStruct('Water Current Velocities', [
      wbInteger(XWCN, 'Velocity Count', itU32, nil, cpBenign),
      wbArray(XWCU, 'Velocities',
        wbStruct('Current', [
          wbVec3('Velocity'),
          wbFloat
        ]).SetSummaryKey([0, 1])
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).SetCountPathOnValue(XWCN, False)
       .SetRequired
       .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
       .IncludeFlag(dfNotAlignable)
    ]).SetSummaryKey([1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    wbEmpty(XIS2, 'Ignored by Sandbox'),
    wbRArray('Spline Connection', wbStruct(XPLK, 'Link', [
      wbFormIDCk('Ref', [REFR, ACHR]),
      wbUnknown  // always 00 00 00 00 so far in DLCWorkshop03.esm
    ]).SetSummaryKeyOnValue([0])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('Connections'),
    wbFloat(XHTW, 'Head-Tracking Weight'),
    wbFloat(XFVC, 'Favor Cost'),

    {--- Enable Parent ---}
    wbXESP,

    {--- Ownership ---}
    wbOwnership,

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', sigReferences),

    {--- Flags ---}
    wbEmpty(XIBS, 'Ignored By Sandbox'),

    {--- 3D Data ---}
    wbXSCL,
    wbEmpty(ONAM, 'Open by Default'),
    wbVec3PosRot(DATA).SetRequired,
    wbString(MNAM, 'Comments')
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered;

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

  wbCastEnum := wbEnum([
    {0} 'Constant Effect',
    {1} 'Fire and Forget',
    {2} 'Concentration',
    {3} 'Scroll'
  ]);

  wbTargetEnum := wbEnum([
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

  wbKeywordTypeEnum :=
    wbEnum([
      {00} 'None',
      {01} 'Component Tech Level',
      {02} 'Attach Point',
      {03} 'Component Property',
      {04} 'Instantiation Filter',
      {05} 'Mod Association',
      {06} 'Sound',
      {07} 'Anim Archetype',
      {08} 'Function Call',
      {09} 'Recipe Filter',
      {10} 'Attraction Type',
      {11} 'Dialogue Subtype',
      {12} 'Quest Target',
      {13} 'Anim Flavor',
      {14} 'Anim Gender',
      {15} 'Anim Face',
      {16} 'Quest Group',
      {17} 'Anim Injured',
      {18} 'Dispel Effect'
    ]);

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
   102, 'Reverb Parameters',
   103, 'PackIn',
   104, 'Reference Group',
   105, 'BendableSpline',
   106, 'Layer',
   107, 'DefaultObject',
   108, 'AimModel',
   109, 'Component',
   110, 'Object Mod',
   111, 'Material Swap',
   112, 'Transform',
   113, 'ZoomData',
   114, 'Instance Naming Rules',
   115, 'Sound Keyword Mapping',
   116, 'Terminal',
   117, 'Effect Chain',
   118, 'Damage Type',
   119, 'Actor Value',
   120, 'AttractionRule',
   121, 'Category Snapshot',
   122, 'Animation Tag Set',
   123, 'LensFlare',
   125, 'GodRays'
  ]);

  wbMiscStatEnum := wbEnum([], [
    Int64($1EE71DBC), 'Animals Friended',
    Int64($FCDD5011), 'Animals Killed',
    Int64($366D84CF), 'Armor Improved',
    Int64($8E20D7C9), 'Assaults',
    Int64($B9B50725), 'Backstabs',
    Int64($EA01A954), 'Bobbleheads Collected',
    Int64($6932624D), 'Bright Ideas',
    Int64($7FF0CC3B), 'Brotherhood of Steel Quests Completed',
    Int64($FEA920AA), 'Buildings',
    Int64($1F84743B), 'Caps Found',
    Int64($9360004C), 'Chems Crafted',
    Int64($B2A78B7A), 'Chems Taken',
    Int64($53D9E9B5), 'Chests Looted',
    Int64($1E258BEE), 'Computers Hacked',
    Int64($3DE99B41), 'Cores Ejected',
    Int64($737EAA97), 'Corpses Eaten',
    Int64($40B11EFE), 'Creatures Killed',
    Int64($4C4B8DF3), 'Creatures Killed DLC03',
    Int64($22D5BA38), 'Critical Strikes',
    Int64($3C626A90), 'Days Passed',
    Int64($C5A52FD0), 'Days Survived',
    Int64($45FDBB1C), 'DLC01 Quests Completed',
    Int64($FA7CC7F9), 'DLC03 Locations Discovered',
    Int64($AA444695), 'Dungeons Cleared',
    Int64($F4E8FFD6), 'Fatman Deaths',
    Int64($66DAF3CF), 'Fits of Rage',
    Int64($554E59D5), 'Food',
    Int64($E1EB3490), 'Food Cooked',
    Int64($9311B22B), 'Food Eaten',
    Int64($F947D866), 'Four Leaf Clovers',
    Int64($7C586E7A), 'Fusion Cores Consumed',
    Int64($2826309E), 'Game Difficulty',
    Int64($A5EA7ABC), 'Grand Slams',
    Int64($F5A36770), 'Grim Reaper Sprints',
    Int64($52984AA4), 'Happiness',
    Int64($FA024018), 'Hours Slept',
    Int64($CAD2ECA1), 'Hours Waiting',
    Int64($8CC5DAB6), 'HSAtomicCommand',
    Int64($A2E4C1F2), 'HSAutomatron',
    Int64($20F9993D), 'HSGrognak',
    Int64($8D882844), 'HSJangles',
    Int64($910B02C0), 'HSPipfall',
    Int64($860E0723), 'HSRedMenace',
    Int64($3FFA8658), 'HSZetaInvaders',
    Int64($40CA9C83), 'Institute Quests Completed',
    Int64($7D2E57C0), 'Intimidations',
    Int64($FFE8010B), 'Investments Made',
    Int64($9AF17D9D), 'Items Crafted DLC03',
    Int64($CF48C0B9), 'Items Scrapped',
    Int64($82F190C2), 'Items Stolen',
    Int64($6D8671DD), 'Junk Collected',
    Int64($110B8D2F), 'Legendary Enemies Killed',
    Int64($8A24FDE2), 'Locations Discovered',
    Int64($5829CC2E), 'Locks Picked',
    Int64($7EA26C2D), 'Main Quests Completed',
    Int64($493B803C), 'Mines Disarmed',
    Int64($B1511B82), 'Minuteman Quests Completed',
    Int64($98EE55DC), 'Misc Objectives Completed',
    Int64($0F3315AC), 'Money Shots',
    Int64($5E457DAC), 'Most Caps Carried',
    Int64($D37C6909), 'Murders',
    Int64($B91253A4), 'Mysterious Stranger Visits',
    Int64($1DEEA18A), 'Nuka Cola Flavors Created',
    Int64($9CE72536), 'Nuka World Creatures Killed',
    Int64($EB0D60AC), 'Objects Built',
    Int64($73AD915B), 'Pants Exploded',
    Int64($53706A04), 'Paralyzing Punches',
    Int64($9E78CEB3), 'People',
    Int64($F22A8133), 'People Killed',
    Int64($D3F632FF), 'Plants Harvested',
    Int64($856FA4C1), 'PlayedFutureRetroHolotape',
    Int64($F2BAC234), 'Pockets Picked',
    Int64($AC69D9B9), 'Power',
    Int64($0D7B8B16), 'Quests Completed',
    Int64($0580BB9F), 'RadAway Taken',
    Int64($D2960073), 'Rad-X Taken',
    Int64($FDE20426), 'Railroad Quests Completed',
    Int64($3CBF7E59), 'Ricochets',
    Int64($01E1BC85), 'Robots Disabled',
    Int64($2CA4ECC0), 'Robots Improved',
    Int64($C8BC93BE), 'Robots Killed',
    Int64($98D5710C), 'Sandman Kills',
    Int64($B1AE4792), 'Side Quests Completed',
    Int64($ACE470D7), 'Skill Books Read',
    Int64($B556CC52), 'Sneak Attacks',
    Int64($32D1B38F), 'Speach Successes',
    Int64($5D6B18F1), 'Stimpaks Taken',
    Int64($C5321BC5), 'Supply Lines Created',
    Int64($3869002E), 'Survival Denied',
    Int64($F9DEC209), 'Survival Level-Ups',
    Int64($69AF5B9A), 'Synths Killed',
    Int64($0A872FA3), 'Times Addicted',
    Int64($7AEA9C2B), 'Trespasses',
    Int64($13752285), 'Turrets Killed',
    Int64($0B479511), 'Wasteland Whispers',
    Int64($FCD0CCC3), 'Water',
    Int64($61A5C5A9), 'Weapons Disarmed',
    Int64($1D3BA844), 'Weapons Improved',
    Int64($60A11697), 'Workshops Unlocked'
  ]);

  wbAdvanceActionEnum := wbEnum([
    'Normal Usage',
    'Power Attack',
    'Bash',
    'Lockpick Success',
    'Lockpick Broken'
  ]);

  wbStaggerEnum := wbEnum([
    'None',
    'Small',
    'Medium',
    'Large',
    'Extra Large'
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
    {8} wbInteger('Quest Stage', itU32, wbConditionQuestStageToStr, wbQuestStageToInt),

    //Enums
    {9}  wbInteger('Alignment', itU32, wbAlignmentEnum),
    {10} wbInteger('Axis', itU32, wbAxisEnum),
    {11} wbInteger('Casting Type', itU32, wbCastingSourceEnum),
    {12} wbInteger('Crime Type', itU32, wbCrimeTypeEnum),
    {13} wbInteger('Critical Stage', itU32, wbCriticalStageEnum),
    {14} wbInteger('Form Type', itU32, wbFormTypeEnum),
    {15} wbInteger('Misc Stat', itU32, wbMiscStatEnum),
    {16} wbInteger('Sex', itU32, wbSexEnum),
    {17} wbInteger('Ward State', itU32, wbWardStateEnum),

    //FormIDs
    {18} wbFormIDCkNoReach('Actor', [ACHR,PLYR,REFR,TRGT], True),
    {19} wbFormIDCkNoReach('Actor Base', [NPC_]),
    {20} wbFormIDCkNoReach('Actor Value', [AVIF]),
    {21} wbFormIDCkNoReach('Association Type', [ASTP]),
    {22} wbFormIDCkNoReach('Base Effect', [MGEF]),
    {23} wbFormIDCkNoReach('Base Object', sigBaseObjects),
    {24} wbFormIDCkNoReach('Cell', [CELL]),
    {25} wbFormIDCkNoReach('Class', [CLAS]),
    {26} wbFormIDCkNoReach('Damage Type', [DMGT,FLST]),
    {27} wbFormIDCkNoReach('Effect Item', [ALCH,ENCH,INGR,SCRL,SPEL]),
    {28} wbFormIDCkNoReach('Encounter Zone', [ECZN]),
    {29} wbFormIDCkNoReach('Equip Type', [EQUP]),
    {30} wbFormIDCkNoReach('Event Data', [FLST,KYWD,LCTN,NULL]),
    {31} wbFormIDCkNoReach('Faction', [FACT]),
    {32} wbFormIDCkNoReach('Faction', [FACT,NULL]),
    {33} wbFormIDCkNoReach('Form List', [FLST]),
    {34} wbFormIDCkNoReach('Furniture', [FLST,FURN]),
    {35} wbFormIDCkNoReach('Global', [GLOB]),
    {36} wbFormIDCkNoReach('Idle', [IDLE]),
    {37} wbFormIDCkNoReach('Keyword', [FLST,KYWD,NULL]),
    {38} wbFormIDCkNoReach('Location', [LCTN]),
    {39} wbFormIDCkNoReach('Location Ref Type', [LCRT]),
    {40} wbFormIDCkNoReach('Owner', [FACT,NPC_,NULL]).SetToStr(wbConditionOwnerToStr),
    {41} wbFormIDCkNoReach('Package', [PACK]),
    {42} wbFormIDCkNoReach('Perk', [PERK]),
    {43} wbFormIDCkNoReach('Quest', [QUST]).AddOverlay(wbConditionQuestOverlay),
    {44} wbFormIDCkNoReach('Race', [RACE]),
    {45} wbFormIDCkNoReach('Reference', [ACHR,PARW,PBAR,PBEA,PCON,PFLA,PGRE,PHZD,PLYR,PMIS,REFR,TRGT], True),
    {46} wbFormIDCkNoReach('Region', [REGN]),
    {47} wbFormIDCkNoReach('Scene', [SCEN]),
    {48} wbFormIDCkNoReach('Voice Type', [VTYP,FLST], [VTYP]),
    {49} wbFormIDCkNoReach('Weather', [WTHR]),
    {50} wbFormIDCkNoReach('Worldspace', [WRLD,FLST], [WRLD])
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
                {0}  'Subject',
                {1}  'Target',
                {2}  'Reference',
                {3}  'Combat Target',
                {4}  'Linked Reference',
                {5}  'Quest Alias',
                {6}  'Package Data',
                {7}  'Event Data',
                {8}  'Command Target',
                {9}  'Event Camera Ref',
                {10} 'My Killer'
                ])).SetAfterSet(wbConditionRunOnAfterSet),
          {8} wbUnion('Reference', wbConditionReferenceDecider, [
              {0} wbInteger('Unused', itU32, nil, cpIgnore),
              {1} wbFormIDCkNoReach('Reference', sigReferences)
              ]),
          {9} wbUnion('Parameter #3', wbConditionParam3Decider, [
              {0}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {1}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {2}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {3}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {4}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {5}  wbInteger('Quest Alias', itS32, wbConditionAliasToStr, wbAliasToInt).SetDefaultNativeValue(-1),
              {6}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {7}  wbInteger('Event Data', itS32,
                     wbEnum([], [
                      -1,    'None',
                      $314F, 'Created Object', //O1
                      $3146, 'Form',           //F1
                      $3147, 'Global',         //G1
                      $3149, 'Identifier',     //I1
                      $314B, 'Keyword 1',      //K1
                      $324B, 'Keyword 2',      //K2
                      $334B, 'Keyword 3',      //K3
                      $314C, 'Location 1',     //L1
                      $324C, 'Location 2',     //L2
                      $3150, 'Player 1',       //P1
                      $3250, 'Player 2',       //P2
                      $3251, 'Quest',          //Q1
                      $3152, 'Reference 1',    //R1
                      $3252, 'Reference 2',    //R2
                      $3352, 'Reference 3',    //R3
                      $3156, 'Value 1',        //V1
                      $3256, 'Value 2',        //V2
                      $7FFFFFFF, 'All'
                      ])).SetDefaultNativeValue(-1),
              {8}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {9}  wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1),
              {10} wbInteger('Parameter #3', itS32).SetDefaultNativeValue(-1)
              ])
          ]),
      {1} wbString(CIS1, 'Parameter #1'),
      {2} wbString(CIS2, 'Parameter #2')
      ]).SetToStr(wbConditionToStr)
        .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse)
    ).SetCountPath(CITC);

  wbICON := wbString(ICON, 'Inventory Image');
  wbMICO := wbString(MICO, 'Message Icon');
  wbPTRN := wbFormIDCk(PTRN, 'Preview Transform', [TRNS]);
  wbSTCP := wbFormIDCk(STCP, 'Animation Sound', [STAG]);
  wbNTRM := wbFormIDCk(NTRM, 'Native Terminal', [TERM]);
  wbYNAM := wbFormIDCk(YNAM, 'Sound - Pick Up', [SNDR]);
  wbZNAM := wbFormIDCk(ZNAM, 'Sound - Put Down', [SNDR]);
  wbCUSD := wbFormIDCk(CUSD, 'Sound - Crafting', [SNDR]);
  wbINRD := wbFormIDCk(INRD, 'Instance Naming', [INNR]);

  wbObjectProperty :=
    wbStructSK([0], 'Property', [
      wbActorValue,
      wbFloat('Value')
    ]).SetToStr(wbObjectPropertyToStr).IncludeFlag(dfCollapsed, clpObjectProperties in DefineOptions.Collapse);

  wbPRPS := wbArrayS(PRPS, 'Properties', wbObjectProperty);

  wbFLTR := wbString(FLTR, 'Filter');
  wbAPPR := wbArrayS(APPR, 'Attach Parent Slots', wbFormIDCk('Keyword', [KYWD]));
  wbFTYP := wbFormIDCk(FTYP, 'Forced Loc Ref Type', [LCRT]);
  wbATTX := wbLStringKC(ATTX, 'Activate Text Override', 0, cpTranslate);

  wbMNAMFurnitureMarker := wbInteger(MNAM, 'Active Markers / Flags', itU32, wbFlags([
    {0x00000001} 'Interaction Point 0',
    {0x00000002} 'Interaction Point 1',
    {0x00000004} 'Interaction Point 2',
    {0x00000008} 'Interaction Point 3',
    {0x00000010} 'Interaction Point 4',
    {0x00000020} 'Interaction Point 5',
    {0x00000040} 'Interaction Point 6',
    {0x00000080} 'Interaction Point 7',
    {0x00000100} 'Interaction Point 8',
    {0x00000200} 'Interaction Point 9',
    {0x00000400} 'Interaction Point 10',
    {0x00000800} 'Interaction Point 11',
    {0x00001000} 'Interaction Point 12',
    {0x00002000} 'Interaction Point 13',
    {0x00004000} 'Interaction Point 14',
    {0x00008000} 'Interaction Point 15',
    {0x00010000} 'Interaction Point 16',
    {0x00020000} 'Interaction Point 17',
    {0x00040000} 'Interaction Point 18',
    {0x00080000} 'Interaction Point 19',
    {0x00100000} 'Interaction Point 20',
    {0x00200000} 'Interaction Point 21',
    {0x00400000} 'Allow Awake Sound',
    {0x00800000} 'Enter With Weapon Drawn',
    {0x01000000} 'Play Anim When Full',
    {0x02000000} 'Disables Activation',
    {0x04000000} 'Is Perch',
    {0x08000000} 'Must Exit to Talk',
    {0x10000000} 'Use Static Avoid Node',
    {0x20000000} 'Unknown 29',
    {0x40000000} 'Has Model?',
    {0x80000000} 'Is Sleep Furniture'
  ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  wbSNAMMarkerParams :=
    wbArray(SNAM, 'Marker Parameters', wbStruct('Marker', [
      wbFloat('Offset X'),
      wbFloat('Offset Y'),
      wbFloat('Offset Z'),
      wbFloatAngle('Rotation Z', cpNormal, True),
      wbFormIDCk('Keyword', [KYWD, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFromVersion(125, wbInteger('Entry Types', itU8, wbFlags([
        'Front',
        'Rear',
        'Right',
        'Left',
        'Other',
        'Unused 5',
        'Unused 6',
        'Unused 7'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)),
      wbFromVersion(125, wbByteArray('Unknown', 3))
    ]).SetOptionalFrom(4)
      .SetSummaryKey([0, 1, 2, 3, 4, 5])
      .SetSummaryMemberPrefixSuffix(0, 'Offset (', ',')
      .SetSummaryMemberPrefixSuffix(1, '', ',')
      .SetSummaryMemberPrefixSuffix(2, '', ')')
      .SetSummaryMemberPrefixSuffix(3, 'Rotation ', '')
      .SetSummaryMemberPrefixSuffix(5, '{', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse));

  gdArmorPropertyEnum := wbEnum([
    { 0} 'Enchantments',
    { 1} 'BashImpactDataSet',
    { 2} 'BlockMaterial',
    { 3} 'Keywords',
    { 4} 'Weight',
    { 5} 'Value',
    { 6} 'Rating',
    { 7} 'AddonIndex',
    { 8} 'BodyPart',
    { 9} 'DamageTypeValue',
    {10} 'ActorValues',
    {11} 'Health',
    {12} 'ColorRemappingIndex',
    {13} 'MaterialSwaps'
  ]);

  gdActorPropertyEnum := wbEnum([
    { 0} 'Keywords',
    { 1} 'ForcedInventory',
    { 2} 'XPOffset',
    { 3} 'Enchantments',
    { 4} 'ColorRemappingIndex',
    { 5} 'MaterialSwaps'
  ]);

  gdWeaponPropertyEnum := wbEnum([
    { 0} 'Speed',
    { 1} 'Reach',
    { 2} 'MinRange',
    { 3} 'MaxRange',
    { 4} 'AttackDelaySec',
    { 5} 'Unknown 5',
    { 6} 'OutOfRangeDamageMult',
    { 7} 'SecondaryDamage',
    { 8} 'CriticalChargeBonus',
    { 9} 'HitBehaviour',
    {10} 'Rank',
    {11} 'Unknown 11',
    {12} 'AmmoCapacity',
    {13} 'Unknown 13',
    {14} 'Unknown 14',
    {15} 'Type',
    {16} 'IsPlayerOnly',
    {17} 'NPCsUseAmmo',
    {18} 'HasChargingReload',
    {19} 'IsMinorCrime',
    {20} 'IsFixedRange',
    {21} 'HasEffectOnDeath',
    {22} 'HasAlternateRumble',
    {23} 'IsNonHostile',
    {24} 'IgnoreResist',
    {25} 'IsAutomatic',
    {26} 'CantDrop',
    {27} 'IsNonPlayable',
    {28} 'AttackDamage',
    {29} 'Value',
    {30} 'Weight',
    {31} 'Keywords',
    {32} 'AimModel',
    {33} 'AimModelMinConeDegrees',
    {34} 'AimModelMaxConeDegrees',
    {35} 'AimModelConeIncreasePerShot',
    {36} 'AimModelConeDecreasePerSec',
    {37} 'AimModelConeDecreaseDelayMs',
    {38} 'AimModelConeSneakMultiplier',
    {39} 'AimModelRecoilDiminishSpringForce',
    {40} 'AimModelRecoilDiminishSightsMult',
    {41} 'AimModelRecoilMaxDegPerShot',
    {42} 'AimModelRecoilMinDegPerShot',
    {43} 'AimModelRecoilHipMult',
    {44} 'AimModelRecoilShotsForRunaway',
    {45} 'AimModelRecoilArcDeg',
    {46} 'AimModelRecoilArcRotateDeg',
    {47} 'AimModelConeIronSightsMultiplier',
    {48} 'HasScope',
    {49} 'ZoomDataFOVMult',
    {50} 'FireSeconds',
    {51} 'NumProjectiles',
    {52} 'AttackSound',
    {53} 'AttackSound2D',
    {54} 'AttackLoop',
    {55} 'AttackFailSound',
    {56} 'IdleSound',
    {57} 'EquipSound',
    {58} 'UnEquipSound',
    {59} 'SoundLevel',
    {50} 'ImpactDataSet',
    {61} 'Ammo',
    {62} 'CritEffect',
    {63} 'BashImpactDataSet',
    {64} 'BlockMaterial',
    {65} 'Enchantments',
    {66} 'AimModelBaseStability',
    {67} 'ZoomData',
    {68} 'ZoomDataOverlay',
    {69} 'ZoomDataImageSpace',
    {70} 'ZoomDataCameraOffsetX',
    {71} 'ZoomDataCameraOffsetY',
    {72} 'ZoomDataCameraOffsetZ',
    {73} 'EquipSlot',
    {74} 'SoundLevelMult',
    {75} 'NPCAmmoList',
    {76} 'ReloadSpeed',
    {77} 'DamageTypeValues',
    {78} 'AccuracyBonus',
    {79} 'AttackActionPointCost',
    {80} 'OverrideProjectile',
    {81} 'HasBoltAction',
    {82} 'StaggerValue',
    {83} 'SightedTransitionSeconds',
    {84} 'FullPowerSeconds',
    {85} 'HoldInputToPower',
    {86} 'HasRepeatableSingleFire',
    {87} 'MinPowerPerShot',
    {88} 'ColorRemappingIndex',
    {89} 'MaterialSwaps',
    {90} 'CriticalDamageMult',
    {91} 'FastEquipSound',
    {92} 'DisableShells',
    {93} 'HasChargingAttack',
    {94} 'ActorValues'
  ]);

  wbObjectModProperties :=
    wbArrayS('Properties', wbStructSK([4], 'Property', [
      wbInteger('Value Type', itU8, wbEnum([
        {0} 'Int',
        {1} 'Float',
        {2} 'Bool',
        {3} 'String',
        {4} 'FormID,Int',
        {5} 'Enum',
        {6} 'FormID,Float'
      ])),
      wbUnused(3),
      wbUnion('Function Type', wbOMODDataFunctionTypeDecider, [
        { Float }  wbInteger('Function Type', itU8, wbEnum(['SET', 'MUL+ADD', 'ADD'])),
        { Bool }   wbInteger('Function Type', itU8, wbEnum(['SET', 'AND', 'OR'])),
        { Enum }   wbInteger('Function Type', itU8, wbEnum(['SET'])),
        { FormID } wbInteger('Function Type', itU8, wbEnum(['SET', 'REM', 'ADD']))
      ]),
      wbUnused(3),
      wbInteger('Property', itU16, ObjectModPropertyToStr, ObjectModPropertyToInt),
      wbUnused(2),
      wbUnion('Value 1', wbOMODDataPropertyValue1Decider, [
        { 0} wbByteArray('Value 1 - Unknown', 4),
        { 1} wbInteger('Value 1 - Int', itU32),
        { 2} wbFloat('Value 1 - Float'),
        { 3} wbInteger('Value 1 - Bool', itU32, wbBoolEnum),
        { 4} wbFormID('Value 1 - FormID').SetToStr(wbOMODPropertyFormIDToStr),
        { 5} wbInteger('Value 1 - Enum', itU32, ObjectModValueToStr, ObjectModValueToInt),
        { 6} wbInteger('Sound Level', itU32, wbSoundLevelEnum),
        { 7} wbInteger('Stagger Value', itU32, wbStaggerEnum),
        { 8} wbInteger('Hit Behaviour', itU32, wbHitBehaviourEnum)
      ]),
      wbUnion('Value 2', wbOMODDataPropertyValue2Decider, [
        wbUnused(4).SetToStr(wbNothingWithout([])),
        wbInteger('Value 2 - Int', itU32),
        wbFloat('Value 2 - Float'),
        wbInteger('Value 2 - Bool', itU32, wbBoolEnum)
      ]).IncludeFlag(dfSummaryExcludeEmpty),
      wbFloat('Step').IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Step']))
    ]).SetSummaryKey([4, 2, 6, 7, 8, 0])
      .SetSummaryMemberPrefixSuffix(2, ' ', '')
      .SetSummaryMemberPrefixSuffix(6, ' ', '')
      .SetSummaryMemberPrefixSuffix(7, ', ', '')
      .SetSummaryMemberPrefixSuffix(8, ' (step ', ')')
      .SetSummaryMemberPrefixSuffix(0, ' {', '}')
      .SetSummaryDelimiter('')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)).SetCountPath('Property Count', True);

  wbOBTSReq := wbStruct(OBTS, 'Object Mod Template Item', [
    wbInteger('Include Count', itU32, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),  // fixed name for wbOMOD* handlers
    wbInteger('Property Count', itU32, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit), // fixed name for wbOMOD* handlers
    wbInteger('Level Min', itU8),
    wbUnused(1),
    wbInteger('Level Max', itU8),
    wbUnused(1),
    wbInteger('Parent Combination Index', itS16{, wbOBTEAddonIndexToStr, nil, cpNormal, True, nil, nil, -1}),
    wbInteger('Default', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
    wbArray('Keywords', wbFormIDCk('Keyword', [KYWD, NULL]), -4).IncludeFlag(dfCollapsed, clpKeywords in DefineOptions.Collapse),
    wbInteger('Min Level For Ranks', itU8),
    wbInteger('Alt Levels Per Tier', itU8),
    wbArray('Includes', wbStruct('Include', [
      wbFormIDCk('Mod', [OMOD]).IncludeFlag(dfSummaryNoName),
      wbInteger('Attach Point Index', itU8),
      wbInteger('Optional', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbInteger('Don''t Use All', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetSummaryKey([0, 1, 2, 3])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)).SetCountPath('Include Count', True).IncludeFlag(dfSummaryNoName),
    wbObjectModProperties.IncludeFlag(dfSummaryNoName)
  ], cpNormal, True).SetSummaryKeyOnValue([2, 4, 6, 7, 8, 9, 10, 11, 12])
    .IncludeFlagOnValue(dfSummaryMembersAsList);

  wbObjectTemplate := wbRStruct('Object Template', [
    wbInteger(OBTE, 'Count', itU32, nil, cpBenign),
    wbRArray('Combinations',
      wbRStruct('Combination', [
        wbEmpty(OBTF, 'Editor Only'),
        wbFULL,
        wbOBTSReq.IncludeFlag(dfTerminator).IncludeFlag(dfTerminatorTakesRest)
      ]).SetUnordered
        .SetSummaryKey([1, 2])
        .SetSummaryMemberPrefixSuffix(1, '"', '"')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    ).SetCountPath(OBTE),
    wbEmpty(STOP, 'Marker', cpNormal, True)
  ]).SetSummaryKey([1])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  // Sorting these where applicable, as I cannot reproduce any issues that arise from doing so
  var wbBoneDataItem :=
      wbRStruct('Bone Data Set', [
        wbRStruct('Bone Weight Scale Data', [
          wbInteger(BSMP, 'Weight Scale Target Gender', itU32, wbSexEnum),
          wbRArrayS('Bone Weight Scales',
            wbRStructSK([0], 'Bone Weight Scale Set', [
              wbString(BSMB, 'Name'),
              wbStruct(BSMS, 'Scale Set', [
                wbVec3('Thin'),
                wbVec3('Muscular'),
                wbVec3('Fat')
              ])
              .SetSummaryKeyOnValue([0,1,2])
              .SetSummaryPrefixSuffixOnValue(0, 'Thin: ', '')
              .SetSummaryPrefixSuffixOnValue(1, 'Muscular: ', '')
              .SetSummaryPrefixSuffixOnValue(2, 'Fat: ', '')
              .SetSummaryDelimiterOnValue(', ')
              .SetRequired
            ])
            .SetSummaryKey([1])
            .IncludeFlag(dfCollapsed, clpRACEBoneData in DefineOptions.Collapse)
          )
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, '', ':')
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName),
        wbRStruct('Bone Range Modifier Data', [
          wbInteger(BMMP, 'Range Modifier Target Gender', itU32, wbSexEnum),
          wbRArrayS('Bone Range Modifiers',
            wbRStructSK([0], 'Bone Range Modifier', [
              wbString(BSMB, 'Name'),
              wbStruct(BSMS, 'Range', [
                wbFloat('Min Y'),
                wbFloat('Min Z'),
                wbFloat('Max Y'),
                wbFloat('Max Z')
              ])
              .SetSummaryKeyOnValue([0,2,1,3])
              .SetSummaryPrefixSuffixOnValue(0, 'Y: [', '')
              .SetSummaryPrefixSuffixOnValue(2, 'to ', '],')
              .SetSummaryPrefixSuffixOnValue(1, 'Z: [', '')
              .SetSummaryPrefixSuffixOnValue(3, 'to ', ']')
              .IncludeFlag(dfCollapsed, clpRange in DefineOptions.Collapse)
              .SetRequired
            ])
            .SetSummaryKey([1])
            .IncludeFlag(dfCollapsed, clpRACEBoneData in DefineOptions.Collapse)
          )
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, '', ':')
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfSummaryMembersNoName);

  var wbArmorAddonBoneDataItem :=
      wbRStruct('Bone Scale Modifier Set', [
        wbInteger(BSMP, 'Target Gender', itU32, wbSexEnum),
        wbRArrayS('Bone Scale Modifiers',
          wbRStructSK([0], 'Bone Scale Modifier', [
            wbString(BSMB, 'Bone Name'),
            wbVec3(BSMS, 'Bone Scale Delta')
              .SetRequired
          ])
          .SetSummaryKey([1])
          .IncludeFlag(dfCollapsed, clpARMABoneData in DefineOptions.Collapse)
        )
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName);

  wbBSMPSequence := wbRArray('Bone Scale Data', wbBoneDataItem).SetSummaryName('Bone Sets');

  wbArmorAddonBSMPSequence := wbRArray('Sculpt Data', wbArmorAddonBoneDataItem).SetSummaryName('Bone Sets');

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

  RegisterRecordDef(ACTI, 'Activator',
    wbFlags(wbFlagsList([
      2, 'Never Fades',
      4, 'Non Occluder',
      6, 'Unknown 6',
      7, 'Heading Marker',
      8, 'Must Update Anims',
      9, 'Hidden From Local Map',
     10, 'Headtrack Marker',
     11, 'Used as Platform',
     13, 'Pack-In Use Only',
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
    wbPTRN,
    wbSTCP,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbPRPS,
    wbNTRM,
    wbFTYP,
    wbByteColors(PNAM, 'Marker Color'),
    wbFormIDCk(SNAM, 'Sound - Looping', [SNDR]),
    wbFormIDCk(VNAM, 'Sound - Activation', [SNDR]),
    wbFormIDCk(WNAM, 'Water Type', [WATR]),
    wbATTX,
    wbInteger(FNAM, 'Flags', itU16, wbFlags([
      'No Displacement',
      'Ignored by Sandbox',
      'Unknown 2',
      'Unknown 3',
      'Is a Radio'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(KNAM, 'Interaction Keyword', [KYWD]),
    wbStruct(RADR, 'Radio Receiver', [
      wbFormIDCk('Sound Model', [SOPM, NULL]).IncludeFlag(dfSummaryNoName).IncludeFlag(dfSummaryExcludeNULL),
      wbFloat('Frequency'),
      wbFloat('Volume').SetDefaultEditValue('1.0'),
      wbInteger('Starts Active', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbInteger('No Signal Static', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbCITC,
    wbConditions,
    wbNVNM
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

  RegisterRecordDef(ALCH, 'Ingestible',
    wbFlags(wbFlagsList([
      29, 'Medicine'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbKeywords,
    wbGenericModel,
    wbICON,
    wbMICO,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbETYP,
    wbCUSD,
    wbDESC,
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
      wbFormID('Addiction').IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Addiction Chance', 'Addiction'])),
      wbFloat('Addiction Chance').IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Addiction Chance', 'Addiction'])),
      wbFormIDCk('Sound - Consume', [SNDR, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 3, 2, 4, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbLStringKC(DNAM, 'Addiction Name', 0, cpTranslate),
    wbEffectsReq
  ]);

  RegisterRecordDef(AMMO, 'Ammunition',
    wbFlags(wbFlagsList([
      2, 'Non-Playable'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbDESC,
    wbKeywords,
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DNAM, '', [
      wbFormIDCk('Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'Ignores Normal Weapon Resistance',
        {0x02} 'Non-Playable',
        {0x04} 'Has Count Based 3D'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbFloat('Damage'),
      wbInteger('Health', itU32)
    ], cpNormal, True).SetSummaryKeyOnValue([3, 4, 0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbLStringKC(ONAM, 'Short Name', 0, cpTranslate),
    wbString(NAM1, 'Casing Model'),
    wbModelInfo(NAM2)
  ]);

  RegisterRecordDef(ANIO, 'Animated Object',
    wbFlags(wbFlagsList([
      9, 'Unknown 9'
    ]), [9]), [
    wbEDID,
    wbGenericModel,
    wbString(BNAM, 'Unload Event')
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ARMO, 'Armor',
    wbFlags(wbFlagsList([
      2, 'Non-Playable',
      6, 'Shield',
     10, 'Unknown 10',
     15, 'Unknown 15'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbEnchantment,
    wbRStruct('Male', [
      wbTexturedModel('World Model', [MOD2, MO2T], [wbMODC, wbMO2S, nil]),
      wbString(ICON, 'Icon Image'),
      wbString(MICO, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbRStruct('Female', [
      wbTexturedModel('World Model', [MOD4, MO4T], [wbMODC, wbMO4S, nil]),
      wbString(ICO2, 'Icon Image'),
      wbString(MIC2, 'Message Icon')
    ]).SetSummaryKey([0, 1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbBOD2,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbETYP,
    wbFormIDCk(BIDS, 'Block Bash Impact Data Set', [IPDS, NULL]),
    wbFormIDCk(BAMT, 'Alternate Block Material', [MATT, NULL]),
    wbFormIDCk(RNAM, 'Race', [RACE]),
    wbKeywords,
    wbDESC,
    wbINRD,
    wbRArray('Models',
      wbRStruct('Model', [
        wbInteger(INDX, 'Addon Index', itU16),
        wbFormIDCk(MODL, 'Armor Addon', [ARMA])
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '[', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
    ),
    wbStruct(DATA, '', [
      wbInteger('Value', itS32),
      wbFloat('Weight'),
      wbInteger('Health', itU32)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(FNAM, '', [
      wbInteger('Armor Rating', itU16),
      wbInteger('Base Addon Index', itU16),
      wbInteger('Stagger Rating', itU8, wbStaggerEnum),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbDamageTypeArray('Resistance'),
    wbFormIDCk(TNAM, 'Template Armor', [ARMO]),
    wbAPPR,
    wbObjectTemplate
  ]).SetAfterLoad(wbARMOAfterLoad);

  RegisterRecordDef(ARMA, 'Armor Addon',
    wbFlags(wbFlagsList([
      6, 'No Underarmor Scaling',
      9, 'Has Sculpt Data',
     30, 'Hi-Res 1st Person Only'
    ])), [
    wbEDID,
    wbBOD2,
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
      wbTexturedModel('Male', [MOD2, MO2T], [wbMO2C, wbMO2S, wbMO2F]),
      wbTexturedModel('Female', [MOD3, MO3T], [wbMO3C, wbMO3S, wbMO3F])
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbRStruct('1st Person', [
      wbTexturedModel('Male', [MOD4, MO4T], [wbMO4C, wbMO4S, wbMO4F]),
      wbTexturedModel('Female', [MOD5, MO5T], [wbMO5C, wbMO5S, wbMO5F])
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfStructFirstNotRequired),
    wbFormIDCK(NAM0, 'Male Skin Texture', [TXST, NULL]),
    wbFormIDCK(NAM1, 'Female Skin Texture', [TXST, NULL]),
    wbFormIDCK(NAM2, 'Male Skin Texture Swap List', [FLST, NULL]),
    wbFormIDCK(NAM3, 'Female Skin Texture Swap List', [FLST, NULL]),
    wbRArrayS('Additional Races', wbFormIDCK(MODL, 'Race', [RACE, NULL])),
    wbFormIDCk(SNDD, 'Footstep Sound', [FSTS, NULL]),
    wbFormIDCk(ONAM, 'Art Object', [ARTO]),
    wbArmorAddonBSMPSequence
  ]).SetSummaryKey([4])
    .SetAfterLoad(wbARMAAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(BOOK, 'Book', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbMICO,
    wbDESCreq,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbFormIDCk(FIMD, 'Featured Item Message', [MESG]),
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbStruct(DNAM, '', [
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'Advance Actor Value',
        {0x02} 'Can''t be Taken',
        {0x04} 'Add Spell',
        {0x08} 'Unknown 3',
        {0x10} 'Add Perk'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnion('Teaches', wbBOOKTeachesDecider, [
        wbUnused(4).SetToStr(wbNothingWithout([])),
        wbFormIDCk('Actor Value', [AVIF, NULL]),
        wbFormIDCk('Spell', [SPEL, NULL]),
        wbFormIDCk('Perk', [PERK, NULL])
      ]).IncludeFlag(dfSummaryExcludeEmpty),
      wbStruct('Text Offset' , [
        wbInteger('X', itU32),
        wbInteger('Y', itU32)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ], cpNormal, True).SetSummaryKeyOnValue([1, 2, 0])
      .SetSummaryPrefixSuffixOnValue(2, 'Text Offset (', ')')
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbLStringKC(CNAM, 'Description', 0, cpTranslate),
    wbFormIDCk(INAM, 'Inventory Art', [STAT])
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
      7, 'No Pre Vis',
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
    wbInteger(DATA, 'Flags', itU16,
      wbFlags([
      {0}  'Is Interior Cell',
      {1}  'Has Water',
      {2}  'Can''t Travel From Here',
      {3}  'No LOD Water',
      {4}  'Unknown 4',
      {5}  'Public Area',
      {6}  'Hand Changed',
      {7}  'Show Sky',
      {8}  'Use Sky Lighting',
      {9}  'Unknown 9',
      {10} 'Hidden from Interior Cell List',
      {11} 'Sunlight Shadows',
      {12} 'Distant LOD only',
      {13} 'Player Followers Can''t Travel Here',
      {14} 'Unknown 14',
      {15} 'Unknown 15'
      ])
    ).SetAfterSet(wbCELLDATAAfterSet)
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),

    wbByteArray(VISI, 'PreVis Files Timestamp', 2).SetToStr(wbTimeStampToString),
    wbFormIDCk(RVIS, 'In PreVis File Of', [CELL]),
    wbByteArray(PCMB, 'PreCombined Files Timestamp', 2).SetToStr(wbTimeStampToString),

    wbCellGrid,

    wbStruct(XCLL, 'Lighting', [
      wbByteColors('Ambient Color'),
      wbByteColors('Directional Color'),
      wbByteColors('Fog Color Near'),
      wbFloat('Fog Near'),
      wbFloat('Fog Far'),
      wbInteger('Directional Rotation XY', itS32),
      wbInteger('Directional Rotation Z', itS32),
      wbFloat('Directional Fade').SetDefaultEditValue('1.0'),
      wbFloat('Fog Clip Distance'),
      wbFloat('Fog Power').SetDefaultEditValue('1.0'),
      wbAmbientColors('Ambient Colors'),
      wbByteColors('Fog Color Far'),
      wbFloat('Fog Max').SetDefaultEditValue('1.0'),
      wbFloat('Light Fade Begin'),
      wbFloat('Light Fade End'),
      wbInteger('Inherits', itU32, wbFlags([
        {0x00000001} 'Ambient Color',
        {0x00000002} 'Directional Color',
        {0x00000004} 'Fog Color',
        {0x00000008} 'Fog Near',
        {0x00000010} 'Fog Far',
        {0x00000020} 'Directional Rotation',
        {0x00000040} 'Directional Fade',
        {0x00000080} 'Clip Distance',
        {0x00000100} 'Fog Power',
        {0x00000200} 'Fog Max',
        {0x00000400} 'Light Fade Distances'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Near Height Mid'),
      wbFloat('Near Height Range').SetDefaultEditValue('10000.0'),
      wbByteColors('Fog Color High Near'),
      wbByteColors('Fog Color High Far'),
      wbFloat('High Density Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog Near Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog Far Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog High Near Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog High Far Scale').SetDefaultEditValue('1.0'),
      wbFloat('Far Height Mid'),
      wbFloat('Far Height Range')
    ]).SetOptionalFrom(11)
      .SetSummaryKeyOnValue([0, 1, 2, 11, 3, 4, 15])
      .SetSummaryPrefixSuffixOnValue(15, 'Inherits {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetDontShow(wbCellExteriorDontShow)
      .SetIsRemovable(wbCellLightingIsRemovable),

    wbInteger(CNAM, 'Precombined Object Level XY', itU8),
    wbInteger(ZNAM, 'Precombined Object Level Z', itU8),
    wbByteArray(TVDT, 'Terrain Visibility Data'),
    wbMHDTCELL,
    wbFormIDCk(LTMP, 'Lighting Template', [LGTM, NULL], False, cpNormal, True),

    {>>> XCLW sometimes has $FF7FFFFF and causes invalid floation point <<<}
    wbFloat(XCLW, 'Water Height').SetGetCP(wbCELLXCLWGetConflictPriority),
    wbArrayS(XCLR, 'Regions',
      wbFormIDCk('Region', [REGN])
        .SetFormIDFilter(wbCELLRegionFilter)
        .SetToStr(wbCELLRegionToStr)
    ).SetDontShow(wbCellInteriorDontShow),
    wbFormIDCk(XLCN, 'Location', [LCTN]),
    wbRStruct('Water Current Velocities', [
      wbInteger(XWCN, 'Velocity Count', itU32, nil, cpBenign),
      wbArray(XWCU, 'Velocities',
        wbStruct('Current', [
          wbVec3('Velocity'),
          wbFloat
        ]).SetSummaryKey([0, 1])
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).SetCountPathOnValue(XWCN, False)
       .SetRequired
       .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
       .IncludeFlag(dfNotAlignable)
    ]).SetSummaryKey([1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCk(XCWT, 'Water', [WATR]),

    {--- Ownership ---}
    wbOwnership,

    wbFormIDCk(XILL, 'Lock List', [FLST, NPC_]),

    wbStruct(XILW, 'Exterior LOD', [
      wbFormIDCk('Worldspace', [WRLD]).IncludeFlag(dfSummaryNoName),
      wbFloat('Offset X'),
      wbFloat('Offset Y').IncludeFlag(dfSummaryNoName),
      wbFloat('Offset Z').IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(1, 'Offset (', '')
      .SetSummaryPrefixSuffixOnValue(3, '', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbString(XWEM, 'Water Environment Map'),
    wbFormIDCk(XCCM, 'Sky/Weather from Region', [REGN]),
    wbFormIDCk(XCAS, 'Acoustic Space', [ASPC]),
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN]),
    wbFormIDCk(XCMO, 'Music Type', [MUSC]),
    wbFormIDCk(XCIM, 'Image Space', [IMGS]),
    wbFormIDCk(XGDR, 'God Rays', [GDRY]),

    // those can be sorted I think, but makes copying records very slow since some cells have over 22000+ entries
    // DLC01Lair01 "The Mechanist's Lair" [CELL:010008A3]
    wbArrayS(XPRI, 'PreVis Reference Index', wbFormIDCk('Reference', [REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA])).SetSummaryName('References'),
    wbStruct(XCRI, 'Combined Reference Index', [
      wbInteger('Meshes Count', itU32),
      wbInteger('References Count', itU32),
      wbArrayS('Meshes',
        wbInteger('Combined Mesh', itU32, wbCombinedMeshIDToStr, wbCombinedMeshIDToInt)
      ).SetCountPath('Meshes Count', True).IncludeFlag(dfSummaryNoName),
      wbArrayS('References',  wbStructSK([0], 'Reference', [
        wbFormIDCk('Reference', [REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA]),
        wbInteger('Combined Mesh', itU32, wbCombinedMeshIDToStr, wbCombinedMeshIDToInt)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, 'in ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse), wbCELLCombinedRefsCounter).IncludeFlag(dfSummaryNoName).SetAfterSet(wbCELLCombinedRefsAfterSet)
    ]).SetSummaryKeyOnValue([2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]).SetAddInfo(wbCellAddInfo)
    .SetUnordered;

  RegisterRecordDef(CLAS, 'Class', [
    wbEDID,
    wbFULLReq,
    wbDESCReq,
    wbICON,
    wbPRPS,
    wbStruct(DATA, 'Data', [
      wbUnknown(4),
      wbFloat('Bleedout Default')
        .SetDefaultEditValue('0.15')
    ]).SetSummaryKeyOnValue([1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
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
      wbUnused(4),
      wbFloat('Rotation Velocity'),
      wbUnused(4),
      wbFloat('Particle Size X'),
      wbUnused(4),
      wbFloat('Particle Size Y'),
      wbUnused(4),
      wbFloat('Center Offset Min'),
      wbUnused(4),
      wbFloat('Center Offset Max'),
      wbUnused(4),
      wbFloat('Initial Rotation'),
      wbUnused(4),
      wbInteger('# of Subtextures X', itU32),
      wbUnused(4),
      wbInteger('# of Subtextures Y', itU32),
      wbUnused(4),
      wbInteger('Type', itU32, wbEnum([
        'Rain',
        'Snow'
      ])).IncludeFlag(dfSummaryNoName),
      wbUnused(4),
      wbInteger('Box Size', itU32).SetDefaultEditValue('4096'),
      wbUnused(4),
      wbFloat('Particle Density'),
      wbUnused(4)
    ]).SetOptionalFrom(10)
      .SetSummaryKeyOnValue([18, 22, 4, 6, 0, 2, 20])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbString(MNAM, 'Particle Texture')
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(RFCT, 'Visual Effect', [
    wbEDID,
    wbStruct(DATA, 'Effect Data', [
      wbFormIDCK('Effect Art', [ARTO, NULL]),
      wbFormIDCK('Shader', [EFSH, NULL]),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Rotate to Face Target',
        {0x00000002} 'Attach to Camera',
        {0x00000004} 'Inherit Rotation'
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
    wbPTRN,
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
    wbKeywords,
    wbFTYP,
    wbNTRM,
    wbPRPS,
    wbFormIDCk(SNAM, 'Sound - Open', [SNDR]),
    wbFormIDCk(QNAM, 'Sound - Close', [SNDR]),
    wbFormIDCk(TNAM, 'Sound - Take All', [SNDR]),
    wbFormIDCk(ONAM, 'Filter List', [FLST])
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
            wbInteger('Unknown', itU8),
            wbInteger('Warn', itU32).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Aggro Radius Behavior'])),
            wbInteger('Warn/Attack', itU32).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Aggro Radius Behavior'])),
            wbInteger('Attack', itU32).IncludeFlag(dfSummaryExcludeEmpty).SetToStr(wbNothingWithout(['Aggro Radius Behavior']))
          ]).SetSummaryKey([0, 2, 3, 4])
            .SetSummaryMemberMaxDepth(0, 1)
            .IncludeFlag(dfSummaryMembersAsList)
            .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse),
          wbFromVersion(29, wbInteger('No Slow Approach', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)),
          wbFromVersion(29, wbByteArray('Unknown', 3))
    ]).SetSummaryKeyOnValue([0, 1, 5, 2, 3, 4, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetRequired;

  RegisterRecordDef(CSTY, 'Combat Style',
    wbFlags(wbFlagsList([
      19, 'Allow Dual Wielding'
    ])), [
    wbEDID,
    wbStruct(CSGD, 'General', [
      wbFloat('Offensive Mult').SetDefaultEditValue('0.5'),
      wbFloat('Defensive Mult').SetDefaultEditValue('0.5'),
      wbFloat('Group Offensive Mult').SetDefaultEditValue('1.0'),
      wbFloat('Equipment Score Mult - Melee').SetDefaultEditValue('1.0'),
      wbFloat('Equipment Score Mult - Magic').SetDefaultEditValue('1.0'),
      wbFloat('Equipment Score Mult - Ranged').SetDefaultEditValue('1.0'),
      wbFloat('Equipment Score Mult - Shout').SetDefaultEditValue('1.0'),
      wbFloat('Equipment Score Mult - Unarmed').SetDefaultEditValue('1.0'),
      wbFloat('Equipment Score Mult - Staff').SetDefaultEditValue('1.0'),
      wbFloat('Avoid Threat Chance').SetDefaultEditValue('0.8'),
      wbFloat('Dodge Threat Chance').SetDefaultEditValue('0.2'),
      wbFloat('Evade Threat Chance').SetDefaultEditValue('0.2')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 9, 10, 11, 3, 4, 5, 6, 7, 8])
      .SetSummaryPrefixSuffixOnValue(3, 'Equipment Score Mult: Melee ', '')
      .SetSummaryPrefixSuffixOnValue(4, 'Magic ', '')
      .SetSummaryPrefixSuffixOnValue(5, 'Ranged ', '')
      .SetSummaryPrefixSuffixOnValue(6, 'Shout ', '')
      .SetSummaryPrefixSuffixOnValue(7, 'Unarmed ', '')
      .SetSummaryPrefixSuffixOnValue(8, 'Staff ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbUnknown(CSMD, cpIgnore),
    wbStruct(CSME, 'Melee', [
      wbFloat('Attack Staggered Mult').SetDefaultEditValue('1.0'),
      wbFloat('Power Attack Staggered Mult').SetDefaultEditValue('1.0'),
      wbFloat('Power Attack Blocking Mult').SetDefaultEditValue('1.0'),
      wbFloat('Bash Mult').SetDefaultEditValue('1.0'),
      wbFloat('Bash Recoil Mult').SetDefaultEditValue('1.0'),
      wbFloat('Bash Attack Mult').SetDefaultEditValue('1.0'),
      wbFloat('Bash Power Attack Mult').SetDefaultEditValue('1.0'),
      wbFloat('Special Attack Mult').SetDefaultEditValue('0.1'),
      wbFloat('Block When Staggered Mult').SetDefaultEditValue('1.0'),
      wbFloat('Attack When Staggered Mult').SetDefaultEditValue('1.0')
    ]).SetOptionalFrom(9)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbFloat(CSRA, 'Ranged Accuracy Mult', cpNormal, True).SetDefaultEditValue('0.75'),
    wbStruct(CSCR, 'Close Range', [
      wbFloat('Dueling - Circle Mult').SetDefaultEditValue('0.2'),
      wbFloat('Dueling - Fallback Mult').SetDefaultEditValue('0.2'),
      wbFloat('Flanking - Flank Distance').SetDefaultEditValue('0.2'),
      wbFloat('Flanking - Stalk Time').SetDefaultEditValue('0.2'),
      wbFloat('Charging - Charge Distance'),
      wbFloat('Charging - Throw Probability'),
      wbFloat('Charging - Sprint Fast Probability'),
      wbFloat('Charging - Sideswipe Probability'),
      wbFloat('Charging - Disengane Probability'),
      wbInteger('Charging - Throw Max Targets', itU32),
      wbFloat('Flanking - Flank Variance').SetDefaultEditValue('0.5')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(CSLR, 'Long Range', [
      wbFloat('Strafe Mult').SetDefaultEditValue('0.5'),
      wbFloat('Adjust Range Mult').SetDefaultEditValue('0.5'),
      wbFloat('Crouch Mult').SetDefaultEditValue('0.5'),
      wbFloat('Wait Mult').SetDefaultEditValue('0.5'),
      wbFloat('Range Mult').SetDefaultEditValue('0.5')
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbFloat(CSCV, 'Cover Search Distance Mult', cpNormal, True).SetDefaultEditValue('0.5'),
    wbStruct(CSFL, 'Flight', [
      wbFloat('Hover Chance').SetDefaultEditValue('0.5'),
      wbFloat('Dive Bomb Chance').SetDefaultEditValue('1.0'),
      wbFloat('Ground Attack Chance').SetDefaultEditValue('0.5'),
      wbFloat('Hover Time').SetDefaultEditValue('0.5'),
      wbFloat('Ground Attack Time').SetDefaultEditValue('0.5'),
      wbFloat('Perch Attack Chance').SetDefaultEditValue('0.5'),
      wbFloat('Perch Attack Time').SetDefaultEditValue('0.5'),
      wbFloat('Flying Attack Chance').SetDefaultEditValue('0.75')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger(DATA, 'Flags', itU32, wbFlags([
      {0x01} 'Dueling',
      {0x02} 'Flanking',
      {0x04} 'Allow Dual Wielding',
      {0x08} 'Charging',
      {0x10} 'Retarget Any Nearby Melee Target',
      {0x20} 'Unknown 5'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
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
    wbFormIDCkNoReach(QNAM, 'Quest', [QUST]).SetToStr(wbDIALQuestToStr),
    wbFormIDCk(KNAM, 'Keyword', [KYWD]),
    wbStruct(DATA, 'Data', [
      // this should not be named Flags since TwbFile.BuildReachable
      // expects Top-Level flag here from FNV
      wbInteger('Topic Flags', itU8,
        wbFlags([
        {0} 'Do All Before Repeating',
        {1} 'Unknown 1',
        {2} 'Unknown 2'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Category', itU8,
        wbEnum([
        {0} 'Player',
        {1} 'Command',
        {2} 'Scene',
        {3} 'Combat',
        {4} 'Favor',
        {5} 'Detection',
        {6} 'Service',
        {7} 'Miscellaneous'
        ])).IncludeFlag(dfSummaryNoName),
      wbInteger('Subtype', itU16,
        wbEnum([
        {0}   'Custom',
        {1}   'ForceGreet',
        {2}   'Rumors',
        {3}   'Custom',
        {4}   'Call',
        {5}   'Follow',
        {6}   'Move',
        {7}   'Attack',
        {8}   'Inspect',
        {9}   'Retrieve',
        {10}  'Stay',
        {11}  'Release',
        {12}  'ShowRelationships',
        {13}  'Reject',
        {14}  'Heal',
        {15}  'Assign',
        {16}  'Enter',
        {17}  'Custom',
        {18}  'Show',
        {19}  'Agree',
        {20}  'Refuse',
        {21}  'ExitFavorState',
        {22}  'MoralRefusal',
        {23}  'Trade',
        {24}  'PathingRefusal',
        {25}  'Attack',
        {26}  'PowerAttack',
        {27}  'Bash',
        {28}  'Hit',
        {29}  'Flee',
        {30}  'BleedOut',
        {31}  'AvoidThreat',
        {32}  'Death',
        {33}  'Block',
        {34}  'Taunt',
        {35}  'ThrowGrenade',
        {36}  'AllyKilled',
        {37}  'OrderFallback',
        {38}  'OrderMoveUp',
        {39}  'OrderFlank',
        {40}  'OrderTakeCover',
        {41}  'Retreat',
        {42}  'CoverMe',
        {43}  'SuppressiveFire',
        {44}  'CrippledLimb',
        {45}  'PairedAttack',
        {46}  'Steal',
        {47}  'Yield',
        {48}  'AcceptYield',
        {49}  'PickpocketCombat',
        {50}  'Assault',
        {51}  'Murder',
        {52}  'AssaultNC',
        {53}  'MurderNC',
        {54}  'PickpocketNC',
        {55}  'StealFromNC',
        {56}  'TrespassAgainstNC',
        {57}  'Trespass',
        {58}  'UNUSED01',
        {59}  'VoicePowerStartShort',
        {60}  'VoicePowerStartLong',
        {61}  'VoicePowerEndShort',
        {62}  'VoicePowerEndLong',
        {63}  'AlertIdle',
        {64}  'LostIdle',
        {65}  'NormalToAlert',
        {66}  'NormalToCombat',
        {67}  'NormalToLost',
        {68}  'AlertToNormal',
        {69}  'AlertToCombat',
        {70}  'CombatToNormal',
        {71}  'CombatToLost',
        {72}  'LostToNormal',
        {73}  'LostToCombat',
        {74}  'DetectFriendDie',
        {75}  'ServiceRefusal',
        {76}  'Repair',
        {77}  'Travel',
        {78}  'Training',
        {79}  'BarterExit',
        {80}  'RepairExit',
        {81}  'Recharge',
        {82}  'RechargeExit',
        {83}  'TrainingExit',
        {84}  'ObserveCombat',
        {85}  'NoticeCorpse',
        {86}  'TimeToGo',
        {87}  'Goodbye',
        {88}  'Hello',
        {89}  'SwingMeleeWeapon',
        {90}  'ShootBow',
        {91}  'ZKeyObject',
        {92}  'Jump',
        {93}  'KnockOverObject',
        {94}  'DestroyObject',
        {95}  'StandonFurniture',
        {96}  'LockedObject',
        {97}  'PickpocketTopic',
        {98}  'PursueIdleTopic',
        {99}  'SharedInfo',
        {100} 'SceneChoice',
        {101} 'PlayerCastProjectileSpell',
        {102} 'PlayerCastSelfSpell',
        {103} 'PlayerShout',
        {104} 'Idle',
        {105} 'EnterSprintBreath',
        {106} 'EnterBowZoomBreath',
        {107} 'ExitBowZoomBreath',
        {108} 'ActorCollidewithActor',
        {109} 'PlayerinIronSights',
        {110} 'OutofBreath',
        {111} 'CombatGrunt',
        {112} 'LeaveWaterBreath',
        {113} 'ImpatientPositive',
        {114} 'ImpatientNegative',
        {115} 'ImpatientNeutral',
        {116} 'ImpatientQuestion',
        {117} 'WaitingForPlayerInput',
        {118} 'Greeting',
        {119} 'PlayerActivateDoor',
        {120} 'PlayerActivateTerminals',
        {121} 'PlayerActivateFurniture',
        {122} 'PlayerActivateActivators',
        {123} 'PlayerActivateContainer',
        {124} 'PlayerAquireFeaturedItem'
        ])).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([1, 2, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbString(SNAM, 'Subtype Name', 4),
    wbInteger(TIFC, 'Info Count', itU32, nil, cpIgnore),
    wbINOM,
    wbINOA
  ]).SetSummaryKey([6])
    .SetAddInfo(wbDIALAddInfo)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DOOR, 'Door',
    wbFlags(wbFlagsList([
      {0x00000010}  4, 'Non Occluder',
      {0x00008000} 15, 'Has Distant LOD',
      {0x00010000} 16, 'Random Anim Start',
      {0x00800000} 23, 'Is Marker'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbNTRM,
    wbFormIDCk(SNAM, 'Sound - Open', [SNDR]),
    wbFormIDCk(ANAM, 'Sound - Close', [SNDR]),
    wbFormIDCk(BNAM, 'Sound - Loop', [SNDR]),
    wbInteger(FNAM, 'Flags', itU8, wbFlags([
      '',
      'Automatic',
      'Hidden',
      'Minimal Use',
      'Sliding',
      'Do Not Open in Combat Search',
      'No "To" Text'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbLStringKC(ONAM, 'Alternate Text - Open', 0, cpTranslate),
    wbLStringKC(CNAM, 'Alternate Text - Close', 0, cpTranslate),
    wbRArrayS('Random teleport destinations', wbFormIDCk(TNAM, 'Destination', [CELL, WRLD]))
  ]);

  RegisterRecordDef(EFSH, 'Effect Shader', [
    wbEDID,
    wbString(ICON, 'Fill Texture').SetRequired,
    wbString(ICO2, 'Particle Shader Texture'),
    wbString(NAM7, 'Holes Texture').SetRequired,
    wbString(NAM8, 'Membrane Palette Texture').SetRequired,
    wbString(NAM9, 'Particle Palette Texture'),
    wbUnknown(DATA).SetRequired,  // if form version < 62, ignored otherwise
    // format depends on Form Version (appear with form version 62, changed in form version 106), different for older records starting from the first field
    wbUnion(DNAM, '', wbFormVersionDecider(106), [
      wbStruct('Data (old format)', [
        wbByteArray('Unknown', 1),
        wbInteger('Membrane Shader - Source Blend Mode', itU32, wbBlendModeEnum),
        wbInteger('Membrane Shader - Blend Operation', itU32, wbBlendOpEnum),
        wbInteger('Membrane Shader - Z Test Function', itU32, wbZTestFuncEnum),
        wbByteColors('Fill/Texture Effect - Color Key 1'),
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
        wbFormIDCk('Ambient Sound', [SNDR, NULL]),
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
        wbInteger('Flags', itU32, wbFlags([
          'No Membrane Shader',
          'Membrane Grayscale Color',
          'Membrane Grayscale Alpha',
          'No Particle Shader',
          'Edge Effect Inverse',
          'Affect Skin Only',
          'Ignore Alpha',
          'Project UVs',
          'Ignore Base Geometry Alpha',
          'Lighting',
          'No Weapons',
          'Unknown 11',
          'Unknown 12',
          'Unknown 13',
          'Unknown 14',
          'Particle Animated',
          'Particle Grayscale Color',
          'Particle Grayscale Alpha',
          'Unknown 18',
          'Unknown 19',
          'Unknown 20',
          'Unknown 21',
          'Unknown 22',
          'Unknown 23',
          'Use Blood Geometry'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbFloat('Fill/Texture Effect - Texture Scale (U)'),
        wbFloat('Fill/Texture Effect - Texture Scale (V)'),
        wbInteger('Scene Graph Emit Depth Limit (unused)', itU16)
      ]).SetSummaryKey([4, 14])
        .SetSummaryMemberPrefixSuffix(4, 'Fill Color ', '')
        .SetSummaryMemberPrefixSuffix(14, 'Edge Color ', '')
        .IncludeFlag(dfSummaryMembersAsList),
      wbStruct('Data', [
        wbInteger('Membrane Shader - Source Blend Mode', itU32, wbBlendModeEnum).SetDefaultNativeValue(5),
        wbInteger('Membrane Shader - Blend Operation', itU32, wbBlendOpEnum).SetDefaultNativeValue(1),
        wbInteger('Membrane Shader - Z Test Function', itU32, wbZTestFuncEnum).SetDefaultNativeValue(3),
        wbByteColors('Fill/Texture Effect - Color Key 1'),
        wbFloat('Fill/Texture Effect - Alpha Fade In Time'),
        wbFloat('Fill/Texture Effect - Full Alpha Time'),
        wbFloat('Fill/Texture Effect - Alpha Fade Out Time'),
        wbFloat('Fill/Texture Effect - Presistent Alpha Ratio'),
        wbFloat('Fill/Texture Effect - Alpha Pulse Amplitude'),
        wbFloat('Fill/Texture Effect - Alpha Pulse Frequency').SetDefaultEditValue('1.0'),
        wbFloat('Fill/Texture Effect - Texture Animation Speed (U)'),
        wbFloat('Fill/Texture Effect - Texture Animation Speed (V)'),
        wbFloat('Edge Effect - Fall Off').SetDefaultEditValue('1.0'),
        wbByteColors('Edge Effect - Color'),
        wbFloat('Edge Effect - Alpha Fade In Time'),
        wbFloat('Edge Effect - Full Alpha Time'),
        wbFloat('Edge Effect - Alpha Fade Out Time'),
        wbFloat('Edge Effect - Persistent Alpha Ratio'),
        wbFloat('Edge Effect - Alpha Pulse Amplitude'),
        wbFloat('Edge Effect - Alpha Pulse Frequency').SetDefaultEditValue('1.0'),
        wbFloat('Fill/Texture Effect - Full Alpha Ratio').SetDefaultEditValue('1.0'),
        wbFloat('Edge Effect - Full Alpha Ratio').SetDefaultEditValue('1.0'),
        wbInteger('Membrane Shader - Dest Blend Mode', itU32, wbBlendModeEnum).SetDefaultNativeValue(6),
        wbFloat('Holes Animation - Start Time'),
        wbFloat('Holes Animation - End Time').SetDefaultEditValue('10.0'),
        wbFloat('Holes Animation - Start Value').SetDefaultEditValue('255.0'),
        wbFloat('Holes Animation - End Value'),
        wbFormIDCk('Ambient Sound', [SNDR, NULL]),
        wbByteColors('Fill/Texture Effect - Color Key 2'),
        wbByteColors('Fill/Texture Effect - Color Key 3'),
        wbInteger('Unknown', itU8).SetDefaultEditValue('4'),
        wbStruct('Fill/Texture Effect - Color Key Scale/Time', [
          wbFloat('Color Key 1 - Scale').SetDefaultEditValue('1.0'),
          wbFloat('Color Key 2 - Scale').SetDefaultEditValue('1.0'),
          wbFloat('Color Key 3 - Scale').SetDefaultEditValue('1.0'),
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
        wbInteger('Flags', itU32, wbFlags([
          'No Membrane Shader',
          'Membrane Grayscale Color',
          'Membrane Grayscale Alpha',
          'No Particle Shader',
          'Edge Effect - Inverse',
          'Affect Skin Only',
          'Texture Effect - Ignore Alpha',
          'Texture Effect - Project UVs',
          'Ignore Base Geometry Alpha',
          'Texture Effect - Lighting',
          'Texture Effect - No Weapons',
          'Use Alpha Sorting',
          'Prefer Dismembered Limbs',
          'Unknown 13',
          'Unknown 14',
          'Particle Animated',
          'Particle Grayscale Color',
          'Particle Grayscale Alpha',
          'Unknown 18',
          'Unknown 19',
          'Unknown 20',
          'Unknown 21',
          'Unknown 22',
          'Unknown 23',
          'Use Blood Geometry (Weapons Only)'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbFloat('Fill/Texture Effect - Texture Scale (U)').SetDefaultEditValue('1.0'),
        wbFloat('Fill/Texture Effect - Texture Scale (V)').SetDefaultEditValue('1.0')
      ]).SetSummaryKey([3, 13])
        .SetSummaryMemberPrefixSuffix(3, 'Fill Color ', '')
        .SetSummaryMemberPrefixSuffix(13, 'Edge Color ', '')
        .IncludeFlag(dfSummaryMembersAsList)
    ], cpNormal, True),
    wbGenericModel
  ]).SetSummaryKey([1, 2, 3])
    .SetSummaryDelimiter(', ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ENCH, 'Enchantment', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbStruct(ENIT, 'Effect Data', [
      wbInteger('Enchantment Cost', itS32),
      wbInteger('Flags', itU32, wbFlags([
        'No Auto-Calc',
        '',
        'Extend Duration On Recast'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Cast Type', itU32, wbCastEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Enchantment Amount', itS32),
      wbInteger('Target Type', itU32, wbTargetEnum).IncludeFlag(dfSummaryNoName),
      wbInteger('Enchant Type', itU32, wbEnum([], [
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
      {0x00000004}  2, 'Non-Playable'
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

  var wbFactionRank :=
    wbRStructSK([0], 'Rank', [
      wbInteger(RNAM, 'Rank#', itU32),
      wbLString(MNAM, 'Male Title', 0, cpTranslate),
      wbLString(FNAM, 'Female Title', 0, cpTranslate),
      wbString(INAM, 'Insignia (unused)')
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
    wbStruct(DATA, 'Flags', [
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Hidden From NPC',
        {0x00000002} 'Special Combat',
        {0x00000004} 'Unknown 3',
        {0x00000008} 'Unknown 4',
        {0x00000010} 'Unknown 5',
        {0x00000020} 'Unknown 6',
        {0x00000040} 'Track Crime',
        {0x00000080} 'Ignore Crimes: Murder',
        {0x00000100} 'Ignore Crimes: Assault',
        {0x00000200} 'Ignore Crimes: Stealing',
        {0x00000400} 'Ignore Crimes: Trespass',
        {0x00000800} 'Do Not Report Crimes Against Members',
        {0x00001000} 'Crime Gold - Use Defaults',
        {0x00002000} 'Ignore Crimes: Pickpocket',
        {0x00004000} 'Vendor',
        {0x00008000} 'Can Be Owner',
        {0x00010000} 'Ignore Crimes: Werewolf (unused)'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(JAIL, 'Exterior Jail Marker', [REFR]),
    wbFormIDCk(WAIT, 'Follower Wait Marker', [REFR]),
    wbFormIDCk(STOL, 'Stolen Goods Container', [REFR]),
    wbFormIDCk(PLCN, 'Player Inventory Container', [REFR]),
    wbFormIDCk(CRGR, 'Shared Crime Faction List', [FLST]),
    wbFormIDCk(JOUT, 'Jail Outfit', [OTFT]),
    wbStruct(CRVA, 'Crime Values', [
      wbInteger('Arrest', itU8, wbBoolEnum).SetDefaultEditValue('True'),
      wbInteger('Attack On Sight', itU8, wbBoolEnum).SetDefaultEditValue('True'),
      wbInteger('Murder', itU16),
      wbInteger('Assault', itU16),
      wbInteger('Trespass', itU16),
      wbInteger('Pickpocket', itU16),
      wbInteger('Unknown', itU16),
      wbFloat('Steal Multiplier'),
      wbInteger('Escape', itU16),
      wbInteger('Werewolf (unused)', itU16)
    ]).SetOptionalFrom(7)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 7, 8])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetRequired,
    wbRArrayS('Ranks', wbFactionRank),
    wbFormIDCk(VEND, 'Vendor Buy/Sell List', [FLST]),
    wbFormIDCk(VENC, 'Merchant Container', [REFR]),
    wbStruct(VENV, 'Vendor Values', [
      wbInteger('Start Hour', itU16),
      wbInteger('End Hour', itU16).SetDefaultEditValue('24'),
      wbInteger('Radius', itU16),
      wbUnknown(2),
      wbInteger('Buys Stolen Items', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty).SetDefaultEditValue('True'),
      wbInteger('Buy/Sell Everything Not In List?', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbInteger('Buys NonStolen Items', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty).SetDefaultEditValue('True'),
      wbInteger('Unknown', itU8)
    ]).SetSummaryKeyOnValue([0, 1, 2, 4, 5, 6])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)
      .SetRequired,
    wbPLVD,
    wbCITC,
    wbConditions
  ]);

  RegisterRecordDef(FURN, 'Furniture',
    wbFlags(wbFlagsList([
      {0x00000004}  2, 'Has Container',
      {0x00000010}  4, 'Unknown 4',
      {0x00000080}  7, 'Is Perch',
      {0x00002000} 13, 'Unknown 13',
      {0x00008000} 15, 'Has Distant LOD',
      {0x00010000} 16, 'Random Anim Start',
      {0x00800000} 23, 'Is Marker',
      {0x02000000} 25, 'Power Armor',
      {0x10000000} 28, 'Must Exit To Talk',
      {0x20000000} 29, 'Child Can Use'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbPRPS,
    wbNTRM,
    wbFTYP,
    wbByteColors(PNAM, 'Marker Color (Unused)').SetRequired,
    wbFormIDCk(WNAM, 'Drinking Water Type', [WATR]),
    wbATTX,
    wbInteger(FNAM, 'Flags', itU16, wbFlags([
      {0x0001} 'Unknown 0',
      {0x0002} 'Ignored By Sandbox'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      .SetRequired,
    wbCITC,
    wbConditions,
    wbCOCT,
    wbCNTOs,
    wbMNAMFurnitureMarker,
    wbStruct(WBDT, 'Workbench Data', [
      wbInteger('Bench Type', itU8, wbEnum([
        {0} 'None',
        {1} 'Create Object', // used only for MS11Workbench [FURN:00091FD5]
        {2} 'Weapons', // used for the Weapons (plural) workbench
        {3} 'Enchanting (unused)', // not used
        {4} 'Enchanting Experiment (unused)', // not used
        {5} 'Alchemy', // used for Chemistry and Cooking, so Alchemy is probably okay
        {6} 'Alchemy Experiment (unused)', // not used
        {7} 'Armor', // FO4 calls this the Armor workbench, no mention of Smithing
        {8} 'Power Armor', // used for Power Armor stations
        {9} 'Robot Mod' // used for Robot stations
      ])),
      wbUnused(1)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(NAM1, 'Associated Form', [ARMO, WEAP, PERK, SPEL, HAZD]),
    wbRArray('Markers', wbRStruct('Marker', [
      wbInteger(ENAM, 'Marker Index', itS32),
      wbStruct(NAM0, 'Disabled Entry Points', [
        wbByteArray('Unknown', 2),
        wbInteger('Disabled Points', itU16, wbFurnitureEntryTypeFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]).SetSummaryKeyOnValue([1])
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      //wbFormIDCk(FNMK, 'Marker Keyword', [KYWD, NULL])
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryMemberPrefixSuffix(1, 'Disabled Entry Points {', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbRArray('Marker Entry Points', wbStruct(FNPR, 'Marker', [
      wbInteger('Type', itU16, wbFurnitureAnimTypeEnum),
      wbInteger('Entry Points', itU16, wbFurnitureEntryTypeFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfNoMove),
    wbString(XMRK, 'Marker Model'),
    wbSNAMMarkerParams,
    wbAPPR,
    wbObjectTemplate,
    wbNVNM
  ]);

  RegisterRecordDef(GLOB, 'Global',
    wbFlags(wbFlagsList([
      {0x00000040}  6, 'Constant'
    ])), [
    wbEDID,
    wbInteger(FNAM, 'Type', itU8, wbEnum([], [
             0, 'Unknown',
      Ord('s'), 'Short',
      Ord('l'), 'Long',
      Ord('f'), 'Float',
      Ord('b'), 'Boolean'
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

  RegisterRecordDef(KYWD, 'Keyword',
    wbFlags(wbFlagsList([
      {0x00080000} {15} 15, 'Restricted'
    ])), [
    wbEDID,
    wbByteRGBA(CNAM).SetRequired,
    wbString(DNAM, 'Notes'),
    wbInteger(TNAM, 'Type', itU32, wbKeywordTypeEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty)
      .SetDefaultEditValue('None')
      .SetRequired,
    wbFormIDCk(DATA, 'Attraction Rule', [AORU]),
    wbFULL,
    wbString(NNAM, 'Display Name') {Legacy record replaced with FULL}
  ]).SetSummaryKey([3, 2])
    .SetSummaryMemberPrefixSuffix(3, 'Type ', '')
    .SetSummaryMemberPrefixSuffix(2, '"', '"')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LCRT, 'Location Reference Type', [
    wbEDID,
    wbByteRGBA(CNAM).SetRequired,
    wbInteger(TNAM, 'Type', itU32, wbKeywordTypeEnum)
      .SetDefaultEditValue('None')
      .SetRequired
  ]);

  RegisterRecordDef(AACT, 'Action',
    wbFlags(wbFlagsList([
      {0x00080000} {15} 15, 'Restricted'
    ])), [
    wbEDID,
    wbByteRGBA(CNAM).SetRequired,
    wbString(DNAM, 'Notes'),
    wbInteger(TNAM, 'Type', itU32, wbKeywordTypeEnum)
      .SetDefaultEditValue('None')
      .SetRequired,
    wbFormIDCk(DATA, 'Attraction Rule', [AORU]),
    wbFULL
  ]);

  RegisterRecordDef(TXST, 'Texture Set', [
    wbEDID,
    wbObjectBounds,
    wbRStruct('Textures (RGB/A)', [
      wbString(TX00, 'Diffuse'),
      wbString(TX01, 'Normal/Gloss'),
      wbString(TX03, 'Glow'),
      wbString(TX04, 'Height'),
      wbString(TX05, 'Environment'),
      wbString(TX02, 'Wrinkles'), {TX05 TX02 TX06 Yes this has to go here}
      wbString(TX06, 'Multilayer'),
      wbString(TX07, 'Smooth Spec')
    ]).SetSummaryKey([0])
      .IncludeFlag(dfSummaryMembersNoName),
    wbDODT,
    wbInteger(DNAM, 'Flags', itU16, wbFlags([
      {0x0001} 'No Specular Map',
      {0x0002} 'Facegen Textures',
      {0x0004} 'Has Model Space Normal Map'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbString(MNAM, 'Material')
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
      {4} 'Use Solid Tint',
      {5} 'Uses Body Texture'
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
      {6} 'Eyebrows',
      {7} 'Meatcaps',
      {8} 'Teeth',
      {9} 'Head Rear'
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
    wbFormIDCk(RNAM, 'Valid Races', [FLST]),
    wbConditions
  ]);

  RegisterRecordDef(ASPC, 'Acoustic Space', [
    wbEDID,
    wbObjectBounds,
    wbFormIDCk(SNAM, 'Looping Sound', [SNDR]),
    wbFormIDCk(RDAT, 'Use Sound from Region (Interiors Only)', [REGN]),
    wbFormIDCk(BNAM, 'Environment Type', [REVB]),
    wbInteger(XTRI, 'Is Interior', itU8, wbBoolEnum, cpNormal, True),
    wbInteger(WNAM, 'Weather Attenuation (dB)', itU16, wbDiv(100)).SetRequired
  ]);

  RegisterRecordDef(MSTT, 'Moveable Static',
    wbFlags(wbFlagsList([
       8, 'Must Update Anims',
       9, 'Hidden From Local Map',
      11, 'Used As Platform',
      13, 'Pack-In Use Only',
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
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbPRPS,
    wbInteger(DATA, 'On Local Map', itU8, wbBoolEnum)
      .SetDefaultNativeValue(1)
      .SetRequired,
    wbFormIDCk(SNAM, 'Looping Sound', [SNDR])
  ]).SetSummaryKey([5])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IDLM, 'Idle Marker',
    wbFlags(wbFlagsList([
    29, 'Child Can Use'
    ])), [
    wbEDID,
    wbObjectBounds,
    wbKeywords,
    wbIdleAnimation.SetRequired,
    wbGenericModel,
    wbFormIDCk(PNAM, 'Anim Archtype', [KYWD])
      .SetAfterSet(wbIdleMarkerPNAMAfterSet)
      .SetDontShow(wbIdleMarkerPNAMDontShow),
    wbFormIDCk(QNAM, 'Flavor Anim', [KYWD])
      .SetAfterSet(wbIdleMarkerQNAMAfterSet)
      .SetDontShow(wbIdleMarkerQNAMDontShow)
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(PROJ, 'Projectile', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbDEST,
    wbByteArray(DATA, 'Unused', 0, cpIgnore),
    wbStruct(DNAM, 'Data', [
      wbInteger('Flags', itU16, wbFlags([
        {0x00001} 'Hitscan',
        {0x00002} 'Explosion',
        {0x00004} 'Alt. Trigger',
        {0x00008} 'Muzzle Flash',
        {0x00010} 'Unknown 4',
        {0x00020} 'Can Be Disabled',
        {0x00040} 'Can Be Picked Up',
        {0x00080} 'Supersonic',
        {0x00100} 'Pins Limbs',
        {0x00200} 'Pass Through Small Transparent',
        {0x00400} 'Disable Combat Aim Correction',
        {0x00800} 'Penetrates Geometry',
        {0x01000} 'Continuous Update',
        {0x02000} 'Seeks Target'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU16, wbEnum([], [
        $01, 'Missile',
        $02, 'Lobber',
        $04, 'Beam',
        $08, 'Flame',
        $10, 'Cone',
        $20, 'Barrier',
        $40, 'Arrow'
      ])).IncludeFlag(dfSummaryNoName).SetDefaultEditValue('Missile'),
      wbFloat('Gravity'),
      wbFloat('Speed').SetDefaultEditValue('1000.0'),
      wbFloat('Range').SetDefaultEditValue('4000.0'),
      wbFormIDCk('Light', [LIGH, NULL]),
      wbFormIDCk('Muzzle Flash - Light', [LIGH, NULL]),
      wbFloat('Explosion - Alt. Trigger - Proximity'),
      wbFloat('Explosion - Alt. Trigger - Timer'),
      wbFormIDCk('Explosion', [EXPL, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Sound', [SNDR, NULL]),
      wbFloat('Muzzle Flash - Duration'),
      wbFloat('Fade Duration'),
      wbFloat('Impact Force'),
      wbFormIDCk('Sound - Countdown', [SNDR, NULL]),
      wbFormIDCk('Sound - Disable', [SNDR, NULL]),
      wbFormIDCk('Default Weapon Source', [WEAP, NULL]),
      wbFloat('Cone Spread'),
      wbFloat('Collision Radius').SetDefaultEditValue('10.0'),
      wbFloat('Lifetime'),
      wbFloat('Relaunch Interval').SetDefaultEditValue('0.25'),
      wbFormIDCk('Decal Data', [TXST, NULL]),
      wbFormIDCk('Collision Layer', [COLL, NULL]),
      wbInteger('Tracer Frequency', itU8),
      wbFormIDCk('VATS Projectile', [PROJ, NULL])
    ]).SetSummaryKeyOnValue([1, 3, 4, 2, 9, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbRStructSK([0], 'Muzzle Flash Model', [
      wbString(NAM1, 'Model FileName'),
      wbModelInfo(NAM2)
    ], [], cpNormal, True),
    wbInteger(VNAM, 'Sound Level', itU32, wbSoundLevelEnum, cpNormal, True)
      .SetDefaultEditValue('Normal')
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(HAZD, 'Hazard', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbGenericModel  ,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD, NULL]),
    wbStruct(DNAM, 'Data', [
      wbInteger('Limit', itU32),
      wbFloat('Radius'),
      wbFloat('Lifetime'),
      wbFloat('Image Space Radius'),
      wbFloat('Target Interval').SetDefaultEditValue('0.3'),
      wbInteger('Flags', itU32, wbFlags([
        {0x01} 'Affects Player Only',
        {0x02} 'Inherit Duration from Spawn Spell',
        {0x04} 'Align to Impact Normal',
        {0x08} 'Inherit Radius from Spawn Spell',
        {0x10} 'Drop to Ground',
        {0x20} 'Taper Effectiveness by Proximity'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFormIDCk('Effect', [SPEL, ENCH, NULL]),
      wbFormIDCk('Light', [LIGH, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Impact Data Set', [IPDS, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Sound', [SNDR, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbStruct('Taper Effectiveness', [
        wbFloat('Full Effect Radius'),
        wbFloat('Taper Weight'),
        wbFloat('Taper Curse')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([6, 0, 1, 2, 4, 3, 7, 8, 9, 10, 5])
      .SetSummaryPrefixSuffixOnValue(10, 'Taper Effectiveness (', ')')
      .SetSummaryPrefixSuffixOnValue(5, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]);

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
      wbInteger('Vertex', itU16)),
    IfThen(DefineOptions.SimpleRecords,
      wbArrayS(MNAM, 'PreCut Map Entries',
        wbStructSK([0], 'PreCut Map Entry', [
          wbFormID('Reference'),
          wbArray('Triangles',
            wbByteArray('Triangle', 2),
          -2).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
        ]).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
      ).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
      wbArrayS(MNAM, 'PreCut Map Entries',
        wbStructSK([0], 'PreCut Map Entry', [
          wbFormID('Reference'),
          wbArrayS('Triangles',
            wbInteger('Triangle', itU16).SetLinksToCallback(wbTriangleLinksTo),
          -2).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
        ]).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
      ).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse)
    )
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
            wbStruct('Unused', [wbEmpty('Unused')]).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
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
        .IncludeFlag(dfFastAssign)
        .IncludeFlag(dfSummaryMembersNoName)
    ).SetAfterLoad(wbNAVINavmeshInfosAfterLoad)
     .IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse),
    wbStruct(NVPP, 'Precomputed Pathing', [
      wbArray('Precomputed Paths',
        wbArray('Path',
          wbFormIDCk('Navmesh', [NAVM]),
        -1).IncludeFlag(dfCollapsed, clpNavmesh in DefineOptions.Collapse).SetSummaryName('Navmeshes'),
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
    wbObjectBounds,
    wbFULL,
    wbGenericModel,
    wbEnchantment,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD]),
    wbStruct(DATA, 'Data', [
      wbFormIDCk('Light', [LIGH, NULL]),
      wbFormIDCk('Sound 1', [SNDR, NULL]),
      wbFormIDCk('Sound 2', [SNDR, NULL]),
      wbFormIDCk('Impact Data Set', [IPDS, NULL]),
      wbFormID('Placed Object').IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Spawn Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFloat('Force'),
      wbFloat('Damage'),
      wbFromVersion(97, wbFloat('Inner Radius')),
      wbFloat('Outer Radius'),
      wbFloat('IS Radius'),
      wbFloat('Vertical Offset Mult'),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Unknown 0',
        {0x00000002} 'Always Uses World Orientation',
        {0x00000004} 'Knock Down - Always',
        {0x00000008} 'Knock Down - By Formula',
        {0x00000010} 'Ignore LOS Check',
        {0x00000020} 'Push Explosion Source Ref Only',
        {0x00000040} 'Ignore Image Space Swap',
        {0x00000080} 'Chain',
        {0x00000100} 'No Controller Vibration',
        {0x00000200} 'Placed Object Persists',
        {0x00000400} 'Skip Underwater Tests'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Sound Level', itU32, wbSoundLevelEnum)
        .SetDefaultEditValue('Normal'),
      wbFromVersion(70, wbFloat('Placed Object AutoFade Delay')),
      wbFromVersion(91, wbInteger('Stagger', itU32, wbEnum([
        'None',
        'Small',
        'Medium',
        'Large',
        'Extra Large'
      ]))),
      wbFromVersion(112, wbStruct('Spawn', [
        wbFloat('X'),
        wbFloat('Y').IncludeFlag(dfSummaryNoName),
        wbFloat('Z').IncludeFlag(dfSummaryNoName),
        wbFloat('Spread Degrees'),
        wbInteger('Count', itU32)
      ]).SetSummaryKey([4, 3, 0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, 'at (', '')
        .SetSummaryMemberPrefixSuffix(2, '', ')')
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
    ]).SetOptionalFrom(13)
      .SetSummaryKeyOnValue([7, 8, 9, 6, 15, 4, 5, 12])
      .SetSummaryPrefixSuffixOnValue(12, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DEBR, 'Debris', [
    wbEDID,
    wbRArray('Models', wbDebrisModel(wbModelInfo(MODT)), cpNormal, True)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IMGS, 'Image Space', [
    wbEDID,
    wbStruct(ENAM, 'Image Space Data', [
      wbStruct('HDR', [
        wbFloat('Eye Adapt Speed'),
        wbFloat('Tonemap E'),
        wbFloat('Bloom Threshold'),
        wbFloat('Bloom Scale'),
        wbFloat('Auto Exposure Min/Max'),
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
        wbFloatColors('Color')
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([1, 2])
      .SetSummaryPrefixSuffixOnValue(1, 'Cinematic (', ')')
      .SetSummaryPrefixSuffixOnValue(2, 'Tint (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(HNAM, 'HDR', [
      wbFloat('Eye Adapt Speed').SetDefaultEditValue('3.0'),
      wbFloat('Tonemap E').SetDefaultEditValue('7.0'),
      wbFloat('Bloom Threshold').SetDefaultEditValue('0.6'),
      wbFloat('Bloom Scale').SetDefaultEditValue('0.5'),
      wbFloat('Auto Exposure Max').SetDefaultEditValue('0.15'),
      wbFloat('Auto Exposure Min').SetDefaultEditValue('0.15'),
      wbFloat('Sunlight Scale').SetDefaultEditValue('1.8'),
      wbFloat('Sky Scale').SetDefaultEditValue('1.5'),
      wbFloat('Middle Gray').SetDefaultEditValue('3.0')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8])
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(CNAM, 'Cinematic', [
      wbFloat('Saturation').SetDefaultEditValue('0.9'),
      wbFloat('Brightness').SetDefaultEditValue('1.5'),
      wbFloat('Contrast').SetDefaultEditValue('1.1')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(TNAM, 'Tint', [
      wbFloat('Amount'),
      wbFloatColors('Color')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(DNAM, 'Depth of Field', [
      wbFloat('Strength'),
      wbFloat('Distance'),
      wbFloat('Range'),
      wbUnused(2),
      wbInteger('Sky / Blur Radius', itU16, wbEnum([], [
            0, 'None',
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
      ])).IncludeFlag(dfSummaryNoName).SetDefaultEditValue('Radius 0'),
      wbFloat('Vignette Radius'),
      wbFloat('Vignette Strength')
    ]).SetOptionalFrom(5)
      .SetSummaryKeyOnValue([0, 1, 2, 4, 5, 6])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbString(TX00, 'LUT')
  ]);

  RegisterRecordDef(IMAD, 'Image Space Adapter', [
    wbEDID.SetRequired,
    wbStruct(DNAM, 'Data', [
      wbInteger('Animatable', itU32, wbBoolEnum),
      wbFloat('Duration').SetDefaultEditValue('1.0'),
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
      wbInteger('Tint Color', itU32).SetDefaultEditValue('2'),
      wbInteger('Blur Radius', itU32).SetDefaultEditValue('2'),
      wbInteger('Double Vision Strength', itU32).SetDefaultEditValue('2'),
      wbInteger('Radial Blur Strength', itU32).SetDefaultEditValue('2'),
      wbInteger('Radial Blur Ramp Up', itU32).SetDefaultEditValue('2'),
      wbInteger('Radial Blur Start', itU32).SetDefaultEditValue('2'),
      wbInteger('Radial Blur - Use Target', itU32, wbBoolEnum),
      wbFloat('Radial Blur Center X').SetDefaultEditValue('0.5'),
      wbFloat('Radial Blur Center Y').SetDefaultEditValue('0.5'),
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
      wbInteger('Radial Blur Ramp Down', itU32).SetDefaultEditValue('2'),
      wbInteger('Radial Blur Down Start', itU32).SetDefaultEditValue('2'),
      wbInteger('Fade Color', itU32).SetDefaultEditValue('2'),
      wbInteger('Motion Blur Strength', itU32).SetDefaultEditValue('2'),
      wbFromVersion(116, wbInteger('Vignette Radius', itU32).SetDefaultNativeValue(2)),
      wbFromVersion(116, wbInteger('Vignette Strength', itU32).SetDefaultNativeValue(2))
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
      wbTimeInterpolators(YNAM, 'Range'),
      wbFromVersion(118, NAM5, wbTimeInterpolators('Vignette Radius')).IncludeFlag(dfCollapsed, clpTimeInterpolators in DefineOptions.Collapse),
      wbFromVersion(118, NAM6, wbTimeInterpolators('Vignette Strength')) .IncludeFlag(dfCollapsed, clpTimeInterpolators in DefineOptions.Collapse)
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
    wbString(EDID, 'Editor ID', 0, cpBenign, True).SetAfterSet(wbFLSTEDIDAfterSet).IncludeFlag(dfKeepInPartialForm),
    wbFULL,
    wbRArrayS('FormIDs',
      wbFormID(LNAM, 'FormID')
    ).SetIsSorted(wbFLSTLNAMIsSorted).SetSummaryName('Forms')
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(PERK, 'Perk',
    wbFlags(wbFlagsList([
      {0x00000004}  2, 'Non-Playable'
    ])), [
    wbEDID,
    wbVMADFragmentedPERK,
    wbFULL,
    wbDESCReq,
    wbString(ICON, 'Image'),
    wbConditions,
    wbStruct(DATA, 'Data', [
      wbInteger('Trait', itU8, wbBoolEnum),
      wbInteger('Level', itU8),
      wbInteger('Num Ranks', itU8)
        .SetAfterLoad(wbPERKNumRanksAfterLoad)
        .SetAfterSet(wbPERKNumRanksAfterSet)
        .SetDefaultNativeValue(1),
      wbFromSize(4, wbInteger('Playable', itU8, wbBoolEnum)
        .SetDefaultEditValue('True')),
      wbFromSize(5, wbInteger('Hidden', itU8, wbBoolEnum))
    ]).SetSummaryKeyOnValue([1, 2, 0, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(SNAM, 'Sound', [SNDR]),
    wbFormIDCK(NNAM, 'Next Perk', [PERK, NULL]),
    wbString(FNAM, 'SWF'),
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
            wbInteger('Quest Stage', itU16, wbPerkDATAQuestStageToStr, wbQuestStageToInt)
          ]).SetSummaryKey([0, 1])
            .IncludeFlag(dfSummaryMembersAsList),
          wbFormIDCk('Ability', [SPEL]),
          wbStructSK([0, 1], 'Entry Point', [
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
          wbRStructSK([0], 'Perk Condition', [
            wbInteger(PRKC, 'Run On (Tab Index)', itS8).SetToStr(wbPerkConditionTabToStr(wbPerkConditionTabs)),
            wbConditions.SetRequired
          ]).SetSummaryKey([0, 1])
            .SetSummaryMemberPrefixSuffix(0, '[', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)),
        wbRStruct('Function Parameters', [
          wbInteger(EPFT, 'Type', itU8,
            wbEnum([
            {0} 'None',
            {1} 'Float',              // 1: EPFD=float
            {2} 'Float/AV,Float',     // 2: EPFD=float,float
            {3} 'LVLI',               // 3: EPFD=LVLI
            {4} 'SPEL,lstring,flags', // 4: EPFD=SPEL, EPF2=lstring, EPF3=int32 flags
            {5} 'SPEL',               // 5: EPFD=SPEL
            {6} 'string',             // 6: EPFD=string
            {7} 'lstring',            // 7: EPFD=lstring
            {8} 'AVIF'
            ])),
          wbInteger(EPFB, 'Perk Entry ID (unique)', itU16),
          wbLString(EPF2, 'Button Label', 0, cpTranslate),
          // keeping as struct to be similar to tes5 format
          wbStruct(EPF3, 'Script Flags', [
            wbInteger('Script Flags', itU16,
              wbFlags([
              {0} 'Run Immediately',
              {1} 'Replace Default'
              ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
          ]).SetSummaryKeyOnValue([0])
            .SetSummaryDelimiterOnValue(' ')
            .IncludeFlagOnValue(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse),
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
                wbActorValue,
                wbFloat('Float')
              ]).SetSummaryKey([0, 1])
                .SetSummaryDelimiter(' ')
                .IncludeFlag(dfSummaryMembersNoName)
          ]).IncludeFlag(dfSummaryNoName)
        ]).SetSummaryKey([0, 1, 2, 4, 3])
          .SetSummaryMemberPrefixSuffix(2, '"', '"')
          .SetSummaryMemberPrefixSuffix(3, '{', '}')
          .SetSummaryMemberMaxDepth(0, 1)
          .SetSummaryMemberMaxDepth(1, 1)
          .IncludeFlag(dfSummaryMembersAsList)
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
      wbRStructSK([1], 'Body Part', [
        wbLString(BPTN, 'Part Name', 0, cpTranslate),
        wbString(BPNN, 'Part Node').SetRequired,
        wbString(BPNT, 'VATS Target').SetRequired,
        wbStruct(BPND, 'Node Data', [
          wbFloat('Damage Mult'),
          wbFormIDCk('Explodable - Debris', [DEBR, NULL]),
          wbFormIDCk('Explodable - Explosion', [EXPL, NULL]),
          wbFloat('Explodable - Debris Scale'),
          wbFormIDCk('Severable - Debris', [DEBR, NULL]),
          wbFormIDCk('Severable - Explosion', [EXPL, NULL]),
          wbFloat('Severable - Debris Scale'),
          wbFloat('Cut - Min'),
          wbFloat('Cut - Max'),
          wbFloat('Cut - Radius'),
          wbFloatAngle('Gore Effects - Local Rotate X'),
          wbFloatAngle('Gore Effects - Local Rotate Y'),
          wbFloat('Cut - Tesselation'),
          wbFormIDCk('Severable - Impact DataSet', [IPDS, NULL]),
          wbFormIDCk('Explodable - Impact DataSet', [IPDS, NULL]),
          wbFloat('Explodable - Limb Replacement Scale'),
          wbInteger('Flags', itU8,
            wbFlags([
              {0} 'Severable',
              {1} 'Hit Reaction',
              {2} 'Hit Reaction - Default',
              {3} 'Explodable',
              {4} 'Cut - Meat Cap Sever',
              {5} 'On Cripple',
              {6} 'Explodable - Absolute Chance',
              {7} 'Show Cripple Geometry'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbInteger('Part Type', itU8,
            wbBodyPartTypeEnum).IncludeFlag(dfSummaryNoName),
          wbInteger('Health Percent', itU8),
          wbFormIDCk('Actor Value', [AVIF, NULL]).IncludeFlag(dfSummaryExcludeNULL),
          wbInteger('To Hit Chance', itU8),
          wbInteger('Explodable - Explosion Chance %', itU8),
          wbInteger('Non-Lethal Dismemberment Chance', itU8),
          wbInteger('Severable - Debris Count', itU8),
          wbInteger('Explodable - Debris Count', itU8),
          wbInteger('Severable - Decal Count', itU8),
          wbInteger('Explodable - Decal Count', itU8),
          wbInteger('Geometry Segment Index', itU8),
          wbFormIDCk('On Cripple - Art Object', [ARTO, NULL]),
          wbFormIDCk('On Cripple - Debris', [DEBR, NULL]),
          wbFormIDCk('On Cripple - Explosion', [EXPL, NULL]),
          wbFormIDCk('On Cripple - Impact DataSet', [IPDS, NULL]),
          wbFloat('On Cripple - Debris Scale'),
          wbInteger('On Cripple - Debris Count', itU8),
          wbInteger('On Cripple - Decal Count', itU8)
        ]).SetSummaryKeyOnValue([17, 0, 18, 19, 20, 16])
          .SetSummaryPrefixSuffixOnValue(16, '{', '}')
          .IncludeFlagOnValue(dfSummaryMembersAsList)
          .SetRequired,
        wbString(NAM1, 'Limb Replacement Model').SetRequired,
        wbString(NAM4, 'Gore Effects - Target Bone').SetRequired,
        wbModelInfo(NAM5),
        wbString(ENAM, 'Hit Reaction - Start'),
        wbString(FNAM, 'Hit Reaction - End'),
        wbFormIDCk(BNAM, 'Gore Effects - Dismember Blood Art', [ARTO]),
        wbFormIDCk(INAM, 'Gore Effects - Blood Impact Material Type', [MATT]),
        wbFormIDCk(JNAM, 'On Cripple - Blood Impact Material Type', [MATT]),
        wbFormIDCk(CNAM, 'Meat Cap TextureSet', [TXST]),
        wbFormIDCk(NAM2, 'Collar TextureSet', [TXST]),
        wbString(DNAM, 'Twist Variable Prefix')
      ]).SetSummaryKey([1])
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
    wbInteger(DATA, 'Index', itU32)
      .SetDefaultEditValue('284')
      .SetRequired,
    wbFormIDCk(SNAM, 'Sound', [SNDR]),
    wbFormIDCk(LNAM, 'Light', [LIGH]),
    wbStruct(DNAM, 'Data', [
      wbInteger('Master Particle System Cap', itU16),
      wbInteger('Flags', itU16, wbEnum([
        'No Master Particle System',
        'Master Particle System',
        'Always Loaded',
        'Master Particle System and Always Loaded'
      ]))
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([2])
    .SetBuildIndexKeys(procedure(const aMainRecord: IwbMainRecord; var aIndexKeys: TwbIndexKeys)
    begin
      if not Assigned(aMainRecord) then
        Exit;

      var lDATA := aMainRecord.ElementNativeValues[DATA];
      if not VarIsOrdinal(lDATA) then
        Exit;

      aIndexKeys.Keys[wbIdxAddonNode] := lDATA;
    end)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(AVIF, 'Actor Value Information', [
    wbEDID,
    wbFULL,
    wbDESCReq,
    wbLString(ANAM, 'Abbreviation', 0, cpTranslate),
    wbFloat(NAM0, 'Default Value').SetRequired, // Prior to form version 81, it was either 0.0, 1.0 or 100.0, so scale or multiplier ?
    wbInteger(AVFL, 'Flags', itU32, wbFlags([ // 32 bits Flags, it used to impact NAM0 loading (bits 10, 11, 12) (even though it loads later :) )
      {0x00000001} 'Unknown 0',
      {0x00000002} 'Skill',
      {0x00000004} 'Uses Enum',
      {0x00000008} 'Don''t allow Script edits',
      {0x00000010} 'Is Full AV Cached',
      {0x00000020} 'Is Permanant AV Cached',
      {0x00000040} 'Unknown 6',
      {0x00000080} 'Unknown 7',
      {0x00000100} 'Unknown 8',
      {0x00000200} 'Unknown 9',
      {0x00000400} 'Default to 0',
      {0x00000800} 'Default to 1.0',
      {0x00001000} 'Default to 100.0',
      {0x00002000} 'Unknown 13',
      {0x00004000} 'Unknown 14',
      {0x00008000} 'Contains List',
      {0x00010000} 'Unknown 16',
      {0x00020000} 'Unknown 17',
      {0x00040000} 'Unknown 18',
      {0x00080000} 'Value less than 1',
      {0x00100000} 'Minimum 1',
      {0x00200000} 'Maximum 10',
      {0x00400000} 'Maximum 100',
      {0x00800000} 'Multiply By 100',
      {0x01000000} 'Percentage',
      {0x02000000} 'Unknown 25',
      {0x04000000} 'Damage Is Positive',
      {0x08000000} 'God Mode Immune',
      {0x10000000} 'Unknown 28',
      {0x20000000} 'Unknown 39',
      {0x40000000} 'Unknown 30',
      {0x80000000} 'Hardcoded'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(NAM1, 'Type', itU32, wbEnum([
      'Derived Attribute',
      'Special (Attribute)',
      'Skill',
      'AI Attribute',
      'Resistance',
      'Condition',
      'Charge',
      'Int Value',
      'Variable',
      'Resource'
    ])).SetDefaultEditValue('Variable')
  ]); // S.P.E.C.I.A.L start at index 5, so FormID 0x2bc+5 to 0x2bc+11, RadResistIngestion at index 0x29

  RegisterRecordDef(CAMS, 'Camera Shot', [
    wbEDID,
    wbGenericModel,
    wbConditions,
    wbStruct(DATA, 'Data', [
      wbInteger('Action', itU32, wbEnum([
        {0} 'Shoot',
        {1} 'Fly',
        {2} 'Hit',
        {3} 'Zoom'
      ])).SetDefaultEditValue('Hit'),
      wbInteger('Location', itU32, wbEnum([
        {0} 'Attacker',
        {1} 'Projectile',
        {2} 'Target',
        {3} 'Lead Actor'
      ])).SetDefaultEditValue('Target'),
      wbInteger('Target', itU32, wbEnum([
        {0} 'Attacker',
        {1} 'Projectile',
        {2} 'Target',
        {3} 'Lead Actor'
      ])),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Position Follows Location',
        {0x00000002} 'Rotation Follows Target',
        {0x00000004} 'Don''t Follow Bone',
        {0x00000008} 'First Person Camera',
        {0x00000010} 'No Tracer',
        {0x00000020} 'Start At Time Zero',
        {0x00000040} 'Don''t Reset Location Spring',
        {0x00000080} 'Don''t Reset Target Spring'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbStruct('Time Multipliers', [
        wbFloat('Player'),
        wbFloat('Target'),
        wbFloat('Global').SetDefaultEditValue('1.0')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat('Max Time'),
      wbFloat('Min Time'),
      wbFloat('Target % Between Actors'),
      wbFloat('Near Target Distance'),
      wbFloat('Location Spring'),
      wbFloat('Target Spring'),
      wbVec3('Rotation Offset')
    ]).SetOptionalFrom(9)
      .SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(0, '', ',')
      .SetSummaryPrefixSuffixOnValue(1, '', ' ->')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbFormIDCk(MNAM, 'Image Space Modifier', [IMAD])
  ]).SetSummaryKey([1, 3])
    .SetSummaryMemberPrefixSuffix(3, '[', ']')
    .SetSummaryDelimiter(' ')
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
    wbInteger(DATA, 'Camera Zoom / Flags', itU8, wbFlags([
      {0x01} 'Disable',
      {0x02} 'Shot List',
      {0x04} 'Dynamic Camera Times',
      {0x08} 'Unknown 3',
      {0x10} 'Unknown 4',
      {0x20} 'Unknown 5',
      {0x40} 'Randomize Paths',
      {0x80} 'Not Must Have Camera Shots'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArray('Camera Shots', wbFormIDCk(SNAM, 'Camera Shot', [CAMS]))
  ]).SetSummaryKey([1, 4])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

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
    wbFloatColors(CNAM, 'Havok Display Color')
      .SetRequired,
    wbFloat(BNAM, 'Buoyancy')
      .SetDefaultEditValue('1.0')
      .SetRequired,
    wbInteger(FNAM, 'Flags', itU32, wbFlags([
      'Stair Material',
      'Arrows Stick',
      'Can Tunnel'
    ], False)).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(HNAM, 'Havok Impact Data Set', [IPDS]),
    wbString(ANAM, 'Breakable FX'),
    wbModelInfo(MODT)
  ]).SetSummaryKey([2, 1])
    .SetSummaryMemberPrefixSuffix(1, '(parent ', ')')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(IPCT, 'Impact', [
    wbEDID,
    wbGenericModel,
    wbStruct(DATA, '', [
      wbFloat('Effect - Duration').SetDefaultEditValue('0.25'),
      wbInteger('Effect - Orientation', itU32, wbEnum([
        'Surface Normal',
        'Projectile Vector',
        'Projectile Reflection'
      ])).IncludeFlag(dfSummaryNoName).SetDefaultEditValue('Projectile Reflection'),
      wbFloat('Angle Threshold').SetDefaultEditValue('15.0'),
      wbFloat('Placement Radius').SetDefaultEditValue('16.0'),
      wbInteger('Sound Level', itU32, wbSoundLevelEnum)
        .SetDefaultEditValue('Normal'),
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
      wbUnknown(2)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 6, 5])
      .SetSummaryPrefixSuffixOnValue(5, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbDODT,
    wbFormIDCk(DNAM, 'Texture Set', [TXST]).IncludeFlag(dfSummaryExcludeNULL),
    wbFormIDCk(ENAM, 'Secondary Texture Set', [TXST]),
    wbFormIDCk(SNAM, 'Sound 1', [SNDR]),
    wbFormIDCk(NAM1, 'Sound 2', [SNDR]),
    wbFormIDCk(NAM3, 'Footstep Explosion', [EXPL]),
    wbFormIDCk(NAM2, 'Hazard', [HAZD]).IncludeFlag(dfSummaryExcludeNULL),
    wbFloat(FNAM, 'Footstep Particle Max Dist').SetDefaultEditValue('800.0')
  ]).SetSummaryKey([1, 4, 9])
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
    wbStruct(DATA, '', [
      wbFormIDCkNoReach('Owner', [NPC_, FACT, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Location', [LCTN, NULL]),
      wbInteger('Rank', itS8).SetToStr(wbNothingWithout(['Owner'])).IncludeFlag(dfSummaryExcludeEmpty),
      wbInteger('Min Level', itS8),
      wbInteger('Flags', itU8, wbFlags([
        'Never Resets',
        'Match PC Below Minimum Level',
        'Disable Combat Boundary',
        'Workshop'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Max Level', itS8)
    ], cpNormal, True).SetSummaryKeyOnValue([3, 5, 1, 0, 2, 4])
      .SetSummaryPrefixSuffixOnValue(4, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LCTN, 'Location',
    wbFlags(wbFlagsList([
    11, 'Interior Cells Use Ref Location for world map player marker',
    14, 'Partial Form'
    ]), [14]), [
    wbEDID,
    wbArrayS(ACPR, 'Added Persist Location References',
      wbStructSK([0], 'Reference', [
        wbFormIDCk('Ref', sigReferences, False, cpBenign),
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
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(LCPR, 'Master Persist Location References',
      wbStructSK([0], 'Reference', [
        wbFormIDCk('Ref', sigReferences, False, cpBenign),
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
      wbFormIDCk('Reference', sigReferences, False, cpBenign),
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(ACUN, 'Added Unique NPCs',
      wbStructSK([1], 'Actor', [
        wbFormIDCk('NPC', [NPC_], False, cpBenign),
        wbFormIDCk('Actor Ref', [ACHR], False, cpBenign),
        wbFormIDCk('Location', [LCTN, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
      ], cpBenign).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(2, 'in ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(LCUN, 'Master Unique NPCs',
      wbStructSK([1], 'Actor', [
        wbFormIDCk('NPC', [NPC_], False, cpBenign),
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
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(ACSR, 'Added Special References',
      wbStructSK([1], 'Reference', [
        wbFormIDCk('Loc Ref Type', [LCRT], False, cpBenign),
        wbFormIDCk('Ref', sigReferences, False, cpBenign),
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
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(LCSR, 'Master Special References',
      wbStructSK([1], 'Reference', [
        wbFormIDCk('Loc Ref Type', [LCRT], False, cpBenign),
        wbFormIDCk('Ref', sigReferences, False, cpBenign),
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
      wbFormIDCk('Reference', sigReferences, False, cpBenign),
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbRArrayS('Added Worldspace Cells',
      wbStructSK(ACEC, [0], 'Worldspace', [
        wbFormIDCk('World', [WRLD], False, cpBenign),
        wbArrayS('Cells',
          wbStructSK([0,1], 'Coords', [
            wbInteger('Grid Y', itS16, nil, cpBenign),
            wbInteger('Grid X', itS16, nil, cpBenign)
          ], cpBenign),
        0, cpBenign)
      ], cpBenign),
    cpBenign).IncludeFlag(dfKeepInPartialForm),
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
      wbStructSK(RCEC, [0], 'Worldspace', [
        wbFormIDCk('World', [WRLD], False, cpBenign),
        wbArrayS('Cells',
          wbStructSK([0,1], 'Coords', [
            wbInteger('Grid Y', itS16, nil, cpBenign),
            wbInteger('Grid X', itS16, nil, cpBenign)
          ], cpBenign),
        0, cpBenign)
      ], cpBenign),
    cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(ACID, 'Added Initially Disabled References',
      wbFormIDCk('Ref', sigReferences, False, cpBenign),
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(LCID, 'Master Initially Disabled References',
      wbFormIDCk('Ref', sigReferences, False, cpBenign),
    0, cpBenign),
    wbArrayS(ACEP, 'Added Enable Parent References',
      wbStruct('Reference', [
        wbFormIDCk('Ref', sigReferences, False, cpBenign),
        wbFormIDCk('Enable Parent', sigReferences, False, cpBenign),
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
        .IncludeFlag(dfCollapsed, clpLocations in DefineOptions.Collapse),
    0, cpBenign).IncludeFlag(dfKeepInPartialForm),
    wbArrayS(LCEP, 'Master Enable Parent References',
      wbStruct('Reference', [
        wbFormIDCk('Ref', sigReferences, False, cpBenign),
        wbFormIDCk('Enable Parent', sigReferences, False, cpBenign),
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
        .IncludeFlag(dfCollapsed, clpLocations in DefineOptions.Collapse),
    0, cpBenign),
    wbFULL,
    wbKeywords,
    wbFormIDCk(PNAM, 'Parent Location', [LCTN, NULL]),
    wbFormIDCk(NAM1, 'Music', [MUSC, NULL]),
    wbFormIDCk(FNAM, 'Unreported Crime Faction', [FACT]),
    wbFormIDCk(MNAM, 'World Location Marker Ref', [REFR, ACHR]),
    wbFloat(RNAM, 'World Location Radius'),
    //wbFormIDCk(NAM0, 'Horse Marker Ref', [REFR]),
    wbFloat(ANAM, 'Actor Fade Mult').SetDefaultEditValue('1.0'),
    wbByteRGBA(CNAM)
  ]);

  RegisterRecordDef(MESG, 'Message', [
    wbEDID,
    wbDESCReq,
    wbFULL,
    wbFormIDCk(INAM, 'Icon (unused)', [NULL], False, cpIgnore).SetRequired, // leftover
    wbFormIDCk(QNAM, 'Owner Quest', [QUST]),
    wbInteger(DNAM, 'Flags', itU32,
      wbFlags([
      {0} 'Message Box',
      {1} 'Delay Initial Display'
      ])
    ).SetAfterSet(wbMESGDNAMAfterSet)
     .SetRequired
     .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(TNAM, 'Display Time', itU32)
      .SetDefaultNativeValue(2)
      .SetDontShow(wbMESGTNAMDontShow)
      .SetIsRemovable(wbMessageTNAMIsRemovable),
    wbString(SNAM, 'SWF'),
    wbLStringKC(NNAM, 'Short Title', 0, cpTranslate),
    wbRArray('Menu Buttons',
      wbRStruct('Menu Button', [
        wbLStringKC(ITXT, 'Button Text', 0, cpTranslate),
        wbConditions
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
  ]).SetSummaryKey([1])
    .SetAfterLoad(wbMESGAfterLoad)
    .IncludeFlag(dfSummaryMembersNoName);

  a := MakeVarRecs([
                  0, 'None',
    Sig2Int('AAAC'), 'Action Activate',
    Sig2Int('AAB1'), 'Action Bleedout Start',
    Sig2Int('AAB2'), 'Action Bleedout Stop',
    Sig2Int('AABA'), 'Action Block Anticipate',
    Sig2Int('AABH'), 'Action Block Hit',
    Sig2Int('AABI'), 'Action Bumped Into',
    Sig2Int('AADA'), 'Action Dual Attack',
    Sig2Int('AADE'), 'Action Death',
    Sig2Int('AADL'), 'Action Dual Release',
    Sig2Int('AADR'), 'Action Draw',
    Sig2Int('AADW'), 'Action Death Wait',
    Sig2Int('AAF1'), 'Action Fly Start',
    Sig2Int('AAF2'), 'Action Fly Stop',
    Sig2Int('AAFA'), 'Action Fall',
    Sig2Int('AAFQ'), 'Action Force Equip',
    Sig2Int('AAGU'), 'Action Get Up',
    Sig2Int('AAH1'), 'Action Hover Start',
    Sig2Int('AAH2'), 'Action Hover Stop',
    Sig2Int('AAID'), 'Action Idle',
    Sig2Int('AAIS'), 'Action Idle Stop',
    Sig2Int('AAJP'), 'Action Jump',
    Sig2Int('AALA'), 'Action Left Attack',
    Sig2Int('AALD'), 'Action Left Ready',
    Sig2Int('AALI'), 'Action Left Interrupt',
    Sig2Int('AALK'), 'Action Look',
    Sig2Int('AALM'), 'Action Large Movement Delta',
    Sig2Int('AALN'), 'Action Land',
    Sig2Int('AALR'), 'Action Left Release',
    Sig2Int('AALS'), 'Action Left Sync Attack',
    Sig2Int('AAMT'), 'Action Mantle',
    Sig2Int('AAOE'), 'Action AoE Attack',
    Sig2Int('AAPA'), 'Action Right Power Attack',
    Sig2Int('AAPE'), 'Action Path End',
    Sig2Int('AAPS'), 'Action Path Start',
    Sig2Int('AAR2'), 'Action Large Recoil',
    Sig2Int('AARA'), 'Action Right Attack',
    Sig2Int('AARC'), 'Action Recoil',
    Sig2Int('AARD'), 'Action Right Ready',
    Sig2Int('AARI'), 'Action Right Interrupt',
    Sig2Int('AARR'), 'Action Right Release',
    Sig2Int('AARS'), 'Action Right Sync Attack',
    Sig2Int('AAS1'), 'Action Stagger Start',
    Sig2Int('AASC'), 'Action Shield Change',
    Sig2Int('AASH'), 'Action Sheath',
    Sig2Int('AASN'), 'Action Sneak',
    Sig2Int('AASP'), 'Action Sprint Stop',
    Sig2Int('AASS'), 'Action Summoned Start',
    Sig2Int('AAST'), 'Action Sprint Start',
    Sig2Int('AASW'), 'Action Swim State Change',
    Sig2Int('AAVC'), 'Action Voice',
    Sig2Int('AAVD'), 'Action Voice Ready',
    Sig2Int('AAVI'), 'Action Voice Interrupt',
    Sig2Int('AAVR'), 'Action Voice Release',
    Sig2Int('AAWH'), 'Action Ward Hit',
    Sig2Int('ABLA'), 'Action Begin Looping Activate',
    Sig2Int('ABOL'), 'Action Bolt Charge',
    Sig2Int('ABSE'), 'Art Object Absorb Effect',
    Sig2Int('ACHI'), 'Action Hide',
    Sig2Int('ACSS'), 'Action Cover Sprint Start',
    Sig2Int('ACTN'), 'Action Tunnel',
    Sig2Int('ACWR'), 'Action Cower',
    Sig2Int('ADGE'), 'Action Dodge',
    Sig2Int('ADPA'), 'Action Dual Power Attack',
    Sig2Int('AECL'), 'Action Enter Cover',
    Sig2Int('AELA'), 'Action End Looping Activate',
    Sig2Int('AENC'), 'Action Enter Combat',
    Sig2Int('AENI'), 'Action Dialogue Enter',
    Sig2Int('AEVD'), 'Action Evade',
    Sig2Int('AEXC'), 'Action Exit Cover',
    Sig2Int('AEXI'), 'Action Dialogue Exit',
    Sig2Int('AEXT'), 'Action Exit Combat',
    Sig2Int('AFCH'), 'Action Fire Charge',
    Sig2Int('AFCO'), 'Action Fire Charge Hold',
    Sig2Int('AFEM'), 'Action Fire Empty',
    Sig2Int('AFIA'), 'Action Fire Auto',
    Sig2Int('AFIS'), 'Action Fire Single',
    Sig2Int('AFLT'), 'Action Flip-Throw',
    Sig2Int('AFNP'), 'Keyword Activator Furniture No Player',
    Sig2Int('AGAL'), 'Action Gun Alert',
    Sig2Int('AGCS'), 'Action Gun Charge Start',
    Sig2Int('AGDN'), 'Action Gun Down',
    Sig2Int('AGRX'), 'Action Gun Relaxed',
    Sig2Int('AGRY'), 'Action Gun Ready',
    Sig2Int('AIDW'), 'Action Idle Warn',
    Sig2Int('AIEN'), 'Action Interaction Enter',
    Sig2Int('AIEQ'), 'Action Interaction Exit Quick',
    Sig2Int('AIEX'), 'Action Interaction Exit',
    Sig2Int('AILN'), 'Action Dialogue Listen Negative',
    Sig2Int('AILp'), 'Action Dialogue Listen Positive',
    Sig2Int('AILQ'), 'Action Dialogue Listen Question',
    Sig2Int('AINT'), 'Action Intimidate',
    Sig2Int('AIVC'), 'Verlet Cape',
    Sig2Int('AIXA'), 'Action Interaction Exit Alternate',
    Sig2Int('AKDN'), 'Action Knockdown',
    Sig2Int('ALIC'), 'Action Limb Critical',
    Sig2Int('ALIK'), 'Alcohol Item keyword',
    Sig2Int('ALPA'), 'Action Left Power Attack',
    Sig2Int('ALTI'), 'Action Dialogue Listen',
    Sig2Int('AMBK'), 'Action Move Backward',
    Sig2Int('AMEL'), 'Action Melee',
    Sig2Int('AMFD'), 'Action Move Forward',
    Sig2Int('AMLT'), 'Action Move Left',
    Sig2Int('AMRT'), 'Action Move Right',
    Sig2Int('AMSP'), 'Action Move Stop',
    Sig2Int('AMST'), 'Action Move Start',
    Sig2Int('ANML'), 'Keyword Animal',
    Sig2Int('ANSC'), 'Action NonSupport Contact',
    Sig2Int('AODA'), 'Keyword Armor Material Daedric',
    Sig2Int('AODB'), 'Keyword Armor Material Dragonbone',
    Sig2Int('AODP'), 'Keyword Armor Material Dragonplate',
    Sig2Int('AODS'), 'Keyword Armor Material Dragonscale',
    Sig2Int('AODW'), 'Keyword Armor Material Dwarven',
    Sig2Int('AOEB'), 'Keyword Armor Material Ebony',
    Sig2Int('AOEL'), 'Keyword Armor Material Elven',
    Sig2Int('AOES'), 'Keyword Armor Material ElvenSplinted',
    Sig2Int('AOFE'), 'Keyword Armor Material Iron',
    Sig2Int('AOFL'), 'Keyword Armor Material FullLeather',
    Sig2Int('AOGL'), 'Keyword Armor Material Glass',
    Sig2Int('AOHI'), 'Keyword Armor Material Hide',
    Sig2Int('AOIB'), 'Keyword Armor Material IronBanded',
    Sig2Int('AOIH'), 'Keyword Armor Material ImperialHeavy',
    Sig2Int('AOIM'), 'Keyword Armor Material Imperial',
    Sig2Int('AOIR'), 'Keyword Armor Material ImperialReinforced',
    Sig2Int('AOOR'), 'Keyword Armor Material Orcish',
    Sig2Int('AOSC'), 'Keyword Armor Material Scaled',
    Sig2Int('AOSD'), 'Keyword Armor Material Studded',
    Sig2Int('AOSK'), 'Keyword Armor Material Stormcloak',
    Sig2Int('AOSP'), 'Keyword Armor Material SteelPlate',
    Sig2Int('AOST'), 'Keyword Armor Material Steel',
    Sig2Int('APIC'), 'Action Pipboy Close',
    Sig2Int('APID'), 'Action Pipboy Data',
    Sig2Int('APII'), 'Action Pipboy Inventory',
    Sig2Int('APIM'), 'Action Pipboy Map',
    Sig2Int('APIN'), 'Action Pipboy Inspect',
    Sig2Int('APIP'), 'Action Pipboy',
    Sig2Int('APIS'), 'Action Pipboy Stats',
    Sig2Int('APIT'), 'Action Pipboy Tab',
    Sig2Int('APIZ'), 'Action Pipboy Zoom',
    Sig2Int('APLH'), 'Action Pipboy Load Holotape',
    Sig2Int('APLN'), 'Action Dialogue Listen Neutral',
    Sig2Int('APNC'), 'Action Panic',
    Sig2Int('APPS'), 'Action Pipboy Select',
    Sig2Int('APR0'), 'Action Pipboy Radio Off',
    Sig2Int('APR1'), 'Action Pipboy Radio On',
    Sig2Int('APSH'), 'Allow Player Shout',
    Sig2Int('APTP'), 'Action Pipboy Tab Previous',
    Sig2Int('AREL'), 'Action Reload',
    Sig2Int('ARGI'), 'Action Ragdoll Instant',
    Sig2Int('ARTL'), 'Armor Material List',
    Sig2Int('ASFL'), 'Action Shuffle',
    Sig2Int('ASID'), 'Action Idle Stop Instant',
    Sig2Int('ASIR'), 'Action Sighted Release',
    Sig2Int('ASIT'), 'Action Sighted',
    Sig2Int('ATHR'), 'Action Throw',
    Sig2Int('ATKI'), 'Action Dialogue Talking',
    Sig2Int('ATLE'), 'Action Turn Left',
    Sig2Int('ATRI'), 'Action Turn Right',
    Sig2Int('ATSP'), 'Action Turn Stop',
    Sig2Int('AVVP'), 'Vampire Available Perks',
    Sig2Int('AVWP'), 'Unused',
    Sig2Int('AWWS'), 'Action Waterwalk Start',
    Sig2Int('AWWW'), 'Bunny Faction',
    Sig2Int('BAPO'), 'Base Potion',
    Sig2Int('BAPS'), 'Base Poison',
    Sig2Int('BEEP'), 'Keyword Robot',
    Sig2Int('BENA'), 'Base Armor Enchantment',
    Sig2Int('BENW'), 'Base Weapon Enchantment',
    Sig2Int('BTMS'), 'Battle Music',
    Sig2Int('CACA'), 'Commanded Actor Ability',
    Sig2Int('CHIK'), 'Chem Item keyword',
    Sig2Int('CLIK'), 'Clothes Item keyword',
    Sig2Int('CMPX'), 'Complex Scene Object',
    Sig2Int('CNMK'), 'Keyword nullptr Mod',
    Sig2Int('COEX'), 'Keyword Conditional Explosion',
    Sig2Int('COOK'), 'Keyword Cooking Pot',
    Sig2Int('CSTY'), 'Combat Style',
    Sig2Int('CWNE'), 'Keyword Civil War Neutral',
    Sig2Int('CWOK'), 'Keyword Civil War Owner',
    Sig2Int('DAED'), 'Keyword Daedra',
    Sig2Int('DBHF'), 'Dark Brotherhood Faction',
    Sig2Int('DCMS'), 'Dungeon Cleared Music',
    Sig2Int('DCZM'), 'Dragon Crash Zone Marker',
    Sig2Int('DDSC'), 'Dialogue Voice Category',
    Sig2Int('DEIS'), 'Drug Wears Off Image Space',
    Sig2Int('DFTS'), 'Footstep Set',
    Sig2Int('DGFL'), 'DialogueFollower Quest',
    Sig2Int('DIEN'), 'Keyword Disallow Enchanting',
    Sig2Int('DLMT'), 'Landscape Material',
    Sig2Int('DLZM'), 'Dragon Land Zone Marker',
    Sig2Int('DMFL'), 'Default Movement Type: Fly',
    Sig2Int('DMSN'), 'Default Movement Type: Sneak',
    Sig2Int('DMSW'), 'Default Movement Type: Swim',
    Sig2Int('DMWL'), 'Default Movement Type: Default',
    Sig2Int('DOP2'), 'Dialogue Output Model 3D',
    Sig2Int('DOP3'), 'Dialogue Output Model 2D',
    Sig2Int('DRAK'), 'Keyword Dragon',
    Sig2Int('DTMS'), 'Death Music',
    Sig2Int('EACA'), 'Every Actor Ability',
    Sig2Int('EPDF'), 'Eat Package Default Food',
    Sig2Int('FFFP'), 'Keyword Furniture Forces 1st Person',
    Sig2Int('FFTP'), 'Keyword Furniture Forces 3rd Person',
    Sig2Int('FOIK'), 'Food Item Keyword',
    Sig2Int('FORG'), 'Keyword Forge',
    Sig2Int('FTEL'), 'Male Face Texture Set: Eyes',
    Sig2Int('FTGF'), 'Fighters'' Guild Faction',
    Sig2Int('FTHD'), 'Male Face Texture Set: Head',
    Sig2Int('FTHF'), 'Female Face Texture Set: Head',
    Sig2Int('FTMF'), 'Female Face Texture Set: Mouth',
    Sig2Int('FTML'), 'Favor travel marker location',
    Sig2Int('FTMO'), 'Male Face Texture Set: Mouth',
    Sig2Int('FTNP'), 'Furniture Test NPC',
    Sig2Int('FTRF'), 'Female Face Texture Set: Eyes'
  ]);

  b := MakeVarRecs([
    Sig2Int('GCK1'), 'Keyword Generic Craftable Keyword 01',
    Sig2Int('GCK2'), 'Keyword Generic Craftable Keyword 02',
    Sig2Int('GCK3'), 'Keyword Generic Craftable Keyword 03',
    Sig2Int('GCK4'), 'Keyword Generic Craftable Keyword 04',
    Sig2Int('GCK5'), 'Keyword Generic Craftable Keyword 05',
    Sig2Int('GCK6'), 'Keyword Generic Craftable Keyword 06',
    Sig2Int('GCK7'), 'Keyword Generic Craftable Keyword 07',
    Sig2Int('GCK8'), 'Keyword Generic Craftable Keyword 08',
    Sig2Int('GCK9'), 'Keyword Generic Craftable Keyword 09',
    Sig2Int('GCKX'), 'Keyword Generic Craftable Keyword 10',
    Sig2Int('GFAC'), 'Guard Faction',
    Sig2Int('GLIK'), 'Gloves Item Keyword',
    Sig2Int('GOLD'), 'Gold',
    Sig2Int('GRIK'), 'Grenade Item Keyword',
    Sig2Int('HBAL'), 'Help Basic Alchemy',
    Sig2Int('HBBR'), 'Help Barter',
    Sig2Int('HBCO'), 'Help Basic Cooking',
    Sig2Int('HBEC'), 'Help Basic Enchanting',
    Sig2Int('HBFG'), 'Help Basic Forging',
    Sig2Int('HBFS'), 'Help Favorites',
    Sig2Int('HBFT'), 'Help Teammate Favor',
    Sig2Int('HBHJ'), 'Help Jail',
    Sig2Int('HBJL'), 'Help Journal',
    Sig2Int('HBLH'), 'Help Low Health',
    Sig2Int('HBLK'), 'Help Basic Lockpicking PC',
    Sig2Int('HBLM'), 'Help Low Magicka',
    Sig2Int('HBLS'), 'Help Low Stamina',
    Sig2Int('HBLU'), 'Help Leveling up',
    Sig2Int('HBLX'), 'Help Basic Lockpicking Console',
    Sig2Int('HBML'), 'Help Basic Smelting',
    Sig2Int('HBMM'), 'Help Map Menu',
    Sig2Int('HBOC'), 'Help Basic Object Creation',
    Sig2Int('HBSA'), 'Help Basic Smithing Armor',
    Sig2Int('HBSK'), 'Help Skills Menu',
    Sig2Int('HBSM'), 'Help Basic Smithing Weapon',
    Sig2Int('HBTA'), 'Help Basic Tanning',
    Sig2Int('HBWC'), 'Help Weapon Charge',
    Sig2Int('HCLL'), 'FormList Hair Color List',
    Sig2Int('HEIK'), 'Helmet Item Keyword',
    Sig2Int('HFSD'), 'Heartbeat Sound Fast',
    Sig2Int('HMPC'), 'Help Manual PC',
    Sig2Int('HMXB'), 'Help Manual XBox',
    Sig2Int('HRSK'), 'Keyword Horse',
    Sig2Int('HSSD'), 'Heartbeat Sound Slow',
    Sig2Int('HVFS'), 'Harvest Failed Sound',
    Sig2Int('HVSS'), 'Harvest Sound',
    Sig2Int('HWIK'), 'Heavy Weapon Item keyword',
    Sig2Int('IMDI'), 'Dialogue Imagespace',
    Sig2Int('IMID'), 'ImageSpaceModifier for inventory menu.',
    Sig2Int('IMLH'), 'Imagespace: Low Health',
    Sig2Int('IMPP'), 'ImageSpaceModifier for Pipboy menu in Power armor.',
    Sig2Int('IOPM'), 'Interface Output Model',
    Sig2Int('JRLF'), 'Jarl Faction',
    Sig2Int('JWLR'), 'Keyword Jewelry',
    Sig2Int('KHFL'), 'Kinect Help FormList',
    Sig2Int('KTRW'), 'Teammate Ready Weapon',
    Sig2Int('KWBR'), 'Color Form',
    Sig2Int('KWCU'), 'Keyword Cuirass',
    Sig2Int('KWDM'), 'Keyword DummyObject',
    Sig2Int('KWDO'), 'Keyword ClearableLocation',
    Sig2Int('KWGE'), 'Keyword UseGeometryEmitter',
    Sig2Int('KWMS'), 'Keyword MustStop',
    Sig2Int('LGH1'), 'Default Light 1',
    Sig2Int('LGH2'), 'Default Light 2',
    Sig2Int('LGH3'), 'Default Light 3',
    Sig2Int('LGH4'), 'Default Light 4',
    Sig2Int('LGHP'), 'Pipboy Light',
    Sig2Int('LKHO'), 'Keyword Hold Location',
    Sig2Int('LKPK'), 'Lockpick',
    Sig2Int('LMHP'), 'Local Map Hide Plane',
    Sig2Int('LRRD'), 'LocRefType Resource Destructible',
    Sig2Int('LRSO'), 'LocRefType Civil War Soldier',
    Sig2Int('LSIS'), 'Imagespace: Load screen',
    Sig2Int('MBIK'), 'Med Bag Item Keyword',
    Sig2Int('MDSC'), 'Music Sound Category',
    Sig2Int('MFSN'), 'Magic Fail Sound',
    Sig2Int('MGGF'), 'Mages'' Guild Faction',
    Sig2Int('MIIK'), 'Mine Item Keyword',
    Sig2Int('MMCL'), 'Main Menu Cell',
    Sig2Int('MMSD'), 'Map Menu Looping Sound',
    Sig2Int('MNTK'), 'Keyword Mount',
    Sig2Int('MTSC'), 'Master Sound Category',
    Sig2Int('MVBL'), 'Keyword Movable',
    Sig2Int('NASD'), 'No-Activation Sound',
    Sig2Int('NDSC'), 'Non-Dialogue Voice Category',
    Sig2Int('NMRD'), 'Road Marker',
    Sig2Int('NPCK'), 'Keyword NPC',
    Sig2Int('NRNT'), 'Keyword Nirnroot',
    Sig2Int('P3OM'), 'Player''s Output Model 3rd Person',
    Sig2Int('PDLC'), 'Pause During Loading Menu Category',
    Sig2Int('PDMC'), 'Pause During Menu Category Fade',
    Sig2Int('PDSA'), 'Putdown Sound Armor',
    Sig2Int('PDSB'), 'Putdown Sound Book',
    Sig2Int('PDSG'), 'Putdown Sound Generic',
    Sig2Int('PDSI'), 'Putdown Sound Ingredient',
    Sig2Int('PDSW'), 'Putdown Sound Weapon',
    Sig2Int('PFAC'), 'Player Faction',
    Sig2Int('PIMC'), 'Pause During Menu Category Immediate',
    Sig2Int('PIVV'), 'Player Is Vampire Variable',
    Sig2Int('PIWV'), 'UNUSED01',
    Sig2Int('PLOC'), 'PersistAll Location',
    Sig2Int('PLST'), 'Default Pack List',
    Sig2Int('POEQ'), 'Potion Equip',
    Sig2Int('POPM'), 'Player''s Output Model 1st Person',
    Sig2Int('PTEM'), 'Package Template',
    Sig2Int('PTFR'), 'PotentialFollower Faction',
    Sig2Int('PTNP'), 'Pathing Test NPC',
    Sig2Int('PUSA'), 'Pickup Sound Armor',
    Sig2Int('PUSB'), 'Pickup Sound Book',
    Sig2Int('PUSG'), 'Pickup Sound Generic',
    Sig2Int('PUSI'), 'Pickup Sound Ingredient',
    Sig2Int('PUSW'), 'Pickup Sound Weapon',
    Sig2Int('PVFA'), 'Player Voice Female',
    Sig2Int('PVFC'), 'Player Voice Female Child',
    Sig2Int('PVMA'), 'Player Voice Male',
    Sig2Int('PVMC'), 'Player Voice Male Child',
    Sig2Int('PWFD'), 'Wait-For-Dialogue Package',
    Sig2Int('QMEA'), 'Quest Marker Enemy Above',
    Sig2Int('QMEB'), 'Quest Marker Enemy Below',
    Sig2Int('QMEN'), 'Quest Marker Enemy',
    Sig2Int('QMFO'), 'Quest Marker Follower',
    Sig2Int('QMLO'), 'Quest Marker Location',
    Sig2Int('RIVR'), 'Vampire Race',
    Sig2Int('RIVS'), 'Vampire Spells',
    Sig2Int('RIWR'), 'UNUSED02',
    Sig2Int('RKIK'), 'Repair Kit Item Keyword',
    Sig2Int('RUSG'), 'Keyword Reusable SoulGem',
    Sig2Int('RVBT'), 'Reverb Type',
    Sig2Int('SALT'), 'Sitting Angle Limit',
    Sig2Int('SAT1'), 'Keyword Scale Actor To 1.0',
    Sig2Int('SCSD'), 'Soul Captured Sound',
    Sig2Int('SFDC'), 'SFX To Fade In Dialogue Category',
    Sig2Int('SFSN'), 'Shout Fail Sound',
    Sig2Int('SKLK'), 'Skeleton Key',
    Sig2Int('SLDM'), 'Snow LOD Material',
    Sig2Int('SLHD'), 'Snow LOD Material HD',
    Sig2Int('SMLT'), 'Keyword Smelter',
    Sig2Int('SMSC'), 'Stats Mute Category',
    Sig2Int('SPFK'), 'Keyword Special Furniture',
    Sig2Int('SSSC'), 'Stats Music',
    Sig2Int('TANN'), 'Keyword Tanning Rack',
    Sig2Int('TKAM'), 'Keyword Type Ammo',
    Sig2Int('TKAR'), 'Keyword Type Armor',
    Sig2Int('TKBK'), 'Keyword Type Book',
    Sig2Int('TKGS'), 'Telekinesis Grab Sound',
    Sig2Int('TKIG'), 'Keyword Type Ingredient',
    Sig2Int('TKKY'), 'Keyword Type Key',
    Sig2Int('TKMS'), 'Keyword Type Misc',
    Sig2Int('TKPT'), 'Keyword Type Potion',
    Sig2Int('TKSG'), 'Keyword Type SoulGem',
    Sig2Int('TKTS'), 'Telekinesis Throw Sound',
    Sig2Int('TKWP'), 'Keyword Type Weapon',
    Sig2Int('TVGF'), 'Thieves'' Guild Faction',
    Sig2Int('UNDK'), 'Keyword Undead',
    Sig2Int('URVT'), 'Underwater Reverb Type',
    Sig2Int('UWLS'), 'Underwater Loop Sound',
    Sig2Int('VAMP'), 'Keyword Vampire',
    Sig2Int('VLOC'), 'Virtual Location',
    Sig2Int('VOEQ'), 'Voice Equip',
    Sig2Int('WASN'), 'Ward Absorb Sound',
    Sig2Int('WBSN'), 'Ward Break Sound',
    Sig2Int('WDSN'), 'Ward Deflect Sound',
    Sig2Int('WEML'), 'Weapon Material List',
    Sig2Int('WMDA'), 'Keyword Weapon Material Daedric',
    Sig2Int('WMDH'), 'Keyword Weapon Material DraugrHoned',
    Sig2Int('WMDR'), 'Keyword Weapon Material Draugr',
    Sig2Int('WMDW'), 'Keyword Weapon Material Dwarven',
    Sig2Int('WMEB'), 'Keyword Weapon Material Ebony',
    Sig2Int('WMEL'), 'Keyword Weapon Material Elven',
    Sig2Int('WMFA'), 'Keyword Weapon Material Falmer',
    Sig2Int('WMFH'), 'Keyword Weapon Material FalmerHoned',
    Sig2Int('WMGL'), 'Keyword Weapon Material Glass',
    Sig2Int('WMIK'), 'Workshop Misc Item Keyword',
    Sig2Int('WMIM'), 'Keyword Weapon Material Imperial',
    Sig2Int('WMIR'), 'Keyword Weapon Material Iron',
    Sig2Int('WMOR'), 'Keyword Weapon Material Orcish',
    Sig2Int('WMST'), 'Keyword Weapon Material Steel',
    Sig2Int('WMWE'), 'World Map Weather',
    Sig2Int('WMWO'), 'Keyword Weapon Material Wood',
    Sig2Int('WPOK'), 'Workshop Player Ownership',
    Sig2Int('WTBA'), 'Keyword WeaponTypeBoundArrow',
    Sig2Int('WWSP'), 'UNUSED03'
  ]);

  c := CombineVarRecs(a, b);

  if GameMode = gmFO4VR then begin
    b := MakeVarRecs([
      Sig2Int('TUSW'), 'TUSW',
      Sig2Int('HMVW'), 'HMVW'
    ]);

    c := CombineVarRecs(c, b);
  end;

  RegisterRecordDef(DOBJ, 'Default Object Manager', [
    wbEDID,
    wbArrayS(DNAM, 'Objects',
      wbStructSK([0], 'Object', [
        wbInteger('Use', itU32, wbEnum([], c), cpNormalIgnoreEmpty),
        wbFormID('Object ID', cpNormalIgnoreEmpty)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse), 0, cpNormalIgnoreEmpty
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
      wbFloat('Directional Fade').SetDefaultEditValue('1.0'),
      wbFloat('Fog Clip Distance'),
      wbFloat('Fog Power').SetDefaultEditValue('1.0'),
      wbAmbientColors('Unused'),
      wbByteColors('Fog Color Far'),
      wbFloat('Fog Max').SetDefaultEditValue('1.0'),
      wbFloat('Light Fade Begin'),
      wbFloat('Light Fade End'),
      wbUnused(4),
      wbFloat('Near Height Mid'),
      wbFloat('Near Height Range').SetDefaultEditValue('10000.0'),
      wbByteColors('Fog Color High Near'),
      wbByteColors('Fog Color High Far'),
      wbFloat('High Density Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog Near Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog Far Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog High Near Scale').SetDefaultEditValue('1.0'),
      wbFloat('Fog High Far Scale').SetDefaultEditValue('1.0'),
      wbFloat('Far Height Mid'),
      wbFloat('Far Height Range')
    ]).SetOptionalFrom(15)
      .SetSummaryKeyOnValue([0, 1, 2, 11, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbAmbientColors(DALC).SetRequired,
    wbFormIDCk(WGDR, 'God Rays', [GDRY])
  ]);

  RegisterRecordDef(MUSC, 'Music Type', [
    wbEDID,
    wbInteger(FNAM, 'Flags', itU32, wbFlags([
      {0x01} 'Plays One Selection',
      {0x02} 'Abrupt Transition',
      {0x04} 'Cycle Tracks',
      {0x08} 'Maintain Track Order',
      {0x10} 'Removal Queued',
      {0x20} 'Ducks Current Track',
      {0x40} 'Doesn''t Queue'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbStruct(PNAM, 'Data', [
      wbInteger('Priority', itU16)
        .SetDefaultEditValue('50'),
      wbInteger('Ducking (dB)', itU16, wbDiv(100))
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbFloat(WNAM, 'Fade Duration')
      .SetRequired,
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
    wbFormIDCkNoReach(SNAM, 'Previous Node', [SMQN, SMBN, SMEN, NULL], False, cpBenign),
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
    wbFloat(HNAM, 'Hours until reset'),
    wbInteger(QNAM, 'Quest Count', itU32, nil, cpBenign, True),
    wbRArray('Quests',
      wbRStructSK([0], 'Quest', [
        wbFormIDCk(NNAM, 'Quest', [QUST]),
        wbFloat(RNAM, 'Hours until reset', cpNormal, False, 1/24)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, '(hours until reset ', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).SetCountPath(QNAM)
  ]).SetSummaryKey([10])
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
      {1} 'Command'
    ])),
    wbInteger(DNAM, 'Flags', itU32,
      wbFlags([
      {1} 'Top-Level',
      {2} 'Blocking',
      {3} 'Exclusive'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(SNAM, 'Starting Topic', [DIAL]).IncludeFlag(dfSummaryExcludeNULL).SetRequired
  ]).SetSummaryKey([1, 4])
    .SetSummaryMemberPrefixSuffix(4, '-> ', '')
    .SetSummaryDelimiter(' ')
    .SetAddInfo(wbDLBRAddInfo)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MUST, 'Music Track', [
    wbEDID,
    wbInteger(CNAM, 'Track Type', itU32, wbEnum([], [
      Int64($23F678C3), 'Palette Track',
      Int64($6ED7E048), 'Single Track',
      Int64($A1A9C4D5), 'Silent Track'
    ]), cpNormal, True)
      .SetDefaultEditValue('Palette Track'),
    wbFloat(FLTV, 'Duration')
      .SetRequired,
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
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DLVW, 'Dialog View', [
    wbEDID,
    wbFormIDCkNoReach(QNAM, 'Quest', [QUST]),
    wbFormIDCkNoReach(BNAM, 'Branch', [DLBR]),
    wbUnused(ENAM),
    wbUnused(DNAM)
  ]).SetSummaryKey([1, 2])
    .SetSummaryMemberPrefixSuffix(2, '-> ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  {wbRecord(WOOP, 'Word of Power', [
    wbEDID
  ]);}

  {wbRecord(SHOU, 'Shout', [
    wbEDID
  ]);}

  RegisterRecordDef(EQUP, 'Equip Type', [
    wbEDID,
    wbArray(PNAM, 'Slot Parents', wbFormIDCk('Parent', [EQUP])),
    wbInteger(DATA, 'Flags', itU32, wbFlags([
      'Use All Parents',
      'Parents Optional',
      'Item Slot'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      .SetRequired,
    wbFormIDCk(ANAM, 'Condition Actor Value', [AVIF, NULL, FFFF])
      .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(RELA, 'Relationship', [
    wbEDID,
    wbStruct(DATA, 'Data', [
      wbFormIDCk('Parent', [NPC_, NULL]),
      wbFormIDCk('Child', [NPC_, NULL]),
      wbInteger('Rank', itU8, wbEnum([
        'Lover',
        'Ally',
        'Confidant',
        'Friend',
        'Acquaintance',
        'Rival',
        'Foe',
        'Enemy',
        'Archnemesis'
      ])).SetDefaultEditValue('Friend'),
      wbByteArray('Unknown', 2),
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
      .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SCEN, 'Scene', [
    wbEDID,
    wbVMADFragmentedSCEN,
    wbInteger(FNAM, 'Flags', itU32,
      wbFlags([
      {0}  'Begin on Quest Start',
      {1}  'Stop on Quest End',
      {2}  'Show All Text',
      {3}  'Repeat Conditions While True',
      {4}  'Interruptible',
      {5}  'Has Player Dialogue',
      {6}  'Prevent Player Exit Dialogue',
      {7}  'Unknown 7',
      {8}  'Unknown 8', // Often present with the 'Radio' Action type
      {9}  'Pause Actors Current Scenes',
      {10} 'Unknown 10',
      {11} 'Disable Dialogue Camera',
      {12} 'No Follower Idle Chatter'
      ])
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArray('Phases',
      wbRStruct('Phase', [
        wbEmpty(HNAM, 'Marker Phase Start').SetRequired,
        wbString(NAM0, 'Name', 0).SetRequired,
        wbRStruct('Start Conditions', [wbConditions]).SetSummaryKey([0])
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
        wbEmpty(NEXT, 'Marker Start Conditions').SetRequired,
        wbRStruct('Completion Conditions', [wbConditions]).SetSummaryKey([0])
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
        wbEmpty(NEXT, 'Marker Completion Conditions').SetRequired,
        wbInteger(WNAM, 'Editor Width', itU32)
          .SetDefaultNativeValue(350)
          .SetRequired,
        wbInteger(FNAM, 'Flags', itU16,
          wbFlags([
          {0} 'Start - WalkAway Phase',
          {1} 'Don''t Run End Scripts on Scene Jump',
          {2} 'Start - Inherit In Templated Scenes'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbStruct(SCQS, 'Set Parent Quest Stage', [
          wbInteger('On Start', itS16),
          wbInteger('On Completion', itS16)
        ]).SetSummaryKeyOnValue([0, 1])
          .IncludeFlagOnValue(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        wbEmpty(HNAM, 'Marker Phase End').SetRequired
      ]).SetSummaryKey([1, 2, 4, 8, 6, 7])
        .SetSummaryMemberPrefixSuffix(1, '"', '"')
        .SetSummaryMemberPrefixSuffix(2, 'Start Conditions: [', ']')
        .SetSummaryMemberPrefixSuffix(4, 'Completion Conditions: [', ']')
        .SetSummaryMemberPrefixSuffix(8, 'Set Parent Quest Stage (', ')')
        .SetSummaryMemberPrefixSuffix(6, 'Editor Width ', '')
        .SetSummaryMemberPrefixSuffix(7, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).IncludeFlag(dfNoMove),
    wbRArray('Actors',
      wbRStruct('Actor', [
        wbInteger(ALID, 'Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
          .SetDefaultNativeValue(-1)
          .SetLinksToCallbackOnValue(wbSCENAliasLinksTo)
          .SetRequired,
        wbInteger(LNAM, 'Flags', itU32,
          wbFlags([
          {0} 'No Player Activation',
          {1} 'Optional',
          {2} 'Run Only Scene Packages',
          {3} 'No Command State'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
         .SetRequired,
        wbInteger(DNAM, 'Behaviour Flags', itU32,
          wbFlags([
          {0} 'Death Pause',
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
          {2} 'Timer',
          {3} 'Player Dialogue',
          {4} 'Start Scene',
          {5} 'NPC Response Dialogue',
          {6} 'Radio'
          ])
        ).IncludeFlag(dfIncludeValueInDisplaySignature)
         .SetAfterSet(wbSceneActionTypeAfterSet)
         .SetRequired,
        wbString(NAM0, 'Name'),
        wbInteger(ALID, 'Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
          .SetDefaultNativeValue(-1)
          .SetLinksToCallbackOnValue(wbSCENAliasLinksTo)
          .SetRequired,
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
          {7}  'Player Positive Use Dialogue Subtype / Hold Into Next Scene',
          {8}  'Player Negative Use Dialogue Subtype',
          {9}  'Player Neutral Use Dialogue Subtype',
          {10} 'Use Dialogue Subtype',
          {11} 'Player Question Use Dialogue Subtype',
          {12} 'Keep/Clear Target on Action End',
          {13} 'Unknown 13',
          {14} 'Run on End of Phase',
          {15} 'Face Target',
          {16} 'Looping',
          {17} 'Headtrack Player',
          {18} 'Unknown 18',
          {19} 'Ignore For Completion',
          {20} 'Unknown 20',
          {21} 'Camera Speaker Target',
          {22} 'Complete Face Target',
          {23} 'Unknown 23',
          {24} 'Unknown 24',
          {25} 'Unknown 25',
          {26} 'Unknown 26',
          {27} 'NPC Positive Use Dialogue Subtype',
          {28} 'NPC Negative Use Dialogue Subtype',
          {29} 'NPC Neutral Use Dialogue Subtype',
          {30} 'NPC Question Use Dialogue Subtype'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger(SNAM, 'Start Phase', itU32),
        wbInteger(ENAM, 'End Phase', itU32),
        wbRUnion('Type Specific Action', wbSceneActionTypeDecider, [
        {0} wbRStruct('Dialogue', [
            wbFormIDCk(DATA, 'Topic', [DIAL,NULL]).IncludeFlag(dfSummaryNoName),
            wbFloat(DMAX, 'Looping - Max'),
            wbFloat(DMIN, 'Looping - Min'),
            wbStruct(CRIS, 'Camera', [
              wbFloat('FOV On Player Camera'),
              wbFloat('Rate Of Camera Change')
            ]).SetSummaryKeyOnValue([0, 1])
              .IncludeFlagOnValue(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
            wbInteger(DEMO, 'Emotion Type', itU32, wbEmotionTypeEnum),
            wbInteger(DEVA, 'Emotion Value', itU32),
            wbArray(HTID, 'Player Headtracking',
              wbInteger('Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
                .SetDefaultNativeValue(-1)
                .SetLinksToCallback(wbSCENAliasLinksTo)).SetSummaryName('Actors'),
            wbFormIDCk(VENC, 'Dialogue Subtype', [KYWD]),
            wbFormIDCk(ONAM, 'Audio Output Override', [SOPM]),
            wbFormIDCk(PNAM, 'AnimArchType', [KYWD])
          ]).SetSummaryKey([0, 4, 5, 2, 1, 3, 6, 7, 8, 9])
            .SetSummaryMemberMaxDepth(4, 1)
            .SetSummaryMemberMaxDepth(5, 1)
            .SetSummaryMemberMaxDepth(2, 1)
            .SetSummaryMemberMaxDepth(1, 1)
            .SetSummaryMemberMaxDepth(3, 1)
            .SetSummaryMemberMaxDepth(6, 1)
            .SetSummaryMemberMaxDepth(7, 1)
            .SetSummaryMemberMaxDepth(8, 1)
            .SetSummaryMemberMaxDepth(9, 1)
            .IncludeFlag(dfSummaryMembersAsList)
            .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
            .IncludeFlag(dfAllowAnyMember)
            .IncludeFlag(dfStructFirstNotRequired),
        {1} wbRStruct('Package', [
              wbRArray('Packages', wbFormIDCk(PNAM, 'Package', [PACK]))
            ]).SetSummaryKey([0])
              .SetSummaryDelimiter(' ')
              .IncludeFlag(dfSummaryMembersNoName)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        {2} wbRStruct('Timer', [
              wbFloat(SNAM, 'Timer - Max Seconds'),
              wbInteger(SCQS, 'Set Parent Quest Stage', itS16),
              wbFloat(TNAM, 'Timer - Min Seconds')
            ]).SetSummaryKey([2, 0, 1])
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        {3} wbRStruct('Player Dialogue', [
              wbFormIDCk(PTOP, 'Player Positive Response', [DIAL]),
              wbFormIDCk(NTOP, 'Player Negative Response', [DIAL]),
              wbFormIDCk(NETO, 'Player Neutral Response', [DIAL]),
              wbFormIDCk(QTOP, 'Player Question Response', [DIAL]),
              wbFormIDCk(VENC, 'Player Positive Dialogue Subtype', [KYWD]),
              wbFormIDCk(PLVD, 'Player Negative Dialogue Subtype', [KYWD]),
              wbFormIDCk(JOUT, 'Player Neutral Dialogue Subtype', [KYWD]),
              wbFormIDCk(DALC, 'Player Question Dialogue Subtype', [KYWD]),
              wbArray(DTID, 'NPC Headtracking',
                wbInteger('Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
                  .SetDefaultNativeValue(-1)
                  .SetLinksToCallback(wbSCENAliasLinksTo)).SetSummaryName('Actors'),
              wbFormIDCk(ONAM, 'Audio Output Override', [SOPM]),
              wbFormIDCk(NPOT, 'NPC Positive Response', [DIAL]),
              wbFormIDCk(NNGT, 'NPC Negative Response', [DIAL]),
              wbFormIDCk(NNUT, 'NPC Neutral Response', [DIAL]),
              wbFormIDCk(NQUT, 'NPC Question Response', [DIAL]),
              wbFormIDCk(NPOS, 'NPC Positive Dialogue Subtype', [KYWD]),
              wbFormIDCk(NNGS, 'NPC Negative Dialogue Subtype', [KYWD]),
              wbFormIDCk(NNUS, 'NPC Neutral Dialogue Subtype', [KYWD]),
              wbFormIDCk(NQUS, 'NPC Question Dialogue Subtype', [KYWD]),
              wbInteger(DTGT, 'Dialogue Target Actor', itS32, wbSceneAliasToStr, wbAliasToInt)
                .SetDefaultNativeValue(-1)
                .SetLinksToCallbackOnValue(wbSCENAliasLinksTo)
            ]).SetSummaryKey([0, 1, 2, 3, 10, 11, 12, 13, 4, 5, 6, 7, 8, 9, 14, 15, 16, 17, 18])
              .SetSummaryMemberMaxDepth(10, 1)
              .SetSummaryMemberMaxDepth(11, 1)
              .SetSummaryMemberMaxDepth(12, 1)
              .SetSummaryMemberMaxDepth(13, 1)
              .SetSummaryMemberMaxDepth(4, 1)
              .SetSummaryMemberMaxDepth(5, 1)
              .SetSummaryMemberMaxDepth(6, 1)
              .SetSummaryMemberMaxDepth(7, 1)
              .SetSummaryMemberMaxDepth(8, 1)
              .SetSummaryMemberMaxDepth(9, 1)
              .SetSummaryMemberMaxDepth(14, 1)
              .SetSummaryMemberMaxDepth(15, 1)
              .SetSummaryMemberMaxDepth(16, 1)
              .SetSummaryMemberMaxDepth(17, 1)
              .SetSummaryMemberMaxDepth(18, 1)
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
              .IncludeFlag(dfAllowAnyMember)
              .IncludeFlag(dfStructFirstNotRequired),
        {4} wbRStruct('Start Scene', [
              wbFormIDCk(STSC, 'Topic?', [DIAL,NULL]), // CK Error claims this is a "Topic"
              wbRArray('Start Scenes', wbRStruct('Start Scene', [
                wbFormIDCk(LCEP, 'Scene', [SCEN]),
                wbInteger(INTT, 'Phase Index', itU16),
                wbString(SSPN, 'Start Phase for Scene'),
                wbCITC,
                wbConditions
              ]).SetSummaryKey([0, 1, 2, 4])
                .SetSummaryMemberPrefixSuffix(1, '(phase ', ')')
                .SetSummaryMemberPrefixSuffix(2, '"', '"')
                .SetSummaryMemberPrefixSuffix(4, 'Conditions: [', ']')
                .SetSummaryDelimiter(' ')
                .IncludeFlag(dfSummaryMembersNoName)
                .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfSummaryNoName),
              wbEmpty(HTID, 'End Scene Say Greeting')
            ]).SetSummaryKey([0, 1])
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfAllowAnyMember)
              .IncludeFlag(dfStructFirstNotRequired),
        {5} wbRStruct('NPC Response Dialogue', [
              wbFormIDCk(PTOP, 'Player Positive Response', [DIAL]),
              wbFormIDCk(NTOP, 'Player Negative Response', [DIAL]),
              wbFormIDCk(NETO, 'Player Neutral Response', [DIAL]),
              wbFormIDCk(QTOP, 'Player Question Response', [DIAL]),
              wbFormIDCk(VENC, 'Player Positive Dialogue Subtype', [KYWD]),
              wbFormIDCk(PLVD, 'Player Negative Dialogue Subtype', [KYWD]),
              wbFormIDCk(JOUT, 'Player Neutral Dialogue Subtype', [KYWD]),
              wbFormIDCk(DALC, 'Player Question Dialogue Subtype', [KYWD]),
              wbArray(DTID, 'NPC Headtracking',
                wbInteger('Actor ID', itS32, wbSceneAliasToStr, wbAliasToInt)
                  .SetDefaultNativeValue(-1)
                  .SetLinksToCallback(wbSCENAliasLinksTo)).SetSummaryName('Actors'),
              wbFormIDCk(ONAM, 'Audio Output Override', [SOPM])
            ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
              .SetSummaryMemberMaxDepth(4, 1)
              .SetSummaryMemberMaxDepth(5, 1)
              .SetSummaryMemberMaxDepth(6, 1)
              .SetSummaryMemberMaxDepth(7, 1)
              .SetSummaryMemberMaxDepth(8, 1)
              .SetSummaryMemberMaxDepth(9, 1)
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
              .IncludeFlag(dfAllowAnyMember)
              .IncludeFlag(dfStructFirstNotRequired),
        {6} wbRStruct('Radio', [
              wbFormIDCk(DATA, 'Topic', [DIAL, NULL]).IncludeFlag(dfSummaryNoName),
              wbFormIDCk(HTID, 'Play Sound', [SNDR, NULL]),
              wbFloat(DMAX, 'Looping - Max'),
              wbFormIDCk(VENC, 'Dialogue Subtype', [KYWD])
            ]).SetSummaryKey([0, 1, 2, 3])
              .IncludeFlag(dfSummaryMembersAsList)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
              .IncludeFlag(dfAllowAnyMember)
              .IncludeFlag(dfStructFirstNotRequired)
        ]),
        wbMarkerReq(ANAM)
      ]).SetSummaryKey([3, 0, 1, 2, 5, 6, 7, 4])
        .SetSummaryMemberPrefixSuffix(3, '[', ']')
        .SetSummaryMemberPrefixSuffix(1, '"', '"')
        .SetSummaryMemberPrefixSuffix(5, '(phase ', '')
        .SetSummaryMemberPrefixSuffix(6, 'to ', ')')
        .SetSummaryMemberPrefixSuffix(4, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey))
     .SetAfterAdd(wbSCENActionAfterAdd),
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
      wbInteger('Combat', itU32, wbActorBehaviorEnum),
      wbInteger('Player Dialogue', itU32, wbActorBehaviorEnum)
        .AddOverlay(wbReadAs(wbReadBehavior))
        .SetAfterLoad(wbSCENBehaviorEnumAfterLoad),
      wbInteger('Observe Combat', itU32, wbActorBehaviorEnum)
        .AddOverlay(wbReadAs(wbReadBehavior))
        .SetAfterLoad(wbSCENBehaviorEnumAfterLoad)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFloat(CNAM, 'Camera Distance Override'),
    wbFloat(ACTV, 'Dialogue Distance Override'),
    wbFloat(CRIS, 'FOV Override'),
    wbKeywords,
    wbConditions,
    wbStruct(SCQS, 'Set Parent Quest Stage', [
      wbInteger('On Begin', itS16),
      wbInteger('On End', itS16)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbString(NNAM, 'Notes'),
    wbFormIDCk(TNAM, 'Template Scene', [SCEN]).IncludeFlag(dfSummaryExcludeNULL),
    wbInteger(XNAM, 'Index', itU32)
  ]).SetSummaryKey([6, 15, 16])
    .SetSummaryMemberPrefixSuffix(15, '"', '"')
    .SetSummaryMemberPrefixSuffix(16, '(template ', ')')
    .SetSummaryDelimiter(' ')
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
      .SetRequired
  ]).SetSummaryKey([1, 2, 3, 4])
    .SetSummaryMemberPrefixSuffix(2, '/ ', '')
    .SetSummaryMemberPrefixSuffix(3, '-> ', '')
    .SetSummaryMemberPrefixSuffix(4, '/ ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  wbSPED := wbUnion(SPED, 'Movement Data', wbFormVersionDecider([28, 60, 104]), [
 {0}wbStruct('', [
      wbStruct('Left', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Right', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Forward', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Back', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Pitch, Roll, Yaw', [
        wbUnused,
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Unused', [
        wbUnused,
        wbUnused,
        wbUnused,
        wbUnused
      ]),

      wbStruct('Unused', [
        wbUnused,
        wbUnused,
        wbUnused,
        wbUnused
      ]),

      wbUnused,
      wbUnused,
      wbUnused
    ], cpNormal, True).SetToStr(wbMovementSpeedsToStr),
 {1}wbStruct('', [
      wbStruct('Left', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Right', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Forward', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Back', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Pitch, Roll, Yaw', [
        wbUnused,
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Unused', [
        wbUnused,
        wbUnused,
        wbUnused,
        wbUnused
      ]),

      wbStruct('Unused', [
        wbUnused,
        wbUnused,
        wbUnused,
        wbUnused
      ]),

      wbFloatAngle,
      wbUnused,
      wbUnused
    ], cpNormal, True).SetToStr(wbMovementSpeedsToStr),
 {2}wbStruct('', [
      wbStruct('Left', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Right', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Forward', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Back', [
        wbUnused,
        wbFloat('Walk'),
        wbFloat('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Pitch', [
        wbUnused,
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Roll', [
        wbUnused,
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Yaw', [
        wbUnused,
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbUnused
      ]).SetSummaryKey([1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbFloatAngle('Unknown'),
      wbFloatAngle('Unknown'),
      wbFloatAngle('Unknown')
    ], cpNormal, True).SetToStr(wbMovementSpeedsToStr),
 {3}wbStruct('', [
      wbStruct('Left', [
        wbFloat('Standing'),
        wbFloat('Walk'),
        wbFloat('Run'),
        wbFloat('Sprint')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Right', [
        wbFloat('Standing'),
        wbFloat('Walk'),
        wbFloat('Run'),
        wbFloat('Sprint')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Forward', [
        wbFloat('Standing'),
        wbFloat('Walk'),
        wbFloat('Run'),
        wbFloat('Sprint')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Back', [
        wbFloat('Standing'),
        wbFloat('Walk'),
        wbFloat('Run'),
        wbFloat('Sprint')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Pitch', [
        wbFloatAngle('Standing'),
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbFloatAngle('Sprint')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Roll', [
        wbFloatAngle('Standing'),
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbFloatAngle('Sprint')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbStruct('Yaw', [
        wbFloatAngle('Standing'),
        wbFloatAngle('Walk'),
        wbFloatAngle('Run'),
        wbFloatAngle('Sprint')
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

      wbUnused,
      wbUnused,
      wbUnused
    ], cpNormal, True).SetToStr(wbMovementSpeedsToStr)
  ]).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);

  RegisterRecordDef(OTFT, 'Outfit', [
    wbEDID,
    wbArrayS(INAM, 'Items', wbFormIDCk('Item', [ARMO, LVLI]))
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(ARTO, 'Art Object', [
    wbEDID,
    wbObjectBounds,
    wbPTRN,
    wbKeywords,
    wbGenericModel,
    wbInteger(DNAM, 'Art Type', itU32, wbEnum([
      'Magic Casting',
      'Magic Hit Effect',
      'Enchantment Effect'
    ]))
  ]).SetSummaryKey([4])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MATO, 'Material Object', [
    wbEDID,
    wbGenericModel,
    wbRArray('Property Data',
      wbByteArray(DNAM, 'Data', 0, cpIgnore)
    ).SetDontShow(wbNeverShow),
    wbStruct(DATA, 'Directional Material Data', [
      wbFloat('Falloff Scale'),
      wbFloat('Falloff Bias').SetDefaultEditValue('0.4'),
      wbFloat('Noise UV Scale').SetDefaultEditValue('512.0'),
      wbFloat('Material UV Scale').SetDefaultEditValue('512.0'),
      wbVec3('Projection Vector'),
      wbFromVersion(19, wbFloat('Normal Dampener').SetDefaultNativeValue(1)),
      wbFromVersion(25, wbFloatColors('Single Pass Color')),
      wbFromVersion(31, wbInteger('Single Pass', itU32, wbBoolEnum))
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(MOVT, 'Movement Type', [
    wbEDID,
    wbString(MNAM, 'Name'),
    wbSPED,
    wbStruct(INAM, 'Anim Change Thresholds (unused)', [
      wbFloat('Directional', cpNormal, True, 180/Pi),
      wbFloat('Movement Speed'),
      wbFloat('Rotation Speed', cpNormal, True, 180/Pi)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFloat(JNAM, 'Float Height'),
    wbFloat(LNAM, 'Flight - Angle Gain').SetDefaultEditValue('0.1')
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SNDR, 'Sound Descriptor', [
    wbEDID,
    wbString(NNAM, 'Notes'),
    wbInteger(CNAM, 'Descriptor Type', itU32, wbEnum([], [
      Int64($1EEF540A), 'Standard',
      Int64($54651A43), 'Compound',
      Int64($ED157AE3), 'AutoWeapon'
    ])),
    wbFormIDCk(GNAM, 'Category', [SNCT]),
    wbFormIDCk(SNAM, 'Alternate Sound For', [SNDR]),
    wbSoundDescriptorSounds,
    wbFormIDCk(ONAM, 'Output Model', [SOPM]),
    wbConditions,
    wbStruct(LNAM, 'Values', [
      wbByteArray('Unknown', 1),
      wbInteger('Looping', itU8, wbEnum([], [
        $00, 'None',
        $08, 'Loop',
        $10, 'Envelope Fast',
        $20, 'Envelope Slow'
      ])),
      wbInteger('Sidechain', itU8),
      wbInteger('Rumble Send Value = (Small / 7) + ((Big / 7) * 16)', itU8)
    ]).SetSummaryKeyOnValue([1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, 'Rumble Send Value ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    wbUnion(BNAM, 'Data', wbSNDRDataDecider, [
      wbStruct('Values', [
        wbInteger('% Frequency Shift', itS8),
        wbInteger('% Frequency Variance', itS8),
        wbInteger('Priority', itU8),
        wbInteger('db Variance', itU8),
        wbInteger('Static Attenuation (db)', itU16, wbDiv(100))
      ]).SetSummaryKey([0, 1, 2, 3, 4])
        .IncludeFlag(dfSummaryMembersAsList),
      wbFormIDCk('Base Descriptor', [SNDR])
    ]).IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    wbRArray('Descriptors', wbFormIDCk(DNAM, 'Descriptor', [SNDR])),
    wbInteger(ITMC, 'Count', itU32, nil, cpBenign),
    wbRArrayS('Rates of Fire',
      wbRStructSK([1], 'Sound', [
        wbEmpty(ITMS, 'Marker Start'),
        wbInteger(INTV, 'RoF (RPM)', itU32),
        wbString(FNAM, 'File'),
        wbEmpty(ITME, 'Marker End')
      ]).SetSummaryKey([1, 2])
        .SetSummaryMemberPrefixSuffix(1, '', ' RPM:')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    ).SetCountPath(ITMC)
  ]).SetSummaryKey([5, 10, 12])
    .SetSummaryDelimiter(' ')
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
      {0x0000001} 'Mute When Submerged',
      {0x0000002} 'Should Appear on Menu',
      {0x0000004} 'Immune to Time Speedup',
      {0x0000008} 'Pause During Menus (Immed)',
      {0x0000010} 'Pause During Menus (Fade)',
      {0x0000020} 'Exclude from Player OPM Override',
      {0x0000040} 'Pause During Start Menu'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(PNAM, 'Parent Category', [SNCT]),
    wbFormIDCk(ONAM, 'Menu Slider Category', [SNCT]),
    wbInteger(VNAM, 'Static Volume Multiplier', itU16, wbDiv(65535)).SetDefaultEditValue('1.0'),
    wbInteger(UNAM, 'Default Menu Value', itU16, wbDiv(65535)).SetDefaultEditValue('1.0'),
    wbFloat(MNAM, 'Min Frequency Multiplier').SetDefaultEditValue('0.1'),
    wbFloat(CNAM, 'Sidechain Target Multiplier').SetDefaultEditValue('1.0')
  ]);

  RegisterRecordDef(SOPM, 'Sound Output Model', [
    wbEDID,
    wbStruct(NAM1, 'Data', [
      wbInteger('Flags', itU8, wbFlags([
        {0x01} 'Attenuates With Distance',
        {0x02} 'Allows Rumble',
        {0x04} 'Applies Doppler',
        {0x08} 'Applies Distance Delay',
        {0x10} 'Player Output Model',
        {0x20} 'Try Play on Controller',
        {0x40} 'Causes Ducking',
        {0x80} 'Avoids Ducking'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbByteArray('Unknown', 2),
      wbInteger('Reverb Send %', itU8)
    ]).SetSummaryKeyOnValue([2, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    wbInteger(MNAM, 'Type', itU32, wbEnum([
      'Uses HRTF',
      'Defined Speaker Output'
    ])),
    wbInteger(VNAM, 'Static Attenuation', itS16, wbDiv(100)),
    wbStruct(ONAM, 'Output Values', [
      wbArray('Channels', wbStruct('', [
        wbInteger('FL', itU8).SetDefaultEditValue('100'),
        wbInteger('FR', itU8).SetDefaultEditValue('100'),
        wbInteger('C', itU8),
        wbInteger('LFE', itU8),
        wbInteger('RL', itU8).SetDefaultEditValue('50'),
        wbInteger('RR', itU8).SetDefaultEditValue('50'),
        wbInteger('SL', itU8).SetDefaultEditValue('50'),
        wbInteger('SR', itU8).SetDefaultEditValue('50')
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse), [
        'Channel 0',
        'Channel 1',
        'Channel 2? (unused)'
      ])
    ]),
    wbStruct(ATTN, 'Dynamic Attenuation Values', [
      wbFloat('Fade In Distance - Start'),
      wbFloat('Fade In Distance - End'),
      wbFloat('Fade Out Distance - Start'),
      wbFloat('Fade Out Distance - End'),
      wbStruct('Fade In Curve', [
        wbInteger('Value 1', itU8),
        wbInteger('Value 2', itU8).SetDefaultEditValue('50'),
        wbInteger('Value 3', itU8).SetDefaultEditValue('80'),
        wbInteger('Value 4', itU8).SetDefaultEditValue('95')
      ]).SetSummaryKey([0, 1, 2, 3])
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
      wbStruct('Fade Out Curve', [
        wbInteger('Value 1', itU8).SetDefaultEditValue('50'),
        wbInteger('Value 2', itU8).SetDefaultEditValue('20'),
        wbInteger('Value 3', itU8).SetDefaultEditValue('5'),
        wbInteger('Value 4', itU8)
      ]).SetSummaryKey([0, 1, 2, 3])
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1, 4, 2, 3, 5])
      .SetSummaryPrefixSuffixOnValue(0, 'Fade In ', '')
      .SetSummaryPrefixSuffixOnValue(1, 'to ', '')
      .SetSummaryPrefixSuffixOnValue(4, '(', '),')
      .SetSummaryPrefixSuffixOnValue(2, 'Fade Out ', '')
      .SetSummaryPrefixSuffixOnValue(3, 'to ', '')
      .SetSummaryPrefixSuffixOnValue(5, '(', ')')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    wbFormIDCk(ENAM, 'Effect Chain', [AECH])
  ]).SetSummaryKey([2])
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
      {0x00000004}  2, 'Non-Playable'
    ])), [
    wbEDID,
    wbFULL,
    // union decider doesn't work during copying since decision data FNAM is located after it
    // workaround using integer formatters
    wbInteger(CNAM, 'Color/Index', itU32, wbCLFMColorToStr, wbCLFMColorToInt),
    {wbUnion(CNAM, 'Value', wbCLFMColorDecider, [
      wbByteColors('Color'),
      wbFloat('Remapping Index')
    ]),}
    wbInteger(FNAM, 'Flags', itU32, wbFlags([
      'Playable',
      'Remapping Index',
      'Extended LUT'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbConditions
  ]);

  RegisterRecordDef(REVB, 'Reverb Parameters', [
    wbEDID,
    wbStruct(DATA, 'Data', [
      wbInteger('Decay Time (ms)', itU16).SetDefaultEditValue('1250'),
      wbInteger('HF Reference (Hz)', itU16).SetDefaultEditValue('800'),
      wbInteger('Room Filter', itS8),
      wbInteger('Room HF Filter', itS8),
      wbInteger('Reflections', itS8),
      wbInteger('Reverb Amp', itS8),
      wbInteger('Decay HF Ratio', itU8, wbDiv(100)).SetDefaultEditValue('1.0'),
      wbInteger('Reflect Delay (ms), scaled', itU8),
      wbInteger('Reverb Delay (ms)', itU8),
      wbInteger('Diffusion %', itU8).SetDefaultEditValue('100'),
      wbInteger('Density %', itU8).SetDefaultEditValue('100'),
      wbInteger('Unknown', itU8)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse),
    wbInteger(ANAM, 'Reverb Class', itU32, wbReverbClassEnum, cpNormal, True)
  ]);

  RegisterRecordDef(GRAS, 'Grass', [
    wbEDID,
    wbObjectBounds,
    wbGenericModel,
    wbStruct(DATA, '', [
      wbInteger('Density', itU8).SetDefaultEditValue('30'),
      wbInteger('Min Slope', itU8),
      wbInteger('Max Slope', itU8).SetDefaultEditValue('90'),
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
      wbFloat('Position Range').SetDefaultEditValue('32.0'),
      wbFloat('Height Range').SetDefaultEditValue('0.2'),
      wbFloat('Color Range').SetDefaultEditValue('0.5'),
      wbFloat('Wave Period').SetDefaultEditValue('10.0'),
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
    wbString(DNAM, 'Behavior Graph'),
    wbString(ENAM, 'Animation Event'),
    wbStruct(ANAM, 'Animations', [
      wbFormIDCk('Parent', [AACT, IDLE, NULL], False, cpBenign),
      wbFormIDCk('Previous', [AACT, IDLE, NULL], False, cpBenign).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbStruct(DATA, '', [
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
    ], cpNormal, True).SetSummaryKeyOnValue([0, 2, 3, 1])
      .SetSummaryPrefixSuffixOnValue(0, 'Looping ', '')
      .SetSummaryPrefixSuffixOnValue(1, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbString(GNAM, 'Animation File')
  ]).SetSummaryKey([6, 3, 2])
    .SetSummaryMemberPrefixSuffix(3, '(', ')')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(INFO, 'Dialog response',
    wbFlags(wbFlagsList([
    6, 'Info Group',
    7, 'Exclude From Export',
    13, 'Actor Changed'
    ])), [
    wbEDID,
    wbVMADFragmentedINFO,
    wbStruct(ENAM, 'Response flags', [
      wbUnion('Flags', wbINFOGroupDecider,[
        wbInteger('Flags', itU16,
          wbFlags([
          {0}  'Start Scene on End',
          {1}  'Random',
          {2}  'Say Once',
          {3}  'Requires Player Activation',
          {4}  'Unknown 4',
          {5}  'Random End',
          {6}  'End Running Scene',
          {7}  'ForceGreet Hello',
          {8}  'Player Address',
          {9}  'Force Subtitle',
          {10} 'Can Move While Greeting',
          {11} 'No LIP File',
          {12} 'Requires post-processing',
          {13} 'Audio Output Override',
          {14} 'Has Capture',
          {15} 'Unknown 15'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbInteger('Flags', itU16,
          wbFlags([   //Info groups
          {0} 'Unknown 0', // Any changes to the idle group removes this flag
          {1} 'Random',
          {2} 'Unknown 2', // Any changes to the idle group removes this flag
          {3} 'Force all children player activate only',
          {4} 'Unknown 4',
          {5} 'Random End',
          {6} 'Unknown 6', // Any changes to the idle group removes this flag
          {7} 'Unknown 7', // Any changes to the idle group removes this flag
          {8} 'Child infos don''t inherit reset data',
          {9} 'Force All Children Random',
          {10} 'Unknown 10', // Any changes to the idle group removes this flag
          {11} 'Don''t do all before repeating',
          {12} 'Unknown 12', // Any changes to the idle group removes this flag
          {13} 'Unknown 13', // Any changes to the idle group removes this flag
          {14} 'Unknown 14', // Any changes to the idle group removes this flag
          {15} 'Unknown 15'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
      ]),
      wbInteger('Reset Hours', itU16, wbDivF(2730.625, 2))
    ]).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCkNoReach(TPIC, 'Previous Topic', [DIAL]),
    wbFormIDCkNoReach(PNAM, 'Previous INFO', [INFO,NULL], False, cpBenign),
    wbFormIDCk(DNAM, 'Shared INFO', [INFO]).IncludeFlag(dfSummaryExcludeNULL),
    wbFormIDCk(GNAM, 'INFO group', [INFO]),
    wbString(IOVR, 'Override FileName'),
    wbRArray('Responses',
      wbRStruct('Response', [
        wbStruct(TRDA, 'Response Data', [
          wbFormIDCk('Emotion', [KYWD,FFFF]).IncludeFlag(dfSummaryNoName),
          wbInteger('Response Number', itU8),
          wbFormIDCk('Sound File', [SNDR,NULL]).IncludeFlag(dfSummaryExcludeNULL),
          wbByteArray('Unknown', 1),
          wbInteger('Interrupt Percentage', itU16),
          wbInteger('Camera Target Alias', itS32),
          wbInteger('Camera Location Alias', itS32)
        ]).SetSummaryKeyOnValue([0, 1, 2, 4, 5, 6])
          .IncludeFlagOnValue(dfSummaryMembersAsList),
        wbLStringKC(NAM1, 'Response Text', 0, cpTranslate)
          .IncludeFlagOnValue(dfStringTrim)
          .SetRequired,
        wbString(NAM2, 'Script Notes').SetRequired,
        wbString(NAM3, 'Edits').SetRequired,
        wbString(NAM4, 'Alternate LIP Text').SetRequired,
        wbFormIDCk(SNAM, 'Idle Animations: Speaker', [IDLE]),
        wbFormIDCk(LNAM, 'Idle Animations: Listener', [IDLE]),
        wbInteger(TNAM, 'Interrupt Percentage', itU16),
        wbByteArray(NAM9, 'Text Hash'),
        wbFormIDCk(SRAF, 'Camera Path', [CPTH]),
        wbEmpty(WZMD, 'Stop on Scene End')
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)),
    wbConditions,
    wbLStringKC(RNAM, 'Prompt', 0, cpTranslate).IncludeFlagOnValue(dfStringTrim),
    wbFormIDCk(ANAM, 'Speaker', [NPC_]),
    wbFormIDCk(TSCE, 'Start Scene', [SCEN]),
    wbUnknown(INTV),
    wbInteger(ALFA, 'Forced Alias', itS32),
    wbFormIDCk(ONAM, 'Audio Output Override', [SOPM]),
    wbInteger(GREE, 'Greet Distance', itU32),
    wbStruct(TIQS, 'Set Parent Quest Stage', [
      wbInteger('On Begin', itU16),
      wbInteger('On End', itU16)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbString(NAM0, 'Start Scene Phase'),
    wbInteger(INCC, 'Challenge', itU32,
      wbEnum([
      {0} 'None',
      {1} 'Easy',
      {2} 'Medium',
      {3} 'Hard',
      {4} 'Always Succeeds',
      {5} 'Easy Repeatable',
      {6} 'Medium Repeatable',
      {7} 'Hard Repeatable'
      ])),
    wbFormIDCk(MODQ, 'Reset Global', [GLOB]),
    wbInteger(INAM, 'Subtitle Priority', itU32,
      wbEnum([
      {0} 'Low',
      {1} 'Normal',
      {2} 'Unknown 2',
      {3} 'Force'
      ]))
  ]).SetSummaryKey([10, 5])
    .SetSummaryMemberPrefixSuffix(10, '"', '"')
    .SetSummaryMemberPrefixSuffix(5, '= ', '')
    .SetSummaryDelimiter(' ')
    .SetAddInfo(wbINFOAddInfo)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(INGR, 'Ingredient', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbKeywords,
    wbGenericModel,
    wbICON,
    wbMICO,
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
      {0x00000800} 11, 'Calc Value From Components',
      {0x00002000} 13, 'Pack-In Use Only'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULLReq,
    wbGenericModel,
    wbICON,
    wbMICO,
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
      {0x40000} 18, 'Compressed'
    ]), [18]), [
    wbInteger(DATA, 'Flags', itU32, wbFlags([
      {0x001} 'Has Vertex Normals/Height Map',
      {0x002} 'Has Vertex Colours',
      {0x004} 'Has Layers',
      {0x008} 'Unknown 4',
      {0x010} 'Auto-Calc Normals',
      {0x020} 'Has Hi-Res Heightfield',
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
    wbRArray('Hi-Res Heightfield',
      wbByteArray(MPCD, 'Heightfield Data')).SetSummaryName('Heightfields')
  ]).SetAddInfo(wbLANDAddInfo);

  RegisterRecordDef(LIGH, 'Light',
    wbFlags(wbFlagsList([
      {0x00010000} 16, 'Random Anim Start',
      {0x00020000} 17, 'Unknown 17',
      {0x00020000} 25, 'Obstacle',
      {0x00020000} 28, 'Portal-strict'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbGenericModel,
    wbKeywords,
    wbDEST,
    wbPRPS,
    wbFULL,
    wbICON,
    wbMICO,
    wbStruct(DATA, '', [
      wbInteger('Time', itS32),
      wbInteger('Radius', itU32),
      wbByteColors('Color').IncludeFlag(dfSummaryNoName),
      // Omnidirectional is the default type
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Unknown 0',
        {0x00000002} 'Can be Carried',
        {0x00000004} 'Unknown 2',
        {0x00000008} 'Flicker',
        {0x00000010} 'Unknown 4',
        {0x00000020} 'Off By Default',
        {0x00000040} 'Unknown 6',
        {0x00000080} 'Pulse',
        {0x00000100} 'Unknown 8',
        {0x00000200} 'Unknown 9',
        {0x00000400} 'Shadow Spotlight',
        {0x00000800} 'Shadow Hemisphere',
        {0x00001000} 'Shadow OmniDirectional',
        {0x00002000} 'Unknown 13',
        {0x00004000} 'NonShadow Spotlight',
        {0x00008000} 'Non Specular',
        {0x00010000} 'Attenuation Only',
        {0x00020000} 'NonShadow Box',
        {0x00040000} 'Ignore Roughness',
        {0x00080000} 'No Rim Lighting',
        {0x00100000} 'Ambient Only',
        {0x00200000} 'Unknown 21' // only in [001C7F0C] <RandomSpot01GR>
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Falloff Exponent')
        .SetDefaultNativeValue(1),
      wbFloat('FOV')
        .SetDefaultNativeValue(90),
      wbFloat('Near Clip')
        .SetDefaultNativeValue(10.0),
      wbStruct('Flicker Effect', [
        wbFloat('Period'),
        wbFloat('Intensity Amplitude'),
        wbFloat('Movement Amplitude')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFloat('Constant'),
      wbFloat('Scalar'),
      wbFloat('Exponent'),
      wbFloat('God Rays - Near Clip'),
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ]).SetOptionalFrom(10)
      .SetSummaryKeyOnValue([1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired,
    wbFloat(FNAM, 'Fade value')
      .SetDefaultNativeValue(1.0)
      .SetRequired,
    wbString(NAM0, 'Gobo'),
    wbFormIDCk(SNAM, 'Sound', [SNDR]),
    wbFormIDCk(LNAM, 'Lens', [LENS]),
    wbFormIDCk(WGDR, 'God Rays', [GDRY])
  ]).SetSummaryKey([11, 4])
    .SetSummaryDelimiter(', ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LSCR, 'Load Screen',
    wbFlags(wbFlagsList([
      {0x00000400} 10, 'Displays In Main Menu',
      {0x00008000} 15, 'No Rotation'
    ])), [
    wbEDID,
    wbDESCReq,
    wbConditions,
    wbFormIDCk(NNAM, 'Loading Screen NIF', [STAT, SCOL, NULL]),
    wbFormIDCk(TNAM, 'Transform', [TRNS]),
    wbStruct(ONAM, 'Rotation', [
      wbInteger('Min', itS16),
      wbInteger('Max', itS16)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(' to ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(ZNAM, 'Zoom', [
      wbFloat('Min').SetDefaultEditValue('-1.0'),
      wbFloat('Max').SetDefaultEditValue('1.0')
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(' to ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbString(MOD2, 'Camera Path', 0, cpNormal, False)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LTEX, 'Landscape Texture', [
    wbEDID,
    wbFormIDCk(TNAM, 'Texture Set', [TXST], False, cpNormal, False),
    wbFormIDCk(MNAM, 'Material Type', [MATT, NULL], False, cpNormal, True),
    wbStruct(HNAM, 'Havok Data', [
      wbInteger('Friction', itU8).SetDefaultEditValue('30'),
      wbInteger('Restitution', itU8).SetDefaultEditValue('30')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbInteger(SNAM, 'Texture Specular Exponent', itU8, nil, cpNormal, True).SetDefaultEditValue('30'),
    wbRArray('Grasses', wbFormIDCk(GNAM, 'Grass', [GRAS]))
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  var wbFilterKeywordChances :=
    wbArrayS(LLKC, 'Filter Keyword Chances',
      wbStructSK([0], 'Filter', [
        wbFormIDCk('Keyword', [KYWD]),
        wbInteger('Chance', itU32)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, '(chance ', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse));

  RegisterRecordDef(LVLN, 'Leveled NPC', [
    wbEDID,
    wbObjectBounds,
    wbLVLD,
    wbInteger(LVLM, 'Max Count', itU8), { Always 00 } {Unavailable}
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count',
      {0x04} 'Calculate All' {Still picks just one}
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(LVLG, 'Use Global', [GLOB]),
    wbLLCT,
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('NPC', [LVLN, NPC_]),
        wbCOED
      ]).SetSummaryMemberMaxDepth(0, 1)
        .SetSummaryMemberMaxDepth(1, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(LLCT).SetMaxCount(255),
    wbFilterKeywordChances,
    wbGenericModel
  ]).SetSummaryKey([7])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LVLI, 'Leveled Item', [
    wbEDID,
    wbObjectBounds,
    wbLVLD,
    wbInteger(LVLM, 'Max Count', itU8), { Always 00 }
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count',
      {0x04} 'Use All'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(LVLG, 'Use Global', [GLOB]),
    wbLLCT,
    wbRArrayS('Leveled List Entries',
      wbRStructExSK([0], [1], 'Leveled List Entry', [
        wbLeveledListEntry('Item', sigBaseObjects),
        wbCOED
      ]).SetSummaryMemberMaxDepth(0, 1)
        .SetSummaryMemberMaxDepth(1, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(LLCT).SetMaxCount(255),
    wbFilterKeywordChances,
    wbFormIDCk(LVSG, 'Epic Loot Chance', [GLOB]),
    wbLStringKC(ONAM, 'Override Name', 0, cpTranslate)
  ]).SetSummaryKey([7])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LVSP, 'Leveled Spell', [
    wbEDID,
    wbObjectBounds,
    wbLVLD,
    wbInteger(LVLM, 'Max Count', itU8), { Always 00 }
    wbInteger(LVLF, 'Flags', itU8, wbFlags([
      {0x01} 'Calculate from all levels <= player''s level',
      {0x02} 'Calculate for each item in count',
      {0x04} 'Use All'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbLLCT,
    wbRArrayS('Leveled List Entries',
      wbRStructSK([0], 'Leveled List Entry', [
        wbLeveledListEntry('Spell', [LVSP, SPEL])
      ]).SetSummaryMemberMaxDepth(0, 1)
        .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse)
    ).SetCountPath(LLCT).SetMaxCount(255)
  ]).SetSummaryKey([6])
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
           {0}  'Hostile',
           {1}  'Recover',
           {2}  'Detrimental',
           {3}  'Snap to Navmesh',
           {4}  'No Hit Event',
           {5}  'Unknown 5',
           {6}  'Unknown 6',
           {7}  'Unknown 7',
           {8}  'Dispel with Keywords',
           {9}  'No Duration',
           {10} 'No Magnitude',
           {11} 'No Area',
           {12} 'FX Persist',
           {13} 'Unknown 13',
           {14} 'Gory Visuals',
           {15} 'Hide in UI',
           {16} 'Unknown 16',
           {17} 'No Recast',
           {18} 'Unknown 18',
           {19} 'Unknown 19',
           {20} 'Unknown 20',
           {21} 'Power Affects Magnitude',
           {22} 'Power Affects Duration',
           {23} 'Unknown 23',
           {24} 'Unknown 24',
           {25} 'Unknown 25',
           {26} 'Painless',
           {27} 'No Hit Effect',
           {28} 'No Death Dispel',
           {29} 'Unknown 29',
           {30} 'Unknown 30',
           {31} 'Unknown 31'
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
         {8} wbFormIDCk('Assoc. Item', [KYWD, NULL]),
         {9} wbFormIDCk('Assoc. Item', [DMGT, NULL])
         ]).IncludeFlag(dfSummaryExcludeNULL),
    {3}  wbUnused(4),
    {4}  wbFormIDCk('Resist Value', [AVIF, NULL]).IncludeFlag(dfSummaryExcludeNULL),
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
           {13} 'Darkness',
           {14} 'Nighteye',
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
           {26} 'Unknown 26',
           {27} 'Cure Paralysis',
           {28} 'Cure Addiction',
           {29} 'Cure Poison',
           {30} 'Concussion',
           {31} 'Stimpak',
           {32} 'Accumulate Magnitude',
           {33} 'Stagger',
           {34} 'Peak Value Modifier',
           {35} 'Cloak',
           {36} 'Unknown 36',
           {37} 'Slow Time',
           {38} 'Rally',
           {39} 'Enhance Weapon',
           {40} 'Spawn Hazard',
           {41} 'Etherealize',
           {42} 'Banish',
           {43} 'Spawn Scripted Ref',
           {44} 'Disguise',
           {45} 'Damage',
           {46} 'Immunity',
           {47} 'Permanent Reanimate',
           {48} 'Jetpack',
           {49} 'Chameleon'
           ])).IncludeFlag(dfSummaryNoName),
    {17} wbActorValue,
    {18} wbFormIDCk('Projectile', [PROJ, NULL]),
    {19} wbFormIDCk('Explosion', [EXPL, NULL]),
    {20} wbInteger('Casting Type', itU32, wbCastEnum).IncludeFlag(dfSummaryNoName),
    {21} wbInteger('Delivery', itU32, wbTargetEnum).IncludeFlag(dfSummaryNoName),
    {22} wbActorValue, //wbInteger('Second Actor Value', itS32, wbActorValueEnum),
    {23} wbFormIDCk('Casting Art', [ARTO, NULL]),
    {24} wbFormIDCk('Hit Effect Art', [ARTO, NULL]),
    {25} wbFormIDCk('Impact Data', [IPDS, NULL]),
    {26} wbFloat('Skill Usage Multiplier'),
    {27} wbStruct('Dual Casting', [
           wbFormIDCk('Art', [DUAL, NULL]),
           wbFloat('Scale').SetDefaultNativeValue(1)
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
    ], [0,1,16,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35]).SetSummaryKeyOnValue([16, 2, 17, 20, 21, 4, 1, 0])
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
      {0x00000004}  11, 'Calc From Components',
      {0x00000004}  13, 'Pack-In Use Only'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbMICO,
    wbDEST,
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbFormID(FIMD, 'Featured Item Message'),
    wbStruct(DATA, 'Data', [
      wbInteger('Value', itS32),
      wbFloat('Weight')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbArrayS(CVPA, 'Components',
      wbStructSK([0], 'Component', [
        wbFormIDCkNoReach('Component', sigBaseObjects),
        wbInteger('Count', itU32)
      ])
      .SetSummaryKey([1, 0])
      .SetSummaryMemberPrefixSuffix(0, '', '')
      .SetSummaryMemberPrefixSuffix(1, '', 'x')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfSummaryMembersNoName)
    ).SetIsSortedOnValue(wbComponentsAreSorted).IncludeFlag(dfNoMove).IncludeFlag(dfNotAlignable),
    wbArray(CDIX, 'Component Display Indices', wbInteger('Display Index', itU8)).IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
  ]);

  wbComponent :=
    wbStructSK([0], 'Component', [
      wbFormIDCkNoReach('Component', sigBaseObjects),
      wbInteger('Count', itU32)
    ])
    .SetSummaryKey([1, 0])
    .SetSummaryMemberPrefixSuffix(0, '', '')
    .SetSummaryMemberPrefixSuffix(1, '', 'x')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse)
    .IncludeFlag(dfSummaryNoSortKey)
    .IncludeFlag(dfSummaryMembersNoName);

  wbComponents := wbArrayS(FVPA, 'Components', wbComponent);

  RegisterRecordDef(COBJ, 'Constructible Object', [
    wbEDID,
    wbYNAM,
    wbZNAM,
    wbComponents,
    wbDESC,
    wbConditions,
    wbFormIDCk(CNAM, 'Created Object', sigBaseObjects),
    wbFormIDCkNoReach(BNAM, 'Workbench Keyword', [KYWD]),
    wbUnused(NAM1),
    wbUnused(NAM2),
    wbUnused(NAM3),
    wbFormIDCk(ANAM, 'Menu Art Object', [ARTO]),
    wbArrayS(FNAM, 'Category', wbFormIDCk('Keyword', [KYWD])).SetSummaryName('Categories'),
    wbStruct(INTV, 'Data', [
      wbInteger('Created Object Count', itU16).SetDefaultNativeValue(1),
      wbInteger('Priority', itU16)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
  ]).SetSummaryKey([6, 3, 5, 7])
    .SetSummaryMemberPrefixSuffix(6, '(', ')')
    .SetSummaryMemberPrefixSuffix(3, 'from (', ')')
    .SetSummaryMemberPrefixSuffix(5, 'when (', ')')
    .SetSummaryMemberPrefixSuffix(7, 'at (', ')')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(NPC_, 'Non-Player Character',
    wbFlags(wbFlagsList([
      {0x00000400} 10, 'Unknown 10',
      {0x00040000} 18, 'Compressed',
      {0x00080000} 19, 'Unknown 19',
      {0x20000000} 29, 'Bleedout Override'
    ]), [18]), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbSTCP,
    wbStruct(ACBS, 'Configuration', [
      wbInteger('Flags', itU32,
        wbFlags([
        {0}  'Female',
        {1}  'Essential',
        {2}  'Is CharGen Face Preset',
        {3}  'Respawn',
        {4}  'Auto-calc stats',
        {5}  'Unique',
        {6}  'Doesn''t affect stealth meter',
        {7}  'PC Level Mult',
        {8}  'Has Base Sounds',
        {9}  'Calc For Each Template',
        {10} 'Use Attack Percentage',
        {11} 'Protected',
        {12} 'No Loot',
        {13} 'No Rumors',
        {14} 'Summonable',
        {15} 'Disable Non-Combat Regen',
        {16} 'Doesn''t bleed',
        {17} 'Very Simple Actor',
        {18} 'Has Bleedout Override',
        {19} 'Swap Gender Anims',
        {20} 'Simple Actor',
        {21} 'Unused 21',
        {22} 'Unused 22',
        {23} 'No Activation/Hellos',
        {24} 'Diffuse Alpha Test',
        {25} 'Disable Combat',
        {26} 'Spawns Dead',
        {27} 'Player Protected',
        {28} 'Do Not Use Load Doors',
        {29} 'Is Ghost',
        {30} 'No Bleedout Recovery',
        {31} 'Invulnerable'
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('XP Value Offset', itS16),
      wbUnion('Level', wbACBSLevelDecider, [
        wbInteger('Level', itU16),
        wbInteger('Level Mult', itU16, wbDiv(1000, 2))
          .SetAfterLoad(wbACBSLevelMultAfterLoad)
      ]).SetAfterSet(wbACBSLevelMultAfterSet),
      wbInteger('Calc min level', itU16),
      wbInteger('Calc max level', itU16),
      wbInteger('Disposition Base', itS16),
      wbInteger('Template Flags', itU16, wbTemplateFlags)
        .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Bleedout Override', itU16),
      wbUnused(2)
    ], cpNormal, True).SetSummaryKeyOnValue([2, 0, 6])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .SetSummaryPrefixSuffixOnValue(6, 'Template Flags: {', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbRArrayS('Factions', wbFaction),
    wbFormIDCk(INAM, 'Death item', [LVLI]),
    wbFormIDCk(VTCK, 'Voice', [VTYP]),
    wbFormIDCk(TPLT, 'Default Template', [LVLN, NPC_]),
    wbFormIDCk(LTPT, 'Legendary Template', [LVLN, NPC_]),
    wbFormIDCk(LTPC, 'Legendary Chance', [GLOB]),
    wbStruct(TPTA, 'Template Actors', [
      wbNPCTemplateActorEntry('Traits'),
      wbNPCTemplateActorEntry('Stats'),
      wbNPCTemplateActorEntry('Factions'),
      wbNPCTemplateActorEntry('Spell List'),
      wbNPCTemplateActorEntry('AI Data'),
      wbNPCTemplateActorEntry('AI Packages'),
      wbNPCTemplateActorEntry('Model/Animation'),
      wbNPCTemplateActorEntry('Base Data'),
      wbNPCTemplateActorEntry('Inventory'),
      wbNPCTemplateActorEntry('Script'),
      wbNPCTemplateActorEntry('Def Package List'),
      wbNPCTemplateActorEntry('Attack Data'),
      wbNPCTemplateActorEntry('Keywords')
    ]).SetSummaryKeyOnValue([0,1,2,3,4,5,6,7,8,9,10,11,12])
      .IncludeFlagOnValue(dfSummaryExcludeNULL)
      .SetDontShow(wbTemplateActorsDontShow),
    wbFormIDCk(RNAM, 'Race', [RACE]).SetRequired,
    wbSPCT,
    wbSPLOs,
    wbDEST,
    wbFormIDCk(WNAM, 'Skin', [ARMO], False, cpNormal, False),
    wbFormIDCk(ANAM, 'Far away model', [ARMO]),
    wbFormIDCk(ATKR, 'Attack Race', [RACE], False, cpNormal, False),
    wbRArrayS('Attacks', wbAttackData),
    wbFormIDCk(SPOR, 'Spectator Override Package List', [FLST]),
    wbFormIDCk(OCOR, 'Observe Dead Body Override Package List', [FLST]),
    wbFormIDCk(GWOR, 'Guard Warn Override Package List', [FLST]),
    wbFormIDCk(ECOR, 'Combat Override Package List', [FLST]),
    wbFormIDCk(FCPL, 'Follower Command Package List', [FLST]),
    wbFormIDCk(RCLR, 'Follower Elevator Package List', [FLST]),
    wbInteger(PRKZ, 'Perk Count', itU32, nil, cpBenign),
    wbRArrayS('Perks',
      wbStructSK(PRKR, [0], 'Perk', [
        wbFormIDCk('Perk', [PERK]),
        wbInteger('Rank', itU8)
      ]).SetSummaryKeyOnValue([1])
        .SetSummaryPrefixSuffixOnValue(1, '{Rank: ', '}')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPerk in DefineOptions.Collapse)
    ).SetCountPath(PRKZ),
    wbPRPS,
    wbFTYP,
    wbNTRM,
    wbCOCT,
    wbCNTOs,
    wbAIDT,
    wbRArray('Packages',
      wbFormIDCk(PKID, 'Package', [PACK]).SetToStr(wbNPCPackageToStr)
    ),
    wbKeywords,
    wbAPPR,
    wbObjectTemplate,
    wbFormIDCk(CNAM, 'Class', [CLAS], False, cpNormal, True),
    wbFULL,
    wbLStringKC(SHRT, 'Short Name', 0, cpTranslate),
    wbEmpty(DATA, 'Marker', cpNormal, True),
    wbStruct(DNAM, '', [
      wbInteger('Calculated Health', itU16),
      wbInteger('Calculated Action Points', itU16),
      wbInteger('Far Away Model Distance', itU16),
      wbInteger('Geared Up Weapons', itU8),
      wbUnused(1)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse),
    wbRArrayS('Head Parts', wbFormIDCk(PNAM, 'Head Part', [HDPT])),
    wbFormIDCk(HCLF, 'Hair Color', [CLFM], False, cpNormal, False),
    wbFormIDCk(BCLF, 'Facial Hair Color', [CLFM], False, cpNormal, False),
    wbFormIDCk(ZNAM, 'Combat Style', [CSTY], False, cpNormal, False),
    wbFormIDCk(GNAM, 'Gift Filter', [FLST], False, cpNormal, False),
    wbUnknown(NAM5, cpNormal, True),
    wbFloat(NAM6, 'Height Min', cpNormal, True),
    wbFloat(NAM7, 'Unused'),
    wbFloat(NAM4, 'Height Max'),
    wbStruct(MWGT, 'Weight', [
       wbFloat('Thin'),
       wbFloat('Muscular'),
       wbFloat('Fat')
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse),
    wbInteger(NAM8, 'Sound Level', itU32, wbSoundLevelEnum, cpNormal, True),
    wbRStruct('Actor Sounds', [
      wbInteger(CS2H, 'Count', itU32, nil, cpBenign, True),
      wbActorSounds,
      wbEmpty(CS2E, 'End Marker', cpNormal, True),
      wbByteArray(CS2F, 'Finalize', 1, cpNormal, True)
    ]).SetSummaryKey([1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
      .SetDontShow(wbActorSoundsDontShow),
    wbFormIDCk(CSCR, 'Inherits Sounds From', [NPC_]).SetAfterSet(wbActorSoundsInheritAfterSet),
    wbFormIDCk(PFRN, 'Power Armor Stand', [FURN]),
    wbFormIDCk(DOFT, 'Default Outfit', [OTFT]),
    wbFormIDCk(SOFT, 'Sleeping Outfit', [OTFT]),
    wbFormIDCk(DPLT, 'Default Package List', [FLST]),
    wbFormIDCk(CRIF, 'Crime Faction', [FACT]),
    wbFormIDCk(FTST, 'Head Texture', [TXST]),
    wbFloatRGBA(QNAM, 'Texture lighting'),
    wbSubRecord(MSDK, 'Morph Keys',
      wbArray('', wbInteger('Key', itU32, wbMorphValueToStr, wbHexStrToInt)).SetAlign(wbAlignMorphs)
    ).IncludeFlag(dfNoMove),
    wbSubRecord(MSDV, 'Morph Values',
      wbArray('', wbFloat('Value')).SetAlign(wbAlignMorphs)
    ).IncludeFlag(dfNoMove),
    wbRArrayS('Face Tinting Layers',
      wbRStructSK([0], 'Layer', [
        wbStructSK(TETI, [1], 'Index', [
          wbInteger('Data Type', itU16, wbEnum(['', 'Value/Color', 'Value'])),
          wbInteger('Index', itU16, wbTintLayerToStr, wbStrToInt)
        ]),
        //wbByteArray(TEND, 'Data')
        wbStruct(TEND, 'Data', [
          wbInteger('Value', itU8, wbDiv(100)),
          wbByteColors('Color'),
          wbInteger('Template Color Index', itS16)
        ]).SetOptionalFrom(1)
          .SetSummaryKeyOnValue([0, 1, 2])
          .IncludeFlagOnValue(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
          .SetRequired
      ])
    ),
    wbStruct(MRSV, 'Body Morph Region Values', [
      wbFloat('Head'),
      wbFloat('Upper Torso'),
      wbFloat('Arms'),
      wbFloat('Lower Torso'),
      wbFloat('Legs')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse),
    // reported to cause issues when sorted
    wbRArrayS('Face Morphs',
      wbRStructSK([0], 'Face Morph', [
        wbInteger(FMRI, 'Index', itU32, wbFaceMorphToStr, wbHexStrToInt),
        //wbArray(FMRS, 'Unknown', wbFloat('Unknown'))
        wbStruct(FMRS, 'Values', [
          wbFloat('Position - X'),
          wbFloat('Position - Y'),
          wbFloat('Position - Z'),
          wbFloat('Rotation - X'),
          wbFloat('Rotation - Y'),
          wbFloat('Rotation - Z'),
          wbFloat('Scale'),
          wbByteArray('Unknown')
        ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6])
          .SetSummaryPrefixSuffixOnValue(0, 'Position (', ',')
          .SetSummaryPrefixSuffixOnValue(1, '', ',')
          .SetSummaryPrefixSuffixOnValue(2, '', '),')
          .SetSummaryPrefixSuffixOnValue(3, 'Rotation (', ',')
          .SetSummaryPrefixSuffixOnValue(4, '', ',')
          .SetSummaryPrefixSuffixOnValue(5, '', '),')
          .SetSummaryPrefixSuffixOnValue(6, 'Scale ', '')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ])
    ),
    wbFloat(FMIN, 'Facial Morph Intensity'),
    wbATTX
  ]).SetAfterLoad(wbNPCAfterLoad)
    .SetAfterSet(wbActorSoundsAfterSet);

  wbPKDTInterruptFlags := wbFlags([
    {0x0001} 'Hellos to player',
    {0x0002} 'Random conversations',
    {0x0004} 'Observe combat behavior',
    {0x0008} 'Greet corpse behavior',
    {0x0010} 'Reaction to player actions',
    {0x0020} 'Friendly fire comments',
    {0x0040} 'Aggro Radius Behavior',
    {0x0080} 'Allow Idle Chatter',
    {0x0100} 'Unknown 9',
    {0x0200} 'World Interactions',
    {0x0400} 'Off For Important Scene',
    {0x0800} 'Unknown 12',
    {0x1000} 'Unknown 13',
    {0x2000} 'Unknown 14',
    {0x4000} 'Unknown 15',
    {0x8000} 'Unknown 16'
  ]);

  wbBlendOperationEnum := wbEnum([
            'Default',
            'Multiply',
            'Overlay',
            'Soft Light',
            'Hard Light'
          ]);

  wbUNAMs := wbRArray('Data Inputs', wbRStruct('Data Input', [
    wbInteger(UNAM, 'Index', itS8),
    wbString(BNAM, 'Name'),
    wbInteger(PNAM, 'Flags', itU32, wbFlags([
      'Public'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
  ]).SetSummaryKey([0, 1, 2])
    .SetSummaryMemberPrefixSuffix(0, '[', ']')
    .SetSummaryMemberPrefixSuffix(2, '{', '}')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)).IncludeFlag(dfNoMove);

  RegisterRecordDef(PACK, 'Package', [
    wbEDID,
    wbVMADFragmentedPACK,

    wbStruct(PKDT, 'Pack Data', [
      wbInteger('General Flags', itU32, wbPackageFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Type', itU8, wbEnum ([], [
        18, 'Package',
        19, 'Package Template'
      ])).IncludeFlag(dfSummaryNoName).SetDefaultEditValue('Package'),
      wbInteger('Interrupt Override', itU8, wbEnum([
        {0} 'None',
        {1} 'Spectator',
        {2} 'ObserveDead',
        {3} 'GuardWarn',
        {4} 'Combat',
        {5} 'Command Travel',
        {6} 'Command Activate',
        {7} 'Leave Workstation'
      ])),
      wbInteger('Preferred Speed', itU8, wbEnum([
        'Walk',
        'Jog',
        'Run',
        'Fast Walk'
      ])),
      wbUnknown(1),
      wbInteger('Interrupt Flags', itU16, wbPKDTInterruptFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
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
          wbUnion(CNAM, 'Value', wbPubPackCNAMDecider, [
          {0} wbByteArray('Unknown'),
          {1} wbInteger('Bool', itU8, wbBoolEnum).AddOverlay(wbReadAs(wbReadAnyBit)).SetAfterLoad(wbPACKDataBoolAfterLoad),
          {2} wbInteger('Integer', itU32),
          {3} wbFloat('Float')
          ]).IncludeFlag(dfUnionStaticResolve),
          wbUnknown(BNAM),
          wbPDTOs,
          wbPLDT,
          wbStruct(PTDA, 'Target', [wbTargetData]).SetSummaryKeyOnValue([0])
            .SetSummaryDelimiterOnValue(' ')
            .IncludeFlagOnValue(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
          wbFormIDCK(TPIC, 'Dialogue Topic', [DIAL])
        ]).SetSummaryKey([0, 1, 3, 4, 5, 6])
          .SetSummaryMemberPrefixSuffix(1, ': ', '')
          .SetSummaryMemberPrefixSuffix(3, ': ', '')
          .SetSummaryMemberPrefixSuffix(4, ': ', '')
          .SetSummaryMemberPrefixSuffix(5, ': ', '')
          .SetSummaryMemberPrefixSuffix(6, ': ', '')
          .SetSummaryDelimiter('')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)).IncludeFlag(dfNoMove),
      wbUNAMs
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName),
    wbByteArray(XNAM, 'Marker', 0, cpNormal, True),

    wbRStruct('Procedure Tree', [
      wbRArray('Branches', wbRStruct('Branch', [
        wbString(ANAM, 'Branch Type'),
        wbCITCReq,
        wbConditions,
        wbStruct(PRCB, 'Root', [
          wbInteger('Branch Count', itU32),
          wbInteger('Flags', itU32, wbFlags([
            'Repeat when Complete',
            'Run Until All Children Complete'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(1, '{', '}')
          .IncludeFlagOnValue(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
        wbString(PNAM, 'Procedure Type'),
        wbInteger(FNAM, 'Flags', itU32, wbFlags(['Success Completes Package'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbRArray('Data Input Indexes', wbInteger(PKC2, 'Index', itU8)).SetSummaryName('Indexes'),
        {>>> PFO2 should be single, there is only 1 PACK [00095F46] <PatrolAndHunt> in Skyrim.esm with 2xPFO2 <<<}
        wbRArray('Flags Override',
          wbStruct(PFO2, 'Data', [
            wbInteger('Set General Flags', itU32, wbPackageFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger('Clear General Flags', itU32, wbPackageFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger('Set Interrupt Flags', itU16, wbPKDTInterruptFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger('Clear Interrupt Flags', itU16, wbPKDTInterruptFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
            wbInteger('Preferred Speed Override', itU8, wbEnum([
              'Walk',
              'Jog',
              'Run',
              'Fast Walk'
            ])),
            wbByteArray('Unknown', 3)
          ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
            .SetSummaryPrefixSuffixOnValue(0, 'Set General {', '}')
            .SetSummaryPrefixSuffixOnValue(1, 'Clear General {', '}')
            .SetSummaryPrefixSuffixOnValue(2, 'Set Interrupt {', '}')
            .SetSummaryPrefixSuffixOnValue(3, 'Clear Interrupt {', '}')
            .IncludeFlagOnValue(dfSummaryMembersAsList)
            .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
        ).SetSummaryName('Flag Overrides'),
        wbRArray('Unknown', wbUnknown(PFOR), cpIgnore)
      ]).SetSummaryKey([0, 3, 4, 6, 5, 7, 2])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryMemberPrefixSuffix(6, '(inputs ', ')')
        .SetSummaryMemberPrefixSuffix(5, '{', '}')
        .SetSummaryMemberPrefixSuffix(7, 'Override (', ')')
        .SetSummaryMemberPrefixSuffix(2, 'Conditions: [', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName))
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName),
    wbUNAMs,
    wbRStruct('OnBegin', [
      wbEmpty(POBA, 'OnBegin Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbPDTOs.IncludeFlag(dfSummaryNoName)
    ], [], cpNormal, True).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbRStruct('OnEnd', [
      wbEmpty(POEA, 'OnEnd Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbPDTOs.IncludeFlag(dfSummaryNoName)
    ], [], cpNormal, True).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse),
    wbRStruct('OnChange', [
      wbEmpty(POCA, 'OnChange Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True),
      wbPDTOs.IncludeFlag(dfSummaryNoName)
    ], [], cpNormal, True).SetSummaryKey([1, 2])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpPackage in DefineOptions.Collapse)
  ]).SetSummaryKey([8, 11, 4])
    .SetSummaryMemberPrefixSuffix(4, 'if ', '')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  wbQUSTAliasFlags :=
    wbInteger(FNAM, 'Flags', itU32, wbFlags([
      {0x00000001} 'Reserves Location/Reference',
      {0x00000002} 'Optional',
      {0x00000004} 'Quest Object',
      {0x00000008} 'Allow Reuse in Quest',
      {0x00000010} 'Allow Dead',
      {0x00000020} 'Matching Ref - In Loaded Area',
      {0x00000040} 'Essential',
      {0x00000080} 'Allow Disabled',
      {0x00000100} 'Stores Text',
      {0x00000200} 'Allow Reserved',
      {0x00000400} 'Protected',
      {0x00000800} 'Forced by Aliases',
      {0x00001000} 'Allow Destroyed',
      {0x00002000} 'Matching Ref - Closest',
      {0x00004000} 'Uses Stored Text',
      {0x00008000} 'Initially Disabled',
      {0x00010000} 'Allow Cleared',
      {0x00020000} 'Clear Names When Removed',
      {0x00040000} 'Matching Ref - Actors Only',
      {0x00080000} 'Create Ref - Temp',
      {0x00100000} 'External Alias - Linked',
      {0x00200000} 'No Pickpocket',
      {0x00400000} 'Can Apply Data To Non-Aliased Refs',
      {0x00800000} 'Is Companion',
      {0x01000000} 'Optional All Scenes'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);

  RegisterRecordDef(QUST, 'Quest',
    wbFlags(wbFlagsList([
      {0x00004000} 14, 'Partial Form'
    ]), [14]), [
    wbEDID,
    wbVMADFragmentedQUST,
    wbFULL,
    wbStruct(DNAM, 'General', [
      wbInteger('Flags', itU16, wbFlags([
        {0x0001} 'Start Game Enabled',
        {0x0002} 'Completed',
        {0x0004} 'Add Idle topic to Hello',
        {0x0008} 'Allow repeated stages',
        {0x0010} 'Starts Enabled',
        {0x0020} 'Displayed In HUD',
        {0x0040} 'Failed',
        {0x0080} 'Stage Wait',
        {0x0100} 'Run Once',
        {0x0200} 'Exclude from dialogue export',
        {0x0400} 'Warn on alias fill failure',
        {0x0800} 'Active',
        {0x1000} 'Repeats Conditions',
        {0x2000} 'Keep Instance',
        {0x4000} 'Want Dormant',
        {0x8000} 'Has Dialogue Data'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Priority', itU8),
      wbUnused(1),
      wbFloat('Delay Time'),
      wbInteger('Type', itU8, wbEnum([
        {0} 'None',
        {1} 'Main Quest',
        {2} 'Brotherhood of Steel',
        {3} 'Institute',
        {4} 'Minutemen',
        {5} 'Railroad',
        {6} 'Miscellaneous',
        {7} 'Side Quests',
        {8} 'DLC01',
        {9} 'DLC02',
       {10} 'DLC03',
       {11} 'DLC04',
       {12} 'DLC05',
       {13} 'DLC06',
       {14} 'DLC07'
      ])),
      wbUnused(3)
    ]).SetSummaryKeyOnValue([4, 1, 3, 0])
      .SetSummaryPrefixSuffixOnValue(0, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbInteger(ENAM, 'Event', itU32, wbQuestEventEnum).SetToStr(wbQUSTEventToStr),
    wbFormIDCk(LNAM, 'Location', [LCTN]),
    wbFormIDCk(XNAM, 'Quest Completion XP', [GLOB]),
    wbRArray('Text Display Globals', wbFormIDCk(QTGL, 'Global', [GLOB])),
    wbFLTR,
    wbRStruct('Quest Dialogue Conditions', [wbConditions]).SetSummaryKey([0])
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
    wbEmpty(NEXT, 'Marker', cpNormal, True),
    wbRStruct('Story Manager Conditions', [wbConditions]).SetSummaryKey([0])
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
    wbRArrayS('Stages', wbRStructSK([0], 'Stage', [
      wbStructSK(INDX, [0], 'Stage Index', [
        wbInteger('Stage Index', itU16),
        wbInteger('Flags', itU8, wbFlags([
          {0x01} 'Unknown 1',
          {0x02} 'Run On Start',
          {0x04} 'Run On Stop',
          {0x08} 'Keep Instance Data From Here On'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbUnused(1)
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(1, '{', '}')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbRArray('Log Entries', wbRStruct('Log Entry', [
        wbInteger(QSDT, 'Stage Flags', itU8, wbFlags([
          {0x01} 'Complete Quest',
          {0x02} 'Fail Quest'
        ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbConditions,
        wbString(NAM2, 'Note'),
        wbLStringKC(CNAM, 'Log Entry', 0, cpTranslate),
        wbFormIDCk(NAM0, 'Next Quest', [QUST]).IncludeFlag(dfSummaryExcludeNULL)
      ]).SetSummaryKey([3, 2, 0, 1, 4])
        .SetSummaryMemberPrefixSuffix(3, 'Log: "', '"')
        .SetSummaryMemberPrefixSuffix(2, 'Note: "', '"')
        .SetSummaryMemberPrefixSuffix(4, 'Next Quest: ', '')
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
    wbRArray('Objectives', wbRStruct('Objective', [
      wbInteger(QOBJ, 'Objective Index', itU16),
      wbInteger(FNAM, 'Flags', itU32, wbFlags([
        {0x01} 'ORed With Previous',
        {0x02} 'No Stats Tracking'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbLStringKC(NNAM, 'Display Text', 0, cpTranslate, True),
      wbRArray('Targets', wbRStruct('Target', [
        wbStruct(QSTA, 'Target', [
          wbInteger('Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
          wbInteger('Flags', itU32, wbFlags([
            {0x01} 'Compass Marker Ignores Locks',
            {0x02} 'Hostile',
            {0x04} 'Use Straight Line Pathing'
          ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
          wbFromVersion(82, wbFormIDCk('Keyword', [KYWD, NULL]))
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryPrefixSuffixOnValue(0, 'Alias[', ']')
          .SetSummaryPrefixSuffixOnValue(1, 'Flags{', '}')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlag(dfSummaryMembersNoName),
        wbConditions
      ]).SetSummaryKey([0,1])
        .SetSummaryMemberPrefixSuffix(1, 'Conditions: [', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpQuestObjectiveTarget in DefineOptions.Collapse))
    ]).SetSummaryKey([0, 2, 1, 3])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryMemberPrefixSuffix(1, 'Flags{', '}')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpQuestObjective in DefineOptions.Collapse)),
    wbInteger(ANAM, 'Next Alias ID', itU32).SetToStr(wbQUSTNextAliasIDToStr).SetRequired,
    wbRArray('Aliases',
      wbRUnion('Alias', [
      {0} wbRStructSK([0], 'Reference Alias', [
            wbInteger(ALST, 'Alias ID', itU32).SetRequired,
            wbString(ALID, 'Alias Name').SetRequired,
            wbQUSTAliasFlags,
            wbInteger(ALFI, 'Force Into Alias When Filled', itS32, wbQuestAliasToStr, wbAliasToInt),
            wbRUnion('Fill Type', [
            {0} wbRStruct('Specific Reference', [
                  wbFormIDCk(ALFR, 'Reference', [ACHR,PARW,PBAR,PBAR,PCON,PFLA,PGRE,PHZD,PLYR,PMIS,REFR], True)
                ]).SetSummaryKey([0])
                  .SetSummaryDelimiter(' ')
                  .IncludeFlag(dfSummaryMembersNoName)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {1} wbRStruct('Unique Actor', [
                  wbFormIDCK(ALUA, 'Actor', [NPC_])
                ]).SetSummaryKey([0])
                  .SetSummaryDelimiter(' ')
                  .IncludeFlag(dfSummaryMembersNoName)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {2} wbRStruct('Location Alias Reference', [
                  wbInteger(ALFA, 'Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
                  wbFormIDCk(ALRT, 'Ref Type', [LCRT]).SetRequired
                ]).SetSummaryKey([0, 1])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
            {3} wbRStruct('External Alias Reference', [
                  wbFormIDCk(ALEQ, 'Quest', [QUST]),
                  wbInteger(ALEA, 'Alias', itS32, wbQuestExternalAliasToStr, wbAliasToInt).SetRequired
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
                  {0} wbRStruct('Near Alias', [
                        wbInteger(ALNA, 'Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
                        wbInteger(ALNT, 'Type', itU32,
                          wbEnum([
                          {0} 'Linked From',
                          {1} 'Linked Ref'
                          ]))
                      ]).SetSummaryKey([1, 0])
                        .IncludeFlag(dfSummaryMembersAsList)
                        .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
                  {1} wbRStruct('From Event', [
                        wbInteger(ALFE, 'Event', itU32, wbQuestEventEnum),
                        wbInteger(ALFD, 'Data', itU32, gdEventMemberEnum)
                      ]).SetSummaryKey([0, 1])
                        .IncludeFlag(dfSummaryMembersAsList)
                        .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
                  {2} wbRStruct('Closest To', [
                        wbInteger(ALCC, 'Alias', itS32, wbQuestAliasToStr, wbAliasToInt)
                      ]).SetSummaryKey([0])
                        .SetSummaryMemberPrefixSuffix(0, 'Closest to ', '')
                        .SetSummaryDelimiter(' ')
                        .IncludeFlag(dfSummaryMembersNoName)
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
            wbArray(ALLA, 'Linked Aliases',
              wbStruct('Linked Alias', [
                wbFormIDCk('Keyword', [KYWD,NULL]).IncludeFlag(dfSummaryExcludeNULL),
                wbInteger('Alias', itS32, wbQuestAliasToStr, wbAliasToInt)
              ]).SetSummaryKey([0, 1])
                .SetSummaryMemberPrefixSuffix(0, '', ':')
                .SetSummaryDelimiter(' ')
                .IncludeFlag(dfSummaryMembersNoName)
                .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)),
            wbFormIDCk(ALDN, 'Display Name', [MESG]),
            wbFormIDCk(ALFV, 'Forced Voice', [VTYP]),
            wbFormIDCk(ALDI, 'Death Item', [LVLI]),
            wbRArrayS('Alias Spells', wbFormIDCk(ALSP, 'Spell', [SPEL])),
            wbRArrayS('Alias Factions', wbFormIDCk(ALFC, 'Faction', [FACT])),
            wbRArray('Alias Package Data', wbFormIDCk(ALPC, 'Package', [PACK])).SetSummaryName('Packages'),
            wbFormIDCk(VTCK, 'Voice Types', [NPC_, FACT, FLST, VTYP, NULL]),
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
            wbInteger(ALLS, 'Alias ID', itU32),
            wbString(ALID, 'Alias Name'),
            wbQUSTAliasFlags,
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
                  wbInteger(ALFE, 'Event', itU32, wbQuestEventEnum),
                  wbInteger(ALFD, 'Data', itU32, gdEventMemberEnum)
                ]).SetSummaryKey([0, 1])
                  .IncludeFlag(dfSummaryMembersAsList)
                  .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)
            ]).IncludeFlag(dfUnionStaticResolve),
            wbRStruct('Match Conditions', [
              wbConditions
            ]).SetSummaryKey([0])
              .IncludeFlag(dfSummaryMembersNoName)
              .IncludeFlag(dfCollapsed, clpConditions in DefineOptions.Collapse),
            wbInteger(ALCC, 'Closest To Alias', itS32, wbQuestAliasToStr, wbAliasToInt),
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
            .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse),
      {2} wbRStructSK([0], 'Ref Collection Alias', [
            wbInteger(ALCS, 'Alias ID', itU32),
            wbInteger(ALMI, 'Max Initial Fill Count', itU8)
          ]).SetSummaryKey([1])
            .SetSummaryDelimiter(' ')
            .SetSummaryMemberPrefixSuffix(0, 'RefCol [', ']')
            .SetSummaryMemberPrefixSuffix(1, 'Max Init Fill [', ']')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpAliases in DefineOptions.Collapse)
      ]))
     .SetAfterAdd(wbQUSTAliasAfterAdd)
     .SetAfterSet(wbQUSTAliasesAfterSet),
    wbString(NNAM, 'Description', 0, cpTranslate, False),
    wbFormIDCk(GNAM, 'Quest Group', [KYWD]),
    wbString(SNAM, 'SWF File')
  ]);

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
    wbFloat('W'),
    wbUnknown
  ]).SetOptionalFrom(1); // only a single value in HandyRace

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

  wbRaceRBPC :=
    wbArray(RBPC, 'Biped Object Conditions',
      wbUnion('Slot 30+', wbFormVersionDecider(78), [
        wbInteger('Slot 30+', itU32),
        wbFormIDCk('Slot 30+', [AVIF, NULL])
      ])
    ).IncludeFlag(dfNoMove);
    // since version 78: array of pair of AVIF FormID, before array of AVIF index. Similar to DamageType (and MGEF also somehow).
    {wbUnion(RBPC, 'Biped Object Conditions', wbFormVersionDecider(78), [
      wbArray('Biped Object Conditions', wbInteger('Condition AV', itU32)),
      wbArray('Biped Object Conditions', wbStruct('Condition AV', [
        wbFormIDck('AVIF 1', [AVIF, NULL]),
        wbFormIDck('AVIF 2', [AVIF, NULL])
      ]))
    ]);}

  var wbEquipSlot :=
    wbRStruct('Equip Slot', [
      wbFormIDCk(QNAM, 'Equip Slot', [EQUP]),
      wbString(ZNAM, 'Node')
    ])
    .SetSummaryKey([1, 0])
    .SetSummaryDelimiter(' = ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpEquipSlots in DefineOptions.Collapse);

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
      {0x00080000} 19, 'Unknown 19'
    ])), [
    wbEDID,
    wbSTCP,
    wbFULL,
    wbDESCReq,
    wbSPCT,
    wbSPLOs,
    wbFormIDCk(WNAM, 'Skin', [ARMO, NULL]),
    wbBOD2,
    wbKeywords,
    wbPRPS,
    wbAPPR,
    wbStruct(DATA, 'Data', [
      wbFloat('Male Height'),
      wbFloat('Female Height'),
      wbFromVersion(109, wbStruct('Male Default Weight', [
        wbFloat('Thin'),
        wbFloat('Muscular'),
        wbFloat('Fat')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)),
      wbFromVersion(109, wbStruct('Female Default Weight', [
        wbFloat('Thin'),
        wbFloat('Muscular'),
        wbFloat('Fat')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpActorData in DefineOptions.Collapse)),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Playable',
        {0x00000002} 'FaceGen Head',
        {0x00000004} 'Child',
        {0x00000008} 'Tilt Front/Back',
        {0x00000010} 'Tilt Left/Right',
        {0x00000020} 'No Shadow',
        {0x00000040} 'Swims',
        {0x00000080} 'Flies',
        {0x00000100} 'Walks',
        {0x00000200} 'Immobile',
        {0x00000400} 'Not Pushable',
        {0x00000800} 'No Combat In Water',
        {0x00001000} 'No Rotating to Head-Track',
        {0x00002000} 'Don''t Show Blood Spray',
        {0x00004000} 'Don''t Show Blood Decal',
        {0x00008000} 'Uses Head Track Anims',
        {0x00010000} 'Spells Align w/Magic Node',
        {0x00020000} 'Use World Raycasts For FootIK',
        {0x00040000} 'Allow Ragdoll Collision',
        {0x00080000} 'Regen HP In Combat',
        {0x00100000} 'Can''t Open Doors',
        {0x00200000} 'Allow PC Dialogue',
        {0x00400000} 'No Knockdowns',
        {0x00800000} 'Allow Pickpocket',
        {0x01000000} 'Always Use Proxy Controller',
        {0x02000000} 'Don''t Show Weapon Blood',
        {0x04000000} 'Overlay Head Part List', {>>>Only one can be active<<<}
        {0x08000000} 'Override Head Part List', {>>>Only one can be active<<<}
        {0x10000000} 'Can Pickup Items',
        {0x20000000} 'Allow Multiple Membrane Shaders',
        {0x40000000} 'Can Dual Wield',
        {0x80000000} 'Avoids Roads'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFloat('Acceleration Rate'),
      wbFloat('Deceleration Rate'),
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
      wbFromVersion(124, wbInteger('Beard Biped Object', itS32, wbBipedObjectEnum)),
      wbInteger('Body Biped Object', itS32, wbBipedObjectEnum),
      wbFloat('Aim Angle Tolerance'),
      wbFloat('Flight Radius'),
      wbFloat('Angular Acceleration Rate'),
      wbFloat('Angular Tolerance'),
      wbInteger('Flags 2', itU32, wbFlags([
        {0x00000001} 'Use Advanced Avoidance',
        {0x00000002} 'Non-Hostile',
        {0x00000004} 'Floats',
        {0x00000008} 'Unknown 3',
        {0x00000010} 'Unknown 4',
        {0x00000020} 'Head Axis Bit 0',
        {0x00000040} 'Head Axis Bit 1',
        {0x00000080} 'Can Melee When Knocked Down',
        {0x00000100} 'Use Idle Chatter During Combat',
        {0x00000200} 'Ungendered',
        {0x00000400} 'Can Move When Knocked Down',
        {0x00000800} 'Use Large Actor Pathing',
        {0x00001000} 'Use Subsegmented Damage',
        {0x00002000} 'Flight - Defer Kill',
        {0x00004000} 'Unknown 14',
        {0x00008000} 'Flight - Allow Procedural Crash Land',
        {0x00010000} 'Disable Weapon Culling',
        {0x00020000} 'Use Optimal Speeds',
        {0x00040000} 'Has Facial Rig',
        {0x00080000} 'Can Use Crippled Limbs',
        {0x00100000} 'Use Quadruped Controller',
        {0x00200000} 'Low Priority Pushable',
        {0x00400000} 'Cannot Use Playable Items'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbStruct('Mount Data', [
        wbFloat('Mount Offset X'),
        wbFloat('Mount Offset Y').IncludeFlag(dfSummaryNoName),
        wbFloat('Mount Offset Z'),
        wbFloat('Dismount Offset X'),
        wbFloat('Dismount Offset Y').IncludeFlag(dfSummaryNoName),
        wbFloat('Dismount Offset Z'),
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
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbInteger('Pipboy Biped Object', itS32, wbBipedObjectEnum),
      wbInteger('XP Value', itS16),
      wbFloat('Severable - Debris Scale'),
      wbInteger('Severable - Debris Count', itU8),
      wbInteger('Severable - Decal Count', itU8),
      wbFloat('Explodable - Debris Scale'),
      wbInteger('Explodable - Debris Count', itU8),
      wbInteger('Explodable - Decal Count', itU8),
      wbFormIDCk('Severable - Explosion', [EXPL, NULL]),
      wbFormIDCk('Severable - Debris', [DEBR, NULL]),
      wbFormIDCk('Severable - Impact DataSet', [IPDS, NULL]),
      wbFormIDCk('Explodable - Explosion', [EXPL, NULL]),
      wbFormIDCk('Explodable - Debris', [DEBR, NULL]),
      wbFormIDCk('Explodable - Impact DataSet', [IPDS, NULL]),
      wbFromVersion(96, wbStruct('OnCripple', [
        wbFloat('Debris Scale'),
        wbInteger('Debris Count', itU8),
        wbInteger('Decal Count', itU8),
        wbFormIDCk('Explosion', [EXPL, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbFormIDCk('Debris', [DEBR, NULL]).IncludeFlag(dfSummaryExcludeNULL),
        wbFormIDCk('Impact DataSet', [IPDS, NULL]).IncludeFlag(dfSummaryExcludeNULL)
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
      wbFromVersion(118, wbFormIDCk('Explodable - Subsegment Explosion', [EXPL, NULL])),
      wbFromVersion(98, wbFloat('Orientation Limits - Pitch')),
      wbFromVersion(101, wbFloat('Orientation Limits - Roll'))
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 7, 4, 18])
      .SetSummaryPrefixSuffixOnValue(2, 'Male Default Weight (', ')')
      .SetSummaryPrefixSuffixOnValue(3, 'Female Default Weight (', ')')
      .SetSummaryPrefixSuffixOnValue(4, '{', '}')
      .SetSummaryPrefixSuffixOnValue(18, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),

    wbEmpty(MNAM, 'Male Marker'),
    wbString(ANAM, 'Male Skeletal Model'),
    wbModelInfo(MODT),
    wbEmpty(FNAM, 'Female Marker'),
    wbString(ANAM, 'Female Skeletal Model'),
    wbModelInfo(MODT),
    wbEmpty(NAM2, 'Marker NAM2 #1'),
    wbRArrayS('Movement Type Names', wbString(MTNM, 'Name', 4)),
    wbArray(VTCK, 'Voices', wbFormIDCk('Voice', [VTYP]), ['Male', 'Female'], cpNormal, True),
    //wbArray(DNAM, 'Decapitate Armors', wbFormIDCk('Decapitate Armor', [NULL, ARMO]), ['Male', 'Female'], cpNormal, False),
    wbArray(HCLF, 'Default Hair Colors', wbFormIDCk('Default Hair Color', [NULL, CLFM]), ['Male', 'Female'], cpNormal, False),
    wbInteger(TINL, 'Total Number of Tints in List', itU16, nil, nil, cpNormal, False), {>>> Needs Count Updated <<<}
    wbFloat(PNAM, 'FaceGen - Main clamp', cpNormal, True),
    wbFloat(UNAM, 'FaceGen - Face clamp', cpNormal, True),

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
    wbFormIDCk(GNAM, 'Body Part Data', [BPTD]),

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

    wbFormIDCk(NAM4, 'Impact Material Type', [MATT]),
    wbFormIDCk(NAM5, 'Impact Data Set', [IPDS]),
    wbFormIDCk(NAM7, 'Dismember Blood Art', [ARTO]),
    wbFormIDCk(CNAM, 'Meat Cap TextureSet', [TXST]),
    wbFormIDCk(NAM2, 'Collar TextureSet', [TXST]),
    wbFormIDCk(ONAM, 'Sound - Open Corpse', [SNDR]),
    wbFormIDCk(LNAM, 'Sound - Close Corpse', [SNDR]),
    wbRArray('Biped Object Names', wbString(NAME, 'Name')).IncludeFlag(dfNoMove),
    wbRaceRBPC,
    wbRArrayS('Movement Data Overrides', wbRStructSK([0], 'Override', [
      wbFormIDCk(MTYP, 'Movement Type', [MOVT]),
      wbSPED
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '', ':')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),
    wbInteger(VNAM, 'Equipment Flags', itU32, wbEquipType).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbRArray('Equip Slots', wbEquipSlot),
    wbFormIDCk(UNWP, 'Unarmed Weapon', [WEAP]),

    wbRArray('Phoneme Target Names', wbString(PHTN, 'Name')).IncludeFlag(dfNoMove),
    wbPHWT,

    wbFormIDCk(WKMV, 'Base Movement Defaults - Default', [MOVT]),
    wbFormIDCk(SWMV, 'Base Movement Defaults - Swim', [MOVT]),
    wbFormIDCk(FLMV, 'Base Movement Defaults - Fly', [MOVT]),
    wbFormIDCk(SNMV, 'Base Movement Defaults - Sneak', [MOVT]),

    // Male head
    wbEmpty(NAM0, 'Head Data Marker'),
    wbEmpty(MNAM, 'Male Data Marker'),
    wbStruct(NNAM, 'Male Neck Fat Adjustments Scale', [
      wbByteArray('Unknown', 4),
      wbFloat('X'),
      wbFloat('Y')
    ]).SetSummaryKeyOnValue([1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbRArrayS('Male Head Parts', wbHeadPart),
    wbRArray('Male Race Presets', wbFormIDCk(RPRM, 'Preset NPC', [NPC_, NULL])),
    wbRArray('Male Hair Colors', wbFormIDCk(AHCM, 'Hair Color', [CLFM, NULL])),
    wbRArrayS('Male Face Details', wbFormIDCk(FTSM, 'Texture Set', [TXST, NULL])),
    wbFormIDCk(DFTM, 'Male Default Face Texture', [TXST]),
    wbTintTemplateGroups('Male Tint Layers'),
    wbMorphGroups('Male Morph Groups'),
    wbFaceMorphs('Male Face Morphs'),
    wbString(WMAP, 'Male Wrinkle Map Path'),

    // Female head
    wbEmpty(NAM0, 'Head Data Marker'),
    wbEmpty(FNAM, 'Female Data Marker'),
    wbStruct(NNAM, 'Female Neck Fat Adjustments Scale', [
      wbByteArray('Unknown', 4),
      wbFloat('X'),
      wbFloat('Y')
    ]).SetSummaryKeyOnValue([1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbRArrayS('Female Head Parts', wbHeadPart),
    wbRArray('Female Race Presets', wbFormIDCk(RPRF, 'Preset NPC', [NPC_, NULL])),
    wbRArray('Female Hair Colors', wbFormIDCk(AHCF, 'Hair Color', [CLFM, NULL])),
    wbRArrayS('Female Face Details', wbFormIDCk(FTSF, 'Texture Set', [TXST, NULL])),
    wbFormIDCk(DFTF, 'Female Default Face Texture', [TXST]),
    wbTintTemplateGroups('Female Tint Layers'),
    wbMorphGroups('Female Morph Groups'),
    wbFaceMorphs('Female Face Morphs'),
    wbString(WMAP, 'Female Wrinkle Map Path'),

    wbFormIDCk(NAM8, 'Morph Race', [RACE]),
    wbFormIDCk(RNAM, 'Armor Race', [RACE]),
    wbFormIDCk(SRAC, 'Subgraph Template Race', [RACE]),
    wbFormIDCk(SADD, 'Subgraph Additive Race', [RACE]),
    wbRArray('Subgraph Data',
      wbRStruct('Data', [
        wbRArray('Actor Keywords', wbFormIDCk(SAKD, 'Keyword', [KYWD])).SetSummaryName('Keywords')
          .IncludeFlag(dfCollapsed, clpKeywords in DefineOptions.Collapse),
        wbString(SGNM, 'Behaviour Graph'),
        wbRArray('Animation Paths', wbString(SAPT, 'Path'), cpNormal, True),
        wbRArray('Target Keywords', wbFormIDCk(STKD, 'Keyword', [KYWD])).SetSummaryName('Keywords')
          .IncludeFlag(dfCollapsed, clpKeywords in DefineOptions.Collapse),
        // Values greater than $10000 sets a bool. Reading this "closes" the current record.
        wbStruct(SRAF, 'Flags', [
          wbInteger('Role', itU16, wbEnum([
            {0} 'MT',
            {1} 'Weapon',
            {2} 'Furniture',
            {3} 'Idle',
            {4} 'Pipboy'
          ])).IncludeFlag(dfSummaryNoName),
          wbInteger('Perspective', itU16, wbEnum([
            '3rd',
            '1st'
          ])).IncludeFlag(dfSummaryNoName)
        ], cpNormal, True).SetSummaryKeyOnValue([0, 1])
          .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfTerminator)
      ]).SetUnordered
        .SetSummaryKey([1, 4, 0, 3])
        .SetSummaryMemberPrefixSuffix(4, '(', ')')
        .SetSummaryMemberPrefixSuffix(0, 'Actor ', '')
        .SetSummaryMemberPrefixSuffix(3, 'Target ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    ).SetSummaryName('Subgraphs'),
    wbFloat(PTOP, 'Idle Chatter Time Min'),
    wbFloat(NTOP, 'Idle Chatter Time Max'),
    wbRArray('Morph Values',
      wbRStruct('Value', [
        wbInteger(MSID, 'Index', itU32, wbIntToHexStr, wbHexStrToInt),
        wbString(MSM0, 'Min Name'),
        wbString(MSM1, 'Max Name')
      ]).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, '[', ']')
        .SetSummaryMemberPrefixSuffix(2, 'to ', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ),
    wbInteger(MLSI, 'Morph Last Index', itU32, wbIntToHexStr, wbHexStrToInt),
    wbString(HNAM, 'Hair Color Lookup Texture'),
    wbString(HLTX, 'Hair Color Extended Lookup Texture'),
    wbFormIDCk(QSTI, 'Dialogue Quest', [QUST]),
    wbBSMPSequence
  ]);


  RegisterRefRecordDef(REFR, 'Placed Object', wbFormaterUnion(wbREFRRecordFlagsDecider, [
    wbFlags(wbFlagsList([
      {0x00000010}  4, 'Ground Piece',
      {0x00000100}  8, 'LOD Respects Enable State',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00010000} 16, 'Is Full LOD',
      {0x04000000} 26, 'Filter (Collision Geometry)',
      {0x08000000} 27, 'Bounding Box (Collision Geometry)',
      {0x10000000} 28, 'Reflected By Auto Water',
      {0x40000000} 30, 'Ground',
      {0x80000000} 31, 'Multibound'
    ], True, True)),
    {ACTI STAT SCOL TREE} wbFlags(wbFlagsList([
      {0x00000010}  4, 'Ground Piece',
      {0x00000100}  8, 'LOD Respects Enable State',
      {0x00000200}  9, 'Hidden From Local Map',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00008000} 15, 'Visible when distant',
      {0x00010000} 16, 'Is Full LOD',
      {0x04000000} 26, 'Filter (Collision Geometry)',
      {0x08000000} 27, 'Bounding Box (Collision Geometry)',
      {0x10000000} 28, 'Reflected By Auto Water',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'No Respawn',
      {0x80000000} 31, 'Multibound'
    ], True, True)),
    {CONT TERM} wbFlags(wbFlagsList([
      {0x00000010}  4, 'Ground Piece',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00010000} 16, 'Is Full LOD',
      {0x02000000} 25, 'No AI Acquire',
      {0x04000000} 26, 'Filter (Collision Geometry)',
      {0x08000000} 27, 'Bounding Box (Collision Geometry)',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'Ground',
      {0x80000000} 31, 'Multibound'
    ], True, True)),
    {DOOR} wbFlags(wbFlagsList([
      {0x00000004}  2, 'Minimal Use Door',
      {0x00000040}  6, 'Hidden From Local Map',
      {0x00000100}  8, 'Inaccessible',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00010000} 16, 'Is Full LOD',
      {0x04000000} 26, 'Filter (Collision Geometry)',
      {0x08000000} 27, 'Bounding Box (Collision Geometry)',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'No Respawn',
      {0x80000000} 31, 'Multibound'
    ], True, True)),
    {LIGH} wbFlags(wbFlagsList([
      {0x00000100}  8, 'Doesn''t Light Water',
      {0x00000200}  9, 'Casts Shadows',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00010000} 16, 'Never Fades',
      {0x00020000} 17, 'Doesn''t Light Landscape',
      {0x02000000} 25, 'No AI Acquire',
      {0x10000000} 28, 'Reflected By Auto Water',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'No Respawn',
      {0x80000000} 31, 'Multibound'
    ], True, True)),
    {MSTT} wbFlags(wbFlagsList([
      {0x00000010}  4, 'Ground Piece',
      {0x00000200}  9, 'Motion Blur',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00010000} 16, 'Is Full LOD',
      {0x04000000} 26, 'Filter (Collision Geometry)',
      {0x08000000} 27, 'Bounding Box (Collision Geometry)',
      {0x10000000} 28, 'Reflected By Auto Water',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'No Respawn',
      {0x80000000} 31, 'Multibound'
    ], True, True)),
    {ADDN} wbFlags(wbFlagsList([
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00010000} 16, 'Is Full LOD',
      {0x10000000} 28, 'Reflected By Auto Water',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'No Respawn',
      {0x80000000} 31, 'Multibound'
    ], True, True)),
    {ALCH BOOK SCRL AMMO ARMO INGR KEYM MISC FURN WEAP}
    wbFlags(wbFlagsList([
      {0x00000010}  4, 'Ground Piece',
      {0x00000400} 10, 'Persistent',
      {0x00000800} 11, 'Initially Disabled',
      {0x00010000} 16, 'Is Full LOD',
      {0x02000000} 25, 'No AI Acquire',
      {0x10000000} 28, 'Reflected By Auto Water',
      {0x20000000} 29, 'Don''t Havok Settle',
      {0x40000000} 30, 'No Respawn',
      {0x80000000} 31, 'Multibound'
    ], True, True))
  ]), [
    wbEDID,
    wbVMAD,
    wbFormIDCk(NAME, 'Base', sigBaseObjects, False, cpNormal, True),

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
        {3} 'Plane',
        {4} 'Line',
        {5} 'Ellipsoid'
        ])).IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([2, 0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    wbStruct(XPOD, 'Portal Data', [
      wbFormIDCk('Origin', [REFR]).SetFormIDFilter(wbREFRPortalFilter),
      wbFormIDCk('Destination', [REFR]).SetFormIDFilter(wbREFRPortalFilter)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    // not seen in FO4 vanilla files, but can be added in CK
    wbSizePosRot(XPTL, 'Room Portal'),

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

    {--- Ragdoll ---}
    wbRagdoll,

    wbFloat(XRDS, 'Radius', cpNormal, False, 1, 2).SetToStr(wbREFRRadiusToStr),

    {--- Emittance ---}
    wbFormIDCk(XEMI, 'Emittance', [LIGH, REGN]),
    wbStruct(XLIG, 'Light Data', [
      wbFloat('FOV 90+/-'),
      wbFloat('Fade 1.0+/-'),
      wbFloat('End Distance Cap'),
      wbFloat('Shadow Depth Bias'),
      wbFloat('Near Clip'),
      wbFloat('Volumetric Intensity')
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    {--- Lit Water ---}
    wbRArrayS('Lit Water',
      wbFormIDCk(XLTW, 'Water', [ACHR, REFR])
    ).SetSummaryName('References'),
    wbRArrayS('Reflected/Refracted By',
        wbStructSK(XPWR, [0], 'Water', [
          wbFormIDCk('Reference', [ACHR, REFR]),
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
      wbInteger('Flags', itU32, wbFlags([
        'No Alarm',
        'No Load Screen',
        'Relative Position'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFormIDCk('Transition Interior', [CELL, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 3, 2])
      .SetSummaryPrefixSuffixOnValue(3, 'through ', '')
      .SetSummaryPrefixSuffixOnValue(2, '{', '}')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpTeleport in DefineOptions.Collapse),
    wbFormIDCk(XTNM, 'Teleport Loc Name', [MESG]),

    {--- MultiBound ---}
    wbFormIDCk(XMBR, 'MultiBound Reference', [REFR]),

    {--- Placed Water ---}
    wbRStruct('Water Current Velocities', [
      wbInteger(XWCN, 'Velocity Count', itU32, nil, cpBenign),
      wbArray(XWCU, 'Velocities',
        wbStruct('Current', [
          wbVec3('Velocity'),
          wbFloat
        ]).SetSummaryKey([0, 1])
          .SetSummaryDelimiter(' ')
          .IncludeFlag(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ).SetCountPathOnValue(XWCN, False)
       .SetRequired
       .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
       .IncludeFlag(dfNotAlignable)
    ]).SetSummaryKey([1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    wbFormIDCk(XASP, 'Acoustic Restriction', [REFR]),
    wbEmpty(XATP, 'Activation Point'),
    wbInteger(XAMC, 'Ammo Count', itU32),
    wbEmpty(XLKT, 'Linked Ref Transient'),
    wbFormIDCk(XLYR, 'Layer', [LAYR]),
    wbFormIDCk(XMSP, 'Material Swap', [MSWP]),
    wbFormIDCk(XRFG, 'Reference Group', [RFGP]),
    wbStruct(XRDO, 'Radio', [
      wbFloat('Frequency'),
      wbFloat('Min Weak Distance'),
      wbFloat('Max Weak Distance'),
      wbInteger('Flags', itU32, wbFlags(['Ignores Distance Checks'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(3, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(XBSD, 'Spline', [
      wbFloat('Slack'),
      wbFloat('Thickness'),
      wbVec3('Half Extents'),
      wbInteger('Wind - Detached End', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbUnused(0) // junk data?
    ]).SetOptionalFrom(3)
      .SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbStruct(XPDD, 'Projected Decal', [
      wbFloat('Width Scale'),
      wbFloat('Height Scale')
      // "Uses Box Primitive" checkbox does the following:
      // 1. "Rounds" above floats (probably due to floating point precision)  [DIRTY EDITS?]
      // 2. "Rounds" DATA\Position floats (probably due to floating point precision)  [DIRTY EDITS?]
      // 3. Creates an XPRM subrecord (this is the "Primitive" tab in the editor)
      // 4. Fills out Primitive data:
      //    4a. Primitive type: Box
      //    4b. Collision layer: XTRI subrecord = 15
      //    4c. Bounds (XYZ): 256.0, 215.0, 256.0
      //    4d. Color (RGB): 0, 128, 128
      //    4e. Unknown: 0.4
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCk(XSPC, 'Spawn Container', [REFR]),

    {--- Activate Parents ---}
    wbRStruct('Activate Parents', [
      wbInteger(XAPD, 'Parent Activate Only', itU8, wbBoolEnum).IncludeFlagOnValue(dfSummaryExcludeEmpty),
      wbRArrayS('Activate Parent Refs',
        wbStructSK(XAPR, [0], 'Activate Parent Ref', [
          wbFormIDCk('Reference', sigReferences),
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
    wbStruct(XLOC, 'Lock Data', [
      wbInteger('Level', itU8, wbEnum([], [
         0, 'None',
         1, 'Novice 1',
        25, 'Novice 25',
        50, 'Advanced',
        75, 'Expert',
       100, 'Master',
       253, 'Requires Terminal',
       251, 'Barred',
       252, 'Chained',
       254, 'Inaccessible',
       255, 'Requires Key'
      ])).IncludeFlag(dfSummaryNoName),
      wbUnused(3),
      wbFormIDCkNoReach('Key', [KEYM, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Flags', itU8, wbFlags(['', '', 'Leveled Lock'])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3),
      wbUnknown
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

    wbFormIDCk(XLRL, 'Location Reference', [LCRT, LCTN, NULL], False, cpBenignIfAdded),
    wbArray(XLRT, 'Location Ref Type', wbFormIDCk('Ref', [LCRT, NULL])).SetSummaryName('Location Ref Types'),
    wbEmpty(XIS2, 'Ignored by Sandbox'),

    {--- Ownership ---}
    wbOwnership,

    wbInteger(XCNT, 'Item Count', itS32),
    wbInteger(XHLT, 'Health %', itU32),

    wbXESP,
    wbRArray('Linked References', wbStruct(XLKR, 'Linked Reference', [
      wbFormIDCk('Keyword/Ref', [KYWD, PLYR, ACHR, REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFormIDCk('Ref', sigReferences)
    ]).SetOptionalFrom(1)
      .SetSummaryKeyOnValue([0, 1])
      .SetSummaryDelimiterOnValue(': ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)),

    wbRArray('Patrol', wbRStruct('Data', [
      wbFloat(XPRD, 'Idle Time', cpNormal, True),
      wbEmpty(XPPA, 'Patrol Script Marker', cpNormal, True),
      wbFormIDCk(INAM, 'Idle', [IDLE, NULL], False, cpNormal, True).IncludeFlag(dfSummaryExcludeNULL),
      wbPDTOs.IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([0, 2, 3])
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
        {0x04} '"Show All" Hidden',
        {0x08} 'Use Location Name'
      ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbFULLReq,
      wbStruct(TNAM, '', [
        wbInteger('Type', itU8, wbEnum([], [
          {Vv = Verified Vanilla}
          {No new map markers for Automatron or Workshop}
          0, 'Cave', {Vv}
          1, 'City', {Vv}
          2, 'Diamond City', {Vv}
          3, 'Encampment', {Vv}
          4, 'Factory / Industrial Site', {Vv}
          5, 'Gov''t Building / Monument', {Vv}
          6, 'Metro Station', {Vv}
          7, 'Military Base', {Vv}
          8, 'Natural Landmark', {Vv}
          9, 'Office / Civic Building', {Vv}
          10, 'Ruins - Town', {Vv}
          11, 'Ruins - Urban', {Vv}
          12, 'Sanctuary', {Vv}
          13, 'Settlement', {Vv}
          14, 'Sewer / Utility Tunnels', {Vv}
          15, 'Vault', {Vv}
          16, 'Airfield', {Vv}
          17, 'Bunker Hill', {Vv}
          18, 'Camper', {Vv}
          19, 'Car', {Vv}
          20, 'Church', {Vv}
          21, 'Country Club', {Vv}
          22, 'Custom House', {Vv}
          23, 'Drive-In', {Vv}
          24, 'Elevated Highway', {Vv}
          25, 'Faneuil Hall', {Vv}
          26, 'Farm', {Vv}
          27, 'Filling Station', {Vv}
          28, 'Forested', {Vv}
          29, 'Goodneighbor', {Vv}
          30, 'Graveyard', {Vv}
          31, 'Hospital', {Vv}
          32, 'Industrial Dome', {Vv}
          33, 'Industrial Stacks', {Vv}
          34, 'Institute', {Vv}
          35, 'Irish Pride', {Vv}
          36, 'Junkyard', {Vv}
          37, 'Observatory', {Vv}
          38, 'Pier', {Vv}
          39, 'Pond / Lake', {Vv}
          40, 'Quarry', {Vv}
          41, 'Radioactive Area', {Vv}
          42, 'Radio Tower', {Vv}
          43, 'Salem', {Vv}
          44, 'School', {Vv}
          45, 'Shipwreck', {Vv}
          46, 'Submarine', {Vv}
          47, 'Swan Pond', {Vv}
          48, 'Synth Head', {Vv}
          49, 'Town', {Vv}
          50, 'Brotherhood of Steel', {Vv}
          51, 'Brownstone Townhouse', {Vv}
          52, 'Bunker', {Vv}
          53, 'Castle', {Vv}
          54, 'Skyscraper', {Vv}
          55, 'Libertalia', {Vv}
          56, 'Low-Rise Building', {Vv}
          57, 'Minutemen', {Vv}
          58, 'Police Station', {Vv}
          59, 'Prydwen', {Vv}
          60, 'Railroad - Faction', {Vv}
          61, 'Railroad', {Vv}
          62, 'Satellite', {Vv}
          63, 'Sentinel', {Vv}
          64, 'USS Constitution', {Vv}
          65, 'Mechanist Lair', {Vv}
          66, 'Raider settlement', {Vv}
          67, 'Vassal settlement', {Vv}
          68, 'Potential Vassal settlement', {Vv}
          69, 'Bottling Plant', {Vv}
          70, 'Galactic', {Vv}
          71, 'HUB', {Vv}
          72, 'Kiddie Kingdom', {Vv}
          73, 'Monorail', {Vv}
          74, 'Rides', {Vv}
          75, 'Safari', {Vv}
          76, 'Wild West', {Vv}
          77, 'POI', {Vv}
          78, 'Disciples', {Vv}
          79, 'Operators', {Vv}
          80, 'Pack', {Vv}
          81, 'Custom 81',
          82, 'Custom 82',
          83, 'Custom 83',
          84, 'Custom 84',
          85, 'Custom 85',
          86, 'Custom 86',
          87, 'Custom 87',
          88, 'Custom 88',
          89, 'Custom 89',
          90, 'Custom 90',
          91, 'Custom 91',
          92, 'Custom 92',
          93, 'Custom 93',
          94, 'Custom 94',
          95, 'Custom 95',
          96, 'Custom 96',
          97, 'Custom 97',
          98, 'Custom 98',
          99, 'Custom 99'
        ])),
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
    wbFormIDCk(XATR, 'Attach Ref', [REFR, PGRE, PHZD, PMIS, PARW, PBAR, PBEA, PCON, PFLA, ACHR]),

    wbRArray('Spline Connection', wbStruct(XPLK, 'Link', [
      wbFormIDCk('Ref', [REFR, ACHR]),
      wbUnknown  // always 00 00 00 00 so far in DLCWorkshop03.esm
    ]).SetSummaryKeyOnValue([0])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetSummaryName('Connections'),

    wbRStruct('Power Grid', [
      wbInteger(XWPG, 'Count', itU32),
      wbRArray('Connections', wbStruct(XWPN, 'Connection', [
        wbFormIDCk('Node 1', [REFR, ACHR, NULL]),
        wbFormIDCk('Node 2', [REFR, ACHR, NULL]),
        wbFormIDCk('Line', [REFR, NULL]).IncludeFlag(dfSummaryExcludeNULL) // BNDS ref
      ]).SetSummaryKeyOnValue([0, 1, 2])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
    ]).SetSummaryKey([1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),

    wbVec3(XCVL,'Water Current Linear Velocity'),
    wbVec3(XCVR,'Water Current Rotational Velocity'),
    wbRArray('Water Current Data',
      wbRStruct('Current', [
        wbRUnion('', [
          wbFormIDCk(XCZR, 'Reference', sigReferences),
          wbFormIDCk(XCZC, 'Cell', [CELL])
        ]),
        wbUnknown(XCZA)
      ]).SetSummaryKey([0])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    ).SetSummaryName('Currents'),

    wbXSCL,
    wbXLOD, // not seen in FO4 vanilla files
    wbVec3PosRot(DATA).SetRequired,
    wbString(MNAM, 'Comments')
  ]).SetAddInfo(wbPlacedAddInfo)
    .SetUnordered
    .SetAfterLoad(wbREFRAfterLoad);

  RegisterRecordDef(REGN, 'Region',
    wbFlags(wbFlagsList([
      {0x00000040} 6, 'Border Region'
    ])), [
    wbEDID,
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
            7, 'Sound'
          ])
        ),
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
      wbICON,

      {--- Sound ---}
      wbFormIDCk(RDMO, 'Music', [MUSC]).SetDontShow(wbREGNSoundDontShow),
      wbRegionSounds,

      {--- Map ---}
      wbLString(RDMP, 'Map Name', 0, cpTranslate).SetDontShow(wbREGNMapDontShow),

      {followed by one of these: }

      {--- Objects ---}
      wbArray(RDOT, 'Objects', wbStruct('Object', [
        wbFormIDCk('Object', [TREE, FLOR, STAT, LTEX, MSTT, SCOL]).IncludeFlag(dfSummaryNoName),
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
        ]).SetToStr(wbVec3ToStr).IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse),
        wbByteArray('Unknown', 2),
        wbByteArray('Unknown', 4)
      ]).SetSummaryKey([0, 3, 4, 5, 6, 9, 7])
        .SetSummaryMemberPrefixSuffix(7, '{', '}')
        .IncludeFlag(dfSummaryMembersAsList)).SetDontShow(wbREGNObjectsDontShow),

      {--- Grass ---}
      wbArrayS(RDGS, 'Grasses', wbStructSK([0], 'Grass', [
        wbFormIDCk('Grass', [GRAS]),
        wbByteArray('Unknown',4)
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
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetDontShow(wbREGNWeatherDontShow),

      wbFloat(RLDM, 'LOD Display Distance Multiplier'),
      wbFloat(ANAM, 'Occlusion Accuracy Dist')
    ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
      .SetSummaryMemberPrefixSuffix(8, 'LOD Display Distance Multiplier ', '')
      .SetSummaryMemberPrefixSuffix(9, 'Occlusion Accuracy Dist ', '')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName))
  ]).SetSummaryKey([2, 3])
    .SetSummaryDelimiter(' ')
    .SetUnordered
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SOUN, 'Sound Marker', [
    wbEDID,
    wbObjectBounds,
    wbFormIDCk(SDSC, 'Sound Descriptor', [SNDR]).SetRequired,
    wbStruct(REPT, 'Repeat', [
      wbFloat('Min Time'),
      wbFloat('Max Time'),
      wbInteger('Stackable', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  wbSPIT := wbStruct(SPIT, 'Data', [
    wbInteger('Base Cost', itU32),
    wbInteger('Flags', itU32, wbFlags([
      {0x00000001} 'Manual Cost Calc',
      {0x00000002} 'Unknown 2',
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
      {0x00010000} 'Unknown 17',
      {0x00020000} 'PC Start Spell',
      {0x00040000} 'Instant Cast',
      {0x00080000} 'Area Effect Ignores LOS',
      {0x00100000} 'Ignore Resistance',
      {0x00200000} 'No Absorb/Reflect',
      {0x00400000} 'Unknown 23',
      {0x00800000} 'No Dual Cast Modification',
      {0x01000000} 'Unknown 25',
      {0x02000000} 'Unknown 26',
      {0x04000000} 'Unknown 27',
      {0x08000000} 'Unknown 28',
      {0x10000000} 'Unknown 29',
      {0x20000000} 'Unknown 30',
      {0x40000000} 'Unknown 31',
      {0x80000000} 'Unknown 32'
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger('Type', itU32, wbEnum([
      {0} 'Spell',
      {1} 'Disease',
      {2} 'Power',
      {3} 'Lesser Power',
      {4} 'Ability',
      {5} 'Poison',
      {6} 'Unknown 6',
      {7} 'Unknown 7',
      {8} 'Unknown 8',
      {9} 'Unknown 9',
     {10} 'Addiction',
     {11} 'Voice'
    ])).IncludeFlag(dfSummaryNoName),
    wbFloat('Charge Time'),
    wbInteger('Cast Type', itU32, wbCastEnum).IncludeFlag(dfSummaryNoName),
    wbInteger('Target Type', itU32, wbTargetEnum).IncludeFlag(dfSummaryNoName),
    wbFloat('Cast Duration'),
    wbFloat('Range'),
    wbFormIDCk('Casting Perk', [NULL, PERK]).IncludeFlag(dfSummaryExcludeNULL)
  ], cpNormal, True).SetSummaryKeyOnValue([2, 4, 5, 0, 3, 6, 7, 8, 1])
    .SetSummaryPrefixSuffixOnValue(1, '{', '}')
    .IncludeFlagOnValue(dfSummaryMembersAsList)
    .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse);

  RegisterRecordDef(SPEL, 'Spell', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbKeywords,
    wbETYP,
    wbDESCReq,
    wbSPIT,
    wbEffectsReq
  ]);

  {wbRecord(SCRL, 'Scroll', [
    wbEDID
  ]);}

  RegisterRecordDef(STAT, 'Static',
    wbFlags(wbFlagsList([
      2, 'Heading Marker',
      4, 'Non Occluder',
      6, 'Has Tree LOD', // Used in Fallout 4 ?
      7, 'Add-On LOD Object',
      9, 'Hidden From Local Map',
     10, 'Headtrack Marker',
     11, 'Used as Platform',
     13, 'Pack-In Use Only',
     15, 'Has Distant LOD',
     17, 'Uses HD LOD Texture',
     19, 'Has Currents',
     23, 'Is Marker',
     25, 'Obstacle',
     26, 'NavMesh - Filter',
     27, 'NavMesh - Bounding Box',
     28, 'Show In World Map (Sky Cell Only)',
     30, 'NavMesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFTYP,
    wbGenericModel,
    wbPRPS,
    wbFULL,
    wbStruct(DNAM, 'Direction Material', [
      wbFloat('Max Angle (30-120)').SetDefaultNativeValue(90),
      wbFormIDCk('Material', [MATO, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFloat('Leaf Amplitude').SetDefaultNativeValue(1),
      wbFloat('Leaf Frequency').SetDefaultNativeValue(1)
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired,
    wbNVNM,
    wbStruct(MNAM, 'Distant LOD', [ {>>> Contains null-terminated mesh FileName followed by random data up to 260 bytes <<<}
      wbStringForward('Level 0', 260),
      wbStringForward('Level 1', 260),
      wbStringForward('Level 2', 260),
      wbStringForward('Level 3', 260)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
  ]).SetSummaryKey([5])
    .SetUnordered
    .IncludeFlag(dfSummaryMembersNoName);  // unordered, NVNM can be before or after MNAM

  RegisterRecordDef(TES4, 'Main File Header',
    wbFlags(wbFlagsList([
      0,  'ESM',
      4,  'Optimized',
      7,  'Localized',
      9,  wb<string>.Iff(gcLightPlugins in Capabilities, 'ESL', ''),
      20, wb<string>.Iff(gcUpdatePlugins in Capabilities, 'Update', '')
    ], False), True), [
    wbHEDR,
    wbByteArray(OFST, 'Unknown', 0, cpIgnore),            // If possible then ignored by the runtime. Neither from the CK
    wbByteArray(DELE, 'Unknown', 0, cpIgnore),            // If possible then ignored by the runtime. Neither from the CK
    wbString(CNAM, 'Author', 0, cpTranslate, True),
    wbString(SNAM, 'Description', 0, cpTranslate),
    wbRArray('Master Files', wbRStruct('Master File', [
      wbStringForward(MAST, 'FileName', 0, cpNormal, True),
      // wbInteger(DATA, 'Filesize', itU64, nil, nil, cpIgnore, True)  // Should be set by CK but usually null
      wbByteArray(DATA, 'Unknown', 8, cpIgnore, True)
    ], [ONAM]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfInternalEditOnly, not DefineOptions.AllowMasterFilesEdit),
    wbArray(ONAM, 'Overridden Forms',                     // Valid in CK
      wbFormIDCk('Form', [ACHR,DIAL,DLBR,INFO,LAND,NAVM,PARW,PBAR,PBEA,PCON,PFLA,PGRE,PHZD,PMIS,REFR,SCEN])
    ).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
     .IncludeFlag(dfExcludeFromBuildRef),
    wbByteArray(SCRN, 'Screenshot'),                      // If possible then ignored by the runtime. Neither from the CK
    wbRArray('Transient Types (CK only)',
      wbStruct(TNAM, 'Transient Type', [
        wbInteger('Form Type', itU32,
          wbEnum([], [
          78,  'Dialogue Topic',
          126, 'Scene'
          ])),
        wbArray('References',
          wbFormIDCk('Reference', [DIAL, SCEN])
        ).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(0, '', ':')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfExcludeFromBuildRef).SetSummaryName('Transient Types'),
    wbInteger(INTV, 'Unknown', itU32),                    // Ignored by the runtime, 4 bytes loaded in CK
    wbByteArray(XEKD, 'Kept Deletions', 0, cpIgnore).SetDontShow(wbNeverShow).IncludeFlag(dfInternalEditOnly),
    wbInteger(INCC, 'Interior Cell Count', itU32).IncludeFlag(dfInNewRecord)
  ], cpNormal, True).SetUnordered;

  RegisterRecordDef(PLYR, 'Player Reference', [
    wbEDID,
    wbFormID(PLYR, 'Player', cpNormal, True).SetDefaultNativeValue($7)
  ]).IncludeFlag(dfInternalEditOnly);

  RegisterRecordDef(TREE, 'Tree',
    wbFlags(wbFlagsList([
      {0x00008000} 15, 'Has Distant LOD'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbGenericModel,
    wbFormIDCK(PFIG, 'Ingredient', sigBaseObjects),
    wbFormIDCK(SNAM, 'Harvest Sound', [SNDR, NULL]),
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
      wbFloat('Trunk Flexibility').SetDefaultEditValue('1.0'),
      wbFloat('Branch Flexibility').SetDefaultEditValue('1.0'),
      wbFloat('Trunk Amplitude'),
      wbFloat('Front Amplitude'),
      wbFloat('Back Amplitude'),
      wbFloat('Side Amplitude'),
      wbFloat('Front Frequency'),
      wbFloat('Back Frequency'),
      wbFloat('Side Frequency'),
      wbFloat('Leaf Flexibility'),
      wbFloat('Leaf Amplitude').SetDefaultEditValue('1.0'),
      wbFloat('Leaf Frequency').SetDefaultEditValue('1.0')
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(FLOR, 'Flora', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULLReq,
    wbGenericModel,
    wbDEST,
    wbKeywords,
    wbPRPS,
    wbByteColors(PNAM, 'Marker Color (Unused)'),
    wbATTX,
    wbLStringKC(RNAM, 'Activate Text Override', 0, cpTranslate),
    wbInteger(FNAM, 'Flags', itU16, wbFlags([
      'No Displacement',
      'Ignored by Sandbox',
      'Unknown 2', {Only used on DefaultProceduralWater [ACTI:00000019]}
      'Unknown 3', {Currently Unused}
      'Is a Radio',
      'Is a Lookat Trigger',
      'Unknown 6' {Currently Unused}
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(PFIG, 'Ingredient', [ALCH, AMMO, ARMO, BOOK, INGR, KEYM, LIGH, LVLI, MISC, NOTE, WEAP, NULL]),
    wbFormIDCK(SNAM, 'Harvest Sound', [SNDR]),
    wbStruct(PFPC, 'Ingredient Production', [
      wbInteger('Spring', itU8),
      wbInteger('Summer ', itU8),
      wbInteger('Fall', itU8),
      wbInteger('Winter', itU8)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(1, 'Summer ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  {wbRecord(SCPT, 'SCPT', [
    wbEDID
  ]);}


{>>> Start of new Fallout 4 Records <<<}

  RegisterRecordDef(AECH, 'Audio Effect Chain', [
    wbEDID,
    wbRArray('Effects',
      wbRStruct('Effect', [
        wbInteger(KNAM, 'Type', itU32, wbEnum([], [
          Int64($864804BE), 'BSOverdrive',
          Int64($EF575F7F), 'BSStateVariableFilter',
          Int64($18837B4F), 'BSDelayEffect'
        ])).SetDefaultNativeValue(Int64($864804BE))
           .SetAfterSet(wbAECHTypeAfterSet),
        wbStruct(DNAM, 'Data', [
          wbInteger('Enabled', itU32, wbBoolEnum),
          wbUnion('Value', wbAECHDataDecider, [
            wbStruct('Overdrive', [
              wbFloat('Input Gain'), // exponentially(?) normalized from 0..10 to -80..20
              wbFloat('Output Gain'), // exponentially(?) normalized from 0..10 to -80..20
              wbFloat('Upper Threshold'), // exponentially(?) normalized from 0..1 to -74..0
              wbFloat('Lower Threshold') // exponentially(?) normalized from 0..1 to -80..0
            ]).SetSummaryKey([0, 1, 2, 3])
              .IncludeFlag(dfSummaryMembersAsList),
            wbStruct('State Variable Filter', [
              wbFloat('Center Freq'),
              wbFloat('Q Value'),
              wbInteger('Filter Mode', itU32, wbEnum([
                'High Pass',
                'Low Pass',
                'Band Pass',
                'Notch'
              ]))
            ]).SetSummaryKey([0, 1, 2])
              .IncludeFlag(dfSummaryMembersAsList),
            wbStruct('Delay Effect', [
              wbFloat('Feedback %'),
              wbFloat('Wet Mix %'),
              wbInteger('Delay MS', itU32)
            ]).SetSummaryKey([0, 1, 2])
              .IncludeFlag(dfSummaryMembersAsList)
          ]).IncludeFlag(dfSummaryNoName)
        ]).SetSummaryKeyOnValue([0, 1])
          .SetSummaryMemberMaxDepthOnValue(0, 1)
          .IncludeFlagOnValue(dfSummaryMembersAsList)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '', ':')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    )
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(AMDL, 'Aim Model', [
    wbEDID,
    wbStruct(DNAM, 'Data', [
      wbFloat('Cone of Fire - Min Angle').SetDefaultEditValue('2.0'),
      wbFloat('Cone of Fire - Max Angle').SetDefaultEditValue('8.0'),
      wbFloat('Cone of Fire - Increase Per Shot').SetDefaultEditValue('0.3'),
      wbFloat('Cone of Fire - Decrease Per Sec').SetDefaultEditValue('60.0'),
      wbInteger('Cone of Fire - Decrease Delay MS', itU32).SetDefaultEditValue('2'),
      wbFloat('Cone of Fire - Sneak Mult').SetDefaultEditValue('0.8'),
      wbFloat('Recoil - Diminish Spring Force').SetDefaultEditValue('125.0'),
      wbFloat('Recoil - Diminish Sights Mult').SetDefaultEditValue('1.0'),
      wbFloat('Recoil - Max Per Shot').SetDefaultEditValue('2.0'),
      wbFloat('Recoil - Min Per Shot').SetDefaultEditValue('0.25'),
      wbFloat('Recoil - Hip Mult').SetDefaultEditValue('1.0'),
      wbInteger('Runaway - Recoil Shots', itU32).SetDefaultEditValue('10'),
      wbFloat('Recoil - Arc').SetDefaultEditValue('60.0'),
      wbFloat('Recoil - Arc Rotate'),
      wbFloat('Cone of Fire - Iron Sights Mult'),
      wbFloat('Stability - Base Stability').SetDefaultEditValue('1.0')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(AORU, 'Attraction Rule', [
    wbEDID,
    wbStruct(AOR2, 'Data', [
      wbFloat('Radius').SetDefaultEditValue('600'),
      wbFloat('Min Delay'),
      wbFloat('Max Delay').SetDefaultEditValue('30'),
      wbInteger('Requires Line of Sight', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbInteger('Combat Target', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbUnused(2)
    ], cpNormal, True).SetSummaryKeyOnValue([0, 1, 2, 3, 4])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
  ]);

  RegisterRecordDef(BNDS, 'Bendable Spline', [
    wbEDID,
    wbObjectBounds,
    wbStruct(DNAM, 'Data', [
      wbFloat('Default Number of Tiles').SetDefaultNativeValue(1),
      wbInteger('Default Number of Slices', itU16).SetDefaultNativeValue(4),
      wbInteger('Default Number of Tiles - Relative to Length', itU16, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
      wbFloatColors('Default Color'),
      wbFloat('Wind Settings - Sensibility'),
      wbFloat('Wind Settings - Flexibility')
    ]).SetSummaryKeyOnValue([0, 2, 1, 3, 4, 5])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
    wbFormIDCk(TNAM, 'Texture', [TXST])
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(CMPO, 'Component', [
    wbEDID,
    wbObjectBounds,
    wbFULL,
    wbCUSD,
    wbInteger(DATA, 'Auto Calc Value', itU32),
    wbFormIDCk(MNAM, 'Scrap Item', [MISC]),
    wbFormIDCk(GNAM, 'Mod Scrap Scalar', [GLOB])
  ]);

  RegisterRecordDef(DFOB, 'Default Object', [
    wbEDID,
    wbFormID(DATA, 'Object')
  ]).SetSummaryKey([1])
  .IncludeFlag(dfIndexEditorID)
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(DMGT, 'Damage Type', [
    wbEDID,
    // Before form version 78, it was an array of AVIF index, since then array of AVIF formID, coupled with a SPEL formID
    wbUnion(DNAM, 'Data', wbFormVersionDecider(78), [
      wbArray('Damage Types', wbInteger('Actor Value Index', itU32)),
      wbArray('Damage Types', wbStruct('Damage Type', [
        wbFormIDck('Actor Value', [AVIF, NULL]),
        wbFormIDck('Spell', [SPEL, NULL]).IncludeFlag(dfSummaryExcludeNULL)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse))
    ])
  ]);

  RegisterRecordDef(GDRY, 'God Rays', [
    wbEDID,
    wbStruct(DATA, 'Data', [
      wbFloatColors('Back Color'),
      wbFloatColors('Fwd Color'),
      wbFloat('Intensity').SetDefaultEditValue('1.0'),
      wbFloat('Air Color - Scale').SetDefaultEditValue('3.0'),
      wbFloat('Back Color - Scale').SetDefaultEditValue('2.0'),
      wbFloat('Fwd Color - Scale').SetDefaultEditValue('4.0'),
      wbFloat('Back Phase'),
      wbFloatColors('Air Color'),
      wbFloat('Fwd Phase').SetDefaultEditValue('0.75')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
  ]);

  RegisterRecordDef(INNR, 'Instance Naming Rules', [
    wbEDID,
    wbInteger(UNAM, 'Target', itU32, wbEnum([], [
        0, 'None',
      $1D, 'Armor',
      $2D, 'Actor',
      $2A, 'Furniture',
      $2B, 'Weapon'
    ])),
    wbRArray('Naming Rules',
      wbRStruct('Ruleset', [
        wbInteger(VNAM, 'Count', itU32, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),
        // should not be sorted
        wbRArray('Names',
          wbRStruct('Name', [
            wbLStringKC(WNAM, 'Text', 0, cpTranslate),
            wbKeywords,
            wbStruct(XNAM, 'Property', [
              wbFloat('Value'),
              wbInteger('Target', itU8, wbEnum([
                { 0} 'Enchantments',
                { 1} 'BashImpactDataSet',
                { 2} 'BlockMaterial',
                { 3} 'Keywords',
                { 4} 'Weight',
                { 5} 'Value',
                { 6} 'Rating',
                { 7} 'AddonIndex',
                { 8} 'BodyPart',
                { 9} 'DamageTypeValues',
                {10} 'ActorValues',
                {11} 'Health',
                {12} 'ColorRemappingIndex',
                {13} 'MaterialSwaps'
              ])),
              wbInteger('Op', itU8, wbEnum([
                {0} '>=',
                {1} '>',
                {2} '<=',
                {3} '<',
                {4} '='
              ]))
            ]).SetSummaryKeyOnValue([1, 2, 0])
              .SetSummaryDelimiterOnValue(' ')
              .IncludeFlagOnValue(dfSummaryMembersNoName)
              .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
            wbInteger(YNAM, 'Index', itU16)
          ]).SetSummaryKey([0, 1, 2, 3])
            .SetSummaryMemberPrefixSuffix(0, '"', '"')
            .SetSummaryMemberPrefixSuffix(1, 'if ', '')
            .SetSummaryMemberPrefixSuffix(2, '(', ')')
            .SetSummaryMemberPrefixSuffix(3, '[', ']')
            .SetSummaryDelimiter(' ')
            .IncludeFlag(dfSummaryMembersNoName)
        ).SetCountPath(VNAM)
      ]).SetSummaryKey([1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
    )
  ]).SetSummaryKey([1, 2])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(KSSM, 'Sound Keyword Mapping', [
    wbEDID,
    wbFormIDCk(DNAM, 'Primary Descriptor', [SNDR]),
    wbFormIDCk(ENAM, 'Exterior Tail', [SNDR]),
    wbFormIDCk(VNAM, 'VATS Descriptor', [SNDR]).IncludeFlag(dfSummaryExcludeNULL),
    wbFloat(TNAM, 'VATS Threshold'),
    wbRArray('Keywords', wbFormIDCk(KNAM, 'Keyword', [KYWD])).IncludeFlag(dfCollapsed, clpKeywords in DefineOptions.Collapse),
    wbRArrayS('Sounds', wbStructSK(RNAM, [0], 'Sound', [
      wbInteger('Reverb Class', itU32, wbReverbClassEnum),
      wbFormIDCk('Descriptor', [SNDR])
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(0, '', ':')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)).IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
  ]).SetSummaryKey([1, 3])
    .SetSummaryMemberPrefixSuffix(3, '(VATS ', ')')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LAYR, 'Layer', [
    wbEDID,
    wbFormIDCk(PNAM, 'Parent', [LAYR])
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(LENS, 'Lens Flare', [
    wbEDID,
    wbFloat(CNAM, 'Color Influence'),
    wbFloat(DNAM, 'Fade Distance Radius Scale').SetDefaultEditValue('1.0'),
    wbInteger(LFSP, 'Count', itU32, nil, cpBenign),
    wbRArrayS('Lens Flare Sprites',
      wbRStructSK([0], 'Flare', [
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
      ]).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(0, '"', '"')
        .SetSummaryMemberPrefixSuffix(2, '(', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).SetCountPath(LFSP)
  ]);

  {wbRecord(LSPR, 'LSPR', [
    wbEDID
  ]);

  wbRecord(MICN, 'MICN', [
    wbEDID
  ]);}

  RegisterRecordDef(MSWP, 'Material Swap',
    wbFlags(wbFlagsList([
      {0x00010000} 16, 'Custom Swap'
    ])), [
    wbEDID,
    wbString(FNAM, 'Tree Folder'), {First FNAM}
    wbRArrayS('Material Substitutions',
      wbRStructSK([0], 'Substitution', [
        wbString(BNAM, 'Original Material'),
        wbString(SNAM, 'Replacement Material'),
        wbString(FNAM, 'Tree Folder (obsolete)'), {Unused, will be moved up to First FNAM}
        wbFloat(CNAM, 'Color Remapping Index')
      ]).SetSummaryKey([0, 1, 3])
        .SetSummaryMemberPrefixSuffix(1, '-> ', '')
        .SetSummaryMemberPrefixSuffix(3, '(color remapping index ', ')')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
    )
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(NOCM, 'Navmesh Obstacle Manager', [
    wbEDID
      .SetDefaultEditValue('NavmeshObstacleCoverManager')
      .SetRequired
      .IncludeFlag(dfInternalEditOnly),
    wbRArray('Unknown',
      wbRStruct('Unknown', [
        wbRArray('Unknown',
          wbRStruct('Unknown', [
            wbInteger(INDX, 'Index', itU32),
            wbRArray('Unknown Datas', wbUnknown(DATA)),
            wbUnknown(INTV)
          ])),
        wbString(NAM1, 'Model')
      ]))
  ]);

  RegisterRecordDef(NOTE, 'Note', [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbYNAM,
    wbZNAM,
    wbInteger(DNAM, 'Type', itU8,
      wbEnum([
        'Sound',
        'Voice',
        'Program',
        'Terminal'
      ])
    ),
    wbStruct(DATA, 'Attributes', [// was DNAM before form version 65. Now holds value and weight
      wbInteger('Value', itU32),
      wbFloat('Weight')
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbUnion(SNAM, '', wbNoteTypeDecider, [
      wbUnused(4),
      wbFormIDCk('Sound', [SNDR]),
      wbFormIDCk('Scene', [SCEN]),
      wbFormIDCk('Terminal', [TERM])
    ]),
    wbString(PNAM, 'Program File')
  ]);

  RegisterRecordDef(OMOD, 'Object Modification',
    wbFlags(wbFlagsList([
      {0x00000008} 4, 'Legendary Mod',
      {0x00000040} 7, 'Mod Collection'
    ])), [
    wbEDID,
    wbFULL,
    wbDESC,
    wbGenericModel,
    wbStruct(DATA, 'Data', [
      wbInteger('Include Count', itU32, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),
      wbInteger('Property Count', itU32, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),
      wbInteger('Unknown Bool 1', itU8, wbBoolEnum),
      wbInteger('Unknown Bool 2', itU8, wbBoolEnum),
      wbInteger('Form Type', itU32, wbEnum([], [
        Sig2Int(ARMO), 'Armor',
        Sig2Int(NPC_), 'Non-player character',
        Sig2Int(WEAP), 'Weapon',
        Sig2Int(NONE), 'None'
      ])).IncludeFlag(dfSummaryNoName).SetDefaultEditValue('None'),
      wbInteger('Max Rank', itU8),
      wbInteger('Level Tier Scaled Offset', itU8),
      wbFormIDCk('Attach Point', [KYWD, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbArray('Attach Parent Slots', wbFormIDCk('Keyword', [KYWD, NULL]), -1).SetSummaryName('Slots'),
      // no way to change these in CK, legacy data leftover?
      wbArray('Items', wbStruct('Item', [
        wbByteArray('Value 1', 4),
        wbByteArray('Value 2', 4)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse), -1),
      // should not be sorted
      wbArray('Includes', wbStruct('Include', [
        wbFormIDCk('Mod', [OMOD]).IncludeFlag(dfSummaryNoName),
        wbInteger('Minimum Level', itU8),
        wbInteger('Optional', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty),
        wbInteger('Don''t Use All', itU8, wbBoolEnum).IncludeFlag(dfSummaryExcludeEmpty)
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)).SetCountPath('Include Count', True).IncludeFlag(dfSummaryNoName),
      wbObjectModProperties.IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKeyOnValue([4, 7, 5, 6, 8, 10, 11])
      .SetSummaryPrefixSuffixOnValue(8, 'Attach Parent ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbArray(MNAM, 'Target OMOD Keywords', wbFormIDCk('Keyword', [KYWD])).IncludeFlag(dfCollapsed, clpKeywords in DefineOptions.Collapse),
    wbArray(FNAM, 'Filter Keywords', wbFormIDCk('Keyword', [KYWD])).IncludeFlag(dfCollapsed, clpKeywords in DefineOptions.Collapse),
    wbFormIDCk(LNAM, 'Loose Mod', sigBaseObjects),
    wbInteger(NAM1, 'Priority', itU8),
    wbFLTR
  ]);

  RegisterRecordDef(OVIS, 'Object Visibility Manager', [
    wbEDID,
    wbRArray('Unknown',
      wbRStruct('Unknown', [
        wbFormIDCk(INDX, 'Object', [STAT]),
        wbStruct(DATA, 'Object Bounds', [
          wbFloat('X1'),
          wbFloat('Y1'),
          wbFloat('Z1'),
          wbFloat('X2'),
          wbFloat('Y2'),
          wbFloat('Z2')
        ])
        .SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5])
        .SetSummaryPrefixSuffixOnValue(0, '(', '')
        .SetSummaryPrefixSuffixOnValue(2, '', ')')
        .SetSummaryPrefixSuffixOnValue(3, '(', '')
        .SetSummaryPrefixSuffixOnValue(5, '', ')')
        .SetSummaryDelimiterOnValue(', ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    )
  ]);

  RegisterRecordDef(PKIN, 'Pack-In',
    wbFlags(wbFlagsList([
      {0x00000200}  9, 'Prefab'
    ])), [
    wbEDID,
    wbObjectBounds,
    wbFLTR,
    wbFormIDCk(CNAM, 'Cell', [CELL]),
    wbInteger(VNAM, 'Version', itU32)
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(RFGP, 'Reference Group', [
    wbEDID,
    wbString(NNAM, 'Name'),
    wbFormIDCk(RNAM, 'Reference', sigReferences).IncludeFlag(dfSummaryExcludeNULL),
    wbFormIDCk(PNAM, 'Pack-In', [PKIN])
  ]).SetSummaryKey([1, 2, 3])
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName);

  {wbRecord(RGDL, 'RGDL', [
    wbEDID
  ]);}

  RegisterRecordDef(SCCO, 'Scene Collection', [
    wbEDID,
    wbFormIDCk(QNAM, 'Quest', [QUST]),
    wbRArray('Scene Layout',
      wbRStruct('Scene', [
        wbFormIDCk(SNAM, 'Scene', [SCEN]),
        wbStruct(XNAM, 'Coordinates', [
          wbInteger('X', itS32),
          wbInteger('Y', itS32)
        ])
        .SetSummaryKeyOnValue([0, 1])
        .SetRequired
      ])
      .SetSummaryKey([0, 1])
      .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
    ).SetSummaryName('Scenes'),
    wbUnknown(VNAM, cpNormal, True),
    wbRArray('Original Coordinates?',
      wbStruct(XNAM, 'Coordinates', [
        wbInteger('X', itS32),
        wbInteger('Y', itS32)
      ])
      .SetSummaryKeyOnValue([0, 1])
      .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
    ).SetSummaryName('Positions'),
    wbUnknown(VNAM, cpNormal, True)
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  var wbStaticPart :=
    wbRStructSK([0], 'Part', [
      wbFormIDCk(ONAM, 'Static', [ACTI, ALCH, AMMO, BOOK, CONT, DOOR, FURN, MISC, MSTT, STAT, TERM, WEAP, FLOR]),
      wbStaticPartPlacements
    ], [], cpNormal, True).SetSummaryKey([0, 1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse);

  RegisterRecordDef(SCOL, 'Static Collection',
    wbFlags(wbFlagsList([
       4, 'Non Occluder',
       9, 'Hidden From Local Map',
     10, 'Loadscreen',
     11, 'Used as Platform',
     15, 'Has Distant LOD',
     25, 'Obstacle',
     26, 'Navmesh - Filter',
     27, 'Navmesh - Bounding Box',
     30, 'Navmesh - Ground'
    ])).SetFlagHasDontShow(26, wbFlagNavmeshFilterDontShow)
       .SetFlagHasDontShow(27, wbFlagNavmeshBoundingBoxDontShow)
       .SetFlagHasDontShow(30, wbFlagNavmeshGroundDontShow), [
    wbEDID,
    wbObjectBounds,
    wbPTRN,
    wbGenericModel,
    wbFULL,
    wbFLTR,
    wbRArrayS('Parts', wbStaticPart, cpNormal, True)
  ]).SetSummaryKey([3])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(SCSN, 'Audio Category Snapshot', [
    wbEDID,
    wbInteger(PNAM, 'Priority', itU16),
    wbRArray('Category Multipliers', wbStruct(CNAM, 'Category Multiplier', [
      wbFormIDCk('Category', [SNCT]),
      wbFloat('Multiplier')
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, 'x ', '')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse))
  ]).SetSummaryKey([2])
    .IncludeFlag(dfSummaryMembersNoName);

  {wbRecord(SKIL, 'SKIL', [
    wbEDID
  ]);}

  RegisterRecordDef(STAG, 'Animation Sound Tag Set', [
    wbEDID,
    wbRArray('Sounds', wbStruct(TNAM, 'Sound', [
      wbFormIDCk('Sound', [SNDR, NULL]),
      wbString('Action')
    ]).SetSummaryKeyOnValue([1, 0])
      .SetSummaryPrefixSuffixOnValue(1, '', ':')
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse))
  ]).SetSummaryKey([1])
    .IncludeFlag(dfSummaryMembersNoName);

  RegisterRecordDef(TERM, 'Terminal',
    wbFlags(wbFlagsList([
      {0x00000004}  4, 'Non Occluder',
      {0x00002000} 13, 'Pack-In Use Only',
      {0x00008000} 15, 'Has Distant LOD',
      {0x00010000} 16, 'Random Anim Start'
    ])), [
    wbEDID,
    wbVMADFragmentedPERK, // same fragments format as in PERK
    wbObjectBounds,
    wbPTRN,
    wbLStringKC(NAM0, 'Header Text'),
    wbLStringKC(WNAM, 'Welcome Text'),
    wbFULL,
    wbGenericModel,
    wbKeywords,
    wbPRPS,
    wbByteColors(PNAM, 'Marker Color (Unused)'),
    wbFormIDCk(SNAM, 'Looping Sound', [SNDR]),
    wbInteger(FNAM, 'Flags', itU16, wbFlags([
      'No Displacement',
      'Ignored by Sandbox',
      'Unknown 2',
      'Unknown 3',
      'Is a Radio',
      'Unknown 5',
      'Unknown 6' {Currently Unused}
    ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbInteger(COCT, 'Holds Holotape (Count)', itU32),
    wbRArray('Holotapes',
      wbStruct(CNTO, 'Holotape', [
        wbFormIDCk('Item', [NULL, NOTE]),
        wbInteger('Count', itS32).SetDefaultNativeValue(1)
      ]).SetSummaryKeyOnValue([1, 0])
        .SetSummaryPrefixSuffixOnValue(1, '', 'x')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse)
    ).SetCountPath(COCT),
    wbMNAMFurnitureMarker,
    wbByteArray(WBDT, 'Workbench Data (unused)', 0),
    wbString(XMRK, 'Marker Model'),
    wbSNAMMarkerParams,
    wbInteger(BSIZ, 'Count', itU32, nil, cpBenign),
    wbRArray('Body Text',
      wbRStruct('Item', [
        wbLStringKC(BTXT, 'Text', 0, cpTranslate),
        wbConditions
      ])
        .SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).SetCountPath(BSIZ).SetSummaryName('Text Blocks'),
    wbInteger(ISIZ, 'Count', itU32, nil, cpBenign),
    wbRArray('Menu Items',
      wbRStruct('Menu Item', [
        wbLStringKC(ITXT, 'Item Text', 0, cpTranslate),
        wbLStringKC(RNAM, 'Response Text', 0, cpTranslate),
        wbInteger(ANAM, 'Type', itU8, wbEnum([
          {0} 'Unknown 0',
          {1} 'Unknown 1',
          {2} 'Unknown 2',
          {3} 'Unknown 3',
          {4} 'Submenu - Terminal',
          {5} 'Submenu - Return to Top Level',
          {6} 'Submenu - Force Redraw',
          {7} 'Unknown 7',
          {8} 'Display Text',
          {9} 'Unknown 9',
         {10} 'Unknown 10',
         {11} 'Unknown 11',
         {12} 'Unknown 12',
         {13} 'Unknown 13',
         {14} 'Unknown 14',
         {15} 'Unknown 15',
         {16} 'Display Image'
        ]), cpNormal, True),
        wbInteger(ITID, 'Item ID', itU16),
        wbLStringKC(UNAM, 'Display Text', 0, cpTranslate),
        wbString(VNAM, 'Show Image'),
        wbFormIDCk(TNAM, 'Submenu', [TERM]),
        wbConditions
      ])
        .SetSummaryKey([3, 2, 0, 7])
        .SetSummaryMemberPrefixSuffix(3, '[', ']')
        .SetSummaryMemberPrefixSuffix(2, '[', ']')
        .SetSummaryMemberPrefixSuffix(7, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ).SetCountPath(ISIZ)
  ]);

  {wbRecord(TLOD, 'TLOD', [
    wbEDID
  ]);

  wbRecord(TOFT, 'TOFT', [
    wbEDID
  ]);}

  RegisterRecordDef(TRNS, 'Transform',
    wbFlags(wbFlagsList([
      {0x00008000} 16, 'Around Origin'
    ])), [
    wbEDID,
    wbStruct(DATA, 'Data', [
      wbVec3PosRot.IncludeFlag(dfSummaryNoName),
      wbFloat('Scale').SetDefaultEditValue('1.0'),
      wbFloat('Zoom Min').SetDefaultEditValue('-1.0'),
      wbFloat('Zoom Max').SetDefaultEditValue('1.0')
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]);

  RegisterRecordDef(WATR, 'Water', [
    wbEDID,
    wbFULL,
    wbInteger(ANAM, 'Opacity (unused)', itU8),
    wbInteger(FNAM, 'Flags', itU8, wbFlags([
      {0x01} 'Dangerous',
      {0x02} 'Unknown 1',
      {0x04} 'Directional Sound'
    ]), cpNormal, True).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
    wbFormIDCk(TNAM, 'Material (unused)', [MATT]),
    wbFormIDCk(SNAM, 'Open Sound', [SNDR, NULL]),
    wbFormIDCk(XNAM, 'Consume Spell', [SPEL]),
    wbFormIDCk(YNAM, 'Contact Spell', [SPEL]),
    wbFormIDCk(INAM, 'Image Space', [IMGS]),
    wbByteArray(DATA, 'Unused', 0),
    wbStruct(DNAM, 'Visual Data', [
      wbStruct('Fog Properties', [
        wbFloat('Depth Amount').SetDefaultEditValue('8192.0'),
        wbByteColors('Shallow Color'),
        wbByteColors('Deep Color'),
        wbFloat('Color Shallow Range').SetDefaultEditValue('0.6'),
        wbFloat('Color Deep Range').SetDefaultEditValue('0.3'),
        wbFloat('Shallow Alpha'),
        wbFloat('Deep Alpha').SetDefaultEditValue('1.0'),
        wbFloat('Alpha Shallow Range').SetDefaultEditValue('1.0'),
        wbFloat('Alpha Deep Range').SetDefaultEditValue('0.5'),
        wbByteColors('Underwater Color'),
        wbFloat('Underwater Fog Amount').SetDefaultEditValue('1.0'),
        wbFloat('Underwater Near Fog'),
        wbFloat('Underwater Far Fog').SetDefaultEditValue('1000.0')
      ]).SetSummaryKey([0, 1, 2, 9, 10, 11, 12])
        .IncludeFlag(dfSummaryMembersAsList),
      wbStruct('Physical Properties', [
        wbFloat('Normal Magnitude').SetDefaultEditValue('0.5'),
        wbFloat('Shallow Normal Falloff').SetDefaultEditValue('1.0'),
        wbFloat('Deep Normal Falloff').SetDefaultEditValue('0.75'),
        wbFloat('Reflectivity Amount').SetDefaultEditValue('0.5'),
        wbFloat('Fresnel Amount').SetDefaultEditValue('0.025'),
        wbFloat('Surface Effect Falloff').SetDefaultEditValue('0.9'),
        wbStruct('Displacement Simulator', [
          wbFloat('Force').SetDefaultEditValue('0.4'),
          wbFloat('Velocity').SetDefaultEditValue('0.6'),
          wbFloat('Falloff').SetDefaultEditValue('0.985'),
          wbFloat('Dampener').SetDefaultEditValue('10.0'),
          wbFloat('Starting Size').SetDefaultEditValue('0.05')
        ]).SetSummaryKey([0, 1, 2, 3, 4])
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        wbByteColors('Reflection Color')
      ]).SetSummaryKey([7, 0, 3, 4, 5])
        .IncludeFlag(dfSummaryMembersAsList),
      wbStruct('Specular Properties', [
        wbFloat('Sun Specular Power').SetDefaultEditValue('50.0'),
        wbFloat('Sun Specular Magnitude').SetDefaultEditValue('1.0'),
        wbFloat('Sun Sparkle Power').SetDefaultEditValue('1.0'),
        wbFloat('Sun Sparkle Magnitude').SetDefaultEditValue('1.0'),
        wbFloat('Interior Specular Radius').SetDefaultEditValue('100000.0'),
        wbFloat('Interior Specular Brightness').SetDefaultEditValue('1.0'),
        wbFloat('Interior Specular Power').SetDefaultEditValue('100.0')
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Noise Properties', [
        wbFloat('Layer 1 - Wind Direction'),
        wbFloat('Layer 2 - Wind Direction'),
        wbFloat('Layer 3 - Wind Direction'),
        wbFloat('Layer 1 - Wind Speed'),
        wbFloat('Layer 2 - Wind Speed'),
        wbFloat('Layer 3 - Wind Speed'),
        wbFloat('Layer 1 - Amplitude Scale'),
        wbFloat('Layer 2 - Amplitude Scale'),
        wbFloat('Layer 3 - Amplitude Scale'),
        wbFloat('Layer 1 - UV Scale').SetDefaultEditValue('100.0'),
        wbFloat('Layer 2 - UV Scale').SetDefaultEditValue('100.0'),
        wbFloat('Layer 3 - UV Scale').SetDefaultEditValue('100.0'),
        wbFloat('Layer 1 - Noise Falloff').SetDefaultEditValue('300.0'),
        wbFloat('Layer 2 - Noise Falloff').SetDefaultEditValue('300.0'),
        wbFloat('Layer 3 - Noise Falloff').SetDefaultEditValue('300.0')
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14])
        .SetSummaryMemberPrefixSuffix(0, 'Wind Direction ', '')
        .SetSummaryMemberPrefixSuffix(1, '/', '')
        .SetSummaryMemberPrefixSuffix(2, '/', '')
        .SetSummaryMemberPrefixSuffix(3, ', Wind Speed ', '')
        .SetSummaryMemberPrefixSuffix(4, '/', '')
        .SetSummaryMemberPrefixSuffix(5, '/', '')
        .SetSummaryMemberPrefixSuffix(6, ', Amplitude Scale ', '')
        .SetSummaryMemberPrefixSuffix(7, '/', '')
        .SetSummaryMemberPrefixSuffix(8, '/', '')
        .SetSummaryMemberPrefixSuffix(9, ', UV Scale ', '')
        .SetSummaryMemberPrefixSuffix(10, '/', '')
        .SetSummaryMemberPrefixSuffix(11, '/', '')
        .SetSummaryMemberPrefixSuffix(12, ', Noise Falloff ', '')
        .SetSummaryMemberPrefixSuffix(13, '/', '')
        .SetSummaryMemberPrefixSuffix(14, '/', '')
        .SetSummaryDelimiter('')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Silt Properties', [
        wbFloat('Silt Amount'),
        wbByteColors('Light Color'),
        wbByteColors('Dark Color')
      ]).SetSummaryKey([0, 1, 2])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbInteger('Screen Space Reflections', itU8, wbBoolEnum).SetDefaultEditValue('True')
    ]).SetOptionalFrom(4)
      .SetSummaryKeyOnValue([0])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetRequired,
    wbByteArray(GNAM, 'Unused', 0),
    wbVec3(NAM0, 'Linear Velocity'),
    wbVec3(NAM1, 'Angular Velocity'),
    wbString(NAM2, 'Layer 1 Noise Texture'),
    wbString(NAM3, 'Layer 2 Noise Texture'),
    wbString(NAM4, 'Layer 3 Noise Texture')
  ]);

  RegisterRecordDef(WEAP, 'Weapon',
    wbFlags(wbFlagsList([
      {0x00000004}  2, 'Non-Playable',
      {0x20000000} 30, 'High-Res 1st Person Only'
    ])), [
    wbEDID,
    wbVMAD,
    wbObjectBounds,
    wbPTRN,
    wbSTCP,
    wbFULL,
    wbGenericModel,
    wbICON,
    wbMICO,
    wbEnchantment(True),
    wbDEST,
    wbETYP,
    wbFormIDCk(BIDS, 'Block Bash Impact Data Set', [IPDS, NULL]),
    wbFormIDCk(BAMT, 'Alternate Block Material', [MATT, NULL]),
    wbYNAM,
    wbZNAM,
    wbKeywords,
    wbDESC,
    wbFormIDCk(INRD, 'Instance Naming', [INNR]),
    wbAPPR,
    wbObjectTemplate,
    wbFormIDCk(NNAM, 'Embedded Weapon Mod', [OMOD]),
    wbRStruct('1st Person Model', [
      wbString(MOD4, 'Model FileName'),
      wbModelInfo(MO4T),
      wbMO4S,
      wbMO4C,
      wbMO4F
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbStruct(DNAM, 'Data', [
      wbFormIDCk('Ammo', [AMMO, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbFloat('Speed'),
      wbFloat('Reload Speed'),
      wbFloat('Reach'),
      wbFloat('Min Range'),
      wbFloat('Max Range'),
      wbFloat('Attack Delay'),
      wbFloat('Unused'),
      wbFloat('Damage - OutOfRange Mult').SetDefaultEditValue('0.5'),
      wbInteger('On Hit', itU32, wbHitBehaviourEnum),
      wbFormIDCk('Skill', [AVIF, NULL]),
      wbFormIDCk('Resist', [AVIF, NULL]),
      wbInteger('Flags', itU32, wbFlags([
        {0x00000001} 'Player Only',
        {0x00000002} 'NPCs Use Ammo',
        {0x00000004} 'No Jam After Reload',
        {0x00000008} 'Charging Reload',
        {0x00000010} 'Minor Crime',
        {0x00000020} 'Fixed Range',
        {0x00000040} 'Not Used In Normal Combat',
        {0x00000080} 'Unknown 8',
        {0x00000100} 'Crit Effect - on Death',
        {0x00000200} 'Charging Attack',
        {0x00000400} 'Unknown 11',
        {0x00000800} 'Hold Input To Power',
        {0x00001000} 'Non Hostile',
        {0x00002000} 'Bound Weapon',
        {0x00004000} 'Ignores Normal Weapon Resistance',
        {0x00008000} 'Automatic',
        {0x00010000} 'Repeatable Single Fire',
        {0x00020000} 'Can''t Drop',
        {0x00040000} 'Hide Backpack',
        {0x00080000} 'Embedded Weapon',
        {0x00100000} 'Not Playable',
        {0x00200000} 'Has Scope',
        {0x00400000} 'Bolt Action',
        {0x00800000} 'Secondary Weapon',
        {0x01000000} 'Disable Shells',
        {0x02000000} 'Unknown 26',
        {0x04000000} 'Unknown 27',
        {0x08000000} 'Unknown 28',
        {0x10000000} 'Unknown 29',
        {0x20000000} 'Unknown 30',
        {0x40000000} 'Unknown 31',
        {0x80000000} 'Unknown 32'
      ])).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbInteger('Capacity', itU16),
      wbInteger('Animation Type', itU8, wbWeaponAnimTypeEnum).IncludeFlag(dfSummaryNoName),
      wbFloat('Damage - Secondary'),
      wbFloat('Weight'),
      wbInteger('Value', itU32),
      wbInteger('Damage - Base', itU16),
      wbInteger('Sound Level', itU32, wbSoundLevelEnum),
      wbFormIDCk('Sound - Attack', [SNDR, NULL]),
      wbFormIDCk('Sound - Attack 2D', [SNDR, NULL]),
      wbFormIDCk('Sound - Attack Loop', [SNDR, NULL]),
      wbFormIDCk('Sound - Attack Fail', [SNDR, NULL]),
      wbFormIDCk('Sound - Idle', [SNDR, NULL]),
      wbFormIDCk('Sound - Equip Sound', [SNDR, NULL]),
      wbFormIDCk('Sound - UnEquip Sound', [SNDR, NULL]),
      wbFormIDCk('Sound - Fast Equip Sound', [SNDR, NULL]),
      wbInteger('Accuracy Bonus', itU8),
      wbFloat('Animation Attack Seconds').SetDefaultEditValue('0.3'),
      wbByteArray('Unknown', 2),
      wbFloat('Action Point Cost').SetDefaultEditValue('20.0'),
      wbFloat('Full Power Seconds'),
      wbFloat('Min Power Per Shot'),
      wbInteger('Stagger', itU32, wbStaggerEnum),
      wbByteArray('Unknown', 4)
    ]).SetSummaryKeyOnValue([14, 18, 15, 0, 13, 1, 3, 4, 5, 31, 17, 16, 12])
      .SetSummaryPrefixSuffixOnValue(12, '{', '}')
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(FNAM, '', [
      wbFloat('Animation Fire Seconds'),
      wbFloat('Rumble - Left Motor Strength').SetDefaultEditValue('0.5'),
      wbFloat('Rumble - Right Motor Strength').SetDefaultEditValue('1.0'),
      wbFloat('Rumble - Duration').SetDefaultEditValue('0.33'),
      wbFloat('Animation Reload Seconds'),
      wbByteArray('Bolt Anim Seconds', 4),
      wbFloat('Sighted Transition Seconds').SetDefaultEditValue('0.25'),
      wbInteger('# Projectiles', itU8).SetDefaultEditValue('1'),
      wbFormIDCk('Override Projectile', [PROJ, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbInteger('Pattern', itU32, wbEnum([
        'Constant',
        'Square',
        'Triangle',
        'Sawtooth'
      ])),
      wbInteger('Rumble - Peroid (ms)', itU32)
    ]).SetSummaryKeyOnValue([7, 8, 9, 0, 4, 6])
      .IncludeFlagOnValue(dfSummaryMembersAsList),
    wbStruct(CRDT, 'Critical Data', [
      wbFloat('Crit Damage Mult').SetDefaultEditValue('2.0'),
      wbFloat('Crit Charge Bonus'),
      wbFormIDCk('Crit Effect', [SPEL, NULL]).IncludeFlag(dfSummaryExcludeNULL)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse),
    wbFormIDCk(INAM, 'Impact Data Set', [IPDS]),
    wbFormIDCk(LNAM, 'NPC Add Ammo List', [LVLI]),
    wbFormIDCk(WAMD, 'Aim Model', [AMDL]),
    wbFormIDCk(WZMD, 'Zoom', [ZOOM]),
    wbFormIDCk(CNAM, 'Template', [WEAP]),
    wbDamageTypeArray('Damage Type'),
    wbFLTR,
    wbInteger(MASE, 'Melee Speed', itU32, wbEnum([
      'Very Slow',
      'Slow',
      'Medium',
      'Fast',
      'Very Fast'
    ]))
  ]);

  RegisterRecordDef(WTHR, 'Weather',
    wbFlags(wbFlagsList([
      9, 'Unknown 9'
    ])), [
    wbEDID,
    wbWeatherCloudTextures,
    wbInteger(LNAM, 'Max Cloud Layers', itU32)
      .SetDefaultNativeValue(16)
      .SetRequired,
    wbFormIDCK(MNAM, 'Precipitation Type', [SPGD, NULL])
      .SetRequired,
    wbFormIDCK(NNAM, 'Visual Effect', [RFCT, NULL])
      .SetRequired,
    wbWeatherCloudSpeed,
    wbWeatherCloudColors,
    wbWeatherCloudAlphas,
    wbWeatherColors,
    wbArray(NAM4, 'Unknown',
      wbFloat('Unknown')
        .SetDefaultNativeValue(1),
    32).IncludeFlag(dfNotAlignable)
       .SetRequired,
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
      wbInteger('Thunder/Lightning - Frequency', itU8)
        .SetDefaultNativeValue(255),
      wbInteger('Flags', itU8,
        wbFlags(wbSparseFlags([
          0, 'Weather - Pleasant',
          1, 'Weather - Cloudy',
          2, 'Weather - Rainy',
          3, 'Weather - Snow',
          4, 'Aurora - Always Visible',
          5, 'Aurora - Follows Sun Position',
          6, 'Rain Occlusion',
          7, 'HUD Rain Effects'
        ], False, 8))
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbWeatherLightningColor,
      wbInteger('Visual Effect - Begin', itU8), // scaled 0..1
      wbInteger('Visual Effect - End', itU8), // scaled 0..1
      wbInteger('Wind Direction', itU8), // scaled 0..360
      wbInteger('Wind Direction Range', itU8), // scaled 0..180
      wbFromVersion(119, wbInteger('Wind Turbulance', itU8))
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
    wbWeatherGodRays
      .SetRequired,
    wbWeatherDirectionalLighting,
    wbRStruct('Aurora', [
      wbGenericModel
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse),
    wbFormIDCk(GNAM, 'Sun Glare Lens Flare', [LENS]),
    wbWeatherMagic,
    wbFloat(VNAM, 'Volatility Mult')
      .SetDefaultNativeValue(1)
      .SetRequired, //Form Version 126+
    wbFloat(WNAM, 'Visibility Mult')
      .SetDefaultNativeValue(1)
      .SetRequired  //Form Version 126+
  ]).SetSummaryKey([11])
    .IncludeFlag(dfSummaryMembersNoName);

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
    wbFormIDCk(XEZN, 'Encounter Zone', [ECZN, NULL]),
    wbFormIDCk(XLCN, 'Location', [LCTN, NULL]),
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
    wbString(XWEM, 'Water Environment Map'),
    wbString(TNAM, 'HD LOD Diffuse Texture'),
    wbString(UNAM, 'HD LOD Normal Texture'),
    wbWorldLevelData,
    wbWorldOffsetData,
    wbWorldCellSizeData
  ]).SetAfterLoad(wbWorldAfterLoad)
    .SetAfterSet(wbWorldAfterSet);

  RegisterRecordDef(ZOOM, 'Zoom', [
    wbEDID,
    wbStruct(GNAM, 'Data', [
      wbFloat('FOV Mult')
        .SetDefaultNativeValue(1),
      wbInteger('Overlay', itU32, wbZoomOverlayEnum),
      wbFormIDCk('Imagespace Modifier', [IMAD, NULL]).IncludeFlag(dfSummaryExcludeNULL),
      wbVec3('Camera Offset')
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired
  ]);

   AddGroupOrder(GMST);
   AddGroupOrder(KYWD);
   AddGroupOrder(LCRT);
   AddGroupOrder(AACT);
   AddGroupOrder(TRNS);
   AddGroupOrder(CMPO);
   AddGroupOrder(TXST);
   //wbAddGroupOrder(MICN);
   AddGroupOrder(GLOB);
   AddGroupOrder(DMGT);
   AddGroupOrder(CLAS);
   AddGroupOrder(FACT);
   AddGroupOrder(HDPT);
   AddGroupOrder(EYES);
   AddGroupOrder(RACE);
   AddGroupOrder(SOUN);
   AddGroupOrder(ASPC);
   //wbAddGroupOrder(SKIL);
   AddGroupOrder(MGEF);
   //wbAddGroupOrder(SCPT);
   AddGroupOrder(LTEX);
   AddGroupOrder(ENCH);
   AddGroupOrder(SPEL);
   //wbAddGroupOrder(SCRL);
   AddGroupOrder(ACTI);
   AddGroupOrder(TACT);
   AddGroupOrder(ARMO);
   AddGroupOrder(BOOK);
   AddGroupOrder(CONT);
   AddGroupOrder(DOOR);
   AddGroupOrder(INGR);
   AddGroupOrder(LIGH);
   AddGroupOrder(MISC);
   AddGroupOrder(STAT);
   AddGroupOrder(SCOL);
   AddGroupOrder(MSTT);
   AddGroupOrder(GRAS);
   AddGroupOrder(TREE);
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
   AddGroupOrder(NOTE);
   AddGroupOrder(PROJ);
   AddGroupOrder(HAZD);
   AddGroupOrder(BNDS);
   //wbAddGroupOrder(SLGM);
   AddGroupOrder(TERM);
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
   //wbAddGroupOrder(DIAL);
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
   //wbAddGroupOrder(RGDL);
   AddGroupOrder(DOBJ);
   AddGroupOrder(DFOB);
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
   //wbAddGroupOrder(WOOP);
   //wbAddGroupOrder(SHOU);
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
   AddGroupOrder(PKIN);
   AddGroupOrder(RFGP);
   AddGroupOrder(AMDL);
   AddGroupOrder(LAYR);
   AddGroupOrder(COBJ);
   AddGroupOrder(OMOD);
   AddGroupOrder(MSWP);
   AddGroupOrder(ZOOM);
   AddGroupOrder(INNR);
   AddGroupOrder(KSSM);
   AddGroupOrder(AECH);
   AddGroupOrder(SCCO);
   AddGroupOrder(AORU);
   AddGroupOrder(SCSN);
   AddGroupOrder(STAG);
   AddGroupOrder(NOCM);
   AddGroupOrder(LENS);
   //wbAddGroupOrder(LSPR);
   AddGroupOrder(GDRY);
   AddGroupOrder(OVIS);
  gdNexusModsUrl := 'https://www.nexusmods.com/fallout4/mods/2737';
  {if wbToolMode = tmLODgen then
    wbNexusModsUrl := '';}
  gdOfficialDLC := ['DLCRobot.esm', 'DLCworkshop01.esm', 'DLCCoast.esm', 'DLCworkshop02.esm',
    'DLCworkshop03.esm', 'DLCNukaWorld.esm', 'DLCUltraHighResolution.esm'];
  if GameMode = gmFO4VR then begin
    // new VR esm is loaded after DLCs
    gdOfficialDLC := OfficialDLC + ['Fallout4_VR.esm'];
  end else
    gdCreationClubContentFileName := 'Fallout4.ccc';
  if GameMode = gmFO4VR then
    gdHEDRVersion := 0.95
  else begin
    gdHEDRVersion := 1.0;
    gdHEDRNextObjectID := 1;
  end;
  gdDefaultFormVersion := 131;
  gdQuestFlagsSignature := 'DNAM';
  gdDefaultLandTexture := 'LCWDefault01Grass01';
  if GameMode = gmFO4 then begin
    gdHardcodedRangeAdmitted := True;
    gdHardcodedRangeMinVersion := 1.0;
  end;
end;

initialization
  wbRegisterGameDef([gmFO4, gmFO4VR], TwbGameDefFO4);
end.
