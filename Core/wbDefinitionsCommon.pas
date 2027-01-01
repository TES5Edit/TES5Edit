{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbDefinitionsCommon;

{$I wbDefines.inc}

interface

uses
  JsonDataObjects,

  wbInterface;

type
  TwbVarRecs = TArray<TVarRec>;

  TwbReadAs = reference to function(aInt: Int64): Int64;

  TwbGameDefCommon = class(TwbGameDef)
  protected
    {>>> Vec3 Defs <<<} //12
    function wbVec3Int(const aName   : string = 'Unknown';
                       const aPrefix : string = '')
                                     : IwbValueDef;

    function wbVec3(const aName   : string = 'Unknown';
                    const aPrefix : string = '')
                                  : IwbValueDef; overload;

    function wbVec3(const aSignature : TwbSignature;
                    const aName      : string = 'Unknown';
                    const aPrefix    : string = '')
                                     : IwbRecordMemberDef; overload;

    function wbVec3Pos(const aName   : string = 'Position';
                       const aPrefix : string = 'Pos')
                                     : IwbValueDef; overload;

    function wbVec3Pos(const aSignature : TwbSignature;
                       const aName      : string = 'Position';
                       const aPrefix    : string = 'Pos')
                                        : IwbRecordMemberDef; overload;

    function wbVec3Rot(const aName   : string = 'Rotation';
                       const aPrefix : string = 'Rot')
                                     : IwbValueDef; overload;

    function wbVec3Rot(const aSignature : TwbSignature;
                       const aName      : string = 'Rotation';
                       const aPrefix    : string = 'Rot')
                                        : IwbRecordMemberDef; overload;

    function wbVec3PosRot(const aCombinedName : string = 'Position/Rotation';
                          const aPosName      : string = 'Position';
                          const aRotName      : string = 'Rotation';
                          const aPosPrefix    : string = 'Pos';
                          const aRotPrefix    : string = 'Rot')
                                              : IwbValueDef; overload;

    function wbVec3PosRot(const aSignature    : TwbSignature;
                          const aCombinedName : string = 'Position/Rotation';
                          const aPosName      : string = 'Position';
                          const aRotName      : string = 'Rotation';
                          const aPosPrefix    : string = 'Pos';
                          const aRotPrefix    : string = 'Rot')
                                              : IwbRecordMemberDef; overload;

    function wbVec3PosRotDegrees(const aCombinedName : string = 'Position/Rotation';
                                 const aPosName      : string = 'Position';
                                 const aRotName      : string = 'Rotation';
                                 const aPosPrefix    : string = 'Pos';
                                 const aRotPrefix    : string = 'Rot')
                                                     : IwbValueDef; overload;

    function wbVec3PosRotDegrees(const aSignature    : TwbSignature;
                                 const aCombinedName : string = 'Position/Rotation';
                                 const aPosName      : string = 'Position';
                                 const aRotName      : string = 'Rotation';
                                 const aPosPrefix    : string = 'Pos';
                                 const aRotPrefix    : string = 'Rot')
                                                     : IwbRecordMemberDef; overload;

    function wbSizePosRot(const aSignature : TwbSignature;
                          const aName      : string;
                          const aPriority  : TwbConflictPriority = cpNormal)
                                           : IwbSubRecordDef; overload;

    {>>> Color Defs <<<} //15
    function wbAmbientColors(const aSignature : TwbSignature;
                             const aName      : string = 'Directional Ambient Lighting Colors')
                                              : IwbSubRecordDef; overload;

    function wbAmbientColors(const aName : string = 'Directional Ambient Lighting Colors')
                                         : IwbStructDef; overload;

    function wbByteColors(const aSignature : TwbSignature;
                          const aName      : string = 'Color';
                          const aDefaultR  : Byte = 0;
                          const aDefaultG  : Byte = 0;
                          const aDefaultB  : Byte = 0)
                                           : IwbRecordMemberDef; overload;

    function wbByteColors(const aName     : string = 'Color';
                          const aDefaultR : Byte = 0;
                          const aDefaultG : Byte = 0;
                          const aDefaultB : Byte = 0)
                                          : IwbValueDef; overload;

    function wbByteABGR(const aSignature : TwbSignature;
                        const aName      : string = 'Color';
                        const aDefaultA  : Byte = 0;
                        const aDefaultB  : Byte = 0;
                        const aDefaultG  : Byte = 0;
                        const aDefaultR  : Byte = 0)
                                         : IwbRecordMemberDef; overload;

    function wbByteABGR(const aName     : string = 'Color';
                        const aDefaultA : Byte = 0;
                        const aDefaultB : Byte = 0;
                        const aDefaultG : Byte = 0;
                        const aDefaultR : Byte = 0)
                                        : IwbValueDef; overload;

    function wbByteRGBA(const aSignature : TwbSignature;
                        const aName      : string = 'Color';
                        const aDefaultR  : Byte = 0;
                        const aDefaultG  : Byte = 0;
                        const aDefaultB  : Byte = 0;
                        const aDefaultA  : Byte = 0)
                                         : IwbRecordMemberDef; overload;

    function wbByteRGBA(const aName     : string = 'Color';
                        const aDefaultR : Byte = 0;
                        const aDefaultG : Byte = 0;
                        const aDefaultB : Byte = 0;
                        const aDefaultA : Byte = 0)
                                        : IwbValueDef; overload;

    function wbByteBGRA(const aSignature : TwbSignature;
                        const aName      : string = 'Color';
                        const aDefaultB  : Byte = 0;
                        const aDefaultG  : Byte = 0;
                        const aDefaultR  : Byte = 0;
                        const aDefaultA  : Byte = 0)
                                         : IwbRecordMemberDef; overload;

    function wbByteBGRA(const aName     : string = 'Color';
                        const aDefaultB : Byte = 0;
                        const aDefaultG : Byte = 0;
                        const aDefaultR : Byte = 0;
                        const aDefaultA : Byte = 0)
                                        : IwbValueDef; overload;

    function wbFloatColors(const aSignature : TwbSignature;
                           const aName      : string = 'Color';
                           const aDefaultR  : Single = 0;
                           const aDefaultG  : Single = 0;
                           const aDefaultB  : Single = 0)
                                            : IwbRecordMemberDef; overload;

    function wbFloatColors(const aName     : string = 'Color';
                           const aDefaultR : Single = 0;
                           const aDefaultG : Single = 0;
                           const aDefaultB : Single = 0)
                                           : IwbValueDef; overload;

    function wbRFloatColors(const aName     : string = 'Color';
                            const aSigs     : TwbSignatures = [];
                            const aDefaultR : Single = 0;
                            const aDefaultG : Single = 0;
                            const aDefaultB : Single = 0)
                                            : IwbRecordMemberDef;

    {>>> String Enum Defs <<<} //2
    function wbPACKDataInputTypeEnum     : IwbStringDefFormater;
    function wbPACKProcedureTreeTypeEnum : IwbStringDefFormater;

    {>>> Enum Defs <<<} //12
    function wbBlendModeEnum: IwbEnumDef;
    function wbBodyPartIndexEnum: IwbEnumDef;
    function wbCriticalStageEnum: IwbEnumDef;
    function wbCrimeTypeEnum: IwbEnumDef;
    function wbMenuModeEnum: IwbEnumDef;
    function wbQuestEventEnum: IwbEnumDef;
    function wbZoomOverlayEnum: IwbEnumDef;
    function wbZTestFuncEnum: IwbEnumDef;

    {>>> Flags Defs <<<} //6
    function wbLandFlags: IwbFlagsDef;
    function wbNavmeshTriangleFlags: IwbFlagsDef;
    function wbNavmeshCoverFlags: IwbFlagsDef;
    function wbPackageFlags: IwbFlagsDef;
    function wbTemplateFlags: IwbFlagsDef;

    {>>> Value Defs <<<} //7
    function wbAlternateTexture      : IwbValueDef;
    function wbColorInterpolator     : IwbValueDef;
    function wbTimeInterpolator      : IwbValueDef;
    function wbWeatherLightningColor : IwbValueDef;
    function wbRecordHeader(const aRecordFlags : IwbIntegerDef)
                                               : IwbValueDef;

    function wbTimeInterpolators(const aName : string)
                                             : IwbValueDef; overload;

    function wbWeatherTimeOfDay(const aName : string)
                                            : IwbValueDef;

    {>>> RecordMember Defs <<<} //56
    function wbActionFlag                 : IwbRecordMemberDef;
    function wbActorSounds                : IwbRecordMemberDef;
    function wbCellGrid: IwbRecordMemberDef;
    function wbFaceGen                    : IwbRecordMemberDef;
    function wbFaction: IwbRecordMemberDef;
    function wbFactionRelations: IwbRecordMemberDef;
    function wbHEDR                       : IwbRecordMemberDef;
    function wbIdleAnimation: IwbRecordMemberDef;
    function wbLandColors                 : IwbRecordMemberDef;
    function wbLandHeights                : IwbRecordMemberDef;
    function wbLandLayers                 : IwbRecordMemberDef;
    function wbLandNormals                : IwbRecordMemberDef;
    function wbMagicEffectSounds          : IwbRecordMemberDef;
    function wbMDOB: IwbRecordMemberDef;
    function wbMHDTCELL: IwbRecordMemberDef;
    function wbObjectBounds: IwbRecordMemberDef;
    function wbRagdoll: IwbRecordMemberDef;
    function wbRegionAreas: IwbRecordMemberDef;
    function wbRegionSounds: IwbRecordMemberDef;
    function wbSoundTypeSounds: IwbRecordMemberDef;
    function wbStaticPartPlacements       : IwbRecordMemberDef;
    function wbWeatherCloudAlphas: IwbRecordMemberDef;
    function wbWeatherCloudColors: IwbRecordMemberDef;
    function wbWeatherCloudSpeed: IwbRecordMemberDef;
    function wbWeatherCloudTextures: IwbRecordMemberDef;
    function wbWeatherColors: IwbRecordMemberDef;
    function wbWeatherDirectionalLighting: IwbRecordMemberDef;
    function wbWeatherDisabledLayers: IwbRecordMemberDef;
    function wbWeatherFogDistance: IwbRecordMemberDef;
    function wbWeatherImageSpaces: IwbRecordMemberDef;
    function wbWeatherMagic: IwbRecordMemberDef;
    function wbWeatherSounds              : IwbRecordMemberDef;
    function wbWeatherVolumetricLighting: IwbRecordMemberDef;
    function wbWorldCellSizeData          : IwbRecordMemberDef;
    function wbWorldFixedCenter           : IwbRecordMemberDef;
    function wbWorldLandData: IwbRecordMemberDef;
    function wbWorldLargeRefs             : IwbRecordMemberDef;
    function wbWorldLevelData: IwbRecordMemberDef;
    function wbWorldLODData: IwbRecordMemberDef;
    function wbWorldMapData: IwbRecordMemberDef;
    function wbWorldMapOffset: IwbRecordMemberDef;
    function wbWorldMaxHeight: IwbRecordMemberDef;
    function wbWorldObjectBounds: IwbRecordMemberDef;
    function wbWorldOffsetData            : IwbRecordMemberDef;
    function wbWorldRegionEditorMap       : IwbRecordMemberDef;
    function wbWorldSwapsImpactData       : IwbRecordMemberDef;
    function wbWorldVisibleCellsData      : IwbRecordMemberDef;
    function wbWorldWaterHeightData       : IwbRecordMemberDef;
    function wbClimateTiming(const aTimeCallback, aPhaseCallback : TwbIntToStrCallback)
                                                                 : IwbRecordMemberDef;

    function wbDebrisModel(const aTextureFileHashes : IwbRecordMemberDef)
                                                    : IwbRecordMemberDef;

    function wbEnchantment(const aCapacity : Boolean = False)
                                           : IwbRecordMemberDef;

    function wbHeadPart(const aHeadPartIndexEnum : IwbEnumDef = nil;
                        const aModel             : IwbRecordMemberDef = nil;
                        const aHeadPartsAfterSet : TwbAfterSetCallback = nil)
                                                 : IwbRecordMemberDef;

    function wbKeywords(const aName    : string = 'Keywords';
                        const aCounter : Boolean = True)
                                       : IwbRecordMemberDef;

    function wbLeveledListEntry(const aObjectName : string;
                                const aSigs       : TwbSignatures)
                                                  : IwbRecordMemberDef;

    function wbLGDIFilter(const aSignature       : TwbSignature;
                          const aName            : string;
                          const aRankSlotDef     : IwbValueDef;
                          const aRankSlotEnumDef : IwbEnumDef)
                                                 : IwbRecordMemberDef;

    function wbModelInfo(const aSignature : TwbSignature;
                               aName      : string = '')
                                          : IwbRecordMemberDef;

    function wbModelInfos(const aSignature : TwbSignature;
                                aName      : string = '';
                          const aDontShow  : TwbDontShowCallback = nil)
                                           : IwbRecordMemberDef;

    function wbOwnership(const aSkipSigs : TwbSignatures = nil)
                                         : IwbRecordMemberDef;

    function wbTexturedModel(const aSubRecordName     : string;
                             const aSignatures        : TwbSignatures;
                             const aTextureSubRecords : array of IwbRecordMemberDef)
                                                      : IwbRecordMemberDef;

    function wbTimeInterpolators(const aSignature : TwbSignature;
                                 const aName      : string)
                                                  : IwbRecordMemberDef; overload;

    function wbTimeInterpolatorsMultAdd(const aSignatureMult : TwbSignature;
                                        const aSignatureAdd  : TwbSignature;
                                        const aName          : string)
                                                             : IwbRecordMemberDef;
  public
    function wbFloatRGBA(const aSignature : TwbSignature;
                         const aName      : string = 'Color';
                         const aDefaultR  : Single = 0;
                         const aDefaultG  : Single = 0;
                         const aDefaultB  : Single = 0;
                         const aDefaultA  : Single = 0)
                                          : IwbRecordMemberDef; overload;

    function wbFloatRGBA(const aName     : string = 'Color';
                         const aDefaultR : Single = 0;
                         const aDefaultG : Single = 0;
                         const aDefaultB : Single = 0;
                         const aDefaultA : Single = 0)
                                         : IwbValueDef; overload;

    function wbArchtypeEnum: IwbEnumDef;
    function wbMoodEnum: IwbEnumDef;
    function wbPackageTypeEnum: IwbEnumDef;
    function wbSexEnum: IwbEnumDef;
    function wbServiceFlags: IwbFlagsDef;
  end;

var
  _FlagDeciders : array of TwbUnionDecider;
  _FormVersionDeciders : array of TwbUnionDecider;
  _RecordSizeDeciders : array of TwbUnionDecider;

{>>> Callback Helpers <<<} //4

function wbActorInheritsSounds(const aMainRecord: IwbMainRecord): Boolean;
function wbGetActorSounds(const aMainRecord: IwbMainRecord): IwbElement;

procedure wbActorSoundsSyncFlag(const aElement: IwbElement);
procedure wbRACEHeadDataNormalizeMarkers(const aHeadData: IwbContainerElementRef);

{>>> Add Info Callbacks <<<} //10
function wbCellAddInfo(  const aMainRecord: IwbMainRecord): string;
function wbDIALAddInfo  (const aMainRecord: IwbMainRecord): string;
function wbDLBRAddInfo  (const aMainRecord: IwbMainRecord): string;
function wbINFOAddInfo  (const aMainRecord: IwbMainRecord): string;
function wbLANDAddInfo  (const aMainRecord: IwbMainRecord): string;
function wbNAVMAddInfo  (const aMainRecord: IwbMainRecord): string;
function wbPGRDAddInfo  (const aMainRecord: IwbMainRecord): string;
function wbPlacedAddInfo(const aMainRecord: IwbMainRecord): string;
function wbROADAddInfo  (const aMainRecord: IwbMainRecord): string;
function wbSCENAddInfo  (const aMainRecord: IwbMainRecord): string;

{>>> Align Callbacks <<<} //2
function wbAlignMorphs (const aList, aFirst: IwbContainerElementRef): TwbAlignEntries;
function wbAlignOutline(const aList, aFirst: IwbContainerElementRef): TwbAlignEntries;

{>>> After Load Callbacks <<<} //20
procedure wbACBSLevelMultAfterLoad     (const aElement: IwbElement);
procedure wbActorSoundsAfterLoad       (const aElement: IwbElement);
procedure wbAVIFSkillAfterLoad         (const aElement: IwbElement);
procedure wbDOBJObjectsAfterLoad       (const aElement: IwbElement);
procedure wbLargeRefsAfterLoad         (const aElement: IwbElement);
procedure wbLargeRefsRNAMAfterLoad     (const aElement: IwbElement);
procedure wbLCTNCellAfterLoad          (const aElement: IwbElement);
procedure wbMESGAfterLoad              (const aElement: IwbElement);
procedure wbNAVINavmeshInfosAfterLoad  (const aElement: IwbElement);
procedure wbPACKDateAfterLoad          (const aElement: IwbElement);
procedure wbPACKDataBoolAfterLoad      (const aElement: IwbElement);
procedure wbPERKNumRanksAfterLoad      (const aElement: IwbElement);
procedure wbPNDTAfterLoad              (const aElement: IwbElement);
procedure wbRACEHeadDataAfterLoad      (const aElement: IwbElement);
procedure wbRecipeCategoryDataAfterLoad(const aElement: IwbElement);
procedure wbRPLDAfterLoad              (const aElement: IwbElement);
procedure wbScrollCastAfterLoad        (const aElement: IwbElement);
procedure wbScrollTypeAfterLoad        (const aElement: IwbElement);
procedure wbSOUNAfterLoad              (const aElement: IwbElement);
procedure wbWorldAfterLoad             (const aElement: IwbElement);

{>>> After Set Callbacks <<<} //23
procedure wbActorSoundsAfterSet                   (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbActorSoundsInheritAfterSet            (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbACBSLevelMultAfterSet                 (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbBOOKDataFlagsAfterSet                 (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbConditionTypeAfterSet                 (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbConditionRunOnAfterSet                (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbIdleMarkerPNAMAfterSet                (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbIdleMarkerQNAMAfterSet                (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbLCTNCellAfterSet                      (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbMESGDNAMAfterSet                      (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbPACKDataInputTypeAfterSet             (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbPACKDateAfterSet                      (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbPACKProcedureTreeTypeAfterSet         (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbPERKNumRanksAfterSet                  (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbPERKPRKETypeAfterSet                  (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbPERKPRUCAfterSet                      (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbRACEHeadDataAfterSet                  (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbSceneActionTypeAfterSet               (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbScriptFragmentsQuestScriptNameAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbScriptPropertyTypeAfterSet            (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbQUSTAliasesAfterSet                   (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbUpdateSameParentUnions                (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbWorldAfterSet                         (const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbWwiseKeywordMappingTemplateAfterSet   (const aElement: IwbElement; const aOldValue, aNewValue: Variant);

{>>> After Add Callbacks <<<} //2
procedure wbQUSTAliasAfterAdd (const aEntry: IwbElement);
procedure wbSCENActionAfterAdd(const aEntry: IwbElement);

{>>> Count Callbacks <<<} //8
function wbMHDTColumnsCounter         (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
function wbNavmeshGridCounter         (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
function wbScriptFragmentsInfoCounter (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
function wbScriptFragmentsPackCounter (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
function wbScriptFragmentsSceneCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
function wbWeatherCloudColorsCounter  (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
function wbWorldColumnsCounter        (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
function wbWorldRowsCounter           (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;

{>>> Flag Don't Show Callbacks <<<} //8
function wbFlagREFRInteriorDontShow        (const aElement: IwbElement): Boolean;
function wbFlagNavmeshFilterDontSHow       (const aElement: IwbElement): Boolean;
function wbFlagNavmeshBoundingBoxDontSHow  (const aElement: IwbElement): Boolean;
function wbFlagNavmeshOnlyCutDontSHow      (const aElement: IwbElement): Boolean;
function wbFlagNavmeshIgnoreErosionDontSHow(const aElement: IwbElement): Boolean;
function wbFlagNavmeshGroundDontSHow       (const aElement: IwbElement): Boolean;
function wbFlagPartialFormDontShow         (const aElement: IwbElement): Boolean;
function wbFlagREFRSkyMarkerDontShow       (const aElement: IwbElement): Boolean;

{>>> Don't Show Callbacks <<<} //26
function wbActorSoundsDontShow      (const aElement: IwbElement): Boolean;
function wbAlwaysDontShow           (const aElement: IwbElement): Boolean;
function wbMissingDontShow          (const aElement: IwbElement): Boolean;
function wbBookTeachesDontSHow      (const aElement: IwbElement): Boolean;
function wbCellInteriorDontShow     (const aElement: IwbElement): Boolean;
function wbCellExteriorDontShow     (const aElement: IwbElement): Boolean;
function wbIdleMarkerPNAMDontShow   (const aElement: IwbElement): Boolean;
function wbIdleMarkerQNAMDontShow   (const aElement: IwbElement): Boolean;
function wbLIGHCarryDontShow        (const aElement: IwbElement): Boolean;
function wbLIGHFalloffDontShow      (const aElement: IwbElement): Boolean;
function wbLIGHFlickerDontShow      (const aElement: IwbElement): Boolean;
function wbLIGHShadowSpotDontShow   (const aElement: IwbElement): Boolean;
function wbMESGTNAMDontShow         (const aElement: IwbElement): Boolean;
function wbModelInfoDontShow        (const aElement: IwbElement): Boolean;
function wbLCTNCellDontShow         (const aElement: IwbElement): Boolean;
function wbPACKFlagOverridesDontShow(const aElement: IwbElement): Boolean;
function wbPACKTemplateDontShow     (const aElement: IwbElement): Boolean;
function wbREGNGrassDontShow        (const aElement: IwbElement): Boolean;
function wbREGNImposterDontShow     (const aElement: IwbElement): Boolean;
function wbREGNLandDontShow         (const aElement: IwbElement): Boolean;
function wbREGNMapDontShow          (const aElement: IwbElement): Boolean;
function wbREGNObjectsDontShow      (const aElement: IwbElement): Boolean;
function wbREGNSoundDontShow        (const aElement: IwbElement): Boolean;
function wbREGNWeatherDontShow      (const aElement: IwbElement): Boolean;
function wbTemplateActorDontShow    (const aElement: IwbElement): Boolean;
function wbTemplateActorsDontShow   (const aElement: IwbElement): Boolean;
function wbWorldXWEMDontShow        (const aElement: IwbElement): Boolean;

{>>> Float Normalizers <<<} //1
function wbNormalizeToRange(aMin, aMax: Extended): TwbFloatNormalizer;

{>>> FormID Filter Callbacks <<<} //7
function wbCELLRegionFilter     (const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
function wbNPCCrimeFactionFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
function wbPACKTemplateFilter   (const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
function wbQUSTUniqueActorFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
function wbREFRPortalFilter     (const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
function wbREFRTeleportFilter   (const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
function wbVMADObjectFilter     (const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;

{>>> Get Functions <<<} //4
function wbGetItemStr                (const aContainer: IwbContainerElementRef): string;
function wbGetPropertyValueArrayItems(const aContainer: IwbContainerElementRef): string;
function wbGetREGNType               (const aElement: IwbElement): Integer;
function wbGetScriptObjFormat        (const aElement: IwbElement): Integer;

{>>> Get Conflict Priority Callbacks <<<} //3
procedure wbLandNormalsGetCP  (const aElement: IwbElement; var aConflictPriority: TwbConflictPriority);

function wbLandHeightsCodec(aPoints: Integer): IwbSubRecordCodec;
procedure wbLandOffsetAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbLandHeightAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbModelInfoGetCP    (const aElement: IwbElement; var aConflictPriority: TwbConflictPriority);
procedure wbNAVMEdgeLinksGetCP(const aElement: IwbElement; var aConflictPriority: TwbConflictPriority);

{>>> Integer Formaters <<<} //1
function wbBoolEnumSummary(const aTrueSummary: string; const aFalseSummary: string = ''): IwbEnumDef;

{>>> Is Removable Callbacks <<<} //10
function wbCellGridIsRemovable            (const aElement: IwbElement): Boolean;
function wbCellLightingIsRemovable        (const aElement: IwbElement): Boolean;
function wbMessageTNAMIsRemovable         (const aElement: IwbElement): Boolean;
function wbPACKProcedureTreePFOIsRemovable(const aElement: IwbElement): Boolean;
function wbWorldLandDataIsRemovable       (const aElement: IwbElement): Boolean;
function wbWorldLODDataIsRemovable        (const aElement: IwbElement): Boolean;
function wbWorldMapDataIsRemovable        (const aElement: IwbElement): Boolean;
function wbWorldWaterIsRemovable          (const aElement: IwbElement): Boolean;
function wbWorldClimateIsRemovable        (const aElement: IwbElement): Boolean;
function wbWorldImageSpaceIsRemovable     (const aElement: IwbElement): Boolean;

{>>> Is Sorted Callbacks <<<} //1
function wbComponentsAreSorted(const aContainer: IwbContainer): Boolean;

{>>> Links To Callbacks <<<} //13
function wbAliasLinksTo(const aInt: Int64; const aQuestRef: IwbElement): IwbElement;
function wbEdgeLinksTo(const aEdge: Integer; const aElement: IwbElement): IwbElement;

function wbConditionSummaryLinksTo (const aElement: IwbElement): IwbElement;
function wbCoverLinksTo            (const aElement: IwbElement): IwbElement;
function wbEdgeLinksTo0            (const aElement: IwbElement): IwbElement;
function wbEdgeLinksTo1            (const aElement: IwbElement): IwbElement;
function wbEdgeLinksTo2            (const aElement: IwbElement): IwbElement;
function wbNPCFaceDialLinksTo      (const aElement: IwbElement): IwbElement;
function wbNPCFaceMorphLinksTo     (const aElement: IwbElement): IwbElement;
function wbSCENAliasLinksTo        (const aElement: IwbElement): IwbElement;
function wbScriptObjectAliasLinksTo(const aElement: IwbElement): IwbElement;
function wbTriangleLinksTo         (const aElement: IwbElement): IwbElement;
function wbVertexLinksTo           (const aElement: IwbElement): IwbElement;

{>>> Should Include Callbacks <<<} //1
function wbLGDIRankSlotArrayShouldInclude(aBasePtr: Pointer; aEndPtr: Pointer; const aArray: IwbElement): Boolean;

{>>> To Integer Callbacks <<<} //19
function Sig2Int(const aSignature: TwbSignature): Cardinal; inline;
function wbEdgeToInt(aEdge: Integer; const aString: string; const aElement: IwbElement): Int64;
function wbVertexToInt(aVertex: Integer; const aString: string; const aElement: IwbElement): Int64;

function wbAliasToInt                (const aString: string; const aElement: IwbElement): Int64;
function wbConditionStringToInt      (const aString: string; const aElement: IwbElement): Int64;
function wbConditionTypeToInt        (const aString: string; const aElement: IwbElement): Int64;
function wbQuestStageToInt           (const aString: string; const aElement: IwbElement): Int64;
function wbEdgeToInt0                (const aString: string; const aElement: IwbElement): Int64;
function wbEdgeToInt1                (const aString: string; const aElement: IwbElement): Int64;
function wbEdgeToInt2                (const aString: string; const aElement: IwbElement): Int64;
function wbIntPrefixedStrToInt       (const aString: string; const aElement: IwbElement): Int64;
function wbNVTREdgeToInt             (const aString: string; const aElement: IwbElement): Int64;
function wbPERKRankStrToInt          (const aString: string; const aElement: IwbElement): Int64;
function wbScaledInt4ToInt           (const aString: string; const aElement: IwbElement): Int64;
function wbStrToInt                  (const aString: string; const aElement: IwbElement): Int64;
function wbStrToLGDIFilter           (const aString: string; const aElement: IwbElement): Int64;
function wbVertexToInt0              (const aString: string; const aElement: IwbElement): Int64;
function wbVertexToInt1              (const aString: string; const aElement: IwbElement): Int64;
function wbVertexToInt2              (const aString: string; const aElement: IwbElement): Int64;
function wbWeatherCloudSpeedToInt    (const aString: string; const aElement: IwbElement): Int64;
function wbPackagePSDTMonthValueToInt(const aString: string; const aElement: IwbElement): Int64;

{>>> To String Callback Functions <<<} //31
function wbEdgeToStr(aEdge: Integer; aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbVertexToStr(aVertex: Integer; aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;

function wbAliasToStr                (aInt: Int64; const aQuestRef: IwbElement; aType: TwbCallbackType): string; overload;
function wbAliasToStr                (aInt: Int64; const aQuestRef, aElement: IwbElement; aType: TwbCallbackType): string; overload;
function wbClmtMoonsPhaseLength      (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbClmtTime                  (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbConditionAliasToStr       (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbConditionStringToStr      (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbConditionTypeToStr        (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbEdgeToStr0                (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbEdgeToStr1                (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbEdgeToStr2                (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbFileHashCallback          (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbFolderHashCallback        (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbHideFFFF                  (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbINFOAliasToStr            (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbLGDIFiltersToStr          (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbNPCFaceDialToStr          (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbNPCFaceMorphToStr         (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbNVTREdgeToStr             (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbPackageLocationAliasToStr (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbPERKRankIntToStr          (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbQuestAliasToStr           (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbQuestExternalAliasToStr   (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbREFRNavmeshTriangleToStr  (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbScaledInt4ToStr           (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbSceneAliasToStr           (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbScriptObjectAliasToStr    (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
procedure wbScriptObjectAliasSummary (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
function wbVertexToStr0              (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbVertexToStr1              (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbVertexToStr2              (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbVTXTPosition              (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbWeatherCloudSpeedToStr    (aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
function wbPackagePSDTMonthValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;

{>>> To String Callback Procedures <<<} //26
procedure wbScriptPropertyArrayToStr(const aContainer: IwbContainerElementRef; var PropertyType: string; var PropertyValue: string);
procedure wbScriptPropertyObjectToStr(const aContainer: IwbContainerElementRef; var PropertyName: string; var PropertyType: string; var PropertyValue: string);

procedure wbABGRToStr                        (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbACBSFlagsToStr                   (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbACHRToStr                        (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbBGRAToStr                        (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbCELLRegionToStr                  (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
function wbNothingWithout                    (const aMembers: array of string): TwbToStrCallback;
function wbPerkConditionTabToStr             (const aTabs: TArray<string>): TwbToStrCallback;
procedure wbSignedToStr                      (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbScriptPropertyFlagsToStr         (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbScriptStructsToStr               (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbNumberOfBurstsToStr              (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbAggroRadiusToStr                 (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbConditionToStr                   (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbConditionOwnerToStr              (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbCrowdPropertyToStr               (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbDIALQuestToStr                   (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbMovementSpeedsToStr              (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbEFITToStr                        (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbEffectNameToStr                  (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbFactionRelationToStr             (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbIdleScriptTopicToStr             (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbItemToStr                        (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbINFOResponseFileNameToStr        (var aValue: string; aBasePtr, aEndptr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbLCTNUniqueNPCToStr               (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbNPCCrimeFactionToStr             (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbNPCPackageToStr                  (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbNPCTemplateToStr                 (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbPACKDataInputIndexToStr          (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbPACKScheduleToStr                (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbOwnerRankToStr                   (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbTrainingLevelToStr               (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbPERKRankToStr                    (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbObjectPropertyToStr              (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbQUSTAliasToStr                   (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbQUSTEventToStr                   (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbQUSTNextAliasIDToStr             (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbQUSTUniqueActorToStr             (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbREFRPersistLocToStr              (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbREFRRadiusToStr                  (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbREFRTeleportToStr                (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbRGBAToStr                        (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbScriptToStr                      (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbScriptPropertyToStr              (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbToStringFromLinksToSummary       (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbToStringFromLinksToMainRecordName(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbVec3ToStr                        (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbWwiseGuidToStr                   (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbWwiseOptionalGuidToStr           (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbWwiseStartGuidToStr              (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
procedure wbWwiseEventSetToStr               (var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);

{>>> RUnion Deciders <<<} //5
function wbPACKDataInputValueDecider     (const aContainer: IwbContainerElementRef): Integer;
function wbPACKProcedureTreeBranchDecider(const aContainer: IwbContainerElementRef): Integer;
function wbPACKProcedureTreePFODecider   (const aContainer: IwbContainerElementRef): Integer;
function wbSceneActionTypeDecider        (const aContainer: IwbContainerElementRef): Integer;
function wbSceneTimelineTypeDecider      (const aContainer: IwbContainerElementRef): Integer;

{>>> Union Deciders <<<} //24
function wbFlagDecider(aFlag: Byte): TwbUnionDecider;
function wbFormVersionDecider(aVersion: Integer): TwbUnionDecider; overload;
function wbFormVersionDecider(aMinVersion, aMaxVersion: Integer): TwbUnionDecider; overload;
function wbFormVersionDecider(const aVersions: array of Integer): TwbUnionDecider; overload;
function wbRecordSizeDecider(aSize: Integer): TwbUnionDecider; overload;
function wbRecordSizeDecider(aMinSize, aMaxSize: Integer): TwbUnionDecider; overload;
function wbRecordSizeDecider(const aSizes: array of Integer): TwbUnionDecider; overload;

function wbACBSLevelDecider                 (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbCOEDOwnerDecider                 (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbConditionCompValueDecider        (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbConditionParam3Decider           (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbConditionReferenceDecider        (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbGMSTUnionDecider                 (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbModelInfoDecider                 (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbNoFlagsDecider                   (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbNoteTypeDecider                  (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbNAVIIslandDataDecider            (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbNAVIParentDecider                (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbNVNMParentDecider                (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbPxDTLocationDecider              (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbScriptFragmentsEmptyScriptDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbScriptObjFormatDecider           (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbWeatherTimeOfDayDecider          (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
function wbWwiseKeywordMappingSoundDecider  (aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;

{>>> VarRecs <<<} //2
function wbCombineVarRecs(const a, b : array of const): TwbVarRecs;
function wbMakeVarRecs(const a : array of const): TwbVarRecs;

{>>> Common Function Definitions <<<}

{>>> IfThens Defs <<<} //4
function IfThen(const aBoolean: Boolean; const aTrue: IwbRecordMemberDef; const aFalse: IwbRecordMemberDef): IwbRecordMemberDef; overload;
function IfThen(const aBoolean: Boolean; const aTrue: IwbValueDef; const aFalse: IwbValueDef): IwbValueDef; overload;
function IfThen(const aBoolean: Boolean; const aTrue: TwbSignature; const aFalse: TwbSignature): TwbSignature; overload;
function IfThen(const aBoolean: Boolean; const aTrue: TwbToStrCallback; const aFalse: TwbToStrCallback): TwbToStrCallback; overload;

{>>> Flag IfThen Defs <<<} //6
function wbHasNoFlags(const aSignature: TwbSignature; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbRecordMemberDef; overload;
function wbHasNoFlags(const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbValueDef; overload;
function wbIsFlag(const aFlag: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbRecordMemberDef; overload;
function wbIsFlag(const aFlag: Integer; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbValueDef; overload;
function wbIsNotFlag(const aFlag: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbRecordMemberDef; overload;
function wbIsNotFlag(const aFlag: Integer; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbValueDef; overload;

{>>> Size IfThen Defs <<<} //4
function wbBelowSize(aSize: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbRecordMemberDef; overload;
function wbBelowSize(aSize: Integer; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbValueDef; overload;
function wbFromSize (aSize: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbRecordMemberDef; overload;
function wbFromSize (aSize: Integer; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbValueDef; overload;

{>>> Version IfThen Defs <<<} //4
function wbBelowVersion(aVersion: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef): IwbRecordMemberDef; overload;
function wbBelowVersion(aVersion: Integer; const aValue: IwbValueDef): IwbValueDef; overload;
function wbFromVersion (aVersion: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef): IwbRecordMemberDef; overload;
function wbFromVersion (aVersion: Integer; const aValue: IwbValueDef): IwbValueDef; overload;

{>>> NamedIndex Defs <<<} //2
function wbIdxAddonNode      : TwbNamedIndex;
function wbIdxCollisionLayer : TwbNamedIndex;

{>>> Enum Defs <<<} //27
function wbActorImpactMaterialEnum       : IwbEnumDef;
function wbAggressionEnum                : IwbEnumDef;
function wbAlignmentEnum                 : IwbEnumDef;
function wbAssistanceEnum                : IwbEnumDef;
function wbAttackAnimationEnum           : IwbEnumDef;
function wbAxisEnum                      : IwbEnumDef;
function wbBlendOpEnum                   : IwbEnumDef;
function wbBodyLocationEnum              : IwbEnumDef;
function wbBoolEnum                      : IwbEnumDef;
function wbReadAs(const aRead: TwbReadAs): TwbIntOverlayCallback;
function wbReadAnyBit(aInt: Int64): Int64;
function wbReadLowestBit(aInt: Int64): Int64;
function wbConfidenceEnum                : IwbEnumDef;
function wbCRCValuesEnum                 : IwbEnumDef;
function wbCreatureTypeEnum              : IwbEnumDef;
function wbEffectTypeEnum                : IwbEnumDef;
function wbEquipTypeEnum                 : IwbEnumDef;
function wbLGDIRankSlotEnum              : IwbEnumDef;
function wbLGDIQualityTierEnum           : IwbEnumDef;
function wbMoralityEnum                  : IwbEnumDef;
function wbMusicEnum                     : IwbEnumDef;
function wbNavmeshEdgeLinkEnum           : IwbEnumDef;
function wbPackageScheduleDayOfMonthEnum : IwbEnumDef;
function wbPackageScheduleDayOfWeekEnum  : IwbEnumDef;
function wbPackageScheduleHoursEnum      : IwbEnumDef;
function wbPackageScheduleMinutesEnum    : IwbEnumDef;
function wbPackageScheduleMonthEnum      : IwbEnumDef;
function wbQuadrantEnum                  : IwbEnumDef;
function wbSoulGemEnum                   : IwbEnumDef;
function wbWorldImpactMaterialEnum       : IwbEnumDef;

{>>> Flags Defs <<<} //1
function wbFurnitureEntryTypeFlags : IwbFlagsDef;

{>>> Value Defs <<<} //7
function wbLGDIQualityTier       : IwbValueDef;
function wbLGDIRankSlot          : IwbValueDef;
function wbNextSpeaker           : IwbValueDef;

function wbIMADMultAddCount(const aName : string)
                                        : IwbValueDef;

function wbLGDISlotDef(const aName    : string;
                       const aEnumDef : IwbEnumDef)
                                      : IwbValueDef;

function wbNPCTemplateActorEntry(const aName : string)
                                             : IwbValueDef;

function wbPerkEffectType(const aAfterSetCallback : TwbAfterSetCallback)
                                                  : IwbValueDef;

{>>> RecordMember Defs <<<} //17
function wbINOA                       : IwbRecordMemberDef;
function wbINOM                       : IwbRecordMemberDef;
function wbLoadScreenLocations        : IwbRecordMemberDef;
function wbQSTI                       : IwbRecordMemberDef;
function wbQSTR                       : IwbRecordMemberDef;
function wbSeasons                    : IwbRecordMemberDef;
function wbSoundDescriptorSounds      : IwbRecordMemberDef;
function wbWeatherGodRays             : IwbRecordMemberDef;
function wbXLOD                       : IwbRecordMemberDef;

function wbDamageTypeArray(const aItemName : string)
                                           : IwbRecordMemberDef;

function wbLGDIRankSlotArray(const aSignature : TwbSignature;
                             const aName      : string;
                             const aElement   : IwbValueDef;
                             const aSorted    : Boolean;
                             const aSlotEnum  : IwbEnumDef)
                                              : IwbRecordMemberDef; overload;

function wbLGDIRankSlotArray(const aSignature : TwbSignature;
                             const aElement   : IwbValueDef;
                             const aSorted    : Boolean;
                             const aSlotEnum  : IwbEnumDef)
                                              : IwbRecordMemberDef; overload;

implementation

uses
  System.Classes,
  System.Generics.Collections,
  System.IniFiles,
  System.Math,
  System.StrUtils,
  System.SysUtils,
  System.Types,
  System.Variants,

  wbDefinitionsSignatures,
  wbHelpers;

{>>> Callback Helpers <<<} //4

function wbActorInheritsSounds(const aMainRecord: IwbMainRecord): Boolean;
begin
  var lCSCR := aMainRecord.ElementBySignature[CSCR];
  Result := Assigned(lCSCR) and (lCSCR.NativeValue <> 0);
end;

function wbGetActorSounds(const aMainRecord: IwbMainRecord): IwbElement;
begin
  Result := aMainRecord.ElementByName['Sound Types'];
  if not Assigned(Result) then
    Result := aMainRecord.ElementByName['Actor Sounds'];
end;

procedure wbActorSoundsSyncFlag(const aElement: IwbElement);
begin
  var lContainer: IwbContainerElementRef;
  var lMainRecord: IwbMainRecord;
  if not wbTryGetContainerWithValidMainRecord(aElement, lContainer, lMainRecord) then
    Exit;

  var lHasSounds := Assigned(wbGetActorSounds(lMainRecord));
  if lHasSounds = wbActorInheritsSounds(lMainRecord) then
    Exit;

  var lFlags := lMainRecord.ElementByPath['ACBS\Flags'];
  if not Assigned(lFlags) then
    Exit;

  var lValue: Cardinal := lFlags.NativeValue;
  if (lValue and $100 <> 0) <> lHasSounds then
    lFlags.NativeValue := lValue xor $100;
end;

procedure wbRACEHeadDataNormalizeMarkers(const aHeadData: IwbContainerElementRef);

  procedure SyncMarker(const aMarkerName: string; aMarkerIndex: Integer; aWanted: Boolean);
  begin
    var lMarker := aHeadData.ElementByName[aMarkerName];
    if aWanted = Assigned(lMarker) then
      Exit;

    if aWanted then
      aHeadData.Assign(aMarkerIndex, nil, False)
    else
      lMarker.Remove;
  end;

  function HasData(const aDataName: string): Boolean;
  begin
    var lData: IwbContainerElementRef;
    Result := Supports(aHeadData.ElementByName[aDataName], IwbContainerElementRef, lData) and (lData.ElementCount > 0);
  end;

begin
  var lHasMale   := HasData('Male Head Data');
  var lHasFemale := HasData('Female Head Data');

  SyncMarker('NAM0 - Female Head Data Marker', 2, lHasFemale);
  SyncMarker('NAM0 - Male Head Data Marker',   0, lHasMale);
end;

{>>> Add Info Callbacks <<<} //10

function wbCellAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  Result := aMainRecord.ElementEditValues['Worldspace'];
  if Result <> '' then
    Result := ' in ' + Result;

  if not aMainRecord.IsPersistent then begin
    var lRecord := aMainRecord.RecordBySignature['XCLC'];
    if Assigned(lRecord) then
      Result := Result + ' at ' + lRecord.Elements[0].Value + ',' + lRecord.Elements[1].Value;
  end;
end;

function wbDIALAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  if aMainRecord.GameDefObj.IsSkyrim then
    Result := aMainRecord.ElementEditValues['QNAM']
  else
    Result := aMainRecord.ElementEditValues['Quest'];

  if Result <> '' then
    Result := ' in ' + Result;
end;

function wbDLBRAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  if aMainRecord.GameDefObj.IsSkyrim then
    Result := aMainRecord.ElementEditValues['QNAM']
  else
    Result := aMainRecord.ElementEditValues['Quest'];

  if Result <> '' then
    Result := ' in ' + Result;
end;

function wbINFOAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  Result := aMainRecord.ElementEditValues['Topic'];
  if Result <> '' then
    Result := ' in ' + Result;

  var lGameDef := aMainRecord.GameDefObj;
  if lGameDef.IsOblivion or lGameDef.IsFallout3 then
    Result := Result + ' in ' + aMainRecord.ElementEditValues['QSTI'];

  if Result <> '' then begin
    var Response := Trim(aMainRecord.ElementValues['Responses\Response\NAM1']);
    if Response <> '' then
      Result := '''''' + Response + '''''' + Result;
  end;
end;

function wbLANDAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  Result := aMainRecord.ElementEditValues['Cell'];
  if Result <> '' then
    Result := ' in ' + Result;
end;

function wbNAVMAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  Result := aMainRecord.ElementEditValues['Cell'];
  if Result <> '' then
    Result := ' in ' + Result;
end;

function wbPGRDAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  Result := aMainRecord.ElementEditValues['Cell'];
  if Result <> '' then
    Result := ' in ' + Result;
end;

function wbPlacedAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  Result := aMainRecord.ElementEditValues['Cell'];
  if Result <> '' then
    Result := ' in ' + Result;

  if not aMainRecord.IsDeleted then begin
    var lBase := aMainRecord.RecordBySignature['NAME'];
    if Assigned(lBase) then
      Result := 'Places ' + Trim(lBase.Value) + Result;

    var lCell        : IwbMainRecord;
    var lGroupRecord : IwbGroupRecord;
    if Supports(aMainRecord.Container, IwbGroupRecord, lGroupRecord) then
      lCell := lGroupRecord.ChildrenOf;

    var lPosition : TwbVector;
    if Assigned(lCell) and lCell.IsPersistent and aMainRecord.GetPosition(lPosition) then begin
      var lGrid := aMainRecord.GameDefObj.PositionToGridCell(lPosition);
      Result := Result + ' at ' + IntToStr(lGrid.X) + ',' + IntToStr(lGrid.Y);
    end;

    if aMainRecord.HasPrecombinedMesh then
      Result := Result + ' in ' + aMainRecord.PrecombinedMesh;
  end;
end;

function wbROADAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  Result := aMainRecord.ElementEditValues['Worldspace'];
  if Result <> '' then
    Result := ' in ' + Result;
end;

function wbSCENAddInfo(const aMainRecord: IwbMainRecord): string;
begin
  if not Assigned(aMainRecord) then
    Exit;

  if aMainRecord.GameDefObj.IsSkyrim then
    Result := aMainRecord.ElementEditValues['PNAM']
  else
    Result := aMainRecord.ElementEditValues['Quest'];

  if Result <> '' then begin
    Result := ' in ' + Result;
  end;
end;

{>>> Align Callbacks <<<} //2

function SignedArea(const aPoints: IwbContainerElementRef): Double;
begin
  Result := 0;

  var lCount := aPoints.ElementCount;
  if lCount < 3 then
    Exit;

  var lPoint := aPoints.Elements[Pred(lCount)] as IwbContainerElementRef;
  var lLastX: Double := lPoint.Elements[0].NativeValue;
  var lLastY: Double := lPoint.Elements[1].NativeValue;

  for var lPointIdx := 0 to Pred(lCount) do
  begin
    lPoint := aPoints.Elements[lPointIdx] as IwbContainerElementRef;

    var lX: Double := lPoint.Elements[0].NativeValue;
    var lY: Double := lPoint.Elements[1].NativeValue;

    Result := Result + lLastX * lY - lX * lLastY;

    lLastX := lX;
    lLastY := lY;
  end;
end;

function wbAlignOutline(const aList, aFirst: IwbContainerElementRef): TwbAlignEntries;
begin
  var lBackwards := SignedArea(aList) * SignedArea(aFirst) < 0;
  SetLength(Result, aList.ElementCount);
  for var i := Low(Result) to High(Result) do begin
    if lBackwards then
      Result[i].Entry := aList.Elements[High(Result) - i]
    else
      Result[i].Entry := aList.Elements[i];
    Result[i].Key := Result[i].Entry.DisplaySortKey[False];
  end;
end;

function wbAlignMorphs(const aList, aFirst: IwbContainerElementRef): TwbAlignEntries;

  function KeysOf(const aMorphs: IwbContainerElementRef): IwbContainerElementRef;
  begin
    var lRecord := aMorphs.ContainingMainRecord;
    Result := lRecord.ElementBySignature['MSDK'] as IwbContainerElementRef;
    var lValues := lRecord.ElementBySignature['MSDV'] as IwbContainerElementRef;
    if Assigned(Result) and (not Assigned(lValues) or (lValues.ElementCount <> Result.ElementCount)) then
      Result := nil;
  end;

  procedure MoveUp(aFrom, aTo: Integer);
  begin
    var lEntry := Result[aFrom];
    for var i := aFrom downto Succ(aTo) do
      Result[i] := Result[Pred(i)];
    Result[aTo] := lEntry;
  end;

begin
  var lKeys := KeysOf(aList);
  var lFirstKeys := KeysOf(aFirst);
  var lPaired := Assigned(lKeys) and Assigned(lFirstKeys);

  SetLength(Result, aList.ElementCount);
  for var i := Low(Result) to High(Result) do begin
    Result[i].Entry := aList.Elements[i];
    if lPaired then
      Result[i].Key := lKeys.Elements[i].DisplaySortKey[False]
    else
      Result[i].Key := Result[i].Entry.DisplaySortKey[False];
  end;
  if not lPaired then
    Exit;

  var lPlace := 0;
  for var i := 0 to Pred(lFirstKeys.ElementCount) do begin
    var lKey := lFirstKeys.Elements[i].DisplaySortKey[False];
    for var j := lPlace to High(Result) do
      if Result[j].Key = lKey then begin
        MoveUp(j, lPlace);
        Inc(lPlace);
        Break;
      end;
  end;
  for var i := Succ(lPlace) to High(Result) do begin
    var j := i;
    while (j > lPlace) and (Result[Pred(j)].Key > Result[i].Key) do
      Dec(j);
    MoveUp(i, j);
  end;
end;

{>>> After Load Callbacks <<<} //20

procedure wbACBSLevelMultAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    if aElement.NativeValue > 10000 then
      aElement.NativeValue := 10000;
    if aElement.NativeValue < 100 then
      aElement.NativeValue := 100;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbActorSoundsAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then
  try
    wbActorSoundsSyncFlag(aElement);
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbAVIFSkillAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    if aElement.NativeValue > 3 then
      aElement.NativeValue := 0;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbDOBJObjectsAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    var lArray : IwbContainerElementRef;
    if not Supports(aElement, IwbContainerElementRef, lArray) then
      Exit;

    lArray.BeginUpdate;
    try
      var lEntry : IwbContainerElementRef;
      for var i := Pred(lArray.ElementCount) downto 0 do
        if Supports(lArray.Elements[i], IwbContainerElementRef, lEntry) then
          if lEntry.ElementNativeValues['Use'] = 0 then
            lArray.RemoveElement(i, True);
    finally
      lArray.EndUpdate;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbLargeRefsAfterLoad(const aElement: IwbElement);
begin
  if (not Assigned(aElement)) or (not aElement.ContextObj.Settings.CleanLargeReferences) or (esModified in aElement.ElementStates) then
    Exit;

  var lContainer := aElement as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then
  try
    lContainer.BeginUpdate;

    for var lIndex := Pred(lContainer.ElementCount) downto 0 do
    begin
      var lRNAM := lContainer.Elements[lIndex] as IwbContainerElementRef;
      if not Assigned(lRNAM) then
        Continue;

      var lReferences := lRNAM.ElementByName['References'] as IwbContainerElementRef;
      if not Assigned(lReferences) then
        Continue;

      if lReferences.ElementCount = 0 then
        lRNAM.Remove;
    end;

  finally
    lContainer.EndUpdate;

    wbEndInternalEdit;
  end;
end;

procedure wbLargeRefsRNAMAfterLoad(const aElement: IwbElement);
begin
  if (not Assigned(aElement)) or (not aElement.ContextObj.Settings.CleanLargeReferences) or (esModified in aElement.ElementStates) then

    Exit;

  var lContainer := aElement as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then
  try
    lContainer.BeginUpdate;

    var lX := lContainer.ElementNativeValues['X'];
    var lY := lContainer.ElementNativeValues['Y'];

    var lRefs := lContainer.ElementByName['References'] as IwbContainerElementRef;
    if not Assigned(lRefs) then
      Exit;

    var lIndex: Integer;
    var lRef: IwbContainerElementRef;
    for lIndex := Pred(lRefs.ElementCount) downto 0 do
    begin
      lRef := lRefs[lIndex] as IwbContainerElementRef;
      if not Assigned(lRef) then
        Continue;

      if (lRef.ElementNativeValues['X'] <> lX) or
         (lRef.ElementNativeValues['Y'] <> lY)
      then
        lRef.Remove;
    end;

    if lRefs.ElementCount > 0 then
    begin
      var lList := TStringList.Create;
      try
        for lIndex := Pred(lRefs.ElementCount) downto 0 do
        begin
          lRef := lRefs[lIndex] as IwbContainerElementRef;
          if not Assigned(lRef) then
            Continue;

          var lRefElement := lRef.ElementByName['Ref'];
          if not Assigned(lRefElement) then
            Continue;

          var lRefValue := string(lRefElement.NativeValue);

          if lList.IndexOf(lRefValue) > -1 then
            lRef.Remove
          else
            lList.Add(lRefValue);
        end;

      finally
        lList.Free;
      end;
    end;

  finally
    lContainer.EndUpdate;

    wbEndInternalEdit;
  end;
end;

procedure wbLCTNCellAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  var lContainer := aElement.Container as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  var lGrid := lContainer.ElementByName['World/Cell'];
  if not Assigned(lGrid) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    var lLinksTo := lGrid.LinksTo as IwbMainRecord;
    if Assigned(lLinksTo) and (lLinksTo.Signature = CELL) then
      if aElement.NativeValue <> 32767 then
        aElement.NativeValue := 32767;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbMESGAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    var lMainRecord := aElement.ContainingMainRecord;
    if not Assigned(lMainRecord) then
      Exit;

    if (lMainRecord.ElementNativeValues['DNAM'] and 1) <> 0 then
      if lMainRecord.ElementExists['TNAM'] then
        lMainRecord.RemoveElement('TNAM');
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbNAVINavmeshInfosAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if esModified in aElement.ElementStates then
    Exit;

  var lContainer := aElement as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then
  try
    lContainer.BeginUpdate;

    for var lIndex := Pred(lContainer.ElementCount) downto 0 do
    begin
      var lNVMI := lContainer[lIndex] as IwbContainerElementRef;

      if not Assigned(lNVMI) then
        Continue;

      var lNavmesh := lNVMI.ElementByName['Navmesh'];
      if not Assigned(lNavmesh) then
        Continue;

      var lLinksTo := lNavmesh.LinksTo as IwbMainRecord;
      if (not Assigned(lLinksTo)) or (lLinksTo.Signature <> NAVM) then
        lNVMI.Remove;
    end;
  finally
    lContainer.EndUpdate;

    wbEndInternalEdit;
  end;
end;

procedure wbPACKDateAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;
  var MainRecord := aElement.GetContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    var lMonth := aElement.Container.ElementByName['Month'];
    var lMonthVal :Integer := lMonth.NativeValue;
    if MainRecord.Version < 122 then
      lMonthVal := Succ(lMonthVal);

    var lMaxDate : Cardinal;
    case lMonthVal of
      2: lMaxDate := 28;
      4,6,9,11: lMaxDate := 30;
      else
      lMaxDate := 31;
    end;

    if aElement.NativeValue > lMaxDate then
      aElement.NativeValue := lMaxDate;
    if aElement.NativeValue < 0 then
      aElement.NativeValue := 0;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPACKDataBoolAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    if aElement.NativeValue > 1 then
      aElement.NativeValue := 1;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPERKNumRanksAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then
  try
    if aElement.NativeValue = 0 then
      aElement.NativeValue := 1;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPNDTAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  var lMainRecord : IwbMainRecord;
  if not Supports(aElement, IwbMainRecord, lMainRecord) then
    Exit;

  if lMainRecord.IsDeleted then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    var lCNAM := lMainRecord.ElementBySignature['CNAM'] as IwbContainerElementRef;
    var lEOVR := lMainRecord.ElementBySignature['EOVR'] as IwbContainerElementRef;

    if lMainRecord.IsMaster then begin
      if not Assigned(lCNAM) then
        lCNAM := lMainRecord.Add('CNAM', True) as IwbContainerElementRef;

      if Assigned(lCNAM) then
        for var lIndex := Pred(lCNAM.ElementCount) downto 0 do begin
          var lWorldspace := lCNAM.Elements[lIndex] as IwbContainerElementRef;
          if Assigned(lWorldspace) and
             (lWorldspace.ElementCount > 1) and
             (lWorldspace.Elements[1].NativeValue = 0)
          then
           lWorldspace.Remove
        end;

      if Assigned(lEOVR) and (lEOVR.ElementCount < 1) then
        lEOVR.Remove;
    end else begin
      if not Assigned(lEOVR) and (not Assigned(lCNAM) or (lCNAM.ElementCount < 1)) then
        lEOVR := lMainRecord.Add('EOVR', True) as IwbContainerElementRef;

      if Assigned(lEOVR) then
        for var lIndex := Pred(lEOVR.ElementCount) downto 0 do begin
          var lWorldspace := lEOVR.Elements[lIndex] as IwbContainerElementRef;
          if Assigned(lWorldspace) and
             (lWorldspace.ElementCount > 1) and
             (lWorldspace.Elements[1].NativeValue = 0)
          then
            lWorldspace.Remove;
        end;

      if Assigned(lCNAM) and (lCNAM.ElementCount < 1) then
        lCNAM.Remove;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbRACEHeadDataAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then
  try
    var lHeadData: IwbContainerElementRef;
    if not Supports(aElement, IwbContainerElementRef, lHeadData) then
      Exit;

    wbRACEHeadDataNormalizeMarkers(lHeadData);

    for var lIndex := 1 to Pred(lHeadData.ElementCount) do
      if lHeadData.Elements[lIndex].SortOrder < lHeadData.Elements[Pred(lIndex)].SortOrder then begin
        lHeadData.SortBySortOrder;
        Break;
      end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbRecipeCategoryDataAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    var lValue := aElement.NativeValue and $1;
    if aElement.NativeValue <> lValue then
      aElement.NativeValue := lValue;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbRPLDAfterLoad(const aElement: IwbElement);

  function TryGetPoints(const aMainRecord: IwbMainRecord; aAreaIdx: Integer; out aPoints: IwbContainerElementRef): Boolean;
  begin
    Result := False;

    var lAreas: IwbContainerElementRef;
    if not Supports(aMainRecord.ElementByName['Region Areas'], IwbContainerElementRef, lAreas) then
      Exit;

    var lArea: IwbContainerElementRef;
    if not Supports(lAreas.Elements[aAreaIdx], IwbContainerElementRef, lArea) then
      Exit;

    Result := Supports(lArea.ElementBySignature['RPLD'], IwbContainerElementRef, aPoints);
  end;

begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then
  try
    var lMainRecord: IwbMainRecord;
    if not wbTryGetContainingMainRecord(aElement, lMainRecord) then
      Exit;

    var lMaster := lMainRecord.Master;
    if not Assigned(lMaster) then
      Exit;

    var lPoints: IwbContainerElementRef;
    if not Supports(aElement, IwbContainerElementRef, lPoints) then
      Exit;

    var lArea := aElement.Container;
    var lAreaIdx := lArea.Container.IndexOf(lArea);

    var lMasterPoints: IwbContainerElementRef;
    if not TryGetPoints(lMaster, lAreaIdx, lMasterPoints) then
      for var lOverrideIdx := 0 to Pred(lMaster.OverrideCount) do
      begin
        var lOverride := lMaster.Overrides[lOverrideIdx];
        if lOverride.Equals(lMainRecord) then
          Exit;

        if TryGetPoints(lOverride, lAreaIdx, lMasterPoints) then
          Break;
      end;

    if not Assigned(lMasterPoints) then
      Exit;

    if SignedArea(lPoints) * SignedArea(lMasterPoints) < 0 then
      lPoints.ReverseElements;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbScrollCastAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    if aElement.NativeValue <> 3 then
      aElement.NativeValue := 3;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbScrollTypeAfterLoad(const aElement: IwbElement);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    if aElement.NativeValue <> 0 then
      aElement.NativeValue := 0;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbSOUNAfterLoad(const aElement: IwbElement);
begin
  if aElement.ContextObj.BeginInternalEdit then try
    if not Assigned(aElement) then
      Exit;

    var lMainRecord : IwbMainRecord;
    if not Supports(aElement, IwbMainRecord, lMainRecord) then
      Exit;

    if lMainRecord.ElementExists['SNDD'] then begin

      if not Assigned(lMainRecord.ElementBySignature['SNDX']) then
        lMainRecord.Add('SNDX', True);

      var lSNDX := lMainRecord.ElementBySignature['SNDX'] as IwbContainerElementRef;
      var lSNDD := lMainRecord.ElementBySignature['SNDD'] as IwbContainerElementRef;

      for var i := 0 to Pred(lSNDD.ElementCount) do begin
        lSNDX.Elements[i].Assign(Low(Integer), lSNDD.Elements[i], False);
      end;

      lMainRecord.RemoveElement('SNDD');
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbWorldAfterLoad(const aElement: IwbElement);

  function OutOfRange(aValue: Integer; aRange: Integer = 256): Boolean;
  begin
    Result := (aValue < -aRange) or (aValue > aRange);
  end;

begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit then try
    wbWorldAfterSet(aElement, 0, 1);
  finally
    wbEndInternalEdit;
  end;

  var lMainRecord : IwbMainRecord;
  if not Supports(aElement, IwbMainRecord, lMainRecord) then
    Exit;

  // large values in worldspace bounds cause stutter and performance issues in game (reported by Arthmoor)
  // CK can occasionally set them wrong, so make a warning
  var lContainerElementRef : IwbContainerElementRef;
  if Supports(lMainRecord.ElementByName['Worldspace Bounds'], IwbContainerElementRef, lContainerElementRef) then
    if OutOfRange(StrToIntDef(lContainerElementRef.ElementEditValues['NAM0\X'], 0)) or
       OutOfRange(StrToIntDef(lContainerElementRef.ElementEditValues['NAM0\Y'], 0)) or
       OutOfRange(StrToIntDef(lContainerElementRef.ElementEditValues['NAM9\X'], 0)) or
       OutOfRange(StrToIntDef(lContainerElementRef.ElementEditValues['NAM9\Y'], 0))
    then
      wbProgressCallback('<Warning: Worldspace Bounds in ' + lMainRecord.Name + ' are abnormally large and can cause performance issues in game>');
end;

{>>> After Set Callbacks <<<} //23

procedure wbActorSoundsAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if wbCopyIsRunning > 0 then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then
  try
    wbActorSoundsSyncFlag(aElement);
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbActorSoundsInheritAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if wbCopyIsRunning > 0 then
    Exit;

  if aElement.NativeValue = 0 then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then
  try
    var lSounds := wbGetActorSounds(lMainRecord);
    if Assigned(lSounds) then
      lSounds.Remove;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbACBSLevelMultAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    if aElement.Name = 'Level Mult' then begin
      if aNewValue > 10000 then
        aElement.NativeValue := 10000;

      if aNewValue < 100 then
        aElement.NativeValue := 100;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbBOOKDataFlagsAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    wbUpdateSameParentUnions(aElement, aOldValue, aNewValue);

    var lNativeValue := aElement.NativeValue;
    if ((aOldValue and $1) = 0) and ((aNewValue and $1) <> 0) then
      if aNewValue and $4 <> 0 then
        aElement.NativeValue := lNativeValue xor $4;

    if ((aOldValue and $4) = 0) and ((aNewValue and $4) <> 0) then
      if aNewValue and $1 <> 0 then
        aElement.NativeValue := lNativeValue xor $1;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbConditionTypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    var lContainerElementRef : IwbContainerElementRef;
    if not Supports(aElement, IwbContainerElementRef, lContainerElementRef) then
      Exit;

    // reset value if "use global" has changed
    var OldValue := aOldValue and 4;
    var NewValue := aNewValue and 4;
    if OldValue <> NewValue then
      lContainerElementRef.ElementNativeValues['..\Comparison Value'] := 0;

    if (aNewValue and 2) and aElement.GameDefObj.IsFallout3 and (wbAssignDepth < 2) then begin
      lContainerElementRef.ElementNativeValues['..\Run On'] := 1;
      if Integer(lContainerElementRef.ElementNativeValues['..\Run On']) = 1 then
        aElement.NativeValue := Byte(aNewValue) and not 2;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbConditionRunOnAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    if aNewValue <> 2 then
      aElement.Container.ElementNativeValues['Reference'] := 0;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbIdleMarkerPNAMAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    if Assigned(aElement.ContainingMainRecord.ElementBySignature[QNAM]) then
      aElement.ContainingMainRecord.ElementBySignature[QNAM].Remove;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbIdleMarkerQNAMAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    if Assigned(aElement.ContainingMainRecord.ElementBySignature[PNAM]) then
      aElement.ContainingMainRecord.ElementBySignature[PNAM].Remove;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbLCTNCellAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  var lLinksTo := aElement.LinksTo as IwbMainRecord;
  if Assigned(lLinksTo) and (lLinksTo.Signature = CELL) then
  begin
    var lContainer := aElement.Container as IwbContainerElementRef;
    if not Assigned(lContainer) then
      Exit;

    if aElement.ContextObj.BeginInternalEdit(True) then try
      lContainer.ElementNativeValues['Grid X'] := 32767;
      lContainer.ElementNativeValues['Grid Y'] := 32767;
    finally
      wbEndInternalEdit;
    end;
  end;
end;

procedure wbMESGDNAMAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    var lMainRecord := aElement.ContainingMainRecord;
    if not Assigned(lMainRecord) then
      Exit;

    if (aElement.NativeValue and 1) <> 0 then
      lMainRecord.RemoveElement('TNAM')
    else
      lMainRecord.Add('TNAM', True);
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPACKDataInputTypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  var lContainer: IwbContainerElementRef;
  if not Supports(aElement.Container, IwbContainerElementRef, lContainer) then
    Exit;

  var lStructDef: IwbSubRecordStructDef;
  if not Supports(lContainer.Def, IwbSubRecordStructDef, lStructDef) then
    Exit;

  var lSignature: TwbSignature;
  case IndexText(aElement.EditValue, [
    'Bool',
    'Float',
    'Int',
    'Location',
    'ObjectList',
    'Scene',
    'SingleRef',
    'TargetSelector',
    'Topic'])
  of
    0,1,2,4: lSignature := CNAM;
    3:       lSignature := PLDT;
    5:       lSignature := STSC;
    6,7:     lSignature := PTDA;
    8:       lSignature := if aElement.ContainingMainRecord.Version <= 19 then TPIC else PDTO;
  else
    Exit;
  end;

  if aElement.ContextObj.BeginInternalEdit(True) then
  try
    var lHasData := False;
    for var lIndex := Pred(lContainer.ElementCount) downto 0 do
    begin
      var lData: IwbHasSignature;
      if not Supports(lContainer.Elements[lIndex], IwbHasSignature, lData) or (lData.Signature = ANAM) then
        Continue;

      if lData.Signature <> lSignature then
        lData.Remove
      else
      begin
        if lSignature = CNAM then
          lData.SetToDefault;

        lHasData := True;
      end;
    end;

    if lHasData or (wbCopyIsRunning > 0) then
      Exit;

    for var lMemberIdx := 0 to Pred(lStructDef.MemberCount) do
      for var lTemplate in lContainer.GetAssignTemplates(lMemberIdx) do
      begin
        var lTemplateDef: IwbSignatureDef;
        if Supports(lTemplate.Def, IwbSignatureDef, lTemplateDef) and (lTemplateDef.DefaultSignature = lSignature) then begin
          lContainer.Assign(lMemberIdx, lTemplate, False);
          Exit;
        end;
      end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPACKDateAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  var MainRecord := aElement.GetContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    var lMonth := aElement.Container.ElementByName['Month'];
    var lMonthVal :Integer := lMonth.NativeValue;
    if MainRecord.Version < 122 then
      lMonthVal := Succ(lMonthVal);

    var lMaxDate : Cardinal;
    case lMonthVal of
      2: lMaxDate := 28;
      4,6,9,11: lMaxDate := 30;
      else
      lMaxDate := 31;
    end;

    if aElement.NativeValue > lMaxDate then
      aElement.NativeValue := lMaxDate;
    if aElement.NativeValue < 0 then
      aElement.NativeValue := 0;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPACKProcedureTreeTypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if (VarToStr(aOldValue) = '') or VarSameValue(aOldValue, aNewValue) then
    Exit;

  if wbCopyIsRunning > 0 then
    Exit;

  var lBranch: IwbContainerElementRef;
  if not Supports(aElement.Container, IwbContainerElementRef, lBranch) then
    Exit;

  var lBranchDef: IwbSubRecordStructDef;
  if not Supports(lBranch.Def, IwbSubRecordStructDef, lBranchDef) then
    Exit;

  for var lMemberIdx := 0 to Pred(lBranchDef.MemberCount) do
  begin
    if not SameText(lBranchDef.Members[lMemberIdx].Name, 'Branch Data') then
      Continue;

    var lTemplates := lBranch.GetAssignTemplates(lMemberIdx);
    if Length(lTemplates) <> 1 then
      Exit;

    var lOldData := lBranch.ElementBySortOrder[lMemberIdx] as IwbContainerElementRef;
    if Assigned(lOldData) and lOldData.Def.Equals(lTemplates[0].Def) then
      Exit;

    if aElement.ContextObj.BeginInternalEdit(True) then try
      if Assigned(lOldData) then
        lOldData.SortOrder := High(Integer);

      var lNewData := lBranch.Assign(lMemberIdx, lTemplates[0], False) as IwbContainerElementRef;
      if not Assigned(lOldData) then
        Exit;

      var lNewDataDef := lNewData.Def as IwbSubRecordStructDef;
      for var lDataIdx := 0 to Pred(lNewDataDef.MemberCount) do
        for var lOldIdx := 0 to Pred(lOldData.ElementCount) do
          if SameText(lOldData.Elements[lOldIdx].Def.Name, lNewDataDef.Members[lDataIdx].Name) then
            lNewData.Assign(lDataIdx, lOldData.Elements[lOldIdx], False);

      lOldData.Remove;
    finally
      wbEndInternalEdit;
    end;

    Exit;
  end;
end;

procedure wbPERKNumRanksAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then
  try
    if aElement.NativeValue = 0 then
      aElement.NativeValue := 1;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPERKPRKETypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    var lContainerElementRef : IwbContainerElementRef;
    if not Supports(aElement.Container, IwbContainerElementRef, lContainerElementRef) then
      Exit;

    if not Supports(lContainerElementRef.Container, IwbContainerElementRef, lContainerElementRef) then
      Exit;

    lContainerElementRef.RemoveElement('DATA');
    lContainerElementRef.Add('DATA', True);
    lContainerElementRef.RemoveElement('Perk Conditions');
    lContainerElementRef.RemoveElement('Entry Point Function Parameters');
    lContainerElementRef.RemoveElement('Function Parameters');

    if not (aNewValue = 2) then
      Exit;

    lContainerElementRef.Add('EPFT', True);
    lContainerElementRef.ElementNativeValues['DATA\Entry Point\Function'] := 2;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbPERKPRUCAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    if aElement.NativeValue > 255 then
      aElement.NativeValue := 255;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbRACEHeadDataAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then
  try
    var lHeadData: IwbContainerElementRef;
    if Supports(aElement, IwbContainerElementRef, lHeadData) then
      wbRACEHeadDataNormalizeMarkers(lHeadData);
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbSceneActionTypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if not (VarIsOrdinal(aOldValue) and VarIsOrdinal(aNewValue)) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  var lContainer: IwbContainerElementRef;
  if not Supports(aElement.Container, IwbContainerElementRef, lContainer) then
    Exit;

  var lStructDef: IwbSubRecordStructDef;
  if not Supports(lContainer.Def, IwbSubRecordStructDef, lStructDef) then
    Exit;

  for var lIndex := 0 to Pred(lStructDef.MemberCount) do
    if SameText(lStructDef.Members[lIndex].Name, 'Type Specific Action') then begin
      var lDataElement := lContainer.ElementBySortOrder[lIndex];
      if Assigned(lDataElement) and (lDataElement.Name <> aElement.Value) then
        lDataElement.Remove;
      Exit;
    end;
end;

procedure wbScriptFragmentsQuestScriptNameAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if aOldValue <> aNewValue then
    if (aOldValue = '') <> (aNewValue = '') then begin
      var lContainer : IwbContainerElementRef;
      if Supports(aElement.Container, IwbContainerElementRef, lContainer) then
        lContainer.ElementByName['Script'].SetToDefault;
    end;
end;

procedure wbScriptPropertyTypeAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if aOldValue <> aNewValue then begin
    var lContainer : IwbContainerElementRef;
    if Supports(aElement.Container, IwbContainerElementRef, lContainer) then
      lContainer.ElementByName['Value'].SetToDefault;
  end;
end;

function wbQUSTAliasIDElement(const aAlias: IwbElement; out aSignature: TwbSignature): IwbElement;
var
  lAlias        : IwbContainerElementRef;
  lHasSignature : IwbHasSignature;
begin
  Result := nil;
  FillChar(aSignature, SizeOf(aSignature), 0);
  if not Supports(aAlias, IwbContainerElementRef, lAlias) or not Supports(lAlias.ElementBySortOrder[0], IwbHasSignature, lHasSignature) then
    Exit;
  aSignature := lHasSignature.Signature;
  if (aSignature = ALST) or (aSignature = ALLS) or (aSignature = ALCS) then
    Result := lHasSignature as IwbElement;
end;

// -1 for an element that is not there or holds no number
function wbNumberOf(const aElement: IwbElement): Int64;
begin
  Result := -1;
  if not Assigned(aElement) then
    Exit;
  var lValue := aElement.NativeValue;
  if VarIsOrdinal(lValue) then
    Result := lValue;
  if Result >= High(Cardinal) then
    Result := -1;
end;

function wbQUSTAliasID(const aAlias: IwbElement; out aSignature: TwbSignature): Int64;
begin
  Result := wbNumberOf(wbQUSTAliasIDElement(aAlias, aSignature));
end;

// a collection of Starfield holds its alias: -1 for every other entry
function wbQUSTInnerAliasID(const aAlias: IwbElement): Int64;
var
  lCollection : IwbContainerElementRef;
  lSignature  : TwbSignature;
begin
  Result := -1;
  if Supports(aAlias, IwbContainerElementRef, lCollection) and Assigned(wbQUSTAliasIDElement(aAlias, lSignature)) and (lSignature = ALCS) then
    Result := wbQUSTAliasID(lCollection.ElementBySignature[ALST], lSignature);
end;

// a collection's alias has the collection's ID: in Starfield it stands inside the collection, before that it is the entry behind it
function wbQUSTAliasStandsBehindCollection(const aElement: IwbElement): Boolean;
begin
  Result := not aElement.GameDefObj.IsStarfield;
end;

procedure wbQUSTAliasAfterAdd(const aEntry: IwbElement);
var
  lAliases   : IwbContainerElementRef;
  lQuest     : IwbContainerElementRef;
  lSignature : TwbSignature;
  lOther     : TwbSignature;
begin
  if wbCopyIsRunning > 0 then
    Exit;
  if not Supports(aEntry.Container, IwbContainerElementRef, lAliases) or not Supports(lAliases.Container, IwbContainerElementRef, lQuest) then
    Exit;
  var lID := wbQUSTAliasIDElement(aEntry, lSignature);
  if not Assigned(lID) then
    Exit;

  var lNew := Max(0, wbNumberOf(lQuest.ElementBySignature[ANAM]));
  for var i := 0 to Pred(lAliases.ElementCount) do begin
    var lEntry := lAliases.Elements[i];
    if lEntry.Equals(aEntry) then
      Continue;
    var lTaken := wbQUSTAliasID(lEntry, lOther);
    if (lOther = ALCS) and (lSignature = ALST) and (i = lAliases.ElementCount - 2) and wbQUSTAliasStandsBehindCollection(aEntry) then
      lNew := Max(0, lTaken)
    else
      lNew := Max(lNew, Succ(Max(lTaken, wbQUSTInnerAliasID(lEntry))));
  end;
  if (lNew > 0) and (lNew < High(Cardinal)) then
    lID.NativeValue := lNew;
end;

procedure wbSCENActionAfterAdd(const aEntry: IwbElement);
var
  lAction  : IwbContainerElementRef;
  lActions : IwbContainerElementRef;
  lScene   : IwbContainerElementRef;
  lOther   : IwbContainerElementRef;
begin
  if wbCopyIsRunning > 0 then
    Exit;
  if not Supports(aEntry, IwbContainerElementRef, lAction) or not Supports(lAction.Container, IwbContainerElementRef, lActions) or not Supports(lActions.Container, IwbContainerElementRef, lScene) then
    Exit;

  var lNew := Max(0, wbNumberOf(lScene.ElementBySignature[INAM]));
  for var i := 0 to Pred(lActions.ElementCount) do
    if Supports(lActions.Elements[i], IwbContainerElementRef, lOther) and not lOther.Equals(aEntry) then
      lNew := Max(lNew, wbNumberOf(lOther.ElementBySignature[INAM]));
  Inc(lNew);
  if lNew >= High(Cardinal) then
    Exit;

  lScene.ElementNativeValues['INAM'] := lNew;
  var lIndex := lAction.Add('INAM', True);
  if Assigned(lIndex) then
    lIndex.NativeValue := lNew;
end;

procedure wbQUSTAliasesAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  lAliases    : IwbContainerElementRef;
  lCollection : IwbContainerElementRef;
  lQuest      : IwbContainerElementRef;
  lSignature  : TwbSignature;
begin
  if (wbCopyIsRunning > 0) or wbIsInternalEdit then
    Exit;
  if not Supports(aElement, IwbContainerElementRef, lAliases) or not Supports(lAliases.Container, IwbContainerElementRef, lQuest) then
    Exit;

  var lHighest: Int64 := -1;
  for var i := 0 to Pred(lAliases.ElementCount) do begin
    var lID := wbQUSTAliasID(lAliases.Elements[i], lSignature);
    lHighest := Max(lHighest, Max(lID, wbQUSTInnerAliasID(lAliases.Elements[i])));
    if (lID > 0) and (lSignature = ALCS) and Supports(lAliases.Elements[i], IwbContainerElementRef, lCollection) then begin
      var lInner := wbQUSTAliasIDElement(lCollection.ElementBySignature[ALST], lSignature);
      // a new one, which has no name yet
      if (wbNumberOf(lInner) = 0) and ((lCollection.ElementBySignature[ALST] as IwbContainerElementRef).ElementEditValues['ALID'] = '') then
        lInner.NativeValue := lID;
    end;
  end;

  var lNext := lQuest.ElementBySignature[ANAM];
  if Assigned(lNext) and (wbNumberOf(lNext) <= lHighest) then
    lNext.NativeValue := Succ(lHighest);
end;

procedure wbUpdateSameParentUnions(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    var lContainerElementRef : IwbContainerElementRef;
    if not Supports(aElement.Container, IwbContainerElementRef, lContainerElementRef) then
      Exit;

    for var lElementIdx := 0 to Pred(lContainerElementRef.ElementCount) do
      //will trigger Unions to re-evaluate their type and fix themselves
      var lResolvedDef := lContainerElementRef.Elements[lElementIdx].ResolvedValueDef;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbWorldAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    var lContainerElementRef : IwbContainerElementRef;
    if not Supports(aElement, IwbContainerElementRef, lContainerElementRef) then
      Exit;

    var lGameDef := aElement.GameDefObj;
    if lGameDef.IsOblivion then
	    if Assigned(lContainerElementRef.RecordBySignature[WNAM]) then begin
	      lContainerElementRef.RemoveElement(CNAM);
		    lContainerElementRef.RemoveElement(NAM2);
		    lContainerElementRef.RemoveElement(ICON);
		    lContainerElementRef.RemoveElement(MNAM);
	    end else begin
        lContainerElementRef.Add(CNAM);
	      lContainerElementRef.Add(NAM2);
		    lContainerElementRef.Add(MNAM);
	    end
    else
      if Assigned(lContainerElementRef.ElementByName['Parent Worldspace']) then begin
        var lFlags := lContainerElementRef.ElementNativeValues['Parent Worldspace\PNAM'];
        if lFlags and $01 = 1 then
          lContainerElementRef.RemoveElement(DNAM)
        else
          lContainerElementRef.Add(DNAM);

        if lFlags and $02 = 2 then
          lContainerElementRef.RemoveElement('LOD Data')
        else
          lContainerElementRef.Add('LOD Data');

        if lFlags and $04 = 4 then begin
          if lGameDef.IsFallout3 then
            lContainerElementRef.RemoveElement('Icon')
          else
            lContainerElementRef.RemoveElement(ICON);
          lContainerElementRef.RemoveElement(MNAM);
        end else
          lContainerElementRef.Add(MNAM);

        if lFlags and $08 = 8 then
          lContainerElementRef.RemoveElement(NAM2)
        else
          lContainerElementRef.Add(NAM2);

        if lFlags and $10 = 16 then
          lContainerElementRef.RemoveElement(CNAM)
        else if not lGameDef.IsStarfield then
          lContainerElementRef.Add(CNAM);

        if lGameDef.IsFallout3 and (lFlags and $20 = 32) then
            lContainerElementRef.RemoveElement(INAM)
          else
            lContainerElementRef.Add(INAM);

      end else begin
        lContainerElementRef.Add(DNAM);
        lContainerElementRef.Add('LOD Data');
        lContainerElementRef.Add(MNAM);
        lContainerElementRef.Add(NAM2);
        if not lGameDef.IsStarfield then
          lContainerElementRef.Add(CNAM);
        if lGameDef.IsFallout3 then
          lContainerElementRef.Add(INAM);
      end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbWwiseKeywordMappingTemplateAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) then
    Exit;

  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  var lContainer := aElement.Container;
  if not Assigned(lContainer) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    var lSounds := lContainer.ElementByPath['Sound Mappings'];
    if Assigned(lSounds) then
      lSounds.Remove;
  finally
    wbEndInternalEdit;
  end;
end;

{>>> Count Callbacks <<<} //8

function wbMHDTColumnsCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
var
  Container  : IwbDataContainer;
  Element    : IwbElement;
  MinX, MaxX : Integer;
begin
  Result := 0;

  if not Supports(aElement.Container, IwbDataContainer, Container) then
    Exit;

  if not Supports(Container.Container, IwbDataContainer, Container) then
    Exit;

  if not Assigned(Container.ElementByPath['Dimensions\Min\X']) then
    if not Supports(Container.Container, IwbDataContainer, Container) then
      Exit;

  Element := Container.ElementByPath['Dimensions\Min\X'];
  if not Assigned(Element) then
    Exit;
  MinX := Element.NativeValue;

  Element := Container.ElementByPath['Dimensions\Max\X'];
  if not Assigned(Element) then
    Exit;
  MaxX := Element.NativeValue;

  Result := MaxX - MinX + 1;
end;

function wbNavmeshGridCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
begin
  var lContainer := aElement.Container;
  if not Assigned(lContainer) then
    Exit(0);

  var lGridSizeElement := lContainer.ElementByName['Divisor'];
  if not Assigned(lGridSizeElement) then
    Exit(0);

  var lGridSize: Integer := lGridSizeElement.NativeValue;
  if (lGridSize < 0) or (lGridSize > 12) then
    Exit(0);

  Result := lGridSize * lGridSize;
end;

function wbScriptFragmentsInfoCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var lContainer := aElement.Container;
  if not Assigned(lContainer) then
     Exit;

  var lFlagValue := lContainer.ElementByName['Flags'].NativeValue;
  for var i := 0 to 1 do begin
    if (lFlagValue and 1) = 1 then
      Inc(Result);

    lFlagValue := lFlagValue shr 1;
  end;
end;

function wbScriptFragmentsPackCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var lContainer := aElement.Container;
  if not Assigned(lContainer) then
    Exit;

  var lFlagsValue := lContainer.ElementByName['Flags'].NativeValue;
  for var i := 0 to 2 do begin
    if (lFlagsValue and 1) = 1 then
      Inc(Result);

    lFlagsValue := lFlagsValue shr 1;
  end;
end;

function wbScriptFragmentsSceneCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var lContainer := aElement.Container;
  if not Assigned(lContainer) then
    Exit;

  var lFlagsValue := lContainer.ElementByName['Flags'].NativeValue;
  for var i := 0 to 1 do begin
    if (lFlagsValue and 1) = 1 then
      Inc(Result);

    lFlagsValue := lFlagsValue shr 1;
  end;
end;

function wbWeatherCloudColorsCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
var
  MainRecord : IwbMainRecord;
  Version    : Cardinal;
begin
  Result := 0;
  if Assigned(aElement) then begin
    MainRecord := aElement.ContainingMainRecord;
    if Assigned(MainRecord) then begin
      Version := MainRecord.Version;
      if Version >= 35 then begin
        Result := 32;
      end else begin
        Result := 4;
      end;
    end;
  end;
end;

function wbWorldColumnsCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
var
  Container  : IwbDataContainer;
  Element    : IwbElement;
  MinX, MaxX : Single;
begin
  Result := 0;

  if not Supports(aElement.Container, IwbDataContainer, Container) then
    Exit;

  if not Supports(Container.Container, IwbDataContainer, Container) then
    Exit;

  if not Assigned(Container.ElementByPath['Worldspace Bounds\NAM0\X']) then
    if not Supports(Container.Container, IwbDataContainer, Container) then
      Exit;

  Element := Container.ElementByPath['Worldspace Bounds\NAM0\X'];
  if not Assigned(Element) then
    Exit;

  MinX := Element.NativeValue;

  if (MinX = Single.MaxValue) or (MinX = Single.MinValue) then
     MinX := 0;

  Element := Container.ElementByPath['Worldspace Bounds\NAM9\X'];
  if not Assigned(Element) then
    Exit;
  MaxX := Element.NativeValue;
  if (MaxX = Single.MaxValue) or (MaxX = Single.MinValue) then
     MaxX := 0;

  Result := Round(MaxX) - Round(MinX) + 1;
end;

function wbWorldRowsCounter(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
var
  Container  : IwbDataContainer;
  Element    : IwbElement;
  MinY, MaxY : Single;
begin
  Result := 0;

  if not Supports(aElement.Container, IwbDataContainer, Container) then
    Exit;

  if not Supports(Container.Container, IwbDataContainer, Container) then
    Exit;

  Element := Container.ElementByPath['Worldspace Bounds\NAM0\Y'];
  if not Assigned(Element) then
    Exit;
  MinY := Element.NativeValue;
  if (MinY = Single.MaxValue) or (MinY = Single.MinValue) then
     MinY := 0;

  Element := Container.ElementByPath['Worldspace Bounds\NAM9\Y'];
  if not Assigned(Element) then
    Exit;
  MaxY := Element.NativeValue;
  if (MaxY = Single.MaxValue) or (MaxY = Single.MinValue) then
     MaxY := 0;

  Result := Round(MaxY) - Round(MinY) + 1;
end;

{>>> Flag Don't Show Callbacks <<<} //8

function wbFlagREFRInteriorDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lCell := lMainRecord.ElementLinksTo['Cell'] as IwbMainRecord;
  if not Assigned(lCell) then
    Exit;

  if (lCell.ElementNativeValues['DATA'] and $1) <> 0 then
    Exit(True);
end;

function wbFlagNavmeshFilterDontSHow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;
  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;
  var lStarfield := aElement.GameDefObj.IsStarfield;
  var lFlags := lMainRecord.Flags._Flags;
  Result := (lFlags and $8000000 <> 0)
         or ((lFlags and $10000000 <> 0) and lStarfield)
         or ((lFlags and $20000000 <> 0) and lStarfield)
         or (lFlags and $40000000 <> 0);
end;

function wbFlagNavmeshBoundingBoxDontSHow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;
  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;
  var lStarfield := aElement.GameDefObj.IsStarfield;
  var lFlags := lMainRecord.Flags._Flags;
  Result := (lFlags and $4000000 <> 0)
         or ((lFlags and $10000000 <> 0) and lStarfield)
         or ((lFlags and $20000000 <> 0) and lStarfield)
         or (lFlags and $40000000 <> 0);
end;

function wbFlagNavmeshOnlyCutDontSHow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;
  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;
  var lFlags := lMainRecord.Flags._Flags;
  Result := (lFlags and $4000000 <> 0)
         or (lFlags and $8000000 <> 0)
         or (lFlags and $20000000 <> 0)
         or (lFlags and $40000000 <> 0);
end;

function wbFlagNavmeshIgnoreErosionDontSHow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;
  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;
  var lFlags := lMainRecord.Flags._Flags;
  Result := (lFlags and $4000000 <> 0)
         or (lFlags and $8000000 <> 0)
         or (lFlags and $10000000 <> 0)
         or (lFlags and $40000000 <> 0);
end;

function wbFlagNavmeshGroundDontSHow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;
  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;
  var lStarfield := aElement.GameDefObj.IsStarfield;
  var lFlags := lMainRecord.Flags._Flags;
  Result := (lFlags and $4000000 <> 0)
         or (lFlags and $8000000 <> 0)
         or ((lFlags and $10000000 <> 0) and lStarfield)
         or ((lFlags and $20000000 <> 0) and lStarfield);
end;

function wbFlagPartialFormDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;
  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;
  if lMainRecord.IsPartialForm then
    Exit;
  Result := not lMainRecord.CanBePartial;
end;

function wbFlagREFRSkyMarkerDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lNAME := lMainRecord.ElementLinksTo['NAME'] as IwbMainRecord;
  if not Assigned(lNAME) then
    Exit;

  if (lNAME.Flags._Flags and $1000000) = 0 then
    Exit(True);
end;

{>>> Don't Show Callbacks <<<} //26

function wbActorSoundsDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  Result := wbActorInheritsSounds(lMainRecord) and not Assigned(wbGetActorSounds(lMainRecord));
end;

function wbAlwaysDontShow(const aElement: IwbElement): Boolean;
begin
  Result := True;
end;

function wbMissingDontShow(const aElement: IwbElement): Boolean;
begin
  // a member no version has is asked for with the record around it
  Result := not Assigned(aElement) or (aElement.ElementType = etMainRecord);
end;

function wbBookTeachesDontSHow(const aElement: IwbElement): Boolean;
begin
  var lFlags := aElement.Container.ElementByName['Flags'].NativeValue;
  Result := (
    ((lFlags and $1) = 0) and
    ((lFlags and $4) = 0)
    );
end;

function wbCellInteriorDontShow(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues[IfThen(aElement.GameDefObj.IsMorrowind, 'DATA\Flags', 'DATA')] and 1 = 1);
end;

function wbCellExteriorDontShow(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues[IfThen(aElement.GameDefObj.IsMorrowind, 'DATA\Flags', 'DATA')] and 1 = 0);
end;

function wbIdleMarkerPNAMDontShow(const aElement: IwbElement): Boolean;
begin
  Result := Assigned(aElement.ContainingMainRecord.ElementBySignature[QNAM]);
end;

function wbIdleMarkerQNAMDontShow(const aElement: IwbElement): Boolean;
begin
  Result := Assigned(aElement.ContainingMainRecord.ElementBySignature[PNAM]);
end;

function wbLIGHCarryDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lDATA := lMainRecord.ElementBySignature[DATA] as IwbContainerElementRef;
  if not Assigned(lData) then
    Exit;

  var lFlags := lDATA.ElementByName['Flags'];
  if not Assigned(lFlags) then
    Exit;

     {Can Be Carried}
  if (lFlags.NativeValue and $2) = 0 then
    Result := True;
end;

function wbLIGHFalloffDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lDATA := lMainRecord.ElementBySignature[DATA] as IwbContainerElementRef;
  if not Assigned(lData) then
    Exit;

  var lFlags := lDATA.ElementByName['Flags'];
  if not Assigned(lFlags) then
    Exit;

  var lFlagsValue := lFlags.NativeValue;
      {Shadow Spotlight}              {Shadow Hemisphere}
  if (((lFlagsValue and $400) = 0) and ((lFlagsValue and $800) = 0)) then
    if (not (gcCommunityShaders in aElement.GameDefObj.Capabilities)) or ((lFlagsValue and $4000) = 0) then
      Result := True;
end;

function wbLIGHFlickerDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lDATA := lMainRecord.ElementBySignature[DATA] as IwbContainerElementRef;
  if not Assigned(lData) then
    Exit;

  var lFlags := lDATA.ElementByName['Flags'];
  if not Assigned(lFlags) then
    Exit;

  var lFlagsValue := lFlags.NativeValue;
  if ((lFlagsValue and   $8) = 0) and
     ((lFlagsValue and  $40) = 0) and
     ((lFlagsValue and  $80) = 0) and
     ((lFlagsValue and $100) = 0)
  then
    Result := True;
end;

function wbLIGHShadowSpotDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lDATA := lMainRecord.ElementBySignature[DATA] as IwbContainerElementRef;
  if not Assigned(lData) then
    Exit;

  var lFlags := lDATA.ElementByName['Flags'];
  if not Assigned(lFlags) then
    Exit;

  var lFlagsValue := lFlags.NativeValue;
     {Shadow Spotlight}
  if (lFlagsValue and $400) = 0 then
    if (not (gcCommunityShaders in aElement.GameDefObj.Capabilities)) or ((lFlagsValue and $4000) = 0) then
      Result := True;
end;

function wbMESGTNAMDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  if (lMainRecord.ElementNativeValues['DNAM'] and 1) <> 0 then
    Result := True;
end;

function wbModelInfoDontShow(const aElement: IwbElement): Boolean;
begin
  if gcModelTextureFileHashList in aElement.GameDefObj.Capabilities then
    Exit(False);

  Result := True;

  if not Assigned(aElement) then
    Exit;

  var MainRecord := aElement.GetContainingMainRecord;

  if not Assigned(MainRecord) then
    Exit;

  Result := MainRecord.Version < 38;
end;

function wbLCTNCellDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lContainer := aElement.Container;
  if not Assigned(lContainer) then
    Exit;

  var lLocation := lContainer.ElementByName['World/Cell'];
  if not Assigned(lLocation) then
    Exit;

  var lMainRecord := lLocation.LinksTo as IwbMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  Result := lMainRecord.Signature = CELL;
end;

function wbPACKFlagOverridesDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lContainer: IwbContainerElementRef;
  if not wbTryGetContainerByName(aElement, lContainer, 'Branch Data') then
    Exit;

  var lBranches := lContainer.ElementByName['Branches'] as IwbContainerElementRef;
  if not Assigned(lBranches) then
    Exit;

  var lBranch := lBranches[Pred(lBranches.ElementCount)] as IwbContainerElementRef;;
  if not Assigned(lBranch) then
    Exit;

  var lANAM := lBranch.ElementBySignature[ANAM];
  if not Assigned(lANAM) then
    Exit;

  var lType := lANAM.EditValue;

  while not MatchText(lType, ['Procedure', 'Simultaneous']) do
  begin
    lBranches := lBranch.ElementByName['Branches'] as IwbContainerElementRef;
    if not Assigned(lBranches) then
      Exit;

    lBranch := lBranches[Pred(lBranches.ElementCount)] as IwbContainerElementRef;
    if not Assigned(lBranch) then
      Exit;

    lANAM := lBranch.ElementBySignature[ANAM];
    if not Assigned(lANAM) then
      Exit;

    lType := lANAM.EditValue;
  end;

  var lPFOIndex :=
  if lType = 'Procedure' then
    3
  else
    2;

  var lBranchData := lBranch.ElementByName['Branch Data'] as IwbContainerElementRef;
  if not Assigned(lBranchData) then
    Exit;

  var lPFO := lBranchData.ElementByMemoryOrder[lPFOIndex];

  if not Assigned(lPFO) then
    Result := True;
end;

function wbPACKTemplateDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  if lMainRecord.ElementNativeValues['PKCU\Package Template'] <> 0 then
    Result := True;
end;

function wbREGNGrassDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbGetREGNType(aElement) <> 6;
end;

function wbREGNImposterDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbGetREGNType(aElement) <> 8;
end;

function wbREGNLandDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbGetREGNType(aElement) <> 5;
end;

function wbREGNMapDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbGetREGNType(aElement) <> 4;
end;

function wbREGNObjectsDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbGetREGNType(aElement) <> 2;
end;

function wbREGNSoundDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbGetREGNType(aElement) <> 7;
end;

function wbREGNWeatherDontShow(const aElement: IwbElement): Boolean;
begin
  Result := wbGetREGNType(aElement) <> 3;
end;

function wbTemplateActorDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;

  if not Assigned(aElement) then
    Exit;

  var lSubRecord: IwbContainerElementRef;
  if not Supports(aElement.ContainingSubRecord, IwbContainerElementRef, lSubRecord) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lTemplateFlags := Cardinal(lMainRecord.ElementNativeValues['ACBS\Template Flags']);
  if lTemplateFlags = 0 then
    Exit(True);

  var shrInt := -1;
  for var lIdx := 0 to Pred(lSubRecord.ElementCount) do
    if aElement.Equals(lSubRecord.Elements[lIdx]) then
    begin
      shrInt := lIdx;
      Break;
    end;

  if shrInt < 0 then
    Exit;

  Result := ((lTemplateFlags shr shrInt) and 1) = 0;
end;

function wbTemplateActorsDontShow(const aElement: IwbElement): Boolean;
begin
  Result := False;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  Result := Cardinal(lMainRecord.ElementNativeValues['ACBS\Template Flags']) = 0;
end;

function wbWorldXWEMDontShow(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues['DATA'] and 1 = 0);
end;

{>>> Float Normalizers <<<} //1

function wbNormalizeToRange(aMin, aMax: Extended): TwbFloatNormalizer;
begin
  Result := function(const aElement: IwbElement; aFloat: Extended): Extended
  begin
    if aFloat < aMin then
      Result := aMin
    else if aFloat > aMax then
      Result := aMax
    else
      Result := aFloat;
  end;
end;

{>>> Get Conflict Priority Callbacks <<<} //3

type
  // VHGT: Offset, then for each point the step from the one before it in its row, for the first one from the row before, in units of 8; held, each point has its height
  TwbLandHeightsCodec = class(TInterfacedObject, IwbSubRecordCodec)
  private
    lhPoints    : Integer;
    lhStoredDef : IwbValueDef;
  protected
    type
      TPointProc = reference to procedure(aRow, aColumn: Integer; const aHeight: Single; aFrom: Integer; var aAt: Integer);

    function IsHeld(aSize: Integer): Boolean;
    class function IsUsable(const aOffset: Double): Boolean; static;
    class function StepsTo(const aHeight, aOffset: Double): Integer; static;
    class function HeightAt(aSteps: Integer; const aOffset: Double): Single; static;
    procedure Walk(const aData: TBytes; const aProc: TPointProc);
    function RefusalOf(const aData: TBytes; aPoint: Integer): string;

    {---IwbSubRecordCodec---}
    function Decode(aStored: PByte; aSize: Integer; out aReason: string): TBytes;
    function Encode(const aData: TBytes): TBytes;
    function StoredDef: IwbValueDef;
    function Refusal(const aData: TBytes): string;
    function RefusalOfEdit(const aData: TBytes; aOffset: Integer; aValue: Extended): string;
  public
    constructor Create(aPoints: Integer);
    procedure MoveTo(aHeld: PByte; const aOldOffset, aNewOffset: Double);
    function SameHeights(const aLeft, aRight: IwbDataContainer): Boolean;
  end;

const
  cLandHeightUnit = 8;
  cLandGridAt     = SizeOf(Single); // behind Offset
  cLandGridRest   = 3; // bytes that mean nothing, and can be missing
  cLandOffsetMax  = 1 shl 20; // beyond it a height as Single has no room for the steps

function wbLandHeightsCodec(aPoints: Integer): IwbSubRecordCodec;
begin
  Result := TwbLandHeightsCodec.Create(aPoints);
end;

constructor TwbLandHeightsCodec.Create(aPoints: Integer);
begin
  inherited Create;
  lhPoints := aPoints;
  lhStoredDef := wbByteArray('');
end;

class function TwbLandHeightsCodec.IsUsable(const aOffset: Double): Boolean;
begin
  Result := not aOffset.IsNan and not aOffset.IsInfinity and (Abs(aOffset) <= cLandOffsetMax);
end;

class function TwbLandHeightsCodec.StepsTo(const aHeight, aOffset: Double): Integer;
begin
  Result := Round(EnsureRange(aHeight / cLandHeightUnit - aOffset, -1.0E8, 1.0E8));
end;

class function TwbLandHeightsCodec.HeightAt(aSteps: Integer; const aOffset: Double): Single;
begin
  Result := (aOffset + aSteps) * cLandHeightUnit;
end;

function TwbLandHeightsCodec.IsHeld(aSize: Integer): Boolean;
begin
  Result := InRange(aSize - cLandGridAt - lhPoints * lhPoints * SizeOf(Single), 0, cLandGridRest);
end;

function TwbLandHeightsCodec.StoredDef: IwbValueDef;
begin
  Result := lhStoredDef;
end;

function TwbLandHeightsCodec.Decode(aStored: PByte; aSize: Integer; out aReason: string): TBytes;
begin
  Result := nil;
  aReason := '';
  var lGrid := lhPoints * lhPoints;
  var lRest := aSize - cLandGridAt - lGrid;
  if not InRange(lRest, 0, cLandGridRest) then begin
    aReason := Format('Expected %d bytes of data, found %d', [cLandGridAt + lGrid + cLandGridRest, aSize]);
    Exit;
  end;
  var lOffset: Double := PSingle(aStored)^;
  if not IsUsable(lOffset) then begin
    aReason := 'The heights can not be read, Offset is no number they can start from';
    Exit;
  end;

  SetLength(Result, cLandGridAt + lGrid * SizeOf(Single) + lRest);
  Move(aStored^, Result[0], cLandGridAt);
  if lRest > 0 then
    Move(aStored[cLandGridAt + lGrid], Result[cLandGridAt + lGrid * SizeOf(Single)], lRest);
  var lStep := PShortInt(aStored + cLandGridAt);
  var lHeight := PSingle(@Result[cLandGridAt]);
  var lRow := 0;
  for var lRowIdx := 0 to Pred(lhPoints) do begin
    var lAt := lRow;
    for var lColumnIdx := 0 to Pred(lhPoints) do begin
      Inc(lAt, lStep^);
      if lColumnIdx = 0 then
        lRow := lAt;
      lHeight^ := HeightAt(lAt, lOffset);
      Inc(lStep);
      Inc(lHeight);
    end;
  end;
end;

// each point with the one it is stored against, both in steps from Offset; aProc says in aAt where the point ends up
procedure TwbLandHeightsCodec.Walk(const aData: TBytes; const aProc: TPointProc);
begin
  if not IsHeld(Length(aData)) then
    Exit;
  var lHeight := PSingle(@aData[cLandGridAt]);
  var lRow := 0;
  for var lRowIdx := 0 to Pred(lhPoints) do begin
    var lFrom := lRow;
    for var lColumnIdx := 0 to Pred(lhPoints) do begin
      var lAt := lFrom;
      if not lHeight^.IsNan and not lHeight^.IsInfinity then
        lAt := StepsTo(lHeight^, PSingle(@aData[0])^);
      aProc(lRowIdx, lColumnIdx, lHeight^, lFrom, lAt);
      if lColumnIdx = 0 then
        lRow := lAt;
      lFrom := lAt;
      Inc(lHeight);
    end;
  end;
end;

function TwbLandHeightsCodec.Encode(const aData: TBytes): TBytes;
var
  lStored: TBytes;
begin
  var lGrid := lhPoints * lhPoints;
  if not IsHeld(Length(aData)) then
    Exit(aData);
  var lRest := Length(aData) - cLandGridAt - lGrid * SizeOf(Single);
  SetLength(lStored, cLandGridAt + lGrid + lRest);
  Move(aData[0], lStored[0], cLandGridAt);
  if lRest > 0 then
    Move(aData[cLandGridAt + lGrid * SizeOf(Single)], lStored[cLandGridAt + lGrid], lRest);
  var lStep := PShortInt(@lStored[cLandGridAt]);
  // each step from where the one before it really led, so that one that is too steep does not move all behind it
  Walk(aData, procedure(aRow, aColumn: Integer; const aHeight: Single; aFrom: Integer; var aAt: Integer)
    begin
      lStep^ := EnsureRange(aAt - aFrom, Low(ShortInt), High(ShortInt));
      aAt := aFrom + lStep^;
      Inc(lStep);
    end);
  Result := lStored;
end;

function TwbLandHeightsCodec.Refusal(const aData: TBytes): string;
begin
  Result := RefusalOf(aData, -1);
end;

// of all points, or of the one named and those that are stored against it
function TwbLandHeightsCodec.RefusalOf(const aData: TBytes; aPoint: Integer): string;
var
  lFirst : string;
begin
  var lCount := 0;
  Walk(aData, procedure(aRow, aColumn: Integer; const aHeight: Single; aFrom: Integer; var aAt: Integer)
    begin
      if aPoint >= 0 then begin
        var lThis := aRow * lhPoints + aColumn;
        var lAgainst := Pred(lThis);
        if aColumn = 0 then
          lAgainst := lThis - lhPoints;
        if (lThis <> aPoint) and (lAgainst <> aPoint) then
          Exit;
      end;
      var lIsNumber := not aHeight.IsNan and not aHeight.IsInfinity;
      var lStep := aAt - aFrom;
      if aPoint < 0 then // the next one is stored against the place where this one ends up
        aAt := aFrom + EnsureRange(lStep, Low(ShortInt), High(ShortInt));
      if lIsNumber and InRange(lStep, Low(ShortInt), High(ShortInt)) then
        Exit;
      Inc(lCount);
      if lCount > 1 then
        Exit;
      lFirst := Format('Row #%d, Column #%d can not be stored: ', [aRow, aColumn]);
      if not lIsNumber then
        lFirst := lFirst + 'it is no number'
      else if (aRow = 0) and (aColumn = 0) then
        lFirst := lFirst + Format('it is %d from Offset', [lStep * cLandHeightUnit])
      else if aColumn = 0 then
        lFirst := lFirst + Format('it is %d from the first point of the row before it', [lStep * cLandHeightUnit])
      else
        lFirst := lFirst + Format('it is %d from the point before it', [lStep * cLandHeightUnit]);
      if lIsNumber then
        lFirst := lFirst + Format(', and a step is %d to %d', [Low(ShortInt) * cLandHeightUnit, High(ShortInt) * cLandHeightUnit]);
    end);
  Result := lFirst;
  if lCount > 1 then
    Result := Result + Format(' (and %d more)', [Pred(lCount)]);
end;

function TwbLandHeightsCodec.RefusalOfEdit(const aData: TBytes; aOffset: Integer; aValue: Extended): string;
begin
  Result := '';
  var lValue: Single := Single.NaN; // as it will be stored
  if not aValue.IsNan then
    lValue := EnsureRange(aValue, -MaxSingle, MaxSingle);
  if aOffset = 0 then begin
    if not IsUsable(lValue) then
      Result := Format('Offset has to be a number from %d to %d', [-cLandOffsetMax, cLandOffsetMax]);
    Exit;
  end;
  if not InRange(aOffset, cLandGridAt, cLandGridAt + Pred(lhPoints * lhPoints) * SizeOf(Single)) then
    Exit;
  var lData := Copy(aData);
  PSingle(@lData[aOffset])^ := lValue;
  Result := RefusalOf(lData, (aOffset - cLandGridAt) div SizeOf(Single));
end;

function TwbLandHeightsCodec.SameHeights(const aLeft, aRight: IwbDataContainer): Boolean;
begin
  var lSize := lhPoints * lhPoints * SizeOf(Single);
  Result := IsHeld(aLeft.DataSize) and IsHeld(aRight.DataSize) and
    CompareMem(PByte(aLeft.DataBasePtr) + cLandGridAt, PByte(aRight.DataBasePtr) + cLandGridAt, lSize);
end;

procedure TwbLandHeightsCodec.MoveTo(aHeld: PByte; const aOldOffset, aNewOffset: Double);
begin
  var lHeight := PSingle(aHeld + cLandGridAt);
  for var i := 1 to lhPoints * lhPoints do begin
    if not lHeight^.IsNan and not lHeight^.IsInfinity then
      lHeight^ := HeightAt(StepsTo(lHeight^, aOldOffset), aNewOffset);
    Inc(lHeight);
  end;
end;

procedure wbLandOffsetAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  lSubRecordDef : IwbSubRecordDef;
  lHeights      : IwbDataContainer;
  lOffset       : IwbDataContainer;
begin
  if not Supports(aElement, IwbDataContainer, lOffset) or (lOffset.DataSize <> SizeOf(Single)) or not VarIsNumeric(aOldValue) or not TwbLandHeightsCodec.IsUsable(aOldValue) then
    Exit;
  // no number is Unassigned here
  if not VarIsNumeric(aNewValue) or not TwbLandHeightsCodec.IsUsable(aNewValue) then begin
    PSingle(lOffset.DataBasePtr)^ := aOldValue;
    Exit;
  end;
  if aOldValue = aNewValue then
    Exit;
  var lSubRecord := aElement.ContainingSubRecord;
  if not Supports(lSubRecord, IwbDataContainer, lHeights) or not Supports(lSubRecord.Def, IwbSubRecordDef, lSubRecordDef) then
    Exit;
  (lSubRecordDef.Codec as TObject as TwbLandHeightsCodec).MoveTo(lHeights.DataBasePtr, aOldValue, aNewValue);
  lSubRecord.ResetConflict;
end;

procedure wbLandHeightAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
var
  lHeights : IwbContainerElementRef;
  lOffset  : IwbDataContainer;
  lHeight  : IwbDataContainer;
begin
  if not Supports(aElement, IwbDataContainer, lHeight) or (lHeight.DataSize <> SizeOf(Single)) or not Supports(aElement.ContainingSubRecord, IwbContainerElementRef, lHeights) or
     not Supports(lHeights.Elements[0], IwbDataContainer, lOffset) or (lOffset.DataSize <> SizeOf(Single)) then
    Exit;
  var lFrom := PSingle(lOffset.DataBasePtr)^;
  var lHeld := PSingle(lHeight.DataBasePtr);
  if TwbLandHeightsCodec.IsUsable(lFrom) and not lHeld^.IsNan and not lHeld^.IsInfinity then
    lHeld^ := TwbLandHeightsCodec.HeightAt(TwbLandHeightsCodec.StepsTo(lHeld^, lFrom), lFrom);
end;

function SameHeights(const aLeft, aRight: IwbElement): Boolean;
var
  lDef   : IwbSubRecordDef;
  lLeft  : IwbDataContainer;
  lRight : IwbDataContainer;
begin
  if not Supports(aLeft, IwbDataContainer, lLeft) or not Supports(aRight, IwbDataContainer, lRight) then
    Exit(False);
  Result := (lLeft.DataSize = lRight.DataSize) and CompareMem(lLeft.DataBasePtr, lRight.DataBasePtr, lLeft.DataSize) or
    (Supports(aLeft.Def, IwbSubRecordDef, lDef) and Assigned(lDef.Codec) and (lDef.Codec as TObject as TwbLandHeightsCodec).SameHeights(lLeft, lRight));
end;

procedure wbLandNormalsGetCP(const aElement: IwbElement; var aConflictPriority: TwbConflictPriority);
begin
  aConflictPriority := cpBenign;
  if not Assigned(aElement) then
    Exit;

  var MainRecord := aElement.ContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  var Master := MainRecord.MasterOrSelf;
  if Master.Equals(MainRecord) then
    Exit;

  var HeightMap := MainRecord.ElementBySignature[VHGT];
  var MasterHeightMap := Master.ElementBySignature[VHGT];
  if Assigned(HeightMap) <> Assigned(MasterHeightMap) then
    aConflictPriority := cpNormal
  else if Assigned(HeightMap) and not SameHeights(HeightMap, MasterHeightMap) then
    aConflictPriority := cpNormal;
end;

procedure wbModelInfoGetCP(const aElement: IwbElement; var aConflictPriority: TwbConflictPriority);
begin
  aConflictPriority := cpNormal;

  if gcModelTextureFileHashList in aElement.GameDefObj.Capabilities then
    Exit;

  if not Assigned(aElement) then
    Exit;

  var MainRecord := aElement.GetContainingMainRecord;

  if not Assigned(MainRecord) then
    Exit;

  if MainRecord.Version < 38 then
    aConflictPriority := cpIgnore;
end;

procedure wbNAVMEdgeLinksGetCP(const aElement: IwbElement; var aConflictPriority: TwbConflictPriority);
begin
  if not Assigned(aElement) or aElement.GameDefObj.DefinedOptions.SimpleRecords then
    aConflictPriority := cpNormal
  else
    aConflictPriority := cpIgnore;
end;

{>>> FormID Filter Callbacks <<<} //7

function wbCELLRegionFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;

  if not (Assigned(aElement) and Assigned(aMainRecord)) then
    Exit;

  var lCell := aElement.ContainingMainRecord;
  if not Assigned(lCell) then
    Exit;

  var lWorld := lCell.ElementLinksTo['Worldspace'] as IwbMainRecord;
  if not Assigned(lWorld) then
    Exit;

  var lWNAM := aMainRecord.ElementLinksTo['WNAM'] as IwbMainRecord;
  if not Assigned(lWNAM) then
    Exit;

  if lWorld.MasterOrSelf = lWNAM.MasterOrSelf then
    Result := True;
end;

function wbNPCCrimeFactionFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;

  if not (Assigned(aElement) and Assigned(aMainRecord)) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lFactions := lMainRecord.ElementByName['Factions'] as IwbContainerElementRef;
  if not Assigned(lFactions) then
    Exit;

  for var lIndex := 0 to Pred(lFactions.ElementCount) do
  begin
    var lFactionEntry := lFactions[lIndex] as IwbContainerElementRef;
    if not Assigned(lFactionEntry) then
      Continue;

    var lFaction := lFactionEntry.ElementByName['Faction'];
    if not Assigned(lFaction) then
      Continue;

    var lLinksTo := lFaction.LinksTo as IwbMainRecord;
    if not Assigned(lLinksTo) then
      Continue;

    lLinksTo := lLinksTo.MasterOrSelf;

    if lLinksTo = aMainRecord.MasterOrSelf then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function wbPACKTemplateFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;

  if not (Assigned(aElement) and Assigned(aMainRecord)) then
    Exit;

  var lPKDT := aMainRecord.ElementBySignature[PKDT] as IwbContainerElementRef;
  if not Assigned(lPKDT) then
    Exit;

  var lType := lPKDT.ElementByName['Type'];
  if not Assigned(lType) then
    Exit;

  if lType.NativeValue = 19 then
    Result := True;
end;

function wbQUSTUniqueActorFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;

  if not (Assigned(aElement) and Assigned(aMainRecord)) then
    Exit;

  var lACBS := aMainRecord.ElementBySignature[ACBS] as IwbContainerElementRef;
  if not Assigned(lACBS) then
    Exit;

  if (lACBS.ElementNativeValues['Flags'] and $20) <> 0 then
    Result := True;
end;

function wbREFRPortalFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;

  if not (Assigned(aElement) and Assigned(aMainRecord)) then
    Exit;

  var lBaseRecord := aMainRecord.BaseRecord;
  if not Assigned(lBaseRecord) or (lBaseRecord.EditorID <> 'RoomMarker') then
    Exit;

  var lElementRec := aElement.ContainingMainRecord;
  if not Assigned(lElementRec) then
    Exit;

  var lElementCell := lElementRec.ElementLinksTo['Cell'] as IwbMainRecord;
  if not Assigned(lElementCell) then
    Exit;

  var lMainRecCell := aMainRecord.ElementLinksTo['Cell'] as IwbMainRecord;
  if not Assigned(lMainRecCell) then
    Exit;

  Result := lElementCell.MasterOrSelf.Equals(lMainRecCell.MasterOrSelf);
end;

function wbREFRTeleportFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;

  if not (Assigned(aElement) and Assigned(aMainRecord)) then
    Exit;

  if (aMainRecord.BaseRecordSignature = 'DOOR') and (aMainRecord.IsPersistent) then
    Result := True;
end;

function wbVMADObjectFilter(const aElement: IwbElement; const aMainRecord: IwbMainRecord): Boolean;
begin
  Result := False;

  if not (Assigned(aElement) and Assigned(aMainRecord)) then
    Exit;

  if Assigned(aMainRecord.ElementBySignature['EDID']) then
    Result := True;
end;

{>>> Get Functions <<<} //4

/// <summary>Generates "{Count}x {FormID}" string for item. Supports single and double structs.</summary>
/// <param name="aContainer">The Item element</param>
/// <returns>string</return>
function wbGetItemStr(const aContainer: IwbContainerElementRef): string;
var
  MainRecord: IwbMainRecord;
begin
  Result := '';

  var FormID := aContainer.Elements[0];
  if not wbTryGetMainRecord(FormID, MainRecord) then
    Exit;

  var Count := aContainer.Elements[1];

  Result := Count.Value + 'x ' + MainRecord.ShortName;
end;

/// <summary>Generates comma-delimited list of array values for an array-type property</summary>
/// <param name="aContainer">The Array Value element (e.g., "Value\Array of Object")</param>
/// <returns>string from TStringList.CommaText</returns>
function wbGetPropertyValueArrayItems(const aContainer: IwbContainerElementRef): string;
var
  ItemName   : string;
  MainRecord : IwbMainRecord;
begin
  var Items := TStringList.Create;

  if CompareStr(aContainer.Name, 'Array of Object') = 0 then
    for var i := 0 to Pred(aContainer.ElementCount) do begin
      var ObjectUnion := aContainer.Elements[i] as IwbContainerElementRef;
      var ObjectVersion := IfThen(wbGetScriptObjFormat(ObjectUnion) = 0, 'v2', 'v1');

      var FormID := ObjectUnion.ElementByPath['Object ' + ObjectVersion + '\FormID'];
      var Alias := ObjectUnion.ElementByPath['Object ' + ObjectVersion + '\Alias'];
      var AliasValue := Alias.Value;

      if Supports(FormID.LinksTo, IwbMainRecord, MainRecord) then
        if Assigned(MainRecord) then
          ItemName := MainRecord.ShortName
        else
          ItemName := 'NULL';

      if not (CompareStr(AliasValue, 'None') = 0) and not (Length(AliasValue) = 0) then
        Items.Add(Alias.EditValue + IfThen(Length(ItemName) > 0, ' = ' + ItemName, ''))
      else
        if Assigned(MainRecord) then
          Items.Add(MainRecord.ShortName)
        else
          Items.Add('NULL');
    end
  else
    for var i := 0 to Pred(aContainer.ElementCount) do
      Items.Add(aContainer.Elements[i].Value);

  Result := Items.CommaText;
  Items.Free;
end;

function wbGetREGNType(const aElement: IwbElement): Integer;
begin
  Result := -1;
  if not Assigned(aElement) then
    Exit;

  var lContainer := aElement as IwbContainer;
  while lContainer.Name <> 'Region Data Entry' do
  begin
    lContainer := lContainer.Container;
    if not Assigned(lContainer) then
      Exit;
  end;

  Result := lContainer.ElementNativeValues['RDAT\Type'];
end;

/// <summary>Returns Object Format version of Object Union. Corresponds to index of wbStructSK in Object Union array.</summary>
/// <param name="aElement">The Object Union element</param>
/// <returns>0 = Object v2, 1 = Object v1</returns>
function wbGetScriptObjFormat(const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  Container := aElement.Container;
  while Assigned(Container) and (Container.ElementType <> etSubRecord) do
    Container := Container.Container;

  if not Assigned(Container) then
    Exit;

  var ObjFormat := Container.ElementNativeValues['Object Format'];

  if ObjFormat = 1 then
    Result := 1;
end;

{>>> Integer Formatters <<<} //1

function wbBoolEnumSummary(const aTrueSummary: string; const aFalseSummary: string = ''): IwbEnumDef;
begin
  Result :=
    wbEnumSummary([
      'False', aFalseSummary,
      'True',  aTrueSummary
    ]);
end;

{>>> Is Removable Callbacks <<<} //10

function wbCellGridIsRemovable(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues['DATA'] and 1 = 1);
end;

function wbCellLightingIsRemovable(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues['DATA'] and 1 = 0);
end;

function wbMessageTNAMIsRemovable(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues['DNAM'] and 1 = 1);
end;

function wbPACKProcedureTreePFOIsRemovable(const aElement: IwbElement): Boolean;
begin
  Result := True;
  if not Assigned(aElement) then
    Exit;

  var lBranches: IwbContainerElementRef;
  if not wbTryGetContainerByName(aElement, lBranches, 'Branches') then
    Exit;

  var lBranchData := lBranches.Container as IwbContainerElementRef;
  if not Assigned(lBranchData) then
    Exit;

  var lBranch := lBranchData.Container as IwbContainerElementRef;
  if not Assigned(lBranch) then
    Exit;

  var lANAM := lBranch.ElementBySignature[ANAM];
  if not Assigned(lANAM) then
    Exit;

  var lType := lANAM.EditValue;

  while not SameText(lType, 'Simultaneous') do
  begin
    if not wbTryGetContainerByName(lBranch, lBranches, 'Branches') then
      Exit;

    lBranchData := lBranches.Container as IwbContainerElementRef;
    if not Assigned(lBranchData) then
      Exit;

    lBranch := lBranchData.Container as IwbContainerElementRef;
    if not Assigned(lBranch) then
      Exit;

    lANAM := lBranch.ElementBySignature[ANAM];
    if not Assigned(lANAM) then
      Exit;

    lType := lANAM.EditValue;
  end;

  if Assigned(lBranchData.ElementByMemoryOrder[2]) then
    Result := False;
end;

function wbWorldLandDataIsRemovable(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues['Parent Worldspace\PNAM'] and $01 = 1);
end;

function wbWorldLODDataIsRemovable(const aElement: IwbElement): Boolean;
begin
  Result := (aElement.ContainingMainRecord.ElementNativeValues['Parent Worldspace\PNAM'] and $02 = 2);
end;

function wbWorldMapDataIsRemovable(const aElement: IwbElement): Boolean;
begin
  if aElement.GameDefObj.IsOblivion then
    Result := Assigned(aElement.ContainingMainRecord.RecordBySignature[WNAM])
  else
    Result := (aElement.ContainingMainRecord.ElementNativeValues['Parent Worldspace\PNAM'] and $04 = 4);
end;

function wbWorldWaterIsRemovable(const aElement: IwbElement): Boolean;
begin
  if aElement.GameDefObj.IsOblivion then
    Result := Assigned(aElement.ContainingMainRecord.RecordBySignature[WNAM])
  else
    Result := (aElement.ContainingMainRecord.ElementNativeValues['Parent Worldspace\PNAM'] and $08 = 8);
end;

function wbWorldClimateIsRemovable(const aElement: IwbElement): Boolean;
begin
  if aElement.GameDefObj.IsOblivion then
    Result := Assigned(aElement.ContainingMainRecord.RecordBySignature[WNAM])
  else
    Result := (aElement.ContainingMainRecord.ElementNativeValues['Parent Worldspace\PNAM'] and $10 = 16);
end;

function wbWorldImageSpaceIsRemovable(const aElement: IwbElement): Boolean;
begin
  Result :=
    (aElement.ContainingMainRecord.ElementNativeValues['Parent Worldspace\PNAM'] and $20 = 32);
end;

{>>> Is Sorted Callbacks <<<} //1

function wbComponentsAreSorted(const aContainer: IwbContainer): Boolean;
begin
  // the numbers of CDIX belong to the components by their place
  Result := not Assigned(aContainer.RecordBySignature[CDIX]);
end;

{>>> Links To Callbacks <<<} //13

function wbTryGetQuestAlias(const aElement: IwbElement; out aAlias: IwbContainerElementRef): Boolean;
var
  lEntry        : IwbContainerElementRef;
  lHasSignature : IwbHasSignature;
begin
  if not Supports(aElement, IwbContainerElementRef, lEntry) then
    Exit(False);
  if Supports(lEntry, IwbHasSignature, lHasSignature) and (lHasSignature.Signature = ALCS) then
    Exit(Supports(lEntry.ElementBySignature[ALST], IwbContainerElementRef, aAlias));
  aAlias := lEntry;
  Result := True;
end;

function wbAliasLinksTo(const aInt: Int64; const aQuestRef: IwbElement): IwbElement;
begin
  Result := nil;

  if aInt < 0 then
    Exit;

  if not Assigned(aQuestRef) then
    Exit;

  // aQuestRef can be a QUST record or reference to QUST record
  var lMainRecord : IwbMainRecord;
  if not Supports(aQuestRef, IwbMainRecord, lMainRecord) then
    if not Supports(aQuestRef.LinksTo, IwbMainRecord, lMainRecord) then
      Exit;

  if aQuestRef.GameDefObj.IsSkyrim then
    lMainRecord := lMainRecord.WinningOverride
  else
    // get winning quest override except for partial forms
    if lMainRecord.WinningOverride.Flags._Flags and $00004000 = 0 then
      lMainRecord := lMainRecord.WinningOverride
    else if lMainRecord.Flags._Flags and $00004000 <> 0 then
      lMainRecord := lMainRecord.MasterOrSelf;

  if lMainRecord.Signature <> QUST then
    Exit;

  var lAliases : IwbContainerElementRef;
  if Supports(lMainRecord.ElementByName['Aliases'], IwbContainerElementRef, lAliases) then
    for var i := 0 to Pred(lAliases.ElementCount) do begin
      var lAlias : IwbContainerElementRef;
      if wbTryGetQuestAlias(lAliases.Elements[i], lAlias) and (lAlias.Elements[0].NativeValue = aInt) then
        Exit(lAlias);
    end;
end;

function wbConditionSummaryLinksTo(const aElement: IwbElement): IwbElement;
var
  Container : IwbContainerElementRef;
  cerCTDA   : IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, ctToSummary, Container) then
    Exit;

  if gcConditionWrapsCTDA in aElement.GameDefObj.Capabilities then begin
    if not Supports(Container.RecordBySignature[CTDA], IwbContainerElementRef, cerCTDA) then
      Exit;
  end else
    cerCTDA := Container;

  Result := cerCTDA.Elements[5].LinksTo;
  if Assigned(Result) then
    Exit;

  Result := cerCTDA.Elements[6].LinksTo;
  if Assigned(Result) then
    Exit;

  Result := cerCTDA.Elements[2].LinksTo;
end;

function wbCoverLinksTo(const aElement: IwbElement): IwbElement;
var
  aInt       : Int64;
  Cover      : IwbContainerElementRef;
  CoverArray : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  Triangle   : IwbContainerElementRef;
begin
  Result := nil;
  if not Assigned(aElement) then
    Exit;

  Triangle := aElement.Container as IwbContainerElementRef;
  if not Assigned(Triangle) then
    Exit;

  MainRecord := aElement.ContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  if not Supports(MainRecord.ElementByPath['NVNM\Cover Array'], IwbContainerElementRef, CoverArray) then
    Exit;

  aInt := aElement.NativeValue;

  if aInt >= CoverArray.ElementCount then
    Exit;
  if aInt < 0 then
    Exit;

  Cover := CoverArray.Elements[aInt] as IwbContainerElementRef;

  Result := Cover;
end;

function wbEdgeLinksTo(const aEdge: Integer; const aElement: IwbElement): IwbElement;
var
  aInt       : Int64;
  Triangle   : IwbContainerElementRef;
  Triangles  : IwbContainerElementRef;
  Flags      : Int64;
  MainRecord : IwbMainRecord;
  EdgeLinks  : IwbContainerElementRef;
  EdgeLink   : IwbContainerElementRef;
begin
  Result := nil;
  if not Assigned(aElement) then
    Exit;

  Triangle := aElement.Container as IwbContainerElementRef;
  if not Assigned(Triangle) then
    Exit;

  MainRecord := aElement.ContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  aInt := aElement.NativeValue;

  Flags := Triangle.ElementNativeValues['Flags'];
  if Flags and (1 shl aEdge) <> 0 then begin
    if not Supports(MainRecord.ElementByPath['NVNM\Edge Links'], IwbContainerElementRef, EdgeLinks) then
      Exit;

    if aInt >= EdgeLinks.ElementCount then
      Exit;

    if aInt < 0 then
      Exit;

    EdgeLink := EdgeLinks.Elements[aInt] as IwbContainerElementRef;

    MainRecord := nil;
    if not Supports(EdgeLink.ElementLinksTo['Navmesh'], IwbMainRecord, MainRecord) then
      Exit;

    aInt := EdgeLink.ElementNativeValues['Triangle'];
  end;

  if not Supports(MainRecord.ElementByPath['NVNM\Triangles'], IwbContainerElementRef, Triangles) then
    Exit;

  if aInt >= Triangles.ElementCount then
    Exit;

  if aInt < 0 then
    Exit;

  Triangle := Triangles.Elements[aInt] as IwbContainerElementRef;

  Result := Triangle;
end;

function wbEdgeLinksTo0(const aElement: IwbElement): IwbElement;
begin
  Result := wbEdgeLinksTo(0, aElement);
end;

function wbEdgeLinksTo1(const aElement: IwbElement): IwbElement;
begin
  Result := wbEdgeLinksTo(1, aElement);
end;

function wbEdgeLinksTo2(const aElement: IwbElement): IwbElement;
begin
  Result := wbEdgeLinksTo(2, aElement);
end;

function wbNPCFaceDialLinksTo(const aElement: IwbElement): IwbElement;
begin
  Result := nil;

  var lContainer: IwbContainer;
  if not Supports(aElement, IwbContainer, lContainer) then
    Exit;

  var lFaceDialIndexValue := aElement.NativeValue;
  if not VarIsOrdinal(lFaceDialIndexValue) then
    Exit;

  var lFaceDialIndex: Integer := lFaceDialIndexValue;
  var lRace := lContainer.ElementLinksTo['...\RNAM'];
  var lRaceMainRecord : IwbMainRecord;
  if not Supports(lRace, IwbMainRecord, lRaceMainRecord) then
    Exit;

  var lIsFemale := lContainer.ElementExists['...\ACBS\Flags\Female'];
  var lGender := 'Male';
  if lIsFemale then
    lGender := 'Female';

  var lRaceFaceDials := lRaceMainRecord.ElementByPath['Chargen and Skintones\' + lGender + '\Chargen\Face Dials'];

  var lRaceFaceDialsContainer: IwbContainerElementRef;
  if not Supports(lRaceFaceDials, IwbContainerElementRef, lRaceFaceDialsContainer) then
    Exit;

  for var lRaceFaceDialsIdx := 0 to Pred(lRaceFaceDialsContainer.ElementCount) do begin
    var lRaceFaceDial := lRaceFaceDialsContainer.Elements[lRaceFaceDialsIdx];

    var lRaceFaceDialContainer: IwbContainerElementRef;
    if not Supports(lRaceFaceDial, IwbContainerElementRef, lRaceFaceDialContainer) then
      Continue;

    var lSkinIndexValue := lRaceFaceDialContainer.ElementNativeValues[FDSI];
    if not VarIsOrdinal(lSkinIndexValue) then
      Continue;
    var lSkinIndex: Integer := lSkinIndexValue;

    if lSkinIndex = lFaceDialIndex then
      Exit(lRaceFaceDial);
  end;
end;

function wbNPCFaceMorphLinksTo(const aElement: IwbElement): IwbElement;
begin
  Result := nil;

  var lContainer: IwbContainer;
  if not Supports(aElement, IwbContainer, lContainer) then
    Exit;

  var lFaceMorphIndexValue := aElement.NativeValue;
  if not VarIsOrdinal(lFaceMorphIndexValue) then
    Exit;

  var lFaceMorphIndex: Integer := lFaceMorphIndexValue;
  var lRace := lContainer.ElementLinksTo['...\RNAM'];
  var lRaceMainRecord : IwbMainRecord;
  if not Supports(lRace, IwbMainRecord, lRaceMainRecord) then
    Exit;

  var lIsFemale := lContainer.ElementExists['...\ACBS\Flags\Female'];
  var lGender := 'Male';
  if lIsFemale then
    lGender := 'Female';

  var lRaceFaceMorphs := lRaceMainRecord.ElementByPath['Chargen and Skintones\' + lGender + '\Chargen\Face Morph Phenotypes'];
  var lRaceFaceMorphsContainer: IwbContainerElementRef;
  if not Supports(lRaceFaceMorphs, IwbContainerElementRef, lRaceFaceMorphsContainer) then
    Exit;

  for var lRaceFaceMorphsIdx := 0 to Pred(lRaceFaceMorphsContainer.ElementCount) do begin
    var lRaceFaceMorph := lRaceFaceMorphsContainer.Elements[lRaceFaceMorphsIdx];
    var lRaceFaceMorphContainer: IwbContainerElementRef;
    if not Supports(lRaceFaceMorph, IwbContainerElementRef, lRaceFaceMorphContainer) then
      Continue;

    var lMorphIndexValue := lRaceFaceMorphContainer.ElementNativeValues[FMRI];
    if not VarIsOrdinal(lMorphIndexValue) then
      Continue;

    var lMorphIndex: Integer := lMorphIndexValue;
    if lMorphIndex = lFaceMorphIndex then
      Exit(lRaceFaceMorph);
  end;
end;

function wbSCENAliasLinksTo(const aElement: IwbElement): IwbElement;
begin
  Result := nil;
  if not wbResolveAlias then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lAlias := aElement.NativeValue;
  if not VarIsOrdinal(lAlias) then
    Exit;

  Result := wbAliasLinksTo(lAlias, lMainRecord.ElementBySignature['PNAM']);
end;

function wbScriptObjectAliasLinksTo(const aElement: IwbElement): IwbElement;
var
  Container  : IwbContainerElementRef;
begin
  Result := nil;

  if not wbResolveAlias then
    Exit;

  if not Assigned(aElement) then
    Exit;

  if not wbTryGetContainerRefFromUnionOrValue(aElement, Container) then
    Exit;

  var lAlias := aElement.NativeValue;
  if not VarIsOrdinal(lAlias) then
    Exit;

  Result := wbAliasLinksTo(lAlias, Container.ElementByName['FormID']);
end;

function wbTriangleLinksTo(const aElement: IwbElement): IwbElement;
var
  aInt       : Int64;
  Triangle   : IwbContainerElementRef;
  Triangles  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
begin
  Result := nil;
  if not Assigned(aElement) then
    Exit;

  Triangle := aElement.Container as IwbContainerElementRef;
  if not Assigned(Triangle) then
    Exit;

  MainRecord := aElement.ContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  aInt := aElement.NativeValue;

  if not Supports(MainRecord.ElementByPath['NVNM\Triangles'], IwbContainerElementRef, Triangles) then
    Exit;

  if aInt >= Triangles.ElementCount then
    Exit;

  if aInt < 0 then
    Exit;

  Triangle := Triangles.Elements[aInt] as IwbContainerElementRef;

  Result := Triangle;
end;

function wbVertexLinksTo(const aElement: IwbElement): IwbElement;
var
  aInt       : Int64;
  Triangle   : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  Vertices   : IwbContainerElementRef;
  Vertex     : IwbContainerElementRef;
begin
  Result := nil;
  if not Assigned(aElement) then
    Exit;

  Triangle := aElement.Container as IwbContainerElementRef;
  if not Assigned(Triangle) then
    Exit;

  MainRecord := aElement.ContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit;

  if not Supports(MainRecord.ElementByPath['NVNM\Vertices'], IwbContainerElementRef, Vertices) then
    Exit;

  aInt := aElement.NativeValue;

  if aInt >= Vertices.ElementCount then
    Exit;
  if aInt < 0 then
    Exit;

  Vertex := Vertices.Elements[aInt] as IwbContainerElementRef;

  Result := Vertex;
end;

{>>> Should Include Callbacks <<<} //1

function wbLGDIRankSlotArrayShouldInclude(aBasePtr: Pointer; aEndPtr: Pointer; const aArray: IwbElement): Boolean;
begin
  if not Assigned(aArray) or
     not Assigned(aBasePtr) or
     not Assigned(aEndPtr) or
     ((IntPtr(aEndPtr) - IntPtr(aBasePtr)) < SizeOf(Integer))
  then
    Exit(False);

  Result := PInteger(aBasePtr)^ = aArray.MemoryOrder;
end;

{>>> To Integer Callbacks <<<} //19

function Sig2Int(const aSignature: TwbSignature): Cardinal; inline;
begin
  Result := PCardinal(@aSignature)^;
end;

function wbAliasToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := -1;

  if aString = 'None' then
    Exit;

  var lGameDef: TwbGameDef := nil;
  if Assigned(aElement) then
    lGameDef := aElement.GameDefObj;
  if (aString = 'Player') and not lGameDef.IsSkyrim then begin
    Result := -2;
    Exit;
  end;

  if (aString = 'Non-Actor Track') and lGameDef.IsStarfield then begin
    Result := -3;
    Exit;
  end;

  if (aString = 'Play Audio At Player(Voice Note)') and lGameDef.IsStarfield then begin
    Result := -4;
    Exit;
  end;

  if (aString = 'Dialogue For Scene') and lGameDef.IsStarfield then begin
    Result := -5;
    Exit;
  end;

  var i := 1;
  var s := Trim(aString);
  while (i <= Length(s)) and (ANSIChar(s[i]) in ['-', '0'..'9']) do
    Inc(i);
  s := Copy(s, 1, Pred(i));

  Result := StrToIntDef(s, -1);
end;

function wbConditionStringToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var lContainer := GetContainerFromUnion(aElement) as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  if aElement = lContainer.Elements[5] then
    lContainer.ElementEditValues['..\CIS1'] := aString;

  if aElement = lContainer.Elements[6] then
    lContainer.ElementEditValues['..\CIS2'] := aString;
end;

function wbConditionTypeToInt(const aString: string; const aElement: IwbElement): Int64;
var
  s: string;

  function Holds(aOperator: Int64): Boolean;
  begin
    Result := False;
    if Assigned(aElement) and (aElement.ElementType = etValue) then begin
      var lStored := aElement.NativeValue;
      Result := VarIsOrdinal(lStored) and ((Int64(lStored) and 224) = aOperator);
    end;
  end;

begin
  s := aString + '00000000';
  if s[1] = '1' then begin
    if s[2] = '1' then begin
      if s[3] = '1' then begin
        if Holds(224) then
          Result := 224
        else
          Result := 0;
      end else begin
        Result := 96;
      end;
    end else begin
      if s[3] = '1' then begin
        Result := 160;
      end else begin
        Result := 0;
      end;
    end;
  end else begin
    if s[2] = '1' then begin
      if s[3] = '1' then begin
        if Holds(192) then
          Result := 192
        else
          Result := 32;
      end else begin
        Result := 64;
      end;
    end else begin
      if s[3] = '1' then begin
        Result := 128;
      end else begin
        Result := 32;
      end;
    end;
  end;
  // Or
  if s[4] = '1' then
    Result := Result or 1;
  // Run On Target or Use Aliases
  if s[5] = '1' then
    Result := Result or 2;
  // Use global
  if s[6] = '1' then
    Result := Result or 4;
  // Use Packdata
  if s[7] = '1' then
    Result := Result or 8;
  // Swap Subject and Target
  if s[8] = '1' then
    Result := Result or 16;
end;

function wbQuestStageToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  var i := 1;
  var s := Trim(aString);
  while (i <= Length(s)) and CharInSet(s[i], ['0'..'9']) do
    Inc(i);
  s := Copy(s, 1, Pred(i));

  Result := StrToInt(s);
end;

function wbEdgeToInt(aEdge: Integer; const aString: string; const aElement: IwbElement): Int64;
var
  s: string;
begin
  s := Trim(aString);
  if (s = '')  or SameText(s, 'None') then
    Result := -1
  else
    Result := StrToIntDef(s, 0);
end;

function wbEdgeToInt0(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := wbEdgeToInt(0, aString, aElement);
end;

function wbEdgeToInt1(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := wbEdgeToInt(1, aString, aElement);
end;

function wbEdgeToInt2(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := wbEdgeToInt(2, aString, aElement);
end;

function wbIntPrefixedStrToInt(const aString: string; const aElement: IwbElement): Int64;
var
  i    : Integer;
  s    : string;
begin
  i := 1;
  s := Trim(aString);
  while (i <= Length(s)) and (ANSIChar(s[i]) in ['-', '0'..'9']) do
    Inc(i);
  s := Copy(s, 1, Pred(i));

  Result := StrToInt(s);
end;

function wbNVTREdgeToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := StrToInt64(aString);
end;

function wbPERKRankStrToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lNumRanks := lMainRecord.ElementByPath['DATA\Num Ranks'];
  if not Assigned(lNumRanks) then
    Exit;

  var lNumRanksInt := lNumRanks.NativeValue;
  if lNumRanksInt < 1 then
    lNumRanksInt := 1;

  var lInt := StrToInt(aString);
  if lInt < 1 then
    lInt := 1;

  if lInt > lNumRanksInt then
    lInt := lNumRanksInt;

  Result := Pred(lInt);
end;

function wbScaledInt4ToInt(const aString: string; const aElement: IwbElement): Int64;
var
  f: Extended;
begin
  f := StrToFloat(aString);
  f := f * 10000;
  Result := Round(f);
end;

function wbStrToInt(const aString: string; const aElement: IwbElement): Int64;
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
    Result := StrToInt64(s);
  except
    Result := 0;
  end;
end;

function wbStrToLGDIFilter(const aString: string; const aElement: IwbElement): Int64;
var
  i    : Integer;
  s    : string;
begin
  i := 1;
  s := Trim(aString);
  while (i <= Length(s)) and (ANSIChar(s[i]) in ['0'..'9']) do
    Inc(i);
  s := Copy(s, 1, Pred(i));

  Result := StrToIntDef(s, 0);
end;

function wbVertexToInt(aVertex: Integer; const aString: string; const aElement: IwbElement): Int64;
begin
  Result := StrToIntDef(Trim(aString), 0);
end;

function wbVertexToInt0(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := wbVertexToInt(0, aString, aElement);
end;

function wbVertexToInt1(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := wbVertexToInt(1, aString, aElement);
end;

function wbVertexToInt2(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := wbVertexToInt(2, aString, aElement);
end;

function wbWeatherCloudSpeedToInt(const aString: string; const aElement: IwbElement): Int64;
var
  f: Extended;
begin
  f := StrToFloat(aString);
  f := f*10*127 + 127;
  Result := Min(Round(f), 254);
end;

function wbPackagePSDTMonthValueToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := wbPackageScheduleMonthEnum.FromEditValue(aString, aElement);

  var MainRecord := aElement.GetContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit(0);

  if MainRecord.Version >= 122 then
    Result := Succ(Result);
end;

{>>> To String Callback Functions <<<} //31

function wbAliasToStr(aInt: Int64; const aQuestRef: IwbElement; aType: TwbCallbackType): string;
begin
  Result := wbAliasToStr(aInt, aQuestRef, aQuestRef, aType);
end;

function wbAliasToStr(aInt: Int64; const aQuestRef, aElement: IwbElement; aType: TwbCallbackType): string;
var
  MainRecord : IwbMainRecord;
  EditInfos  : TStringList;
  Aliases    : IwbContainerElementRef;
  Alias      : IwbContainerElementRef;
begin
  Result := '';
  var lGameDef: TwbGameDef := nil;
  if Assigned(aElement) then
    lGameDef := aElement.GameDefObj;
  case aType of
    ctToEditValue, ctToStr, ctToSummary:
      if aInt = -1 then
        Result := 'None'
      else if (aInt = -2) and not lGameDef.IsSkyrim then
        Result := 'Player'
      else if (aInt = -3) and lGameDef.IsStarfield then
        Result := 'Non-Actor Track'
      else if (aInt = -4) and lGameDef.IsStarfield then
        Result := 'Play Audio At Player(Voice Note)'
      else if (aInt = -5) and lGameDef.IsStarfield then
        Result := 'Dialogue For Scene'
      else begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: Could not resolve alias>';
      end;

    ctToSortKey: Exit(IntToHex64(aInt, 8));

    ctCheck:
      if  (aInt = -1)
      or ((aInt = -2) and not lGameDef.IsSkyrim)
      or ((aInt = -3) and lGameDef.IsStarfield)
      or ((aInt = -4) and lGameDef.IsStarfield)
      or ((aInt = -5) and lGameDef.IsStarfield) then
        Result := ''
      else
        Result := '<Warning: Could not resolve alias [' + aInt.ToString + ']>';

    ctEditInfo, ctEditType: Result := '';
  end;

  if  (aInt = -1)
  or ((aInt = -2) and not lGameDef.IsSkyrim)
  or ((aInt = -3) and lGameDef.IsStarfield)
  or ((aInt = -4) and lGameDef.IsStarfield)
  or ((aInt = -5) and lGameDef.IsStarfield)
  and (aType <> ctEditType)
  and (aType <> ctEditInfo) then
    Exit;

  if not Assigned(aQuestRef) then
    Exit;

  // aQuestRef can be a QUST record or reference to QUST record
  if not Supports(aQuestRef, IwbMainRecord, MainRecord) then
    if not Supports(aQuestRef.LinksTo, IwbMainRecord, MainRecord) then
      Exit;

  if lGameDef.IsSkyrim then
    MainRecord := MainRecord.WinningOverride
  else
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
          Result := Result + ' <Warning: "' + MainRecord.ShortName + '" is not a Quest record>';
      end;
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
    if Supports(MainRecord.ElementByName['Aliases'], IwbContainerElementRef, Aliases) then begin
      for var i := 0 to Pred(Aliases.ElementCount) do
        if wbTryGetQuestAlias(Aliases.Elements[i], Alias) then begin
          var j := Alias.Elements[0].NativeValue;
          if Assigned(EditInfos) or (j = aInt) then begin
            var s := Alias.ElementEditValues['ALID'];
            var t := IntToStr(j);

            while Length(t) < 3 do
              t := '0' + t;
            if s <> '' then
              t := t + ' ' + s;
            if Assigned(EditInfos) then
              EditInfos.Add(t)

            else if j = aInt then begin
              case aType of
                ctToStr, ctToSummary, ctToEditValue: Result := t;
                ctCheck: Result := '';
              end;
              Exit;
            end;
          end;
        end;
    end;

    case aType of
      ctToStr, ctToSummary: begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: Quest Alias [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      end;
      ctCheck: Result := '<Warning: Quest Alias [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
      ctEditInfo: begin
        EditInfos.Add('None');
        EditInfos.Sort;
        Result := EditInfos.CommaText;
      end;
    end;
  finally
    FreeAndNil(EditInfos);
  end;
end;

function wbClmtMoonsPhaseLength(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  PhaseLength : Byte;
  Masser      : Boolean;
  Secunda     : Boolean;
begin
  Result := '';
  if aType = ctToSortKey then begin
    Result := IntToHex64(aInt, 2);
    Exit;
  end;

  if aType in [ctToStr, ctToSummary] then begin
    PhaseLength := aInt mod 64;
    Secunda := (aInt and 64) <> 0;
    Masser := (aInt and 128) <> 0;
    if Masser then
      if Secunda then
        Result := 'Masser, Secunda / '
      else
        Result := 'Masser / '
    else
      if Secunda then
        Result := 'Secunda / '
      else
        Result := 'No Moon / ';
    Result := Result + IntToStr(PhaseLength);
  end;
end;

function wbClmtTime(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  while aInt > 143 do
    aInt := aInt - 143;

  if aType = ctToSortKey then
    Result := IntToHex64(aInt, 4)
  else if aType in [ctToStr, ctToSummary] then
    Result := TimeToStr( EncodeTime(aInt div 6, (aInt mod 6) * 10, 0, 0) );
end;

function wbConditionAliasToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;
  if wbResolveAlias then begin
    var lMainRecord := aElement.ContainingMainRecord;
    if not Assigned(lMainRecord) then
      Exit;

    var lQuest: IwbElement := nil;
    var lSig := lMainRecord.Signature;
    if lSig = QUST then
      lQuest := lMainRecord
    else if lSig = SCEN then
      lQuest := lMainRecord.ElementBySignature['PNAM']
    else if (lSig = PACK) or (lSig = TERM) or (lSig = CNDF) or (lSig = MESG) then
      lQuest := lMainRecord.ElementBySignature['QNAM']
    else if (lSig = ACTI) or (lSig = FACT) or (lSig = FURN) or (lSig = TACT) or (lSig = TRAP) then
      lQuest := lMainRecord.ElementBySignature['QSTI']
    else if lSig = GMRW then
      lQuest := lMainRecord.ElementBySignature['ANAM']
    else if lSig = INFO then begin
      // get DIAL for INFO
      var lTopicElement := lMainRecord.ElementByName['Topic'];
      var lTopicRecord: IwbMainRecord;
      if Assigned(lTopicElement) and Supports(lTopicElement.LinksTo, IwbMainRecord, lTopicRecord) then
        lQuest := lTopicRecord.HighestOverrideVisibleForFile[aElement._File].ElementBySignature['QNAM'];
    end;
    Result := wbAliasToStr(aInt, lQuest, aElement, aType);
  end else begin
    case aType of
      ctToSortKey: Result := IntToHex64(aInt, 8);
      ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
    end;
  end;
end;

function wbConditionStringToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;

  var lContainer := GetContainerFromUnion(aElement) as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  case aType of
    ctToEditValue, ctToNativeValue, ctToSummary: begin
      if aElement = lContainer.Elements[5] then
        Result := lContainer.ElementEditValues['..\CIS1'];
      if aElement = lContainer.Elements[6] then
        Result := lContainer.ElementEditValues['..\CIS2'];
    end;
    ctToSortKey: Result := '0';
  end;
end;

function wbConditionTypeToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Flags : IwbFlagsDef;
  S     : string;
begin
  Result := '';

  var lGameDef := aElement.GameDefObj;
  var lTES4FO3 := lGameDef.IsOblivion or lGameDef.IsFallout3;

  Flags :=
    wbFlags([
      {0}        'Or',
      {1} IfThen(lTES4FO3, 'Run On Target', 'Use Aliases'),
      {2}        'Use Global',
      {3} IfThen(lTES4FO3, '',              'Use Packdata'),
      {4} IfThen(lTES4FO3, '',              'Swap Subject and Target')
  ]);

  case aType of
    ctEditType:
      Result := 'CheckComboBox';

    ctEditInfo:
      Result :=
        IfThen(lTES4FO3,
        '"Equal To", "Greater Than", "Less Than", "Or", "Run On Target", "Use Global", "' + wbGetUnknownIntString(3) + '", "' +
          wbGetUnknownIntString(4) + '"',
        '"Equal To", "Greater Than", "Less Than", "Or", "Use Aliases", "Use Global", "Use Packdata", "Swap Subject and Target"');

    ctToEditValue: begin
      Result := '00000000';
      case aInt and 224 of
        0   :   Result[1] := '1';
        64  :   Result[2] := '1';
        96  : begin
                Result[1] := '1';
                Result[2] := '1';
              end;
        128 :   Result[3] := '1';
        160 : begin
                Result[1] := '1';
                Result[3] := '1';
              end;
        192 : begin
                Result[2] := '1';
                Result[3] := '1';
              end;
        224 : begin
                Result[1] := '1';
                Result[2] := '1';
                Result[3] := '1';
              end;
      end;
      if (aInt and  1) <> 0 then
        Result[4] := '1';
      if (aInt and  2) <> 0 then
        Result[5] := '1';
      if (aInt and  4) <> 0 then
        Result[6] := '1';
      if (aInt and  8) <> 0then
        Result[7] := '1';
      if (aInt and 16) <> 0 then
        Result[8] := '1';
    end;

    ctToSortKey: begin
      Result := IntToHex64(aInt, 2);
    end;

    ctCheck: begin
      case aInt and 224 of
        0, 32, 64, 96, 128, 160 : Result := '';
      else
        Result := '<Unknown Compare Operator>';
      end;

      S := Flags.Check(aInt and 31, aElement);
      if S <> '' then
        Result := Result + ' / ' + S;
    end;

    ctToStr, ctToSummary: begin
      case aInt and 224 of
        0   : Result := 'Equal To';
        32  : Result := 'Not Equal To';
        64  : Result := 'Greater Than';
        96  : Result := 'Greater Than Or Equal To';
        128 : Result := 'Less Than';
        160 : Result := 'Less Than Or Equal To';
      else
        Result := '<Unknown Compare Operator>';
      end;

      S := Flags.ToString(aInt and 31, aElement, aType = ctToSummary);
      if S <> '' then
        Result := Result + ' / ' + S;
    end;
  end;
end;

function wbEdgeToStr(aEdge: Integer; aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Triangle   : IwbContainerElementRef;
  Flags      : Int64;
  MainRecord : IwbMainRecord;
  EdgeLinks  : IwbContainerElementRef;
  EdgeLink   : IwbContainerElementRef;
  FormID     : TwbFormID;
begin
  case aType of
    ctToStr, ctToSummary: begin
      if aInt < 0 then
        Exit('None');

      Result := aInt.ToString;

      if not Assigned(aElement) then
        Exit;

      Triangle := aElement.Container as IwbContainerElementRef;
      if not Assigned(Triangle) then
        Exit;

      MainRecord := aElement.ContainingMainRecord;
      if not Assigned(MainRecord) then
        Exit;

      Flags := Triangle.ElementNativeValues['Flags'];
      if Flags and (1 shl aEdge) <> 0 then begin
        if not Supports(MainRecord.ElementByPath['NVNM\Edge Links'], IwbContainerElementRef, EdgeLinks) then
          Exit;

        if aInt >= EdgeLinks.ElementCount then
          Exit;

        if aInt < 0 then
          Exit;

        EdgeLink := EdgeLinks.Elements[aInt] as IwbContainerElementRef;
        if not Assigned(EdgeLink) then
          Exit;

        MainRecord := nil;
        if not Supports(EdgeLink.ElementLinksTo['Navmesh'], IwbMainRecord, MainRecord) then
          Exit;

        aInt := EdgeLink.ElementNativeValues['Triangle'];

        Result := Result + ' (#' + aInt.ToString + ' in ' + MainRecord.Name + ')';
      end;
    end;
    ctToSortKey: begin
      Result := '00000000' + IntToHex(aInt, 4);
      if not Assigned(aElement) then
        Exit;

      Triangle := aElement.Container as IwbContainerElementRef;
      if not Assigned(Triangle) then
        Exit;

      MainRecord := aElement.ContainingMainRecord;
      if not Assigned(MainRecord) then
        Exit;

      FormID := MainRecord.LoadOrderFormID;

      Flags := Triangle.ElementNativeValues['Flags'];
      if Flags and (1 shl aEdge) <> 0 then begin
        if not Supports(MainRecord.ElementByPath['NVNM\Edge Links'], IwbContainerElementRef, EdgeLinks) then
          Exit;
        if aInt >= EdgeLinks.ElementCount then
          Exit;
        if aInt < 0 then
          Exit;
        EdgeLink := EdgeLinks.Elements[aInt] as IwbContainerElementRef;
        if not Assigned(EdgeLink) then
          Exit;

        MainRecord := nil;
        if not Supports(EdgeLink.ElementLinksTo['Navmesh'], IwbMainRecord, MainRecord) then
          Exit;

        if Assigned(MainRecord) then
          FormID := MainRecord.LoadOrderFormID
        else
          FormID := TwbFormID.Null;

        aInt := EdgeLink.ElementNativeValues['Triangle'];
      end;

      Result := FormID.ToString + IntToHex(aInt, 4);
    end;
    ctCheck: Result := '';
    ctToEditValue: if aInt < 0 then
                     Result := ''
                   else
                     Result := aInt.ToString;
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;
end;

function wbEdgeToStr0(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := wbEdgeToStr(0, aInt, aElement, aType);
end;

function wbEdgeToStr1(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := wbEdgeToStr(1, aInt, aElement, aType);
end;

function wbEdgeToStr2(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := wbEdgeToStr(2, aInt, aElement, aType);
end;

function wbFileHashCallback(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if Assigned(aElement) and (aType in [ctToStr, ctToSummary, ctToSortKey] ) then begin
    var lContext := aElement.ContextObj;
    if lContext.LoaderDone then
      Result := lContext.ContainerHandler.ResolveFileHash(aInt);
  end;

  if Result = '' then
    case aType of
      ctToSortKey:
        Result := IntToHex64(aInt, 16);
      ctToStr, ctToSummary:
        if (aInt > High(Cardinal)) or (aType = ctToStr) then
          Result := '{' + IntToHex64(aInt, 16) + '}'
        else
          Result := '{' + IntToHex64(aInt, 8) + '}';
      ctToEditValue:
        Result := aInt.ToString;
    end;
end;

function wbFolderHashCallback(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if Assigned(aElement) and (aType in [ctToStr, ctToSummary, ctToSortKey] ) then begin
    var lContext := aElement.ContextObj;
    if lContext.LoaderDone then
      Result := lContext.ContainerHandler.ResolveFolderHash(aInt);
  end;

  if Result = '' then
    case aType of
      ctToSortKey:
        Result := IntToHex64(aInt, 16);
      ctToStr, ctToSummary:
        if (aInt > High(Cardinal)) or (aType = ctToStr) then
          Result := '{' + IntToHex64(aInt, 16) + '}'
        else
          Result := '{' + IntToHex64(aInt, 8) + '}';
      ctToEditValue:
        Result := aInt.ToString;
    end;
end;

function wbHideFFFF(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if aType = ctToSortKey then
    Result := IntToHex64(aInt, 4)
  else if aType in [ctToStr, ctToSummary] then
    if aInt = $FFFF then
      Result := 'None'
    else
      Result := aInt.ToString;
end;

function wbINFOAliasToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;

  if wbResolveAlias then begin
    var lMainRecord := aElement.ContainingMainRecord;
    if not Assigned(lMainRecord) then
      Exit;

    var lTopicElement := lMainRecord.ElementByName['Topic'];
    if not Assigned(lTopicElement) then
      Exit;
    var lTopic := lTopicElement.LinksTo as IwbMainRecord;
    if not Assigned(lTopic) then
      Exit;

    Result := wbAliasToStr(aInt, lTopic.ElementBySignature['QNAM'], aElement, aType);
  end else begin
    case aType of
      ctToSortKey: Result := IntToHex64(aInt, 8);
      ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
    end;
  end;
end;

function wbLGDIFiltersToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  case aType of
    ctToStr, ctToSummary: begin
      Result := aInt.ToString;
      if aType = ctToStr then
        Result := Result + ' <Warning: Could not resolve mod index>';
    end;
    ctToEditValue: Result := aInt.ToString;
    ctToSortKey: Exit(IntToHex64(aInt, 8));
    ctCheck: Result := '<Warning: Could not resolve mod index>';
    ctEditType: Exit('ComboBox');
    ctEditInfo: ;
  else
    Exit;
  end;

  if not Assigned(aElement) then
    Exit;

  var lFilter: IwbContainerElementRef;
  if not Supports(aElement.Container, IwbContainerElementRef, lFilter) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;

  var lBase: IwbHasSignature;
  if not Supports(aElement.Container.Container, IwbHasSignature, lBase) then
    if not Supports(aElement.Container.Container.Container, IwbHasSignature, lBase) then
      Exit;

  var lMrSignature: TwbSignature;
  if ((lBase.Signature = CNAM) or (lBase.Signature = DNAM) or (lBase.Signature = LNAM)) then
    lMrSignature := BNAM
  else if ((lBase.Signature = INAM) or (lBase.Signature = HNAM)) then
    lMrSignature := GNAM
  else
    Exit;

  var lRankSlots: IwbContainerElementRef;
  if not Supports(lMainRecord.ElementBySignature[lMrSignature], IwbContainerElementRef, lRankSlots) then
    Exit;

  var lStarSlotValue := lFilter.Elements[0].NativeValue;
  if not VarIsOrdinal(lStarSlotValue) then
    Exit;
  var lStarSlotIndex: Integer := lStarSlotValue;

  if (lStarSlotIndex < 0) or (lStarSlotIndex >= lRankSlots.ElementCount) then
    Exit;

  var lStarSlot: IwbContainerElementRef;
  if not Supports(lRankSlots.Elements[lStarSlotIndex], IwbContainerElementRef, lStarSlot) then
    Exit;

  if aType = ctEditInfo then
    with TwbFastStringListIC.Create do try
      for var lModIdx := 0 to Pred(lStarSlot.ElementCount) do begin
        var lInfoMod := lStarSlot.Elements[lModIdx] as IwbContainerElementRef;
        var lIndexString := IntToStr(lModIdx);
        while Length(lIndexString) < 2 do
          lIndexString := '0' + lIndexString;
        Add(lIndexString + ' ' + lInfoMod[1].EditValue);
      end;
      Sort;
      Exit(CommaText);
    finally
      Free;
    end;

  var lModIndexValue := aElement.NativeValue;
  if not VarIsOrdinal(lModIndexValue) then
    Exit;
  var lModIndex: Integer := lModIndexValue;

  if (lModIndex < 0) or (lModIndex >= lStarSlot.ElementCount) then
    Exit;

  var lMod := lStarSlot.Elements[lModIndex] as IwbContainerElementRef;
  var lModName := lMod[1].EditValue;
  if lModName = '' then
    Exit;

  case aType of
    ctCheck: Exit('');
    ctToSummary: begin
      var lOMOD: IwbMainRecord;
      if Supports(lMod.Elements[1].LinksTo, IwbMainRecord, lOMOD) then begin
        lModName := lOMOD.EditorID;
        if lModName = '' then
          lModName := lOMOD.ShortName;
        Exit(lModName);
      end else
        Exit('');
    end;
    else
      Result := IntToStr(lModIndex);
      while Length(Result) < 2 do
        Result := '0' + Result;
  end;

  Result := Result + ' ' + lModName;
end;

function wbNPCFaceDialToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  var lContainer: IwbContainer;
  if not Supports(aElement, IwbContainer, lContainer) then
    Exit;

  var lIntToStr := aInt.ToString;

  case aType of
    ctToStr, ctToSummary, ctToEditValue: begin
      Result := lIntToStr;
      if aType = ctToStr then
        Result := Result + ' <Warning: Could not resolve face dial>';
    end;
    ctToSortKey: Exit(IntToHex64(aInt, 8));
    ctCheck: Result := '<Warning: Could not resolve face dial>';
    ctEditType: Exit('ComboBox');
    ctEditInfo: Result := '';
  end;

  var lRace := lContainer.ElementLinksTo['...\RNAM'];
  var lRaceMainRecord : IwbMainRecord;
  if not Supports(lRace, IwbMainRecord, lRaceMainRecord) then
    Exit;

  if lRaceMainRecord.Signature <> RACE then begin
    case aType of
      ctToStr: Result := lIntToStr + ' <Warning: "' + lRaceMainRecord.ShortName + '" is not a Race record>';
      ctCheck: Result := '<Warning: "' + lRaceMainRecord.ShortName + '" is not a Race record>';
    end;
    Exit;
  end;

  var lIsFemale := lContainer.ElementExists['...\ACBS\Flags\Female'];
  var lGender := 'Male';
  if lIsFemale then
    lGender := 'Female';

  var lRaceFaceDials := lRaceMainRecord.ElementByPath['Chargen and Skintones\' + lGender + '\Chargen\Face Dials'];

  var lRaceFaceDialsContainer: IwbContainerElementRef;
  if not Supports(lRaceFaceDials, IwbContainerElementRef, lRaceFaceDialsContainer) then begin
    case aType of
      ctToStr: Result := lIntToStr + ' <Warning: "' + lRaceMainRecord.ShortName + '" does not contain ' + lGender + ' Chargen Face Dials>';
      ctCheck: Result := '<Warning: "' + lRaceMainRecord.ShortName + '" does not contain ' + lGender + ' Chargen Face Dials>';
    end;
    Exit;
  end;

  var lEditInfos: TStringList := nil;
  if aType = ctEditInfo then
    lEditInfos := TStringList.Create;
  try
    for var lRaceFaceDialsIdx := 0 to Pred(lRaceFaceDialsContainer.ElementCount) do begin
      var lRaceFaceDial := lRaceFaceDialsContainer.Elements[lRaceFaceDialsIdx];

      var lRaceFaceDialContainer: IwbContainerElementRef;
      if not Supports(lRaceFaceDial, IwbContainerElementRef, lRaceFaceDialContainer) then
        Continue;

      var lSkinIndexValue := lRaceFaceDialContainer.ElementNativeValues[FDSI];
      if not VarIsOrdinal(lSkinIndexValue) then
        Continue;

      var lSkinIndex: Integer := lSkinIndexValue;
      if (lSkinIndex = aInt) or Assigned(lEditInfos) then begin
        var lIndexString := IntToStr(lSkinIndex);
        while Length(lIndexString) < 3 do
          lIndexString := '0' + lIndexString;

        var lLabel: string;
        case aType of
          ctToSummary: lLabel := lRaceFaceDialContainer.ElementSummaries[FDSL];
          ctToEditValue, ctEditInfo: lLabel := lRaceFaceDialContainer.ElementValues[FDSL];
        else
          lLabel := lRaceFaceDialContainer.ElementValues[FDSL];
        end;

        if lLabel <> '' then
          lIndexString := lIndexString + ' ' + lLabel;

        if Assigned(lEditInfos) then
          lEditInfos.Add(lIndexString)
        else if lSkinIndex = aInt then begin
          case aType of
            ctToStr, ctToSummary, ctToEditValue: Result := lIndexString;
            ctCheck: Result := '';
          end;
          Exit;
        end;
      end;
    end;

    case aType of
      ctToStr, ctToSummary: begin
        Result := lIntToStr;
        if aType = ctToStr then
          Result := Result + ' <Warning: Face Dial [' + lIntToStr + '] not found in "' + lRaceMainRecord.Name + '">';
      end;
      ctCheck: Result := '<Warning: Face Dial [' + lIntToStr + '] not found in "' + lRaceMainRecord.Name + '">';
      ctEditInfo: begin
        lEditInfos.Sort;
        Result := lEditInfos.CommaText;
      end;
    end;
  finally
    FreeAndNil(lEditInfos);
  end;
end;

function wbNPCFaceMorphToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  var lContainer: IwbContainer;
  if not Supports(aElement, IwbContainer, lContainer) then
    Exit;

  var lIntToStr := aInt.ToString;

  case aType of
    ctToStr, ctToSummary, ctToEditValue: begin
      Result := lIntToStr;
      if aType = ctToStr then
        Result := Result + ' <Warning: Could not resolve face morph phenotype>';
    end;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctCheck: begin
      Result := '<Warning: Could not resolve face morph phenotype>';
    end;
    ctEditType: begin
      Result := 'ComboBox';
      Exit;
    end;
    ctEditInfo: Result := '';
  end;

  var lRace := lContainer.ElementLinksTo['...\RNAM'];
  var lRaceMainRecord : IwbMainRecord;
  if not Supports(lRace, IwbMainRecord, lRaceMainRecord) then
    Exit;

  if lRaceMainRecord.Signature <> RACE then begin
    case aType of
      ctToStr: Result := lIntToStr + ' <Warning: "' + lRaceMainRecord.ShortName + '" is not a Race record>';
      ctCheck: Result := '<Warning: "' + lRaceMainRecord.ShortName + '" is not a Race record>';
    end;
    Exit;
  end;

  var lIsFemale := lContainer.ElementExists['...\ACBS\Flags\Female'];
  var lGender := 'Male';
  if lIsFemale then
    lGender := 'Female';

  var lRaceFaceMorphs := lRaceMainRecord.ElementByPath['Chargen and Skintones\' + lGender + '\Chargen\Face Morph Phenotypes'];

  var lRaceFaceMorphsContainer: IwbContainerElementRef;
    if not Supports(lRaceFaceMorphs, IwbContainerElementRef, lRaceFaceMorphsContainer) then begin
      case aType of
        ctToStr: Result := lIntToStr + ' <Warning: "' + lRaceMainRecord.ShortName + '" does not contain ' + lGender + ' Chargen Face Morph Phenotype>';
        ctCheck: Result := '<Warning: "' + lRaceMainRecord.ShortName + '" does not contain ' + lGender + ' Chargen Face Morph Phenotype>';
      end;
      Exit;
    end;

  var lEditInfos: TStringList := nil;
  if aType = ctEditInfo then
    lEditInfos := TStringList.Create;
  try
    for var lRaceFaceMorphIdx := 0 to Pred(lRaceFaceMorphsContainer.ElementCount) do begin
      var lRaceFaceMorph := lRaceFaceMorphsContainer.Elements[lRaceFaceMorphIdx];

      var lRaceFaceMorphContainer: IwbContainerElementRef;
      if not Supports(lRaceFaceMorph, IwbContainerElementRef, lRaceFaceMorphContainer) then
        Continue;

      var lMorphIndexValue := lRaceFaceMorphContainer.ElementNativeValues[FMRI];
      if not VarIsOrdinal(lMorphIndexValue) then
        Continue;

      var lMorphIndex: Integer := lMorphIndexValue;
      if (lMorphIndex = aInt) or Assigned(lEditInfos) then begin
        var lIndexString := IntToStr(lMorphIndex);
        while Length(lIndexString) < 3 do
          lIndexString := '0' + lIndexString;

        var lName: string;
        case aType of
          ctToSummary: lName := lRaceFaceMorphContainer.ElementSummaries[FMRN];
          ctToEditValue, ctEditInfo: lName := lRaceFaceMorphContainer.ElementValues[FMRN];
        else
          lName := lRaceFaceMorphContainer.ElementValues[FMRN];
        end;

        if lName <> '' then
          lIndexString := lIndexString + ' ' + lName;

        if Assigned(lEditInfos) then
          lEditInfos.Add(lIndexString)
        else if lMorphIndex = aInt then begin
          case aType of
            ctToStr, ctToSummary, ctToEditValue: Result := lIndexString;
            ctCheck: Result := '';
          end;
          Exit;
        end;
      end;
    end;

    case aType of
      ctToStr, ctToSummary: begin
        Result := lIntToStr;
        if aType = ctToStr then
          Result := Result + ' <Warning: Face Morph Phenotype [' + lIntToStr + '] not found in "' + lRaceMainRecord.Name + '">';
      end;
      ctCheck: Result := '<Warning: Face Morph Phenotype [' + lIntToStr + '] not found in "' + lRaceMainRecord.Name + '">';
      ctEditInfo: begin
        lEditInfos.Sort;
        Result := lEditInfos.CommaText;
      end;
    end;
  finally
    FreeAndNil(lEditInfos);
  end;
end;

function wbNVTREdgeToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;

  function IsExternal(out aEdgeLink: IwbContainerElementRef): Boolean;
  var
    Edge       : Integer;
    Triangle   : IwbContainerElementRef;
    Flags      : Int64;
    MainRecord : IwbMainRecord;
    EdgeLinks  : IwbContainerElementRef;
  begin
    Result := False;
    aEdgeLink := nil;
    if not Assigned(aElement) then
      Exit;

    var lName := aElement.Name;
    if lName = 'Edge 0-1' then
      Edge := 0
    else if lName = 'Edge 1-2' then
      Edge := 1
    else if lName = 'Edge 2-0' then
      Edge := 2
    else
      Exit;

    Triangle := aElement.Container as IwbContainerElementRef;
    if not Assigned(Triangle) then
      Exit;

    Flags := Triangle.ElementNativeValues['Flags'];
    Result := Flags and (1 shl Edge) <> 0;
    if not Result then
      Exit;

    MainRecord := aElement.ContainingMainRecord;
    if not Assigned(MainRecord) then
      Exit;

    if not Supports(MainRecord.ElementBySignature[NVEX], IwbContainerElementRef, EdgeLinks) then
      Exit;
    if (aInt < 0) or (aInt >= EdgeLinks.ElementCount) then
      Exit;

    Supports(EdgeLinks.Elements[aInt], IwbContainerElementRef, aEdgeLink);
  end;

var
  EdgeLink: IwbContainerElementRef;
begin
  Result := '';
  case aType of
    ctToStr, ctToSummary: begin
      Result := aInt.ToString;
      if IsExternal(EdgeLink) then
        if Assigned(EdgeLink) then
          Result := Result + ' (Triangle #' + EdgeLink.ElementValues['Triangle'] + ' in ' + EdgeLink.ElementValues['Navmesh'] + ')'
        else if aType = ctToStr then
          Result := Result + ' <Error: NVEX Edge Link #' + aInt.ToString + ' is missing>';
    end;
    ctToSortKey: begin
      Result := '00000000' + IntToHex(aInt, 4);
      if IsExternal(EdgeLink) and Assigned(EdgeLink) then
        Result := EdgeLink.ElementSortKeys['Navmesh', True] + '|' + EdgeLink.ElementSortKeys['Triangle', True];
    end;
    ctCheck:
      if IsExternal(EdgeLink) and not Assigned(EdgeLink) then
        Result := 'NVEX Edge Link #' + aInt.ToString + ' is missing';
  end;
end;

function wbPackageLocationAliasToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;

  if wbResolveAlias then begin
    var lMainRecord := aElement.ContainingMainRecord;
    if not Assigned(lMainRecord) then
      Exit;

    Result := wbAliasToStr(aInt, lMainRecord.ElementBySignature['QNAM'], aElement, aType);
  end else begin
    case aType of
      ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
      ctToSortKey: Result := IntToHex64(aInt, 8);
    end;
  end;
end;

function wbPERKRankIntToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  if not Assigned(aElement) then
    Exit;

  if not (aType in [ctToEditValue, ctToStr, ctToSummary]) then
    Exit;

  Result := IntToStr(Succ(aInt));
end;

function wbQuestAliasToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;

  if wbResolveAlias then begin
    var lMainRecord := aElement.ContainingMainRecord;
    if not Assigned(lMainRecord) then
      Exit;

    Result := wbAliasToStr(aInt, lMainRecord, aElement, aType);
  end else begin
    case aType of
      ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
      ctToSortKey: Result := IntToHex64(aInt, 8);
    end;
  end;
end;

function wbQuestExternalAliasToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;

  if wbResolveAlias then begin
    var lCER : IwbContainerElementRef;
    if not Supports(aElement.Container, IwbContainerElementRef, lCER) then
      Exit;

    Result := wbAliasToStr(aInt, lCER.ElementBySignature['ALEQ'], aElement, aType);
  end else begin
    case aType of
      ctToSortKey: Result := IntToHex64(aInt, 8);
      ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
    end;
  end;
end;

function wbREFRNavmeshTriangleToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  Navmesh    : IwbElement;
  Triangles  : IwbContainerElementRef;
begin
  case aType of
    ctToStr, ctToSummary: Result := aInt.ToString;
    ctToEditValue: Result := aInt.ToString;
    ctToSortKey: begin
      Result := IntToHex64(aInt, 8);
      Exit;
    end;
    ctCheck: Result := '';
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;

  if not wbTryGetContainerRefFromUnionOrValue(aElement, Container) then
    Exit;

  Navmesh := Container.Elements[0];
  if not wbTryGetMainRecord(Navmesh, MainRecord) then
    Exit;

  MainRecord := MainRecord.WinningOverride;

  if MainRecord.Signature <> NAVM then begin
    case aType of
      ctToStr, ctToSummary: begin
        Result := aInt.ToString;
        if aType = ctToStr then
          Result := Result + ' <Warning: "'+MainRecord.ShortName+'" is not a Navmesh record>';
      end;
      ctCheck: Result := '<Warning: "'+MainRecord.ShortName+'" is not a Navmesh record>';
    end;
    Exit;
  end;

  if (aType = ctCheck) and
     (
      Supports(MainRecord.ElementByPath['NVTR'], IwbContainerElementRef, Triangles)
   or Supports(MainRecord.ElementByPath['NVNM\Triangles'], IwbContainerElementRef, Triangles)
     ) then
    if aInt >= Triangles.ElementCount then
      Result := '<Warning: Navmesh triangle [' + aInt.ToString + '] not found in "' + MainRecord.Name + '">';
end;

function wbScaledInt4ToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
const
  PlusMinus : array[Boolean] of string = ('+', '-');
begin
  Result := '';
  case aType of
    ctToStr, ctToSummary, ctToEditValue: Result := FloatToStrF(aInt / 10000, ffFixed, 99, 4);
    ctToSortKey: begin
      Result := FloatToStrF(aInt / 10000, ffFixed, 99, 4);
      if Length(Result) < 22 then
        Result := StringOfChar('0', 22 - Length(Result)) + Result;
      Result := PlusMinus[aInt < 0] + Result;
    end;
    ctCheck: Result := '';
  end;
end;

function wbSceneAliasToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;

  if wbResolveAlias then begin
    var lMainRecord := aElement.ContainingMainRecord;
    if not Assigned(lMainRecord) then
      Exit;

    Result := wbAliasToStr(aInt, lMainRecord.ElementBySignature['PNAM'], aElement, aType);
  end else begin
    case aType of
      ctToSortKey: Result := IntToHex64(aInt, 8);
      ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
    end;
  end;
end;

function wbScriptObjectAliasToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) then
    Exit;

  if wbResolveAlias then begin
    var lCER := aElement.Container as IwbContainerElementRef;
    if not Assigned(lCER) then
      Exit;

    Result := wbAliasToStr(aInt, lCER.ElementByName['FormID'], aElement, aType);
  end else begin
    case aType of
      ctToStr, ctToSummary, ctToEditValue: Result := aInt.ToString;
      ctToSortKey: Result := IntToHex64(aInt, 8);
    end;
  end;
end;

procedure wbScriptObjectAliasSummary(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType = ctToSummary)) then
    Exit;

  var lAlias := aElement.NativeValue;
  if not VarIsOrdinal(lAlias) then
    Exit;

  if lAlias = -1 then
    aValue := wbSummaryEmpty
  else
    aValue := wbScriptObjectAliasToStr(lAlias, aElement, aType);
end;

function wbVertexToStr(aVertex: Integer; aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
var
  Triangle   : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
  Vertices   : IwbContainerElementRef;
  Vertex     : IwbContainerElementRef;
begin
  case aType of
    ctToStr, ctToSummary: begin
      Result := aInt.ToString;
      if not Assigned(aElement) then
        Exit;

      Triangle := aElement.Container as IwbContainerElementRef;
      if not Assigned(Triangle) then
        Exit;

      MainRecord := aElement.ContainingMainRecord;
      if not Assigned(MainRecord) then
        Exit;

      if not Supports(MainRecord.ElementByPath['NVNM\Vertices'], IwbContainerElementRef, Vertices) then
        Exit;

      if aInt >= Vertices.ElementCount then
        Exit;

      if aInt < 0 then
        Exit;

      Vertex := Vertices.Elements[aInt] as IwbContainerElementRef;

      with Vertex do try
        Result := Result + Format(' (%s, %s, %s)', [ElementEditValues['X'], ElementEditValues['Y'], ElementEditValues['Z']]);
      except
        // TODO: yikes, suppressing exceptions?
      end;
    end;
    ctToSortKey: begin
      Result := IntToHex(aInt, 4);
      if not Assigned(aElement) then
        Exit;

      Triangle := aElement.Container as IwbContainerElementRef;
      if not Assigned(Triangle) then
        Exit;

      MainRecord := aElement.ContainingMainRecord;
      if not Assigned(MainRecord) then
        Exit;

      if not Supports(MainRecord.ElementByPath['NVNM\Vertices'], IwbContainerElementRef, Vertices) then
        Exit;

      if aInt >= Vertices.ElementCount then
        Exit;

      if aInt < 0 then
        Exit;

      Vertex := Vertices.Elements[aInt] as IwbContainerElementRef;

      with Vertex do try
        Result := SortKey[False];
      except
        // TODO: yikes, suppressing exceptions?
      end;
    end;
    ctCheck: Result := '';
    ctToEditValue: Result := aInt.ToString;
    ctEditType: Result := '';
    ctEditInfo: Result := '';
  end;
end;

function wbVertexToStr0(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := wbVertexToStr(0, aInt, aElement, aType);
end;

function wbVertexToStr1(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := wbVertexToStr(1, aInt, aElement, aType);
end;

function wbVertexToStr2(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := wbVertexToStr(2, aInt, aElement, aType);
end;

function wbVTXTPosition(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';

  if aType = ctToSortKey then begin
    Result := IntToHex64(aInt div 17, 2) + IntToHex64(aInt mod 17, 2);
    Exit;
  end;

  if aType = ctCheck then begin
    if (aInt < 0) or (aInt > 288) then
      Result := '<Out of range: '+aInt.ToString+'>'
    else
      Exit;
  end;

  if aType in [ctToStr, ctToSummary] then
    Result := aInt.ToString + ' -> ' + IntToStr(aInt div 17) + ':' + IntToStr(aInt mod 17);
end;

function wbWeatherCloudSpeedToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  case aType of
    ctToStr, ctToSummary, ctToEditValue: Result := FloatToStrF((aInt - 127)/127/10, ffFixed, 99, 4);
    ctCheck: Result := '';
  end;
end;

function wbPackagePSDTMonthValueToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  var MainRecord := aElement.GetContainingMainRecord;
  if not Assigned(MainRecord) then
    Exit('Unknown: ' + IntToStr(aInt));

  if MainRecord.Version >= 122 then
    aInt := Pred(aInt);

  case aType of
    ctToStr, ctToSummary: Result := wbPackageScheduleMonthEnum.ToString(aInt, aElement, aType = ctToSummary);
    ctToSortKey: Result := IntToHex(aInt, 16);
    ctCheck: Result := wbPackageScheduleMonthEnum.Check(aInt, aElement);
    ctToEditValue: Result := wbPackageScheduleMonthEnum.ToEditValue(aInt, aElement);
    ctEditType: Result := 'ComboBox';
    ctEditInfo: Result := wbPackageScheduleMonthEnum.EditInfo[aElement].ToCommaText;
  end;
end;

{>>> To String Callback Procedures <<<} //26

procedure wbABGRToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
  A         : IwbElement;
  R, G, B   : string;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

    A := Container.Elements[0];
    B := Container.Elements[1].Summary;
    G := Container.Elements[2].Summary;
    R := Container.Elements[3].Summary;

  if Assigned(A) then
    if (A.ConflictPriority <= cpIgnore) or (A.Def.DefType = dtByteArray) then
      A := nil;

  if Assigned(A) then
    aValue := 'RGBA(' + R + ', ' + G + ', ' + B + ', ' + A.Summary + ')'
  else
    aValue := 'RGB(' + R + ', ' + G + ', ' + B + ')';
end;

procedure wbACBSFlagsToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck])) then
    Exit;

  case aType of
    ctCheck: begin
      var lValue := aElement.NativeValue;
      var lMainRecord := aElement.ContainingMainRecord;
      if not Assigned(lMainRecord) then
        Exit;

      if (lValue and $80) <> 0 then
        if (lValue and $10) = 0 then
          aValue := ' <Warning: NPC [' + lMainRecord.ShortName + '] Matches PC Level, but does not Auto Calc Stats >';
    end;
  end;
end;

procedure wbACHRToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck])) then
    Exit;

  var lMainRecord := aElement as IwbMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  if Assigned(lMainRecord.ElementBySignature[XLCM]) then
    Exit;

  var lNAME := lMainRecord.ElementBySignature[NAME];
  if not Assigned(lNAME) then
    Exit;

  var lNAMELinksTo := lNAME.LinksTo as IwbMainRecord;
  var lVisited: TArray<IwbMainRecord>;
  while Assigned(lNAMELinksTo) do
  begin
    var lMaster := lNAMELinksTo.MasterOrSelf;
    for var lVisitedRecord in lVisited do
      if lVisitedRecord = lMaster then
        Exit;
    lVisited := lVisited + [lMaster];

    var lTPLT := lNAMELinksTo.ElementBySignature[TPLT];
    if not Assigned(lTPLT) then
      Exit;

    var lTPLTLinksTo := lTPLT.LinksTo as IwbMainRecord;
    if not Assigned(lTPLTLinksTo) then
      Exit;

    if lTPLTLinksTo.Signature = LVLN then
    begin
      aValue := ' <Hint: Actor uses a leveled template, but has no Level Modifier>';
      Exit;
    end;

    lNAMELinksTo := lTPLTLinksTo;
  end;
end;
procedure wbBGRAToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container  : IwbContainerElementRef;
  A          : IwbElement;
  R, G, B    : string;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  if Container.ElementCount >= 3 then begin
    B := Container.Elements[0].Summary;
    G := Container.Elements[1].Summary;
    R := Container.Elements[2].Summary;
  end else
    Exit;

  if Container.ElementCount >= 4 then
    A := Container.Elements[3]
  else
    A := nil;

  if Assigned(A) then
    if (A.ConflictPriority <= cpIgnore) or (A.Def.DefType = dtByteArray) then
      A := nil;

  if Assigned(A) then
    aValue := 'RGBA(' + R + ', ' + G + ', ' + B + ', ' + A.Summary + ')'
  else
    aValue := 'RGB(' + R + ', ' + G + ', ' + B + ')';
end;

procedure wbCELLRegionToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck, ctToStr])) then
    Exit;

  var lCell := aElement.ContainingMainRecord;
  if not Assigned(lCell) then
    Exit;

  var lWorld := lCell.ElementLinksTo['Worldspace'] as IwbMainRecord;
  if not Assigned(lWorld) then
    Exit;

  var lRegion := aElement.LinksTo as IwbMainRecord;
  if not Assigned(lRegion) then
    Exit;

  var lWNAM := lRegion.ElementLinksTo['WNAM'] as IwbMainRecord;
  if not Assigned(lWNAM) then
    Exit;

  if lWorld.MasterOrSelf <> lWNAM.MasterOrSelf then
    case aType of
      ctCheck: aValue := '<Warning: ' + aElement.EditValue + ' is invalid for this Worldspace>';
      ctToStr: aValue := aElement.EditValue + ' <Warning: Region is invalid for this Worldspace>';
    end;
end;

procedure wbConditionToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
  cerCTDA   : IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var lGameDef := aElement.GameDefObj;
  if gcConditionWrapsCTDA in lGameDef.Capabilities then begin
    if not Supports(Container.RecordBySignature[CTDA], IwbContainerElementRef, cerCTDA) then
      Exit;
  end else
    cerCTDA := Container;

  var Typ : Byte := cerCTDA.Elements[0].NativeValue;
  var Func := cerCTDA.Elements[3];

  if (cerCTDA.ElementCount >= 9)
  and (cerCTDA.Elements[7].Def.DefType <> dtEmpty)
  and (cerCTDA.Elements[8].Def.DefType <> dtEmpty) then begin
    var RunOn := cerCTDA.Elements[7];

    var RunOnInt: Integer := RunOn.NativeValue;

    if lGameDef.IsFalloutNV then begin
      var FuncInt: Integer := Func.NativeValue;
      if (FuncInt = 106) or (FuncInt = 285) then
        RunOnInt := 0;
    end;

    if RunOnInt = 2 then
      aValue := '(' + cerCTDA.Elements[8].Summary + ')'
    else
      aValue := RunOn.Summary.Replace(' ', '', [rfReplaceAll]);
  end
  else
    if (Typ and $02) = 0 then
      aValue := 'Subject'
    else
      aValue := 'Target';

  aValue := aValue + '.' + Func.Summary;

  var Param1 := cerCTDA.Elements[5];
  if Param1.ConflictPriority <> cpIgnore then begin
    aValue := aValue + '(' {+ Param1.Name + ': '} + Param1.Summary;

    var Param2 := cerCTDA.Elements[6];
    if Param2.ConflictPriority <> cpIgnore then
      aValue := aValue + ', ' {+ Param2.Name + ': '} + Param2.Summary;

    aValue := aValue + ')';
  end;

  case Typ and $E0 of
    $00: aValue := aValue + ' = ';
    $20: aValue := aValue + ' <> ';
    $40: aValue := aValue + ' > ';
    $60: aValue := aValue + ' >= ';
    $80: aValue := aValue + ' < ';
    $A0: aValue := aValue + ' <= ';
  end;

  aValue := aValue + cerCTDA.Elements[2].Summary;

  var Conditions: IwbContainerElementRef;
  if Supports(Container.Container, IwbContainerElementRef, Conditions) then
  begin
    var l := Conditions.ElementCount;
    if (l < 2) or Container.Equals(Conditions.Elements[Pred(l)]) then
      Exit;
  end;

  if (Typ and $01) = 0 then
    aValue := aValue + ' AND'
  else
    aValue := aValue + ' OR';
end;

procedure wbConditionOwnerToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.NativeValue <> 0 then
    Exit;

  case aType of
    ctToStr, ctToSummary: aValue := 'Player [NPC_:00000000]';
  end;
end;


procedure wbCrowdPropertyToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container: IwbContainerElementRef;
  MainRecord: IwbMainRecord;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var ActorForm := Container.ElementByName['Actor'];
  if not wbTryGetMainRecord(ActorForm, MainRecord) then
    Exit;

  var ActorValueData := Container.ElementByName['Value'];
  if not Assigned(ActorValueData) then
    Exit;

  aValue := MainRecord.EditorID + ' = ' + ActorValueData.Summary;

  if not (gcCurveTableProperties in aElement.GameDefObj.Capabilities) then
    Exit;

  if not wbTryGetMainRecord(Container.ElementByName['Curve Table'], MainRecord) then
    Exit;

  aValue := aValue + ' {Curve Table: ' + MainRecord.ShortName + '}';
end;

procedure wbDIALQuestToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement : IwbElement; aType : TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck, ctToStr])) then
    Exit;

  var lBNAM := aElement.ContainingMainRecord.ElementBySignature[BNAM];
  if not Assigned(lBNAM) then
    Exit;

  var lBranch := lBNAM.LinksTo as IwbMainRecord;
  if not Assigned(lBranch) then
    Exit;

  var lBranchQNAM := lBranch.ElementBySignature[QNAM];
  if not Assigned(lBranchQNAM) then
    Exit;

  var lBranchQuest := lBranchQNAM.LinksTo as IwbMainRecord;
  if not Assigned(lBranchQuest) then
    Exit;

  var lElementQuest := aElement.LinksTo as IwbMainRecord;
  if not Assigned(lElementQuest) then
    Exit;

  if lElementQuest.MasterOrSelf = lBranchQuest.MasterOrSelf then
    Exit;

  case aType of
    ctCheck : aValue := '<Warning: does not match Quest assigned on Branch>';
    ctToStr : aValue := aValue + ' <Warning: does not match Quest assigned on Branch>';
  end;
end;

function MemberSummary(const aContainer: IwbContainerElementRef; const aPath, aExcept: string): string;
begin
  var lMember := aContainer.ElementByPath[aPath];
  if not Assigned(lMember) then
    Exit('');
  Result := lMember.Summary;
  if Result = aExcept then
    Result := '';
end;

function wbNothingWithout(const aMembers: array of string): TwbToStrCallback;
begin
  var lMembers: TArray<string>;
  SetLength(lMembers, Length(aMembers));
  for var i := 0 to High(aMembers) do
    lMembers[i] := aMembers[i];

  Result := procedure(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType)
    var
      Container  : IwbContainerElementRef;
      IntegerDef : IwbIntegerDef;
    begin
      if not (Assigned(aElement) and (aType = ctToSummary) and Supports(aElement.Container, IwbContainerElementRef, Container)) then
        Exit;

      var lIsSet := False;
      for var lMember in lMembers do
        lIsSet := lIsSet or (Container.ElementNativeValues[lMember] <> 0);

      if not lIsSet then
        aValue := wbSummaryEmpty
      else if (aValue = '') and Supports(aElement.ValueDef, IwbIntegerDef, IntegerDef) then
        if Assigned(IntegerDef.Formater[aElement]) then
          aValue := IntegerDef.Formater[aElement].ToString(aElement.NativeValue, aElement, True)
        else
          aValue := aElement.Value;
    end;
end;

procedure wbSignedToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType = ctToSummary)) then
    Exit;

  var lNumber := aElement.NativeValue;
  if VarIsOrdinal(lNumber) then
    aValue := FormatFloat('+0;-0;+0', lNumber);
end;

procedure wbScriptStructsToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if aType <> ctToSummary then
    Exit;

  var lStructs: IwbContainerElementRef;
  var lMembers: IwbContainerElementRef;
  if Supports(aElement, IwbContainerElementRef, lStructs) and (lStructs.ElementCount = 1) and
     Supports(lStructs.Elements[0], IwbContainerElementRef, lMembers) and (lMembers.ElementCount <> 1)
  then
    aValue := '<1 struct>';
end;

procedure wbScriptPropertyFlagsToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType = ctToSummary)) then
    Exit;

  if aElement.NativeValue = 1 then
    aValue := wbSummaryEmpty
  else
    aValue := aElement.Value;
end;

procedure wbNumberOfBurstsToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
begin
  if not (Assigned(aElement) and (aType = ctToSummary) and Supports(aElement.Container, IwbContainerElementRef, Container)) then
    Exit;

  if Container.ElementNativeValues['Fire Count'] = 0 then
    aValue := 'Number of Bursts ' + aElement.Value
  else if Container.ElementNativeValues['Fire Count'] = 1 then
    aValue := Container.ElementValues['Fire Count']
  else
    aValue := 'Fire Count ' + Container.ElementValues['Fire Count'] + ', Number of Bursts ' + aElement.Value;
end;

procedure wbAggroRadiusToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
begin
  if not (Assigned(aElement) and (aType = ctToSummary) and (aElement.NativeValue <> 0) and Supports(aElement.Container, IwbContainerElementRef, Container)) then
    Exit;

  if aElement.NativeValue <> 1 then
    aValue := aElement.Name + ' ' + aElement.Value + ', ';
  aValue := aValue + 'Aggro Radius ' + MemberSummary(Container, 'Aggro Radius', '');
end;

procedure wbOwnerRankToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container  : IwbContainerElementRef;
  IntegerDef : IwbIntegerDef;
begin
  if not (Assigned(aElement) and (aType = ctToSummary) and (aElement.NativeValue <> 0) and Supports(aElement.Container, IwbContainerElementRef, Container)) then
    Exit;

  if Supports(aElement.ValueDef, IwbIntegerDef, IntegerDef) then
    aValue := aElement.Name + ' ' + IntegerDef.Formater[aElement].ToString(aElement.NativeValue, aElement, True) + ', Rank ' + MemberSummary(Container, 'Rank', '');
end;

procedure wbTrainingLevelToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
begin
  if Assigned(aElement) and (aType = ctToSummary) and (aElement.NativeValue <> 0) and Supports(aElement.Container, IwbContainerElementRef, Container) then
    aValue := 'Teaches ' + MemberSummary(Container, 'Teaches', '') + ', ' + aElement.Name + ' ' + aElement.Value;
end;

procedure wbMovementSpeedsToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
  Direction : IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  aValue := '';
  for var i := 0 to Pred(Container.ElementCount) do
    if Supports(Container.Elements[i], IwbContainerElementRef, Direction) then begin
      var lNames := '';
      var lSpeeds := '';
      for var j := 0 to Pred(Direction.ElementCount) do begin
        var lSpeed := Direction.Elements[j];
        if lSpeed.ConflictPriority > cpIgnore then begin
          lNames := lNames + '/' + lSpeed.Name;
          lSpeeds := lSpeeds + '/' + lSpeed.Summary;
        end;
      end;

      if lSpeeds.Replace('/', '') = '' then
        Continue;

      if aValue = '' then
        aValue := lNames.Substring(1) + ': '
      else
        aValue := aValue + ', ';
      aValue := aValue + Direction.Name + ' ' + lSpeeds.Substring(1);
    end;
end;

procedure wbEFITToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;

  procedure Add(const aText, aFormat: string);
  begin
    if aText <> '' then
      aValue := Trim(aValue + ' ' + Format(aFormat, [aText]));
  end;

begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  aValue := '';
  var lEffect: IwbMainRecord;
  var lFlags: Int64 := $180000;
  if Supports(Container.ElementLinksTo['Magic Effect Name'], IwbMainRecord, lEffect) and (lEffect.Signature = 'MGEF') then
    lFlags := lEffect.ElementNativeValues['DATA\Flags'];
  if lFlags and $180000 <> 0 then
    Add(MemberSummary(Container, 'Actor Value', 'None'), '%s');
  if lFlags and $100 = 0 then
    Add(MemberSummary(Container, 'Magnitude', '0'), '%s');
  if lFlags and $80 = 0 then
    Add(MemberSummary(Container, 'Duration', '0'), 'for %s s');
  if lFlags and $200 = 0 then
    Add(MemberSummary(Container, 'Area', '0'), '(area %s)');
  Add(MemberSummary(Container, 'Type', IfThen(aValue <> '', 'Self')), 'on %s');
end;

procedure wbEffectNameToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Effect : IwbMainRecord;
begin
  if Assigned(aElement) and (aType = ctToSummary) and Supports(aElement.LinksTo, IwbMainRecord, Effect) and (Effect.Signature = 'MGEF') then
    aValue := Effect.FullName;
end;

procedure wbFactionRelationToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container: IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var Faction := Container.Elements[0];
  if not Assigned(Faction.LinksTo) then
    Exit;

  var Reaction := Container.Elements[1];

  aValue := Faction.Value;

  if aElement.GameDefObj.IsOblivion then begin
    var NativeReaction := Reaction.NativeValue;

    aValue := IntToStr(NativeReaction) + ' ' + aValue;

    if NativeReaction >= 0 then
      aValue := '+' + aValue;

    Exit;
  end;

  aValue := Container.Elements[2].Value + ' ' + aValue;
end;

procedure wbIdleScriptTopicToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;

  procedure Add(const aPrefix, aText: string);
  begin
    if aText = '' then
      Exit;
    if aValue <> '' then
      aValue := aValue + ', ';
    aValue := aValue + aPrefix + aText;
  end;

begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  aValue := '';
  Add('Idle Time ', MemberSummary(Container, 'XPRD', '0'));
  Add('Idle ', MemberSummary(Container, 'INAM', 'NULL'));
  Add('Topic ', MemberSummary(Container, 'TNAM', 'NULL'));
  Add('Script: ', MemberSummary(Container, 'Embedded Script', wbSummaryEmpty));
  if aValue = '' then
    aValue := wbSummaryEmpty;
end;

procedure wbItemToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container  : IwbContainerElementRef;
  ItemString : string;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  // check for second struct
  if Container.Elements[0].ElementType = etSubRecord then
    Container := Container.Elements[0] as IwbContainerElementRef;

  ItemString := wbGetItemStr(Container);

  if Length(ItemString) = 0 then
    Exit;

  aValue := ItemString;
end;

procedure wbLANDTextureToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not Assigned(aElement) then
    Exit;

  if aElement.NativeValue <> 0 then
    Exit;

  var lDefaultTexture := aElement.GameDefObj.DefaultLandTexture;

  case aType of
    ctToStr, ctToSummary : aValue := lDefaultTexture + ' [LTEX:00000000]';
  end;
end;

procedure wbINFOResponseFileNameToStr(var aValue: string; aBasePtr, aEndptr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctToStr])) then
    Exit;

  var lGameDef := aElement.ContextObj.GameDefObj;
  if not Assigned(lGameDef) then
    Exit;

  var lContainer := aElement.Container as IwbContainerElementRef;
  if not Assigned(lContainer) then
    Exit;

  var lINFORec := aElement.ContainingMainRecord;
  if not Assigned(lINFORec) then
    Exit;

  var lDIALRec := lINFORec.ElementLinksTo['Topic'] as IwbMainRecord;
  if not Assigned(lDIALRec) then
    Exit;

  var lQUSTRec :=
  if lGameDef.IsOblivion or lGameDef.IsFallout3 then
    lINFORec.ElementLinksTo['QSTI'] as IwbMainRecord
  else
    lDIALRec.ElementLinksTo['QNAM'] as IwbMainRecord;
  if not Assigned(lQUSTRec) then
    Exit;

  var lResponseNumber := lContainer.ElementNativeValues['Response Number'];
  var lINFOFormID := lINFORec.FormID;
  var lDIALEditorID := lDIALRec.EditorID;
  var lQUSTEditorID := lQUSTRec.EditorID;

  var lExt := '.fuz';
  if lGameDef.IsOblivion then
    lExt := '.mp3';
  if lGameDef.IsFallout3 then
    lExt := '.ogg';

  var lDIALLength := Length(lDIALEditorID);
  var lQUSTLength := Length(lQUSTEditorID);

  if (not lGameDef.IsOblivion) and (lDIALLength + lQUSTLength > 25) then
  begin
    if lQUSTLength > 10 then
    begin
      lQUSTLength := 10;
      lDIALLength := 15;
    end
    else
      lDIALLength := 25 - lQUSTLength;
  end;

  lDIALEditorID := Copy(lDIALEditorID, 1, lDIALLength);
  lQUSTEditorID := Copy(lQUSTEditorID, 1, lQUSTLength);

  aValue :=
    lQUSTEditorID + '_' +
    lDIALEditorID + '_' +
    IntToHex((lINFOFormID.ToCardinal and $FFFFFF), 8) + '_' +
    IntToStr(lResponseNumber) + lExt;
end;

procedure wbLCTNUniqueNPCToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck, ctToStr, ctToSummary])) then
    Exit;

  var lLinksTo := aElement.LinksTo as IwbMainRecord;
  if not Assigned(lLinksTo) then
    Exit;

  var lACBS := lLinksTo.ElementBySignature[ACBS] as IwbContainerElementRef;
  if not Assigned(lACBS) then
    Exit;

  if (lACBS.ElementNativeValues['Flags'] and $20) = 0 then
    case aType of
      ctCheck: aValue := ' <Warning: NPC [' + lLinksTo.EditorID + '] is not flagged as Unique>';
      ctToStr: aValue := aValue + ' <Warning: NPC is not flagged as Unique>';
      ctToSummary: aValue := lLinksTo.ShortName + ' <Warning: NPC is not flagged as Unique>';
    end;
end;

procedure wbNPCCrimeFactionToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck])) then
    Exit;

  var lLinksTo := aElement.LinksTo as IwbMainRecord;
  if not Assigned(lLinksTo) then
    Exit;

  lLinksTo := lLinksTo.MasterOrSelf;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lFactions := lMainRecord.ElementByName['Factions'] as IwbContainerElementRef;
  if not Assigned(lFactions) then
  begin
    aValue := ' <Warning: Actor has a crime faction, but is not a member of it>';
    Exit;
  end;

  for var lIndex := 0 to Pred(lFactions.ElementCount) do
  begin
    var lFactionEntry := lFactions[lIndex] as IwbContainerElementRef;
    if not Assigned(lFactionEntry) then
      Continue;

    var lFaction := lFactionEntry.ElementByName['Faction'];
    if not Assigned(lFaction) then
      Continue;

    var lFactionLinksTo := lFaction.LinksTo as IwbMainRecord;
    if not Assigned(lFactionLinksTo) then
      Continue;

    lFactionLinksTo := lFactionLinksTo.MasterOrSelf;

    if lLinksTo = lFactionLinksTo then
      Exit;
  end;

  aValue := ' <Warning: Actor has a crime faction, but is not a member of it>';
end;

procedure wbNPCPackageToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not Assigned(aElement) then
    Exit;

  var lPACKRecord : IwbMainRecord;
  if not Supports(aElement.LinksTo, IwbMainRecord, lPACKRecord) then
    Exit;

  var lQNAM := lPACKRecord.ElementBySignature[QNAM];
  if not Assigned(lQNAM) then
    Exit;

  var lQUSTRecord : IwbMainRecord;
  if not Supports(lQNAM.LinksTo, IwbMainRecord, lQUSTRecord) then
    Exit;

  case aType of
    ctCheck: aValue := '<Error: Package [' + lPACKRecord.EditorID + '] is owned by Quest [' + lQUSTRecord.EditorID + '] and cannot be assigned to an NPC record>';
    ctToStr: aValue := aElement.EditValue + ' <Error: Package is owned by Quest [' + lQUSTRecord.EditorID + '] and cannot be assigned to an NPC record>';
  end;
end;

procedure wbNPCTemplateToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck])) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lACBS := lMainRecord.ElementBySignature[ACBS] as IwbContainerElementRef;
  if not Assigned(lACBS) then
    Exit;

  if (lACBS.ElementNativeValues['Flags'] and $20) = 0 then
    Exit;

  var lLinksTo := aElement.LinksTo as IwbMainRecord;
  var lVisited: TArray<IwbMainRecord>;
  while Assigned(lLinksTo) do
  begin
    var lMaster := lLinksTo.MasterOrSelf;
    for var lVisitedRecord in lVisited do
      if lVisitedRecord = lMaster then
        Exit;
    lVisited := lVisited + [lMaster];

    if lLinksTo.Signature = LVLN then
    begin
      aValue := ' <Warning: NPC has a leveled template, but is flagged unique>';
      Exit;
    end;

    var lTemplate := lLinksTo.ElementBySignature[TPLT];
    if not Assigned(lTemplate) then
      Exit;

    lLinksTo := lTemplate.LinksTo as IwbMainRecord;
  end;
end;

procedure wbPACKDataInputIndexToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck, ctToStr])) then
    Exit;

  var lIndexText :=
  if aType = ctToStr then
    aValue
  else
    VarToStr(aElement.NativeValue);

  if lIndexText = '255' then begin
    if aType = ctToStr then
      aValue := '[255] None';

    Exit;
  end;

  var lMainRecord := aElement.ContainingMainRecord;
  var lDepth := 0;
  while Assigned(lMainRecord) do begin
    var lPKCU := lMainRecord.ElementBySignature[PKCU] as IwbContainerElementRef;
    if not Assigned(lPKCU) then
      Exit;

    var lTemplate := lPKCU.ElementByName['Package Template'];
    if not Assigned(lTemplate) then
      Exit;

    if lTemplate.NativeValue = 0 then
      Break;

    Inc(lDepth);
    if lDepth > 32 then
      Exit;

    lMainRecord := lTemplate.LinksTo as IwbMainRecord;
  end;

  if not Assigned(lMainRecord) then
    Exit;

  var lDataInputs := lMainRecord.ElementByName['Data Inputs'] as IwbContainerElementRef;
  if not Assigned(lDataInputs) then
    Exit;

  var lFound := False;
  var lName := '';
  for var lIndex := 0 to Pred(lDataInputs.ElementCount) do begin
    var lDataInput := lDataInputs[lIndex] as IwbContainerElementRef;
    if not Assigned(lDataInput) then
      Continue;

    var lUNAM := lDataInput.ElementBySignature[UNAM];
    if not Assigned(lUNAM) or not SameText(lUNAM.EditValue, lIndexText) then
      Continue;

    lFound := True;
    var lBNAM := lDataInput.ElementBySignature[BNAM];
    if Assigned(lBNAM) then
      lName := lBNAM.EditValue;
    Break;
  end;

  case aType of
    ctCheck: begin
      if not lFound then
        aValue := ' <Warning: Data Input [' + lIndexText + '] not found>';
    end;
    ctToStr: begin
      if lFound and (lName <> '') then
      begin
        while Length(aValue) < 3 do
          aValue := '0' + aValue;

        aValue := '[' + aValue + '] ' + lName;
      end else if not lFound then
        aValue := aValue + ' <Warning: Data Input not found>';
    end;
  end;
end;

procedure wbPACKScheduleToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var Hour := MemberSummary(Container, 'Time', 'Any');
  if Hour = '' then
    Hour := MemberSummary(Container, 'Hour', 'Any');
  aValue := Hour;
  if Hour = '' then
    aValue := 'Any time'
  else if StrToIntDef(Hour, -1) >= 0 then
    aValue := aValue + ':' + MemberSummary(Container, 'Minute', '').PadLeft(2, '0');

  var Duration := MemberSummary(Container, 'Duration (Hours)', '0');
  if Duration <> '' then
    aValue := aValue + ' for ' + Duration + IfThen(Duration = '1', ' hour', ' hours');

  var Month := MemberSummary(Container, 'Month', 'Any');
  var Day := MemberSummary(Container, 'Date', 'Any');
  if (Day <> '') and (Month = '') then
    Day := 'day ' + Day;
  Day := Trim(Day + ' ' + Month);
  if Day <> '' then
    aValue := aValue + ', ' + Day;
  Day := MemberSummary(Container, 'Day Of Week', 'Any');
  if Day <> '' then
    aValue := aValue + ', ' + Day;
end;

// aTabs: for each entry point the names of its tabs, separated by commas
function wbPerkConditionTabToStr(const aTabs: TArray<string>): TwbToStrCallback;
begin
  var lTabs := aTabs;

  Result :=
    procedure(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType)
    begin
      if not (aType in [ctToStr, ctToSummary]) then
        Exit;

      var lContainer: IwbContainerElementRef;
      if not Supports(aElement, IwbContainerElementRef, lContainer) then
        Exit;

      var lEntryPoint := lContainer.ElementNativeValues['..\..\..\DATA\Entry Point\Entry Point'];
      if not VarIsOrdinal(lEntryPoint) or (lEntryPoint < 0) or (lEntryPoint > High(lTabs)) then
        Exit;

      var lNames := string(lTabs[Integer(lEntryPoint)]).Split([',']);
      var lTab := aElement.NativeValue;
      if not VarIsOrdinal(lTab) or (lTab < 0) or (lTab > High(lNames)) then
        Exit;

      if aType = ctToSummary then
        aValue := lNames[Integer(lTab)]
      else
        aValue := aValue + ' (' + lNames[Integer(lTab)] + ')';
    end;
end;

procedure wbPERKRankToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not Assigned(aElement) then
    Exit;

  if not (aType in [ctCheck, ctToStr, ctToSummary]) then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lNumRanks := lMainRecord.ElementByPath['DATA\Num Ranks'];
  if not Assigned(lNumRanks) then
    Exit;

  var lNumRanksInt : Integer := lNumRanks.NativeValue;
  if lNumRanksInt < 1 then
    lNumRanksInt := 1;

  if StrToIntDef(aElement.EditValue, 0) <= lNumRanksInt then
    Exit;

  case aType of
    ctCheck: aValue := '<Warning: Rank is greater then Num Ranks [' + IntToStr(lNumRanksInt) + ']>';
    ctToStr: aValue := aValue + ' <Warning: Rank is greater then Num Ranks [' + IntToStr(lNumRanksInt) + ']>';
    ctToSummary: aValue := aElement.EditValue + ' <Warning: Rank is greater then Num Ranks [' + IntToStr(lNumRanksInt) + ']>';
  end;
end;

procedure wbObjectPropertyToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container  : IwbContainerElementRef;
  MainRecord : IwbMainRecord;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var ActorValueForm := Container.ElementByName['Actor Value'];
  if not wbTryGetMainRecord(ActorValueForm, MainRecord) then
    Exit;

  var ActorValueData := Container.ElementByName['Value'];
  if not Assigned(ActorValueData) then
    Exit;

  aValue := MainRecord.EditorID + ' = ' + ActorValueData.Summary;

  if not (gcCurveTableProperties in aElement.GameDefObj.Capabilities) then
    Exit;

  if not wbTryGetMainRecord(Container.ElementByName['Curve Table'], MainRecord) then
    Exit;

  aValue := aValue + ' {Curve Table: ' + MainRecord.ShortName + '}';
end;

procedure wbQUSTAliasToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not Assigned(aElement) then
    Exit;

  var lAlias : IwbContainerElementRef;
  if not Supports(aElement, IwbContainerElementRef, lAlias) then
    Exit;

  var lFlags := lAlias.ElementBySignature[FNAM];
  if not Assigned(lFlags) then
    Exit;

  var lFlagsValue := lFlags.NativeValue;
  // Optional
  if (lFlagsValue and $2) <> 0 then
    Exit;

  // Forced By Aliases
  if (lFlagsValue and $800) <> 0 then
    Exit;

  // Matching Ref - Players Only
  if aElement.ContextObj.GameDefObj.IsFallout76 and ((lFlagsValue and $4000000) <> 0) then
    Exit;

  if lAlias.Name = 'Reference Alias' then begin
    if Assigned(lAlias.ElementBySignature[ALFF]) or
       Assigned(lAlias.ElementByName['Specific Reference']) or
       Assigned(lAlias.ElementByName['Unique Actor']) or
       Assigned(lAlias.ElementByName['Unique Reference']) or
       Assigned(lAlias.ElementByName['Location Alias Reference']) or
       Assigned(lAlias.ElementByName['External Alias Reference']) or
       Assigned(lAlias.ElementByName['Create Reference To Object']) or
       Assigned(lAlias.ElementByName['Create Matching Ref']) or
       Assigned(lAlias.ElementByName['Find Matching Reference']) or
       Assigned(lAlias.ElementByName['Match Conditions'])
    then
      Exit;
  end;

  if lAlias.Name = 'Location Alias' then begin
    if Assigned(lAlias.ElementBySignature[ALFL]) or
       Assigned(lAlias.ElementBySignature[ALPN]) or
       Assigned(lAlias.ElementBySignature[ALSY]) or
       Assigned(lAlias.ElementByName['Reference Alias Location']) or
       Assigned(lAlias.ElementByName['External Alias Location']) or
       Assigned(lAlias.ElementByName['Find Matching Location']) or
       Assigned(lAlias.ElementByName['Match Conditions']) or
       Assigned(lAlias.ElementByName['Planet Content Request'])
    then
      Exit;
  end;

  case aType of
    ctCheck: aValue := '<Warning: ' + lAlias.Summary + ' is non-optional and Forced to NONE>';
    ctToStr: aValue := lAlias.Summary + ' <Warning: Alias is non-optional and Forced to NONE>';
  end;
end;

procedure wbQUSTNextAliasIDToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  lAliases   : IwbContainerElementRef;
  lSignature : TwbSignature;
begin
  if (aType <> ctCheck) or not Assigned(aElement) then
    Exit;
  var lQuest := aElement.ContainingMainRecord;
  if not Assigned(lQuest) or not Supports(lQuest.ElementByName['Aliases'], IwbContainerElementRef, lAliases) then
    Exit;

  var lMessages := '';
  var lHighest: Int64 := -1;
  var lCollection: Int64 := -1;
  var lIDs := TDictionary<Int64, Integer>.Create;
  try
    var lCount: TProc<Int64> := procedure(aID: Int64)
      begin
        if aID < 0 then
          Exit;
        lHighest := Max(lHighest, aID);
        var lTimes := 0;
        lIDs.TryGetValue(aID, lTimes);
        lIDs.AddOrSetValue(aID, Succ(lTimes));
        if lTimes = 1 then
          lMessages := lMessages + Format(' <Warning: Alias ID %d belongs to more than one alias>', [aID]);
      end;
    // the alias of a collection has the collection's ID and counts with it
    var lCountOfCollection: TProc<Int64, Int64> := procedure(aCollectionID, aID: Int64)
      begin
        if aID = aCollectionID then
          Exit;
        lMessages := lMessages + Format(' <Warning: The alias of collection %d has another Alias ID, %d>', [aCollectionID, aID]);
        lCount(aID);
      end;

    for var i := 0 to Pred(lAliases.ElementCount) do begin
      var lID := wbQUSTAliasID(lAliases.Elements[i], lSignature);
      if (lSignature = ALST) and (lCollection >= 0) then
        lCountOfCollection(lCollection, lID)
      else
        lCount(lID);
      lCollection := -1;
      if lSignature = ALCS then begin
        var lInner := wbQUSTInnerAliasID(lAliases.Elements[i]);
        if lInner >= 0 then
          lCountOfCollection(lID, lInner);
        if wbQUSTAliasStandsBehindCollection(aElement) then
          lCollection := lID;
      end;
    end;
  finally
    lIDs.Free;
  end;

  if (lHighest >= 0) and (wbNumberOf(aElement) <= lHighest) then
    lMessages := lMessages + Format(' <Warning: Is not above the highest Alias ID, %d, so an alias added in the Creation Kit can get an ID that is taken>', [lHighest]);
  if lMessages <> '' then
    aValue := Trim(lMessages);
end;

procedure wbQUSTEventToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not Assigned(aElement) then
    Exit;

  if not aElement.ContextObj.Settings.BuildRefs then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  for var lRefByIdx := 0 to Pred(lMainRecord.ReferencedByCount) do
  begin
    var lRefBy := lMainRecord.ReferencedBy[lRefByIdx];
    if not Assigned(lRefBy) then
      Continue;

    if lRefBy.Signature = SMQN then begin
      var lQuests := lRefBy.ElementByName['Quests'] as IwbContainerElementRef;
      if not Assigned(lQuests) then
        Continue;

      for var lQuestIdx := 0 to Pred(lQuests.ElementCount) do begin
        var lQuest := lQuests.Elements[lQuestIdx] as IwbContainerElementRef;
        if not Assigned(lQuest) then
          Continue;

        var lLinksTo := lQuest.Elements[0].LinksTo as IwbMainRecord;
        if not Assigned(lLinksTo) then
          Continue;

        lLinksTo := lLinksTo.MasterOrSelf;
        if not Assigned(lLinksTo) then
          Continue;

        var lMaster := lMainRecord.MasterOrSelf;
        if not Assigned(lMaster) then
          Continue;

        if lLinksTo = lMaster then
          Exit;
      end;
    end;
  end;

  case aType of
    ctCheck: aValue := '<Warning: ' + lMainRecord.ShortName + ' has not been added to the story manager>';
    ctToStr: aValue := aElement.EditValue + '<Warning: ' + lMainRecord.ShortName + ' has not been added to the story manager>';
  end;
end;

procedure wbQUSTUniqueActorToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck, ctToStr])) then
    Exit;

  var lLinksTo := aElement.LinksTo as IwbMainRecord;
  if not Assigned(lLinksTo) then
    Exit;

  var lACBS := lLinksTo.ElementBySignature[ACBS] as IwbContainerElementRef;
  if not Assigned(lACBS) then
    Exit;

  if (lACBS.ElementNativeValues['Flags'] and $20) = 0 then
    case aType of
      ctCheck: aValue := ' <Warning: NPC [' + lLinksTo.EditorID + '] is not flagged Unique>';
      ctToStr: aValue := aValue + ' <Warning: NPC is not flagged unique>';
    end;
end;

procedure wbREFRPersistLocToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  lRef: IwbMainRecord;

  function LinkedRecord(const aLink: IwbElement): IwbMainRecord;
  begin
    if not (Assigned(aLink) and Supports(aLink.LinksTo, IwbMainRecord, Result)) then
      Result := nil;
  end;

  function VisibleLink(const aLink: IwbElement): IwbMainRecord;
  begin
    Result := LinkedRecord(aLink);
    if Assigned(Result) then
      Result := Result.HighestOverrideVisibleForFile[aElement._File];
  end;

  function LocationOf(const aRecord: IwbMainRecord): IwbMainRecord;
  begin
    Result := nil;
    if not Assigned(aRecord) then
      Exit;

    var lZone := VisibleLink(aRecord.ElementBySignature[XEZN]);
    var lDATA: IwbContainerElementRef;
    if Assigned(lZone) and Supports(lZone.ElementBySignature[DATA], IwbContainerElementRef, lDATA) then
    begin
      var lZoneLoc := lDATA.ElementByName['Location'];
      if Assigned(lZoneLoc) and (lZoneLoc.NativeValue <> 0) then
        Result := VisibleLink(lZoneLoc);
    end;

    if not Assigned(Result) then
      Result := VisibleLink(aRecord.ElementBySignature[XLCN]);
  end;

  function FindGridCell(const aWorld: IwbMainRecord; const aGridCell: TwbGridCell): IwbMainRecord;
  begin
    Result := nil;

    var lFile := aElement._File;
    if not Assigned(lFile) then
      Exit;

    for var lWorldOverride in aWorld.AllVisibleForFile[lFile] do
    begin
      Result := lWorldOverride.ChildByGridCell[aGridCell];
      if Assigned(Result) then
      begin
        Result := Result.HighestOverrideVisibleForFile[lFile];
        Exit;
      end;
    end;
  end;

  procedure Warn;
  begin
    aValue := ' <Warning: Reference ' + lRef.ShortName + ' is not in its Persist Location ' + aElement.EditValue + '>';
  end;

begin
  if not (Assigned(aElement) and (aType in [ctCheck])) then
    Exit;

  var lPersistLoc := LinkedRecord(aElement);
  if not Assigned(lPersistLoc) then
    Exit;

  if MatchText(lPersistLoc.EditorID, ['DebugLocation', 'PersistAll', 'PersistAllLocation', 'VirtualLocation']) then
    Exit;

  lRef := aElement.ContainingMainRecord;
  if not Assigned(lRef) then
    Exit;

  var lCell := LinkedRecord(lRef.ElementByName['Cell']);
  if not Assigned(lCell) then
    Exit;

  var lWorld := LinkedRecord(lCell.ElementByName['Worldspace']);

  if Assigned(lWorld) and lRef.IsPersistent then
  begin
    var lPosition: TwbVector;
    if not lRef.GetPosition(lPosition) then
      Exit;
    lCell := FindGridCell(lWorld, lRef.GameDefObj.PositionToGridCell(lPosition));
  end;

  var lCurrentLoc := LocationOf(lCell);
  if not Assigned(lCurrentLoc) then
    lCurrentLoc := LocationOf(lWorld);

  if not Assigned(lCurrentLoc) then
  begin
    Warn;
    Exit;
  end;

  var lTarget := lPersistLoc.MasterOrSelf;
  var lVisited: TArray<IwbMainRecord>;

  while Assigned(lCurrentLoc) do
  begin
    var lMaster := lCurrentLoc.MasterOrSelf;
    if lMaster = lTarget then
      Exit;

    for var lVisitedLoc in lVisited do
      if lVisitedLoc = lMaster then
      begin
        Warn;
        Exit;
      end;

    lVisited := lVisited + [lMaster];

    lCurrentLoc := VisibleLink(lCurrentLoc.ElementBySignature[PNAM]);
  end;

  Warn;
end;

procedure wbREFRRadiusToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and
     (aType in [ctCheck, ctFromEditValue, ctFromNativeValue, ctToEditValue,
                ctToNativeValue, ctToStr, ctToSummary]))
  then
    Exit;

  var lMainRecord := aElement.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  var lNAME := lMainRecord.ElementBySignature[NAME];
  if not Assigned(lNAME) then
    Exit;

  var lBaseRecord := lNAME.LinksTo as IwbMainRecord;
  if not Assigned(lBaseRecord) or (lBaseRecord.Signature <> LIGH) then
    Exit;

  var lRadiusElement := lBaseRecord.ElementByPath[IfThen(aElement.GameDefObj.IsStarfield, 'DAT2\Radius', 'DATA\Radius')];
  if not Assigned(lRadiusElement) then
    Exit;

  var lFS := TFormatSettings.Invariant;
  var lRadius: Double;
  if not TryStrToFloat(lRadiusElement.EditValue, lRadius, lFS) then
    Exit;

  var lValue: Double;

  case aType of
    ctCheck: begin
      if not TryStrToFloat(aElement.EditValue, lValue, lFS) then
        Exit;

      if lValue < 20.0 then
        aValue := ' <Hint: Light Radius [' + FloatToStr(lValue, lFS) + '] is less then minimum of 20>';
    end;
    ctFromEditValue, ctFromNativeValue: begin
      if not TryStrToFloat(aValue, lValue, lFS) then
        Exit;

      aValue := FloatToStr(lValue - lRadius, lFS);
    end;
    ctToEditValue, ctToNativeValue, ctToStr, ctToSummary: begin
      if not TryStrToFloat(aValue, lValue, lFS) then
        Exit;

      lValue := lValue + lRadius;
      aValue := FloatToStr(lValue, lFS);

      if (aType = ctToStr) and (lValue < 20.0) then
        aValue := aValue + ' <Hint: Light Radius is less than minimum of 20>';
    end;
  end;
end;

procedure wbREFRTeleportToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (Assigned(aElement) and (aType in [ctCheck, ctToStr, ctToSummary])) then
    Exit;

  var lLinksTo := aElement.LinksTo as IwbMainRecord;
  if not Assigned(lLinksTo) then
    Exit;

  if aType = ctToSummary then begin
    aValue := lLinksTo.ShortName;
    var lCell, lWorldspace: IwbMainRecord;
    if Supports(lLinksTo.ElementLinksTo['Cell'], IwbMainRecord, lCell) then begin
      if lCell.IsPersistent and Supports(lCell.ElementLinksTo['Worldspace'], IwbMainRecord, lWorldspace) then
        lCell := lWorldspace;
      aValue := 'To ' + lCell.ShortName + ', ' + aValue;
    end;
  end;

  if lLinksTo.BaseRecordSignature <> 'DOOR' then
    case aType of
      ctCheck: aValue := '<Warning: ' + aElement.EditValue + ' is not a Door Reference>';
      ctToStr: aValue := aElement.EditValue + '<Warning: is not a Door Reference>';
      ctToSummary: aValue := aValue + ' <Warning: is not a Door Reference>';
    end;
end;

procedure wbRGBAToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container : IwbContainerElementRef;
  A         : IwbElement;
  R, G, B   : string;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  if Container.ElementCount >= 3 then begin
    R := Container.Elements[0].Summary;
    G := Container.Elements[1].Summary;
    B := Container.Elements[2].Summary;
  end else
    Exit;

  if Container.ElementCount >= 4 then
    A := Container.Elements[3]
  else
    A := nil;

  if Assigned(A) then
    if (A.ConflictPriority <= cpIgnore) or (A.Def.DefType = dtByteArray) then
      A := nil;

  if Assigned(A) then
    aValue := 'RGBA(' + R + ', ' + G + ', ' + B + ', ' + A.Summary + ')'
  else
    aValue := 'RGB(' + R + ', ' + G + ', ' + B + ')';
end;

procedure wbScriptToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  CER: IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, aType, CER) then
    Exit;

  var SCDA := CER.ElementBySignature[SCDA];
  if aElement.GameDefObj.IsMorrowind then
    SCDA := CER.ElementBySignature[SCDT];
  var SCTX := CER.ElementBySignature[SCTX];

  if not Assigned(SCDA) then begin
    aValue := IfThen(Assigned(SCTX), '<Source not compiled>', wbSummaryEmpty);
    Exit;
  end;

  if not Assigned(SCTX) then begin
    aValue := '<Source missing>';
    Exit;
  end;

  with TStringList.Create do
  try
    Text := SCTX.Value;

    for var i := Pred(Count) downto 0 do begin
      var s := Strings[i].Trim;

      if s.StartsWith(';') then
        s := '';

      if s = '' then
        Delete(i);
    end;

    if Count = 0 then
      aValue := '<Source missing>'
    else
      if Count = 1 then
        aValue := Strings[0].Trim
      else
        aValue := '<'+Count.ToString+' lines>';
  finally
    Free;
  end;
end;

procedure wbScriptPropertyToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container: IwbContainerElementRef;
  PropertyValue: string;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var PropertyTypeElement := Container.ElementByName['Type'];

  // 0 = None
  if PropertyTypeElement.NativeValue = 0 then
    Exit;

  var PropertyName := Container.ElementByName['propertyName'].Value;

  if Length(PropertyName) = 0 then
    Exit;

  var PropertyType := PropertyTypeElement.Value;

  // 1 = Object
  if PropertyTypeElement.NativeValue = 1 then
    wbScriptPropertyObjectToStr(Container, PropertyName, PropertyType, PropertyValue);

  // 2-5 = String, Int32, Float, Bool
  if InRange(PropertyTypeElement.NativeValue, 2, 5) then
    PropertyValue := Container.ElementByName[PropertyType].Value;

  // 11-15 = Arrays of String, Int32, Float, Bool
  if InRange(PropertyTypeElement.NativeValue, 11, 15) then
    wbScriptPropertyArrayToStr(Container, PropertyType, PropertyValue);

  // 16 = Array of Variable (FO76, Not Implemented)
  if PropertyTypeElement.NativeValue = 16 then
    Exit;

  // 17 = Array of Struct
  if PropertyTypeElement.NativeValue = 17 then begin
    PropertyValue := '';
    PropertyType := PropertyType.Substring(9) + '[]';
  end;

  // set display string
  aValue := PropertyType + ' ' + PropertyName;

  if Length(PropertyValue) > 0 then
    aValue := aValue + ' = ' + PropertyValue;
end;

/// <summary>Fills PropertyType and PropertyValue from array assigned to property</summary>
procedure wbScriptPropertyArrayToStr(const aContainer: IwbContainerElementRef; var PropertyType: string; var PropertyValue: string);
begin
  var ArrayContainer := aContainer.ElementByPath['Value\' + PropertyType] as IwbContainerElementRef;

  if not (ArrayContainer.ElementCount > 0) then
    Exit;

  PropertyValue := wbGetPropertyValueArrayItems(ArrayContainer);
  PropertyType := PropertyType.Substring(9) + '[]';
end;

/// <summary>Fills PropertyName, PropertyType, and PropertyName from object assigned to property</summary>
procedure wbScriptPropertyObjectToStr(const aContainer: IwbContainerElementRef; var PropertyName: string; var PropertyType: string; var PropertyValue: string);
var
  MainRecord: IwbMainRecord;
begin
  PropertyValue := 'NULL';

  var ObjectUnion := aContainer.ElementByPath['Value\Object Union'] as IwbContainerElementRef;

  var Version := IfThen(wbGetScriptObjFormat(ObjectUnion) = 0, 'v2', 'v1');

  var FormID := ObjectUnion.ElementByPath['Object ' + Version + '\FormID'];
  var Alias := ObjectUnion.ElementByPath['Object ' + Version + '\Alias'];

  var AliasValue := Alias.Value;

  // compare length, too, because v1 doesn't default to 'None'
  if not (CompareStr(AliasValue, 'None') = 0) and not (Length(AliasValue) = 0) then begin
    PropertyType := 'Alias';
    PropertyName := Alias.EditValue;
  end;

  if not wbTryGetMainRecord(FormID, MainRecord) then
    Exit;

  PropertyValue := MainRecord.Name;
end;

procedure wbToStringFromLinksToSummary(var aValue:string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if aType = ctToStr then
  begin
    if Assigned(aElement) then begin
      var lLinksTo := aElement.LinksTo;
      if Assigned(lLinksTo) then begin
        var lSummary := lLinksTo.Summary;
        if lSummary <> '' then begin
          aValue := lSummary;
          var lMainRecord: IwbMainRecord;
          if not Supports(lLinksTo, IwbMainRecord) and
                 wbTryGetContainingMainRecord(lLinksTo, lMainRecord)
          then begin
            var lRecordName := lMainRecord.Name;
            if lRecordName <> '' then
              aValue := aValue + ' on ' + lRecordName;
          end;
        end;
      end;
    end;
  end;
end;

procedure wbToStringFromLinksToMainRecordName(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if aType = ctToStr then
  begin
    if aValue = '' then
      Exit;

    aValue := '[' + aValue + ']';

    if not Assigned(aElement) then
      Exit;

    var lLinksTo := aElement.LinksTo;
    if not Assigned(lLinksTo) then
      Exit;

    var lMainRecord: IwbMainRecord;
    if not Supports(lLinksTo, IwbMainRecord, lMainRecord) then
      Exit;

    var lRecordName := lMainRecord.Name;
    if lRecordName <> '' then
      aValue := aValue + ' ' + lRecordName;
  end;
end;

// TODO: used in too many places to replace with summary callbacks
procedure wbVec3ToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container: IwbContainerElementRef;
begin
  if not wbTrySetContainer(aElement, aType, Container) then
    Exit;

  var X := Container.Elements[0].Summary;
  var Y := Container.Elements[1].Summary;
  var Z := Container.Elements[2].Summary;

  aValue := '' + '(' + X + ', ' + Y + ', ' + Z + ')';
end;

function wbWwiseSwitchGroupByDisplay(const aElement: IwbElement; const aDisplay: string; out aGUID: TGUID): Boolean;
var
  lMasters, lGroups : TStringList;
  lName             : string;
  lPos, lMatches    : Integer;
  lCandidate        : TGUID;
  lFile             : IwbFile;
begin
  Result := aElement.ContextObj.SoundBankCache.TryLookupDisplay(wntSwitchGroup, aDisplay, aGUID);
  if Result then
    Exit;

  lPos := Pos(' [', aDisplay);
  if lPos > 0 then
    lName := Copy(aDisplay, 1, lPos - 1)
  else
    lName := aDisplay;

  lMasters := TStringList.Create;
  lGroups := TStringList.Create;
  try
    lFile := aElement._File;
    if Assigned(lFile) then begin
      lFile.GetMasters(lMasters);
      lMasters.Add(lFile.FileName);
    end;

    aElement.ContextObj.SoundBankCache.GetStrings(wntSwitchGroup, lMasters, lGroups);

    lMatches := 0;
    for var I := 0 to Pred(lGroups.Count) do
      if StartsText(lName + ' [', lGroups[I]) and aElement.ContextObj.SoundBankCache.TryLookupDisplay(wntSwitchGroup, lGroups[I], lCandidate) then
      begin
        Inc(lMatches);
        aGUID := lCandidate;
      end;

    Result := lMatches = 1;
  finally
    lGroups.Free;
    lMasters.Free;
  end;
end;

// An event that is not set says nothing in the line around it.
procedure wbWwiseOptionalGuidToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  wbWwiseGuidToStr(aValue, aBasePtr, aEndPtr, aElement, aType);
  if (aType = ctToSummary) and (aValue = 'None') then
    aValue := wbSummaryEmpty;
end;

// A sound that starts a form need not name an event.
procedure wbWwiseStartGuidToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Sound: IwbContainerElementRef;
begin
  wbWwiseGuidToStr(aValue, aBasePtr, aEndPtr, aElement, aType);
  if (aType = ctToSummary) and (aValue = 'None') and Assigned(aElement.Container) and Supports(aElement.Container.Container, IwbContainerElementRef, Sound) and
     (Sound.ElementNativeValues['Form Only\Start Form'] <> 0) then
    aValue := wbSummaryEmpty;
end;

// The events of such a sound, where there are none, are left out of its line.
procedure wbWwiseEventSetToStr(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  Container, Sound: IwbContainerElementRef;
begin
  if (aType = ctToSummary) and Supports(aElement, IwbContainerElementRef, Container) and Supports(aElement.Container, IwbContainerElementRef, Sound) and
     (Sound.ElementNativeValues['Form Only\Start Form'] <> 0) and (Container.ElementValues['Start Event/Form'] = 'None') and (Container.ElementValues['Stop'] = 'None') and (Container.ElementNativeValues['Condition'] = 0) then
    aValue := wbSummaryEmpty;
end;

procedure wbWwiseGuidToStr(var aValue:string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  lIndex, lPos: Integer;
  lGUID: TGUID;
  lNodeType: TwbWwiseNodeType;
  lList1, lList2: TStringList;
  lString1, lString2: string;
  lElement: IwbElement;
  lFile: IwbFile;
  lParentNodePath: string;
begin
  if not Assigned(aElement) then
    Exit;

  if not (aType in [ctCheck, ctEditInfo, ctEditType, ctFromEditValue, ctToEditValue, ctToStr, ctToSummary]) then
    Exit;

  lNodeType := wntUnknown;

  var lGuidDef: IwbWwiseGuidDef;
  var lSubRecordDef: IwbSubRecordDef;

  if Supports(aElement.Def, IwbWwiseGuidDef, lGuidDef) then
  begin
    lNodeType := lGuidDef.NodeType;
    lParentNodePath := lGuidDef.ParentNodePath;
  end
  else
  if Supports(aElement.Def, IwbSubRecordDef, lSubRecordDef) and
     Supports(lSubRecordDef.Value, IwbWwiseGuidDef, lGuidDef)
  then
  begin
    lNodeType := lGuidDef.NodeType;
    lParentNodePath := lGuidDef.ParentNodePath;
  end;

  if lNodeType = wntUnknown then
    lNodeType := wntIncludedEvent;

  case aType of
    ctCheck: begin
      if StartsText('{', aElement.EditValue) then
        aValue := '<Warning: Unresolved GUID Reference>';
    end;

    ctToStr, ctToSummary, ctToEditValue: begin
      if (aValue = '') or (aValue = '{00000000-0000-0000-0000-000000000000}') then
      begin
        aValue := 'None';
        Exit;
      end;

      if not StartsText('{', aValue) then
        Exit;

      var lName, lFilename: string;
      if aElement.ContextObj.SoundBankCache.TryLookupGUID(lNodeType, StringToGUID(aValue), lName, lFilename) then
        if lName <> '' then
          aValue := Format('%s [%s]', [lName, lFilename]);
    end;

    ctFromEditValue: begin
      if aValue = '' then
        Exit;

      if aValue = 'None' then
      begin
        aValue := '{00000000-0000-0000-0000-000000000000}';
        Exit;
      end;

      if aElement.ContextObj.SoundBankCache.TryLookupDisplay(lNodeType, aValue, lGUID) then
      begin
        aValue := lGUID.ToString;
        Exit;
      end;

      lPos := Pos('{', aValue);
      if lPos > 0 then
      begin
        if lPos > 1 then
          Delete(aValue, 1, Pred(lPos));

        lPos := Pos('}', aValue);
        if lPos > 0 then
          Delete(aValue, Succ(lPos), MaxInt);

        Exit;
      end;

      lPos := Pos(' [', aValue);
      if lPos > 0 then
        lString1 := Copy(aValue, 1, lPos - 1)
      else
        lString1 := aValue;

      lList1 := TStringList.Create;
      try
        if lNodeType = wntSwitch then
        begin
          if Assigned(aElement.Container) then
            lElement := aElement.Container.ElementByPath[lParentNodePath];

          if Assigned(lElement) then
          begin
            lString2 := lElement.EditValue;
            if lString2 = '' then
              lString2 := lElement.Value;
          end;

          if lString2 <> '' then
            if wbWwiseSwitchGroupByDisplay(aElement, lString2, lGUID) then
              aElement.ContextObj.SoundBankCache.GetChildStrings(lGUID, wntSwitch, lList1);
        end
        else
        begin
          lList2 := TStringList.Create;
          try
            lFile := aElement._File;
            if Assigned(lFile) then begin
              lFile.GetMasters(lList2);
              lList2.Add(lFile.FileName);
            end;

            aElement.ContextObj.SoundBankCache.GetStrings(lNodeType, lList2, lList1);
          finally
            lList2.Free;
          end;
        end;

        for lIndex := 0 to Pred(lList1.Count) do
        begin
          if StartsText(lString1 + ' [', lList1[lIndex]) then
          begin
            if aElement.ContextObj.SoundBankCache.TryLookupDisplay(lNodeType, lList1[lIndex], lGUID) then
            begin
              aValue := lGUID.ToString;
              Exit;
            end;
          end;
        end;

      finally
        lList1.Free;
      end;
    end;

    ctEditType:
      aValue := 'ComboBox';

    ctEditInfo: begin
      lList1 := TStringList.Create;
      try
        lList1.Delimiter := ',';
        lList1.QuoteChar := '"';

        if lNodeType = wntSwitch then
        begin
          if Assigned(aElement.Container) then
            lElement := aElement.Container.ElementByPath[lParentNodePath];

          if Assigned(lElement) and (lElement.EditValue <> '') then
            if wbWwiseSwitchGroupByDisplay(aElement, lElement.EditValue, lGUID) then
              aElement.ContextObj.SoundBankCache.GetChildStrings(lGUID, wntSwitch, lList1);
        end
        else
        begin
          lList2 := TStringList.Create;
          try
            lFile := aElement._File;
            if Assigned(lFile) then begin
              lFile.GetMasters(lList2);
              lList2.Add(lFile.FileName);
            end;

            aElement.ContextObj.SoundBankCache.GetStrings(lNodeType, lList2, lList1);
          finally
            lList2.Free;
          end;
        end;

        aValue := lList1.DelimitedText;
      finally
        lList1.Free;
      end;
    end;
  end;
end;

{>>> RUnion Deciders <<<} //5

function wbPACKDataInputValueDecider(const aContainer: IwbContainerElementRef): Integer;
begin
  Result := -1;
  if not Assigned(aContainer) then
    Exit;

  var lANAM := aContainer.ElementBySignature[ANAM];
  if not Assigned(lANAM) then
    Exit;

  var lType := lANAM.EditValue;

  case IndexText(lType, [
    'Bool',
    'Float',
    'Int',
    'Location',
    'ObjectList',
    'SingleRef',
    'TargetSelector',
    'Topic'])
  of
    0,1,2,4: Result := 0;
    3:       Result := 2;
    5,6:     Result := 3;
    7: begin
      Result := if aContainer.ContainingMainRecord.Version <= 19 then 4 else 1;
    end;
  end;
end;

function wbPACKProcedureTreeBranchDecider(const aContainer: IwbContainerElementRef): Integer;
begin
  Result := -1;
  if not Assigned(aContainer) then
    Exit;

  var lANAM := aContainer.ElementBySignature[ANAM];
  if not Assigned(lANAM) then
    Exit;

  var lType := lANAM.EditValue;

  case IndexText(lType, ['Procedure', 'Random', 'Sequence', 'Simultaneous', 'Stacked']) of
    1,2,4: Result := 0;
    3:     Result := 1;
    0:     Result := 2;
  end;
end;

function wbPACKProcedureTreePFODecider(const aContainer: IwbContainerElementRef): Integer;
begin
  Result := -1;
  if not Assigned(aContainer) then
    Exit;

  var lMainRecord := aContainer.ContainingMainRecord;
  if not Assigned(lMainRecord) then
    Exit;

  if lMainRecord.Version <= 30 then
    Result := 0
  else
    Result := 1;
end;

function wbSceneActionTypeDecider(const aContainer: IwbContainerElementRef): Integer;
begin
  Result := -1;
  if not Assigned(aContainer) then
    Exit;

  var lType := aContainer.ElementNativeValues[ANAM];
  if not VarIsOrdinal(lType) then
    Exit;

  Result := lType;
end;

function wbSceneTimelineTypeDecider(const aContainer: IwbContainerElementRef): Integer;
begin
  Result := -1;
  if not Assigned(aContainer) then
    Exit;

  var lType := aContainer.ElementNativeValues[TNAM];
  if not VarIsOrdinal(lType) then
    Exit;

  case lType of
    2:    Result := 1; // Camera
    4, 5: Result := 2; // Headtrack/Eyetrack Angles
    0, 7: Result := 3; // Headtrack/Headtrack Enable
  else
    Result := 0;
  end;
end;

{>>> Union Deciders <<<} //24

function wbACBSLevelDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
  i: Int64;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  i := Container.ElementNativeValues['Flags'];
  if i and $00000080 <> 0 then
    Result := 1;
end;

function wbCOEDOwnerDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container  : IwbContainer;
  LinksTo    : IwbElement;
  MainRecord : IwbMainRecord;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  LinksTo := Container.ElementLinksTo['Owner'];
  if not Supports(LinksTo, IwbMainRecord, MainRecord) then
    Exit;

  if MainRecord.Signature = 'NPC_' then
    Result := 1
  else if MainRecord.Signature = 'FACT' then
    Result := 2;
end;

function wbConditionCompValueDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  // "use global" flag
  if Integer(Container.ElementByName['Type'].NativeValue) and 4 <> 0 then
    Result := 1;
end;

function wbConditionParam3Decider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
   Result := 0;
   var lContainer : IwbContainer;
   if not wbTryGetContainerFromUnion(aElement, lContainer) then
     Exit;

   var lRunOn := lContainer.ElementByName['Run On'].NativeValue;
   Result := lRunOn;
end;

function wbConditionReferenceDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  if aElement.GameDefObj.IsFalloutNV then begin
    // IsFacingUp, IsLeftUp
    var i := Container.ElementNativeValues['Function'];
    if (i = 106) or (i = 285) then
      Exit;
  end;

  if Integer(Container.ElementNativeValues['Run On']) = 2 then
    Result := 1;
end;

function wbFlagDecider(aFlag: Byte): TwbUnionDecider;
begin
  if aFlag > High(_FlagDeciders) then
    SetLength(_FlagDeciders, Succ(aFlag));

  if not Assigned(_FlagDeciders[aFlag]) then
    _FlagDeciders[aFlag] :=
      function(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer
      var
        lContainer: IwbContainerElementRef;
      begin
        if not wbTryGetContainerRefFromUnionOrValue(aElement, lContainer) then
          Exit(0);

        var lFlags := lContainer.ElementByPath['Flags'];
        if not Assigned(lFlags) then
          Exit(0);

        var lFlagBits: Int64 := lFlags.NativeValue;
        if (lFlagBits and (1 shl aFlag)) <> 0 then
          Exit(1);

        Exit(0);
      end;

  Result := _FlagDeciders[aFlag];
end;

function wbFormVersionDecider(aVersion: Integer): TwbUnionDecider;
begin
  if aVersion > High(_FormVersionDeciders) then
    SetLength(_FormVersionDeciders, Succ(aVersion));

  if not Assigned(_FormVersionDeciders[aVersion]) then
    _FormVersionDeciders[aVersion] :=
      function(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer
      var
        MainRecord : IwbMainRecord;
      begin
        if not Assigned(aElement) then
          Exit(0);

        MainRecord := aElement.GetContainingMainRecord;
        if not Assigned(MainRecord) then
          Exit(0);

        if Integer(MainRecord.Version) >= aVersion then
          Exit(1);

        Exit(0);
      end;

  Result := _FormVersionDeciders[aVersion];
end;

function wbFormVersionDecider(aMinVersion, aMaxVersion: Integer): TwbUnionDecider; overload;
begin
  Result :=
    function(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer
    var
      MainRecord : IwbMainRecord;
    begin
      if not Assigned(aElement) then
        Exit(0);

      MainRecord := aElement.GetContainingMainRecord;
      if not Assigned(MainRecord) then
        Exit(0);

      var lVersion := Integer(MainRecord.Version);
      if not ((lVersion < aMinVersion) or (lVersion > aMaxVersion)) then
        Exit(1);

      Exit(0);
    end;
end;

function wbFormVersionDecider(const aVersions: array of Integer): TwbUnionDecider; overload;
var
  Versions : TArray<Integer>;
begin
  SetLength(Versions, Length(aVersions));
  for var i := Low(aVersions) to High(aVersions) do
    Versions[i] := aVersions[i];

  Result :=
    function(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer
    var
      MainRecord : IwbMainRecord;
    begin
      if not Assigned(aElement) then
        Exit(0);

      MainRecord := aElement.GetContainingMainRecord;
      if not Assigned(MainRecord) then
        Exit(0);

      var FormVersion := Integer(MainRecord.Version);

      for var i := Low(Versions) to High(Versions) do
        if FormVersion < Versions[i] then
          Exit(i);

      Exit(Length(Versions));
    end;
end;

function wbGMSTUnionDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 1; //IntS32 is the most "harmless"
  if Assigned(aElement) then begin
    var lEDID := aElement.Container.RecordBySignature['EDID'];
    if Assigned(lEDID) then begin
      var lEditorID := lEDID.Value;
      if Length(lEditorID) > 0 then begin
        case lEditorID[1] of
          's': Result := 0; {String} {>>> Localization Strings <<<}
          'i': Result := 1; {intS32}
          'f': Result := 2; {Float}
          else begin
            var lGameDef := aElement.GameDefObj;
            if gcBoolGameSettings in lGameDef.Capabilities then
              if lEditorID[1] = 'b' then
                Exit(3);
            if gcUnsignedGameSettings in lGameDef.Capabilities then
              if lEditorID[1] = 'u' then
                Exit(4);
          end;
        end;
      end;
    end;
  end;
end;

function wbModelInfoDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var MainRecord := aElement.GetContainingMainRecord;

  if not Assigned(MainRecord) then
    Exit;

  var Version := MainRecord.Version;

  if Version >= 40 then begin
    if Assigned(aBasePtr) and Assigned(aEndPtr) and ((NativeUInt(aEndPtr)-NativeUInt(aBasePtr)) >= SizeOf(Cardinal)) and (PCardinal(aBasePtr)^ > 8 {arbitary limit of 8 supported headers for now}) then
      Exit(1); // most likely older version format in FormVersion 40+ record
    Exit(3);
  end else if Version >= 38 then begin
    if Assigned(aBasePtr) and Assigned(aEndPtr) and ((NativeUInt(aEndPtr)-NativeUInt(aBasePtr)) >= SizeOf(Cardinal)) and (PCardinal(aBasePtr)^ <= 8 {arbitary limit of 8 supported headers for now}) then
      Exit(1); // most likely newer version format in FormVersion 38-39 record
    Exit(2);
  end;
end;

function wbNoFlagsDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  lContainer: IwbContainerElementRef;
begin
  if not wbTryGetContainerRefFromUnionOrValue(aElement, lContainer) then
    Exit(0);

  var lFlags := lContainer.ElementByPath['Flags'];
  if not Assigned(lFlags) then
    Exit(0);

  var lFlagBits: Integer := lFlags.NativeValue;
  if lFlagBits = 0 then
    Exit(1);

  Exit(0);
end;

function wbNoteTypeDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container  : IwbContainer;
  rDNAM      : IwbElement;
  i          : Integer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Container := Container.Container;
  if not Assigned(Container) then
    Exit;

  rDNAM := Container.ElementBySignature['DNAM'];
  if not Assigned(rDNAM) then
    Exit;

  i := rDNAM.NativeValue;

  case i of
    0: Result := 1;
    1: Result := 2;
    3: Result := 3;
  end;
end;

function wbNAVIIslandDataDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var lElement: IwbElement := nil;
  if aElement.ElementType = etUnion then begin
    var lParent := aElement.Container;
    if Assigned(lParent) then
      lElement := lParent.ElementByName['Has Island Data'];
  end;

  if not Assigned(lElement) then begin
    var lContainer: IwbContainer;
    if not Supports(aElement, IwbContainer, lContainer) then
      lContainer := aElement.Container;

    if not Assigned(lContainer) then
      Exit;

    lElement := lContainer.ElementByPath['...\Has Island Data'];
    if not Assigned(lElement) then
      Exit;
  end;

  Result := lElement.NativeValue;
end;

function wbNAVIParentDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  if not Assigned(aElement) then
    Exit;

  var lContainer: IwbContainer;
  if not Supports(aElement, IwbContainer, lContainer) then
    lContainer := aElement.Container;

  if not Assigned(lContainer) then
    Exit;

  var lElement := lContainer.ElementByPath['...\Parent World'];
  if not Assigned(lElement) then
    Exit;

  if (lElement.NativeValue = 0) then
    Result := 1;
end;

function wbNVNMParentDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container   : IwbContainer;
  Parent      : IwbElement;
  i           : Int64;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  Container := aElement.Container;

  Parent := Container.ElementByName['Parent World'];

  if not Assigned(Parent) then
    Exit;
  i := Parent.NativeValue;
  // is interior cell?
  if i = 0 then
    Result := 1;
end;

function wbPxDTLocationDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  Container: IwbContainer;
begin
  Result := 0;
  if not wbTryGetContainerFromUnion(aElement, Container) then
    Exit;

  Result := Container.ElementByName['Type'].NativeValue;
end;

function wbRecordSizeDecider(aSize: Integer): TwbUnionDecider;
begin
  if aSize > High(_RecordSizeDeciders) then
    SetLength(_RecordSizeDeciders, Succ(aSize));

  if not Assigned(_RecordSizeDeciders[aSize]) then
    _RecordSizeDeciders[aSize] :=
      function(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer
      var
        SubRecord : IwbSubRecord;
      begin
        if not Assigned(aElement) then
          Exit(0);

        if not Supports(aElement, IwbSubRecord, SubRecord) then
          Exit(0);

        if not Assigned(SubRecord.DataBasePtr) or (SubRecord.DataSize >= aSize) then
          Exit(1);

        Exit(0);
      end;

  Result := _RecordSizeDeciders[aSize];
end;

function wbRecordSizeDecider(aMinSize, aMaxSize: Integer): TwbUnionDecider; overload;
begin
  Result :=
    function(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer
    var
      SubRecord : IwbSubRecord;
    begin
      if not Assigned(aElement) then
        Exit(0);

      if not Supports(aElement, IwbSubRecord, SubRecord) then
        Exit(0);

      if (SubRecord.DataSize > aMaxSize) or (SubRecord.DataSize < aMinSize) then
        Exit(1);

      Exit(0);
    end;
end;

function wbRecordSizeDecider(const aSizes: array of Integer): TwbUnionDecider; overload;
var
  Sizes : TArray<Integer>;
begin
  SetLength(Sizes, Length(aSizes));
  for var i := Low(aSizes) to High(aSizes) do
    Sizes[i] := aSizes[i];

  Result :=
    function(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer
    var
      SubRecord : IwbSubRecord;
    begin
      if not Assigned(aElement) then
        Exit(0);

      if not Supports(aElement, IwbSubRecord, SubRecord) then
        Exit(0);

      var DataSize := SubRecord.DataSize;
      for var i := Low(Sizes) to High(Sizes) do
        if DataSize < Sizes[i] then
          Exit(i);

      Exit(Length(Sizes));
    end;
end;

function wbScriptFragmentsEmptyScriptDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;

  var lContainer : IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  if lContainer.ElementEditValues['ScriptName'] = '' then
    Result := 1;
end;

function wbScriptObjFormatDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := wbGetScriptObjFormat(aElement);
end;

function wbWeatherTimeOfDayDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
var
  SubRecord: IwbSubRecord;
begin
  Result := 0;
  if Assigned(aElement) and Supports(aElement, IwbSubRecord, SubRecord) and Assigned(SubRecord.DataBasePtr) then
    case SubRecord.DataSize of
      64, 160: Result := 1;
    end;
end;

function wbWwiseKeywordMappingSoundDecider(aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;
  Result := aElement.ContainingMainRecord.ElementNativeValues[WMTI];
end;

{>>> VarRecs <<<} //2

function wbCombineVarRecs(const a, b : array of const): TwbVarRecs;
begin
  SetLength(Result, Length(a) + Length(b));
  if Length(a) > 0 then
    Move(a[0], Result[0], SizeOf(TVarRec) * Length(a));
  if Length(b) > 0 then
    Move(b[0], Result[Length(a)], SizeOf(TVarRec) * Length(b));
end;

function wbMakeVarRecs(const a : array of const): TwbVarRecs;
begin
  SetLength(Result, Length(a));
  if Length(a) > 0 then
    Move(a[0], Result[0], SizeOf(TVarRec) * Length(a));
end;

{>>> Common Function Definitions <<<}

{>>> IfThen Defs <<<} //4

function IfThen(const aBoolean: Boolean; const aTrue: IwbRecordMemberDef; const aFalse: IwbRecordMemberDef): IwbRecordMemberDef;
begin
  Result := aFalse;
  if aBoolean then
    Result := aTrue;
end;

function IfThen(const aBoolean: Boolean; const aTrue: IwbValueDef; const aFalse: IwbValueDef): IwbValueDef;
begin
  Result := aFalse;
  if aBoolean then
    Result := aTrue;
end;

function IfThen(const aBoolean: Boolean; const aTrue: TwbSignature; const aFalse: TwbSignature): TwbSignature;
begin
  Result := aFalse;
  if aBoolean then
    Result := aTrue;
end;

function IfThen(const aBoolean: Boolean; const aTrue: TwbToStrCallback; const aFalse: TwbToStrCallback): TwbToStrCallback;
begin
  Result := aFalse;
  if aBoolean then
    Result := aTrue;
end;

{>>> Flags IfThen Defs <<<} //6

function wbHasNoFlags(const aSignature: TwbSignature; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbRecordMemberDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aSignature, aValue.Name, wbNoFlagsDecider, [
        aValue,
        wbUnused()
      ]).IncludeFlagOnValue(dfMustBeUnion)
  else
      Result :=
      wbUnion(aSignature, aValue.Name, wbNoFlagsDecider, [
        aValue,
        wbEmpty(aValue.Name)
      ]).IncludeFlagOnValue(dfMustBeUnion);
end;

function wbHasNoFlags(const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbValueDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aValue.Name, wbNoFlagsDecider, [
        wbUnused(),
        aValue
      ]).IncludeFlag(dfMustBeUnion)
  else
      Result :=
      wbUnion(aValue.Name, wbNoFlagsDecider, [
        wbEmpty(aValue.Name),
        aValue
      ]).IncludeFlag(dfMustBeUnion);
end;

function wbIsFlag(const aFlag: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbRecordMemberDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aSignature, aValue.Name, wbFlagDecider(aFlag), [
        aValue,
        wbUnused()
      ]).IncludeFlagOnValue(dfMustBeUnion)
  else
      Result :=
      wbUnion(aSignature, aValue.Name, wbFlagDecider(aFlag), [
        aValue,
        wbEmpty(aValue.Name)
      ]).IncludeFlagOnValue(dfMustBeUnion);
end;

function wbIsFlag(const aFlag: Integer; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbValueDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aValue.Name, wbFlagDecider(aFlag), [
        wbUnused(),
        aValue
      ]).IncludeFlag(dfMustBeUnion)
  else
      Result :=
      wbUnion(aValue.Name, wbFlagDecider(aFlag), [
        wbEmpty(aValue.Name),
        aValue
      ]).IncludeFlag(dfMustBeUnion);
end;

function wbIsNotFlag(const aFlag: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbRecordMemberDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aSignature, aValue.Name, wbFlagDecider(aFlag), [
        wbUnused(),
        aValue
      ]).IncludeFlagOnValue(dfMustBeUnion)
  else
      Result :=
      wbUnion(aSignature, aValue.Name, wbFlagDecider(aFlag), [
        wbEmpty(aValue.Name),
        aValue
      ]).IncludeFlagOnValue(dfMustBeUnion);
end;

function wbIsNotFlag(const aFlag: Integer; const aValue: IwbValueDef; const aIsUnused: Boolean = True): IwbValueDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aValue.Name, wbFlagDecider(aFlag), [
        aValue,
        wbUnused()
      ]).IncludeFlag(dfMustBeUnion)
  else
      Result :=
      wbUnion(aValue.Name, wbFlagDecider(aFlag), [
        aValue,
        wbEmpty(aValue.Name)
      ]).IncludeFlag(dfMustBeUnion);
end;

{>>> Size IfThen Defs <<<} //4

function wbBelowSize(aSize: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbRecordMemberDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aSignature, aValue.Name, wbRecordSizeDecider(aSize), [
        aValue,
        wbUnused()
      ]).IncludeFlagOnValue(dfUnionStaticResolve)
  else
      Result :=
      wbUnion(aSignature, aValue.Name, wbRecordSizeDecider(aSize), [
        aValue,
        wbEmpty(aValue.Name)
      ]).IncludeFlagOnValue(dfUnionStaticResolve);
end;

function wbBelowSize(aSize: Integer; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbValueDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aValue.Name, wbRecordSizeDecider(aSize), [
        aValue,
        wbUnused()
      ]).IncludeFlag(dfUnionStaticResolve)
  else
      Result :=
      wbUnion(aValue.Name, wbRecordSizeDecider(aSize), [
        aValue,
        wbEmpty(aValue.Name)
      ]).IncludeFlag(dfUnionStaticResolve);
end;

function wbFromSize(aSize: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbRecordMemberDef;
begin
  if aIsUnused then begin
    Result :=
      wbUnion(aSignature, aValue.Name, wbRecordSizeDecider(aSize), [
        wbUnused(),
        aValue
      ]).IncludeFlagOnValue(dfUnionStaticResolve);
  end else begin
      Result :=
      wbUnion(aSignature, aValue.Name, wbRecordSizeDecider(aSize), [
        wbEmpty(aValue.Name),
        aValue
      ]).IncludeFlagOnValue(dfUnionStaticResolve);
  end;
end;

function wbFromSize(aSize: Integer; const aValue: IwbValueDef; aIsUnused: Boolean = True): IwbValueDef;
begin
  if aIsUnused then
    Result :=
      wbUnion(aValue.Name, wbRecordSizeDecider(aSize), [
        wbUnused(),
        aValue
      ]).IncludeFlag(dfUnionStaticResolve)
  else
      Result :=
      wbUnion(aValue.Name, wbRecordSizeDecider(aSize), [
        wbEmpty(aValue.Name),
        aValue
      ]).IncludeFlag(dfUnionStaticResolve);
end;

{>>> Version IfThen Defs <<<} //4

function wbBelowVersion(aVersion: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef): IwbRecordMemberDef;
begin
  Result :=
    wbUnion(aSignature, aValue.Name, wbFormVersionDecider(aVersion), [
      aValue,
      wbEmpty(aValue.Name, cpIgnore)
    ]).IncludeFlagOnValue(dfUnionStaticResolve);
end;

function wbBelowVersion(aVersion: Integer; const aValue: IwbValueDef): IwbValueDef;
begin
  Result :=
    wbUnion(aValue.Name, wbFormVersionDecider(aVersion), [
      aValue,
      wbEmpty(aValue.Name, cpIgnore)
    ]).IncludeFlag(dfUnionStaticResolve);
end;

function wbFromVersion(aVersion: Integer; const aSignature: TwbSignature; const aValue: IwbValueDef): IwbRecordMemberDef;
begin
  Result :=
    wbUnion(aSignature, aValue.Name, wbFormVersionDecider(aVersion), [
      wbEmpty(aValue.Name, cpIgnore),
      aValue
    ]).IncludeFlagOnValue(dfUnionStaticResolve);
end;

function wbFromVersion(aVersion: Integer; const aValue: IwbValueDef): IwbValueDef;
begin
  Result :=
    wbUnion(aValue.Name, wbFormVersionDecider(aVersion), [
      wbEmpty(aValue.Name, cpIgnore),
      aValue
    ]).IncludeFlag(dfUnionStaticResolve);
end;

{>>> Vec3 Defs <<<} //12

function TwbGameDefCommon.wbVec3Int(const aName   : string = 'Unknown';
                                    const aPrefix : string = '')
                                                  : IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbInteger('X', itS16),
      wbInteger('Y', itS16),
      wbInteger('Z', itS16)
    ]).SetSummaryKey([0, 1, 2])
      .SetSummaryMemberPrefixSuffix(0, aPrefix + '(', '')
      .SetSummaryMemberPrefixSuffix(2, '', ')')
      .SetSummaryDelimiter(', ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3(const aName   : string = 'Unknown';
                                 const aPrefix : string = '')
                                               : IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbFloat('X'),
      wbFloat('Y'),
      wbFloat('Z')
    ]).SetSummaryKey([0, 1, 2])
      .SetSummaryMemberPrefixSuffix(0, aPrefix + '(', '')
      .SetSummaryMemberPrefixSuffix(2, '', ')')
      .SetSummaryDelimiter(', ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3(const aSignature : TwbSignature;
                                 const aName      : string = 'Unknown';
                                 const aPrefix    : string = '')
                                                  : IwbRecordMemberDef;
begin
  Result :=
    wbStruct(aSignature, aName, [
      wbFloat('X'),
      wbFloat('Y'),
      wbFloat('Z')
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(0, aPrefix + '(', '')
      .SetSummaryPrefixSuffixOnValue(2, '', ')')
      .SetSummaryDelimiterOnValue(', ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3Pos(const aName   : string = 'Position';
                                    const aPrefix : string = 'Pos')
                                                  : IwbValueDef;
begin
  Result := wbVec3(aName, aPrefix);
end;

function TwbGameDefCommon.wbVec3Pos(const aSignature : TwbSignature;
                                    const aName      : string = 'Position';
                                    const aPrefix    : string = 'Pos')
                                                     : IwbRecordMemberDef;
begin
  Result := wbVec3(aSignature, aName, aPrefix);
end;

function TwbGameDefCommon.wbVec3Rot(const aName   : string = 'Rotation';
                                    const aPrefix : string = 'Rot')
                                                  : IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbFloatAngle('X'),
      wbFloatAngle('Y'),
      wbFloatAngle('Z')
    ]).SetSummaryKey([0, 1, 2])
      .SetSummaryMemberPrefixSuffix(0, aPrefix + '(', '')
      .SetSummaryMemberPrefixSuffix(2, '', ')')
      .SetSummaryDelimiter(', ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3Rot(const aSignature : TwbSignature;
                                    const aName      : string = 'Rotation';
                                    const aPrefix    : string = 'Rot')
                                                     : IwbRecordMemberDef;
begin
  Result :=
    wbStruct(aSignature, aName, [
      wbFloatAngle('X'),
      wbFloatAngle('Y'),
      wbFloatAngle('Z')
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(0, aPrefix + '(', '')
      .SetSummaryPrefixSuffixOnValue(2, '', ')')
      .SetSummaryDelimiterOnValue(', ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3PosRot(const aCombinedName : string = 'Position/Rotation';
                                       const aPosName      : string = 'Position';
                                       const aRotName      : string = 'Rotation';
                                       const aPosPrefix    : string = 'Pos';
                                       const aRotPrefix    : string = 'Rot')
                                                           : IwbValueDef;
begin
  Result :=
    wbStruct(aCombinedName, [
      wbVec3Pos(aPosName, aPosPrefix),
      wbVec3Rot(aRotName, aRotPrefix)
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPosRot in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3PosRot(const aSignature    : TwbSignature;
                                       const aCombinedName : string = 'Position/Rotation';
                                       const aPosName      : string = 'Position';
                                       const aRotName      : string = 'Rotation';
                                       const aPosPrefix    : string = 'Pos';
                                       const aRotPrefix    : string = 'Rot')
                                                           : IwbRecordMemberDef;
begin
  Result :=
    wbStruct(aSignature, aCombinedName, [
      wbVec3Pos(aPosName, aPosPrefix),
      wbVec3Rot(aRotName, aRotPrefix)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPosRot in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3PosRotDegrees(const aCombinedName : string = 'Position/Rotation';
                                              const aPosName      : string = 'Position';
                                              const aRotName      : string = 'Rotation';
                                              const aPosPrefix    : string = 'Pos';
                                              const aRotPrefix    : string = 'Rot')
                                                                  : IwbValueDef;
begin
  Result :=
    wbStruct(aCombinedName, [
      wbVec3Pos(aPosName, aPosPrefix),
      wbVec3(aRotName, aRotPrefix)
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPosRot in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbVec3PosRotDegrees(const aSignature    : TwbSignature;
                                              const aCombinedName : string = 'Position/Rotation';
                                              const aPosName      : string = 'Position';
                                              const aRotName      : string = 'Rotation';
                                              const aPosPrefix    : string = 'Pos';
                                              const aRotPrefix    : string = 'Rot')
                                                                  : IwbRecordMemberDef;
begin
  Result :=
    wbStruct(aSignature, aCombinedName, [
      wbVec3Pos(aPosName, aPosPrefix),
      wbVec3(aRotName, aRotPrefix)
    ]).SetSummaryKeyOnValue([0, 1])
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpPosRot in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbSizePosRot(const aSignature : TwbSignature;
                                       const aName      : string;
                                       const aPriority  : TwbConflictPriority = cpNormal)
                                                        : IwbSubRecordDef;
begin
  Result :=
    wbStruct(aSignature, aName, [
      wbStruct('Size', [
        wbFloat('Width', cpNormal, False, 2),
        wbFloat('Height', cpNormal, False, 2)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, 'Size(', '')
        .SetSummaryMemberPrefixSuffix(1, '', ')')
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbVec3Pos,
      wbStruct('Rotation (Quaternion?)', [
        wbFloat('q1'),
        wbFloat('q2'),
        wbFloat('q3'),
        wbFloat('q4')
      ]).SetSummaryKey([0, 1, 2, 3])
        .SetSummaryMemberPrefixSuffix(0, 'Quat(', '')
        .SetSummaryMemberPrefixSuffix(3, '', ')')
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpDirectionRotation in DefineOptions.Collapse)
    ], aPriority);
end;

{>>> Color Defs <<<} //16

function TwbGameDefCommon.wbAmbientColors(const aSignature : TwbSignature;
                                          const aName      : string = 'Directional Ambient Lighting Colors')
                                                           : IwbSubRecordDef;
begin
  Result := wbStruct(aSignature, aName, [
    wbStruct('Directional', [
      wbByteColors('X+').IncludeFlag(dfSummaryNoName),
      wbByteColors('X-').IncludeFlag(dfSummaryNoName),
      wbByteColors('Y+').IncludeFlag(dfSummaryNoName),
      wbByteColors('Y-').IncludeFlag(dfSummaryNoName),
      wbByteColors('Z+').IncludeFlag(dfSummaryNoName),
      wbByteColors('Z-').IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([0, 1, 2, 3, 4, 5])
      .IncludeFlag(dfCollapsed, clpDirectionRotation in DefineOptions.Collapse),
    IsSF1(
      nil,
      wbFromVersion(30, wbByteColors('Specular'))),
    IsSF1(
      nil,
      wbFromVersion(30, wbFloat('Fresnel Power').SetDefaultNativeValue(1)))
  ]).SetOptionalFrom(1);
end;

function TwbGameDefCommon.wbAmbientColors(const aName : string = 'Directional Ambient Lighting Colors')
                                                      : IwbStructDef;
begin
  Result := wbStruct(aName, [
    wbStruct('Directional', [
      wbByteColors('X+').IncludeFlag(dfSummaryNoName),
      wbByteColors('X-').IncludeFlag(dfSummaryNoName),
      wbByteColors('Y+').IncludeFlag(dfSummaryNoName),
      wbByteColors('Y-').IncludeFlag(dfSummaryNoName),
      wbByteColors('Z+').IncludeFlag(dfSummaryNoName),
      wbByteColors('Z-').IncludeFlag(dfSummaryNoName)
    ]).SetSummaryKey([0, 1, 2, 3, 4, 5])
      .IncludeFlag(dfCollapsed, clpDirectionRotation in DefineOptions.Collapse),
    IsSF1(
      nil,
      wbFromVersion(30, wbByteColors('Specular'))),
    IsSF1(
      nil,
      wbFromVersion(30, wbFloat('Fresnel Power').SetDefaultNativeValue(1)))
  ]).SetOptionalFrom(1);
end;

function TwbGameDefCommon.wbByteColors(const aSignature : TwbSignature;
                                       const aName      : string = 'Color';
                                       const aDefaultR  : Byte = 0;
                                       const aDefaultG  : Byte = 0;
                                       const aDefaultB  : Byte = 0)
                                                        : IwbRecordMemberDef;
begin
  Result := wbStruct(aSignature, aName, [
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbUnused(1)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbByteColors(const aName     : string = 'Color';
                                       const aDefaultR : Byte = 0;
                                       const aDefaultG : Byte = 0;
                                       const aDefaultB : Byte = 0)
                                                       : IwbValueDef;
begin
  Result := wbStruct(aName, [
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbUnused(1)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbByteABGR(const aSignature : TwbSignature;
                                     const aName      : string = 'Color';
                                     const aDefaultA  : Byte = 0;
                                     const aDefaultB  : Byte = 0;
                                     const aDefaultG  : Byte = 0;
                                     const aDefaultR  : Byte = 0)
                                                      : IwbRecordMemberDef;
begin
  Result := wbStruct(aSignature, aName, [
    wbInteger('Alpha', itU8).SetDefaultNativeValue(aDefaultA),
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR)
  ]).SetToStr(wbABGRToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbByteABGR(const aName     : string = 'Color';
                                     const aDefaultA : Byte = 0;
                                     const aDefaultB : Byte = 0;
                                     const aDefaultG : Byte = 0;
                                     const aDefaultR : Byte = 0)
                                                     : IwbValueDef;
begin
  Result := wbStruct(aName, [
    wbInteger('Alpha', itU8).SetDefaultNativeValue(aDefaultA),
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR)
  ]).SetToStr(wbABGRToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbByteRGBA(const aSignature : TwbSignature;
                                     const aName     : string = 'Color';
                                     const aDefaultR : Byte = 0;
                                     const aDefaultG : Byte = 0;
                                     const aDefaultB : Byte = 0;
                                     const aDefaultA : Byte = 0)
                                                     : IwbRecordMemberDef;
begin
  Result := wbStruct(aSignature, aName, [
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbInteger('Alpha', itU8).SetDefaultNativeValue(aDefaultA)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbByteRGBA(const aName     : string = 'Color';
                                     const aDefaultR : Byte = 0;
                                     const aDefaultG : Byte = 0;
                                     const aDefaultB : Byte = 0;
                                     const aDefaultA : Byte = 0)
                                                     : IwbValueDef;
begin
  Result := wbStruct(aName, [
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbInteger('Alpha', itU8).SetDefaultNativeValue(aDefaultA)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbByteBGRA(const aSignature : TwbSignature;
                                     const aName      : string = 'Color';
                                     const aDefaultB  : Byte = 0;
                                     const aDefaultG  : Byte = 0;
                                     const aDefaultR  : Byte = 0;
                                     const aDefaultA  : Byte = 0)
                                                      : IwbRecordMemberDef;
begin
  Result := wbStruct(aSignature, aName, [
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR),
    wbInteger('Alpha', itU8).SetDefaultNativeValue(aDefaultA)
  ]).SetToStr(wbBGRAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbByteBGRA(const aName     : string = 'Color';
                                     const aDefaultB : Byte = 0;
                                     const aDefaultG : Byte = 0;
                                     const aDefaultR : Byte = 0;
                                     const aDefaultA : Byte = 0)
                                                     : IwbValueDef;
begin
  Result := wbStruct(aName, [
    wbInteger('Blue', itU8).SetDefaultNativeValue(aDefaultB),
    wbInteger('Green', itU8).SetDefaultNativeValue(aDefaultG),
    wbInteger('Red', itU8).SetDefaultNativeValue(aDefaultR),
    wbInteger('Alpha', itU8).SetDefaultNativeValue(aDefaultA)
  ]).SetToStr(wbBGRAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbFloatColors(const aSignature : TwbSignature;
                                        const aName      : string = 'Color';
                                        const aDefaultR  : Single = 0;
                                        const aDefaultG  : Single = 0;
                                        const aDefaultB  : Single = 0)
                                                         : IwbRecordMemberDef;
begin
  Result := wbStruct(aSignature, aName, [
    wbFloat('Red', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultR),
    wbFloat('Green', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultG),
    wbFloat('Blue', cpNormal, True, 255, 0)
    .SetNormalizer(wbNormalizeToRange(0, 255))
    .SetDefaultNativeValue(aDefaultB)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbFloatColors(const aName     : string = 'Color';
                                        const aDefaultR : Single = 0;
                                        const aDefaultG : Single = 0;
                                        const aDefaultB : Single = 0)
                                                        : IwbValueDef;
begin
  Result := wbStruct(aName, [
    wbFloat('Red', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultR),
    wbFloat('Green', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultG),
    wbFloat('Blue', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultB)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbRFloatColors(const aName     : string = 'Color';
                                         const aSigs     : TwbSignatures = [];
                                         const aDefaultR : Single = 0;
                                         const aDefaultG : Single = 0;
                                         const aDefaultB : Single = 0)
                                                         : IwbRecordMemberDef;
begin
  Assert(Length(aSigs) = 3, 'wbRFloatColors called with incorrect number of signatures.');

  Result := wbRStruct(aName, [
    wbFloat(aSigs[0], 'Red', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultR),
    wbFloat(aSigs[1], 'Green', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultG),
    wbFloat(aSigs[2], 'Blue', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultB)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbFloatRGBA(const aSignature : TwbSignature;
                                      const aName      : string = 'Color';
                                      const aDefaultR  : Single = 0;
                                      const aDefaultG  : Single = 0;
                                      const aDefaultB  : Single = 0;
                                      const aDefaultA  : Single = 0)
                                                       : IwbRecordMemberDef;
begin
  Result := wbStruct(aSignature, aName, [
    wbFloat('Red', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultR),
    wbFloat('Green', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultG),
    wbFloat('Blue', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultB),
    wbFloat('Alpha', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultA)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbFloatRGBA(const aName     : string = 'Color';
                                      const aDefaultR : Single = 0;
                                      const aDefaultG : Single = 0;
                                      const aDefaultB : Single = 0;
                                      const aDefaultA : Single = 0)
                                                      : IwbValueDef;
begin
  Result := wbStruct(aName, [
    wbFloat('Red', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultR),
    wbFloat('Green', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultG),
    wbFloat('Blue', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultB),
    wbFloat('Alpha', cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255))
      .SetDefaultNativeValue(aDefaultA)
  ]).SetToStr(wbRGBAToStr)
    .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

{>>> NamedIndex Defs <<<} //2

function wbIdxAddonNode : TwbNamedIndex;
begin
  Result := wbNamedIndex('AddonNode', True);
end;

function wbIdxCollisionLayer : TwbNamedIndex;
begin
  Result := wbNamedIndex('CollisionLayer', True);
end;

{>>> String Enum Defs <<<} //2

function TwbGameDefCommon.wbPACKDataInputTypeEnum: IwbStringDefFormater;
begin
  case GameMode of
    gmSF1:
      Result := wbStringEnum([
        'Bool',
        'Float',
        'Int',
        'Location',
        'ObjectList',
        'Scene',
        'SingleRef',
        'TargetSelector',
        'Topic'
    ]);
  else
    Result :=
      wbStringEnum([
        'Bool',
        'Float',
        'Int',
        'Location',
        'ObjectList',
        'SingleRef',
        'TargetSelector',
        'Topic'
      ]);
  end;
end;

function TwbGameDefCommon.wbPACKProcedureTreeTypeEnum: IwbStringDefFormater;
begin
  Result :=
    wbStringEnum([
      'Procedure',
      'Random',
      'Sequence',
      'Simultaneous',
      'Stacked'
    ]);
end;

{>>> Enum Defs <<<} //39

function wbActorImpactMaterialEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}  'Stone',
      {1}  'Dirt',
      {2}  'Grass',
      {3}  'Glass',
      {4}  'Metal',
      {5}  'Wood',
      {6}  'Organic',
      {7}  'Cloth',
      {8}  'Water',
      {9}  'Hollow Metal',
      {10} 'Organic Bug',
      {11} 'Organic Glow'
    ]);
end;

function wbAggressionEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Unaggressive',
      {1} 'Aggressive',
      {2} 'Very Aggressive',
      {3} 'Frenzied'
    ]);
end;

function wbAlignmentEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Good',
      {1} 'Neutral',
      {2} 'Evil',
      {3} 'Very Good',
      {4} 'Very Evil'
    ]);
end;

function TwbGameDefCommon.wbArchtypeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Value Modifier',
      {1} 'Script',
      {2} 'Dispel',
      {3} 'Cure Disease'
    ], [
      11, 'Invisibility',
      12, 'Chameleon',
      13, 'Light',
      16, 'Lock',
      17, 'Open',
      18, 'Bound Item',
      19, 'Summon Creature',
      24, 'Paralysis',
      30, 'Cure Paralysis',
      31, 'Cure Addiction',
      32, 'Cure Poison',
      33, 'Concussion',
      34, 'Value And Parts',
      35, IsFNV('Limb Condition', ''),
      36, IsFNV('Turbo', '')
    ]);
end;

function wbAssistanceEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Helps Nobody',
      {1} 'Helps Allies',
      {2} 'Helps Friends and Allies'
    ]);
end;

function wbAttackAnimationEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([],[
       26, 'AttackLeft',
       27, 'AttackLeftUp',
       28, 'AttackLeftDown',
       29, 'AttackLeftIS',
       30, 'AttackLeftISUp',
       31, 'AttackLeftISDown',
       32, 'AttackRight',
       33, 'AttackRightUp',
       34, 'AttackRightDown',
       35, 'AttackRightIS',
       36, 'AttackRightISUp',
       37, 'AttackRightISDown',
       38, 'Attack3',
       39, 'Attack3Up',
       40, 'Attack3Down',
       41, 'Attack3IS',
       42, 'Attack3ISUp',
       43, 'Attack3ISDown',
       44, 'Attack4',
       45, 'Attack4Up',
       46, 'Attack4Down',
       47, 'Attack4IS',
       48, 'Attack4ISUp',
       49, 'Attack4ISDown',
       50, 'Attack5',
       51, 'Attack5Up',
       52, 'Attack5Down',
       53, 'Attack5IS',
       54, 'Attack5ISUp',
       55, 'Attack5ISDown',
       56, 'Attack6',
       57, 'Attack6Up',
       58, 'Attack6Down',
       59, 'Attack6IS',
       60, 'Attack6ISUp',
       61, 'Attack6ISDown',
       62, 'Attack7',
       63, 'Attack7Up',
       64, 'Attack7Down',
       65, 'Attack7IS',
       66, 'Attack7ISUp',
       67, 'Attack7ISDown',
       68, 'Attack8',
       69, 'Attack8Up',
       70, 'Attack8Down',
       71, 'Attack8IS',
       72, 'Attack8ISUp',
       73, 'Attack8ISDown',
       74, 'AttackLoop',
       75, 'AttackLoopUp',
       76, 'AttackLoopDown',
       77, 'AttackLoopIS',
       78, 'AttackLoopISUp',
       79, 'AttackLoopISDown',
       80, 'AttackSpin',
       81, 'AttackSpinUp',
       82, 'AttackSpinDown',
       83, 'AttackSpinIS',
       84, 'AttackSpinISUp',
       85, 'AttackSpinISDown',
       86, 'AttackSpin2',
       87, 'AttackSpin2Up',
       88, 'AttackSpin2Down',
       89, 'AttackSpin2IS',
       90, 'AttackSpin2ISUp',
       91, 'AttackSpin2ISDown',
       92, 'AttackPower',
       93, 'AttackForwardPower',
       94, 'AttackBackPower',
       95, 'AttackLeftPower',
       96, 'AttackRightPower',
       97, 'PlaceMine',
       98, 'PlaceMineUp',
       99, 'PlaceMineDown',
      100, 'PlaceMineIS',
      101, 'PlaceMineISUp',
      102, 'PlaceMineISDown',
      103, 'PlaceMine2',
      104, 'PlaceMine2Up',
      105, 'PlaceMine2Down',
      106, 'PlaceMine2IS',
      107, 'PlaceMine2ISUp',
      108, 'PlaceMine2ISDown',
      109, 'AttackThrow',
      110, 'AttackThrowUp',
      111, 'AttackThrowDown',
      112, 'AttackThrowIS',
      113, 'AttackThrowISUp',
      114, 'AttackThrowISDown',
      115, 'AttackThrow2',
      116, 'AttackThrow2Up',
      117, 'AttackThrow2Down',
      118, 'AttackThrow2IS',
      119, 'AttackThrow2ISUp',
      120, 'AttackThrow2ISDown',
      121, 'AttackThrow3',
      122, 'AttackThrow3Up',
      123, 'AttackThrow3Down',
      124, 'AttackThrow3IS',
      125, 'AttackThrow3ISUp',
      126, 'AttackThrow3ISDown',
      127, 'AttackThrow4',
      128, 'AttackThrow4Up',
      129, 'AttackThrow4Down',
      130, 'AttackThrow4IS',
      131, 'AttackThrow4ISUp',
      132, 'AttackThrow4ISDown',
      133, 'AttackThrow5',
      134, 'AttackThrow5Up',
      135, 'AttackThrow5Down',
      136, 'AttackThrow5IS',
      137, 'AttackThrow5ISUp',
      138, 'AttackThrow5ISDown',
      167, 'PipBoy',
      178, 'PipBoyChild',
      255, 'Any'
    ]);
end;

function wbAxisEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([], [
      88, 'X',
      89, 'Y',
      90, 'Z'
    ]);
end;

function TwbGameDefCommon.wbBlendModeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0}  '',
    {1}  'Zero',
    {2}  'One',
    {3}  'Source Color',
    {4}  'Source Inverse Color',
    {5}  'Source Alpha',
    {6}  'Source Inverted Alpha',
    {7}  'Dest Alpha',
    {8}  'Dest Inverted Alpha',
    {9}  'Dest Color',
    {10} 'Dest Inverse Color',
    {11} 'Source Alpha SAT',
    {12} IsFO76('Both Source Alpha', ''),
    {13} IsFO76('Both Source Inverse Alpha', ''),
    {14} IsFO76('Blend Factor', ''),
    {15} IsFO76('Blend Inverse Factor', ''),
    {16} IsFO76('Source Color 2', ''),
    {17} IsFO76('Source Color 2 Alpha', '')
    ]);
end;

function wbBlendOpEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0} '',
    {1} 'Add',
    {2} 'Subtract',
    {3} 'Reverse Subtract',
    {4} 'Minimum',
    {5} 'Maximum'
    ]);
end;

function wbBodyLocationEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Torso',
      {1} 'Head 1',
      {2} 'Head 2',
      {3} 'Left Arm 1',
      {4} 'Left Arm 2',
      {5} 'Right Arm 1',
      {6} 'Right Arm 2',
      {7} 'Left Leg 1',
      {8} 'Left Leg 2',
      {9} 'Left Leg 3',
      {10} 'Right Leg 1',
      {11} 'Right Leg 2',
      {12} 'Right Leg 3',
      {13} 'Brain',
      {14} 'Weapon'
    ], [
     -1, 'None'
    ]);
end;

function TwbGameDefCommon.wbBodyPartIndexEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}        'Upper Body',
      {1} IsTES4('Lower Body', 'Left Hand'),
      {2} IsTES4('Hand',       'Right Hand'),
      {3} IsTES4('Foot',       'Upper Body Texture'),
      {4} IsTES4('Tail',       '')
    ]);
end;

function wbBoolEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'False',
      {1} 'True'
    ]);
end;

function wbReadAs(const aRead: TwbReadAs): TwbIntOverlayCallback;
begin
  Result :=
    function(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): Int64
    begin
      if aType in [ctToStr, ctToSummary, ctToSortKey, ctToEditValue, ctCheck] then
        Result := aRead(aInt)
      else
        Result := aInt;
    end;
end;

function wbReadAnyBit(aInt: Int64): Int64;
begin
  Result := Ord(aInt <> 0);
end;

function wbReadLowestBit(aInt: Int64): Int64;
begin
  Result := aInt and 1;
end;

function wbConfidenceEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Cowardly',
      {1} 'Cautious',
      {2} 'Average',
      {3} 'Brave',
      {4} 'Foolhardy'
    ]);
end;

function wbCRCValuesEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}               'None'
    ], [
      Int64($ED157AE3), 'BGSAutoWeaponSoundDef',
      Int64($54651A43), 'BGSCompoundSoundDef',
      Int64($23F678C3), 'BGSMusicPaletteTrack',
      Int64($A1A9C4D5), 'BGSMusicSilenceTrack',
      Int64($6ED7E048), 'BGSMusicSingleTrack',
      Int64($1EEF540A), 'BGSStandardSoundDef',
      Int64($18837B4F), 'BSDelayEffect',
      Int64($864804BE), 'BSOverdrive',
      Int64($0534ED31), 'BSPathingRequest',
      Int64($7C61EBDB), 'BSPathingSolution',
      Int64($FF5A7BF9), 'BSPathingStreamSimpleBufferRead',
      Int64($B8B926AB), 'BSPathingStreamSimpleBufferWrite',
      Int64($DAF94F6D), 'BSPathingTraversalLink',
      Int64($EF575F7F), 'BSStateVariableFilter',
      Int64($D2B19B80), 'CharacterBumper',
      Int64($DFD9D295), 'Combat Area Shape',
      Int64($FB4E3968), 'Combat Cluster Shape',
      Int64($6F1CAA87), 'CombatAcquireSearchDebugData',
      Int64($86D330A0), 'CombatAimController',
      Int64($C7356584), 'CombatAnimatedPath',
      Int64($19BD0D6F), 'CombatApproachTargetPathController',
      Int64($55FAB455), 'CombatAreaHoldPosition',
      Int64($55C1257B), 'CombatAreaReference',
      Int64($05E817A3), 'CombatAreaShape',
      Int64($A9BDAAFE), 'CombatAreaStandard',
      Int64($8DF7108B), 'CombatChangePositionPathController',
      Int64($2C7605EF), 'CombatChargingSearch',
      Int64($C0C58495), 'CombatCluster',
      Int64($4F117E2B), 'CombatCoverLocation',
      Int64($93409B55), 'CombatCoverSearch',
      Int64($CEF2A87C), 'CombatCoverSearchDebugData',
      Int64($3BD0B457), 'CombatCoverSearchResult',
      Int64($2F77502E), 'CombatCoveredPath',
      Int64($9B04E6C7), 'CombatCoveredPathDebugData',
      Int64($D092ED0A), 'CombatDebugTaskPath',
      Int64($EE1CC4C7), 'CombatDisableActionController',
      Int64($BE236AC9), 'CombatDisableAimController',
      Int64($46F5F91D), 'CombatEnterCoverPathController',
      Int64($884737D6), 'CombatFindCoverPathSpeedController',
      Int64($D6BCB796), 'CombatFlankingSearch',
      Int64($FD16CDF5), 'CombatFollowTargetPathController',
      Int64($D10237D8), 'CombatInventoryItemGrenade',
      Int64($9C2A0B47), 'CombatInventoryItemMagic',
      Int64($84226BD5), 'CombatInventoryItemMagicT',
      Int64($5ACB99C8), 'CombatInventoryItemMelee',
      Int64($8121581D), 'CombatInventoryItemOneHandedBlock',
      Int64($AC4FAA3E), 'CombatInventoryItemPotion',
      Int64($71B72E31), 'CombatInventoryItemRanged',
      Int64($0BEE2410), 'CombatInventoryItemScroll',
      Int64($F86AC87B), 'CombatInventoryItemShield',
      Int64($D74211FB), 'CombatInventoryItemStaff',
      Int64($26038F0F), 'CombatInventoryItemThrown',
      Int64($66D5D91E), 'CombatInventoryItemTorch',
      Int64($11126C48), 'CombatMagicCasterArmor',
      Int64($3DBA3C9A), 'CombatMagicCasterBoundItem',
      Int64($E18FED78), 'CombatMagicCasterChameleon',
      Int64($22784EA4), 'CombatMagicCasterCloak',
      Int64($B6B0FCAD), 'CombatMagicCasterDisarm',
      Int64($A3055CFB), 'CombatMagicCasterInvisibility',
      Int64($C52FCE43), 'CombatMagicCasterLight',
      Int64($41A74F91), 'CombatMagicCasterOffensive',
      Int64($EC01479B), 'CombatMagicCasterParalyze',
      Int64($0304EC9F), 'CombatMagicCasterReanimate',
      Int64($58A60AE1), 'CombatMagicCasterRestore',
      Int64($02212AB0), 'CombatMagicCasterScript',
      Int64($E694BC11), 'CombatMagicCasterStagger',
      Int64($D2CA5063), 'CombatMagicCasterSummon',
      Int64($5AD2B911), 'CombatMagicCasterTargetEffect',
      Int64($22FDD6D5), 'CombatMagicCasterWard',
      Int64($58D2BC02), 'CombatMantlePathController',
      Int64($4CDADCA1), 'CombatMatchTargetAimController',
      Int64($64927B7C), 'CombatMeleeAimController',
      Int64($9F5CADD3), 'CombatMeleeDebugData',
      Int64($4CAE1AF1), 'CombatMovementRequestFollowActor',
      Int64($E4487BAD), 'CombatPath',
      Int64($3E84D96B), 'CombatPathBuilderOpen',
      Int64($1EBC034E), 'CombatPathBuilderStandard',
      Int64($06546465), 'CombatPathDestinationActor',
      Int64($8D41F733), 'CombatPathDestinationFollowActor',
      Int64($F4CF5520), 'CombatPathDestinationLocation',
      Int64($F296CF1B), 'CombatPathDestinationLocations',
      Int64($E35080C0), 'CombatPathDestinationNone',
      Int64($D283E841), 'CombatPathDestinationRef',
      Int64($C805D268), 'CombatPathDestinationRefs',
      Int64($8103C3F5), 'CombatPathMovementMessage',
      Int64($F8BF5B28), 'CombatPathMovementMessageEvent',
      Int64($FDBCC031), 'CombatPathRequestFlight',
      Int64($42107172), 'CombatPathRequestFlyingAttack',
      Int64($F2148845), 'CombatPathRequestGeneric',
      Int64($AB922554), 'CombatPathRequestHover',
      Int64($8B61E783), 'CombatPathRequestLanding',
      Int64($BEC8C98B), 'CombatPathRequestMultiGoal',
      Int64($E5389793), 'CombatPathRequestOrbit',
      Int64($6254EDF9), 'CombatPathRequestRotatePath',
      Int64($DBFD5552), 'CombatPathRequestStandard',
      Int64($181A275D), 'CombatPathRequestStraightPath',
      Int64($1126F62D), 'CombatPathRequestWeightedMultiGoal',
      Int64($69C1DE5A), 'CombatPathTeleportEvent',
      Int64($0EAB162A), 'CombatPathingDebugData',
      Int64($915016AC), 'CombatPathingGoalPolicyAvoidThreat',
      Int64($EDF37547), 'CombatPathingGoalPolicyCharge',
      Int64($BA6CF790), 'CombatPathingGoalPolicyCovered',
      Int64($8BCD672F), 'CombatPathingGoalPolicyDistract',
      Int64($BCAF5C77), 'CombatPathingGoalPolicyFindAttackLocation',
      Int64($0BD293B3), 'CombatPathingGoalPolicyFindCover',
      Int64($908492DD), 'CombatPathingGoalPolicyFindFlankCover',
      Int64($5B1BCF07), 'CombatPathingGoalPolicyFindPotentialCoverLocations',
      Int64($8E7989FB), 'CombatPathingGoalPolicyFindTargetLocation',
      Int64($A51384C9), 'CombatPathingGoalPolicyFindValidLocation',
      Int64($E3B56EB4), 'CombatPathingGoalPolicyFlank',
      Int64($DABA9C1C), 'CombatPathingGoalPolicyFlankDistant',
      Int64($25DBBA6F), 'CombatPathingGoalPolicyFlee',
      Int64($D0AC9503), 'CombatPathingGoalPolicyFollow',
      Int64($AB978C95), 'CombatPathingGoalPolicyInvestigateLocation',
      Int64($EA81EBDB), 'CombatPathingGoalPolicyLocation',
      Int64($0DE21F5F), 'CombatPathingGoalPolicyRetreat',
      Int64($EEBD7774), 'CombatPathingGoalPolicyReturnToCombatArea',
      Int64($0C680AD4), 'CombatPathingGoalPolicySearch',
      Int64($B3E86A9C), 'CombatPathingGoalPolicySearchWander',
      Int64($01C13D8E), 'CombatPathingGoalPolicyWithdraw',
      Int64($BA27000F), 'CombatPathingRequestAdapter',
      Int64($0221C439), 'CombatPathingRequestCovered',
      Int64($35B4C5A0), 'CombatPathingRequestGeneric',
      Int64($95AC34AF), 'CombatPathingRequestMultiGoal',
      Int64($0B5AE3E8), 'CombatPathingRequestStandard',
      Int64($30290669), 'CombatPathingSearchArea',
      Int64($5C75F15E), 'CombatPathingSearchPolicyCharge',
      Int64($DEB6D9D4), 'CombatPathingSearchPolicyCovered',
      Int64($FA183888), 'CombatPathingSearchPolicyDistract',
      Int64($6ED8538F), 'CombatPathingSearchPolicyFlank',
      Int64($D53DEA30), 'CombatPathingSearchPolicyStandard',
      Int64($70146229), 'CombatPathingSearchPolicyWithdraw',
      Int64($38E53D12), 'CombatPathingTweener',
      Int64($A0DD2269), 'CombatPositionTracker',
      Int64($F06E7A91), 'CombatProjectileAimController',
      Int64($AACFA802), 'CombatProjectileDebugData',
      Int64($D55D0153), 'CombatSearchLockData',
      Int64($D5039E9E), 'CombatSharedPath',
      Int64($150B2FA1), 'CombatSuppressiveFireBehavior',
      Int64($1EE53011), 'CombatTargetLocation',
      Int64($9C2C29FA), 'CombatTargetLocationSearch',
      Int64($C331439E), 'CombatTargetLocationSearchResult',
      Int64($D6E95B87), 'CombatTargetSelector',
      Int64($F7B17BBC), 'CombatTargetSelectorFixed',
      Int64($56E7D0C9), 'CombatTargetSelectorPreferred',
      Int64($CE50E3CA), 'CombatTargetSelectorRandom',
      Int64($C3719B85), 'CombatTargetSelectorStandard',
      Int64($3767DCBF), 'CombatThreatExplosion',
      Int64($3C2E5014), 'CombatThreatLOF',
      Int64($A7A21566), 'CombatThreatMelee',
      Int64($A160AF0F), 'CombatThreatProjectile',
      Int64($5AD9B53F), 'CombatTrackTargetAimController',
      Int64($34F693AE), 'CombatTunnelPathController',
      Int64($CB90834C), 'CombatViewController',
      Int64($5222E337), 'CombatViewControllerGlance',
      Int64($C5642853), 'CombatViewControllerPath',
      Int64($C8CC82FC), 'CombatViewControllerStandard',
      Int64($120782F9), 'Covered Path Shape',
      Int64($B1AA41D8), 'CoveredPath',
      Int64($5894CF75), 'DiveBombPathController',
      Int64($6241C761), 'EquippedWeaponData',
      Int64($76FC2C53), 'MasterFilePathingStreamGetSize',
      Int64($3F0FBE34), 'MasterFilePathingStreamWriteToBuffer',
      Int64($5CC2A237), 'MovementMessageActivateDoor',
      Int64($77A37BFA), 'MovementMessageActorCollision',
      Int64($7663F86A), 'MovementMessageApproachingDoor',
      Int64($C8B4153E), 'MovementMessageBlocked',
      Int64($3BED430B), 'MovementMessageFreezeDirection',
      Int64($00DC870E), 'MovementMessageJump',
      Int64($CDED4F63), 'MovementMessageNewPath',
      Int64($C4D7F551), 'MovementMessageNewPathImmediate',
      Int64($D7578F99), 'MovementMessagePathComplete',
      Int64($8BCEF6C4), 'MovementMessagePathFailed',
      Int64($119563E6), 'MovementMessagePlayIdle',
      Int64($616653D5), 'MovementMessageSetStaticPath',
      Int64($67DA9023), 'MovementMessageWarpToLocation',
      Int64($3CF364EC), 'MovementMessageWarpToMultiple',
      Int64($7291261A), 'MovementNodeAvoidance',
      Int64($3B18904B), 'MovementNodeGoal',
      Int64($0C28D1C5), 'MovementParameters',
      Int64($BCDCF728), 'MovementParametersFixed',
      Int64($CD4E67C5), 'NoSupport',
      Int64($A5E9A03C), 'PathingCell',
      Int64($E48B73F3), 'PathingDoor',
      Int64($5826A5DD), 'PathingLockData',
      Int64($330EB0E3), 'PathingRequest',
      Int64($EB5ED874), 'PathingRequestClosePoint',
      Int64($F31543AB), 'PathingRequestClosestGoal',
      Int64($0618E573), 'PathingRequestCover',
      Int64($FA2763CE), 'PathingRequestFlee',
      Int64($3C5FF134), 'PathingRequestFly',
      Int64($A5021751), 'PathingRequestFlyAction',
      Int64($8353103B), 'PathingRequestFlyHover',
      Int64($F075EEF7), 'PathingRequestFlyLand',
      Int64($CDF9A2FC), 'PathingRequestFlyOrbit',
      Int64($98C4C679), 'PathingRequestFlyTakeOff',
      Int64($0528E757), 'PathingRequestHide',
      Int64($54DACA55), 'PathingRequestLOS',
      Int64($CA622528), 'PathingRequestOptimalLocation',
      Int64($C702BB5B), 'PathingRequestRotate',
      Int64($4773B11D), 'PathingRequestSafeStraightLine',
      Int64($8B2152AF), 'PathingRequestStopMoving',
      Int64($13A2CF42), 'PathingStreamLoadGame',
      Int64($7377FDD0), 'PathingStreamMasterFileRead',
      Int64($C5B58C0B), 'PathingStreamSaveGame',
      Int64($6AF11190), 'QuestPathingRequest',
      Int64($FCD0CCC3), 'Water'
    ]);
end;

function TwbGameDefCommon.wbCriticalStageEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}           'None',
      {1}           'Goo Start',
      {2}           'Goo End',
      {3}           'Disintegrate Start',
      {4}           'Disintegrate End',
      {5} IsFO4Plus('Freeze Start', ''),
      {6} IsFO4Plus('Freeze End', '')
    ]);
end;

function TwbGameDefCommon.wbCrimeTypeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Steal',
      {1} 'Pickpocket',
      {2} 'Trespass',
      {3} 'Attack',
      {4} 'Murder',
      {5} IsTES4('Steal Horse',
          IsFO3 ('', 'Escape Jail')),
      {6} IsTES5('Werewolf Transformation',
          IsSF1 ('Piracy', '')),
      {7} IsSF1 ('Smuggling', '')
    ], [
      -1, 'None'
    ]);
end;

function wbCreatureTypeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Animal',
      {1} 'Mutated Animal',
      {2} 'Mutated Insect',
      {3} 'Abomination',
      {4} 'Super Mutant',
      {5} 'Feral Ghoul',
      {6} 'Robot',
      {7} 'Giant'
    ]);
end;

function wbEffectTypeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Self',
      {1} 'Touch',
      {2} 'Target'
    ]);
end;

function wbEquipTypeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}  'Big Guns',
      {1}  'Energy Weapons',
      {2}  'Small Guns',
      {3}  'Melee Weapons',
      {4}  'Unarmed Weapon',
      {5}  'Thrown Weapons',
      {6}  'Mine',
      {7}  'Body Wear',
      {8}  'Head Wear',
      {9}  'Hand Wear',
      {10} 'Chems',
      {11} 'Stimpak',
      {12} 'Food',
      {13} 'Alcohol'
    ], [
      -1, 'None'
    ]);
end;

function wbLGDIRankSlotEnum: IwbEnumDef;
begin
   Result :=
    wbEnum([
      'Rank 1',
      'Rank 2',
      'Rank 3',
      'Rank 4',
      'Rank 5'
    ]);
end;

function wbLGDIQualityTierEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      'Tier 1',
      'Tier 2',
      'Tier 3',
      'Tier 4',
      'Tier 5',
      'Tier 6',
      'Tier 7',
      'Tier 8',
      'Tier 9',
      'Tier 10'
    ]);
end;

function TwbGameDefCommon.wbMenuModeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}          'Any',
      {1}          'Type: Character Interface',
      {2}          'Type: Other',
      {3}          'Type: Console',
      {4}   IsFNV ('Title Screen (JIP LN)', '')
    ],[
      1001,        'Message',
      1002,        'Inventory',
      1003,        'Stats',
      1004, IsTES4('HUD: Main',
                   'MainMenu'),
      1005, IsTES4('HUD: Info', ''),
      1006, IsTES4('HUD: Reticle', ''),
      1007,        'Loading',
      1008, IsTES4('Container/Barter',
                   'Container'),
      1009,        'Dialog',
      1010, IsTES4('HUD: Subtitle', ''),
      1011, IsTES4('Generic', ''),
      1012,        'Sleep/Wait',
      1013,        'Pause',
      1014,        'Lockpick',
      1015, IsTES4('Options', ''),
      1016,        'Quantity',
      1017, IsTES4('Audio', ''),
      1018, IsTES4('Video', ''),
      1019, IsTES4('Video Display', ''),
      1020, IsTES4('Gameplay', ''),
      1021, IsTES4('Controls', ''),
      1022, IsTES4('Magic', ''),
      1023, IsTES4('Map',
                   'Pipboy: Data'),
      1024, IsTES4('Magic Popup', ''),
      1025, IsTES4('Negotiate', ''),
      1026, IsTES4('Book',
                   'Book Menu (LStewieAI''s Book Menu Restored)'),
      1027,        'Level Up',
      1028, IsTES4('Training', ''),
      1029, IsTES4('Birthsign', ''),
      1030, IsTES4('Class', ''),
      1031, IsTES4('Attributes', ''),
      1032, IsTES4('Skills', ''),
      1033, IsTES4('Specialization', ''),
      1034, IsTES4('Persuasion', ''),
      1035, IsTES4('Repair/Ingredient Selection',
                   'Pipboy: Repair'),
      1036, IsTES4('Race Menu',
                   'Race Menu/Barber Menu/Plastic Surgery Menu'),
      1037, IsTES4('Spell Purchase', ''),
      1038, IsTES4('Load', ''),
      1039, IsTES4('Save', ''),
      1040, IsTES4('Alchemy', ''),
      1041, IsTES4('Spellmaking', ''),
      1042, IsTES4('Enchantment', ''),
      1043, IsTES4('EffectSetting', ''),
      1044, IsTES4('Main', ''),
      1045, IsTES4('Breath', ''),
      1046, IsTES4('QuickKeys', ''),
      1047,        'Credits',
      1048, IsTES4('Sigil Stone',
                   'Character Creation'),
      1049, IsTES4('Recharge', ''),
      1051,        'Text Edit',
      1053, IsFO3 ('Barter', ''),
      1054, IsFO3 ('Surgery', ''),
      1055, IsFO3 ('Hacking', ''),
      1056, IsFO3 ('VATS', ''),
      1057, IsFO3 ('Computers', ''),
      1058, IsFO3 ('Vendor Repair', ''),
      1059, IsFO3 ('Tutorial', ''),
      1060, IsFO3 ('You''re SPECIAL Book', ''),
      1061, IsFNV ('Item Mod Menu', '') ,
      1069, IsFNV ('Tweaks Menu (LStewieAI''s Tweaks)', ''),
      1074, IsFNV ('Love Tester', ''),
      1075, IsFNV ('Companion Wheel', ''),
      1076, IsFNV ('The Medical Questionnaire (Unused)', ''),
      1077, IsFNV ('Recipe', ''),
      1080, IsFNV ('Minigame: Slot Machine', ''),
      1081, IsFNV ('Minigame: Blackjack', ''),
      1082, IsFNV ('Minigame: Roulette', ''),
      1083, IsFNV ('Minigame: Caravan', ''),
      1084, IsFNV ('Character Creation Traits', '')
    ]);
end;

function TwbGameDefCommon.wbMoodEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}       'Neutral',
      {1} IsFO3('Afraid',   'Angry'),
      {2} IsFO3('Annoyed',  'Fear'),
      {3} IsFO3('Cocky',    'Happy'),
      {4} IsFO3('Drugged',  'Sad'),
      {5} IsFO3('Pleasant', 'Surprised'),
      {6} IsFO3('Angry',    'Puzzled'),
      {7} IsFO3('Sad',      'Disgusted')
    ]);
end;

function wbMoralityEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Any Crime',
      {1} 'Violence Against Enemies',
      {2} 'Property Crime Only',
      {3} 'No Crime'
    ]);
end;

function wbMusicEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Default',
      {1} 'Public',
      {2} 'Dungeon'
    ]);
end;

function wbNavmeshEdgeLinkEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Portal',
      {1} 'Ledge Up',
      {2} 'Ledge Down',
      {3} 'Enable/Disable Portal'
    ]);
end;

function wbPackageScheduleDayOfMonthEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    'Any','1','2','3','4','5','6','7','8','9','10','11',
    '12','13','14','15','16','17','18','19','20','21',
    '22','23','24','25','26','27','28','29','30','31'
    ]);
end;

function wbPackageScheduleDayOfWeekEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    {0}  'Sunday',
    {1}  'Monday',
    {2}  'Tuesday',
    {3}  'Wednesday',
    {4}  'Thursday',
    {5}  'Friday',
    {6}  'Saturday',
    {7}  'Weekdays (MTWTF)',
    {8}  'Weekends (SS)',
    {9}  'Monday, Wednesday, Friday',
    {10} 'Tuesday, Thursday'
    ], [
    -1, 'Any'
    ]);
end;

function wbPackageScheduleHoursEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
    '0','1','2','3','4','5','6','7','8','9','10',
    '11','12','13','14','15','16','17','18','19',
    '20','21','22','23'
    ], [
    -1, 'Any'
    ]);
end;

function wbPackageScheduleMinutesEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([], [
      -1, 'Any',
       0,   '0',
       5,   '5',
      10,  '10',
      15,  '15',
      20,  '20',
      25,  '25',
      30,  '30',
      35,  '35',
      40,  '40',
      45,  '45',
      50,  '50',
      55,  '55'
    ]);
end;

function wbPackageScheduleMonthEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}  'January',
      {1}  'February',
      {2}  'March',
      {3}  'April',
      {4}  'May',
      {5}  'June',
      {6}  'July',
      {7}  'August',
      {8}  'September',
      {9}  'October',
      {10} 'November',
      {11} 'December',
      {12} 'Spring (MAM)',
      {13} 'Summer (JJA)',
      {14} 'Autumn (SON)',
      {15} 'Winter (DJF)'
    ], [
      -1, 'Any'
    ]);
end;

function TwbGameDefCommon.wbPackageTypeEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}         'Find',
      {1}         'Follow',
      {2}         'Escort',
      {3}         'Eat',
      {4}         'Sleep',
      {5}         'Wander',
      {6}         'Travel',
      {7}         'Accompany',
      {8}         'Use Item At',
      {9}         'Ambush',
      {10}        'Flee Not Combat',
      {11} IsTES4('Cast Magic',      ''),
      {12} IsFO3 ('Sandbox',         ''),
      {13} IsFO3 ('Patrol',          ''),
      {14} IsFO3 ('Guard',           ''),
      {15} IsFO3 ('Dialogue',        ''),
      {16} IsFO3 ('Use Weapon',      '')
    ]);
end;

function wbQuadrantEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Bottom Left',
      {1} 'Bottom Right',
      {2} 'Top Left',
      {3} 'Top Right'
    ]);
end;

function TwbGameDefCommon.wbQuestEventEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([], [                                                      //Confirmed Exists in the following games
      Sig2Int('ADBO'), IsFO76('Bounty Event', ''),                    //        ,FO76
      Sig2Int('ADCR'), 'Crime Gold Event',                            //TES5,FO4     ,SF1
      Sig2Int('ADIA'), 'Actor Dialogue Event',                        //TES5,FO4,FO76,SF1
      Sig2Int('AFAV'), 'Player Activate Actor',                       //TES5,FO4
      Sig2Int('AHEL'), 'Actor Hello Event',                           //TES5,FO4     ,SF1
      Sig2Int('AIPL'), 'Player Add Item',                             //TES5,FO4     ,SF1
      Sig2Int('AOBJ'), IsTES5('', 'Attraction Object Event'),         //    ,FO4     ,SF1
      Sig2Int('ARRT'), 'Arrest Event',                                //TES5,FO4
      Sig2Int('ASSU'), 'Assault Actor Event',                         //TES5,FO4     ,SF1
      Sig2Int('BRIB'), 'Bribe',                                       //TES5,FO4
      Sig2Int('CAST'), 'Cast Magic Event',                            //TES5,FO4
      Sig2Int('CBGN'), IsFO76('Caravan Begin Event', ''),             //        ,FO76
      Sig2Int('CHRR'), 'Change Relationship Rank',                    //TES5,FO4
      Sig2Int('CLOC'), 'Change Location Event',                       //TES5,FO4,FO76,SF1
      Sig2Int('CLRL'), IsTES5('', 'Clear Location Event'),            //    ,FO4
      Sig2Int('CRFT'), 'Craft Item',                                  //TES5,FO4
      Sig2Int('CURE'), 'Player Cured',                                //TES5,FO4
      Sig2Int('DEAD'), 'Dead Body',                                   //TES5,FO4
      Sig2Int('DOCK'), IsSF1('Ship Docking', ''),                     //             ,SF1
      Sig2Int('ESJA'), 'Escape Jail',                                 //TES5,FO4
      Sig2Int('FLAT'), 'Flatter',                                     //TES5,FO4
      Sig2Int('HACK'), IsTES5('', 'Hack Computer'),                   //    ,FO4,FO76,SF1
      Sig2Int('ILOC'), IsFO76('Instanced Location Created Event', ''),//        ,FO76
      Sig2Int('INFC'), 'Player Infected',                             //TES5,FO4
      Sig2Int('INTM'), 'Intimidate',                                  //TES5,FO4
      Sig2Int('IRON'), IsTES5('', 'Iron Sights'),                     //    ,FO4     ,SF1
      Sig2Int('JAIL'), 'Jail Event',                                  //TES5,FO4
      Sig2Int('KILL'), 'Kill Actor Event',                            //TES5,FO4,FO76
      Sig2Int('LAND'), IsSF1('Ship Landing', ''),                     //             ,SF1
      Sig2Int('LCLD'), IsTES5('','Location Loaded'),                  //    ,FO4,FO76,SF1
      Sig2Int('LCPG'), IsFO76('LCP Global Value Event', ''),          //        ,FO76
      Sig2Int('LEVL'), 'Increase Level',                              //TES5,FO4,FO76,SF1
      Sig2Int('LOCK'), 'Lock Pick',                                   //TES5,FO4,FO76,SF1
      Sig2Int('NVPE'), 'New Voice Power',                             //TES5,FO4
      Sig2Int('OAAT'), IsTES5('', 'On Actor Attach'),                 //    ,FO4     ,SF1
      Sig2Int('PCON'), IsFO76('Player Connect', ''),                  //        ,FO76
      Sig2Int('PFIN'), 'Pay Fine Event',                              //TES5,FO4
      Sig2Int('PICK'), IsTES5('', 'Pickpocket'),                      //    ,FO4
      Sig2Int('PRFV'), 'Player Recieves Favor',                       //TES5,FO4
      Sig2Int('QPMT'), IsFO76('QuickPlay Match Event', ''),           //        ,FO76
      Sig2Int('QSTR'), 'Quest Start',                                 //TES5
      Sig2Int('REMP'), 'Player Remove Item',                          //TES5,FO4,FO76,SF1
      Sig2Int('SCPT'), 'Script Event',                                //TES5,FO4,FO76,SF1
      Sig2Int('SKIL'), IsTES5('Skill Increase', ''),                  //TES5
      Sig2Int('STIJ'), 'Served Time',                                 //TES5,FO4
      Sig2Int('TMEE'), IsTES5('', 'Trigger Mine Explosion Event'),    //    ,FO4,FO76,SF1
      Sig2Int('TRES'), 'Trespass Actor Event',                        //TES5,FO4
      Sig2Int('XPLL'), IsSF1('Clear Location (SF)', '')               //             ,SF1
    ]);
end;

function TwbGameDefCommon.wbSexEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'Male',
      {1} 'Female'
    ], [
      -1, IsTES3('None', '')
    ]);
end;

function wbSoulGemEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'None',
      {1} 'Petty',
      {2} 'Lesser',
      {3} 'Common',
      {4} 'Greater',
      {5} 'Grand'
    ]);
end;

function wbWorldImpactMaterialEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0} 'ConcSolid',
      {1} 'ConcBroken',
      {2} 'MetalSolid',
      {3} 'MetalHollow',
      {4} 'MetalSheet',
      {5} 'Wood',
      {6} 'Sand',
      {7} 'Dirt',
      {8} 'Grass',
      {9} 'Water'
    ]);
end;

function TwbGameDefCommon.wbZoomOverlayEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([
      {0}        'Default',
      {1}        'Fine',
      {2}        'Duplex',
      {3}        'German',
      {4}        'Dot',
      {5}        'Mil-Dot',
      {6}        'Circle',
      {7}        'Old Rangefind',
      {8}        'Modern Rangefind',
      {9}        'SVD',
      {10}        'Hand Painted',
      {11}        'Binoculars',
      {12}        'Cross',
      {13}        'Double Zero',
      {14}        'Rangefinder 1',
      {15}        'Rangefinder 2',
      {16}        'Rectangle',
      {17} IsFO76('Camera',
           IsSF1 ('Standard Scope Circle', '')),
      {18} IsFO76('Camera Medium Zoom',    ''),
      {19} IsFO76('Camera Long Zoom',      ''),
      {20} IsFO76('Camera Night Vision',   ''),
      {21} IsFO76('Camera Targeting',      '')
    ]);
end;

function TwbGameDefCommon.wbZTestFuncEnum: IwbEnumDef;
begin
  Result :=
    wbEnum([], [
    1, IsFO76('Never', ''),
    2, IsFO76('Less Than', ''),
    3, 'Equal To',
    4, IsFO76('Less Than or Equal To','Normal'),
    5, 'Greater Than',
    7, 'Greater Than or Equal To',
    8, 'Always Show'
    ]);
end;

{>>> Flags Defs <<<} //7

function wbFurnitureEntryTypeFlags: IwbFlagsDef;
begin
  Result :=
    wbFlags([
    {0} 'Front',
    {1} 'Behind',
    {2} 'Right',
    {3} 'Left',
    {4} 'Up'
    ]);
end;

function TwbGameDefCommon.wbLandFlags: IwbFlagsDef;
begin
  Result :=
    wbFlags([
    {0} 'Hide - Quad 1',
    {1} 'Hide - Quad 2',
    {2} 'Hide - Quad 3',
    {3} 'Hide - Quad 4',
    {4} IsFO4Plus('No Collision - Quad 1', ''),
    {5} IsFO4Plus('No Collision - Quad 2', ''),
    {6} IsFO4Plus('No Collision - Quad 3', ''),
    {7} IsFO4Plus('No Collision - Quad 4', '')
    ], True);
end;

function TwbGameDefCommon.wbNavmeshTriangleFlags: IwbFlagsDef;
begin
  Result :=
    wbFlags(wbSparseFlags([
      0, 'Edge 0-1 Link',
      1, 'Edge 1-2 Link',
      2, 'Edge 2-0 Link',
      3, 'Deleted',
      4, 'No Large Creatures',
      5, 'Overlapping',
      6, 'Preferred',
      9, 'Water',
     10, 'Door',
     11, 'Found',
     12, IsFO76SF1('Unknown 12', '')
    ], False, 13));
end;

function TwbGameDefCommon.wbNavmeshCoverFlags: IwbFlagsDef;
begin
  {
  Flags below are wrong. The first 4 bit are an enum as follows:
  0000 = Open Edge No Cover
  0001 = wall no cover
  0010 = ledge cover
  0011 = UNUSED
  0100 = cover  64
  0101 = cover  80
  0110 = cover  96
  0111 = cover 112
  1000 = cover 128
  1001 = cover 144
  1010 = cover 160
  1011 = cover 176
  1100 = cover 192
  1101 = cover 208
  1110 = cover 224
  1111 = max cover
  then 2 bit flags, then another such enum, and the rest is probably flags.
  Can't properly represent that with current record definition methods.
  }

  Result :=
    wbFlags(wbSparseFlags([
      0, 'Edge 0-1 Cover Value 1/4',
      1, 'Edge 0-1 Cover Value 2/4',
      2, 'Edge 0-1 Cover Value 3/4',
      3, 'Edge 0-1 Cover Value 4/4',
      4, 'Edge 0-1 Left',
      5, 'Edge 0-1 Right',
      6, 'Edge 1-2 Cover Value 1/4',
      7, 'Edge 1-2 Cover Value 2/4',
      8, 'Edge 1-2 Cover Value 3/4',
      9, 'Edge 1-2 Cover Value 4/4',
     10, 'Edge 1-2 Left',
     11, 'Edge 1-2 Right',
     14, 'Autogen Cover',
     15, IsSF1('Unknown 15', '')
    ], False, IsSF1(16, 15)));
end;

function TwbGameDefCommon.wbPackageFlags: IwbFlagsDef;
begin
  Result :=
    wbFlags(wbSparseFlags([
      0,           'Offers Services',
      1, IsTES4FO3('Must Reach Location', ''),
      2,           'Must Complete',
      3, IsTES4FO3('Lock Doors At Package Start',
                   'Maintain Speed At Goal'),
      4, IsTES4FO3('Lock Doors At Package End',
         IsTES5   ('', 'Treat As Player Follower')),
      5, IsTES4FO3('Lock Doors At Location',
         IsSF1    ('After Combat Reset', '')),
      6,           'Unlock Doors At Package Start',
      7,           'Unlock Doors At Package End',
      8, IsTES4FO3('Unlock Doors At Location',
         IsTES5   ('', 'Request Block Idles')),
      9,           'Continue If PC Near',
     10,           'Once Per Day',
     11, IsSF1    ('Low Priority', ''),
     12, IsTES4FO3('Skip Fallout Behavior',
         IsTES5   ('', 'Skip Load Into Furniture')),
     13, IsTES4FO3('Always Run',
                   'Preferred Speed'),
     16, IsSF1    ('Disable Headtracking', ''),
     17,           'Always Sneak',
     18,           'Allow Swimming',
     19, IsTES4FO3('Allow Falls',
         IsSF1    ('Disable Advanced Traversals', '')),
     20, IsTES4   ('Armor Unequipped',
         IsFO3    ('Head-Tracking Off',
                   'Ignore Combat')),
     21,           'Weapons Unequipped',
     22, IsTES4FO3('Defensive Combat', ''),
     23, IsTES4   ('Use Horse',
                   'Weapon Drawn'),
     24, IsTES4FO3('No Idle Anims', ''),
     25, IsFO3    ('Pretend In Combat', ''),
     26, IsFO3    ('Continue During Combat', ''),
     27, IsTES4   ('', 'No Combat Alert'),
     28, IsFO3    ('No Warn/Attack Behavior', ''),
     29, IsTES4FO3('',
         IsSF1    ('Weapon Drawn: Ready',
                   'Wear Sleep Outfit')),
     30, IsSF1    ('Group Package', ''),
     31, IsSF1    ('Weapon Drawn: Alert', '')
    ]), True);
end;

function TwbGameDefCommon.wbServiceFlags: IwbFlagsDef;
begin
  Result :=
    wbFlags([
      {0}         'Weapons',
      {1}         'Armor',
      {2}  IsFO3 ('Alcohol',
                  'Clothing'),
      {3}         'Books',
      {4}  IsFO3 ('Food',
                  'Ingredients'),
      {5}  IsTES3('Picks',
           IsFO3 ('Chems', '')),
      {6}  IsTES3('Probes',
           IsFO3 ('Stimpaks', '')),
      {7}  IsFO3 ('', 'Lights'),
      {8}  IsFO3 ('', 'Apparatus'),
      {9}  IsTES3('Repair', ''),
      {10}        'Miscellaneous',
      {11} IsFO3 ('', 'Spells'),
      {12} IsFO3 ('', 'Magic Items'),
      {13} IsFO3 ('', 'Potions'),
      {14}        'Training',
      {15} IsTES3('Spellmaking', ''),
      {16} IsTES3('Enchanting',
                  'Recharge'),
      {17} IsTES3('Repair Items',
                  'Repair')
    ], True);
end;

function TwbGameDefCommon.wbTemplateFlags: IwbFlagsDef;
begin
  Result :=
    wbFlags([
      {0}         'Traits',
      {1}         'Stats',
      {2}         'Factions',
      {3}  IsFO3( 'Actor Effect List',
                 'Spell List'),
      {4}         'AI Data',
      {5}         'AI Packages',
      {6}         'Model/Animation',
      {7}         'Base Data',
      {8}         'Inventory',
      {9}         'Script',
      {10} IsFO3 ('', 'Def Pack List'),
      {11} IsFO3 ('', 'Attack Data'),
      {12} IsFO3 ('', 'Keywords'),
      {13} IsFO76('Gender',
           IsSF1 ('Reaction Radius', '')),
      {14} IsFO76('Sentinel End Of Flags',
           IsSF1 ('Combat Style', '')),
      {15} IsFO76('Unused "Game Only"', '')
    ]);
end;

{>>> Value Defs <<<} //14

function TwbGameDefCommon.wbAlternateTexture: IwbValueDef;
begin
  Result :=
    wbStructSK([0, 2], 'Alternate Texture', [
      wbLenString('3D Name'),
      wbFormIDCk('New Texture', [TXST]),
      wbInteger('3D Index', itS32)
    ]).SetSummaryKey([2, 0, 1])
      .SetSummaryMemberPrefixSuffix(2, '[', ']')
      .SetSummaryMemberPrefixSuffix(0, '', ' =')
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpModelInfoTexture in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbColorInterpolator: IwbValueDef;
begin
  Result :=
    wbStructSK([0], 'Data', [
      wbFloat('Time'),
      wbFloatRGBA('Value')
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '@', '')
      .SetSummaryMemberPrefixSuffix(1, '=', '')
      .SetSummaryDelimiter('')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpTimeInterpolator in DefineOptions.Collapse);
end;

function wbIMADMultAddCount(const aName: string): IwbValueDef;
begin
  var lPriority : TwbConflictPriority;
  if aName = 'Unused' then
    lPriority := cpIgnore
  else
    lPriority := cpNormal;

  Result :=
    wbStruct(aName, [
      wbInteger('Mult Count', itU32),
      wbIntegeR('Add Count', itU32)
    ], lPriority)
      .SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, 'Mult: ', ',')
      .SetSummaryMemberPrefixSuffix(1, 'Add: ', '')
      .IncludeFlag(dfCollapsed);
end;

function wbLGDIQualityTier: IwbValueDef;
begin
  Result := wbLGDISlotDef('Tier', wbLGDIQualityTierEnum);
end;

function wbLGDIRankSlot: IwbValueDef;
begin
  Result := wbLGDISlotDef('Rank', wbLGDIRankSlotEnum);
end;

function wbLGDISlotDef(const aName: string; const aEnumDef: IwbEnumDef): IwbValueDef;
begin
  Result :=
    wbInteger(aName, itU32, aEnumDef)
      .SetDontShow(wbNeverShow)
      .SetSetToDefault(function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean
        begin
          var lContainer: IwbContainerElementRef;
          if not Assigned(aBasePtr) or
             not Assigned(aEndPtr) or
             ((IntPtr(aEndPtr) - IntPtr(aBasePtr)) < SizeOf(Integer)) or
             not Assigned(aElement) or
             not Supports(aElement.Container, IwbContainerElementRef, lContainer) or
             not Supports(lContainer.Container, IwbContainerElementRef, lContainer) or
             not (lContainer.ElementType = etArray) or
             (lContainer.MemoryOrder < 0) or
             (lContainer.MemoryOrder > Pred(aEnumDef.NameCount))
          then
            Exit(False);

          PInteger(aBasePtr)^ := lContainer.MemoryOrder;
          Result := True;
        end)
      .IncludeFlag(dfInternalEditOnly);
end;

function wbNextSpeaker: IwbValueDef;
begin
  Result :=
    wbInteger('Next Speaker', itU8,
      wbEnum([
        {0} 'Target',
        {1} 'Self',
        {2} 'Either'
      ]));
end;

function wbNPCTemplateActorEntry(const aName: string): IwbValueDef;
begin
  Result :=
    wbFormIDCk(aName, [BMMO,LVLN,NPC_,NULL], False, cpNormalIgnoreEmpty).SetDontShow(wbTemplateActorDontShow);
end;

function wbPerkEffectType(const aAfterSetCallback: TwbAfterSetCallback): IwbValueDef;
begin
  Result :=
    wbInteger('Type', itU8,
      wbEnum([
        {0} 'Quest + Stage',
        {1} 'Ability',
        {2} 'Entry Point'
    ])).SetAfterSet(aAfterSetCallback);
end;

function TwbGameDefCommon.wbRecordHeader(const aRecordFlags: IwbIntegerDef): IwbValueDef;
begin
  Result := wbStruct('Record Header', [
    wbString('Signature', 4, cpCritical),
    wbInteger('Data Size', itU32, nil, cpIgnore),
    aRecordFlags.IncludeFlag(dfIsRecordFlags),
    wbFormID('FormID', cpFormID).IncludeFlag(dfSummarySelfAsShortName),
    wbUnion('Version Control Info 1', wbFormVersionDecider(44), [
      wbByteArray('Version Control Info 1', 4, cpIgnore).SetToStr(wbVCI1ToStrBeforeFO4),
      wbByteArray('Version Control Info 1', 4, cpIgnore).SetToStr(wbVCI1ToStrAfterFO4)
    ]),
    wbInteger('Form Version', itU16, nil, cpIgnore).IncludeFlag(dfSummaryShowIgnore),
    wbByteArray('Version Control Info 2', 2, cpIgnore)
  ]).SetSummaryKey([5, 3, 2])
    .SetSummaryMemberPrefixSuffix(5, '[v', ']')
    .SetSummaryMemberPrefixSuffix(2, '{', '}')
    .SetSummaryDelimiter(' ')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpRecordHeader in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbTimeInterpolator: IwbValueDef;
begin
  Result :=
    wbStructSK([0], 'Data', [
      wbFloat('Time'),
      wbFloat('Value')
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '@', '')
      .SetSummaryMemberPrefixSuffix(1, '=', '')
      .SetSummaryDelimiter('')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpTimeInterpolator in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbTimeInterpolators(const aName: string): IwbValueDef;
begin
  Result :=
    wbArray(aName, wbTimeInterpolator)
      .SetSummaryPassthroughMaxCount(10)
      .SetSummaryPassthroughMaxLength(100)
      .IncludeFlag(dfCollapsed, clpTimeInterpolators in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbWeatherTimeOfDay(const aName: string): IwbValueDef;
var
  Struct : IwbValueDef;
begin
  if IsFalloutNV then
    Struct :=
      wbUnion('', wbWeatherTimeOfDayDecider, [
        wbStruct(aName, [
          wbByteColors('Sunrise'),
	        wbByteColors('Day'),
	        wbByteColors('Sunset'),
	        wbByteColors('Night'),
          wbByteColors('High Noon'),
          wbByteColors('Midnight')
        ]).SetSummaryKey([0,1,2,3,4,5])
          .IncludeFlag(dfCollapsed, clpWeatherTimeOfDay in DefineOptions.Collapse),
        wbStruct(aName, [
          wbByteColors('Sunrise'),
	        wbByteColors('Day'),
	        wbByteColors('Sunset'),
	        wbByteColors('Night')
        ]).SetSummaryKey([0,1,2,3])
          .IncludeFlag(dfCollapsed, clpWeatherTimeOfDay in DefineOptions.Collapse)
      ]).IncludeFlag(dfUnionStaticResolve)
  else if IsFallout4 or IsFallout76 or IsStarfield then
    Struct :=
      wbStruct(aName, [
        wbByteColors('Sunrise'),
	      wbByteColors('Day'),
	      wbByteColors('Sunset'),
	      wbByteColors('Night'),
        wbFromVersion(111, wbByteColors('Early Sunrise')),
	      wbFromVersion(111, wbByteColors('Late Sunrise')),
	      wbFromVersion(111, wbByteColors('Early Sunset')),
	      wbFromVersion(111, wbByteColors('Late Sunset'))
      ]).SetSummaryKey([0,1,2,3,4,5,6,7])
  else
    Struct :=
      wbStruct(aName, [
        wbByteColors('Sunrise'),
	      wbByteColors('Day'),
	      wbByteColors('Sunset'),
	      wbByteColors('Night')
        ]).SetSummaryKey([0,1,2,3]);

  Exit(Struct.IncludeFlag(dfSummaryMembersNoName)
             .IncludeFlag(dfCollapsed, clpWeatherTimeOfDay in DefineOptions.Collapse));
end;

{>>> RecordMember Defs <<<} //74

function TwbGameDefCommon.wbActionFlag: IwbRecordMemberDef;
begin
  Result :=
    wbInteger(XACT, 'Action Flag', itU32,
      wbFlags([
      {0} 'Use Default',
      {1} 'Activate',
      {2} 'Open',
      {3} 'Open by Default'
      ])
    ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbActorSounds: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Sounds',
      wbRStructSK([0], 'Sound', [
        wbFormIDCk(CS2K, 'Keyword', [KYWD]),
        wbFormIDCk(CS2D, 'Sound', [SNDR]).SetRequired
      ]).SetSummaryDelimiter(' ')
        .SetSummaryKey([1, 0])
        .SetSummaryMemberPrefixSuffix(0, '{', '}')
        .SetUnordered
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
      ).SetCountPath(CS2H);
end;

function TwbGameDefCommon.wbCellGrid: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(XCLC, 'Grid', [
      wbInteger('X', itS32),
      wbInteger('Y', itS32),
      wbInteger('Land Flags', itU8, wbLandFlags).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      wbUnused(3)
    ]).SetOptionalFrom(2)
      .SetSummaryKeyOnValue([0, 1, 2])
      .SetSummaryPrefixSuffixOnValue(0, '(', '')
      .SetSummaryPrefixSuffixOnValue(1, '', ')')
      .SetSummaryPrefixSuffixOnValue(2, ' {Land: ', '}')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .SetDontShow(wbCellInteriorDontShow)
      .SetIsRemovable(wbCellGridIsRemovable)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbClimateTiming(const aTimeCallback, aPhaseCallback: TwbIntToStrCallback): IwbRecordMemberDef;
begin
  Result :=
    wbStruct(TNAM, 'Timing', [
      wbStruct('Sunrise', [
        wbInteger('Begin', itU8, aTimeCallback),
        wbInteger('End', itU8, aTimeCallback)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' to ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Sunset', [
        wbInteger('Begin', itU8, aTimeCallback),
        wbInteger('End', itU8, aTimeCallback)
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' to ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbInteger('Volatility', itU8),
      IfThen(Assigned(aPhaseCallback),
        wbInteger('Moons / Phase Length', itU8, aPhaseCallback).SetDefaultNativeValue(3),
        nil)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired;
end;

function wbDamageTypeArray(const aItemName: string): IwbRecordMemberDef;
begin
  Result := wbArrayS(DAMA, aItemName + 's',
    wbStructSK([0], aItemName, [
      wbFormIDCk('Type', [DMGT]),
      wbInteger('Amount', itU32),
      wbFromVersion(152, wbFormIDCk('Curve Table', [CURV, NULL]))
    ]).SetSummaryKey([1])
      .SetSummaryMemberPrefixSuffix(1, '= ','')
      .IncludeFlag(dfSummaryMembersNoName));
end;

function TwbGameDefCommon.wbDebrisModel(const aTextureFileHashes: IwbRecordMemberDef): IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Model', [
      wbStruct(DATA, 'Data', [
        wbInteger('Percentage', itU8),
        wbString('Model FileName'),
        wbInteger('Has Collision', itU8, wbBoolEnum)
      ]).SetSummaryKeyOnValue([0, 1, 2])
        .SetSummaryPrefixSuffixOnValue(0, '[', '%]')
        .SetSummaryPrefixSuffixOnValue(2, '{', '}')
        .SetSummaryMemberMaxDepthOnValue(0, 1)
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .SetRequired,
      aTextureFileHashes
    ]).SetSummaryKey([0])
      .SetRequired
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbEnchantment(const aCapacity: Boolean = False): IwbRecordMemberDef;
begin
  var aName := IsFO3('Object Effect', 'Enchantment');
  var aSig1 := IsTES4(ENAM, EITM);
  var aSig2 := IsTES4(ANAM, EAMT);

  Result := wbFormIDCk(aSig1, aName, [ENCH]);
  if aCapacity then
    Result :=
      wbRStruct(aName, [
        wbFormIDCk(aSig1, 'Effect', [ENCH]).IncludeFlag(dfSummaryNoName),
        wbInteger(aSig2, 'Capacity', itU16)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpItemData in DefineOptions.Collapse)
        .IncludeFlag(dfAllowAnyMember)
        .IncludeFlag(dfStructFirstNotRequired);
end;

function TwbGameDefCommon.wbFaceGen: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.SimpleRecords,
      wbRStruct('Facegen Data', [
        wbByteArray(FGGS, 'Facegen Symmetric Geometry', 200).SetRequired,
        wbByteArray(FGGA, 'Facegen Asymmetric Geometry', 120).SetRequired,
        wbByteArray(FGTS, 'Facegen Symmetric Texture', 200).SetRequired
      ]).SetRequired,
      wbRStruct('Facegen Data', [
        wbArray(FGGS, 'Facegen Symmetric Geometry',
          wbFloat('Bone Morph Key'),
        50).SetRequired
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
           .SetSummaryName('Morph Keys'),
        wbArray(FGGA, 'Facegen Asymmetric Geometry',
          wbFloat('Bone Morph Key'),
        30).SetRequired
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
           .SetSummaryName('Morph Keys'),
        wbArray(FGTS, 'Facegen Symmetric Texture',
          wbFloat('Color Morph Key'),
        50).SetRequired
           .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
           .SetSummaryName('Morph Keys')
      ]).SetRequired);
end;

function TwbGameDefCommon.wbFaction: IwbRecordMemberDef;
begin
  Result :=
    wbStructSK(SNAM, [0], 'Faction', [
      wbFormIDCk('Faction', [FACT]),
      wbInteger('Rank', itS8),
      IsFO4Plus(nil, wbUnused(3))
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(1, '{Rank: ', '}')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpFactions in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbFactionRelations: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Relations',
      wbStructSK(XNAM, [0], 'Relation', [
        wbFormIDCkNoReach('Faction', [FACT, RACE]),
        wbInteger('Modifier', itS32),
        IsTES4(
          nil,
          wbInteger('Group Combat Reaction', itU32,
            wbEnum([
            {0} 'Neutral',
            {1} 'Enemy',
            {2} 'Ally',
            {3} 'Friend'
            ])))
      ]).SetToStr(wbFactionRelationToStr)
        .IncludeFlag(dfCollapsed, clpFactionRelations in DefineOptions.Collapse));
end;

function TwbGameDefCommon.wbHeadPart(const aHeadPartIndexEnum: IwbEnumDef = nil; const aModel: IwbRecordMemberDef = nil; const aHeadPartsAfterSet: TwbAfterSetCallback = nil): IwbRecordMemberDef;
begin
  var wbICON: IwbRecordMemberDef := nil;

  if IsOblivion then
    wbICON := wbString(ICON, 'Icon FileName')
  else if GameMode = gmFNV then
    wbICON :=
      wbRStruct('Icon', [
        wbString(ICON, 'Large Icon FileName').SetRequired,
        wbString(MICO, 'Small Icon FileName')
      ]).SetUnordered
  else if GameMode = gmFO3 then
    wbICON :=
      wbRStruct('Icon', [
        wbString(ICON, 'Large Icon FileName'),
        wbString(MICO, 'Small Icon FileName')
      ]);

  Result :=
    wbRStructSK([0], IfThen(IsOblivion or IsFallout3, 'Part', 'Head Part'), [
      wbInteger(INDX, IfThen(IsOblivion or IsFallout3, 'Index', 'Head Part Number'), itU32, aHeadPartIndexEnum),
      IfThen(IsOblivion or IsFallout3, aModel, nil),
      IfThen(IsOblivion or IsFallout3, nil, wbFormIDCk(HEAD, 'Head', [HDPT, NULL])),
      IfThen(IsOblivion or IsFallout3, wbICON, nil)
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '[', ']')
      .SetSummaryDelimiter(' ')
      .SetAfterSet(aHeadPartsAfterSet)
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpHeadParts in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbHEDR: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(HEDR, 'Header', [
      wbFloat('Version').IncludeFlag(dfInternalEditOnly, not DefineOptions.AllowEditHEDRVersion),
      wbInteger('Number of Records', itU32),
      wbInteger('Next Object ID', itU32, wbNextObjectIDToString, wbNextObjectIDToInt)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired;
end;

function wbINOA: IwbRecordMemberDef;
begin
  Result :=
    wbArray(INOA, 'INFO Order (All previous modules)',
      wbFormIDCk('INFO', [INFO], False, cpBenign).IncludeFlag(dfUseLoadOrder)
    ).IncludeFlag(dfCollapsed)
     .IncludeFlag(dfDontSave)
     .IncludeFlag(dfDontAssign)
     .IncludeFlag(dfInternalEditOnly)
     .SetSummaryName('Infos');
end;

function wbINOM: IwbRecordMemberDef;
begin
  Result :=
    wbArray(INOM, 'INFO Order (Masters only)',
      wbFormIDCk('INFO', [INFO], False, cpBenign).IncludeFlag(dfUseLoadOrder)
    ).IncludeFlag(dfCollapsed)
     .IncludeFlag(dfDontSave)
     .IncludeFlag(dfDontAssign)
     .IncludeFlag(dfInternalEditOnly)
     .SetSummaryName('Infos');
end;

function TwbGameDefCommon.wbIdleAnimation: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Idle Animations', [
      wbInteger(IDLF, 'Flags', itU8,
        wbFlags([
        {0} 'Run In Sequence',
        {1} IsFO76('Old Pick Conditions',''),
        {2} 'Do Once',
        {3} IsFO76('Loose Only','Unknown 3'),
        {4} IsFO3('','Ignored By Sandbox'),
        {5} IsSF1('Ignore Conditions For Sandbox','Unknown 5')
        ])
      ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
      IsFO3(
        wbStruct(IDLC, '', [
          wbInteger('Animation Count', itU8, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),
          wbBelowVersion(14, wbUnused(3))
        ]),
        IsSF1(
          wbInteger(IDLC, 'Animation Count', itU32, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),
          wbInteger(IDLC, 'Animation Count', itU8,  nil, cpBenign).IncludeFlag(dfSkipImplicitEdit)
        )
      ),
      wbFloat(IDLT, 'Idle Timer Setting'),
      wbArray(IDLA, 'Animations',
        wbFormIDCk('Animation', [IDLE,NULL])
      ).SetCountPathOnValue(IsFO3('IDLC\Animation Count', 'IDLC'), False),
      IsSF1(
        nil,
        wbUnknown(IDLB)
      )
    ]).SetSummaryKey([3])
      .IncludeFlag(dfSummaryMembersNoName);
end;

function TwbGameDefCommon.wbKeywords(const aName    : string = 'Keywords';
                                     const aCounter : Boolean = True)
                                                    : IwbRecordMemberDef;
begin
  Result :=
    wbRStruct(aName, [
      IfThen(aCounter,
        wbInteger(KSIZ, 'Keyword Count', itU32, nil, cpBenign).IncludeFlag(dfSkipImplicitEdit),
        nil
      ),
      wbArrayS(KWDA, 'Keywords',
        wbFormIDCk('Keyword', [KYWD,NULL])
      ).SetCountPathOnValue(KSIZ, False)
       .SetRequired
    ]).SetSummaryKey([IfThen(aCounter, 1, 0)])
      .IncludeFlag(dfCollapsed, clpKeywords in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbLandColors: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(VCLR, 'Vertex Colors'),
      wbArray(VCLR, 'Vertex Colors',
        wbArray('Row',
          wbStruct('Column', [
            wbInteger('Red', itU8),
            wbInteger('Green', itU8),
            wbInteger('Blue', itU8)
          ]).SetToStr(wbRGBAToStr)
            .IncludeFlag(dfCollapsed, clpVec3 in DefineOptions.Collapse)
            .IncludeFlag(dfFastCompare),
        33).SetSummaryName('Columns')
           .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
           .IncludeFlag(dfFastCompare)
           .IncludeFlag(dfNoMove),
      33).SetSummaryName('Rows')
         .IncludeFlag(dfFastCompare)
         .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
         .IncludeFlag(dfNoMove));
end;

function TwbGameDefCommon.wbLandHeights: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(VHGT, 'Vertex Height Map'),
      wbStruct(VHGT, 'Vertex Height Map', [
        wbFloat('Offset').SetAfterSet(wbLandOffsetAfterSet),
        wbArray('Height Data',
          wbArray('Row',
            wbFloat('Column').SetAfterSet(wbLandHeightAfterSet),
          33).SetSummaryName('Columns')
             .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
             .IncludeFlag(dfFastCompare)
             .IncludeFlag(dfNoMove),
        33).SetSummaryName('Rows')
           .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
           .IncludeFlag(dfFastCompare)
           .IncludeFlag(dfNoMove),
        wbUnused(3)
      ]).SetCodec(wbLandHeightsCodec(33))
        .IncludeFlag(dfFastCompare));
end;

function TwbGameDefCommon.wbLandLayers: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Layers',
      wbRUnion('Layer', [
        wbRStructSK([0], 'Base Layer', [
          wbStructSK(BTXT, [1, 3], 'Base Layer', [
            wbFormIDCk('Texture', [LTEX,NULL]).SetToStr(wbLANDTextureToStr),
            wbInteger('Quadrant', itU8, wbQuadrantEnum),
            wbUnused(1),
            wbInteger('Layer', itS16)
          ]).SetSummaryKeyOnValue([1,3,0])
            .SetSummaryPrefixSuffixOnValue(0, ' with ', '')
            .SetSummaryPrefixSuffixOnValue(1, '[', ']')
            .SetSummaryPrefixSuffixOnValue(3, 'on Layer [', ']')
            .IncludeFlagOnValue(dfSummaryMembersNoName)
            .IncludeFlagOnValue(dfSummaryNoSortKey)
            .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        ]).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        wbRStructSK([0], 'Alpha Layer', [
          wbStructSK(ATXT, [1, 3], 'Alpha Layer Header', [
            wbFormIDCk('Texture', [LTEX,NULL]).SetToStr(wbLANDTextureToStr),
            wbInteger('Quadrant', itU8, wbQuadrantEnum),
            wbUnused(1),
            wbInteger('Layer', itS16)
          ]).SetSummaryKeyOnValue([1,3,0])
            .SetSummaryPrefixSuffixOnValue(0, ' with ', '')
            .SetSummaryPrefixSuffixOnValue(1, '[', ']')
            .SetSummaryPrefixSuffixOnValue(3, 'on Layer [', ']')
            .IncludeFlagOnValue(dfSummaryMembersNoName)
            .IncludeFlagOnValue(dfSummaryNoSortKey)
            .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
          IfThen(DefineOptions.SimpleRecords,
            wbByteArray(VTXT, 'Alpha Layer Data'),
            wbArrayS(VTXT, 'Alpha Layer Data',
              wbStructSK([0], 'Cell', [
                wbInteger('Position', itU16, wbVTXTPosition),
                wbUnused(2),
                wbFloat('Opacity')
              ]).SetSummaryKey([2,0])
                .SetSummaryMemberPrefixSuffix(0, ' at Position [', ']')
                .SetSummaryMemberPrefixSuffix(2, 'Opacity: [', ']')
                .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
                .IncludeFlag(dfSummaryMembersNoName)
                .IncludeFlag(dfSummaryNoSortKey)
                .IncludeFlag(dfFastCompare)
            ).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
             .IncludeFlag(dfFastCompare)
             .SetSummaryName('Points'))
        ]).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      ]));
end;

function TwbGameDefCommon.wbLandNormals: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(VNML, 'Vertex Normals', 3267, cpBenign).SetGetCP(wbLandNormalsGetCP),
      wbArray(VNML, 'Vertex Normals',
        wbArray('Row',
          wbStruct('Column', [
            wbInteger('X', itU8, nil, cpBenign).SetGetCP(wbLandNormalsGetCP),
            wbInteger('Y', itU8, nil, cpBenign).SetGetCP(wbLandNormalsGetCP),
            wbInteger('Z', itU8, nil, cpBenign).SetGetCP(wbLandNormalsGetCP)
          ]).SetSummaryKey([0, 1, 2])
            .SetSummaryMemberPrefixSuffix(0, '' + '(', '')
            .SetSummaryMemberPrefixSuffix(2, '', ')')
            .IncludeFlag(dfSummaryMembersNoName)
            .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
            .IncludeFlag(dfFastCompare),
        33).SetSummaryName('Columns')
           .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
           .IncludeFlag(dfFastCompare)
           .IncludeFlag(dfNoMove),
      33).SetSummaryName('Rows')
         .IncludeFlag(dfFastCompare)
         .IncludeFlag(dfCollapsed, clpVertices in DefineOptions.Collapse)
         .IncludeFlag(dfNoMove));
end;

function TwbGameDefCommon.wbLeveledListEntry(const aObjectName: string; const aSigs: TwbSignatures): IwbRecordMemberDef;
begin
  Result :=
    wbStructExSK(LVLO, [0, 2], [3], IsTES4('Leveled List Entry', 'Base Data'), [
      wbInteger('Level', itU16),
      wbUnused(2),
      wbFormIDCk(aObjectName, aSigs),
      wbInteger('Count', itU16).SetDefaultNativeValue(1),
      IsFO4Plus(
        wbFromVersion(69, wbInteger('Chance None', itU8)),
        wbUnused(2)),
      IsFO4Plus(
        wbUnion('Unused', wbFormVersionDecider(69), [
          wbUnused(2),
          wbUnused(1)
        ]).IncludeFlag(dfUnionStaticResolve),
        nil)
    ]).SetOptionalFrom(3)
      .SetSummaryDelimiterOnValue(' ')
      .SetSummaryKeyOnValue([0, 3, 2])
      .SetSummaryPrefixSuffixOnValue(0, '[Level: ', ']')
      .SetSummaryPrefixSuffixOnValue(3, '', ' x')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlagOnValue(dfSummaryNoSortKey)
      .IncludeFlag(dfCollapsed, clpLeveledItems in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbLGDIFilter(const aSignature: TwbSignature; const aName: string; const aRankSlotDef: IwbValueDef; const aRankSlotEnumDef: IwbEnumDef): IwbRecordMemberDef;
begin
  Result :=
    wbLGDIRankSlotArray(aSignature,
      wbStructExSK([1], [2], aName, [
        aRankSlotDef,
        wbInteger('Referenced Mod', itU32, wbLGDIFiltersToStr, wbStrToLGDIFilter),
        wbFormIDCk('Keyword', [KYWD])
      ]).SetSummaryMemberPrefixSuffix(1, '<', '>')
        .SetSummaryMemberPrefixSuffix(2, '', '')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfCollapsed, clpItems in DefineOptions.Collapse)
        .IncludeFlag(dfSummaryMembersNoName),
    True, aRankSlotEnumDef);
end;

function wbLGDIRankSlotArray(const aSignature: TwbSignature; const aName: string; const aElement: IwbValueDef; const aSorted: Boolean; const aSlotEnum: IwbEnumDef): IwbRecordMemberDef;
begin
  var lInnerArray: IwbArrayDef;
  if aSorted then
    lInnerArray := wbArrayS('', aElement)
  else
    lInnerArray := wbArray('', aElement);

  var lElementDef := lInnerArray
    .SetShouldInclude(wbLGDIRankSlotArrayShouldInclude)
    .SetSummaryName(aElement.Name + 's')
    .IncludeFlag(dfArrayCanBeEmpty);

  if not aSorted then
    lElementDef := lElementDef
      .IncludeFlag(dfNoMove)
      .IncludeFlag(dfRemoveLastOnly);

  Result :=
    wbArray(aSignature, aName, lElementDef)
      .SetCountFromEnumOnValue(aSlotEnum)
      .SetSummaryPassthroughMaxCountOnValue(5)
      .SetSummaryName('Rank Slots')
      .IncludeFlag(dfNoMove);
end;

function wbLGDIRankSlotArray(const aSignature: TwbSignature; const aElement: IwbValueDef; const aSorted: Boolean; const aSlotEnum: IwbEnumDef): IwbRecordMemberDef;
begin
  Result := wbLGDIRankSlotArray(aSignature, aElement.Name + 's', aElement, aSorted, aSlotEnum);
end;

function wbLoadScreenLocations: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Locations',
      wbStructSK(LNAM, [0, 1], 'Location', [
        wbFormIDCkNoReach('Direct', [CELL, WRLD, NULL]),
        wbStructSK([0, 1], 'Indirect', [
          wbFormIDCkNoReach('World', [WRLD, NULL]),
          wbStructSK([0,1], 'Grid', [
            wbInteger('Y', itS16),
            wbInteger('X', itS16)
          ])
        ])
      ]));
end;

function TwbGameDefCommon.wbMDOB: IwbRecordMemberDef;
begin
  if IsSkyrim then
    Result := wbFormIDCk(MDOB, 'Menu Display Object', [STAT,NULL])
  else
    Result := wbFormID(MDOB, 'Menu Display Object');
end;

function TwbGameDefCommon.wbMHDTCELL: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.SimpleRecords,
      wbByteArray(MHDT, 'Max Height Data'),
      wbStruct(MHDT, 'Max Height Data', [
        wbFloat('Offset'),
        wbArray('Max Heights',
          wbArray('Row',
            wbInteger('Column', itU8),
          IsSF1(50, 32)).IncludeFlag(dfCollapsed, clpMaxHeightData in DefineOptions.Collapse)
                        .IncludeFlag(dfNoMove)
                        .SetSummaryName('Columns'),
        IsSF1(50, 32)).IncludeFlag(dfCollapsed, clpMaxHeightData in DefineOptions.Collapse)
                      .IncludeFlag(dfNoMove)
      ]).SetSummaryKeyOnValue([0, 1])
        .IncludeFlag(dfCollapsed, clpMaxHeightData in DefineOptions.Collapse));
end;

function TwbGameDefCommon.wbMagicEffectSounds: IwbRecordMemberDef;
begin
  Result :=
    wbArrayS(SNDD, 'Sounds',
      wbStructSK([0], 'Sound', [
        wbInteger('Type', itU32,
          wbEnum([
            {0} 'Sheathe/Draw',
            {1} 'Charge',
            {2} 'Ready',
            {3} 'Release',
            {4} 'Concentration Cast Loop',
            {5} 'On Hit'
          ])),
        wbFormIDCk('Sound', [SNDR])
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '[', ']')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse));
end;

function TwbGameDefCommon.wbModelInfo(const aSignature: TwbSignature; aName: string = ''): IwbRecordMemberDef;
begin
  if gcModelTextureFileHashList in Capabilities then begin
    if aName = '' then
      aName := 'Textures';

    if not DefineOptions.DecodeTextureHashes then
      Exit(wbByteArray(aSignature, aName, 0, cpBenign).SetDontShow(wbNeverShow));

    var TextureFile := wbStruct('Texture', [
      wbInteger('File Hash (PC)', itU64, wbFileHashCallback, nil, cpBenign),
      wbInteger('File Hash (Console)', itU64, wbFileHashCallback, nil, cpBenign),
      wbInteger('Folder Hash', itU64, wbFolderHashCallback, nil, cpBenign)
    ], cpBenign).SetSummaryKey([2,0])
                .SetSummaryDelimiter('')
                .SetSummaryMemberPrefixSuffix(0, '', '')
                .SetSummaryMemberPrefixSuffix(2, '', '\')
                .IncludeFlag(dfSummaryMembersNoName)
                .IncludeFlag(dfCollapsed, clpModelInfoTexture in DefineOptions.Collapse);

    Result := wbArray(aSignature, aName, TextureFile, 0, cpBenign).IncludeFlag(dfCollapsed, clpModelInfoTextures in DefineOptions.Collapse);
  end else begin
    if aName = '' then
      aName := 'Model Information';

    if not DefineOptions.DecodeTextureHashes then
      Exit(wbByteArray(aSignature, aName, 0, cpBenign).SetDontShow(wbNeverShow));

    var CreateFileEntry := function(const aName: string): IwbValueDef begin
      Result := wbStruct(aName, [
        wbInteger('File Hash', itU32, wbFileHashCallback, nil, cpBenign),
        wbString('Extension', 4, cpBenign),
        wbInteger('Folder Hash', itU32, wbFolderHashCallback, nil, cpBenign)
      ]).SetSummaryKey([2,0,1])
        .SetSummaryDelimiter('')
        .SetSummaryMemberPrefixSuffix(0, '', '')
        .SetSummaryMemberPrefixSuffix(1, '.', '')
        .SetSummaryMemberPrefixSuffix(2, '', '\')
        .IncludeFlag(dfSummaryMembersNoName);
    end;

    var TextureFile := CreateFileEntry('Texture').IncludeFlag(dfCollapsed, clpModelInfoTexture in DefineOptions.Collapse);
    var MaterialFile := CreateFileEntry('Material').IncludeFlag(dfCollapsed, clpModelInfoMaterial in DefineOptions.Collapse);

    var NewModelInfo :=
      wbStruct('', [
        IsTES5(
          wbArray('Counters',
            wbInteger('Counter', itU32, nil, nil, cpBenign),
          -1, ['Textures', 'Addon Nodes'], cpBenign)
            .IncludeFlag(dfCollapsed, clpModelInfoHeader in DefineOptions.Collapse)
            .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove),
          wbArray('Counters',
            wbIntegeR('Counter', itU32, nil, nil, cpBenign),
          -1, ['Textures', 'Addon Nodes', 'SRGB', 'Materials'], cpBenign)
            .IncludeFlag(dfCollapsed, clpModelInfoHeader in DefineOptions.Collapse)
            .IncludeFlag(dfNotAlignable).IncludeFlag(dfNoMove)
        ),
        wbArray('Textures', TextureFile, 0, cpBenign)
          .SetCountPath('Counters\[0]', True)
          .SetSummaryPassthroughMaxLength(80)
          .SetSummaryPassthroughMaxDepth(1)
          .IncludeFlag(dfCollapsed, clpModelInfoTextures in DefineOptions.Collapse),
        wbArray('Addon Nodes',
          wbInteger('Addon Node', itU32, nil, cpBenign)
            .SetLinksToCallback(function(const aElement: IwbElement): IwbElement
            begin
              Result := nil;
              if not Assigned(aElement) then
                Exit;

              var lAddonNodeIndex := aElement.NativeValue;
              if not VarIsOrdinal(lAddonNodeIndex) then
                Exit;

              var lFile := aElement._File;
              if not Assigned(lFile) then
                Exit;

              Result := lFile.RecordFromIndexByKey[wbIdxAddonNode, lAddonNodeIndex];
            end)
           .SetToStr(wbToStringFromLinksToMainRecordName)
        ).SetCountPath('Counters\[1]', True)
         .SetSummaryPassthroughMaxLength(80)
         .SetSummaryPassthroughMaxDepth(1)
         .IncludeFlag(dfCollapsed, clpModelInfoAddons in DefineOptions.Collapse),
        IsTES5(
          nil,
          wbArray('Materials', MaterialFile, 0, cpBenign)
            .SetCountPath('Counters\[3]', True)
            .SetSummaryPassthroughMaxLength(80)
            .SetSummaryPassthroughMaxDepth(1)
            .IncludeFlag(dfCollapsed, clpModelInfoMaterials in DefineOptions.Collapse))
      ], cpBenign).SetSummaryKey([1, 2, 3])
                  .IncludeFlag(dfSummaryMembersNoName);

    Result := wbUnion(aSignature, aName, wbModelInfoDecider, [
      wbStruct('', [
        wbEmpty('Unused'),
        wbByteArray('Unused'),
        wbEmpty('Unused'),
        wbEmpty('Unused')
      ], cpIgnore),
      wbStruct('', [
        wbEmpty('Unused'),
        wbByteArray('ERROR').SetToStr(procedure(var aValue: string; aBasePtr: Pointer; aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType) begin
          if aType = ctCheck then
            aValue := 'SubRecord has invalid format for the Form Version of this record';
        end),
        wbEmpty('Unused'),
        wbEmpty('Unused')
      ], cpCritical),
      wbStruct('', [
        wbEmpty('Unused'),
        wbArray('Textures', TextureFile).IncludeFlag(dfCollapsed, clpModelInfoTextures in DefineOptions.Collapse),
        wbEmpty('Unused'),
        wbEmpty('Unused')
      ]).SetSummaryKey([1]),
      NewModelInfo
    ]).SetDontShow(wbModelInfoDontShow)
      .SetGetCP(wbModelInfoGetCP)
      .IncludeFlag(dfCollapsed, clpModelInfo in DefineOptions.Collapse);
  end;
end;

function TwbGameDefCommon.wbModelInfos(const aSignature: TwbSignature; aName: string = ''; const aDontShow  : TwbDontShowCallback = nil): IwbRecordMemberDef;
begin
  if not (gcModelTextureFileHashList in Capabilities) then
    raise Exception.Create('Not Supported');

  if aName = '' then
    aName := 'Model List Textures';

  if not DefineOptions.DecodeTextureHashes then
    Exit(wbByteArray(aSignature, aName, 0, cpIgnore).SetDontShow(wbNeverShow));

  var TextureFile := wbStruct('Texture', [
    wbInteger('File Hash (PC)', itU64, wbFileHashCallback),
    wbInteger('File Hash (Console)', itU64, wbFileHashCallback),
    wbInteger('Folder Hash', itU64, wbFolderHashCallback)
  ]).SetSummaryKey([2,0])
    .SetSummaryDelimiter('')
    .SetSummaryMemberPrefixSuffix(0, '', '')
    .SetSummaryMemberPrefixSuffix(2, '', '\')
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed, clpModelInfoTexture in DefineOptions.Collapse);

  Result :=
    wbArray(aSignature, aName,
      wbStruct('Model', [
        wbArray('Textures', TextureFile, arcU8).IncludeFlag(dfCollapsed, clpModelInfoTextures in DefineOptions.Collapse)
      ]).SetSummaryKey([0]),
    -1).SetDontShow(aDontShow)
    .IncludeFlag(dfCollapsed, clpModelInfo in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbObjectBounds: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(OBND, 'Object Bounds', [
      IfThen(IsStarfield,
        wbVec3('Min').SetPriority(cpBenign),
        wbVec3Int('Min').SetPriority(cpBenign)
      ),
      IfThen(IsStarfield,
        wbVec3('Max').SetPriority(cpBenign),
        wbVec3Int('Max').SetPriority(cpBenign)
      )
    ], cpBenign).SetSummaryKeyOnValue([0, 1])
                .SetSummaryDelimiterOnValue(', ')
                .IncludeFlagOnValue(dfSummaryMembersNoName)
                .SetRequired
                .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbOwnership(const aSkipSigs: TwbSignatures = nil): IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Ownership', [
      IsFO4Plus(
        wbStruct(XOWN, 'Owner', [
          wbFormIDCkNoReach('Owner', [FACT, NPC_]),
          wbUnused(4),
          wbInteger('No Crime', itU8, wbBoolEnum),
          wbUnused(3)
        ]).SetSummaryKeyOnValue([0]),
        wbFormIDCkNoReach(XOWN, 'Owner', [FACT, NPC_])),
      wbInteger(XRNK, 'Faction rank', itS32),
      IsTES4(
        wbFormIDCk(XGLB, 'Global', [GLOB]),
        nil)
    ], aSkipSigs)
      .SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(1, '[Rank: ', ']')
      .SetSummaryDelimiter(' ')
      .SetUnordered
      .IncludeFlag(dfCollapsed, clpOwnership in DefineOptions.Collapse)
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey);
end;

function wbQSTI: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Associated Quests',
      wbFormIDCkNoReach(QSTI, 'Associated Quest', [QUST], False, cpBenign));
end;

function wbQSTR: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Removed Quests',
      wbFormIDCkNoReach(QSTR, 'Removed Quest', [QUST], False, cpBenign));
end;

function TwbGameDefCommon.wbRagdoll: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Ragdoll Data', [
      wbArray(XRGD, 'Bones',
        wbStruct('Bone', [
          wbInteger('Bone Id', itU8),
          wbUnused(3),
          wbVec3PosRot
        ]).SetSummaryKey([0])
          .IncludeFlag(dfCollapsed, clpRagdoll in DefineOptions.Collapse)
      ).IncludeFlag(dfNotAlignable),
      IsTES4(
        nil,
        wbVec3(XRGB, 'Biped Rotation'))
    ]);
end;

function TwbGameDefCommon.wbRegionAreas: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Region Areas',
      wbRStruct('Region Area', [
        wbInteger(RPLI, 'Edge Fall-off', itU32),
        wbSubRecord(RPLD, 'Points',
          wbArray('',
            wbStruct('Point', [
              wbFloat('X'),
              wbFloat('Y')
            ]).SetSummaryKey([0, 1])
              .SetSummaryMemberPrefixSuffix(0, '(', ',')
              .SetSummaryMemberPrefixSuffix(1, '', ')')
              .SetSummaryDelimiter(' ')
              .IncludeFlag(dfSummaryMembersNoName)
              .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
          ).SetAlign(wbAlignOutline)
        ).IncludeFlag(dfSummaryNoName)
         .SetAfterLoad(wbRPLDAfterLoad),
        IfThen(IsFallout4 or IsFallout76,
          wbUnknown(ANAM),
          nil)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList));
end;

function TwbGameDefCommon.wbRegionSounds: IwbRecordMemberDef;
begin
  Result :=
    wbArrayS(IfThen(IsOblivion or IsFallout3, RDSD, RDSA), 'Sounds',
      wbStructSK([0], 'Sound', [
        IsTES4FO3(
          wbFormIDCk('Sound', [SOUN, NULL]),
          wbFormIDCk('Sound', [SNDR, NULL])),
        wbInteger('Flags', itU32,
          wbFlags([
          {0} 'Pleasant',
          {1} 'Cloudy',
          {2} 'Rainy',
          {3} 'Snowy'
          ])
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        IsTES4FO3(
          wbInteger('Chance', itU32, wbScaledInt4ToStr, wbScaledInt4ToInt),
          wbFloat('Chance'))
      ]).SetSummaryKey([0, 2, 1])
        .SetSummaryMemberPrefixSuffix(2, '(chance ', ')')
        .SetSummaryMemberPrefixSuffix(1, '{', '}')
        .SetSummaryDelimiter(' ')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)).SetDontShow(wbREGNSoundDontShow)
         .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse);
end;

function wbSeasons: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(PFPC, 'Seasonal ingredient production', [
      wbInteger('Spring', itU8),
      wbInteger('Summer ', itU8),
      wbInteger('Fall', itU8),
      wbInteger('Winter', itU8)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .SetSummaryPrefixSuffixOnValue(1, 'Summer ', '')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired;
end;

function wbSoundDescriptorSounds: IwbRecordMemberDef;
begin
  Result := wbRArray('Sounds', wbString(ANAM, 'Sound'));
end;

function TwbGameDefCommon.wbSoundTypeSounds: IwbRecordMemberDef;
begin
  Result :=
    wbRArrayS('Sounds',
      wbRStructSK([0], 'Sound', [
        IsTES5(
          wbFormIDCk(CSDI, 'Sound', [SNDR, NULL]),
          wbFormIDCk(CSDI, 'Sound', [SOUN, NULL])
        ).SetRequired,
        wbInteger(CSDC, 'Sound Chance', itU8).SetRequired
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(1, '{Chance: ', '}')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfSummaryNoSortKey)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse)
    ).SetRequired;
end;

function TwbGameDefCommon.wbStaticPartPlacements: IwbRecordMemberDef;
begin
  Result :=
    wbArrayS(DATA, 'Placements',
      wbStruct('Placement', [
        wbVec3Pos,
        wbVec3Rot,
        wbFloat('Scale')
      ]).SetSummaryKey([0, 1, 2])
        .SetSummaryMemberPrefixSuffix(2, 'Scale: ', '')
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
    ).SetRequired;
end;

function TwbGameDefCommon.wbTexturedModel(const aSubRecordName     : string;
                                          const aSignatures        : TwbSignatures;
                                          const aTextureSubRecords : array of IwbRecordMemberDef)
                                                                   : IwbRecordMemberDef;
begin
  var lMembers : array of IwbRecordMemberDef;
  SetLength(lMembers,
    Length(aTextureSubRecords) +
    1 +
    IsTES4(1, 0) +
    IsSF1(0, 1)
  );

  lMembers[0] := wbString(aSignatures[0], 'Model Filename');
  if IsOblivion then begin
    lMembers[1] := wbFloat(aSignatures[1], 'Bound Radius', cpBenign);
    lMembers[2] := wbModelInfo(aSignatures[2]);
  end else if not IsStarfield then
    lMembers[1] := wbModelInfo(aSignatures[1]);

  for var I := Low(aTextureSubRecords) to High(aTextureSubRecords) do
    lMembers[Length(lMembers) - Length(aTextureSubRecords) + I] := aTextureSubRecords[I];

  Result :=
    wbRStruct(aSubRecordName, lMembers)
      .SetSummaryKey([0])
      .SetUnordered
      .IncludeFlag(dfAllowAnyMember)
      .IncludeFlag(dfCollapsed, clpModels in DefineOptions.Collapse)
      .IncludeFlag(dfStructFirstNotRequired)
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfSummaryNoSortKey);
end;

function TwbGameDefCommon.wbTimeInterpolators(const aSignature: TwbSignature; const aName: string): IwbRecordMemberDef;
begin
  Result :=
    wbArray(aSignature, aName, wbTimeInterpolator)
      .SetSummaryPassthroughMaxCountOnValue(10)
      .SetSummaryPassthroughMaxLengthOnValue(100)
      .SetRequired
      .IncludeFlag(dfCollapsed, clpTimeInterpolators in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbTimeInterpolatorsMultAdd(const aSignatureMult : TwbSignature;
                                                     const aSignatureAdd  : TwbSignature;
                                                     const aName          : string)
                                                                          : IwbRecordMemberDef;
begin
  var sMult := 'Mult';
  var sAdd := 'Add';
  if SameText(aName, 'Unused') then begin
    sMult := aName;
    sAdd := aName;
  end;

  Result :=
    wbRStruct(aName, [
      wbTimeInterpolators(aSignatureMult, sMult),
      wbTimeInterpolators(aSignatureAdd, sAdd)
    ]).SetSummaryKey([0, 1])
      .SetRequired
      .IncludeFlag(dfCollapsed, clpTimeInterpolatorsMultAdd in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbWeatherCloudAlphas: IwbRecordMemberDef;
begin
  Result :=
    wbArray(JNAM, 'Cloud Alphas',
      wbStruct('Layer', [
        wbFloat('Sunrise')
          .SetDefaultNativeValue(1.0)
          .IncludeFlag(dfSummaryNoName),
        wbFloat('Day')
          .SetDefaultNativeValue(1.0)
          .IncludeFlag(dfSummaryNoName),
        wbFloat('Sunset')
          .SetDefaultNativeValue(1.0)
          .IncludeFlag(dfSummaryNoName),
        wbFloat('Night')
          .SetDefaultNativeValue(1.0)
          .IncludeFlag(dfSummaryNoName),
        IsFO4Plus(
          wbFromVersion(111, wbFloat('Early Sunrise')
            .SetDefaultNativeValue(1.0)
            .IncludeFlag(dfSummaryNoName)),
          nil),
        IsFO4Plus(
          wbFromVersion(111, wbFloat('Late Sunrise')
            .SetDefaultNativeValue(1.0)
            .IncludeFlag(dfSummaryNoName)),
          nil),
        IsFO4Plus(
          wbFromVersion(111, wbFloat('Early Sunset')
            .SetDefaultNativeValue(1.0)
            .IncludeFlag(dfSummaryNoName)),
          nil),
        IsFO4Plus(
          wbFromVersion(111, wbFloat('Late Sunset')
            .SetDefaultNativeValue(1.0)
            .IncludeFlag(dfSummaryNoName)),
          nil)
      ]).SetSummaryKey([0,1,2,3,4,5,6,7])
        .IncludeFlag(dfCollapsed, clpWeatherCloudAlphas in DefineOptions.Collapse),
    32).IncludeFlag(dfNotAlignable)
       .SetRequired;
end;

function TwbGameDefCommon.wbWeatherCloudColors: IwbRecordMemberDef;
begin
  Result :=
    wbArray(PNAM, 'Cloud Colors',
      wbWeatherTimeOfDay('Layer'),
    [], wbWeatherCloudColorsCounter)
      .IncludeFlagOnValue(dfArrayStaticSize)
      .IncludeFlagOnValue(dfFastAssign)
      .IncludeFlagOnValue(dfNotAlignable)
      .SetRequired.IncludeFlag(dfNoMove);
end;

function TwbGameDefCommon.wbWeatherCloudSpeed: IwbRecordMemberDef;
begin
  Result :=
    IfThen(IsFallout3,
	    wbArray(ONAM, 'Cloud Speeds',
		    wbInteger('Layer', itU8),
      4)
      .IncludeFlag(dfCollapsed, clpWeatherCloudSpeed in DefineOptions.Collapse),
	    wbRStruct('Cloud Speeds', [
	      wbArray(RNAM, 'Y Speeds',
		      wbInteger('Layer', itU8, wbWeatherCloudSpeedToStr, wbWeatherCloudSpeedToInt).SetDefaultEditValue('0'),
		    32).IncludeFlag(dfNotAlignable)
           .IncludeFlag(dfCollapsed, clpWeatherCloudSpeed in DefineOptions.Collapse),
		    wbArray(QNAM, 'X Speeds',
		      wbInteger('Layer', itU8, wbWeatherCloudSpeedToStr, wbWeatherCloudSpeedToInt).SetDefaultEditValue('0'),
	    	32).IncludeFlag(dfNotAlignable)
           .IncludeFlag(dfCollapsed, clpWeatherCloudSpeed in DefineOptions.Collapse)
           .SetRequired
	    ])).SetRequired;
end;

function TwbGameDefCommon.wbWeatherCloudTextures: IwbRecordMemberDef;
begin
  Result :=
    IfThen(IsFallout3,
      wbRStruct('Cloud Textures', [
        wbString(DNAM, 'Layer #0'),
        wbString(CNAM, 'Layer #1'),
        wbString(ANAM, 'Layer #2'),
        IsFO3(
          wbString(BNAM, 'Layer #3').SetDefaultEditValue('Sky\WastelandCloudCloudyLower01.dds'),
          wbString(BNAM, 'Layer #3').SetDefaultEditValue('Sky\Alpha.dds')
        ).SetRequired
      ]).SetSummaryKey([0, 1, 2, 3])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfAllowAnyMember)
        .IncludeFlag(dfCollapsed, clpWeatherCloudTextures in DefineOptions.Collapse)
        .IncludeFlag(dfStructFirstNotRequired)
        .SetRequired,
      wbRStruct('Cloud Textures', [
        wbString(_30_0TX, 'Layer #0'),
        wbString(_31_0TX, 'Layer #1'),
        wbString(_32_0TX, 'Layer #2'),
        wbString(_33_0TX, 'Layer #3'),
        wbString(_34_0TX, 'Layer #4'),
        wbString(_35_0TX, 'Layer #5'),
        wbString(_36_0TX, 'Layer #6'),
        wbString(_37_0TX, 'Layer #7'),
        wbString(_38_0TX, 'Layer #8'),
        wbString(_39_0TX, 'Layer #9'),
        wbString(_3A_0TX, 'Layer #10'),
        wbString(_3B_0TX, 'Layer #11'),
        wbString(_3C_0TX, 'Layer #12'),
        wbString(_3D_0TX, 'Layer #13'),
        wbString(_3E_0TX, 'Layer #14'),
        wbString(_3F_0TX, 'Layer #15'),
        wbString(_40_0TX, 'Layer #16'),
        wbString(A0TX, 'Layer #17'),
        wbString(B0TX, 'Layer #18'),
        wbString(C0TX, 'Layer #19'),
        wbString(D0TX, 'Layer #20'),
        wbString(E0TX, 'Layer #21'),
        wbString(F0TX, 'Layer #22'),
        wbString(G0TX, 'Layer #23'),
        wbString(H0TX, 'Layer #24'),
        wbString(I0TX, 'Layer #25'),
        wbString(J0TX, 'Layer #26'),
        wbString(K0TX, 'Layer #27'),
        wbString(L0TX, 'Layer #28'),
        wbString(M0TX, 'Layer #29'),
        wbString(N0TX, 'Layer #30'),
        wbString(O0TX, 'Layer #31')
      ]).SetSummaryKey([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfAllowAnyMember)
        .IncludeFlag(dfCollapsed, clpWeatherCloudTextures in DefineOptions.Collapse)
        .IncludeFlag(dfStructFirstNotRequired));
end;

function TwbGameDefCommon.wbWeatherColors: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(NAM0, 'Weather Colors', [
      wbWeatherTimeOfDay('Sky-Upper'),
      IfThen(not (gcWeatherExtendedColors in Capabilities),
        wbWeatherTimeOfDay('Fog'),
        wbWeatherTimeOfDay('Fog Near')),
      IsTES4(
        wbWeatherTimeOfDay('Clouds-Lower'),
        wbWeatherTimeOfDay('Unused')),
      wbWeatherTimeOfDay('Ambient'),
      wbWeatherTimeOfDay('Sunlight'),
      wbWeatherTimeOfDay('Sun'),
      wbWeatherTimeOfDay('Stars'),
      wbWeatherTimeOfDay('Sky-Lower'),
      wbWeatherTimeOfDay('Horizon'),
      IsTES4(
        wbWeatherTimeOfDay('Clouds-Upper'),
        IsFO3(
          wbWeatherTimeOfDay('Clouds (Unused)'),
          wbWeatherTimeOfDay('Effect Lighting'))),
      IfThen(gcWeatherExtendedColors in Capabilities,
        wbFromVersion(31, wbWeatherTimeOfDay('Cloud LOD Diffuse')),
        nil),
      IfThen(gcWeatherExtendedColors in Capabilities,
        wbFromVersion(31, wbWeatherTimeOfDay('Cloud LOD Ambient')),
        nil),
      IfThen(gcWeatherExtendedColors in Capabilities,
        wbFromVersion(31, wbWeatherTimeOfDay('Fog Far')),
        nil),
      IfThen(gcWeatherExtendedColors in Capabilities,
        wbFromVersion(35, wbWeatherTimeOfDay('Sky Statics')),
        nil),
      IfThen(gcWeatherExtendedColors in Capabilities,
        wbFromVersion(37, wbWeatherTimeOfDay('Water Multiplier')),
        nil),
      IfThen(gcWeatherExtendedColors in Capabilities,
        wbFromVersion(37, wbWeatherTimeOfDay('Sun Glare')),
        nil),
      IfThen(gcWeatherExtendedColors in Capabilities,
        wbFromVersion(37, wbWeatherTimeOfDay('Moon Glare')),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbWeatherTimeOfDay('Fog Near High')),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbWeatherTimeOfDay('Fog Far High')),
        nil)
    ]).SetRequired
      .IncludeFlag(dfFastAssign, IsFalloutNV);
end;

function TwbGameDefCommon.wbWeatherDirectionalLighting: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Directional Ambient Lighting Colors', [
      wbAmbientColors(DALC, 'Sunrise').SetRequired,
      wbAmbientColors(DALC, 'Day').SetRequired,
      wbAmbientColors(DALC, 'Sunset').SetRequired,
      wbAmbientColors(DALC, 'Night').SetRequired,
      IsFO4Plus(
        wbFromVersion(111, DALC, wbAmbientColors('Early Sunrise')).SetRequired,
        nil),
      IsFO4Plus(
        wbFromVersion(111, DALC, wbAmbientColors('Late Sunrise')).SetRequired,
        nil),
      IsFO4Plus(
        wbFromVersion(111, DALC, wbAmbientColors('Early Sunset')).SetRequired,
        nil),
      IsFO4Plus(
        wbFromVersion(111, DALC, wbAmbientColors('Late Sunset')).SetRequired,
        nil)
    ]).SetRequired;
end;

function TwbGameDefCommon.wbWeatherDisabledLayers: IwbRecordMemberDef;
begin
  Result :=
    wbInteger(NAM1, 'Disabled Cloud Layers', itU32,
      wbFlags([
        '0','1','2','3','4','5','6','7','8','9','10','11',
        '12','13','14','15','16','17','18','19','20','21',
        '22','23','24','25','26','27','28','29','30','31'
      ])).SetDefaultNativeValue(IsTES5(0, 4294967295))
         .IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse)
         .SetRequired;
end;

function TwbGameDefCommon.wbWeatherFogDistance: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(FNAM, 'Fog Distance', [
      wbFloat('Day - Near'),
      wbFloat('Day - Far'),
      wbFloat('Night - Near'),
      wbFloat('Night - Far'),
      IfThen((gcWeatherFogPower in Capabilities),
        wbFloat('Day - Power').SetDefaultNativeValue(1),
        nil),
      IfThen((gcWeatherFogPower in Capabilities),
        wbFloat('Night - Power').SetDefaultNativeValue(1),
        nil),
      IfThen(gcWeatherFogMax in Capabilities,
        wbFloat('Day - Max').SetDefaultNativeValue(1),
        nil),
      IfThen(gcWeatherFogMax in Capabilities,
        wbFloat('Night - Max').SetDefaultNativeValue(1),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbFloat('Day - Near Height Mid')),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbFloat('Day - Near Height Range').SetDefaultNativeValue(10000)),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbFloat('Night - Near Height Mid')),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbFloat('Night - Near Height Range').SetDefaultNativeValue(10000)),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbFloat('Day - High Density Scale').SetDefaultNativeValue(1)),
        nil),
      IsFO4Plus(
        wbFromVersion(119, wbFloat('Night - High Density Scale').SetDefaultNativeValue(1)),
        nil),
      IsFO4Plus(
        wbFromVersion(120, wbFloat('Day - Far Height Mid')),
        nil),
      IsFO4Plus(
        wbFromVersion(120, wbFloat('Day - Far Height Range')),
        nil),
      IsFO4Plus(
        wbFromVersion(120, wbFloat('Night - Far Height Mid')),
        nil),
      IsFO4Plus(
        wbFromVersion(120, wbFloat('Night - Far Height Range')),
        nil)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired;
end;

function wbWeatherGodRays: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(WGDR, 'God Rays', [
      wbFormIDCK('Sunrise', [GDRY, NULL]),
      wbFormIDCK('Day', [GDRY, NULL]),
      wbFormIDCK('Sunset', [GDRY, NULL]),
      wbFormIDCK('Night', [GDRY, NULL]),
      wbFormIDCK('Early Sunrise', [GDRY, NULL]),
      wbFormIDCK('Late Sunrise', [GDRY, NULL]),
      wbFormIDCK('Early Sunset', [GDRY, NULL]),
      wbFormIDCK('Late Sunset', [GDRY, NULL])
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList);
end;

function TwbGameDefCommon.wbWeatherImageSpaces: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(IMSP, 'Image Spaces', [
      wbFormIDCK('Sunrise', [IMGS, NULL]).SetDefaultNativeValue(359),
      wbFormIDCK('Day', [IMGS, NULL]).SetDefaultNativeValue(359),
      wbFormIDCK('Sunset', [IMGS, NULL]).SetDefaultNativeValue(359),
      wbFormIDCK('Night', [IMGS, NULL]).SetDefaultNativeValue(359),
      IsFO4Plus(
        wbFromVersion(111, wbFormIDCK('Early Sunrise', [IMGS, NULL]).SetDefaultNativeValue(359)),
        nil),
      IsFO4Plus(
        wbFromVersion(111, wbFormIDCK('Late Sunrise', [IMGS, NULL]).SetDefaultNativeValue(359)),
        nil),
      IsFO4Plus(
        wbFromVersion(111, wbFormIDCK('Early Sunset', [IMGS, NULL]).SetDefaultNativeValue(359)),
        nil),
      IsFO4Plus(
        wbFromVersion(111, wbFormIDCK('Late Sunset', [IMGS, NULL]).SetDefaultNativeValue(359)),
        nil)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired;
end;

function TwbGameDefCommon.wbWeatherLightningColor: IwbValueDef;
begin
  Result :=
    wbStruct('Lightning Color', [
      wbInteger('Red', itU8),
      wbInteger('Green', itU8),
      wbInteger('Blue', itU8)
    ]).SetToStr(wbRGBAToStr)
      .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbWeatherMagic: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(UNAM, 'Magic', [
      wbStruct('Lighting Strike', [
        wbFormIDCk('Spell', [SPEL, NULL]),
        wbFloat('Threshold')
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbStruct('Weather Activate', [
        wbFormIDCk('Spell', [SPEL, NULL]),
        wbFromVersion(130, wbFloat('Threshold'))
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbFromVersion(130, wbUnused(8))
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(0, 'Lighting Strike (', ')')
      .SetSummaryPrefixSuffixOnValue(1, 'Weather Activate (', ')')
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .SetRequired;
end;

function TwbGameDefCommon.wbWeatherSounds: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Sounds',
      wbStruct(SNAM, 'Sound', [
        IsTES4FO3(
          wbFormIDCk('Sound', [SOUN, NULL]),
          IsTES5(
            wbUnion('Sound', wbFormVersionDecider(37), [
              wbFormIDCk('Sound', [SOUN, NULL]),
              wbFormIDCk('Sound', [SNDR, NULL])
            ]).IncludeFlag(dfUnionStaticResolve),
            wbFormIDCk('Sound', [SNDR, NULL]))),
        wbInteger('Type', itU32,
          wbEnum([
            {0} 'Default',
            {1} 'Precipitation',
            {2} 'Wind',
            {3} 'Thunder'
          ]))
      ]).SetSummaryKeyOnValue([1, 0])
        .SetSummaryPrefixSuffixOnValue(1, '[', ']')
        .SetSummaryDelimiterOnValue(' ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed, clpSounds in DefineOptions.Collapse));
end;

function TwbGameDefCommon.wbWeatherVolumetricLighting: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(HNAM, 'Volumetric Lighting', [
      wbFormIDCK('Sunrise', [VOLI, NULL]),
      wbFormIDCK('Day', [VOLI, NULL]),
      wbFormIDCK('Sunset', [VOLI, NULL]),
      wbFormIDCK('Night', [VOLI, NULL]),
      IsFO4Plus(
        wbFormIDCK('Early Sunrise', [VOLI, NULL]),
        nil),
      IsFO4Plus(
        wbFormIDCK('Late Sunrise', [VOLI, NULL]),
        nil),
      IsFO4Plus(
        wbFormIDCK('Early Sunset', [VOLI, NULL]),
        nil),
      IsFO4Plus(
        wbFormIDCK('Late Sunset', [VOLI, NULL]),
        nil)
    ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7])
      .IncludeFlagOnValue(dfSummaryMembersAsList);
end;

function TwbGameDefCommon.wbWorldCellSizeData: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.HideLargeSubrecords,
      wbByteArray(CLSZ, 'Cell Sizes', 0, cpIgnore)
        .SetDontShow(wbNeverShow)
        .IncludeFlag(dfInternalEditOnly)
        .IncludeFlag(dfKeepInPartialForm)
        .IncludeFlag(dfNoCopyAsOverride),
      wbArray(CLSZ, 'Cell Sizes',
        wbArray('Row',
          wbInteger('Cell', itU32, nil, cpIgnore),
          wbWorldColumnsCounter
        ).SetSummaryName('Cells')
         .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
         .IncludeFlag(dfNotAlignable)
      ).SetDontShow(wbNeverShow)
       .SetSummaryName('Rows')
       .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
       .IncludeFlag(dfFastAssign)
       .IncludeFlag(dfInternalEditOnly)
       .IncludeFlag(dfKeepInPartialForm)
       .IncludeFlag(dfNoCopyAsOverride)
       .IncludeFlag(dfNotAlignable));
end;

function TwbGameDefCommon.wbWorldFixedCenter: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(WCTR, 'Fixed Dimensions Center Cell', [
      wbInteger('X', itS16),
      wbInteger('Y', itS16)
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(0, '(X: ', ', ')
      .SetSummaryPrefixSuffixOnValue(1, 'Y: ', ')')
      .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbWorldLODData: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('LOD Data', [
      wbFormIDCk(NAM3, 'LOD Water', [WATR]).SetDefaultNativeValue(24),
      wbFloat(NAM4, 'LOD Water Height').SetRequired
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetIsRemovable(wbWorldLODDataIsRemovable);
end;

function TwbGameDefCommon.wbWorldLandData: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(DNAM, 'Land Data', [
      wbFloat('Default Land Height').SetDefaultNativeValue(-2048),
      wbFloat('Default Water Height').SetDefaultNativeValue(IsSF1(-200, 0))
    ]).SetSummaryKeyOnValue([0, 1])
      .SetSummaryPrefixSuffixOnValue(0, 'Land: ', '')
      .SetSummaryPrefixSuffixOnValue(1, 'Water: ', '')
      .SetSummaryDelimiterOnValue(', ')
      .SetIsRemovable(wbWorldLandDataIsRemovable)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbWorldLargeRefs: IwbRecordMemberDef;
begin
  Result :=
    wbRArray('Large References',
      wbStruct(RNAM, 'Cell', [
        wbInteger('Y', itS16, nil, cpIgnore),
        wbInteger('X', itS16, nil, cpIgnore),
        wbArray('References',
          wbStruct('Reference', [
            wbFormIDCk('Ref', [REFR], False, cpIgnore),
            wbInteger('Y', itS16, nil, cpIgnore),
            wbInteger('X', itS16, nil, cpIgnore)
          ]).SetSummaryKey([0])
            .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse),
        -1).IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
           .IncludeFlag(dfNotAlignable)
      ]).SetSummaryKeyOnValue([1,0])
        .SetSummaryPrefixSuffixOnValue(0, 'Y: ', '')
        .SetSummaryPrefixSuffixOnValue(1, 'X: ', '')
        .SetSummaryDelimiterOnValue(', ')
        .SetAfterLoad(wbLargeRefsRNAMAfterLoad)
        .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
    ).SetAfterLoad(wbLargeRefsAfterLoad)
     .SetDontShow(wbNeverShow)
     .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
     .IncludeFlag(dfFastAssign)
     .IncludeFlag(dfNoCopyAsOverride)
     .IncludeFlag(dfNotAlignable);
end;

function TwbGameDefCommon.wbWorldLevelData: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('World Default Level Data', [
      wbStruct(WLEV, 'Dimension', [
        wbStruct('NW Cell', [
          wbInteger('X', itS8),
          wbInteger('Y', itS8)
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, '(X: ', '')
          .SetSummaryMemberPrefixSuffix(1, 'Y: ', ')')
          .SetSummaryDelimiter(', '),
        wbStruct('Size', [
          wbInteger('Width', itU8),
          wbInteger('Height', itU8)
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, 'Width: ', '')
          .SetSummaryMemberPrefixSuffix(1, 'Height: ', '')
          .SetSummaryDelimiter(', ')
      ]).SetSummaryKeyOnValue([0, 1])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
      wbByteArray(WLEV, 'Cell Data')
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName);
end;

function TwbGameDefCommon.wbWorldMapData: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(MNAM, 'World Map Data', [
      wbStruct('Usable Dimensions', [
        wbInteger('X', itS32),
        wbInteger('Y', itS32)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '(X: ', '')
        .SetSummaryMemberPrefixSuffix(1, 'Y: ', ')')
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse),
      wbStruct('Cell Coordinates', [
        wbStruct('NW Cell', [
          wbInteger('X', itS16),
          wbInteger('Y', itS16)
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, '(X: ', '')
          .SetSummaryMemberPrefixSuffix(1, 'Y: ', ')')
          .SetSummaryDelimiter(', ')
          .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse),
        wbStruct('SE Cell', [
          wbInteger('X', itS16),
          wbInteger('Y', itS16)
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, '(X: ', '')
          .SetSummaryMemberPrefixSuffix(1, 'Y: ', ')')
          .SetSummaryDelimiter(', ')
          .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '[NW', '')
        .SetSummaryMemberPrefixSuffix(1, 'SE', ']')
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse),
      IsTES5(
        wbStruct('Camera Data', [
          wbFloat('Min Height').SetDefaultNativeValue(50000),
          wbFloat('Max Height').SetDefaultNativeValue(80000),
          wbFloat('Initial Pitch').SetDefaultNativeValue(50)
        ]).SetSummaryKey([0, 1, 2])
          .SetSummaryMemberPrefixSuffix(0, '(Min Height ', '')
          .SetSummaryMemberPrefixSuffix(2, 'Initial Pitch ', ')')
          .IncludeFlag(dfSummaryMembersAsList)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse),
        nil)
    ]).SetSummaryKeyOnValue([0, 1, 2])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetIsRemovable(wbWorldMapDataIsRemovable);
end;

function TwbGameDefCommon.wbWorldMapOffset: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(ONAM, 'World Map Offset Data', [
      wbFloat('World Map Scale').SetDefaultNativeValue(1),
      IsSF1(
        wbFloat('Cell X Offset', cpNormal, True, 0.01),
        wbFloat('Cell X Offset')),
      IsSF1(
        wbFloat('Cell Y Offset', cpNormal, True, 0.01),
        wbFloat('Cell Y Offset')),
      IsFO3(
        nil,
        IsSF1(
          wbFloat('Cell Z Offset', cpNormal, True, 0.01),
          wbFloat('Cell Z Offset')))
    ]).SetSummaryKeyOnValue([0, 1, 2, 3])
      .IncludeFlagOnValue(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .SetRequired;
end;

function TwbGameDefCommon.wbWorldMaxHeight: IwbRecordMemberDef;
begin
  Result :=
    wbStruct(MHDT, 'Max Height Data', [
      wbStruct('Dimensions', [
        wbStruct('Min', [
          wbInteger('X', itS16, nil, nil, cpBenign),
          wbInteger('Y', itS16, nil, nil, cpBenign)
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, 'Min(', '')
          .SetSummaryMemberPrefixSuffix(1, '', ')')
          .SetSummaryDelimiter(', ')
          .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse),
        wbStruct('Max', [
          wbInteger('X', itS16, nil, nil, cpBenign),
          wbInteger('Y', itS16, nil, nil, cpBenign)
        ]).SetSummaryKey([0, 1])
          .SetSummaryMemberPrefixSuffix(0, 'Max(', '')
          .SetSummaryMemberPrefixSuffix(1, '', ')')
          .SetSummaryDelimiter(', ')
          .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
      ]).SetSummaryKey([0, 1])
        .SetSummaryMemberPrefixSuffix(0, '[', '')
        .SetSummaryMemberPrefixSuffix(1, '', ']')
        .SetSummaryDelimiter(', ')
        .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse),
      IfThen(DefineOptions.HideLargeSubrecords,
        wbByteArray('Cell Heights', 0, cpBenign),
        wbArray('Cell Heights',
          wbArray('Row',
            wbStruct('Cell', [
              wbInteger('Bottom Left', itU8, nil, nil, cpBenign),
              wbInteger('Bottom Right', itU8, nil, nil, cpBenign),
              wbInteger('Top Left', itU8, nil, nil, cpBenign),
              wbInteger('Top Right', itU8, nil, nil, cpBenign)
            ]).SetSummaryKey([0, 1, 2, 3])
              .SetSummaryMemberPrefixSuffix(0, 'BL: ','')
              .SetSummaryMemberPrefixSuffix(1, 'BR: ','')
              .SetSummaryMemberPrefixSuffix(2, 'TL: ','')
              .SetSummaryMemberPrefixSuffix(3, 'TR: ','')
              .SetSummaryDelimiter(', ')
              .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse),
          wbMHDTColumnsCounter)
            .SetSummaryName('Columns')
            .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
            .IncludeFlag(dfNotAlignable)
            .IncludeFlag(dfNoMove)
        ).SetSummaryName('Rows')
         .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
         .IncludeFlag(dfNotAlignable)
         .IncludeFlag(dfNoMove))
    ]).SetSummaryKeyOnValue([0])
      .SetSummaryDelimiterOnValue(' ')
      .IncludeFlagOnValue(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
      .IncludeFlag(dfFastAssign)
      .IncludeFlag(dfNoCopyAsOverride, not IsFallout4);
end;

function TwbGameDefCommon.wbWorldObjectBounds: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Worldspace Bounds', [
      wbStruct(NAM0, 'Min', [
        IsSF1(
          wbFloat('X', cpNormal, True, 1/100).SetDefaultNativeValue(1073741824),
          wbFloat('X', cpNormal, True, 1/4096).SetDefaultEditValue('Default')),
        IsSF1(
          wbFloat('Y', cpNormal, True, 1/100).SetDefaultNativeValue(1073741824),
          wbFloat('Y', cpNormal, True, 1/4096).SetDefaultEditValue('Default'))
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(0, '(X: ', '')
        .SetSummaryPrefixSuffixOnValue(1, 'Y: ', ')')
        .SetSummaryDelimiterOnValue(', ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .SetRequired
        .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse),
      wbStruct(NAM9, 'Max', [
        IsSF1(
          wbFloat('X', cpNormal, True, 1/100).SetDefaultNativeValue(-1073741824),
          wbFloat('X', cpNormal, True, 1/4096).SetDefaultEditValue('Min')),
        IsSF1(
          wbFloat('Y', cpNormal, True, 1/100).SetDefaultNativeValue(-1073741824),
          wbFloat('Y', cpNormal, True, 1/4096).SetDefaultEditValue('Min'))
      ]).SetSummaryKeyOnValue([0, 1])
        .SetSummaryPrefixSuffixOnValue(0, '(X: ', '')
        .SetSummaryPrefixSuffixOnValue(1, 'Y: ', ')')
        .SetSummaryDelimiterOnValue(', ')
        .IncludeFlagOnValue(dfSummaryMembersNoName)
        .SetRequired
        .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
    ]).SetSummaryKey([0, 1])
      .SetSummaryMemberPrefixSuffix(0, '[Min', '')
      .SetSummaryMemberPrefixSuffix(1, 'Max', ']')
      .SetSummaryDelimiter(', ')
      .SetRequired
      .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
      .IncludeFlag(dfKeepInPartialForm);
end;

function TwbGameDefCommon.wbWorldOffsetData: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.HideLargeSubrecords,
      wbByteArray(OFST, 'Offsets', 0, cpIgnore)
        .SetDontShow(wbNeverShow)
        .IncludeFlag(dfInternalEditOnly)
        .IncludeFlag(dfKeepInPartialForm)
        .IncludeFlag(dfNoCopyAsOverride),
      wbArray(OFST, 'Offsets',
        wbArray('Row',
          wbInteger('Cell', itU32, nil, cpIgnore),
          wbWorldColumnsCounter
        ).SetSummaryName('Cells')
         .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
         .IncludeFlag(dfNotAlignable)
      ).SetDontShow(wbNeverShow)
       .SetSummaryName('Rows')
       .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
       .IncludeFlag(dfFastAssign)
       .IncludeFlag(dfInternalEditOnly)
       .IncludeFlag(dfKeepInPartialForm)
       .IncludeFlag(dfNoCopyAsOverride)
       .IncludeFlag(dfNotAlignable));
end;

function TwbGameDefCommon.wbWorldRegionEditorMap: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Region Editor Map', [
      wbString(NAM5, 'Texture'),
      wbStruct(NAM6, 'Bounds', [
        wbInteger('NW Cell X', itS16),
        wbInteger('SE Cell Y', itS16),
        wbInteger('SE Cell X', itS16),
        wbInteger('NW Cell Y', itS16)
      ]).SetSummaryKeyOnValue([0,1,2,3])
        .SetSummaryPrefixSuffixOnValue(0, '[NW(X: ', ',')
        .SetSummaryPrefixSuffixOnValue(1, 'Y: ', '),')
        .SetSummaryPrefixSuffixOnValue(2, 'SE(X: ', ',')
        .SetSummaryPrefixSuffixOnValue(3, 'Y: ', ')]')
        .IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
    ]).SetSummaryKey([0, 1])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbWorldSwapsImpactData: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Swaps Impact Data', [
      wbRArrayS('Impact Data',
        wbStructExSK(IMPS, [0, 1], [2], 'Impact Swap Data', [
          wbInteger('Material Type', itU32, wbWorldImpactMaterialEnum),
          wbFormIDCkNoReach('Original Data', [IPCT]),
          wbFormIDCk('New Data', [IPCT, NULL])
        ]).SetSummaryKeyOnValue([0, 1, 2])
          .SetSummaryPrefixSuffixOnValue(0, '', ':')
          .SetSummaryPrefixSuffixOnValue(2, '-> ', '')
          .SetSummaryDelimiterOnValue(' ')
          .IncludeFlagOnValue(dfSummaryMembersNoName)
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)).IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse).SetSummaryName('Impact Swaps'),
      wbStruct(IMPF, 'Footstep Materials', [
        wbString('ConcSolid', 30),
        wbString('ConcBroken', 30),
        wbString('MetalSolid', 30),
        wbString('MetalHollow', 30),
        wbString('MetalSheet', 30),
        wbString('Wood', 30),
        wbString('Sand', 30),
        wbString('Dirt', 30),
        wbString('Grass', 30),
        wbString('Water', 30)
      ]).SetSummaryKeyOnValue([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
        .IncludeFlagOnValue(dfSummaryMembersAsList)
        .SetRequired
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersAsList)
      .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse);
end;

function TwbGameDefCommon.wbWorldVisibleCellsData: IwbRecordMemberDef;
begin
  Result :=
    IfThen(DefineOptions.HideLargeSubrecords,
      wbByteArray(VISI, 'Visible Cells', 0, cpIgnore).SetDontShow(wbNeverShow),
      wbStruct(VISI, 'Visible Cells', [
        wbArray('Row',
          wbArray('Column',
            wbFormIDCK('Cell', [CELL, NULL], false, cpIgnore),
          wbWorldColumnsCounter)
            .SetSummaryName('Cells')
            .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
            .IncludeFlag(dfNotAlignable),
        wbWorldRowsCounter)
          .SetSummaryName('Columns')
          .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
          .IncludeFlag(dfNotAlignable),
        wbStruct('Dimensions', [
          wbInteger('Min Y', itS16, nil, cpIgnore),
          wbInteger('Min X', itS16, nil, cpIgnore),
          wbInteger('Rows', itU32, nil, cpIgnore)
        ]).IncludeFlag(dfCollapsed, clpObjectBounds in DefineOptions.Collapse)
      ]).SetDontShow(wbNeverShow)
        .IncludeFlag(dfCollapsed, clpOther in DefineOptions.Collapse)
        .IncludeFlag(dfFastAssign)
        .IncludeFlag(dfNoCopyAsOverride));
end;

function TwbGameDefCommon.wbWorldWaterHeightData: IwbRecordMemberDef;
begin
  Result :=
    wbRStruct('Water Height Data', [
      wbArray(XCLW,'Cell Water Height Locations',
        wbStruct('Cell Water Height Location', [
          wbInteger('Cell Y', itS16),
          wbInteger('Cell X', itS16)
        ]).SetSummaryKey([1, 0])
          .SetSummaryMemberPrefixSuffix(1, '(X: ', '')
          .SetSummaryMemberPrefixSuffix(0, 'Y: ', ')')
          .SetSummaryDelimiter(', ')
          .IncludeFlag(dfCollapsed, clpPlacement in DefineOptions.Collapse)
      ).IncludeFlagOnValue(dfArrayCanBeEmpty)
       .IncludeFlag(dfNotAlignable),
      wbArray(WHGT, 'Water Heights',
        wbFloat('Water Height')
      ).IncludeFlagOnValue(dfArrayCanBeEmpty)
       .SetRequired
       .IncludeFlag(dfNotAlignable)
    ]).SetSummaryKey([0])
      .SetSummaryDelimiter(' ')
      .IncludeFlag(dfSummaryMembersNoName);
end;

function wbXLOD: IwbRecordMemberDef;
begin
  Result :=
    wbArray(XLOD, 'Distant LOD Data',
      wbFloat('Unknown'),
    3).SetSummaryName('Values');
end;

end.
