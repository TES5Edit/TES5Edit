unit wbDefinitionsReflection;

{$I wbDefines.inc}

interface

uses
  wbDefinitionsCommon,
  wbInterface;

type
  TwbREFLClassesCallback = reference to function(const aElement: IwbElement): TArray<string>;

  TwbREFLFieldInfo = record
    fiName   : string;
    fiType   : string;
    fiOffset : Word;
    fiSize   : Word;
  end;

  TwbREFLClassInfo = record
    ciName    : string;
    ciVersion : Cardinal;
    ciFlags   : Word;
    ciFields  : TArray<TwbREFLFieldInfo>;
  end;

  TwbGameDefReflection = class(TwbGameDefCommon)
  strict private
    {>>> String Enum Defs <<<} //15
    function wbREFLAtmosphereTypeEnum                : IwbStringDefFormater;
    function wbREFLAttachTypeEnum                    : IwbStringDefFormater;
    function wbREFLCameraExposureModeEnum            : IwbStringDefFormater;
    function wbREFLDOFModeEnum                       : IwbStringDefFormater;
    function wbREFLDynamicStateEnum                  : IwbStringDefFormater;
    function wbREFLEasingEnum                        : IwbStringDefFormater;
    function wbREFLFloatCurveEdgeEnum                : IwbStringDefFormater;
    function wbREFLFloatCurveTypeEnum                : IwbStringDefFormater;
    function wbREFLInterpretAsEnum                   : IwbStringDefFormater;
    function wbREFLMaskEnum(const aChannels: string) : IwbStringDefFormater;
    function wbREFLOperationEnum                     : IwbStringDefFormater;
    function wbREFLSequencePlayModeEnum              : IwbStringDefFormater;
    function wbREFLToneMappingCurveTypeEnum          : IwbStringDefFormater;
    function wbREFLTransformHandlingEnum             : IwbStringDefFormater;
    function wbREFLWeatherSoundTypeEnum              : IwbStringDefFormater;

    {>>> Value Defs <<<} //51
    function wbChunkArray(const aName  : string;
                          const aChunk : IwbValueDef)
                                       : IwbArrayDef;

    function wbREFLActorValueSnapshot: TArray<IwbValueDef>;

    function wbREFLAttachmentConfiguration(const aName     : string;
                                                 aPosition : Boolean = False;
                                                 aRotation : Boolean = False;
                                                 aScale    : Boolean = False;
                                           const aNodeType : string  = 'NiAVObject';
                                                 aByName   : Boolean = False)
                                                           : IwbValueDef;

    function wbREFLChunks: IwbValueDef;
    function wbREFLColor(const aName: string): IwbValueDef;

    function wbREFLColorCurve(const aSig      : TwbSignature;
                              const aName     : string;
                              const aMaxInput : Double = 1)
                                              : IwbValueDef;

    function wbREFLController(const aSig    : TwbSignature;
                                    aCurves : Boolean = True;
                                    aLerps  : Boolean = True)
                                            : IwbValueDef;

    function wbREFLDiff(const aName   : string;
                        const aClass  : string;
                        const aFields : TArray<IwbValueDef>)
                                      : IwbValueDef;

    function wbREFLDiffChunks(const aField  : string;
                              const aChunks : IwbValueDef)
                                            : IwbValueDef;

    function wbREFLDiffColor(const aName             : string;
                             const aDefaultOperation : string = 'Replace')
                                                     : IwbValueDef;

    function wbREFLDiffEffect(const aName: string): IwbValueDef;
    function wbREFLDiffEnd: IwbValueDef;

    function wbREFLDiffFieldList(const aArrayName : string;
                                 const aEntryName : string;
                                 const aIndexName : string;
                                 const aFields    : TArray<IwbValueDef>)
                                                  : TArray<IwbValueDef>;

    function wbREFLDiffFields(const aName   : string;
                              const aFields : TArray<IwbValueDef>)
                                            : IwbValueDef;

    function wbREFLDiffFloat(const aName             : string;
                             const aDefaultValue     : Double = 0;
                             const aDefaultOperation : string = 'Replace';
                             const aNormalizer       : TwbFloatNormalizer = nil)
                                                     : IwbValueDef;

    function wbREFLDiffFloat4(const aName     : string;
                              const aDefaultX : Double = 0;
                              const aDefaultY : Double = 0;
                              const aDefaultZ : Double = 0;
                              const aDefaultW : Double = 1)
                                              : IwbValueDef;

    function wbREFLDiffImageSpaceSettings(aIsModifier: Boolean = False): IwbValueDef;
    function wbREFLEffect(const aName: string): IwbValueDef;
    function wbREFLEffectSequenceMap(const aName: string): IwbValueDef;
    function wbREFLEffectSequences: TArray<IwbValueDef>;

    function wbREFLFixedList(const aName        : string;
                             const aElement     : IwbValueDef;
                             const aElementType : string;
                                   aCount       : Integer)
                                                : IwbValueDef;

    function wbREFLFloat(const aName               : string;
                         const aDefaultValue       : Double = 0;
                         const aDefaultBlendAmount : Double = 1;
                         const aNormalizer         : TwbFloatNormalizer = nil)
                                                   : IwbValueDef;

    function wbREFLFloat2(const aName     : string;
                          const aDefaultX : Double = 0;
                          const aDefaultY : Double = 0)
                                          : IwbValueDef;

    function wbREFLFloat2DCurve(const aSig: TwbSignature; const aName: string): IwbValueDef;

    function wbREFLFloat3(const aName     : string;
                          const aDefaultX : Double = 0;
                          const aDefaultY : Double = 0;
                          const aDefaultZ : Double = 0)
                                          : IwbValueDef;

    function wbREFLFloat3DCurve(const aSig: TwbSignature; const aName: string): IwbValueDef;

    function wbREFLFloat4(const aName     : string;
                          const aDefaultX : Double = 0;
                          const aDefaultY : Double = 0;
                          const aDefaultZ : Double = 0;
                          const aDefaultW : Double = 1)
                                          : IwbValueDef;

    function wbREFLFloat4DCurve(const aSig: TwbSignature; const aName: string): IwbValueDef;

    function wbREFLFloatCurve(const aSig          : TwbSignature;
                              const aName         : string;
                              const aMinInput     : Double = 0;
                              const aMaxInput     : Double = 1;
                              const aMinValue     : Double = 0;
                              const aMaxValue     : Double = 1;
                              const aDefaultValue : Double = 0.5)
                                                  : IwbValueDef;

    function wbREFLFormID(const aName : string;
                          const aSigs : TwbSignatures = [])
                                      : IwbValueDef;

    function wbREFLLater(const aField: string; const aMember: IwbValueDef): IwbValueDef;

    function wbREFLList(const aName            : string;
                        const aElement         : IwbValueDef;
                              aSorted          : Boolean = False;
                        const aElementType     : string = '';
                        const aLinkedArrayPath : string = '')
                                               : IwbValueDef;

    function wbREFLListCount(aCount: Integer): IwbValueDef;

    function wbREFLMap(const aName            : string;
                       const aKey             : IwbValueDef;
                       const aValue           : IwbValueDef;
                       const aKeyType         : string;
                       const aValueType       : string;
                       const aLinkedArrayPath : string = '')
                                              : IwbValueDef;

    function wbREFLMappings(const aSig: TwbSignature): IwbValueDef;

    function wbREFLMembers(const aSig     : TwbSignature;
                           const aMembers : TArray<IwbValueDef>)
                                          : TArray<IwbValueDef>;

    function wbREFLObject(const aName           : string;
                          const aClasses        : TArray<string>;
                          const aMembers        : TArray<IwbValueDef>;
                          const aAllowedClasses : TwbREFLClassesCallback = nil)
                                                : IwbValueDef;

    function wbREFLObjectAttachment(const aName: string): IwbValueDef;
    function wbREFLParticleAttachment(const aName: string): IwbValueDef;
    function wbREFLParticleSystemDefine: TArray<IwbValueDef>;
    function wbREFLParticleSystemDefines: TArray<IwbValueDef>;
    function wbREFLPropertyValue(const aName: string): IwbValueDef;

    function wbREFLSearchMethod(const aName      : string;
                                      aCanBeNull : Boolean = False;
                                      aByName    : Boolean = False)
                                                 : IwbValueDef;

    function wbREFLSnapshotEntries: TArray<IwbValueDef>;
    function wbREFLSoundReference(const aName: string = 'Sound'): IwbValueDef;

    function wbREFLString(const aName     : string;
                          const aFormater : IwbStringDefFormater = nil)
                                          : IwbValueDef;

    function wbREFLStruct(const aSig     : TwbSignature;
                          const aName    : string;
                          const aMembers : TArray<IwbValueDef>)
                                         : IwbValueDef;

    function wbREFLTails(const aName: string; const aElement: IwbValueDef): IwbValueDef;
    function wbREFLType(const aName: string; const aType: string): IwbValueDef;
    function wbREFLUnknown: IwbValueDef;

    function wbREFLVector(const aSig     : TwbSignature;
                          const aName    : string;
                          const aMembers : TArray<IwbValueDef>)
                                         : IwbValueDef;

    function wbREFLWeatherSound(const aSig: TwbSignature; const aName: string): IwbValueDef;

    {>>> CLAS Defs <<<} //6
    function wbREFLClasses(const aClasses : TArray<TwbREFLClassInfo>)
                                          : IwbValueDef;

    function wbREFLClassesATMO: IwbValueDef;
    function wbREFLClassesIMGS: IwbValueDef;
    function wbREFLClassesPSDC: IwbValueDef;
    function wbREFLClassesSUNP: IwbValueDef;
    function wbREFLClassesWTHS: IwbValueDef;

  strict protected
    {>>> Layout Defs <<<} //28
    function wbReflectionATMO      : TArray<IwbValueDef>;
    function wbReflectionATMODiff  : TArray<IwbValueDef>;
    function wbReflectionBaseForms : TArray<IwbValueDef>;
    function wbReflectionCLDF      : TArray<IwbValueDef>;
    function wbReflectionCUR3      : TArray<IwbValueDef>;
    function wbReflectionCURV      : TArray<IwbValueDef>;
    function wbReflectionEFSQ      : TArray<IwbValueDef>;
    function wbReflectionFFKW      : TArray<IwbValueDef>;
    function wbReflectionFOGV      : TArray<IwbValueDef>;
    function wbReflectionFORC      : TArray<IwbValueDef>;
    function wbReflectionGWED      : TArray<IwbValueDef>;
    function wbReflectionIMAD      : TArray<IwbValueDef>;
    function wbReflectionIMGS      : TArray<IwbValueDef>;
    function wbReflectionIMGSDiff  : TArray<IwbValueDef>;
    function wbReflectionLMSW      : TArray<IwbValueDef>;
    function wbReflectionMTPT      : TArray<IwbValueDef>;
    function wbReflectionPCCC      : TArray<IwbValueDef>;
    function wbReflectionPSDC      : TArray<IwbValueDef>;
    function wbReflectionPSDF      : TArray<IwbValueDef>;
    function wbReflectionPTCL      : TArray<IwbValueDef>;
    function wbReflectionSUNP      : TArray<IwbValueDef>;
    function wbReflectionSUNPDiff  : TArray<IwbValueDef>;
    function wbReflectionTDED      : TArray<IwbValueDef>;
    function wbReflectionTODD      : TArray<IwbValueDef>;
    function wbReflectionVOLI      : TArray<IwbValueDef>;
    function wbReflectionWTHS      : TArray<IwbValueDef>;
    function wbReflectionWTHSDiff  : TArray<IwbValueDef>;
    function wbReflectionXNSE      : TArray<IwbValueDef>;

    {>>> RecordMember Defs <<<} //1
    function wbReflection(const aSig  : TwbSignature;
                          const aData : TwbMakeMembersCallback)
                                      : IwbRecordMemberDef;
  end;

{>>> After Set Callbacks <<<} //2
procedure wbREFLParentAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
procedure wbREFLRecordAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);

implementation

uses
  System.Generics.Collections,
  System.Math,
  System.StrUtils,
  System.SysUtils,
  System.Variants,

  wbDefinitionsSignatures,
  wbHelpers;

const
  wbREFLTypes : array[1..19] of string = (
    'Null',
    'String',
    'List',
    'Map',
    'Ref',
    '',
    '',
    'Int8',
    'UInt8',
    'Int16',
    'UInt16',
    'Int32',
    'UInt32',
    'Int64',
    'UInt64',
    'Bool',
    'Float',
    'Double',
    'Diff'
  );

  wbREFLNull = -255;

  wbREFLTypeValues : array[0..5] of string = (
    'Data Type',
    'Class Name',
    'Object Class',
    'Element Type',
    'Key Type',
    'Value Type'
  );

  wbREFLUser   = 4;
  wbREFLStruct = 8;

  wbREFLFloatEvents    = 'FloatCurveEvent,FloatLerpEvent,FloatNoiseEvent,FloatTriggerEvent';
  wbREFLPropertyEvents = 'PropertyControllerEvent,PropertyLerpControllerEvent,SetPropertyEvent';
  wbREFLVectorEvents   = 'VectorCurveEvent,VectorLerpEvent,VectorNoiseEvent,VectorTriggerEvent';

  wbREFLNodeTracks     = 'PositionTrack,RotationTrack,ScaleTrack,VisibilityTrack';
  wbREFLLightTracks    = 'LightColorTrack,LightIntensityTrack,LightLensFlareVisiblityTrack,LightRadiusTrack,' + wbREFLNodeTracks;

  wbREFLTracks : array[0..39, 0..2] of string = (
    ('AnimationTrack',                   'AnimationEvent,LoopMarker', 'AnimationVariableTrack,AnimationVectorVariableTrack'),
    ('AnimationVariableTrack',           wbREFLFloatEvents, ''),
    ('AnimationVectorVariableTrack',     wbREFLVectorEvents, ''),
    ('CameraShakeStrengthTrack',         wbREFLFloatEvents, ''),
    ('CameraShakeTrack',                 'CameraShakeEvent,LoopMarker', 'CameraShakeStrengthTrack'),
    ('DissolveFrequencyScaleTrack',      'Float2CurveEvent,Float2LerpEvent,Float2TriggerEvent', ''),
    ('DissolveOffsetTrack',              wbREFLFloatEvents, ''),
    ('DissolveTrack',                    'DissolveEvent,LoopMarker', 'DissolveFrequencyScaleTrack,DissolveOffsetTrack'),
    ('ImageSpaceStrengthTrack',          wbREFLFloatEvents, ''),
    ('ImageSpaceTrack',                  'ImageSpaceLifetimeEvent,LoopMarker', 'ImageSpaceStrengthTrack'),
    ('ImpactEffectTrack',                'ImpactEffectEvent', ''),
    ('LightColorTrack',                  'ColorCurveEvent,ColorLerpEvent,ColorNoiseEvent,ColorTriggerEvent', ''),
    ('LightEffectDirectReferenceTrack',  'LoopMarker', wbREFLLightTracks),
    ('LightEffectReferenceTrack',        'LoopMarker', wbREFLLightTracks),
    ('LightEffectTrack',                 'LightSpawnEvent,LoopMarker', wbREFLLightTracks),
    ('LightIntensityTrack',              wbREFLFloatEvents, ''),
    ('LightLensFlareVisiblityTrack',     wbREFLFloatEvents, ''),
    ('LightRadiusTrack',                 wbREFLFloatEvents, ''),
    ('MaterialFlipbookIndexTrack',       wbREFLFloatEvents + ',MaterialFlipbookIndexGeneratorEvent', ''),
    ('MaterialPropertyTrack',            wbREFLPropertyEvents, ''),
    ('MaterialTrack',                    'RevertMaterialOverrideEvent,TriggerMaterialSwap,LoopMarker', 'MaterialFlipbookIndexTrack,MaterialPropertyTrack'),
    ('NoteTrack',                        'NoteEvent', ''),
    ('ObjectAttachmentSubnodeTrack',     'LoopMarker', 'MaterialTrack,' + wbREFLNodeTracks),
    ('ObjectAttachmentTrack',            'ObjectSpawnEvent,LoopMarker', 'MaterialTrack,ObjectAttachmentSubnodeTrack,' + wbREFLNodeTracks),
    ('ObjectSpawnTrack',                 'ReferenceSpawnEvent', ''),
    ('ParticleEffectReferenceTrack',     'LoopMarker', 'ParticleMaterialPropertyTrack,ParticleParameterTrack'),
    ('ParticleEffectTrack',              'ParticleEvent,LoopMarker', 'ParticleMaterialPropertyTrack,ParticleParameterTrack'),
    ('ParticleMaterialPropertyTrack',    wbREFLPropertyEvents, ''),
    ('ParticleParameterTrack',           wbREFLPropertyEvents, ''),
    ('PositionTrack',                    wbREFLVectorEvents, ''),
    ('ProjectedDecalAlphaTrack',         wbREFLFloatEvents, ''),
    ('ProjectedDecalTrack',              'ProjectedDecalSpawnEvent,LoopMarker', 'ProjectedDecalAlphaTrack'),
    ('RotationTrack',                    wbREFLVectorEvents, ''),
    ('ScaleTrack',                       wbREFLFloatEvents, ''),
    ('SceneNodeTrack',                   'LoopMarker', 'ImageSpaceTrack,MaterialTrack,' + wbREFLNodeTracks),
    ('ScriptTrack',                      'ConsoleScriptEvent', ''),
    ('SoundTrack',                       'SoundEvent', ''),
    ('SubSequenceTrack',                 'PlaySubSequenceEvent', ''),
    ('TrackGroup',                       'LoopMarker', 'AnimationTrack,CameraShakeTrack,DissolveTrack,ImageSpaceTrack,ImpactEffectTrack,' +
                                                       'LightEffectDirectReferenceTrack,LightEffectReferenceTrack,LightEffectTrack,NoteTrack,' +
                                                       'ObjectAttachmentTrack,ObjectSpawnTrack,ParticleEffectReferenceTrack,ParticleEffectTrack,' +
                                                       'ProjectedDecalTrack,SceneNodeTrack,ScriptTrack,SoundTrack,SubSequenceTrack,TrackGroup'),
    ('VisibilityTrack',                  'CullEvent,' + wbREFLFloatEvents, ''));

  wbREFLEmptyTracks : array[0..6, 0..1] of string = (
    ('DissolveFrequencyScaleTrack', 'Warning: DissolveFrequencyScaleTrack should have at least one event'),
    ('DissolveOffsetTrack',         'Warning: DissolveOffsetTrack should have at least one event'),
    ('DissolveTrack',               'Error: Dissolve track must have at least one dissolve event'),
    ('LightEffectTrack',            'Error: Light track must have at least one Spawn event'),
    ('ObjectAttachmentTrack',       'Error: Object attachment track must have at least one Spawn event'),
    ('ObjectSpawnTrack',            'Error: Explosion spawn track must have at least one Spawn event'),
    ('ProjectedDecalTrack',         'Error: Decal track must have at least one Spawn event'));

  wbREFLLifetimes : array[0..5, 0..1] of string = (
    ('DissolveTrack',         'the duration of any dissolve'),
    ('ImageSpaceTrack',       'the lifetime of any Imagespace'),
    ('LightEffectTrack',      'the lifetime of any light'),
    ('ObjectAttachmentTrack', 'the lifetime of any spawned object'),
    ('ParticleEffectTrack',   'the lifetime of any particle system'),
    ('ProjectedDecalTrack',   'the lifetime of any projected decal'));

type
  TwbReflectionField = packed record
    rfName   : Cardinal;
    rfType   : Cardinal;
    rfOffset : Word;
    rfSize   : Word;
  end;
  PwbReflectionFields = ^TwbReflectionFields;
  TwbReflectionFields = array[Word] of TwbReflectionField;

  TwbReflectionClass = record
    rcName       : Cardinal;
    rcFlags      : Word;
    rcFieldCount : Word;
    rcFields     : PwbReflectionFields;
    rcIsChunkRef : Boolean;
  end;

  TwbReflectionPlace = record
    rpSignature : Cardinal;
    rpClass     : Cardinal;
  end;

  TwbReflectionReader = record
  private const
    rsBETH = $48544542;
    rsSTRT = $54525453;
    rsTYPE = $45505954;
    rsCLAS = $53414C43;
    rsOBJT = $544A424F;
    rsDIFF = $46464944;
    rsLIST = $5453494C;
    rsMAPC = $4350414D;
    rsUSER = $52455355;
    rsUSRD = $44525355;

    rtNull   = $FFFFFF01;
    rtUInt32 = $FFFFFF0D;

    cfUser   = $0004;

    MaxDepth = 64;
    MaxValuesPerByte = 64;
  private
    rrBasePtr    : PByte;
    rrPtr        : PByte;
    rrEndPtr     : PByte;
    rrStrings    : PByte;
    rrStringsEnd : PByte;
    rrClasses    : TArray<TwbReflectionClass>;
    rrClassCount : Integer;
    rrChunkRefs  : Boolean;
    rrIsDiff     : Boolean;
    rrChunks     : Integer;
    rrPlaces     : TArray<TwbReflectionPlace>;
    rrPlaceCount : Integer;
    rrDepth      : Integer;
    rrValuesLeft : Int64;
    rrFormIDs    : TArray<Integer>;
    rrFormIDCount: Integer;

    function AddClass(aPtr: PByte; aSize: Cardinal): Boolean;
    function AddPlace(aSignature: Cardinal; aClass: Cardinal = 0): Boolean;

    function ReadCardinal(out aValue: Cardinal): Boolean;
    function ReadChunk(const aPlace: TwbReflectionPlace): Boolean;
    function ReadField(const aClass: TwbReflectionClass; aIndex: Integer): Boolean;
    function ReadFields(const aClass: TwbReflectionClass): Boolean;
    function ReadValue(aType: Cardinal; aInUserChunk: Boolean = False): Boolean;
    function ReadValues(aKeyType, aType, aCount: Cardinal): Boolean;

    function Skip(aSize: Cardinal): Boolean;

    function StringIs(aOffset: Cardinal; const aText: AnsiString): Boolean;

    procedure AddFormID;

    procedure ReversePlaces(aFrom: Integer);
  public
    function Read(aBasePtr, aEndPtr: Pointer; out aFormIDs: TArray<Integer>): Boolean;
  end;

{>>> Element Helpers <<<} //12

function wbREFLCompleteReflection(const aElement: IwbElement): IwbContainerElementRef;
begin
  Result := nil;

  var lElement := aElement;
  while Assigned(lElement) and (esConstructionComplete in lElement.ElementStates) do
  begin
    if lElement.ElementType = etSubRecord then
      Exit(lElement as IwbContainerElementRef);

    lElement := lElement.Container;
  end;
end;

function wbREFLDiffField(const aFields: IwbContainerElementRef; const aName: string): IwbContainerElementRef;
begin
  for var lIndex := 0 to Pred(aFields.ElementCount) do
  begin
    Result := aFields.Elements[lIndex] as IwbContainerElementRef;

    if Result.Elements[0].EditValue = aName then
      Exit;
  end;

  Result := nil;
end;

function wbREFLDiffFieldIsFree(const aFieldName: IwbElement; aField: Integer): Boolean;
begin
  Result := True;
  if not Assigned(aFieldName) or
     not Assigned(aFieldName.Container) or
     not Assigned(aFieldName.Container.Container)
  then
    Exit;

  var lFields := aFieldName.Container.Container;
  for var lIndex := 0 to Pred(lFields.ElementCount) do
  begin
    var lField: IwbContainer;
    if Supports(lFields.Elements[lIndex], IwbContainer, lField) and
       not lField.Equals(aFieldName.Container)
    then
      if lField.Elements[0].NativeValue = aField then
        Exit(False);
  end;
end;

function wbREFLDiffList(const aObject: IwbElement): IwbContainerElementRef;
begin
  Result := nil;
  var lObject: IwbContainerElementRef;
  if Supports(aObject, IwbContainerElementRef, lObject) then
    if not Supports(lObject.ElementByName['Fields'], IwbContainerElementRef, Result) then
      Supports(lObject.ElementByName['Diffs'], IwbContainerElementRef, Result);
end;

function wbREFLRoot(const aReflection: IwbElement): IwbContainerElementRef;
begin
  Result := nil;
  var lReflection: IwbContainer;
  if not Supports(aReflection, IwbContainer, lReflection) then
    Exit;

  for var lIndex := 0 to Pred(lReflection.ElementCount) do begin
    var lChunkDef: IwbChunkDef;
    if Supports(lReflection.Elements[lIndex].ValueDef, IwbChunkDef, lChunkDef) and
       (
         (Cardinal(lChunkDef.ChunkSignature) = Cardinal(OBJT)) or
         (Cardinal(lChunkDef.ChunkSignature) = Cardinal(DIFF))
       )
    then
    begin
      Supports(lReflection.Elements[lIndex], IwbContainerElementRef, Result);
      Exit;
    end;
  end;
end;

function wbREFLUnionMember(const aElement: IwbElement): IwbElement;
begin
  Result := aElement;
  var lUnion, lMember: IwbContainerElementRef;
  while Supports(Result, IwbContainerElementRef, lUnion) and lUnion.TryGetUnionMember(lMember) do
    Result := lMember;
end;

function wbREFLDiffHasField(const aElement: IwbElement; const aPath: TArray<string>): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lFields := wbREFLDiffList(wbREFLRoot(aElement.ContainingSubRecord));
  for var lName in aPath do begin
    if not Assigned(lFields) then
      Exit(False);

    var lField := wbREFLDiffField(lFields, lName);
    Result := Assigned(lField);

    if not Result then
      Exit;

    lFields := wbREFLDiffList(wbREFLUnionMember(lField.Elements[1]));
  end;
end;

function wbREFLEntryTail(const aEntry: IwbElement): IwbContainerElementRef;
begin
  Result := nil;

  var lEntries: IwbArray;
  var lMember: IwbContainerElementRef;
  if Assigned(aEntry) and Supports(aEntry.Container, IwbArray, lEntries) then
    if Supports(lEntries.LinkedEntry[aEntry], IwbContainerElementRef, Result) and
       Result.TryGetUnionMember(lMember)
    then
      Result := lMember;
end;

function wbREFLListEntry(const aElement: IwbElement): IwbContainerElementRef;
begin
  var lEntry := aElement;
  while Assigned(lEntry) and Assigned(lEntry.Container) and (lEntry.Container.ElementType <> etArray) do
    lEntry := lEntry.Container;

  if not Supports(lEntry, IwbContainerElementRef, Result) then
    Result := nil;
end;

function wbREFLObjectClass(const aObject: IwbElement): string;
begin
  Result := '';
  var lObject: IwbContainer;
  if Supports(aObject, IwbContainer, lObject) and (lObject.ElementCount > 0) then
    if lObject.Elements[0].Name = 'Data Type' then
      Result := lObject.Elements[0].EditValue;
end;

function wbREFLTailList(const aTails: IwbElement): IwbContainer;
begin
  Result := nil;
  if not Assigned(aTails) or not Assigned(aTails.Container) then
    Exit;

  var lParent := aTails.Container;
  var lIndex := lParent.IndexOf(aTails);
  if lIndex < 0 then
    lIndex := lParent.ElementCount;

  if lIndex < 1 then
    Exit;

  var lChunk: IwbContainer;
  if Supports(lParent.Elements[Pred(lIndex)], IwbContainer, lChunk) and
     (lChunk.ElementCount > 0)
  then
    Supports(lChunk.Elements[Pred(lChunk.ElementCount)], IwbContainer, Result);
end;

function wbREFLTailEntry(const aElement: IwbElement): IwbContainer;
begin
  Result := nil;

  var lTail := aElement;
  while Assigned(lTail) and
        (lTail.ElementType <> etArray) and
        Assigned(lTail.Container) and
        (lTail.Container.ElementType <> etArray)
  do
    lTail := lTail.Container;

  if not Assigned(lTail) then
    Exit;

  var lTails: IwbContainer;
  var lIndex: Integer;
  if lTail.ElementType = etArray then
  begin
    lTails := lTail as IwbContainer;
    lIndex := lTails.ElementCount;
  end
  else
  begin
    lTails := lTail.Container;
    if not Assigned(lTails) then
      Exit;

    lIndex := lTails.IndexOf(lTail);
  end;

  var lEntries := wbREFLTailList(lTails);
  if Assigned(lEntries) and
     (lIndex >= 0) and
     (lIndex < lEntries.ElementCount)
  then
    Supports(lEntries.Elements[lIndex], IwbContainer, Result);
end;

{>>> Class And String Helpers <<<} //4

function wbREFLClassID(const aReflection: IwbContainerElementRef; const aName: string): Integer;
begin
  Result := 0;

  var lClasses := aReflection.ElementByName['Classes'] as IwbContainerElementRef;
  for var lIndex := 0 to Pred(lClasses.ElementCount) do
  begin
    var lClassName := (lClasses.Elements[lIndex] as IwbContainerElementRef).ElementByName['Class Name'];
    if lClassName.EditValue = aName then
      Exit(lClassName.NativeValue);
  end;

  if aReflection.ContextObj.BeginInternalEdit(True) then try
    var lClass := lClasses.Assign(wbAssignAdd, nil, False) as IwbContainerElementRef;
    try
      lClass.ElementEditValues['Class Name'] := aName;
    except
      lClass.Remove;
      raise;
    end;

    Result := lClass.ElementNativeValues['Class Name'];
  finally
    wbEndInternalEdit;
  end;
end;

function wbREFLFindClass(const aClasses: TArray<TwbREFLClassInfo>; const aName: string): Integer;
begin
  for Result := Low(aClasses) to High(aClasses) do
    if aClasses[Result].ciName = aName then
      Exit;

  Result := -1;
end;

const
  // not in the classes of the first Creation Kit, so not in its data either
  wbREFLLaterFields : array[0..1] of string = ('DynamicState', 'Weighted');

function wbREFLClassProblem(const aClassName: IwbElement; const aClasses: TArray<TwbREFLClassInfo>): string;
begin
  Result := '';
  var lInfo := wbREFLFindClass(aClasses, aClassName.EditValue);
  if lInfo < 0 then
    Exit('<Warning: Unknown Class>');

  var lFields := (aClassName.Container as IwbContainerElementRef).ElementByName['Fields'] as IwbContainerElementRef;
  var lIndex := 0;
  for var lFieldInfo in aClasses[lInfo].ciFields do
  begin
    if lIndex < lFields.ElementCount then
    begin
      var lField := lFields.Elements[lIndex] as IwbContainerElementRef;
      if (lField.ElementEditValues['Field Name'] = lFieldInfo.fiName) and
         (lField.ElementEditValues['Field Type'] = lFieldInfo.fiType)
      then
      begin
        Inc(lIndex);
        Continue;
      end;
    end;

    if IndexStr(lFieldInfo.fiName, wbREFLLaterFields) >= 0 then
      Continue;

    if lFields.ElementCount <> Length(aClasses[lInfo].ciFields) then
      Exit('<Warning: Class has a different number of fields than its definition>');

    Exit('<Warning: Field #' + lIndex.ToString + ' of the class is different from its definition>');
  end;

  if lIndex < lFields.ElementCount then
    Result := '<Warning: Class has a different number of fields than its definition>';
end;

function wbREFLClassHasField(const aElement: IwbElement; const aField: string): Boolean;
begin
  Result := True;

  var lClassName := '';
  var lObject := aElement;
  while Assigned(lObject) and (lClassName = '') do
  begin
    if lObject.ElementType <> etUnion then
      lClassName := wbREFLObjectClass(lObject);

    lObject := lObject.Container;
  end;

  var lReflection, lClasses: IwbContainerElementRef;
  if (lClassName = '') or
     not Supports(aElement.ContainingSubRecord, IwbContainerElementRef, lReflection) or
     not Supports(lReflection.ElementByName['Classes'], IwbContainerElementRef, lClasses)
  then
    Exit;

  for var lIndex := 0 to Pred(lClasses.ElementCount) do
  begin
    var lClass := lClasses.Elements[lIndex] as IwbContainerElementRef;
    if lClass.ElementEditValues['Class Name'] <> lClassName then
      Continue;

    var lFields := lClass.ElementByName['Fields'] as IwbContainerElementRef;
    for var lFieldIndex := 0 to Pred(lFields.ElementCount) do
      if (lFields.Elements[lFieldIndex] as IwbContainerElementRef).ElementEditValues['Field Name'] = aField then
        Exit;

    Exit(lFields.ElementCount < 1);
  end;
end;

function wbREFLFitsClasses(const aElement: IwbElement): Boolean;
begin
  Result := True;

  var lReflection, lClasses: IwbContainerElementRef;
  if not Supports(aElement, IwbContainerElementRef, lReflection) or
     not Supports(lReflection.ElementByName['Classes'], IwbContainerElementRef, lClasses)
  then
    Exit;

  for var lIndex := 0 to Pred(lClasses.ElementCount) do
  begin
    var lProblem := (lClasses.Elements[lIndex] as IwbContainerElementRef).ElementByName['Class Name'].Check;
    if (lProblem <> '') and not lProblem.Contains('Unknown Class') then
      Exit(False);
  end;
end;

function wbREFLStringOffset(const aReflection: IwbContainerElementRef; const aString: string): Integer;
begin
  Result := 0;

  var lStrings := aReflection.ElementByPath['String Table\Strings'] as IwbContainerElementRef;
  for var lIndex := 0 to Pred(lStrings.ElementCount) do begin
    var lString := lStrings.Elements[lIndex];
    if lString.EditValue = aString then
      Exit;

    Inc(Result, lString.DataSize);
  end;

  if (lStrings.ElementCount = 1) and (lStrings.Elements[0].EditValue = '') then begin
    lStrings.Elements[0].EditValue := aString;
    Exit(0);
  end;

  lStrings.Assign(wbAssignAdd, nil, False).EditValue := aString;
end;

procedure wbREFLUpdateClasses(const aElement: IwbElement);
const
  cAfterTail : array[0..2] of string = (
    'Search Method',
    'Object To Attach',
    'Object To Spawn'
  );

var
  lClasses    : IwbContainerElementRef;
  lNames      : TArray<Integer>;
  lIsNeeded   : TArray<Boolean>;
  lOffsets    : TArray<Integer>;
  lNewStrings : TArray<string>;
  lNewSize    : Integer;
  lPlaces     : TList<IwbDataContainer>;
  lIsKnown    : Boolean;

  procedure AddString(const aPlace: IwbElement);
  begin
    var lOffset: Integer := aPlace.NativeValue;
    if (lOffset < 0) or (lOffset > High(lOffsets)) then
    begin
      lIsKnown := False;
      Exit;
    end;

    lPlaces.Add(aPlace as IwbDataContainer);
    if lOffsets[lOffset] >= 0 then
      Exit;

    var lString := aPlace.EditValue;

    lOffsets[lOffset] := lNewSize;
    lNewStrings := lNewStrings + [lString];

    Inc(lNewSize, Succ(Length(lString)));
  end;

  procedure AddType(const aPlace: IwbElement);
  begin
    lPlaces.Add(aPlace as IwbDataContainer);

    var lOffset: Integer := aPlace.NativeValue;
    if lOffset < 0 then
      Exit;

    var lIndex := High(lNames);
    while (lIndex >= 0) and (lNames[lIndex] <> lOffset) do
      Dec(lIndex);

    if lIndex < 0 then
    begin
      lIsKnown := False;
      Exit;
    end;

    if lIsNeeded[lIndex] then
      Exit;

    lIsNeeded[lIndex] := True;

    var lClass := lClasses.Elements[lIndex] as IwbContainerElementRef;

    AddString(lClass.ElementByName['Class Name']);

    var lFields := lClass.ElementByName['Fields'] as IwbContainerElementRef;

    for var lFieldIndex := 0 to Pred(lFields.ElementCount) do
    begin
      var lField := lFields.Elements[lFieldIndex] as IwbContainerElementRef;

      AddType(lField.ElementByName['Field Type']);
      AddString(lField.ElementByName['Field Name']);
    end;
  end;

  procedure AddTypes(const aContainer: IwbContainerElementRef; aFirst: Integer; const aAfterTail: TList<IwbContainerElementRef>);
  begin
    var lList: IwbArray;
    if not Supports(aContainer, IwbArray, lList) then
      lList := nil;

    for var lIndex := aFirst to Pred(aContainer.ElementCount) do
    begin
      var lElement := aContainer.Elements[lIndex] as IwbContainerElementRef;
      if lElement.ElementType = etValue then
      begin
        if IndexStr(lElement.Name, wbREFLTypeValues) >= 0 then
          AddType(lElement);

        Continue;
      end;

      if dfArrayLinked in lElement.ValueDef.DefFlags then
        Continue;

      if Assigned(aAfterTail) and (IndexStr(lElement.Name, cAfterTail) >= 0) then
      begin
        aAfterTail.Add(lElement);
        Continue;
      end;

      var lTail: IwbContainerElementRef;
      if not Assigned(lList) or
         not Supports(lList.LinkedEntry[lElement], IwbContainerElementRef, lTail)
      then
      begin
        AddTypes(lElement, 0, aAfterTail);
        Continue;
      end;

      var lAfterTail := TList<IwbContainerElementRef>.Create;
      try
        AddTypes(lElement, 0, lAfterTail);
        AddTypes(lTail, 0, nil);

        for var lObject in lAfterTail do
          AddTypes(lObject, 0, nil);
      finally
        lAfterTail.Free;
      end;
    end;
  end;

begin
  if wbIsInternalEdit then
    Exit;

  var lReflection := wbREFLCompleteReflection(aElement);
  if not Assigned(lReflection) then
    Exit;

  var lContainer := aElement;
  while not lContainer.Equals(lReflection) do
  begin
    lContainer := lContainer.Container;

    if esChangeNotified in lContainer.ElementStates then
      Exit;
  end;

  lClasses := lReflection.ElementByName['Classes'] as IwbContainerElementRef;
  var lStrings := lReflection.ElementByPath['String Table\Strings'] as IwbContainerElementRef;

  if not Assigned(lClasses) or not Assigned(lStrings) then
    Exit;

  if lReflection.Elements[Pred(lReflection.ElementCount)].ElementType = etUnion then
    wbUpdateSameParentUnions(lClasses, False, True);

  SetLength(lNames, lClasses.ElementCount);
  SetLength(lIsNeeded, Length(lNames));

  for var lIndex := 0 to High(lNames) do
    lNames[lIndex] := (lClasses.Elements[lIndex] as IwbContainerElementRef).ElementNativeValues['Class Name'];

  SetLength(lOffsets, lStrings.DataSize);

  for var lIndex := 0 to High(lOffsets) do
    lOffsets[lIndex] := -1;

  lNewSize := 0;
  lIsKnown := True;

  lPlaces := TList<IwbDataContainer>.Create;
  var lAfterTails := TList<IwbContainerElementRef>.Create;
  try
    AddTypes(lReflection, Succ(lClasses.MemoryOrder), lAfterTails);
    for var lObject in lAfterTails do
      AddTypes(lObject, 0, nil);

    var lIsSame := lNewSize = Length(lOffsets);

    for var lIndex := 0 to High(lIsNeeded) do
      if not lIsNeeded[lIndex] then
        lIsSame := False;

    for var lIndex := 0 to High(lOffsets) do
      if (lOffsets[lIndex] >= 0) and (lOffsets[lIndex] <> lIndex) then
        lIsSame := False;

    if lIsSame or not lIsKnown then
      Exit;

    for var lIndex := 0 to High(lNames) do
      if (lClasses.Elements[lIndex] as IwbContainerElementRef).ElementByName['Class Name'].Check <> '' then
        Exit;

    for var lPlace in lPlaces do
    begin
      var lCheck := lPlace.Check;
      if (lCheck <> '') and (Pos('<Error', lCheck) <> 1) then
        Exit;
    end;

    if aElement.ContextObj.BeginInternalEdit(True) then
    try
      lReflection.BeginUpdate;
      try
        for var lIndex := High(lIsNeeded) downto 0 do
          if not lIsNeeded[lIndex] then
            lClasses.Elements[lIndex].Remove;

        for var lPlace in lPlaces do
        begin
          var lBasePtr := lPlace.DataBasePtr;
          var lOffset := PInteger(lBasePtr)^;

          if (lOffset < 0) or (lOffsets[lOffset] = lOffset) then
            Continue;

          var lEndPtr := lPlace.DataEndPtr;

          lPlace.RequestStorageChange(lBasePtr, lEndPtr, SizeOf(Integer));
          PInteger(lBasePtr)^ := lOffsets[lOffset];
        end;

        for var lIndex := 0 to High(lNewStrings) do
        begin
          var lString :=
          if lIndex < lStrings.ElementCount then
            lStrings.Elements[lIndex]
          else
            lStrings.Assign(wbAssignAdd, nil, False);

          lString.EditValue := lNewStrings[lIndex];
        end;

        for var lIndex := Pred(lStrings.ElementCount) downto Length(lNewStrings) do
          lStrings.Elements[lIndex].Remove;
      finally
        lReflection.EndUpdate;
      end;
    finally
      wbEndInternalEdit;
    end;
  finally
    lAfterTails.Free;
    lPlaces.Free;
  end;
end;

{>>> Effect Sequence Helpers <<<} //9

function wbREFLControllerDuration(const aEvent: IwbContainerElementRef): Double;

  function Longest(const aElement: IwbElement): Double;
  begin
    Result := 0;
    var lCurve: IwbContainerElementRef;
    if not Supports(aElement, IwbContainerElementRef, lCurve) then
      Exit;

    if Assigned(lCurve.ElementByName['Input Distance']) then
    begin
      Result := lCurve.ElementNativeValues['Input Distance'];

      if lCurve.ElementEditValues['Edge'] = 'Mirror' then
        Result := 2 * Result;
    end else
      for var lIndex := 0 to Pred(lCurve.ElementCount) do
        Result := Max(Result, Longest(lCurve.Elements[lIndex]));
  end;

begin
  var lDuration := aEvent.ElementByPath['Object\[0]\Controller\Object\[0]\Duration'];

  if Assigned(lDuration) then
    Result := lDuration.NativeValue
  else
    Result := Longest(wbREFLEntryTail(aEvent));
end;

function wbREFLEvents(const aTail: IwbContainerElementRef): TArray<IwbContainerElementRef>;
begin
  Result := nil;
  if not Assigned(aTail) then
    Exit;

  var lEvents, lTracks: IwbContainerElementRef;
  if Supports(aTail.ElementByPath['Events\Events'], IwbContainerElementRef, lEvents) then
    for var lIndex := 0 to Pred(lEvents.ElementCount) do
      Result := Result + [lEvents.Elements[lIndex] as IwbContainerElementRef];

  if Supports(aTail.ElementByPath['Nested Tracks\Nested Tracks'], IwbContainerElementRef, lTracks) then
    for var lIndex := 0 to Pred(lTracks.ElementCount) do
      Result := Result + wbREFLEvents(wbREFLEntryTail(lTracks.Elements[lIndex]));
end;

function wbREFLLoopMarker(const aTail: IwbContainerElementRef): IwbContainerElementRef;
begin
  Result := nil;

  var lEvents: IwbContainerElementRef;
  if Supports(aTail.ElementByPath['Events\Events'], IwbContainerElementRef, lEvents) then
    for var lIndex := 0 to Pred(lEvents.ElementCount) do
      if wbREFLObjectClass(lEvents.Elements[lIndex]) = 'BSSequence::LoopMarker' then
        Result := lEvents.Elements[lIndex] as IwbContainerElementRef;
end;

function wbREFLTrack(const aElement: IwbElement): IwbContainer;
begin
  Result := nil;

  var lList := aElement;
  while Assigned(lList) and (lList.ElementType <> etArray) do
    lList := lList.Container;

  if Assigned(lList) then
    Result := wbREFLTailEntry(lList.Container);
end;

function wbREFLSequence(const aElement: IwbElement): IwbContainerElementRef;
begin
  Result := nil;

  var lEntry := wbREFLTrack(aElement);
  while wbREFLObjectClass(lEntry) <> '' do
    lEntry := wbREFLTrack(lEntry);

  var lSequence: IwbContainerElementRef;
  if Supports(lEntry, IwbContainerElementRef, lSequence) then
    Supports(lSequence.ElementByPath['Value\Object\[0]'], IwbContainerElementRef, Result);
end;

function wbREFLTrackClass(const aElement: IwbElement): string;
begin
  Result := wbREFLObjectClass(wbREFLTrack(aElement));

  if Result = '' then
    Result := 'BSSequence::TrackGroup';
end;

function wbREFLTrackClasses(aColumn: Integer): TwbREFLClassesCallback;
begin
  Result :=
    function(const aElement: IwbElement): TArray<string>
    begin
      Result := nil;
      var lTrack := wbREFLTrackClass(aElement);

      for var lIndex := Low(wbREFLTracks) to High(wbREFLTracks) do
        if 'BSSequence::' + wbREFLTracks[lIndex, 0] = lTrack then
          Result := wbREFLTracks[lIndex, aColumn].Split([',']);

      for var lIndex := Low(Result) to High(Result) do
        Result[lIndex] := 'BSSequence::' + Result[lIndex];
    end;
end;

procedure wbREFLUpdateMetadata(const aElement: IwbElement);
var
  lMetadata : IwbContainerElementRef;
  lKeys     : TArray<string>;

  procedure SetID(const aTarget, aSource: IwbElement);
  begin
    var lTarget := aTarget as IwbContainerElementRef;
    var lSource := aSource as IwbContainerElementRef;

    for var lIndex := 0 to Pred(lTarget.ElementCount) do
      lTarget.Elements[lIndex].NativeValue := lSource.Elements[lIndex].NativeValue;
  end;

  procedure UpdateList(const aObjects, aTails, aSequenceID, aParentID: IwbElement);
  begin
    var lObjects, lTails: IwbContainerElementRef;

    if not Supports(aObjects, IwbContainerElementRef, lObjects) or
       not Supports(aTails, IwbContainerElementRef, lTails)
    then
      Exit;

    var lEntries: TArray<IwbContainerElementRef>;
    var lOrders: TArray<Int64>;
    for var lIndex := 0 to Pred(lObjects.ElementCount) do
    begin
      var lObject := lObjects.Elements[lIndex] as IwbContainerElementRef;

      var lIDPath :=
      if Assigned(aParentID) then
        'Object\[0]\Unique ID'
      else
        'Value\Object\[0]\Tracks\Unique ID';

      var lID := lObject.ElementByPath[lIDPath];
      if not Assigned(lID) then
        Continue;

      var lSequenceID :=
      if Assigned(aParentID) then
        aSequenceID
      else
        lID;

      var lEntry: IwbContainerElementRef;
      var lOrder: Int64;
      var lFound := IndexStr(lSequenceID.SortKey[False] + '|' + lID.SortKey[False], lKeys);
      if lFound >= 0 then
      begin
        lKeys[lFound] := '';
        lEntry := lMetadata.Elements[lFound] as IwbContainerElementRef;
        lOrder := lEntry.ElementNativeValues['Value\Order'];
      end
      else
      begin
        lEntry := lMetadata.Assign(wbAssignAdd, nil, False) as IwbContainerElementRef;
        SetID(lEntry.ElementByPath['Key\Sequence ID'], lSequenceID);
        SetID(lEntry.ElementByPath['Key\Object ID'], lID);
        lOrder := High(Integer);
      end;

      lEntries := lEntries + [lEntry];
      lOrders := lOrders + [lOrder];

      if Assigned(aParentID) then
      begin
        var lParent := lEntry.ElementByPath['Value\Parent'] as IwbContainerElementRef;

        if lParent.SortKey[False] <> aSequenceID.SortKey[False] + '|' + aParentID.SortKey[False] then
        begin
          SetID(lParent.ElementByName['Sequence ID'], aSequenceID);
          SetID(lParent.ElementByName['Object ID'], aParentID);
        end;
      end;

      var lTail: IwbContainerElementRef;

      var lTailPath :=
      if Assigned(aParentID) then
        '[0]\'
      else
        '';

      if Supports(lTails.Elements[lIndex], IwbContainerElementRef, lTail) then
        UpdateList(lTail.ElementByPath[lTailPath + 'Nested Tracks\Nested Tracks'],
                   lTail.ElementByPath[lTailPath + 'Nested Tracks Tails'], lSequenceID, lID);
    end;

    for var lIndex := 0 to High(lEntries) do
    begin
      var lOrder := 0;

      for var lOther := 0 to High(lEntries) do
        if (lOrders[lOther] < lOrders[lIndex]) or ((lOrders[lOther] = lOrders[lIndex]) and (lOther < lIndex)) then
          Inc(lOrder);

      if lOrder <> lOrders[lIndex] then
        lEntries[lIndex].ElementNativeValues['Value\Order'] := lOrder;
    end;
  end;

begin
  if wbIsInternalEdit or (wbCopyIsRunning > 0) then
    Exit;

  var lContainer := aElement.Container;
  while Assigned(lContainer) and
        (
          (lContainer.ElementType = etArray) or
          not Assigned(lContainer.ElementByName['Sequences Tails'])
        )
  do
  begin
    if (lContainer.ElementType = etSubRecord) or
       not (esConstructionComplete in lContainer.ElementStates)
    then
      Exit;

    lContainer := lContainer.Container;
  end;

  var lSequences: IwbContainerElementRef;
  if not Supports(lContainer, IwbContainerElementRef, lSequences) or
     not Supports(lSequences.ElementByPath['Metadata\Metadata'], IwbContainerElementRef, lMetadata)
  then
    Exit;

  SetLength(lKeys, lMetadata.ElementCount);
  for var lIndex := 0 to High(lKeys) do
    lKeys[lIndex] := (lMetadata.Elements[lIndex] as IwbContainerElementRef).ElementByName['Key'].SortKey[False];

  if aElement.ContextObj.BeginInternalEdit(True) then
  try
    lMetadata.BeginUpdate;
    try
      UpdateList(lSequences.ElementByPath['Sequences\Sequences'], lSequences.ElementByName['Sequences Tails'], nil, nil);
      for var lIndex := High(lKeys) downto 0 do
        if lKeys[lIndex] <> '' then
          lMetadata.Elements[lIndex].Remove;
    finally
      lMetadata.EndUpdate;
    end;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbREFLUpdateSequences(const aReflection: IwbElement);
begin
  if wbIsInternalEdit or (wbCopyIsRunning > 0) then
    Exit;

  var lData, lUnion: IwbContainerElementRef;
  if not Supports(aReflection, IwbContainerElementRef, lData) or (lData.ElementCount < 1) then
    Exit;

  if not Assigned(lData.ElementByName['Sequences Tails']) then
    if not Supports(lData.Elements[Pred(lData.ElementCount)], IwbContainerElementRef, lUnion) or not lUnion.TryGetUnionMember(lData) then
      Exit;

  var lSequences, lTails: IwbContainerElementRef;
  if not Supports(lData.ElementByPath['Sequences\Sequences'], IwbContainerElementRef, lSequences) or
     not Supports(lData.ElementByName['Sequences Tails'], IwbContainerElementRef, lTails) or
     (lSequences.ElementCount <> lTails.ElementCount)
  then
    Exit;

  for var lIndex := 0 to Pred(lSequences.ElementCount) do
  begin
    var lSequence: IwbContainerElementRef;
    if not Supports((lSequences.Elements[lIndex] as IwbContainerElementRef).ElementByPath['Value\Object\[0]'], IwbContainerElementRef, lSequence) then
      Continue;

    var lTail := lTails.Elements[lIndex] as IwbContainerElementRef;
    var lTicksPerSecond: Int64 := lSequence.ElementNativeValues['Ticks Per Second'];
    var lMin: Int64 := 0;
    var lMax: Int64 := lSequence.ElementNativeValues['User Duration'];

    for var lEvent in wbREFLEvents(lTail) do
    begin
      var lInterval: IwbContainerElementRef;
      if not Supports(lEvent.ElementByPath['Object\[0]\Interval'], IwbContainerElementRef, lInterval) then
        Continue;

      var lStart: Int64 := lInterval.ElementNativeValues['Min'];
      var lEnd: Int64 := lInterval.ElementNativeValues['Max'];

      var lAbsolute := lEvent.ElementByPath['Object\[0]\Absolute'];
      if Assigned(lAbsolute) and (lAbsolute.NativeValue <> 0) then
      begin
        var lTicks: Single := wbREFLControllerDuration(lEvent) * lTicksPerSecond;

        if (lTicks > 0) and (lTicks < High(Integer)) then
        begin
          var lNewEnd: Int64 := lStart + Max(1, Trunc(lTicks));

          if (lNewEnd <> lEnd) and lInterval.ContextObj.BeginInternalEdit(True) then
          try
            lInterval.ElementNativeValues['Max'] := lNewEnd;
            lEnd := lNewEnd;
          finally
            wbEndInternalEdit;
          end;
        end;
      end;

      lMax := Max(lMax, lEnd);
    end;

    if lSequence.ElementEditValues['Play Mode'] = 'SegmentLoop' then
    begin
      var lMarker := wbREFLLoopMarker(lTail);
      if Assigned(lMarker) then
      begin
        var lInterval := lMarker.ElementByPath['Object\[0]\Interval'] as IwbContainerElementRef;

        lMin := lInterval.ElementNativeValues['Min'];
        lMax := lInterval.ElementNativeValues['Max'];
      end;
    end;

    var lSegment := lSequence.ElementByName['Loop Segment'] as IwbContainerElementRef;
    if (lSegment.ElementNativeValues['Min'] = lMin) and
       (lSegment.ElementNativeValues['Max'] = lMax)
    then
      Continue;

    if lSegment.ContextObj.BeginInternalEdit(True) then
    try
      lSegment.ElementNativeValues['Min'] := lMin;
      lSegment.ElementNativeValues['Max'] := lMax;
    finally
      wbEndInternalEdit;
    end;
  end;
end;

{>>> Reflection Parent Helpers <<<} //14

function wbREFLIsReference(const aElement: IwbElement): Boolean;
begin
  if IndexStr(aElement.Name, wbREFLTypeValues) >= 0 then
    Exit(True);

  var lValueDef := aElement.ResolvedValueDef;
  Result := Assigned(lValueDef) and (dfCanContainFormID in lValueDef.DefFlags);
end;

procedure wbREFLRemoveEntries(const aList: IwbContainerElementRef);
begin
  while aList.ElementCount > 0 do
    aList.Elements[Pred(aList.ElementCount)].Remove;
end;

function wbREFLCopyValue(const aTarget, aSource: IwbElement): Boolean;
begin
  Result := True;

  var lTarget := wbREFLUnionMember(aTarget);
  var lSource := wbREFLUnionMember(aSource);

  var lTargets, lSources: IwbContainerElementRef;
  var lList, lSourceList: IwbArray;
  if Supports(lTarget, IwbArray, lList) and
     Supports(lSource, IwbArray, lSourceList)
  then
  begin
    lTargets := lList as IwbContainerElementRef;
    lSources := lSourceList as IwbContainerElementRef;
    wbREFLRemoveEntries(lTargets);

    for var lIndex := 0 to Pred(lSources.ElementCount) do
    begin
      var lSourceEntry := lSources.ElementByMemoryOrder[lIndex];
      var lEntry := lTargets.Assign(wbAssignAdd, nil, False);

      if not wbREFLCopyValue(lEntry, lSourceEntry) then
        Result := False;

      var lTail := lList.LinkedEntry[lEntry];
      var lSourceTail := lSourceList.LinkedEntry[lSourceEntry];
      if Assigned(lTail) and
         Assigned(lSourceTail) and
         not wbREFLCopyValue(lTail, lSourceTail)
      then
        Result := False;
    end;

    Exit;
  end;

  if Supports(lTarget, IwbContainerElementRef, lTargets) and
     Supports(lSource, IwbContainerElementRef, lSources) and
     (lTargets.ElementCount > 0)
  then
  begin
    for var lIndex := 0 to Pred(lTargets.ElementCount) do
    begin
      var lSourceMember := lSources.ElementByName[lTargets.Elements[lIndex].Name];

      if Assigned(lSourceMember) and
         not wbREFLCopyValue(lTargets.Elements[lIndex], lSourceMember)
      then
        Result := False;
    end;

    Exit;
  end;

  if IndexStr(lTarget.Name, wbREFLTypeValues) >= 0 then
    lTarget.EditValue := lSource.EditValue
  else
  if wbREFLIsReference(lTarget) then
  begin
    lTarget.Assign(wbAssignThis, lSource, False);
    Result := (lTarget.NativeValue <> 0) or (lSource.NativeValue = 0);
  end
  else
  begin
    var lData := lSource as IwbDataContainer;

    if Assigned(lData.DataBasePtr) then
      (lTarget as IwbDataContainer).CopyFrom(lData.DataBasePtr, lData.DataSize)
    else
      lTarget.SetToDefault;
  end;
end;

function wbREFLDiffFieldDefs(const aDef: IwbDef): IwbUnionDef;
begin
  Result := nil;
  var lObject, lField: IwbStructDef;
  if not Supports(aDef, IwbStructDef, lObject) then
    Exit;

  var lFields: IwbArrayDef;
  if (
       Supports(lObject.MembersByName['Fields'], IwbArrayDef, lFields) or
       Supports(lObject.MembersByName['Diffs'], IwbArrayDef, lFields)
     ) and
     Supports(lFields.Element, IwbStructDef, lField)
  then
    Supports(lField.Members[1], IwbUnionDef, Result);
end;

function wbREFLFieldValue(const aObject: IwbElement; const aName: string): IwbElement;
begin
  Result := nil;
  var lFields := wbREFLDiffList(aObject);
  if Assigned(lFields) then
  begin
    var lField := wbREFLDiffField(lFields, aName);

    if not Assigned(lField) then
      Exit;

    Result := wbREFLUnionMember(lField.Elements[1]);
  end else
    Result := (aObject as IwbContainerElementRef).ElementByName[aName];

  var lContainer := aObject.ContainingSubRecord as IwbContainerElementRef;
  while Assigned(lContainer) do
  begin
    var lChunk := lContainer.ElementByName[aName];
    if not Assigned(lChunk) then
      Exit;

    Result := wbREFLUnionMember(lChunk);
    lContainer := Result as IwbContainerElementRef;
  end;
end;

function wbREFLFieldValues(const aObjects: TArray<IwbElement>; const aName: string): TArray<IwbElement>;
begin
  Result := nil;
  for var lObject in aObjects do
  begin
    var lValue := wbREFLFieldValue(lObject, aName);
    if not Assigned(lValue) then
      Continue;

    Result := Result + [lValue];
    if not Assigned(wbREFLDiffList(lValue)) then
      Exit;
  end;
end;

function wbREFLSameValue(const aValue, aOther: IwbElement): Boolean;
begin
  var lValue := wbREFLUnionMember(aValue);
  var lOther := wbREFLUnionMember(aOther);

  var lValues, lOthers: IwbContainerElementRef;
  var lList, lOtherList: IwbArray;
  if Supports(lValue, IwbArray, lList) and Supports(lOther, IwbArray, lOtherList) then
  begin
    lValues := lList as IwbContainerElementRef;
    lOthers := lOtherList as IwbContainerElementRef;

    if lValues.ElementCount <> lOthers.ElementCount then
      Exit(False);

    for var lIndex := 0 to Pred(lValues.ElementCount) do
    begin
      var lEntry := lValues.ElementByMemoryOrder[lIndex];
      var lOtherEntry := lOthers.ElementByMemoryOrder[lIndex];
      if not wbREFLSameValue(lEntry, lOtherEntry) then
        Exit(False);

      var lTail := lList.LinkedEntry[lEntry];
      var lOtherTail := lOtherList.LinkedEntry[lOtherEntry];
      if Assigned(lTail) and
         Assigned(lOtherTail) and
         not wbREFLSameValue(lTail, lOtherTail)
      then
        Exit(False);
    end;

    Exit(True);
  end;

  if Supports(lValue, IwbContainerElementRef, lValues) and
     Supports(lOther, IwbContainerElementRef, lOthers) and
     (lValues.ElementCount > 0)
  then
  begin
    for var lIndex := 0 to Pred(lValues.ElementCount) do
    begin
      var lMember := lValues.Elements[lIndex];
      var lOtherMember := lOthers.ElementByName[lMember.Name];

      if Assigned(lOtherMember) and not wbREFLSameValue(lMember, lOtherMember) then
        Exit(False);
    end;
    Exit(True);
  end;

  if wbREFLIsReference(lValue) then
    Exit(lValue.EditValue = lOther.EditValue);

  var lData := lValue as IwbDataContainer;
  var lOtherData := lOther as IwbDataContainer;

  Result :=
    (lData.DataSize = lOtherData.DataSize) and
    (Assigned(lData.DataBasePtr) = Assigned(lOtherData.DataBasePtr)) and
    (
      not Assigned(lData.DataBasePtr) or
      CompareMem(lData.DataBasePtr, lOtherData.DataBasePtr, lData.DataSize)
    );
end;

function wbREFLSameField(const aDef: IwbDef; const aValues, aOthers: TArray<IwbElement>): Boolean;
begin
  var lFieldDefs := wbREFLDiffFieldDefs(aDef);
  if not Assigned(lFieldDefs) then
    Exit(
      (Length(aValues) < 1) or
      ((Length(aOthers) > 0) and wbREFLSameValue(aValues[0], aOthers[0]))
    );

  for var lIndex := 0 to Pred(lFieldDefs.MemberCount) do
  begin
    var lName := lFieldDefs.Members[lIndex].Name;
    if (lName <> 'Parent') and
       not wbREFLSameField(lFieldDefs.Members[lIndex], wbREFLFieldValues(aValues, lName), wbREFLFieldValues(aOthers, lName))
    then
      Exit(False);
  end;

  Result := True;
end;

procedure wbREFLAddDiffFields(const aObject: IwbElement; const aValues, aOthers: TArray<IwbElement>);
begin
  var lFields := wbREFLDiffList(aObject);
  var lFieldDefs := wbREFLDiffFieldDefs(aObject.ValueDef);
  for var lIndex := 0 to Pred(lFieldDefs.MemberCount) do
  begin
    var lName := lFieldDefs.Members[lIndex].Name;
    if lName = 'Parent' then
      Continue;

    var lValues := wbREFLFieldValues(aValues, lName);
    var lOthers := wbREFLFieldValues(aOthers, lName);
    if wbREFLSameField(lFieldDefs.Members[lIndex], lValues, lOthers) then
      Continue;

    (lFields.Assign(wbAssignAdd, nil, False) as IwbContainerElementRef).Elements[0].EditValue := lName;

    var lValue := wbREFLFieldValue(aObject, lName);
    if Assigned(wbREFLDiffList(lValue)) then
      wbREFLAddDiffFields(lValue, lValues, lOthers)
    else
      wbREFLCopyValue(lValue, lValues[0]);
  end;
end;

function wbREFLCopyFields(const aObject: IwbElement; const aDef: IwbDef; const aValues: TArray<IwbElement>): Boolean;
begin
  Result := True;
  var lFieldDefs := wbREFLDiffFieldDefs(aDef);
  for var lIndex := 0 to Pred(lFieldDefs.MemberCount) do
  begin
    var lName := lFieldDefs.Members[lIndex].Name;
    var lValues := wbREFLFieldValues(aValues, lName);
    if (lName = 'Parent') or (Length(lValues) < 1) then
      Continue;

    var lValue := wbREFLFieldValue(aObject, lName);
    if Assigned(wbREFLDiffFieldDefs(lFieldDefs.Members[lIndex])) then begin
      if not wbREFLCopyFields(lValue, lFieldDefs.Members[lIndex], lValues) then
        Result := False;
    end else if not wbREFLCopyValue(lValue, lValues[0]) then
      Result := False;
  end;
end;

function wbREFLDiffParent(const aReflection: IwbElement): IwbElement;
begin
  Result := nil;
  var lFields := wbREFLDiffList(wbREFLRoot(aReflection));
  while Assigned(lFields) and (lFields.ElementCount > 0) do
  begin
    var lField := lFields.Elements[0] as IwbContainerElementRef;
    if lField.Elements[0].NativeValue <> 0 then
      Exit;

    var lObject := wbREFLUnionMember(lField.Elements[1]);
    lFields := wbREFLDiffList(lObject);

    if not Assigned(lFields) then
      Result := (lObject as IwbContainerElementRef).ElementByName['Parent'];
  end;
end;

function wbREFLParentObjects(const aRecord: IwbMainRecord; const aParent: IwbElement; out aProblem: string): TArray<IwbElement>;
begin
  Result := nil;
  aProblem := '';

  var lRecords: TArray<IwbMainRecord> := [aRecord.MasterOrSelf];
  var lLink := aParent;

  while True do begin
    var lParent: IwbMainRecord;
    if not Assigned(lLink) or not Supports(lLink.LinksTo, IwbMainRecord, lParent) or (lParent.Signature <> aRecord.Signature) then begin
      aProblem := 'the parent can not be found';
      Exit(nil);
    end;

    for var lRecord in lRecords do
      if lRecord.Equals(lParent.MasterOrSelf) then begin
        aProblem := lParent.Name + ' would be its own parent';
        Exit(nil);
      end;

    lRecords := lRecords + [lParent.MasterOrSelf];

    lParent := lParent.HighestOverrideVisibleForFile[aRecord._File];

    var lFull := lParent.ElementBySignature[REFL];
    var lObject: IwbElement :=
    if Assigned(lFull) then
      wbREFLRoot(lFull)
    else
      wbREFLRoot(lParent.ElementBySignature[RDIF]);

    if not Assigned(lObject) then
    begin
      aProblem := lParent.Name + ' has no reflection data';
      Exit(nil);
    end;

    Result := Result + [lObject];

    if Assigned(lFull) then
      Exit;

    lLink := lParent.ElementBySignature[RFDP];
  end;
end;

procedure wbREFLSetDiffParent(const aReflection: IwbElement; const aFormID: Variant);
begin
  var lObject: IwbElement;
  var lFields := wbREFLDiffList(wbREFLRoot(aReflection));

  repeat
    var lField: IwbContainerElementRef := nil;

    if lFields.ElementCount > 0 then
      lField := lFields.Elements[0] as IwbContainerElementRef;

    if not Assigned(lField) or (lField.Elements[0].NativeValue <> 0) then
      lField := lFields.Assign(wbAssignAdd, nil, False) as IwbContainerElementRef;

    lObject := wbREFLUnionMember(lField.Elements[1]);
    lFields := wbREFLDiffList(lObject);
  until not Assigned(lFields);

  (lObject as IwbContainerElementRef).ElementNativeValues['Parent'] := aFormID;
end;

function wbREFLUpdateParent(const aRecord: IwbElement; aNewParent: Boolean): string;
var
  lRecord : IwbMainRecord;

  procedure SetParent(aFormID: Int64);
  begin
    var lParent := lRecord.ElementBySignature[RFDP];

    if not Assigned(lParent) then
      lParent := lRecord.Add('RFDP', True);

    lParent.NativeValue := aFormID;
  end;

begin
  Result := '';

  if wbIsInternalEdit or not Supports(aRecord, IwbMainRecord, lRecord) or lRecord.IsDeleted then
    Exit;

  var lFull := lRecord.ElementBySignature[REFL];
  var lDiff := lRecord.ElementBySignature[RDIF];
  var lParent := lRecord.ElementBySignature[RFDP];
  var lDiffParent := wbREFLDiffParent(lDiff);

  var lParentID: Int64 := 0;

  if Assigned(lParent) then
    lParentID := lParent.NativeValue;

  var lDiffParentID: Int64 := 0;

  if Assigned(lDiffParent) then
    lDiffParentID := lDiffParent.NativeValue;

  if not Assigned(lDiff) then
  begin
    if not Assigned(lFull) or (lParentID = 0) then
      Exit;
  end
  else
  if not Assigned(lFull) and (lParentID = lDiffParentID) then
    Exit;

  if lRecord.ContextObj.BeginInternalEdit(True) then
  try
    lRecord.BeginUpdate;
    try
      if Assigned(lFull) and Assigned(lDiff) then
      begin
        if lDiffParentID = 0 then
        begin
          if lParentID = 0 then
            Result := 'an RDIF needs a Reflection Parent';

          lDiff.Remove;
          lDiff := nil;
        end
        else
        if lParentID <> 0 then
        begin
          Result := 'a record with a Reflection Parent can not have a REFL';
          lFull.Remove;
          lFull := nil;
        end
        else
        begin
          if Length(wbREFLParentObjects(lRecord, lDiffParent, Result)) > 0 then
          begin
            SetParent(lDiffParentID);
            lFull.Remove;
          end
          else
            lDiff.Remove;

          Exit;
        end;

        if lParentID = lDiffParentID then
          Exit;
      end;

      var lParents: TArray<IwbElement> := nil;
      if lParentID <> 0 then
      begin
        lParents := wbREFLParentObjects(lRecord, lParent, Result);

        if Length(lParents) < 1 then
        begin
          if not aNewParent then
            if Assigned(lFull) then
              lParent.Remove
            else
              SetParent(lDiffParentID);

          Exit;
        end;
      end;

      if not Assigned(lFull) and (lDiffParentID <> 0) then
      begin
        var lOldParents := wbREFLParentObjects(lRecord, lDiffParent, Result);
        if Length(lOldParents) > 0 then begin
          var lObject: IwbElement := wbREFLRoot(lDiff);
          var lValues: TArray<IwbElement> := [lObject];

          lValues := lValues + lOldParents;
          lFull := lRecord.Add('REFL', True);

          if not wbREFLCopyFields(wbREFLRoot(lFull), lObject.ValueDef, lValues) then begin
            Result := 'some values of the old parent need another master in ' + lRecord._File.FileName;
            lFull.Remove;
          end;
        end
        else
        if lParentID <> 0 then
        begin
          wbProgress('Reflection data of [%s]: %s, so all that is not in RDIF comes from the new parent', [lRecord.FullPath, Result]);
          Result := '';
        end;

        if Result <> '' then
        begin
          if not aNewParent then
            SetParent(lDiffParentID);

          Exit;
        end;
      end;

      if lParentID = 0 then
      begin
        lDiff.Remove;
        lDiff := nil;
      end
      else
      begin
        if Assigned(lFull) then
        begin
          if Assigned(lDiff) then
            wbREFLRemoveEntries(wbREFLDiffList(wbREFLRoot(lDiff)))
          else
            lDiff := lRecord.Add('RDIF', True);

          var lObject: IwbElement := wbREFLRoot(lFull);

          wbREFLAddDiffFields(wbREFLRoot(lDiff), [lObject], lParents);
          lFull.Remove;
        end;

        wbREFLSetDiffParent(lDiff, lParentID);
      end;
    finally
      lRecord.EndUpdate;
    end;
  finally
    wbEndInternalEdit;
  end;

  if Assigned(lDiff) then
    wbREFLUpdateClasses(lDiff)
  else
    wbREFLUpdateClasses(lFull);
end;

{>>> To String Helpers <<<} //4

function wbREFLHasError(const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aElement) then
    Exit;

  var lCheck := aElement.Check;
  if (Pos('<Error', lCheck) > 0) or
     (
       (lCheck <> '') and
       (Pos('<Warning', lCheck) < 1)
     )
  then
    Exit(True);

  var lContainer: IwbContainer;
  if Supports(aElement, IwbContainer, lContainer) then
    for var lIndex := 0 to Pred(lContainer.ElementCount) do
      if wbREFLHasError(lContainer.Elements[lIndex]) then
        Exit(True);
end;

function wbREFLIsCheck(const aElement: IwbElement; aType: TwbCallbackType; out aContainer: IwbContainerElementRef): Boolean;
begin
  Result :=
    (aType = ctCheck) and
    Supports(aElement, IwbContainerElementRef, aContainer) and
    (aElement.ElementType <> etUnion);
end;

function wbREFLPickList(const aTexts: TArray<string>): string;
begin
  Result := '';
  if Length(aTexts) > 0 then
    Result := '"' + string.Join('","', aTexts) + '"';
end;

procedure wbREFLReport(var aValue: string; const aMessage: string);
begin
  if aValue <> '' then
    aValue := aValue + '; ';

  aValue := aValue + '<' + aMessage + '>';
end;

{>>> After Set Callbacks <<<} //15

function wbREFLCurveAfterSet(const aWhat: string): TwbAfterSetCallback;
begin
  var lWhat := aWhat;

  Result :=
    procedure(const aElement: IwbElement; const aOldValue, aNewValue: Variant)
    begin
      var lCurve: IwbContainerElementRef;

      if wbIsInternalEdit or VarSameValue(aOldValue, aNewValue) or
         not Supports(aElement.Container, IwbContainerElementRef, lCurve)
      then
        Exit;

      var lMin: Double := lCurve.ElementNativeValues['Min ' + lWhat];
      var lMax: Double := lCurve.ElementNativeValues['Max ' + lWhat];

      if lMin >= lMax then
      begin
        var lOldValue: Double := aOldValue;
        var lIsMin := aElement.Name = 'Min ' + lWhat;
        var lDistance := if lIsMin then (lMax - lOldValue) else (lOldValue - lMin);

        if lDistance <= 0 then
          lDistance := 1;

        if lIsMin then
          lCurve.ElementNativeValues['Max ' + lWhat] := lMin + lDistance
        else
          lCurve.ElementNativeValues['Min ' + lWhat] := lMax - lDistance;
      end;

      if lWhat = 'Input' then
        if aElement.ContextObj.BeginInternalEdit(True) then
        try
          lCurve.ElementNativeValues['Input Distance'] := lCurve.ElementNativeValues['Max Input'] - lCurve.ElementNativeValues['Min Input'];
        finally
          wbEndInternalEdit;
        end;
    end;
end;

procedure wbREFLDiffFieldsAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  var lFields: IwbContainerElementRef;
  if not Supports(aElement, IwbContainerElementRef, lFields) then
    Exit;

  var lCount := lFields.ElementCount;
  var lSorted: TArray<IwbContainer>;

  SetLength(lSorted, lCount);

  for var lIndex := 0 to Pred(lCount) do
  begin
    var lField := lFields.Elements[lIndex] as IwbContainer;
    var lPos := lIndex;
    while (lPos > 0) and
          (lSorted[Pred(lPos)].Elements[0].NativeValue > lField.Elements[0].NativeValue)
    do
    begin
      lSorted[lPos] := lSorted[Pred(lPos)];
      Dec(lPos);
    end;

    lSorted[lPos] := lField;
  end;

  for var lIndex := 1 to Pred(lCount) do
    if lSorted[lIndex].Elements[0].NativeValue = lSorted[Pred(lIndex)].Elements[0].NativeValue then
    begin
      if lSorted[lIndex].MemoryOrder < lSorted[Pred(lIndex)].MemoryOrder then
        lSorted[lIndex].Remove
      else
        lSorted[Pred(lIndex)].Remove;

      Exit;
    end;

  for var lIndex := 0 to Pred(lCount) do
    if lSorted[lIndex].MemoryOrder <> lIndex then
    begin
      for var lPos := 0 to Pred(lCount) do
        lFields.MoveElementTo(lSorted[lPos], lPos);

      Break;
    end;

  var lReflection := wbREFLCompleteReflection(aElement);
  if Assigned(lReflection) and (lReflection.ElementCount > 0) then
    wbUpdateSameParentUnions(lReflection.Elements[0], False, True);
end;

procedure wbREFLValueAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) or VarSameValue(aOldValue, aNewValue) then
    Exit;

  wbUpdateSameParentUnions(aElement, aOldValue, aNewValue);

  var lContainer: IwbContainerElementRef;
  if not Supports(aElement.Container, IwbContainerElementRef, lContainer) or (lContainer.ElementCount < 2) then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    lContainer.Elements[1].SetToDefault;
  finally
    wbEndInternalEdit;
  end;
end;

procedure wbREFLDiffFieldNameAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if VarSameValue(aOldValue, aNewValue) then
    Exit;

  wbREFLValueAfterSet(aElement, aOldValue, aNewValue);

  if Assigned(aElement.Container) and (esConstructionComplete in aElement.Container.ElementStates) then
    wbREFLDiffFieldsAfterSet(aElement.Container.Container, aOldValue, aNewValue);
end;

procedure wbREFLDiffValueAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  var lValue: IwbContainer;
  if not Supports(aElement, IwbContainer, lValue) or (lValue.ElementCount > 0) then
    Exit;

  var lValueDef := aElement.ResolvedValueDef;
  if Assigned(lValueDef) then
    lValueDef.AfterSet(aElement, aOldValue, aNewValue);
end;

procedure wbREFLFalloffAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  var lFog: IwbContainerElementRef;
  if not Assigned(aElement) or not Supports(aElement.Container, IwbContainerElementRef, lFog) then
    Exit;

  var lStart: Double := lFog.ElementNativeValues['Edge Falloff Start'];
  var lEnd: Double := lFog.ElementNativeValues['Edge Falloff End'];
  if lStart > lEnd then
    if aElement.Name = 'Edge Falloff Start' then
      lFog.ElementNativeValues['Edge Falloff End'] := lStart
    else
      lFog.ElementNativeValues['Edge Falloff Start'] := lEnd;
end;

procedure wbREFLForceAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  var lForce: IwbContainerElementRef;
  if not Assigned(aElement) or not Supports(aElement.Container, IwbContainerElementRef, lForce) or
     (lForce.ElementEditValues['Channel'] <> 'CHANNEL_WIND')
  then
    Exit;

  var lSpeed: Double := lForce.ElementNativeValues['Speed'];
  if lSpeed < 0 then
    lForce.ElementNativeValues['Speed'] := 0
  else if lSpeed > 1 then
    lForce.ElementNativeValues['Speed'] := 1;
end;

function wbREFLIntervalAfterSet(aLength: Integer): TwbAfterSetCallback;
begin
  Result :=
    procedure(const aElement: IwbElement; const aOldValue, aNewValue: Variant)
    begin
      var lInterval: IwbContainerElementRef;
      if VarSameValue(aOldValue, aNewValue) or
         not Supports(aElement.Container, IwbContainerElementRef, lInterval)
      then
        Exit;

      var lMin: Int64 := lInterval.ElementNativeValues['Min'];
      var lMax: Int64 := lInterval.ElementNativeValues['Max'];

      var lIsInOrder :=
      if aLength > 0 then
        (lMin < lMax)
      else
        (lMin = lMax);

      if lIsInOrder then
        Exit;

      var lOldValue: Int64 := aOldValue;
      var lIsMin := aElement.Name = 'Min';
      var lLength: Int64 := 0;

      if aLength > 0 then
      begin
        lLength :=
        if lIsMin then
          (lMax - lOldValue)
        else
          (lOldValue - lMin);

        if lLength < 1 then
          lLength := 1;
      end;

      if lIsMin then
        lInterval.ElementNativeValues['Max'] := lMin + lLength
      else
      if lMax >= lLength then
        lInterval.ElementNativeValues['Min'] := lMax - lLength
      else
      begin
        lInterval.ElementNativeValues['Min'] := 0;
        if lMax < 1 then
          lInterval.ElementNativeValues['Max'] := 1;
      end;
    end;
end;

procedure wbREFLMaterialPathAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) or VarSameValue(aOldValue, aNewValue) then
    Exit;

  var lOldPath := aElement.EditValue;
  var lNewPath := lOldPath.Replace('/', '\');

  if StartsText('Data\Materials\', lNewPath) then
    lNewPath := lNewPath.Substring(Length('Data\Materials\'))
  else if StartsText('Materials\', lNewPath) then
    lNewPath := lNewPath.Substring(Length('Materials\'));

  if lNewPath <> lOldPath then
    aElement.EditValue := lNewPath;
end;

procedure wbREFLNotZeroAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if Assigned(aElement) and (aElement.NativeValue = 0) then
    aElement.NativeValue := 1;
end;

procedure wbREFLRecordAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  var lProblem := wbREFLUpdateParent(aElement, False);
  if lProblem <> '' then
    wbProgress('Reflection data of [%s]: %s', [aElement.FullPath, lProblem]);
end;

procedure wbREFLParentAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  if not Assigned(aElement) or VarSameValue(aOldValue, aNewValue) then
    Exit;

  if wbCopyIsRunning > 0 then begin
    wbREFLRecordAfterSet(aElement.Container, aOldValue, aNewValue);
    Exit;
  end;

  var lProblem := wbREFLUpdateParent(aElement.Container, True);
  if lProblem = '' then
    Exit;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    aElement.NativeValue := aOldValue;
  finally
    wbEndInternalEdit;
  end;

  raise Exception.Create('The Reflection Parent can not be changed: ' + lProblem);
end;

function wbREFLRangeAfterSet(aMin, aMax: Int64): TwbAfterSetCallback;
begin
  Result :=
    procedure(const aElement: IwbElement; const aOldValue, aNewValue: Variant)
    begin
      if wbIsInternalEdit or not Assigned(aElement) then
        Exit;

      var lValue: Int64 := aElement.NativeValue;
      if lValue < aMin then
        aElement.NativeValue := aMin
      else
      if lValue > aMax then
        aElement.NativeValue := aMax;
    end;
end;

procedure wbREFLTicksAfterSet(const aElement: IwbElement; const aOldValue, aNewValue: Variant);
begin
  var lSequence: IwbContainerElementRef;
  if VarSameValue(aOldValue, aNewValue) or
     not Supports(aElement.Container, IwbContainerElementRef, lSequence)
  then
    Exit;

  if aNewValue = 0 then
  begin
    aElement.NativeValue := 1;
    Exit;
  end;

  if aElement.ContextObj.BeginInternalEdit(True) then try
    lSequence.ElementNativeValues['Reciprocal Tick Rate'] := 1 / aNewValue;
  finally
    wbEndInternalEdit;
  end;
end;

function wbREFLTypesAfterSet(const aTypes: TArray<string>; const aListName: string = ''): TwbAfterSetCallback;
begin
  var lTypes: TArray<string>;

  SetLength(lTypes, Length(aTypes));

  for var lIndex := Low(aTypes) to High(aTypes) do
    lTypes[lIndex] := aTypes[lIndex];

  Result :=
    procedure(const aElement: IwbElement; const aOldValue, aNewValue: Variant)
    begin
      if lTypes[High(lTypes)] = 'Ref' then
        wbREFLUpdateMetadata(aElement);

      var lEntries, lChunk: IwbContainerElementRef;
      if not Supports(aElement, IwbContainerElementRef, lEntries) or
         not Supports(aElement.Container, IwbContainerElementRef, lChunk)
      then
        Exit;

      if aListName <> '' then
        lChunk := lChunk.ElementByName[aListName] as IwbContainerElementRef;

      var lIsEmpty := lEntries.ElementCount < 1;
      if lIsEmpty = (lChunk.Elements[0].NativeValue = wbREFLNull) then
        Exit;

      if aElement.ContextObj.BeginInternalEdit(True) then
      try
        for var lIndex := 0 to High(lTypes) do
          if lIsEmpty then
            lChunk.Elements[lIndex].EditValue := 'Null'
          else
            lChunk.Elements[lIndex].EditValue := lTypes[lIndex];
      finally
        wbEndInternalEdit;
      end;

      wbREFLUpdateClasses(aElement);
    end;
end;

{>>> Count Callbacks <<<} //1

function wbREFLTailCount(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Cardinal;
begin
  Result := 0;

  var lEntries := wbREFLTailList(aElement);

  if Assigned(lEntries) then
    Result := lEntries.ElementCount;
end;

{>>> Set To Default Callbacks <<<} //5

function wbREFLExactDefault(aValue: Double): TwbSetToDefaultCallback;
begin
  Result :=
    function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean
    begin
      Result := Assigned(aBasePtr);

      if Result then
        PSingle(aBasePtr)^ := aValue;
    end;
end;

function wbREFLNewEventMax(aLength: Integer): TwbSetToDefaultCallback;
begin
  Result :=
    function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean
    begin
      Result := False;

      var lInterval: IwbContainerElementRef;

      if not Assigned(aBasePtr) or
         not Assigned(aElement) or
         (wbCopyIsRunning > 0) or
         not Supports(aElement.Container, IwbContainerElementRef, lInterval)
      then
        Exit;

      var lMax: Int64 := lInterval.ElementNativeValues['Min'];
      if aLength > 0 then
      begin
        var lLength: Int64 := aLength;
        var lSequence := wbREFLSequence(aElement);

        if Assigned(lSequence) then
          lLength := lSequence.ElementNativeValues['Ticks Per Second'];

        lMax := lMax + lLength;
      end;

      Result := True;
      PCardinal(aBasePtr)^ := lMax;
    end;
end;

function wbREFLNewEventMin(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean;
begin
  Result := False;
  if not Assigned(aBasePtr) or not Assigned(aElement) or (wbCopyIsRunning > 0) then
    Exit;

  var lEvent := wbREFLListEntry(aElement);
  if not Assigned(lEvent) or
     not Assigned(lEvent.Container)
  then
    Exit;

  var lEvents := lEvent.Container;

  var lMin: Int64 := 0;
  for var lIndex := 0 to Pred(lEvents.ElementCount) do
  begin
    var lOther: IwbContainerElementRef;
    if not Supports(lEvents.Elements[lIndex], IwbContainerElementRef, lOther) or
       lOther.Equals(lEvent)
    then
      Continue;

    var lEnd := lOther.ElementByPath['Object\[0]\Interval\Max'];

    if Assigned(lEnd) then
    begin
      var lTick: Int64 := lEnd.NativeValue;

      lMin := Max(lMin, Succ(lTick));
    end;
  end;

  Result := lMin > 0;

  if Result then
    PCardinal(aBasePtr)^ := lMin;
end;

function wbREFLNewID(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean;
begin
  Result := Assigned(aBasePtr);

  if Result then
    PCardinal(aBasePtr)^ := TGUID.NewGuid.D1;
end;

function wbREFLNewIDFile(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean;
begin
  Result := wbREFLNewID(aBasePtr, aEndPtr, aElement);

  if Result then
    PCardinal(aBasePtr)^ := $A0000000 or (PCardinal(aBasePtr)^ and $07FFFFFF);
end;

{>>> Stored FormIDs Callbacks <<<} //1

function wbREFLStoredFormIDs(aBasePtr, aEndPtr: Pointer; out aOffsets: TArray<Integer>): Boolean;
begin
  var lReader: TwbReflectionReader;
  Result := lReader.Read(aBasePtr, aEndPtr, aOffsets);
end;

{>>> To Integer Callbacks <<<} //1

function wbREFLStringToInt(const aString: string; const aElement: IwbElement): Int64;
begin
  Result := 0;
  if (aString = '') or not Assigned(aElement) then
    Exit;

  var lType := IndexText(aString, wbREFLTypes);
  if lType >= 0 then
    Exit(lType + Low(wbREFLTypes) - 256);

  var lReflection: IwbContainerElementRef;

  if Supports(aElement.ContainingSubRecord, IwbContainerElementRef, lReflection) then
    Result := wbREFLClassID(lReflection, aString);
end;

{>>> To String Callback Functions <<<} //1

function wbREFLStringToStr(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string;
begin
  Result := '';
  if not Assigned(aElement) or
     not (aType in [ctToEditValue, ctToSortKey, ctToStr, ctToSummary, ctCheck])
  then
    Exit;

  if aInt < 0 then
  begin
    var lIndex := Integer(aInt) + 256;
    if (lIndex >= Low(wbREFLTypes)) and (lIndex <= High(wbREFLTypes)) then
      Result := wbREFLTypes[lIndex];

    if Result = '' then
      Exit('<Warning: Unknown Type>');

    if aType = ctCheck then
      Result := '';

    Exit;
  end;

  var lReflection, lStrings: IwbContainerElementRef;

  if not Supports(aElement.ContainingSubRecord, IwbContainerElementRef, lReflection) or
     (lReflection.ElementCount < 2) or
     not Supports(lReflection.Elements[1], IwbContainerElementRef, lStrings) or
     (lStrings.ElementCount < 1)
  then
    Exit;

  var lStringTable := lStrings.Elements[0] as IwbDataContainer;

  var lBasePtr : PAnsiChar := lStringTable.DataBasePtr;
  var lEndPtr  : PAnsiChar := lStringTable.DataEndPtr;

  if aInt >= lEndPtr - lBasePtr then
    Exit('<Warning: Offset outside String Table>');

  if aType = ctCheck then
    Exit;

  var lStringPtr : PAnsiChar := @lBasePtr[aInt];
  var lLength := 0;
  while (lStringPtr + lLength < lEndPtr) and (lStringPtr[lLength] <> #0) do
    Inc(lLength);

  var lString : AnsiString;

  SetString(lString, lStringPtr, lLength);

  Result := string(lString);
end;

{>>> To String Callback Procedures <<<} //11

procedure wbREFLCurveToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  var lCurve: IwbContainerElementRef;
  if not wbREFLIsCheck(aElement, aType, lCurve) then
    Exit;

  if lCurve.ElementNativeValues['Max Input'] <= lCurve.ElementNativeValues['Min Input'] then
    wbREFLReport(aValue, 'Error: Max Input must be above Min Input');

  if lCurve.ElementNativeValues['Max Value'] <= lCurve.ElementNativeValues['Min Value'] then
    wbREFLReport(aValue, 'Error: Max Value must be above Min Value, the CK crashes when it shows this curve');
end;

procedure wbREFLDiffRGBAToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  var lColor: IwbContainerElementRef;
  if wbTrySetContainer(aElement, aType, lColor) then
    aValue := Format('RGBA(%s, %s, %s, %s)', [
      lColor.ElementSummaries['Red'],
      lColor.ElementSummaries['Green'],
      lColor.ElementSummaries['Blue'],
      lColor.ElementSummaries['Alpha']]);
end;

procedure wbREFLEventToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
var
  lEvent    : IwbContainerElementRef;
  lEntry    : IwbContainerElementRef;
  lMin      : Int64;
  lMax      : Int64;

  function GetInterval(const aEntry: IwbElement; out aMin, aMax: Int64): Boolean;
  begin
    var lOther, lInterval: IwbContainerElementRef;

    Result := Supports(aEntry, IwbContainerElementRef, lOther) and
              Supports(lOther.ElementByPath['Object\[0]\Interval'], IwbContainerElementRef, lInterval);

    if Result then
    begin
      aMin := lInterval.ElementNativeValues['Min'];
      aMax := lInterval.ElementNativeValues['Max'];
    end;
  end;

  procedure CheckOverlap;
  begin
    var lEvents := lEntry.Container;
    var lOwnIndex := lEvents.IndexOf(lEntry);

    for var lIndex := 0 to Pred(lEvents.ElementCount) do
    begin
      var lOtherMin, lOtherMax: Int64;
      if (lIndex = lOwnIndex) or not GetInterval(lEvents.Elements[lIndex], lOtherMin, lOtherMax) then
        Continue;

      if (lOtherMin > lMin) or ((lOtherMin = lMin) and (lIndex > lOwnIndex)) or (lOtherMax < lMin) then
        Continue;

      wbREFLReport(aValue, 'Error: Event overlaps with neighbor ' + lEvents.Elements[lIndex].Name);

      Exit;
    end;
  end;

  procedure CheckLifetimes(const aTrack: IwbElement);
  begin
    var lTrack := wbREFLTrack(aTrack);
    while Assigned(lTrack) do
    begin
      var lClass := wbREFLObjectClass(lTrack);
      for var lIndex := Low(wbREFLLifetimes) to High(wbREFLLifetimes) do
      begin
        if lClass <> 'BSSequence::' + wbREFLLifetimes[lIndex, 0] then
          Continue;

        var lIsInside := False;
        var lEvents: IwbContainerElementRef;
        var lTail := wbREFLEntryTail(lTrack);

        if Assigned(lTail) and Supports(lTail.ElementByPath['Events\Events'], IwbContainerElementRef, lEvents) then
          for var lEventIndex := 0 to Pred(lEvents.ElementCount) do
          begin
            var lOtherMin, lOtherMax: Int64;

            if GetInterval(lEvents.Elements[lEventIndex], lOtherMin, lOtherMax) and (lOtherMin <= lMin) and (lMax <= lOtherMax) then
              lIsInside := True;
          end;

        if not lIsInside then
          wbREFLReport(aValue, 'Error: Event is active outside ' + wbREFLLifetimes[lIndex, 1]);
      end;

      lTrack := wbREFLTrack(lTrack);
    end;
  end;

  procedure CheckValues;
  const
    cNames : array[0..6] of string = (
      'Value',
      'Start',
      'End',
      'Min',
      'Max',
      'Curve\Min Value',
      'Curve\Max Value'
    );

  begin
    var lIsOutside := False;
    var lTail := wbREFLEntryTail(lEntry);

    for var lIndex := Low(cNames) to High(cNames) do
    begin
      var lValue := lEvent.ElementByPath[cNames[lIndex]];

      if not Assigned(lValue) and Assigned(lTail) then
        lValue := lTail.ElementByPath[cNames[lIndex]];

      if Assigned(lValue) and ((lValue.NativeValue < 0) or (lValue.NativeValue > 1)) then
        lIsOutside := True;
    end;

    if lIsOutside then
      wbREFLReport(aValue, 'Error: Event contains values outside of the acceptable range for its track: 0 - 1');
  end;

  procedure CheckSubSequence(const aSequence: IwbContainerElementRef);
  begin
    var lName := lEvent.ElementEditValues['Sequence Name'];
    if (lName = '') or (lEvent.ElementNativeValues['External Form\External Form'] <> 0) then
      Exit;

    var lOwnEntry := wbREFLListEntry(aSequence);
    if SameText(lOwnEntry.ElementEditValues['Key'], lName) then
    begin
      wbREFLReport(aValue, 'Error: Sequence ' + lName + ' is referencing itself');
      Exit;
    end;

    var lSequences := lOwnEntry.Container;
    for var lIndex := 0 to Pred(lSequences.ElementCount) do
      if SameText((lSequences.Elements[lIndex] as IwbContainerElementRef).ElementEditValues['Key'], lName) then
        Exit;

    var lData := lSequences.Container.Container;
    var lForm: IwbContainerElementRef;

    if not Supports(lData.Elements[Pred(lData.IndexOf(lSequences.Container))], IwbContainerElementRef, lForm) then
      Exit;

    var lParent := lForm.ElementByPath['Map\Parent Form\Parent Form'];

    if not Assigned(lParent) then
      lParent := lForm.ElementByPath['Map\Object\[0]\Parent Form\Parent Form'];

    if Assigned(lParent) and (lParent.NativeValue = 0) then
      wbREFLReport(aValue, 'Warning: Sequence ' + lName + ' can''t be found (it should exist on this form or a parent form)');
  end;

  procedure CheckProperty(const aTrack: IwbContainerElementRef);
  begin
    var lIsWeighted := aTrack.ElementEditValues['Object\[0]\Weighted'] = 'True';
    if lIsWeighted and (lEvent.ElementEditValues['Value\Data Type'] <> 'Float') then
      wbREFLReport(aValue, 'Warning: SetPropertyEvent on weighted tracks currently only supports float binding types. Weighting will be ignored for this event');

    if lEvent.ElementEditValues['Mode'] <> 'ScaleDefaultValue' then
      Exit;

    if not lIsWeighted then
      wbREFLReport(aValue, 'Warning: SetPropertyEvent using mode ScaleDefaultValue will have no effect without a scale applied. Set the track to be Weighted or change the mode');

    if wbREFLObjectClass(aTrack) <> 'BSSequence::MaterialPropertyTrack' then
      wbREFLReport(aValue, 'Warning: SetPropertyEvent using mode ScaleDefaultValue is on a track type that does not support this mode currently');
  end;

begin
  if not wbREFLIsCheck(aElement, aType, lEvent) then
    Exit;

  lEntry := wbREFLListEntry(aElement);

  var lTrack: IwbContainerElementRef;

  if not GetInterval(lEntry, lMin, lMax) or
     not Supports(wbREFLTrack(lEntry), IwbContainerElementRef, lTrack)
  then
    Exit;

  if lMin > lMax then
    wbREFLReport(aValue, 'Error: Start may not exceed end');

  CheckOverlap;
  CheckLifetimes(lTrack);

  if Assigned(lEvent.ElementByName['Controller']) and
     (lEvent.ElementNativeValues['Absolute'] = 0)
  then
  begin
    var lDuration := wbREFLControllerDuration(lEntry);
    if (lDuration > 0) and not SameValue(lDuration, 1, 0.000001) then
      wbREFLReport(aValue, Format('Warning: The controller''s duration should be 1.0 but is currently %.2f', [lDuration]));
  end;

  var lTrackClass := wbREFLTrackClass(lEntry);
  if MatchText(lTrackClass, ['BSSequence::LightLensFlareVisiblityTrack', 'BSSequence::ProjectedDecalAlphaTrack']) then
    CheckValues;

  case IndexText(wbREFLObjectClass(lEntry), [
    {0} 'BSSequence::SetPropertyEvent',
    {1} 'BSSequence::SoundEvent',
    {2} 'BSSequence::PlaySubSequenceEvent',
    {3} 'BSSequence::LoopMarker',
    {4} 'BSSequence::MaterialFlipbookIndexGeneratorEvent'
  ]) of
    0: CheckProperty(lTrack);
    1: begin
      var lTail := wbREFLEntryTail(lEntry);
      if Assigned(lTail) and
         (lTail.ElementEditValues['Sound\Event Set\Start Event/Form'] = 'None') and
         (lTail.ElementNativeValues['Sound\Start Form\Start Form'] = 0)
      then
        wbREFLReport(aValue, 'Warning: Please pick a sound to play for this event');
    end;
    2: begin
      var lSequence := wbREFLSequence(lEntry);
      if Assigned(lSequence) then
        CheckSubSequence(lSequence);
    end;
    3: begin
      var lSequence := wbREFLSequence(lEntry);
      if Assigned(lSequence) and (lSequence.ElementEditValues['Play Mode'] <> 'SegmentLoop') then
        wbREFLReport(aValue, 'Warning: Please delete this Loop event, its only relevant for sequences set to SegmentLoop mode');
    end;
    4: begin
      var lSequence := wbREFLSequence(lEntry);
      if Assigned(lSequence) and (lSequence.ElementNativeValues['Should Rescale'] <> 0) then
        wbREFLReport(aValue, 'Error: Index generator events are not usable with sequences that rescale at runtime. Remove the generator event or disable rescaling for the owning sequence');
    end;
  end;
end;

procedure wbREFLMaterialsToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  var lComponent, lData, lMaterials, lMaterial: IwbContainerElementRef;
  if not wbREFLIsCheck(aElement, aType, lComponent) or
     (lComponent.ElementNativeValues['Apply External Emittance To All Materials'] = 0) or
     not Supports(aElement.Container, IwbContainerElementRef, lData) or
     not Supports(lData.ElementByName['Materials'], IwbContainerElementRef, lMaterials)
  then
    Exit;

  if lMaterials.ElementCount < 1 then
    wbREFLReport(aValue, 'Error: At least one material entry is required for external emittance apply to all option. Add an entry or disable the option')
  else if Supports(lMaterials.ElementByPath['[0]\Material'], IwbContainerElementRef, lMaterial) and
          (lMaterial.ElementEditValues['Material Path'] <> '') and
          (lMaterial.ElementEditValues['External Luminance Binding Name'] = '') and
          (lMaterial.ElementEditValues['External Color Binding Name'] = '')
  then
    wbREFLReport(aValue, 'Error: Please choose a valid binding name for either/both external luminance or color');
end;

function wbREFLNotEmptyToStr(const aMessage: string): TwbToStrCallback;
begin
  Result :=
    procedure(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType)
    begin
      if (aType = ctCheck) and Assigned(aElement) and (aElement.EditValue = '') then
        wbREFLReport(aValue, aMessage);
    end;
end;

procedure wbREFLPropertyToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (aType in [ctToStr, ctToSummary]) then
    Exit;

  var lEntry, lTail: IwbContainerElementRef;
  var lEntries: IwbArray;
  var lPath: IwbContainer;
  if not Supports(aElement, IwbContainerElementRef, lEntry) or
     not Supports(aElement.Container, IwbArray, lEntries) or
     not Supports(lEntries.LinkedEntry[aElement], IwbContainerElementRef, lTail) or
     not Supports(lTail.ElementByPath['Path\Path'], IwbContainer, lPath)
  then
    Exit;

  aValue := '';

  for var lIndex := 0 to Pred(lPath.ElementCount) do
    aValue := aValue + '\' + lPath.Elements[lIndex].Value;

  Delete(aValue, 1, 1);

  if aValue <> '' then
    aValue := aValue + ': ';

  for var lIndex := 0 to Pred(lEntry.ElementCount) do
    if not lEntry.Elements[lIndex].DontShow then
      aValue := aValue + lEntry.Elements[lIndex].Summary;
end;

procedure wbREFLSequenceToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
const
  cGameTicks = 900;
begin
  var lSequence: IwbContainerElementRef;
  if not wbREFLIsCheck(aElement, aType, lSequence) then
    Exit;

  var lTail := wbREFLEntryTail(wbREFLListEntry(aElement));
  if not Assigned(lTail) then
    Exit;

  var lTicksPerSecond: Int64 := lSequence.ElementNativeValues['Ticks Per Second'];
  if (lTicksPerSecond < 1) or (cGameTicks mod lTicksPerSecond <> 0) then
    wbREFLReport(aValue, Format('Warning: Chosen sequence tick rate of %d ticks per second will not scale evenly up to %d ticks per second', [lTicksPerSecond, cGameTicks]));

  var lEnd: Int64 := 0;
  for var lEvent in wbREFLEvents(lTail) do begin
    var lMax := lEvent.ElementByPath['Object\[0]\Interval\Max'];
    if Assigned(lMax) and (lMax.NativeValue > lEnd) then
      lEnd := lMax.NativeValue;
  end;

  var lUserDuration: Int64 := lSequence.ElementNativeValues['User Duration'];
  if (lEnd = 0) and (lUserDuration = 0) then
    wbREFLReport(aValue, 'Error: Sequence has zero duration. Add at least one non-trigger event or set the User Duration to be greater than 0')
  else if (lUserDuration > 0) and (lUserDuration < lEnd) then
    wbREFLReport(aValue, 'Error: There are events in this sequence beyond the specified User Duration. Set it to 0 if you want it to be computed automatically');

  if (lSequence.ElementEditValues['Play Mode'] = 'SegmentLoop') and not Assigned(wbREFLLoopMarker(lTail)) then
    wbREFLReport(aValue, 'Warning: The play mode SegmentLoop needs a Loop Marker in the events of the sequence itself');

  if (lSequence.ElementNativeValues['Has Errors'] <> 0) and (Pos('<Error', aValue) < 1) then begin
    var lHasError := wbREFLHasError(lTail);

    for var lIndex := 0 to Pred(lSequence.ElementCount) do
      lHasError := lHasError or wbREFLHasError(lSequence.Elements[lIndex]);
    if not lHasError then
      wbREFLReport(aValue, 'Warning: Has Errors is set, so the sequence doesn''t play, but no error was found in it');
  end;
end;

procedure wbREFLTailToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  if not (aType in [ctToStr, ctToSummary]) then
    Exit;

  var lEntry := wbREFLTailEntry(aElement);
  if Assigned(lEntry) then
    aValue := lEntry.Summary;
end;

procedure wbREFLTimeOfDayToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
const
  cCurves : array[0..4, 0..1] of string = (
    ('ColorAtTime: Red Channel',   'Color At Time\Red Channel\Curve'),
    ('ColorAtTime: Green Channel', 'Color At Time\Green Channel\Curve'),
    ('ColorAtTime: Blue Channel',  'Color At Time\Blue Channel\Curve'),
    ('ColorAtTime: Alpha Channel', 'Color At Time\Alpha Channel\Curve'),
    ('LuminanceAtTime',            'Luminance At Time\Curve'));
begin
  var lTimeOfDay, lReflection, lCurve: IwbContainerElementRef;
  if not wbREFLIsCheck(aElement, aType, lTimeOfDay) or
     not Supports(aElement.Container, IwbContainerElementRef, lReflection)
  then
    Exit;

  if lTimeOfDay.ElementNativeValues['Light Luminance Multiplier'] <= 0 then
    wbREFLReport(aValue, 'Error: LightLuminanceMultiplier must be greater than 0');

  for var lIndex := Low(cCurves) to High(cCurves) do
  begin
    if not Supports(lReflection.ElementByPath[cCurves[lIndex, 1]], IwbContainerElementRef, lCurve) then
      Continue;

    var lMinInput: Double := lCurve.ElementNativeValues['Min Input'];
    var lMaxInput: Double := lCurve.ElementNativeValues['Max Input'];

    if not SameValue(lMinInput, 0, 0.001) then
      wbREFLReport(aValue, 'Error: ' + cCurves[lIndex, 0] + ' curve has an invalid minimum input. Must have a minimum of exactly 0');

    if not SameValue(lMaxInput, 23.99, 0.001) then
      wbREFLReport(aValue, 'Error: ' + cCurves[lIndex, 0] + ' curve has an invalid maximum input. Must have a maximum of exactly 23.99');
  end;
end;

procedure wbREFLTrackToStr(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType);
begin
  var lTrack: IwbContainerElementRef;
  if not wbREFLIsCheck(aElement, aType, lTrack) then
    Exit;

  if lTrack.ElementNativeValues['Visible'] = 0 then
    wbREFLReport(aValue, 'Warning: Disabling tracks should only be used for testing');

  var lEntry := wbREFLListEntry(aElement);
  var lClass := wbREFLObjectClass(lEntry);
  var lEvents: IwbContainerElementRef;
  var lTail := wbREFLEntryTail(lEntry);

  if not Assigned(lTail) or
     not Supports(lTail.ElementByPath['Events\Events'], IwbContainerElementRef, lEvents)
  then
    Exit;

  if lEvents.ElementCount < 1 then
    for var lIndex := Low(wbREFLEmptyTracks) to High(wbREFLEmptyTracks) do
      if lClass = 'BSSequence::' + wbREFLEmptyTracks[lIndex, 0] then
        wbREFLReport(aValue, wbREFLEmptyTracks[lIndex, 1]);

  case IndexText(lClass, [
    {0} 'BSSequence::DissolveTrack',
    {1} 'BSSequence::ImpactEffectTrack',
    {2} 'BSSequence::LightRadiusTrack',
    {3} 'BSSequence::MaterialTrack',
    {4} 'BSSequence::ParticleEffectTrack'
  ]) of
    0: begin
      var lHasOffset := False;
      var lTracks := lTail.ElementByPath['Nested Tracks\Nested Tracks'] as IwbContainerElementRef;

      for var lIndex := 0 to Pred(lTracks.ElementCount) do
        if wbREFLObjectClass(lTracks.Elements[lIndex]) = 'BSSequence::DissolveOffsetTrack' then
          lHasOffset := True;

      if not lHasOffset then
        wbREFLReport(aValue, 'Warning: No DissolveOffsetTrack found for this DissolveTrack. Dissolve will not change over time unless offset is animated');
    end;
    1: begin
      if (lTrack.ElementNativeValues['Raycast Direction\x'] = 0) and
         (lTrack.ElementNativeValues['Raycast Direction\y'] = 0) and
         (lTrack.ElementNativeValues['Raycast Direction\z'] = 0)
      then
        wbREFLReport(aValue, 'Warning: Raycast direction vector has no magnitude. Impact effect will likely fail to play');

      if lTrack.ElementNativeValues['Raycast Length'] <= 0 then
        wbREFLReport(aValue, 'Warning: Raycast length <= 0. Impact effect will likely fail to play');
    end;
    2: begin
      var lLight: IwbContainerElementRef;
      if Supports(wbREFLTrack(lEntry), IwbContainerElementRef, lLight) and
         (lLight.ElementEditValues['Object\[0]\Dynamic State'] = 'NotDynamic')
      then
        wbREFLReport(aValue, 'Warning: The light must be flagged as dynamic. You must set a dynamic state on the parent track');
    end;
    3: begin
      var lIsOverride := lTrack.ElementNativeValues['Override Material'] <> 0;
      var lIsMembrane := lTrack.ElementNativeValues['Is Membrane'] <> 0;
      var lIsReverted := lTrack.ElementNativeValues['Revert Material On Sequence End'] <> 0;

      if lIsMembrane then begin
        if not lIsOverride then
          wbREFLReport(aValue, 'Error: Overriding the material is required for membrane shaders');
        if lIsReverted then
          wbREFLReport(aValue, 'Error: Membrane materials should not revert, because the original is not ever replaced');
        if lTrack.ElementEditValues['Geo Share Behavior'] <> 'Ignore' then
          wbREFLReport(aValue, 'Warning: Membranes do not use GeoShareBehavior. Set the behavior to Ignore to remove this warning');
      end;
      if lIsReverted and not lIsOverride then
        wbREFLReport(aValue, 'Error: Nothing to revert if not overriding any materials');

      for var lIndex := 0 to Pred(lEvents.ElementCount) do
        if wbREFLObjectClass(lEvents.Elements[lIndex]) = 'BSSequence::RevertMaterialOverrideEvent' then begin
          if not lIsMembrane and (lTrack.ElementNativeValues['Allow Reapply'] <> 0) then
            wbREFLReport(aValue, 'Error: Revert Material event cannot be used when the Allow Material to be Reapplied option is enabled')
          else if lIndex < Pred(lEvents.ElementCount) then
            wbREFLReport(aValue, 'Error: Revert Material event must be the last event on the Material track');
          Break;
        end;
    end;
    4: begin
      var lIsWorld := lTrack.ElementEditValues['Transform Handling'] = 'IsWorldTransform';
      var lIsNone := lTrack.ElementEditValues['Particle Attachment Configuration\Attach Type'] = 'None';

      if lIsWorld and not lIsNone then
        wbREFLReport(aValue, 'Error: Particle attachment must be None when TransformHandling is set to IsWorldTransform')
      else if lIsNone and not lIsWorld then
        wbREFLReport(aValue, 'Error: Particle attachment type is set to None');
    end;
  end;
end;

function wbREFLUniqueToStr(aCanBeEmpty: Boolean = False): TwbToStrCallback;
begin
  Result :=
    procedure(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType)
    begin
      if (aType <> ctCheck) or
         not Assigned(aElement) or
         not Assigned(aElement.Container) or
         not Assigned(aElement.Container.Container)
      then
        Exit;

      var lName := aElement.EditValue;
      if aCanBeEmpty and (lName = '') then
        Exit;

      var lList := aElement.Container.Container;
      var lCount := 0;

      for var lIndex := 0 to Pred(lList.ElementCount) do
        if SameText((lList.Elements[lIndex] as IwbContainerElementRef).ElementEditValues[aElement.Name], lName) then
          Inc(lCount);

      if lCount > 1 then
        wbREFLReport(aValue, 'Error: Name "' + lName + '" is duplicated. It is present ' + lCount.ToString + ' times');
    end;
end;

{>>> Union Deciders <<<} //3

function wbREFLBaseFormsDecider(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  var lClass := '';
  if NativeUInt(aEndPtr) - NativeUInt(aBasePtr) >= SizeOf(TwbChunkHeader) + SizeOf(Integer) then
    lClass := wbREFLStringToStr(PInteger(PByte(aBasePtr) + SizeOf(TwbChunkHeader))^, aElement, ctToStr);

  if lClass <> '' then
    Exit(Succ(IndexStr(lClass, [
    {1} 'BGSEffectSequenceFormComponent',
    {2} 'BGSLodOwnerComponent',
    {3} 'BGSMaterialPropertyComponent',
    {4} 'BGSSpacePhysicsFormComponent',
    {5} 'LensFlareAttachmentComponent',
    {6} 'LightAttachmentFormComponent',
    {7} 'ObjectAttachmentFormComponent',
    {8} 'ReflectionProbeCellComponent'
    ])));

  Result := 0;
  if not Assigned(aElement) then
    Exit;

  var lSubRecord := aElement.ContainingSubRecord;
  if not Assigned(lSubRecord) or not Assigned(lSubRecord.Container) then
    Exit;

  var lComponent := lSubRecord.Container.Container;
  if not Assigned(lComponent) or not Assigned(lComponent.ElementBySignature[BFCB]) then
    Exit;

  Result := Succ(IndexStr(lComponent.ElementBySignature[BFCB].EditValue, [
  {1} 'BGSEffectSequenceComponent',
  {2} 'BGSLodOwner_Component',
  {3} 'BGSMaterialPropertyComponent',
  {4} 'BGSSpacePhysicsComponent',
  {5} 'LensFlareAttachmentFormComponent',
  {6} 'LightAttachmentFormComponent',
  {7} 'ObjectAttachmentFormComponent',
  {8} 'ReflectionProbes_Component'
  ]));
end;

function wbREFLDecider(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Integer;
begin
  Result := 0;
  if not Assigned(aElement) then
    Exit;

  var lContainer : IwbContainer;
  if not wbTryGetContainerFromUnion(aElement, lContainer) then
    Exit;

  Result := lContainer.Elements[0].NativeValue;
end;

function wbREFLTailDecider(const aMembers: array of const): TwbUnionDecider;
begin
  if Odd(Length(aMembers)) then
    raise Exception.Create('wbREFLTailDecider: each class name needs the index of its member');

  var lClasses: TArray<string>;
  var lMembers: TArray<Integer>;

  SetLength(lClasses, Length(aMembers) div 2);
  SetLength(lMembers, Length(aMembers) div 2);

  for var lIndex := 0 to High(lClasses) do
  begin
    lClasses[lIndex] := string(aMembers[2 * lIndex].VUnicodeString);
    lMembers[lIndex] := aMembers[2 * lIndex + 1].VInteger;
  end;

  Result :=
    function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Integer
    begin
      Result := 0;
      var lEntry := wbREFLTailEntry(aElement);
      if not Assigned(lEntry) then
        Exit;

      var lClass := IndexStr(wbREFLObjectClass(lEntry), lClasses);
      if lClass < 0 then begin
        var lController := lEntry.ElementByName['Controller'];
        var lUnion, lObject: IwbContainerElementRef;
        if Supports(lEntry.ElementByName['Object'], IwbContainerElementRef, lUnion) and lUnion.TryGetUnionMember(lObject) then
          lController := lObject.ElementByName['Controller'];

        lClass := IndexStr(wbREFLObjectClass(lController), lClasses);
      end;

      if lClass >= 0 then
        Result := lMembers[lClass];
    end;
end;

{>>> Class Infos <<<} //22

function wbREFLFields(const aFields: array of const): TArray<TwbREFLFieldInfo>;

  function ToText(const aValue: TVarRec): string;
  begin
    if aValue.VType = vtWideChar then
      Result := aValue.VWideChar
    else
      Result := string(aValue.VUnicodeString);
  end;

begin
  if Length(aFields) mod 4 <> 0 then
    raise Exception.Create('wbREFLFields: each field needs its name, type, offset and size');

  SetLength(Result, Length(aFields) div 4);
  for var lIndex := 0 to High(Result) do
  begin
    Result[lIndex].fiName   := ToText(aFields[4 * lIndex]);
    Result[lIndex].fiType   := ToText(aFields[4 * lIndex + 1]);
    Result[lIndex].fiOffset := aFields[4 * lIndex + 2].VInteger;
    Result[lIndex].fiSize   := aFields[4 * lIndex + 3].VInteger;
  end;
end;

function wbREFLClass(const aName    : string;
                     const aFields  : array of const;
                           aFlags   : Word = 0;
                           aVersion : Cardinal = 0)
                                    : TwbREFLClassInfo;
begin
  Result.ciName    := aName;
  Result.ciVersion := aVersion;
  Result.ciFlags   := aFlags;
  Result.ciFields  := wbREFLFields(aFields);
end;

function wbREFLAttachmentClasses: TArray<TwbREFLClassInfo>;
begin
  Result := [
    wbREFLClass('BSAttachConfig::AttachmentConfiguration', [
      'PositionOffsetEnabled', 'Bool',      8,  1,
      'RotationOffsetEnabled', 'Bool',      9,  1,
      'ScaleOffsetEnabled',    'Bool',     10,  1,
      'RequiresNodeType',      'String',   11,  1,
      'PositionOffset',        'XMFLOAT3', 12, 12,
      'RotationOffset',        'XMFLOAT3', 24, 12,
      'ScaleOffset',           'Float',    36,  4,
      'SearchMethod',          'Ref',      40,  8
    ]),
    wbREFLClass('BSAttachConfig::NodeName', [
      'Name', 'String', 0, 8
    ]),
    wbREFLClass('BSAttachConfig::ParticleAttachment', [
      'ParticleSystemPath',    'String',                                    0,   8,
      'AttachType',            'String',                                    8,   1,
      'RespectSceneTransform', 'Bool',                                      9,   1,
      'Variables',             'ActorValueSnapshot',                       16, 688,
      'Config',                'BSAttachConfig::AttachmentConfiguration', 704,  48,
      'ParticleRenderState',   'String',                                  752,   1,
      'ForceStopOnDetach',     'Bool',                                    753,   1,
      'PrewarmTime',           'Float',                                   756,   4
    ]),
    wbREFLClass('BSAttachConfig::SearchRootNode', [
      'SearchFromTopLevelFadeNode', 'Bool', 8, 1
    ]),
    wbREFLClass('BSAttachConfig::SearchSingleNameSingleNode', [
      'FallbackToRoot',             'Bool',                     16, 1,
      'SearchFromTopLevelFadeNode', 'Bool',                      8, 1,
      'Node',                       'BSAttachConfig::NodeName', 24, 8
    ])
  ];
end;

function wbREFLClassAddress: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSBind::Address', [
      'Path', 'List', 0, 48
    ]);
end;

function wbREFLClassColorCurve: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSColorCurve', [
      'RedChannel',   'BSFloatCurve',   0, 64,
      'GreenChannel', 'BSFloatCurve',  64, 64,
      'BlueChannel',  'BSFloatCurve', 128, 64,
      'AlphaChannel', 'BSFloatCurve', 192, 64
    ]);
end;

function wbREFLClassColorValue: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSBlendable::ColorValue', [
      'Op',          'String',    0,  4,
      'Value',       'XMFLOAT4',  4, 16,
      'BlendAmount', 'Float',    20,  4
    ]);
end;

function wbREFLClassFloat3DCurve: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSFloat3DCurve', [
      'XCurve', 'BSFloatCurve',   0, 64,
      'YCurve', 'BSFloatCurve',  64, 64,
      'ZCurve', 'BSFloatCurve', 128, 64
    ]);
end;

function wbREFLClassFloatCurve: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSFloatCurve', [
      'Controls',              'List',    8, 24,
      'MaxInput',              'Float',  32,  4,
      'MinInput',              'Float',  36,  4,
      'InputDistance',         'Float',  40,  4,
      'MaxValue',              'Float',  44,  4,
      'MinValue',              'Float',  48,  4,
      'DefaultValue',          'Float',  52,  4,
      'Type',                  'String', 56,  1,
      'Edge',                  'String', 57,  1,
      'IsSampleInterpolating', 'Bool',   58,  1
    ], wbREFLUser or wbREFLStruct);
end;

function wbREFLClassFloatCurveControl: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSFloatCurve::Control', [
      'Input', 'Float', 0, 4,
      'Value', 'Float', 4, 4
    ]);
end;

function wbREFLClassFloatValue: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSBlendable::FloatValue', [
      'Op',          'String', 0, 4,
      'Value',       'Float',  4, 4,
      'BlendAmount', 'Float',  8, 4
    ]);
end;

function wbREFLClassMaterialColor: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSMaterial::Color', [
      'Value', 'XMFLOAT4', 0, 16
    ], 0, 1);
end;

function wbREFLClassMaterialScale: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSMaterial::Scale', [
      'Value', 'XMFLOAT2', 0, 8
    ]);
end;

function wbREFLClassSnapshotEntry: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BSBind::Snapshot::Entry', [
      'Property', 'BSBind::Address',  0, 48,
      'Value',    'Ref',             48, 48
    ]);
end;

function wbREFLClassWwiseGUID: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BGSAudio::WwiseGUID', [
      'HighGUID', 'UInt64', 0, 8,
      'LowGUID',  'UInt64', 8, 8
    ], wbREFLStruct);
end;

function wbREFLClassWwiseSoundHook: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('BGSAudio::WwiseSoundHook', [
      'StartEvent',     'BGSAudio::WwiseGUID',  0, 16,
      'StopEvent',      'BGSAudio::WwiseGUID', 16, 16,
      'pConditionForm', 'Ref',                 32,  8,
      'pEventForm',     'Ref',                 40,  8
    ], wbREFLUser);
end;

function wbREFLClassXMCOLOR: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('XMCOLOR', [
      'r', 'UInt8', 2, 1,
      'g', 'UInt8', 1, 1,
      'b', 'UInt8', 0, 1,
      'a', 'UInt8', 3, 1
    ], wbREFLStruct);
end;

function wbREFLClassXMFLOAT2: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('XMFLOAT2', [
      'x', 'Float', 0, 4,
      'y', 'Float', 4, 4
    ], wbREFLStruct);
end;

function wbREFLClassXMFLOAT3: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('XMFLOAT3', [
      'x', 'Float', 0, 4,
      'y', 'Float', 4, 4,
      'z', 'Float', 8, 4
    ], wbREFLStruct);
end;

function wbREFLClassXMFLOAT4: TwbREFLClassInfo;
begin
  Result :=
    wbREFLClass('XMFLOAT4', [
      'x', 'Float',  0, 4,
      'y', 'Float',  4, 4,
      'z', 'Float',  8, 4,
      'w', 'Float', 12, 4
    ], wbREFLStruct);
end;

function wbREFLControllerClasses: TArray<TwbREFLClassInfo>;
begin
  Result := [
    wbREFLClass('BSBind::ColorCurveController', [
      'Curve', 'BSColorCurve',  16, 256,
      'Loop',  'Bool',         272,   1,
      'Mask',  'String',       276,   4
    ]),
    wbREFLClass('BSBind::ColorLerpController', [
      'Duration', 'Float',   16, 4,
      'Loop',     'Bool',    20, 1,
      'Start',    'XMCOLOR', 24, 4,
      'End',      'XMCOLOR', 28, 4,
      'Easing',   'String',  32, 1,
      'Mask',     'String',  36, 4
    ]),
    wbREFLClass('BSBind::Float2DCurveController', [
      'Curve', 'BSFloat2DCurve',  16, 128,
      'Loop',  'Bool',           144,   1,
      'Mask',  'String',         148,   4
    ]),
    wbREFLClass('BSBind::Float2DLerpController', [
      'Duration', 'Float',    16, 4,
      'Loop',     'Bool',     20, 1,
      'Start',    'XMFLOAT2', 24, 8,
      'End',      'XMFLOAT2', 32, 8,
      'Easing',   'String',   40, 1,
      'Mask',     'String',   44, 4
    ]),
    wbREFLClass('BSBind::Float3DCurveController', [
      'Curve', 'BSFloat3DCurve',  16, 192,
      'Loop',  'Bool',           208,   1,
      'Mask',  'String',         212,   4
    ]),
    wbREFLClass('BSBind::Float3DLerpController', [
      'Duration', 'Float',    16,  4,
      'Loop',     'Bool',     20,  1,
      'Start',    'XMFLOAT3', 24, 12,
      'End',      'XMFLOAT3', 36, 12,
      'Easing',   'String',   48,  1,
      'Mask',     'String',   52,  4
    ]),
    wbREFLClass('BSBind::Float4DCurveController', [
      'Curve', 'BSFloat4DCurve',  16, 256,
      'Loop',  'Bool',           272,   1,
      'Mask',  'String',         276,   4
    ]),
    wbREFLClass('BSBind::Float4DLerpController', [
      'Duration', 'Float',    16,  4,
      'Loop',     'Bool',     20,  1,
      'Start',    'XMFLOAT4', 24, 16,
      'End',      'XMFLOAT4', 40, 16,
      'Easing',   'String',   56,  1,
      'Mask',     'String',   60,  4
    ]),
    wbREFLClass('BSBind::FloatCurveController', [
      'Curve', 'BSFloatCurve', 16, 64,
      'Loop',  'Bool',         80,  1
    ]),
    wbREFLClass('BSBind::FloatLerpController', [
      'Duration', 'Float',  16, 4,
      'Loop',     'Bool',   20, 1,
      'Start',    'Float',  24, 4,
      'End',      'Float',  28, 4,
      'Easing',   'String', 32, 1
    ]),
    wbREFLClassColorCurve(),
    wbREFLClass('BSFloat2DCurve', [
      'XCurve', 'BSFloatCurve',  0, 64,
      'YCurve', 'BSFloatCurve', 64, 64
    ]),
    wbREFLClassFloat3DCurve(),
    wbREFLClass('BSFloat4DCurve', [
      'XCurve', 'BSFloatCurve',   0, 64,
      'YCurve', 'BSFloatCurve',  64, 64,
      'ZCurve', 'BSFloatCurve', 128, 64,
      'WCurve', 'BSFloatCurve', 192, 64
    ]),
    wbREFLClassXMCOLOR(),
    wbREFLClassXMFLOAT2(),
    wbREFLClassXMFLOAT3()
  ];
end;

function wbREFLSnapshotClasses: TArray<TwbREFLClassInfo>;
begin
  Result := [
    wbREFLClass('ActorValueSnapshot', [
      'Entries',            'List',   8, 400,
      'ActorValueBindings', 'List', 408, 272
    ]),
    wbREFLClass('ActorValueSnapshot::ActorValueBinding', [
      'pSource',  'Ref',             0,  8,
      'Property', 'BSBind::Address', 8, 48
    ]),
    wbREFLClassAddress(),
    wbREFLClassSnapshotEntry(),
    wbREFLClassMaterialColor(),
    wbREFLClassMaterialScale()
  ];
end;

function wbREFLEffectSequenceClasses: TArray<TwbREFLClassInfo>;

  function Event(const aName: string; const aFields: array of const): TwbREFLClassInfo;
  begin
    Result := wbREFLClass(aName, aFields);
    Result.ciFields := wbREFLFields([
      'DisplayName', 'String',              8,  8,
      'UniqueID',    'BSResource::ID',     16, 12,
      'Interval',    'BSTRange<uint32_t>', 32,  8
    ]) + Result.ciFields;
  end;

  function ValueEvent(const aName: string; const aFields: array of const): TwbREFLClassInfo;
  begin
    Result := wbREFLClass(aName, aFields);
    Result.ciFields := wbREFLFields([
      'Interval',    'BSTRange<uint32_t>', 32,  8,
      'DisplayName', 'String',              8,  8,
      'UniqueID',    'BSResource::ID',     16, 12
    ]) + Result.ciFields;
  end;

  function Track(const aName: string; const aFields: array of const): TwbREFLClassInfo;
  begin
    Result := wbREFLClass(aName, aFields);
    Result.ciFields := wbREFLFields([
      'DisplayName', 'String',          8,  8,
      'UniqueID',    'BSResource::ID', 16, 12,
      'Visible',     'Bool',           32,  1,
      'Events',      'List',           40, 16
    ]) + Result.ciFields;
  end;

  function GroupTrack(const aName: string; const aFields: array of const): TwbREFLClassInfo;
  begin
    Result := wbREFLClass(aName, aFields);
    Result.ciFields := wbREFLFields([
      'Visible',      'Bool',           32,  1,
      'Events',       'List',           40, 16,
      'DisplayName',  'String',          8,  8,
      'UniqueID',     'BSResource::ID', 16, 12,
      'NestedTracks', 'List',           56, 16
    ]) + Result.ciFields;
  end;

  function NodeTrack(const aName: string; const aFields: array of const): TwbREFLClassInfo;
  begin
    Result := wbREFLClass(aName, aFields);

    Result.ciFields := wbREFLFields([
      'PreferREFREnabled', 'Bool',           72,  1,
      'PreferREFR',        'Bool',           73,  1,
      'Visible',           'Bool',           32,  1,
      'Events',            'List',           40, 16,
      'DisplayName',       'String',          8,  8,
      'UniqueID',          'BSResource::ID', 16, 12,
      'NestedTracks',      'List',           56, 16
    ]) + Result.ciFields;
  end;

begin
  Result := [
    wbREFLClass('BGSEffectSequenceForm', [
      'Map',              'EffectSequenceMap', 280, 192,
      'PreviewModelPath', 'String',            472,   8,
      'pPreviewForm',     'Ref',               480,   8
    ]),
    wbREFLClass('EffectSequenceMap', [
      'Sequences',   'Map',                        8, 48,
      'pParentForm', 'Ref',                       72,  8,
      'MapMetadata', 'EffectSequenceMapMetadata', 80,  8,
      'Metadata',    'Map',                       88, 88
    ]),
    wbREFLClass('EffectSequenceMapMetadata', [
      'TimelineStartTime',     'Float', 0, 4,
      'TimelineUnitsPerPixel', 'Float', 4, 4
    ]),
    wbREFLClass('EffectSequenceMetadataID', [
      'SequenceID', 'BSResource::ID',  0, 12,
      'ObjectID',   'BSResource::ID', 12, 12
    ]),
    wbREFLClass('EffectSequenceObjectMetadata', [
      'Parent',    'EffectSequenceMetadataID',  0, 24,
      'Order',     'UInt32',                   24,  4,
      'Collapsed', 'Bool',                     28,  1
    ]),
    wbREFLClass('BSSequence::Sequence', [
      'Tracks',               'BSSequence::TrackGroup',   0, 72,
      'UserDuration',         'UInt32',                  72,  4,
      'TicksPerSecond',       'UInt32',                  80,  4,
      'RandomTimeOffset',     'UInt32',                  84,  4,
      'RandomPlaySpeedRange', 'BSTRange<float>',         88,  8,
      'ReciprocalTickRate',   'Float',                   96,  4,
      'PlayMode',             'String',                 100,  1,
      'AutoPlay',             'Bool',                   101,  1,
      'ShouldRescale',        'Bool',                   102,  1,
      'WarmUp',               'Bool',                   103,  1,
      'LoopSegment',          'BSTRange<uint32_t>',     104,  8,
      'HasErrors',            'Bool',                   112,  1
    ]),
    wbREFLClass('BSResource::ID', [
      'Dir',  'UInt32', 0, 4,
      'File', 'UInt32', 4, 4,
      'Ext',  'UInt32', 8, 4
    ], wbREFLStruct),
    wbREFLClass('BSTRange<float>', [
      'Min', 'Float', 0, 4,
      'Max', 'Float', 4, 4
    ], wbREFLStruct),
    wbREFLClass('BSTRange<uint32_t>', [
      'Min', 'UInt32', 0, 4,
      'Max', 'UInt32', 4, 4
    ], wbREFLStruct),
    wbREFLClassXMFLOAT4(),
    wbREFLClassFloatCurve(),
    wbREFLClassFloatCurveControl(),
    wbREFLClassWwiseGUID(),
    wbREFLClassWwiseSoundHook(),
    wbREFLClass('BSAttachConfig::ArtObjectAttach', [
      'pArtForm', 'Ref', 8, 8
    ]),
    wbREFLClass('BSAttachConfig::LightAttachment', [
      'Config',     'BSAttachConfig::AttachmentConfiguration',  0, 48,
      'pLightForm', 'Ref',                                     48,  8
    ]),
    wbREFLClass('BSAttachConfig::NodeAttachment', [
      'Config', 'BSAttachConfig::AttachmentConfiguration', 0, 48
    ]),
    wbREFLClass('BSAttachConfig::ObjectAttachment', [
      'Config',           'BSAttachConfig::AttachmentConfiguration',  0, 48,
      'upObjectToAttach', 'Ref',                                     48,  8
    ]),
    wbREFLClass('BSAttachConfig::SoundAttachment', [
      'Sound',             'BGSAudio::WwiseSoundHook',  0, 56,
      'AttachSoundToRefr', 'Bool',                     56,  1,
      'NodeName',          'String',                   64,  8
    ]),
    wbREFLClass('BSSequence::ExplosionObjectSpawn', [
      'pExplosionForm', 'Ref', 8, 8
    ]),
    wbREFLClass('Particles::SystemMaterialProperty', [
      'EmitterID',          'InternalStableUID',  0,  4,
      'MaterialResourceID', 'BSResource::ID',     4, 12,
      'MaterialProperty',   'String',            16,  8
    ]),
    wbREFLClass('InternalStableUID', [
      'Value', 'UInt32', 0, 4
    ]),

    Event('BSSequence::AnimationEvent', [
      'EventName', 'String', 40, 8
    ]),
    Event('BSSequence::CameraShakeEvent', [
      'ShakeMultiplier', 'Float', 40, 4
    ]),
    ValueEvent('BSSequence::ColorCurveEvent', [
      'Curve', 'BSColorCurve', 48, 256
    ]),
    ValueEvent('BSSequence::ColorLerpEvent', [
      'Start',  'XMFLOAT4', 48, 16,
      'End',    'XMFLOAT4', 64, 16,
      'Easing', 'String',   80,  1
    ]),
    ValueEvent('BSSequence::ColorNoiseEvent', [
      'Min', 'XMFLOAT4', 48, 16,
      'Max', 'XMFLOAT4', 64, 16
    ]),
    ValueEvent('BSSequence::ColorTriggerEvent', [
      'Value', 'XMFLOAT4', 48, 16
    ]),
    Event('BSSequence::ConsoleScriptEvent', [
      'Command', 'String', 40, 16
    ]),
    Event('BSSequence::CullEvent', [
      'Culled', 'Bool', 40, 1
    ]),
    Event('BSSequence::DissolveEvent', [
      'InitialOffset',      'Float', 40, 4,
      'ClearDissolveOnEnd', 'Bool',  44, 1
    ]),
    ValueEvent('BSSequence::Float2CurveEvent', [
      'Curve', 'BSFloat2DCurve', 48, 128
    ]),
    ValueEvent('BSSequence::Float2LerpEvent', [
      'Start',  'XMFLOAT2', 48, 8,
      'End',    'XMFLOAT2', 56, 8,
      'Easing', 'String',   64, 1
    ]),
    ValueEvent('BSSequence::Float2TriggerEvent', [
      'Value', 'XMFLOAT2', 48, 8
    ]),
    ValueEvent('BSSequence::FloatCurveEvent', [
      'Curve', 'BSFloatCurve', 48, 64
    ]),
    ValueEvent('BSSequence::FloatLerpEvent', [
      'Start',  'Float',  48, 4,
      'End',    'Float',  52, 4,
      'Easing', 'String', 56, 1
    ]),
    ValueEvent('BSSequence::FloatNoiseEvent', [
      'Min', 'Float', 48, 4,
      'Max', 'Float', 52, 4
    ]),
    ValueEvent('BSSequence::FloatTriggerEvent', [
      'Value', 'Float', 48, 4
    ]),
    Event('BSSequence::ImageSpaceLifetimeEvent', []),
    Event('BSSequence::ImpactEffectEvent', []),
    Event('BSSequence::LightSpawnEvent', []),
    ValueEvent('BSSequence::LoopMarker', []),
    Event('BSSequence::MaterialFlipbookIndexGeneratorEvent', [
      'UseStartTargetIndex', 'Bool',   48, 1,
      'TransformMode',       'String', 49, 1,
      'StartTargetIndex',    'UInt32', 52, 4,
      'UseDigitMask',        'Bool',   56, 1,
      'DigitMask',           'UInt32', 60, 4
    ]),
    ValueEvent('BSSequence::NoteEvent', [
      'Name', 'String', 40, 8
    ]),
    Event('BSSequence::ObjectSpawnEvent', []),
    Event('BSSequence::ParticleEvent', []),
    Event('BSSequence::PlaySubSequenceEvent', [
      'SequenceName',     'String', 48, 8,
      'pExternalForm',    'Ref',    56, 8,
      'PlayMode',         'String', 64, 1,
      'TimeMultiplier',   'Float',  68, 4,
      'WeightMultiplier', 'Float',  72, 4
    ]),
    Event('BSSequence::ProjectedDecalSpawnEvent', []),
    wbREFLClass('BSSequence::PropertyControllerEvent', [
      'spController', 'Ref',                48,  8,
      'Absolute',     'Bool',               56,  1,
      'DisplayName',  'String',              8,  8,
      'UniqueID',     'BSResource::ID',     16, 12,
      'Interval',     'BSTRange<uint32_t>', 32,  8
    ]),
    wbREFLClass('BSSequence::PropertyLerpControllerEvent', [
      'spController', 'Ref',                48,  8,
      'Absolute',     'Bool',               56,  1,
      'DisplayName',  'String',              8,  8,
      'UniqueID',     'BSResource::ID',     16, 12,
      'Interval',     'BSTRange<uint32_t>', 32,  8
    ]),
    Event('BSSequence::ReferenceSpawnEvent', []),
    Event('BSSequence::RevertMaterialOverrideEvent', [
      'DisplayTypeName', 'String', 40, 8
    ]),
    Event('BSSequence::SetPropertyEvent', [
      'Mode',  'String', 48,  1,
      'Value', 'Ref',    64, 48
    ]),
    Event('BSSequence::SoundEvent', [
      'Config',         'BSAttachConfig::SoundAttachment',  48, 72,
      'ForceStopSound', 'Bool',                            120,  1,
      'KillSound',      'Bool',                            121,  1
    ]),
    Event('BSSequence::TriggerMaterialSwap', [
      'DisplayTypeName', 'String', 40, 8
    ]),
    ValueEvent('BSSequence::VectorCurveEvent', [
      'Curve', 'BSFloat3DCurve', 48, 192
    ]),
    ValueEvent('BSSequence::VectorLerpEvent', [
      'Start',  'XMFLOAT3', 48, 12,
      'End',    'XMFLOAT3', 60, 12,
      'Easing', 'String',   72,  1
    ]),
    ValueEvent('BSSequence::VectorNoiseEvent', [
      'Min', 'XMFLOAT3', 48, 12,
      'Max', 'XMFLOAT3', 60, 12
    ]),
    ValueEvent('BSSequence::VectorTriggerEvent', [
      'Value', 'XMFLOAT3', 48, 12
    ]),

    GroupTrack('BSSequence::AnimationTrack', []),
    Track('BSSequence::AnimationVariableTrack', [
      'Variable', 'String', 64, 8,
      'Kind',     'String', 72, 1
    ]),
    Track('BSSequence::AnimationVectorVariableTrack', [
      'Variable', 'String', 64, 8,
      'Kind',     'String', 72, 1
    ]),
    Track('BSSequence::CameraShakeStrengthTrack', [
      'InterpretAs', 'String', 72, 1
    ]),
    GroupTrack('BSSequence::CameraShakeTrack', [
      'ShakeType', 'String', 72, 1
    ]),
    Track('BSSequence::DissolveFrequencyScaleTrack', []),
    Track('BSSequence::DissolveOffsetTrack', []),
    GroupTrack('BSSequence::DissolveTrack', [
      'Dissolve',                    'String',                          72,  1,
      'Anchor',                      'String',                          73,  1,
      'NodeAttachmentConfiguration', 'BSAttachConfig::NodeAttachment',  80, 48,
      'UseBoundsToScaleDissolve',    'Bool',                           128,  1,
      'Range',                       'Float',                          132,  4,
      'Direction',                   'XMFLOAT3',                       136, 12
    ]),
    Track('BSSequence::ImageSpaceStrengthTrack', []),
    GroupTrack('BSSequence::ImageSpaceTrack', [
      'Position',          'XMFLOAT3',  88, 12,
      'pImageSpaceForm',   'Ref',      104,  8,
      'InnerFadeDistance', 'Float',    112,  4,
      'OuterFadeDistance', 'Float',    116,  4
    ]),
    Track('BSSequence::ImpactEffectTrack', [
      'pImpactDataSet',              'Ref',                             64,  8,
      'NodeAttachmentConfiguration', 'BSAttachConfig::NodeAttachment',  72, 48,
      'RaycastDirection',            'XMFLOAT3',                       120, 12,
      'RaycastLength',               'Float',                          132,  4,
      'ApplyNodeRotation',           'Bool',                           136,  1,
      'UseNodeLocalRotation',        'Bool',                           137,  1
    ]),
    Track('BSSequence::LightColorTrack', []),
    GroupTrack('BSSequence::LightEffectDirectReferenceTrack', [
      'PreferREFREnabled', 'Bool',   72, 1,
      'PreferREFR',        'Bool',   73, 1,
      'DynamicState',      'String', 88, 1
    ]),
    GroupTrack('BSSequence::LightEffectReferenceTrack', [
      'PreferREFREnabled',  'Bool',    72, 1,
      'PreferREFR',         'Bool',    73, 1,
      'DynamicState',       'String',  96, 1,
      'LightAttachmentRef', 'String', 104, 8,
      'pFormReference',     'Ref',    112, 8
    ]),
    GroupTrack('BSSequence::LightEffectTrack', [
      'PreferREFREnabled',            'Bool',                             72,  1,
      'PreferREFR',                   'Bool',                             73,  1,
      'DynamicState',                 'String',                           96,  1,
      'LightAttachmentConfiguration', 'BSAttachConfig::LightAttachment', 104, 56,
      'TransformHandling',            'String',                          160,  1
    ]),
    Track('BSSequence::LightIntensityTrack', [
      'InterpretAs', 'String', 72, 1
    ]),
    Track('BSSequence::LightLensFlareVisiblityTrack', [
      'Absolute', 'Bool', 72, 1
    ]),
    Track('BSSequence::LightRadiusTrack', [
      'Absolute', 'Bool', 72, 1
    ]),
    Track('BSSequence::MaterialFlipbookIndexTrack', [
      'Layer',          'String', 72, 1,
      'RoundToNearest', 'Bool',   73, 1,
      'Mode',           'String', 76, 4,
      'MinIndex',       'UInt32', 80, 4,
      'MaxIndex',       'UInt32', 84, 4
    ]),
    Track('BSSequence::MaterialPropertyTrack', [
      'Weighted',         'Bool',   56, 1,
      'MaterialProperty', 'String', 72, 8
    ]),
    GroupTrack('BSSequence::MaterialTrack', [
      'OverrideMaterial',                      'Bool',                88,   1,
      'Material',                              'String',              96,   8,
      'Overrides',                             'ActorValueSnapshot', 104, 688,
      'ApplyToAllChildren',                    'Bool',               792,   1,
      'IgnoreWeapons',                         'Bool',               793,   1,
      'IgnoreSmallHeadparts',                  'Bool',               794,   1,
      'IsMembrane',                            'Bool',               795,   1,
      'RevertMaterialOnSequenceEnd',           'Bool',               796,   1,
      'DelayUntilAllTextureDependenciesReady', 'Bool',               797,   1,
      'AllowReapply',                          'Bool',               798,   1,
      'GeoShareBehavior',                      'String',             799,   1
    ]),
    wbREFLClass('BSSequence::NoteTrack', [
      'Visible',     'Bool',           32,  1,
      'Events',      'List',           40, 16,
      'DisplayName', 'String',          8,  8,
      'UniqueID',    'BSResource::ID', 16, 12
    ]),
    NodeTrack('BSSequence::ObjectAttachmentSubnodeTrack', [
      'NodeAttachmentConfiguration', 'BSAttachConfig::NodeAttachment', 80, 48
    ]),
    NodeTrack('BSSequence::ObjectAttachmentTrack', [
      'ObjectAttachmentConfiguration', 'BSAttachConfig::ObjectAttachment', 88, 56
    ]),
    Track('BSSequence::ObjectSpawnTrack', [
      'Config',          'BSAttachConfig::AttachmentConfiguration',  64, 48,
      'upObjectToSpawn', 'Ref',                                     112,  8,
      'PreferREFR',      'Bool',                                    120,  1
    ]),
    GroupTrack('BSSequence::ParticleEffectReferenceTrack', [
      'ParticleSystemDefineRef', 'String', 88, 8,
      'pFormReference',          'Ref',    96, 8
    ]),
    GroupTrack('BSSequence::ParticleEffectTrack', [
      'ParticleAttachmentConfiguration', 'BSAttachConfig::ParticleAttachment',  88, 760,
      'TransformHandling',               'String',                             848,   1
    ]),
    Track('BSSequence::ParticleMaterialPropertyTrack', [
      'Weighted',                 'Bool',                              56,  1,
      'ParticleMaterialProperty', 'Particles::SystemMaterialProperty', 72, 24
    ]),
    Track('BSSequence::ParticleParameterTrack', [
      'Weighted',      'Bool',   56, 1,
      'ParameterName', 'String', 72, 8
    ]),
    Track('BSSequence::PositionTrack', [
      'Absolute',    'Bool', 72, 1,
      'ResetOnLoop', 'Bool', 73, 1,
      'ResetOnEnd',  'Bool', 74, 1
    ]),
    Track('BSSequence::ProjectedDecalAlphaTrack', []),
    GroupTrack('BSSequence::ProjectedDecalTrack', [
      'SpawnMethod',                     'String',                          80,  1,
      'pProjectedDecalForm',             'Ref',                             88,  8,
      'IsPermanent',                     'Bool',                            96,  1,
      'DecalSize',                       'XMFLOAT2',                       100,  8,
      'Alpha',                           'Float',                          108,  4,
      'NodeAttachmentConfiguration',     'BSAttachConfig::NodeAttachment', 112, 48,
      'UseWorldAlignedRaycastDirection', 'Bool',                           160,  1,
      'RaycastDirection',                'XMFLOAT3',                       164, 12,
      'RaycastLength',                   'Float',                          176,  4
    ]),
    Track('BSSequence::RotationTrack', [
      'Absolute',    'Bool', 72, 1,
      'ResetOnLoop', 'Bool', 73, 1,
      'ResetOnEnd',  'Bool', 74, 1
    ]),
    Track('BSSequence::ScaleTrack', []),
    NodeTrack('BSSequence::SceneNodeTrack', [
      'NodeAttachmentConfiguration', 'BSAttachConfig::NodeAttachment', 80, 48
    ]),
    Track('BSSequence::ScriptTrack', []),
    Track('BSSequence::SoundTrack', [
      'PlayOnCulledNodes', 'Bool', 56, 1
    ]),
    Track('BSSequence::SubSequenceTrack', []),
    GroupTrack('BSSequence::TrackGroup', []),
    Track('BSSequence::VisibilityTrack', [
      'Mode', 'String', 72, 1
    ])
  ];

  Result := Result + wbREFLAttachmentClasses() + wbREFLControllerClasses() + wbREFLSnapshotClasses();
end;

{ TwbReflectionReader }

function TwbReflectionReader.AddClass(aPtr: PByte; aSize: Cardinal): Boolean;
begin
  var lClass: TwbReflectionClass;
  if (aSize < 12) or not Assigned(rrStrings) then
    Exit(False);
  lClass.rcName := PCardinal(aPtr)^;
  lClass.rcFlags := PWord(aPtr + 8)^;
  lClass.rcFieldCount := PWord(aPtr + 10)^;
  lClass.rcFields := Pointer(aPtr + 12);
  if aSize <> 12 + Cardinal(lClass.rcFieldCount) * SizeOf(TwbReflectionField) then
    Exit(False);
  lClass.rcIsChunkRef := StringIs(lClass.rcName, 'NavMeshSplineExtraData::ChunkDataRef');
  rrChunkRefs := rrChunkRefs or lClass.rcIsChunkRef;

  if rrClassCount = Length(rrClasses) then
    SetLength(rrClasses, 16 + 2 * rrClassCount);
  rrClasses[rrClassCount] := lClass;
  Inc(rrClassCount);
  Result := True;
end;

procedure TwbReflectionReader.AddFormID;
begin
  if rrFormIDCount = Length(rrFormIDs) then
    SetLength(rrFormIDs, 4 + 2 * rrFormIDCount);
  rrFormIDs[rrFormIDCount] := rrPtr - rrBasePtr;
  Inc(rrFormIDCount);
end;

function TwbReflectionReader.AddPlace(aSignature, aClass: Cardinal): Boolean;
begin
  Result := rrPlaceCount < rrChunks;
  if Result then begin
    if rrPlaceCount = Length(rrPlaces) then
      SetLength(rrPlaces, 16 + 2 * rrPlaceCount);
    rrPlaces[rrPlaceCount].rpSignature := aSignature;
    rrPlaces[rrPlaceCount].rpClass := aClass;
    Inc(rrPlaceCount);
  end;
end;

function TwbReflectionReader.Read(aBasePtr, aEndPtr: Pointer; out aFormIDs: TArray<Integer>): Boolean;

  function HoldsFormIDType(aPtr: PByte): Boolean;
  begin
    Result := True;
    while PByte(aEndPtr) - aPtr >= SizeOf(Cardinal) do begin
      if PCardinal(aPtr)^ = rtUInt32 then
        Exit;
      Inc(aPtr);
    end;
    Result := False;
  end;

begin
  Self := Default(TwbReflectionReader);
  aFormIDs := nil;
  rrBasePtr := aBasePtr;

  var lObjectPtr: PByte := nil;
  var lChunkCount: Cardinal := 0;
  var lStatedChunkCount: Cardinal := 0;
  var lStatedClassCount: Cardinal := 0;
  var lPtr := rrBasePtr;
  while lPtr <> aEndPtr do begin
    if PByte(aEndPtr) - lPtr < 8 then
      Exit(False);
    var lSignature := PCardinal(lPtr)^;
    var lSize := PCardinal(lPtr + 4)^;
    if (lPtr = rrBasePtr) <> (lSignature = rsBETH) then
      Exit(False);
    Inc(lPtr, 8);
    if Int64(lSize) > PByte(aEndPtr) - lPtr then
      Exit(False);
    Inc(lChunkCount);

    case lSignature of
      rsBETH: begin
        if (lSize < 8) or (PCardinal(lPtr)^ <> 4) then
          Exit(False);
        lStatedChunkCount := PCardinal(lPtr + 4)^;
      end;
      rsSTRT: begin
        if Assigned(lObjectPtr) or Assigned(rrStrings) then
          Exit(False);
        rrStrings := lPtr;
        rrStringsEnd := lPtr + lSize;
      end;
      rsTYPE: begin
        if Assigned(lObjectPtr) or (lSize < 4) then
          Exit(False);
        lStatedClassCount := PCardinal(lPtr)^;
      end;
      rsCLAS:
        if Assigned(lObjectPtr) or not AddClass(lPtr, lSize) then
          Exit(False);
      rsOBJT, rsDIFF, rsLIST, rsMAPC, rsUSER, rsUSRD: begin
        if Assigned(lObjectPtr) = ((lSignature = rsOBJT) or (lSignature = rsDIFF)) then
          Exit(False);
        if not Assigned(lObjectPtr) then begin
          lObjectPtr := lPtr - 8;
          rrIsDiff := lSignature = rsDIFF;
        end;
        Inc(rrChunks);
      end;
    else
      Exit(False);
    end;
    Inc(lPtr, lSize);
  end;

  if not Assigned(lObjectPtr) or (lChunkCount <> lStatedChunkCount) or (Cardinal(rrClassCount) <> lStatedClassCount) then
    Exit(False);
  if not rrChunkRefs and not HoldsFormIDType(lObjectPtr) then
    Exit(True);

  rrValuesLeft := Int64(MaxValuesPerByte) * (PByte(aEndPtr) - lObjectPtr);
  lPtr := lObjectPtr;
  AddPlace(PCardinal(lPtr)^);
  while lPtr <> aEndPtr do begin
    if rrPlaceCount = 0 then
      Exit(False);
    Dec(rrPlaceCount);
    var lPlace := rrPlaces[rrPlaceCount];
    if lPlace.rpSignature <> PCardinal(lPtr)^ then
      Exit(False);

    var lFirstPlace := rrPlaceCount;
    rrPtr := lPtr + 8;
    rrEndPtr := rrPtr + PCardinal(lPtr + 4)^;
    if not ReadChunk(lPlace) then
      Exit(False);
    ReversePlaces(lFirstPlace);
    lPtr := rrEndPtr;
  end;

  Result := rrPlaceCount = 0;
  if Result then
    aFormIDs := Copy(rrFormIDs, 0, rrFormIDCount);
end;

function TwbReflectionReader.ReadCardinal(out aValue: Cardinal): Boolean;
begin
  Result := rrEndPtr - rrPtr >= SizeOf(Cardinal);
  if Result then begin
    aValue := PCardinal(rrPtr)^;
    Inc(rrPtr, SizeOf(Cardinal));
  end;
end;

function TwbReflectionReader.ReadChunk(const aPlace: TwbReflectionPlace): Boolean;
begin
  var lType, lKeyType, lCount: Cardinal;
  if not ReadCardinal(lType) then
    Exit(False);

  case aPlace.rpSignature of
    rsOBJT, rsDIFF:
      Result := ReadValue(lType);
    rsLIST:
      Result := ReadCardinal(lCount) and ReadValues(rtNull, lType, lCount);
    rsMAPC: begin
      lKeyType := lType;
      Result := ReadCardinal(lType) and ReadCardinal(lCount) and ReadValues(lKeyType, lType, lCount);
    end;
  else begin
    if lType <> aPlace.rpClass then
      Exit(False);
    var lIsSoundHook := StringIs(lType, 'BGSAudio::WwiseSoundHook');
    while rrEndPtr - rrPtr > SizeOf(Cardinal) do begin
      if not ReadCardinal(lType) then
        Exit(False);
      if lIsSoundHook and (lType = rtUInt32) then
        AddFormID;
      if not ReadValue(lType, True) then
        Exit(False);
    end;
    Result := Skip(SizeOf(Cardinal));
  end;
  end;

  Result := Result and (rrPtr = rrEndPtr);
end;

function TwbReflectionReader.ReadField(const aClass: TwbReflectionClass; aIndex: Integer): Boolean;
begin
  var lField := aClass.rcFields^[aIndex];
  if aClass.rcIsChunkRef and (lField.rfType = rtUInt32) and StringIs(lField.rfName, 'RefID') then
    AddFormID;
  Result := ReadValue(lField.rfType);
end;

function TwbReflectionReader.ReadFields(const aClass: TwbReflectionClass): Boolean;
begin
  if not rrIsDiff then begin
    for var lIndex := 0 to Integer(aClass.rcFieldCount) - 1 do
      if not ReadField(aClass, lIndex) then
        Exit(False);
    Exit(True);
  end;

  repeat
    if rrEndPtr - rrPtr < SizeOf(Word) then
      Exit(False);
    var lIndex := PWord(rrPtr)^;
    Inc(rrPtr, SizeOf(Word));
    if lIndex = $FFFF then
      Exit(True);
    if (lIndex >= aClass.rcFieldCount) or not ReadField(aClass, lIndex) then
      Exit(False);
  until False;
end;

function TwbReflectionReader.ReadValue(aType: Cardinal; aInUserChunk: Boolean): Boolean;
begin
  Dec(rrValuesLeft);
  if rrValuesLeft < 0 then
    Exit(False);

  case aType of
    rtNull:
      Exit(True);
    $FFFFFF02:
      Exit((rrEndPtr - rrPtr >= SizeOf(Word)) and Skip(SizeOf(Word) + Cardinal(PWord(rrPtr)^)));
    $FFFFFF03:
      Exit(AddPlace(rsLIST));
    $FFFFFF04:
      Exit(AddPlace(rsMAPC));
    $FFFFFF05: begin
      var lType: Cardinal;
      if not ReadCardinal(lType) then
        Exit(False);
      if lType = rtUInt32 then
        AddFormID;
      if rrDepth >= MaxDepth then
        Exit(False);
      Inc(rrDepth);
      Result := ReadValue(lType);
      Dec(rrDepth);
      Exit;
    end;
    $FFFFFF08, $FFFFFF09, $FFFFFF10:
      Exit(Skip(1));
    $FFFFFF0A, $FFFFFF0B:
      Exit(Skip(2));
    $FFFFFF0C, rtUInt32, $FFFFFF11:
      Exit(Skip(4));
    $FFFFFF0E, $FFFFFF0F, $FFFFFF12:
      Exit(Skip(8));
  end;

  for var lIndex := 0 to Pred(rrClassCount) do
    if rrClasses[lIndex].rcName = aType then begin
      if (rrClasses[lIndex].rcFlags and cfUser <> 0) and not aInUserChunk then
        if rrIsDiff then
          Exit(AddPlace(rsUSRD, aType))
        else
          Exit(AddPlace(rsUSER, aType));
      if rrDepth >= MaxDepth then
        Exit(False);
      Inc(rrDepth);
      Result := ReadFields(rrClasses[lIndex]);
      Dec(rrDepth);
      Exit;
    end;

  Result := False;
end;

function TwbReflectionReader.ReadValues(aKeyType, aType, aCount: Cardinal): Boolean;
begin
  while aCount > 0 do begin
    var lPtr := rrPtr;
    var lPlaceCount := rrPlaceCount;
    if not (ReadValue(aKeyType) and ReadValue(aType)) then
      Exit(False);
    if (rrPtr = lPtr) and (rrPlaceCount = lPlaceCount) then
      Break;
    Dec(aCount);
  end;
  Result := True;
end;

procedure TwbReflectionReader.ReversePlaces(aFrom: Integer);
begin
  var lTo := Pred(rrPlaceCount);
  while aFrom < lTo do begin
    var lPlace := rrPlaces[aFrom];
    rrPlaces[aFrom] := rrPlaces[lTo];
    rrPlaces[lTo] := lPlace;
    Inc(aFrom);
    Dec(lTo);
  end;
end;

function TwbReflectionReader.Skip(aSize: Cardinal): Boolean;
begin
  Result := Int64(aSize) <= rrEndPtr - rrPtr;
  if Result then
    Inc(rrPtr, aSize);
end;

function TwbReflectionReader.StringIs(aOffset: Cardinal; const aText: AnsiString): Boolean;
begin
  var lLength := Succ(Length(aText));
  Result := Assigned(rrStrings) and (Int64(aOffset) + lLength <= rrStringsEnd - rrStrings) and CompareMem(rrStrings + aOffset, PAnsiChar(aText), lLength);
end;

{ TwbGameDefReflection }

function TwbGameDefReflection.wbREFLAtmosphereTypeEnum: IwbStringDefFormater;
begin
  Result :=
    wbStringEnum([
      'AT_TYPE_NONE',
      'AT_TYPE_OXYGEN',
      'AT_TYPE_LOW_OXYGEN',
      'AT_TYPE_HIGH_OXYGEN',
      'AT_TYPE_NITROGEN',
      'AT_TYPE_CARBON_DIOXIDE',
      'AT_TYPE_METHANE'
    ]);
end;

function TwbGameDefReflection.wbREFLAttachTypeEnum: IwbStringDefFormater;
begin
  Result :=
    wbStringEnum([
      'None',
      'AttachPosition',
      'SetPosition',
      'AttachRotation',
      'SetRotation',
      'AttachScale',
      'SetScale',
      'AttachPositionAndRotationFromNode',
      'AttachPositionAndScaleFromNode',
      'AttachRotationAndScaleFromNode',
      'AttachPositionRotationAndScaleFromNode',
      'SetPositionRotationAndScaleFromNode',
      'SetPositionSetRotationFromNode',
      'SetPositionAndScaleFromNode',
      'SetRotationAndScaleFromNode',
      'AttachPositionSetRotationFromNode',
      'AttachPositionSetScaleFromNode',
      'AttachRotationSetPositionFromNode',
      'AttachRotationSetScaleFromNode',
      'AttachScaleSetRotationFromNode',
      'AttachScaleSetPositionFromNode',
      'AttachPositionAndRotationSetScaleFromNode',
      'AttachPositionAndScaleSetRotationFromNode',
      'AttachPositionSetRotationAndScaleFromNode',
      'SetPositionAttachRotationAndScaleFromNode',
      'SetPositionAndScaleAttachRotationFromNode',
      'SetPositionAndRotationAttachScaleFromNode'
    ]);
end;

function TwbGameDefReflection.wbREFLCameraExposureModeEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['EXPOSURE_MODE_AUTO', 'EXPOSURE_MODE_FIXED', 'EXPOSURE_MODE_CAMERA']);
end;

function TwbGameDefReflection.wbREFLDOFModeEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['DOF_NONE', 'DOF_BACK', 'DOF_FRONT', 'DOF_FRONT_BACK']);
end;

function TwbGameDefReflection.wbREFLDynamicStateEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['NotDynamic', 'LightDynamic']);
end;

function TwbGameDefReflection.wbREFLEasingEnum: IwbStringDefFormater;
begin
  Result :=
    wbStringEnum([
      'Linear',
      'EaseInSine',        'EaseOutSine',        'EaseInOutSine',
      'EaseInQuad',        'EaseOutQuad',        'EaseInOutQuad',
      'EaseInCubic',       'EaseOutCubic',       'EaseInOutCubic',
      'EaseInQuart',       'EaseOutQuart',       'EaseInOutQuart',
      'EaseInQuint',       'EaseOutQuint',       'EaseInOutQuint',
      'EaseInExponential', 'EaseOutExponential', 'EaseInOutExponential',
      'EaseInCircular',    'EaseOutCircular',    'EaseInOutCircular',
      'EaseInBack',        'EaseOutBack',        'EaseInOutBack'
    ]);
end;

function TwbGameDefReflection.wbREFLFloatCurveEdgeEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['Clamp', 'Repeat', 'Mirror']);
end;

function TwbGameDefReflection.wbREFLFloatCurveTypeEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['Linear', 'CubicSpline', 'CubicBezier', 'QuadraticBezier', 'QuadraticSpline']);
end;

function TwbGameDefReflection.wbREFLInterpretAsEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['Absolute', 'Multiplier']);
end;

function TwbGameDefReflection.wbREFLMaskEnum(const aChannels: string): IwbStringDefFormater;
begin
  var lMasks: TArray<string>;
  SetLength(lMasks, Pred(1 shl Length(aChannels)));

  for var lMask := Low(lMasks) to High(lMasks) do
    for var lChannel := 1 to Length(aChannels) do
      if Succ(lMask) and (1 shl Pred(lChannel)) <> 0 then
      begin
        if lMasks[lMask] <> '' then
          lMasks[lMask] := lMasks[lMask] + ';';

        lMasks[lMask] := lMasks[lMask] + aChannels[lChannel];
      end;

  Result := wbStringEnum(lMasks);
end;

function TwbGameDefReflection.wbREFLOperationEnum : IwbStringDefFormater;
begin
  Result :=
    wbStringEnum([
    {0} 'Add',
    {1} 'Greater',
    {2} 'Multiply',
    {3} 'Replace'
    ]);
end;

function TwbGameDefReflection.wbREFLSequencePlayModeEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['Normal', 'Looping', 'SegmentLoop']);
end;

function TwbGameDefReflection.wbREFLToneMappingCurveTypeEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['ACESReference', 'ACESParametric', 'Hable']);
end;

function TwbGameDefReflection.wbREFLTransformHandlingEnum: IwbStringDefFormater;
begin
  Result := wbStringEnum(['Ignored', 'IsLocalToAttachmentNode', 'IsWorldTransform']);
end;

function TwbGameDefReflection.wbREFLWeatherSoundTypeEnum : IwbStringDefFormater;
begin
  Result :=
    wbStringEnum([
    {0} 'Default',
    {1} 'Precipitation',
    {2} 'Thunder',
    {3} 'Wind'
    ]);
end;

function TwbGameDefReflection.wbChunkArray(const aName  : string;
                                           const aChunk : IwbValueDef)
                                                        : IwbArrayDef;
begin
  var lSignatures: TArray<Cardinal>;
  var lChunkDef: IwbChunkDef;
  var lUnionDef: IwbUnionDef;
  var lStructDef: IwbStructDef;

  if Supports(aChunk, IwbChunkDef, lChunkDef) then
    lSignatures := [Cardinal(lChunkDef.ChunkSignature)]
  else
  if Supports(aChunk, IwbStructDef, lStructDef) and (lStructDef.MemberCount > 0) and
     Supports(lStructDef.Members[0], IwbChunkDef, lChunkDef)
  then
    lSignatures := [Cardinal(lChunkDef.ChunkSignature)]
  else
  if Supports(aChunk, IwbUnionDef, lUnionDef) then
  begin
    SetLength(lSignatures, lUnionDef.MemberCount);
    for var lIndex := 0 to Pred(lUnionDef.MemberCount) do
    begin
      if not Supports(lUnionDef.Members[lIndex], IwbChunkDef, lChunkDef) then
        raise Exception.Create('wbChunkArray "' + aName + '": union member ' + lIndex.ToString + ' must be a wbChunk');

      lSignatures[lIndex] := Cardinal(lChunkDef.ChunkSignature);
    end;
  end else
    raise Exception.Create('wbChunkArray "' + aName + '": element must be a wbChunk, a union of them or a struct that starts with one');

  Result :=
    wbArray(aName, aChunk, 0)
      .SetShouldInclude(function(aBasePtr: Pointer; aEndPtr: Pointer; const aArray: IwbElement): Boolean
       begin
         if not Assigned(aBasePtr) then
           Exit(True);

         if NativeUInt(aEndPtr) - NativeUInt(aBasePtr) < SizeOf(TwbChunkHeader) then
           Exit(False);

         var lSignature := Cardinal(PwbChunkHeader(aBasePtr).chSignature);
         for var lIndex := 0 to High(lSignatures) do
           if lSignatures[lIndex] = lSignature then
             Exit(True);

         Result := False;
       end);
end;

function TwbGameDefReflection.wbREFLActorValueSnapshot: TArray<IwbValueDef>;
begin
  Result := wbREFLSnapshotEntries();
  Result := Result + [
    wbREFLList('Actor Value Bindings', wbStruct('Actor Value Binding', [
      wbREFLFormID('Source', [AVIF])
    ]).SetToStr(wbREFLPropertyToStr), False, 'ActorValueSnapshot::ActorValueBinding', '..\Actor Value Bindings Tails'),
    wbREFLTails('Actor Value Bindings Tails', wbStruct('Path', [
      wbREFLList('Path', wbREFLString('Path'), False, 'String')
    ]))
  ];
end;

function TwbGameDefReflection.wbREFLAttachmentConfiguration(const aName     : string;
                                                                  aPosition : Boolean = False;
                                                                  aRotation : Boolean = False;
                                                                  aScale    : Boolean = False;
                                                            const aNodeType : string  = 'NiAVObject';
                                                                  aByName   : Boolean = False)
                                                                            : IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbInteger('Position Offset Enabled', itU8, wbBoolEnum).SetDefaultNativeValue(Ord(aPosition)),
      wbInteger('Rotation Offset Enabled', itU8, wbBoolEnum).SetDefaultNativeValue(Ord(aRotation)),
      wbInteger('Scale Offset Enabled', itU8, wbBoolEnum).SetDefaultNativeValue(Ord(aScale)),
      wbREFLString('Requires Node Type', wbStringEnum(['NiAVObject', 'NiNode']))
        .SetDefaultEditValue(aNodeType),
      wbREFLFloat3('Position Offset'),
      wbREFLFloat3('Rotation Offset'),
      wbFloat('Scale Offset').SetDefaultNativeValue(1),
      wbREFLSearchMethod('Search Method', False, aByName)
    ]);
end;

function TwbGameDefReflection.wbREFLChunks: IwbValueDef;
begin
  Result :=
    wbChunkArray('Chunks',
      wbUnion('Chunk', nil, [
        wbChunk(LIST, 'List', [
          wbInteger('Element Type', itS32, wbREFLStringToStr, wbREFLStringToInt),
          wbInteger('Count', itU32),
          wbREFLUnknown
        ]).SetSummaryKey([0, 1])
          .IncludeFlag(dfCollapsed),
        wbChunk(MAPC, 'Map', [
          wbInteger('Key Type', itS32, wbREFLStringToStr, wbREFLStringToInt),
          wbInteger('Value Type', itS32, wbREFLStringToStr, wbREFLStringToInt),
          wbInteger('Count', itU32),
          wbREFLUnknown
        ]).SetSummaryKey([0, 1, 2])
          .IncludeFlag(dfCollapsed),
        wbChunk(USER, 'User', [
          wbInteger('Class Name', itS32, wbREFLStringToStr, wbREFLStringToInt),
          wbREFLUnknown
        ]).SetSummaryKey([0])
          .IncludeFlag(dfCollapsed),
        wbChunk(USRD, 'User Diff', [
          wbInteger('Class Name', itS32, wbREFLStringToStr, wbREFLStringToInt),
          wbREFLUnknown
        ]).SetSummaryKey([0])
          .IncludeFlag(dfCollapsed)
      ])
    ).IncludeFlag(dfNotAlignable);
end;

function TwbGameDefReflection.wbREFLColor(const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLString('Operation', wbREFLOperationEnum).SetDefaultEditValue('Replace'),
      wbFloatRGBA('Value'),
      wbFloat('Blend Amount').SetNormalizer(wbNormalizeToRange(0, 1)).SetDefaultNativeValue(1)
    ]).SetSummaryKey([1])
      .IncludeFlag(dfCollapsed);
end;

function TwbGameDefReflection.wbREFLColorCurve(const aSig      : TwbSignature;
                                               const aName     : string;
                                               const aMaxInput : Double = 1)
                                                               : IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLFloatCurve(aSig, 'Red Channel', 0, aMaxInput),
      wbREFLFloatCurve(aSig, 'Green Channel', 0, aMaxInput),
      wbREFLFloatCurve(aSig, 'Blue Channel', 0, aMaxInput),
      wbREFLFloatCurve(aSig, 'Alpha Channel', 0, aMaxInput)
    ]);
end;

function TwbGameDefReflection.wbREFLController(const aSig    : TwbSignature;
                                                     aCurves : Boolean = True;
                                                     aLerps  : Boolean = True)
                                                             : IwbValueDef;

  function Color(const aName: string): IwbValueDef;
  begin
    Result :=
      wbStruct(aName, wbREFLMembers(aSig, [
        wbInteger('Red', itU8),
        wbInteger('Green', itU8),
        wbInteger('Blue', itU8),
        wbInteger('Alpha', itU8).SetDefaultNativeValue(255)
      ])).SetToStr(wbREFLDiffRGBAToStr)
         .IncludeFlag(dfCollapsed, clpRGBA in DefineOptions.Collapse);
  end;

  function Vector(const aName: string; const aFields: array of string): IwbValueDef;
  begin
    var lMembers: TArray<IwbValueDef>;

    SetLength(lMembers, Length(aFields));

    for var lIndex := 0 to High(lMembers) do
      lMembers[lIndex] := wbFloat(aFields[lIndex]);

    Result := wbREFLVector(aSig, aName, lMembers);
  end;

begin
  var lClasses: TArray<string>;
  var lMembers: TArray<IwbValueDef>;

  if aCurves then
  begin
    lClasses := [
      'BSBind::FloatCurveController',
      'BSBind::ColorCurveController',
      'BSBind::Float2DCurveController',
      'BSBind::Float3DCurveController',
      'BSBind::Float4DCurveController'
    ];

    lMembers := [
      wbREFLStruct(aSig, 'Float Curve Controller', [
        wbEmpty('Curve'),
        wbInteger('Loop', itU8, wbBoolEnum).SetDefaultNativeValue(1)
      ]),
      wbREFLStruct(aSig, 'Color Curve Controller', [
        wbREFLStruct(aSig, 'Curve', [
          wbEmpty('Red Channel'),
          wbEmpty('Green Channel'),
          wbEmpty('Blue Channel'),
          wbEmpty('Alpha Channel')
        ]),
        wbInteger('Loop', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Mask', wbREFLMaskEnum('RGBA')).SetDefaultEditValue('R;G;B;A')
      ]),
      wbREFLStruct(aSig, 'Float 2D Curve Controller', [
        wbREFLStruct(aSig, 'Curve', [
          wbEmpty('X Curve'),
          wbEmpty('Y Curve')
        ]),
        wbInteger('Loop', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Mask', wbREFLMaskEnum('XY')).SetDefaultEditValue('X;Y')
      ]),
      wbREFLStruct(aSig, 'Float 3D Curve Controller', [
        wbREFLStruct(aSig, 'Curve', [
          wbEmpty('X Curve'),
          wbEmpty('Y Curve'),
          wbEmpty('Z Curve')
        ]),
        wbInteger('Loop', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Mask', wbREFLMaskEnum('XYZ')).SetDefaultEditValue('X;Y;Z')
      ]),
      wbREFLStruct(aSig, 'Float 4D Curve Controller', [
        wbREFLStruct(aSig, 'Curve', [
          wbEmpty('X Curve'),
          wbEmpty('Y Curve'),
          wbEmpty('Z Curve'),
          wbEmpty('W Curve')
        ]),
        wbInteger('Loop', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Mask', wbREFLMaskEnum('XYZW')).SetDefaultEditValue('X;Y;Z;W')
      ])
    ];
  end;

  if aLerps then
  begin
    lClasses := lClasses + [
      'BSBind::FloatLerpController',
      'BSBind::ColorLerpController',
      'BSBind::Float2DLerpController',
      'BSBind::Float3DLerpController',
      'BSBind::Float4DLerpController'
    ];

    lMembers := lMembers + [
      wbREFLStruct(aSig, 'Float Lerp Controller', [
        wbFloat('Duration').SetDefaultNativeValue(1),
        wbInteger('Loop', itU8, wbBoolEnum),
        wbFloat('Start'),
        wbFloat('End').SetDefaultNativeValue(1),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear')
      ]),
      wbREFLStruct(aSig, 'Color Lerp Controller', [
        wbFloat('Duration').SetDefaultNativeValue(1),
        wbInteger('Loop', itU8, wbBoolEnum),
        Color('Start'),
        Color('End'),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear'),
        wbREFLString('Mask', wbREFLMaskEnum('RGBA')).SetDefaultEditValue('R;G;B;A')
      ]),
      wbREFLStruct(aSig, 'Float 2D Lerp Controller', [
        wbFloat('Duration').SetDefaultNativeValue(1),
        wbInteger('Loop', itU8, wbBoolEnum),
        Vector('Start', ['x', 'y']),
        Vector('End', ['x', 'y']),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear'),
        wbREFLString('Mask', wbREFLMaskEnum('XY')).SetDefaultEditValue('X;Y')
      ]),
      wbREFLStruct(aSig, 'Float 3D Lerp Controller', [
        wbFloat('Duration').SetDefaultNativeValue(1),
        wbInteger('Loop', itU8, wbBoolEnum),
        Vector('Start', ['x', 'y', 'z']),
        Vector('End', ['x', 'y', 'z']),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear'),
        wbREFLString('Mask', wbREFLMaskEnum('XYZ')).SetDefaultEditValue('X;Y;Z')
      ]),
      wbREFLStruct(aSig, 'Float 4D Lerp Controller', [
        wbFloat('Duration').SetDefaultNativeValue(1),
        wbInteger('Loop', itU8, wbBoolEnum),
        Vector('Start', ['x', 'y', 'z', 'w']),
        Vector('End', ['x', 'y', 'z', 'w']),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear'),
        wbREFLString('Mask', wbREFLMaskEnum('XYZW')).SetDefaultEditValue('X;Y;Z;W')
      ])
    ];
  end;

  if aCurves and aLerps then
  begin
    lClasses := lClasses + ['BSBind::TimerController', 'Null'];
    lMembers := lMembers + [wbREFLStruct(aSig, 'Timer Controller', []), wbEmpty('Null')];
  end;

  Result := wbREFLObject('Controller', lClasses, lMembers);
end;

function TwbGameDefReflection.wbREFLDiff(const aName   : string;
                                         const aClass  : string;
                                         const aFields : TArray<IwbValueDef>)
                                                       : IwbValueDef;
begin
  var lMembers: TArray<IwbValueDef> := [wbREFLType('Class Name', aClass)];

  lMembers := lMembers + wbREFLDiffFieldList('Diffs', 'Diff', 'Diff Name', aFields);

  Result := wbChunk(DIFF, aName, lMembers);
end;

function TwbGameDefReflection.wbREFLDiffChunks(const aField  : string;
                                               const aChunks : IwbValueDef)
                                                             : IwbValueDef;
begin
  var lPath := aField.Split(['\']);

  Result :=
    wbUnion(aChunks.Name,
      function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Integer
      begin
        Result := Ord(wbREFLDiffHasField(aElement, lPath));
      end, [
      wbEmpty('Unused'),
      aChunks
    ]).SetDontShow(
      function(const aElement: IwbElement): Boolean
      begin
        Result := not wbREFLDiffHasField(aElement, lPath);
      end);
end;

function TwbGameDefReflection.wbREFLDiffColor(const aName             : string;
                                              const aDefaultOperation : string = 'Replace')
                                                                      : IwbValueDef;

  function ColorValue(const aName: string): IwbValueDef;
  begin
    Result := wbFloat(aName, cpNormal, True, 255, 0)
      .SetNormalizer(wbNormalizeToRange(0, 255));
  end;

begin
  Result :=
    wbREFLDiffFields(aName, [
      wbREFLString('Operation', wbREFLOperationEnum).SetDefaultEditValue(aDefaultOperation),
      wbStruct('Value', wbREFLMembers(USRD, [
        ColorValue('Red'),
        ColorValue('Green'),
        ColorValue('Blue'),
        ColorValue('Alpha')
      ])).SetToStr(wbREFLDiffRGBAToStr)
         .IncludeFlag(dfCollapsed),
      wbFloat('Blend Amount').SetNormalizer(wbNormalizeToRange(0, 1)).SetDefaultNativeValue(1)
    ]);
end;

function TwbGameDefReflection.wbREFLDiffEffect(const aName: string): IwbValueDef;
begin
  Result :=
    wbREFLDiffFields(aName, [
      wbREFLFormID('Spell', [SPEL,NULL]),
      wbFloat('Threshold')
    ]);
end;

function TwbGameDefReflection.wbREFLDiffEnd: IwbValueDef;
begin
  Result := wbByteArray('Terminator', 2, cpIgnore)
    .SetDefaultEditValue('FF FF')
    .SetDontShow(wbAlwaysDontShow);
end;

function TwbGameDefReflection.wbREFLDiffFieldList(const aArrayName : string;
                                                  const aEntryName : string;
                                                  const aIndexName : string;
                                                  const aFields    : TArray<IwbValueDef>)
                                                                   : TArray<IwbValueDef>;
begin
  var lCount := Length(aFields);
  var lNames: TArray<string>;
  var lFields: TArray<IwbValueDef>;

  SetLength(lNames, lCount);
  SetLength(lFields, lCount);

  for var lIndex := 0 to Pred(lCount) do
  begin
    lNames[lIndex] := aFields[lIndex].Name;

    if Supports(aFields[lIndex], IwbEmptyDef) then
      lFields[lIndex] := wbInteger(lNames[lIndex], it0)
    else
      lFields[lIndex] := aFields[lIndex];
  end;

  var lFieldEnum := wbEnum(lNames);

  var lFieldToStr: TwbIntToStrCallback :=
    function(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string
    begin
      Result := '';
      case aType of
        ctToStr:
          Result := lFieldEnum.ToString(aInt, aElement, False);
        ctToSummary:
          Result := lFieldEnum.ToString(aInt, aElement, True);
        ctToEditValue:
          Result := lFieldEnum.ToEditValue(aInt, aElement);
        ctToSortKey:
          Result := IntToHex64(aInt, 4);
        ctCheck:
          Result := lFieldEnum.Check(aInt, aElement);
        ctEditType:
          Result := 'ComboBox';
        ctEditInfo: begin
          var lFree: TArray<string>;
          for var lField := 0 to High(lNames) do
            if wbREFLDiffFieldIsFree(aElement, lField) then
              lFree := lFree + [lNames[lField]];

          Result := wbREFLPickList(lFree);
        end;
      end;
    end;

  var lFieldToInt: TwbStrToIntCallback :=
    function(const aString: string; const aElement: IwbElement): Int64
    begin
      Result := lFieldEnum.FromEditValue(aString, aElement);

      if (Result < 0) or (Result >= lCount) then
        raise Exception.Create('"' + aString + '" is not a field of this object');

      if (esConstructionComplete in aElement.Container.ElementStates) and not wbREFLDiffFieldIsFree(aElement, Result) then
        raise Exception.Create('"' + aString + '" is already in the list');
    end;

  Result := [
    wbArrayS(aArrayName,
      wbStructSK([0], aEntryName, [
        wbInteger(aIndexName, itU16, lFieldToStr, lFieldToInt)
          .SetSetToDefault(
            function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean
            begin
              var lField := 0;
              while (lField < Pred(lCount)) and not wbREFLDiffFieldIsFree(aElement, lField) do
                Inc(lField);

              var lFieldName: IwbDataContainer;
              Result := Supports(aElement, IwbDataContainer, lFieldName) and Assigned(lFieldName.DataBasePtr);
              if Result then
                PWord(lFieldName.DataBasePtr)^ := lField;
            end)
          .SetAfterSet(wbREFLDiffFieldNameAfterSet),
        wbUnion('', wbREFLDecider, lFields).SetAfterSet(wbREFLDiffValueAfterSet)
      ]).SetSummaryKey([0, 1])
        .IncludeFlag(dfSummaryMembersNoName)
        .IncludeFlag(dfCollapsed)
    ).SetShouldInclude(
      function(aBasePtr, aEndPtr: Pointer; const aArray: IwbElement): Boolean
      begin
        Result := (NativeUInt(aEndPtr) - NativeUInt(aBasePtr) >= SizeOf(Word)) and (PWord(aBasePtr)^ < lCount);
      end
    ).SetMaxCount(lCount)
     .SetAfterSet(wbREFLDiffFieldsAfterSet),
    wbREFLDiffEnd()
  ];
end;

function TwbGameDefReflection.wbREFLDiffFields(const aName   : string;
                                               const aFields : TArray<IwbValueDef>)
                                                             : IwbValueDef;
begin
  Result := wbStruct(aName, wbREFLDiffFieldList('Fields', 'Field', 'Field Name', aFields)).SetSummaryKey([0]);
end;

function TwbGameDefReflection.wbREFLDiffFloat(const aName             : string;
                                              const aDefaultValue     : Double = 0;
                                              const aDefaultOperation : string = 'Replace';
                                              const aNormalizer       : TwbFloatNormalizer = nil)
                                                                      : IwbValueDef;
begin
  Result :=
    wbREFLDiffFields(aName, [
      wbREFLString('Operation', wbREFLOperationEnum).SetDefaultEditValue(aDefaultOperation),
      wbFloat('Value').SetNormalizer(aNormalizer).SetDefaultNativeValue(aDefaultValue),
      wbFloat('Blend Amount').SetNormalizer(wbNormalizeToRange(0, 1)).SetDefaultNativeValue(1)
    ]);
end;

function TwbGameDefReflection.wbREFLDiffFloat4(const aName     : string;
                                               const aDefaultX : Double = 0;
                                               const aDefaultY : Double = 0;
                                               const aDefaultZ : Double = 0;
                                               const aDefaultW : Double = 1)
                                                               : IwbValueDef;
begin
  Result :=
    wbREFLVector(USRD, aName, [
      wbFloat('X').SetDefaultNativeValue(aDefaultX).SetSetToDefault(wbREFLExactDefault(aDefaultX)),
      wbFloat('Y').SetDefaultNativeValue(aDefaultY).SetSetToDefault(wbREFLExactDefault(aDefaultY)),
      wbFloat('Z').SetDefaultNativeValue(aDefaultZ).SetSetToDefault(wbREFLExactDefault(aDefaultZ)),
      wbFloat('W').SetDefaultNativeValue(aDefaultW).SetSetToDefault(wbREFLExactDefault(aDefaultW))
    ]);
end;

function TwbGameDefReflection.wbREFLDiffImageSpaceSettings(aIsModifier: Boolean = False): IwbValueDef;

  function Value(const aName       : string;
                 const aValue      : Double;
                 const aOperation  : string;
                 const aNeutral    : Double;
                 const aNormalizer : TwbFloatNormalizer = nil)
                                   : IwbValueDef;
  begin
    Result :=
    if aIsModifier then
      wbREFLDiffFloat(aName, aNeutral, aOperation)
    else
      wbREFLDiffFloat(aName, aValue, 'Replace', aNormalizer);
  end;

begin
  var lColorOperation: string := 'Replace';
  var lMode: string := 'DOF_FRONT_BACK';
  if aIsModifier then begin
    lColorOperation := 'Add';
    lMode := 'DOF_NONE';
  end;

  Result :=
    wbREFLDiffFields('Settings', [
      wbFloat('Overall Blend Amount')
        .SetNormalizer(wbNormalizeToRange(0, 1))
        .SetDefaultNativeValue(1),
      wbInteger('Use Outdoor Exposure', itU8, wbBoolEnum),
      wbREFLDiffFields('Exposure', [
        wbREFLString('Camera Exposure Mode', wbREFLCameraExposureModeEnum)
          .SetDefaultEditValue('EXPOSURE_MODE_AUTO'),
        wbREFLDiffFields('Auto Exposure', [
          wbInteger('Enable Compensation Curve', itU8, wbBoolEnum)
            .SetDefaultNativeValue(Ord(not aIsModifier)),
          wbEmpty('Exposure Compensation Curve'),
          Value('Exposure Min', 0, 'Multiply', 1, wbNormalizeToRange(-6, 21)),
          Value('Exposure Max', 16, 'Multiply', 1, wbNormalizeToRange(-6, 21)),
          Value('Adapt Speed Down', 2, 'Multiply', 1),
          Value('Adapt Speed Up', 2, 'Multiply', 1),
          wbREFLDiffFields('Luminance Histogram', [
            Value('Ignored Darks Percentile', 20, 'Multiply', 1, wbNormalizeToRange(0, 100)),
            Value('Ignored Brights Percentile', 20, 'Multiply', 1, wbNormalizeToRange(0, 100))
          ])
        ]),
        Value('Fixed Value', 12, 'Multiply', 1, wbNormalizeToRange(-6, 21)),
        wbREFLDiffFields('Camera Exposure', [
          Value('Aperture', 16, 'Multiply', 1),
          Value('Time', 0.008, 'Multiply', 1),
          Value('ISO', 100, 'Multiply', 1)
        ])
      ]),
      wbREFLDiffFields('Sun And Sky', [
        wbREFLDiffFloat('Directional Light Illuminance Override', 6000, 'Replace', wbNormalizeToRange(0, 150000)),
        wbREFLDiffFloat('Indirect Lighting Sky Scale Override', 1, 'Replace', wbNormalizeToRange(0, 20)),
        wbREFLDiffFloat('Indirect Lighting Sky Target Ev100', 0, 'Replace', wbNormalizeToRange(-20, 20)),
        wbREFLDiffFloat('Indirect Lighting Sky Target Strength', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Sky Lighting Multiplier', 1, 'Replace', wbNormalizeToRange(0, 5)),
        wbREFLDiffFloat('Celestial Body Illuminance Scale Override', 1, 'Replace', wbNormalizeToRange(0, 2)),
        wbREFLDiffFloat('Celestial Body Indirect Illuminance Scale Override', 1, 'Replace', wbNormalizeToRange(0, 2)),
        wbREFLDiffFloat('Sun Disk Illuminance Scale Override', 0.1, 'Replace', wbNormalizeToRange(0, 2)),
        wbREFLDiffFloat('Sun Disk Indirect Illuminance Scale Override', 0.1, 'Replace', wbNormalizeToRange(0, 2)),
        wbREFLDiffFloat('Starfield Background Scale Override', 300, 'Replace', wbNormalizeToRange(0, 2000)),
        wbREFLDiffFloat('Starfield Star Brightness Scale Override', 110, 'Replace', wbNormalizeToRange(0, 2000)),
        wbREFLDiffFloat('Space Glow Background Scale Override', 80, 'Replace', wbNormalizeToRange(0, 350)),
        wbREFLDiffFloat('Cloud Direct Lighting Contribution', 1, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Cloud Indirect Lighting Contribution', 1, 'Replace', wbNormalizeToRange(0, 1))
      ]),
      wbREFLDiffFields('Bloom', [
        Value('Bloom Threshold Offset', 2.7, 'Add', 0),
        Value('Bloom Scale', 0.5, 'Multiply', 1),
        Value('Bloom Range Scale', 1, 'Multiply', 1)
      ]),
      wbREFLDiffFields('Cinematic', [
        Value('Saturation', 1, 'Multiply', 1),
        Value('Brightness', 1, 'Multiply', 1),
        Value('Contrast', 1, 'Multiply', 1),
        wbREFLDiffColor('Tint Color Value', lColorOperation),
        wbREFLDiffColor('Fade Color Value', lColorOperation),
        wbInteger('Use Outdoor LUT', itU8, wbBoolEnum),
        wbREFLString('Color Grading Texture'),
        wbFloat('Color Grading Amount')
          .SetNormalizer(wbNormalizeToRange(0, 1))
          .SetDefaultNativeValue(1)
      ]),
      wbREFLDiffFields('Depth Of Field', [
        wbREFLString('Mode', wbREFLDOFModeEnum).SetDefaultEditValue(lMode),
        wbInteger('No Sky', itU8, wbBoolEnum),
        Value('Strength Value', 0, 'Add', 0, wbNormalizeToRange(0, 4)),
        Value('Far Start Value', 0, 'Add', 0),
        Value('Far Plane Value', 0, 'Add', 0),
        Value('Far Opacity Value', 10, 'Add', 0),
        Value('Near Start Value', 0, 'Add', 0),
        Value('Near Plane Value', 0, 'Add', 0),
        Value('Near Opacity Value', 10, 'Add', 0),
        wbInteger('Use Target For Depth Of Field', itU8, wbBoolEnum)
      ]),
      wbREFLDiffFields('Blur', [
        Value('Blur Radius Value', 0, 'Greater', 0),
        Value('Double Vision Strength Value', 0, 'Greater', 0),
        Value('Motion Blur Strength Value', 0, 'Greater', 0)
      ]),
      wbREFLDiffFields('Radial Blur', [
        Value('Strength Value', 0, 'Add', 0),
        Value('Ramp Up Value', 0, 'Add', 0),
        Value('Ramp Down Value', 0, 'Add', 0),
        Value('Start Value', 0, 'Add', 0),
        Value('Down Start Value', 0, 'Add', 0),
        wbREFLDiffFloat('Center X Value', 0.5),
        wbREFLDiffFloat('Center Y Value', 0.5),
        wbInteger('Use Target For Radial Blur', itU8, wbBoolEnum)
      ]),
      wbREFLDiffFields('Ambient Occlusion', [
        Value('Intensity Value', 7, 'Add', 0)
      ]),
      wbREFLDiffFields('Fog', [
        Value('Fog Scale Value', 0.15, 'Add', 0)
      ]),
      wbREFLDiffFields('Volumetric Lighting', [
        Value('Fog Map Contribution', 1, 'Add', 0),
        wbREFLDiffFloat('Volumetric Lighting Directional Light Scale', 1, 'Replace', wbNormalizeToRange(0, 2)),
        wbREFLDiffFloat('Volumetric Lighting Directional Aniso Scale', 1, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Volumetric Indirect Light Contribution', 1, 'Replace', wbNormalizeToRange(0, 2))
      ]),
      wbREFLDiffFields('Indirect Lighting', [
        Value('Indirect Diffuse Multiplier', 1, 'Add', 0, wbNormalizeToRange(0, 3)),
        Value('Indirect Specular Multiplier', 1, 'Add', 0, wbNormalizeToRange(0, 3)),
        Value('Water Indirect Specular Multiplier', 1, 'Add', 0, wbNormalizeToRange(0, 3)),
        wbInteger('Use As Interior Criteria', itU8, wbBoolEnum),
        wbInteger('Block Cloth Wind If Interior', itU8, wbBoolEnum).SetDefaultNativeValue(1)
      ]),
      wbInteger('Override Tone Mapping', itU8, wbBoolEnum),
      wbREFLDiffFields('Tone Mapping', [
        wbREFLString('Curve Type', wbREFLToneMappingCurveTypeEnum).SetDefaultEditValue('ACESReference'),
        Value('White Point Value', 11.2, 'Multiply', 1, wbNormalizeToRange(0, 100)),
        Value('Tone Map E', 0.7, 'Multiply', 1),
        wbREFLDiffFloat('Hable Toe Strength', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Hable Toe Length', 0.7, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Hable Shoulder Strength', 5.5, 'Replace', wbNormalizeToRange(0, 10)),
        wbREFLDiffFloat('Hable Shoulder Length', 0.8, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Hable Shoulder Angle', 0, 'Replace', wbNormalizeToRange(0, 1))
      ])
    ]);
end;

function TwbGameDefReflection.wbREFLEffect(const aName: string): IwbValueDef;
begin
  Result :=
    wbStructSK([0], aName, [
      wbREFLFormID('Spell', [SPEL,NULL]),
      wbFloat('Threshold')
    ]).SetSummaryKey([0])
      .IncludeFlag(dfCollapsed);
end;

function TwbGameDefReflection.wbREFLEffectSequenceMap(const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLFormID('Parent Form', [EFSQ, NULL]),
      wbStruct('Map Metadata', [
        wbFloat('Timeline Start Time'),
        wbFloat('Timeline Units Per Pixel').SetDefaultNativeValue(1)
      ])
    ]);
end;

function TwbGameDefReflection.wbREFLEffectSequences: TArray<IwbValueDef>;

  function ObjectStruct(const aName       : string;
                        const aCommon     : TArray<IwbValueDef>;
                        const aMembers    : TArray<IwbValueDef>;
                        const aSummaryKey : TArray<Integer>)
                                          : IwbValueDef;
  begin
    var lMembers := aCommon;
    for var lMember in aMembers do
      lMembers := lMembers + [lMember];
    Result :=
      wbStruct(aName, lMembers)
        .SetSummaryKey(aSummaryKey)
        .IncludeFlag(dfSummaryMembersNoName);
  end;

  function ResourceID(const aName: string): IwbValueDef;
  begin
    Result :=
      wbStruct(aName, [
        wbInteger('Dir', itU32),
        wbInteger('File', itU32),
        wbInteger('Ext', itU32)
      ]);
  end;

  function UniqueID: IwbValueDef;
  begin
    Result :=
      wbStruct('Unique ID', [
        wbInteger('Dir', itU32).SetSetToDefault(wbREFLNewID),
        wbInteger('File', itU32).SetSetToDefault(wbREFLNewIDFile),
        wbInteger('Ext', itU32).SetSetToDefault(wbREFLNewID)
      ], cpIgnore).IncludeFlag(dfCollapsed)
                  .IncludeFlag(dfInternalEditOnly);
  end;

  function Interval(aLength: Integer): IwbValueDef;
  begin
    Result :=
      wbStruct('Interval', [
        wbInteger('Min', itU32)
          .SetSetToDefault(wbREFLNewEventMin)
          .SetAfterSet(wbREFLIntervalAfterSet(aLength)),
        wbInteger('Max', itU32)
          .SetDefaultNativeValue(aLength)
          .SetSetToDefault(wbREFLNewEventMax(aLength))
          .SetAfterSet(wbREFLIntervalAfterSet(aLength))
      ]).SetSummaryKey([0, 1])
        .SetSummaryDelimiter(' - ')
        .IncludeFlag(dfSummaryMembersNoName);
  end;

  function NodeAttachment(aPosition: Boolean = False): IwbValueDef;
  begin
    Result :=
      wbStruct('Node Attachment Configuration', [
        wbREFLAttachmentConfiguration('Config', aPosition)
      ]);
  end;

  function Event(const aName: string; aLength: Integer; const aMembers: TArray<IwbValueDef>): IwbValueDef;
  begin
    Result :=
      ObjectStruct(aName, [
        wbREFLString('Display Name'),
        UniqueID(),
        Interval(aLength)
      ], aMembers, [0, 2]).SetToStr(wbREFLEventToStr);
  end;

  function ValueEvent(const aName: string; aLength: Integer; const aMembers: TArray<IwbValueDef>): IwbValueDef;
  begin
    Result :=
      ObjectStruct(aName, [
        Interval(aLength),
        wbREFLString('Display Name'),
        UniqueID()
      ], aMembers, [1, 0]).SetToStr(wbREFLEventToStr);
  end;

  function Track(const aName: string; const aMembers: TArray<IwbValueDef>): IwbValueDef;
  begin
    Result :=
      ObjectStruct(aName, [
        wbREFLString('Display Name'),
        UniqueID(),
        wbInteger('Visible', itU8, wbBoolEnum).SetDefaultNativeValue(1)
      ], aMembers, [0]).SetToStr(wbREFLTrackToStr);
  end;

  function GroupTrack(const aName: string; const aMembers: TArray<IwbValueDef>): IwbValueDef;
  begin
    Result :=
      ObjectStruct(aName, [
        wbInteger('Visible', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Display Name'),
        UniqueID()
      ], aMembers, [1]).SetToStr(wbREFLTrackToStr);
  end;

  function NodeTrack(const aName: string; const aMembers: TArray<IwbValueDef>): IwbValueDef;
  begin
    Result :=
      ObjectStruct(aName, [
        wbInteger('Prefer REFR Enabled', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbInteger('Prefer REFR', itU8, wbBoolEnum),
        wbInteger('Visible', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Display Name'),
        UniqueID()
      ], aMembers, [3]).SetToStr(wbREFLTrackToStr);
  end;

begin
  var lEventsElement := wbREFLObject('Event', [
      'BSSequence::AnimationEvent',
      'BSSequence::CameraShakeEvent',
      'BSSequence::ColorCurveEvent',
      'BSSequence::ColorLerpEvent',
      'BSSequence::ColorNoiseEvent',
      'BSSequence::ColorTriggerEvent',
      'BSSequence::ConsoleScriptEvent',
      'BSSequence::CullEvent',
      'BSSequence::DissolveEvent',
      'BSSequence::Float2CurveEvent',
      'BSSequence::Float2LerpEvent',
      'BSSequence::Float2TriggerEvent',
      'BSSequence::FloatCurveEvent',
      'BSSequence::FloatLerpEvent',
      'BSSequence::FloatNoiseEvent',
      'BSSequence::FloatTriggerEvent',
      'BSSequence::ImageSpaceLifetimeEvent',
      'BSSequence::ImpactEffectEvent',
      'BSSequence::LightSpawnEvent',
      'BSSequence::LoopMarker',
      'BSSequence::MaterialFlipbookIndexGeneratorEvent',
      'BSSequence::NoteEvent',
      'BSSequence::ObjectSpawnEvent',
      'BSSequence::ParticleEvent',
      'BSSequence::PlaySubSequenceEvent',
      'BSSequence::ProjectedDecalSpawnEvent',
      'BSSequence::PropertyControllerEvent',
      'BSSequence::PropertyLerpControllerEvent',
      'BSSequence::ReferenceSpawnEvent',
      'BSSequence::RevertMaterialOverrideEvent',
      'BSSequence::SetPropertyEvent',
      'BSSequence::SoundEvent',
      'BSSequence::TriggerMaterialSwap',
      'BSSequence::VectorCurveEvent',
      'BSSequence::VectorLerpEvent',
      'BSSequence::VectorNoiseEvent',
      'BSSequence::VectorTriggerEvent'
    ], [
      Event('Animation Event', 0, [
        wbREFLString('Event Name')
          .SetToStr(wbREFLNotEmptyToStr('Warning: Please specify the EventName used to notify the animation graph'))
      ]),
      Event('Camera Shake Event', 30, [
        wbFloat('Shake Multiplier').SetNormalizer(wbNormalizeToRange(0, 1))
      ]),
      ValueEvent('Color Curve Event', 30, []),
      ValueEvent('Color Lerp Event', 30, [
        wbREFLFloat4('Start'),
        wbREFLFloat4('End'),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear')
      ]),
      ValueEvent('Color Noise Event', 30, [
        wbREFLFloat4('Min'),
        wbREFLFloat4('Max', 1, 1, 1)
      ]),
      ValueEvent('Color Trigger Event', 0, [
        wbREFLFloat4('Value')
      ]),
      Event('Console Script Event', 0, [
        wbREFLString('Command')
      ]),
      Event('Cull Event', 30, [
        wbInteger('Culled', itU8, wbBoolEnum).SetDefaultNativeValue(1)
      ]),
      Event('Dissolve Event', 30, [
        wbFloat('Initial Offset'),
        wbInteger('Clear Dissolve On End', itU8, wbBoolEnum).SetDefaultNativeValue(1)
      ]),
      ValueEvent('Float2 Curve Event', 30, []),
      ValueEvent('Float2 Lerp Event', 30, [
        wbREFLFloat2('Start'),
        wbREFLFloat2('End'),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear')
      ]),
      ValueEvent('Float2 Trigger Event', 0, [
        wbREFLFloat2('Value')
      ]),
      ValueEvent('Float Curve Event', 30, []),
      ValueEvent('Float Lerp Event', 30, [
        wbFloat('Start'),
        wbFloat('End'),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear')
      ]),
      ValueEvent('Float Noise Event', 30, [
        wbFloat('Min'),
        wbFloat('Max').SetDefaultNativeValue(1)
      ]),
      ValueEvent('Float Trigger Event', 0, [
        wbFloat('Value')
      ]),
      Event('Image Space Lifetime Event', 30, []),
      Event('Impact Effect Event', 0, []),
      Event('Light Spawn Event', 30, []),
      ValueEvent('Loop Marker', 30, []),
      Event('Material Flipbook Index Generator Event', 30, [
        wbInteger('Use Start Target Index', itU8, wbBoolEnum),
        wbREFLString('Transform Mode', wbStringEnum(['Offset', 'Difference'])).SetDefaultEditValue('Offset'),
        wbInteger('Start Target Index', itU32),
        wbInteger('Use Digit Mask', itU8, wbBoolEnum),
        wbInteger('Digit Mask', itU32).SetDefaultNativeValue(1)
      ]),
      ValueEvent('Note Event', 0, [
        wbREFLString('Name')
      ]),
      Event('Object Spawn Event', 30, []),
      Event('Particle Event', 30, []),
      Event('Play Sub Sequence Event', 30, [
        wbREFLString('Sequence Name').SetToStr(wbREFLNotEmptyToStr('Warning: Missing sequence name')),
        wbREFLFormID('External Form', [EFSQ, NULL]),
        wbREFLString('Play Mode', wbREFLSequencePlayModeEnum).SetDefaultEditValue('Normal'),
        wbFloat('Time Multiplier').SetDefaultNativeValue(1).SetAfterSet(wbREFLNotZeroAfterSet),
        wbFloat('Weight Multiplier').SetDefaultNativeValue(1)
      ]),
      Event('Projected Decal Spawn Event', 30, []),
      wbStruct('Property Controller Event', [
        wbREFLController(USER, True, False),
        wbInteger('Absolute', itU8, wbBoolEnum),
        wbREFLString('Display Name'),
        UniqueID,
        Interval(30)
      ]).SetSummaryKey([2, 4])
        .IncludeFlag(dfSummaryMembersNoName)
        .SetToStr(wbREFLEventToStr),
      wbStruct('Property Lerp Controller Event', [
        wbREFLController(USER, False, True),
        wbInteger('Absolute', itU8, wbBoolEnum),
        wbREFLString('Display Name'),
        UniqueID,
        Interval(30)
      ]).SetSummaryKey([2, 4])
        .IncludeFlag(dfSummaryMembersNoName)
        .SetToStr(wbREFLEventToStr),
      Event('Reference Spawn Event', 0, []),
      Event('Revert Material Override Event', 0, [
        wbREFLString('Display Type Name').SetDefaultEditValue('Revert Material')
      ]),
      Event('Set Property Event', 0, [
        wbREFLString('Mode', wbStringEnum(['SetValue', 'ScaleDefaultValue'])).SetDefaultEditValue('SetValue'),
        wbREFLPropertyValue('Value')
      ]),
      Event('Sound Event', 30, [
        wbStruct('Config', [
          wbInteger('Attach Sound To Refr', itU8, wbBoolEnum),
          wbREFLString('Node Name')
        ]),
        wbInteger('Force Stop Sound', itU8, wbBoolEnum),
        wbInteger('Kill Sound', itU8, wbBoolEnum)
      ]),
      Event('Trigger Material Swap', 0, [
        wbREFLString('Display Type Name').SetDefaultEditValue('Apply Material')
      ]),
      ValueEvent('Vector Curve Event', 30, []),
      ValueEvent('Vector Lerp Event', 30, [
        wbREFLFloat3('Start'),
        wbREFLFloat3('End'),
        wbREFLString('Easing', wbREFLEasingEnum).SetDefaultEditValue('Linear')
      ]),
      ValueEvent('Vector Noise Event', 30, [
        wbREFLFloat3('Min'),
        wbREFLFloat3('Max', 1, 1, 1)
      ]),
      ValueEvent('Vector Trigger Event', 0, [
        wbREFLFloat3('Value')
      ])
    ], wbREFLTrackClasses(1));

  var lEventsTail :=
    wbUnion('Events Tail', wbREFLTailDecider([
      'BSBind::FloatCurveController',   1,
      'BSSequence::FloatCurveEvent',    1,
      'BSSequence::SoundEvent',         2,
      'BSBind::Float2DCurveController', 3,
      'BSSequence::Float2CurveEvent',   3,
      'BSBind::Float3DCurveController', 4,
      'BSSequence::VectorCurveEvent',   4,
      'BSBind::ColorCurveController',   5,
      'BSSequence::ColorCurveEvent',    5,
      'BSBind::Float4DCurveController', 6
    ]), [
      {0} wbEmpty('No Tail'),
      {1} wbREFLFloatCurve(USER, 'Curve'),
      {2} wbREFLWeatherSound(USER, 'Sound'),
      {3} wbREFLFloat2DCurve(USER, 'Curve'),
      {4} wbREFLFloat3DCurve(USER, 'Curve'),
      {5} wbREFLColorCurve(USER, 'Curve'),
      {6} wbREFLFloat4DCurve(USER, 'Curve')
    ]);

  var lNestedTracksElement := wbREFLObject('Nested Track', [
      'BSSequence::AnimationTrack',
      'BSSequence::AnimationVariableTrack',
      'BSSequence::AnimationVectorVariableTrack',
      'BSSequence::CameraShakeStrengthTrack',
      'BSSequence::CameraShakeTrack',
      'BSSequence::DissolveFrequencyScaleTrack',
      'BSSequence::DissolveOffsetTrack',
      'BSSequence::DissolveTrack',
      'BSSequence::ImageSpaceStrengthTrack',
      'BSSequence::ImageSpaceTrack',
      'BSSequence::ImpactEffectTrack',
      'BSSequence::LightColorTrack',
      'BSSequence::LightEffectDirectReferenceTrack',
      'BSSequence::LightEffectReferenceTrack',
      'BSSequence::LightEffectTrack',
      'BSSequence::LightIntensityTrack',
      'BSSequence::LightLensFlareVisiblityTrack',
      'BSSequence::LightRadiusTrack',
      'BSSequence::MaterialFlipbookIndexTrack',
      'BSSequence::MaterialPropertyTrack',
      'BSSequence::MaterialTrack',
      'BSSequence::NoteTrack',
      'BSSequence::ObjectAttachmentSubnodeTrack',
      'BSSequence::ObjectAttachmentTrack',
      'BSSequence::ObjectSpawnTrack',
      'BSSequence::ParticleEffectReferenceTrack',
      'BSSequence::ParticleEffectTrack',
      'BSSequence::ParticleMaterialPropertyTrack',
      'BSSequence::ParticleParameterTrack',
      'BSSequence::PositionTrack',
      'BSSequence::ProjectedDecalAlphaTrack',
      'BSSequence::ProjectedDecalTrack',
      'BSSequence::RotationTrack',
      'BSSequence::ScaleTrack',
      'BSSequence::SceneNodeTrack',
      'BSSequence::ScriptTrack',
      'BSSequence::SoundTrack',
      'BSSequence::SubSequenceTrack',
      'BSSequence::TrackGroup',
      'BSSequence::VisibilityTrack'
    ], [
      GroupTrack('Animation Track', []),
      Track('Animation Variable Track', [
        wbREFLString('Variable')
          .SetToStr(wbREFLNotEmptyToStr('Warning: Please specify the animation graph variable to modify')),
        wbREFLString('Kind', wbStringEnum(['Bool', 'Int', 'Float', 'Vector'])).SetDefaultEditValue('Float')
      ]),
      Track('Animation Vector Variable Track', [
        wbREFLString('Variable')
          .SetToStr(wbREFLNotEmptyToStr('Warning: Please specify the animation graph variable to modify')),
        wbREFLString('Kind', wbStringEnum(['Vector', 'Quaternion'])).SetDefaultEditValue('Vector')
      ]),
      Track('Camera Shake Strength Track', [
        wbREFLString('Interpret As', wbREFLInterpretAsEnum).SetDefaultEditValue('Absolute')
      ]),
      GroupTrack('Camera Shake Track', [
        wbREFLString('Shake Type', wbStringEnum(['Normal', 'Spaceship'])).SetDefaultEditValue('Normal')
      ]),
      Track('Dissolve Frequency Scale Track', []),
      Track('Dissolve Offset Track', []),
      GroupTrack('Dissolve Track', [
        wbREFLString('Dissolve', wbStringEnum(['Uniform', 'Spherical', 'Planar']))
          .SetDefaultEditValue('Spherical'),
        wbREFLString('Anchor', wbStringEnum(['Node', 'Position'])).SetDefaultEditValue('Node'),
        NodeAttachment(),
        wbInteger('Use Bounds To Scale Dissolve', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbFloat('Range').SetDefaultNativeValue(0.5),
        wbREFLFloat3('Direction', 1, 0, -1)
      ]),
      Track('Image Space Strength Track', []),
      GroupTrack('Image Space Track', [
        wbREFLFloat3('Position'),
        wbREFLFormID('Image Space Form', [IMAD]),
        wbFloat('Inner Fade Distance'),
        wbFloat('Outer Fade Distance')
      ]),
      Track('Impact Effect Track', [
        wbREFLFormID('Impact Data Set', [IPDS]),
        NodeAttachment(),
        wbREFLFloat3('Raycast Direction', 0, 0, -1),
        wbFloat('Raycast Length').SetDefaultNativeValue(512),
        wbInteger('Apply Node Rotation', itU8, wbBoolEnum),
        wbInteger('Use Node Local Rotation', itU8, wbBoolEnum)
      ]),
      Track('Light Color Track', []),
      GroupTrack('Light Effect Direct Reference Track', [
        wbInteger('Prefer REFR Enabled', itU8, wbBoolEnum),
        wbInteger('Prefer REFR', itU8, wbBoolEnum),
        wbREFLLater('DynamicState', wbREFLString('Dynamic State', wbREFLDynamicStateEnum).SetDefaultEditValue('NotDynamic'))
      ]),
      GroupTrack('Light Effect Reference Track', [
        wbInteger('Prefer REFR Enabled', itU8, wbBoolEnum),
        wbInteger('Prefer REFR', itU8, wbBoolEnum),
        wbREFLLater('DynamicState', wbREFLString('Dynamic State', wbREFLDynamicStateEnum).SetDefaultEditValue('NotDynamic')),
        wbREFLString('Light Attachment Ref')
          .SetToStr(wbREFLNotEmptyToStr('Error: No valid light attachment reference found')),
        wbREFLFormID('Form Reference', [ACTI, LIGH])
      ]),
      GroupTrack('Light Effect Track', [
        wbInteger('Prefer REFR Enabled', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbInteger('Prefer REFR', itU8, wbBoolEnum),
        wbREFLLater('DynamicState', wbREFLString('Dynamic State', wbREFLDynamicStateEnum).SetDefaultEditValue('NotDynamic')),
        wbStruct('Light Attachment Configuration', [
          wbREFLAttachmentConfiguration('Config', True, True, False, 'NiNode'),
          wbREFLFormID('Light Form', [LIGH])
        ]),
        wbREFLString('Transform Handling', wbREFLTransformHandlingEnum).SetDefaultEditValue('Ignored')
      ]),
      Track('Light Intensity Track', [
        wbREFLString('Interpret As', wbREFLInterpretAsEnum).SetDefaultEditValue('Absolute')
      ]),
      Track('Light Lens Flare Visiblity Track', [
        wbInteger('Absolute', itU8, wbBoolEnum)
      ]),
      Track('Light Radius Track', [
        wbInteger('Absolute', itU8, wbBoolEnum)
      ]),
      Track('Material Flipbook Index Track', [
        wbREFLString('Layer', wbStringEnum([
          'MATERIAL_LAYER_0',
          'MATERIAL_LAYER_1',
          'MATERIAL_LAYER_2',
          'MATERIAL_LAYER_3',
          'MATERIAL_LAYER_4',
          'MATERIAL_LAYER_5',
          'MATERIAL_LAYER_6',
          'MATERIAL_LAYER_7',
          'MATERIAL_LAYER_8',
          'MATERIAL_LAYER_9'
        ])).SetDefaultEditValue('MATERIAL_LAYER_0'),
        wbInteger('Round To Nearest', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Mode', wbStringEnum(['None', 'Wrap', 'Clamp'])).SetDefaultEditValue('None'),
        wbInteger('Min Index', itU32),
        wbInteger('Max Index', itU32).SetDefaultNativeValue(16)
      ]),
      Track('Material Property Track', [
        wbREFLLater('Weighted', wbInteger('Weighted', itU8, wbBoolEnum)),
        wbREFLString('Material Property')
          .SetDefaultEditValue('OverallOpacity')
          .SetToStr(wbREFLNotEmptyToStr('Warning: Track is not bound to any property'))
      ]),
      GroupTrack('Material Track', [
        wbInteger('Override Material', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbREFLString('Material').SetToStr(wbREFLNotEmptyToStr('Warning: Please pick a material to use')),
        wbInteger('Apply To All Children', itU8, wbBoolEnum),
        wbInteger('Ignore Weapons', itU8, wbBoolEnum),
        wbInteger('Ignore Small Headparts', itU8, wbBoolEnum),
        wbInteger('Is Membrane', itU8, wbBoolEnum),
        wbInteger('Revert Material On Sequence End', itU8, wbBoolEnum),
        wbInteger('Delay Until All Texture Dependencies Ready', itU8, wbBoolEnum),
        wbInteger('Allow Reapply', itU8, wbBoolEnum),
        wbREFLString('Geo Share Behavior', wbStringEnum(['Ignore', 'Defer', 'Replace']))
          .SetDefaultEditValue('Ignore')
      ]),
      GroupTrack('Note Track', []),
      NodeTrack('Object Attachment Subnode Track', [
        NodeAttachment()
      ]),
      NodeTrack('Object Attachment Track', [
        wbREFLObjectAttachment('Object Attachment Configuration')
      ]),
      Track('Object Spawn Track', [
        wbREFLAttachmentConfiguration('Config', True, True, True),
        wbREFLObject('Object To Spawn', [
          'BSSequence::ExplosionObjectSpawn'
        ], [
          wbStruct('Explosion Object Spawn', [
            wbREFLFormID('Explosion Form', [EXPL])
          ])
        ]),
        wbInteger('Prefer REFR', itU8, wbBoolEnum)
      ]),
      GroupTrack('Particle Effect Reference Track', [
        wbREFLString('Particle System Define Ref')
          .SetToStr(wbREFLNotEmptyToStr('Error: No valid particle reference found')),
        wbREFLFormID('Form Reference', [ACTI, FURN, STAT])
      ]),
      GroupTrack('Particle Effect Track', [
        wbREFLParticleAttachment('Particle Attachment Configuration'),
        wbREFLString('Transform Handling', wbREFLTransformHandlingEnum).SetDefaultEditValue('Ignored')
      ]),
      Track('Particle Material Property Track', [
        wbREFLLater('Weighted', wbInteger('Weighted', itU8, wbBoolEnum)),
        wbStruct('Particle Material Property', [
          wbStruct('Emitter ID', [
            wbInteger('Value', itU32).SetDefaultNativeValue($FFFFFFFF)
          ]),
          ResourceID('Material Resource ID'),
          wbREFLString('Material Property')
            .SetToStr(wbREFLNotEmptyToStr('Error: No material property specified'))
        ]).SetSummaryKey([2])
      ]),
      Track('Particle Parameter Track', [
        wbREFLLater('Weighted', wbInteger('Weighted', itU8, wbBoolEnum)),
        wbREFLString('Parameter Name').SetToStr(wbREFLNotEmptyToStr('Warning: Empty parameter name'))
      ]),
      Track('Position Track', [
        wbInteger('Absolute', itU8, wbBoolEnum),
        wbInteger('Reset On Loop', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbInteger('Reset On End', itU8, wbBoolEnum)
      ]),
      Track('Projected Decal Alpha Track', []),
      GroupTrack('Projected Decal Track', [
        wbREFLString('Spawn Method', wbStringEnum(['RaycastFromNode', 'Position']))
          .SetDefaultEditValue('RaycastFromNode'),
        wbREFLFormID('Projected Decal Form', [PDCL]),
        wbInteger('Is Permanent', itU8, wbBoolEnum),
        wbREFLFloat2('Decal Size', 1, 1),
        wbFloat('Alpha').SetDefaultNativeValue(1),
        NodeAttachment(True),
        wbInteger('Use World Aligned Raycast Direction', itU8, wbBoolEnum),
        wbREFLFloat3('Raycast Direction', 0, 0, -1),
        wbFloat('Raycast Length').SetDefaultNativeValue(10)
      ]),
      Track('Rotation Track', [
        wbInteger('Absolute', itU8, wbBoolEnum),
        wbInteger('Reset On Loop', itU8, wbBoolEnum).SetDefaultNativeValue(1),
        wbInteger('Reset On End', itU8, wbBoolEnum)
      ]),
      Track('Scale Track', []),
      NodeTrack('Scene Node Track', [
        NodeAttachment()
      ]),
      Track('Script Track', []),
      Track('Sound Track', [
        wbInteger('Play On Culled Nodes', itU8, wbBoolEnum)
      ]),
      Track('Sub Sequence Track', []),
      GroupTrack('Track Group', []),
      Track('Visibility Track', [
        wbREFLString('Mode', wbStringEnum(['Cull', 'CullGeometry', 'AlphaFade'])).SetDefaultEditValue('Cull')
      ])
    ], wbREFLTrackClasses(2));

  var lTrack: TArray<IwbValueDef> := [
    wbREFLList('Events', lEventsElement, False, 'Ref', '..\Events Tails'),
    wbREFLTails('Events Tails', lEventsTail),
    wbREFLList('Nested Tracks', lNestedTracksElement, False, 'Ref', '..\Nested Tracks Tails'),
    wbREFLTails('Nested Tracks Tails', wbRecursive('Nested Tracks Tail', 3))
  ];
  var lTrackWithVariables: TArray<IwbValueDef> := lTrack + wbREFLActorValueSnapshot();

  var lNestedTracksTail :=
    wbUnion('Nested Tracks Tail', wbREFLTailDecider([
      'BSSequence::AnimationTrack',                  1,
      'BSSequence::CameraShakeTrack',                1,
      'BSSequence::DissolveTrack',                   1,
      'BSSequence::ImageSpaceTrack',                 1,
      'BSSequence::LightEffectDirectReferenceTrack', 1,
      'BSSequence::LightEffectReferenceTrack',       1,
      'BSSequence::LightEffectTrack',                1,
      'BSSequence::ObjectAttachmentSubnodeTrack',    1,
      'BSSequence::ObjectAttachmentTrack',           1,
      'BSSequence::ParticleEffectReferenceTrack',    1,
      'BSSequence::ProjectedDecalTrack',             1,
      'BSSequence::SceneNodeTrack',                  1,
      'BSSequence::TrackGroup',                      1,
      'BSSequence::MaterialTrack',                   2,
      'BSSequence::ParticleEffectTrack',             2,
      'Null',                                        3
    ]), [
      {0} wbStruct('Track', [
        wbREFLList('Events', lEventsElement, False, 'Ref', '..\Events Tails'),
        wbREFLTails('Events Tails', lEventsTail)
      ]),
      {1} wbStruct('Track', lTrack),
      {2} wbStruct('Track', lTrackWithVariables),
      {3} wbEmpty('No Tail')
    ]);

  var lSequencesTail :=
    wbStruct('Sequence', [
      wbREFLList('Events', lEventsElement, False, 'Ref', '..\Events Tails'),
      wbREFLTails('Events Tails', lEventsTail),
      wbREFLList('Nested Tracks', lNestedTracksElement, False, 'Ref', '..\Nested Tracks Tails'),
      wbREFLTails('Nested Tracks Tails', lNestedTracksTail)
    ]);

  Result := [
    wbREFLMap('Sequences',
      wbREFLString('Key').SetToStr(wbREFLUniqueToStr()),
      wbREFLObject('Value', [
        'BSSequence::Sequence'
      ], [
        wbStruct('Sequence', [
          wbStruct('Tracks', [
            wbInteger('Visible', itU8, wbBoolEnum).SetDefaultNativeValue(1),
            wbREFLString('Display Name'),
            UniqueID
          ]).SetToStr(wbREFLTrackToStr),
          wbInteger('User Duration', itU32),
          wbInteger('Ticks Per Second', itU32).SetDefaultNativeValue(30).SetAfterSet(wbREFLTicksAfterSet),
          wbInteger('Random Time Offset', itU32),
          wbStruct('Random Play Speed Range', [
            wbFloat('Min').SetDefaultNativeValue(1),
            wbFloat('Max').SetDefaultNativeValue(1)
          ]),
          wbFloat('Reciprocal Tick Rate', cpIgnore, True, 1, 7)
            .SetDefaultNativeValue(1 / 30)
            .IncludeFlag(dfInternalEditOnly),
          wbREFLString('Play Mode', wbREFLSequencePlayModeEnum).SetDefaultEditValue('Normal'),
          wbInteger('Auto Play', itU8, wbBoolEnum),
          wbInteger('Should Rescale', itU8, wbBoolEnum).SetDefaultNativeValue(1),
          wbInteger('Warm Up', itU8, wbBoolEnum),
          wbStruct('Loop Segment', [
            wbInteger('Min', itU32),
            wbInteger('Max', itU32)
          ], cpIgnore).SetSummaryKey([0, 1])
                      .SetSummaryDelimiter(' - ')
                      .IncludeFlag(dfSummaryMembersNoName)
                      .IncludeFlag(dfInternalEditOnly),
          wbInteger('Has Errors', itU8, wbBoolEnum)
        ]).SetToStr(wbREFLSequenceToStr)
      ]),
      'String', 'Ref', '..\Sequences Tails'),
    wbREFLTails('Sequences Tails', lSequencesTail),
    wbChunk(MAPC, 'Metadata', [
      wbREFLType('Key Type', 'Null'),
      wbREFLType('Value Type', 'Null'),
      wbArray('Metadata', wbStruct('Entry', [
        wbStruct('Key', [
          ResourceID('Sequence ID'),
          ResourceID('Object ID')
        ]),
        wbStruct('Value', [
          wbStruct('Parent', [
            ResourceID('Sequence ID'),
            ResourceID('Object ID')
          ]),
          wbInteger('Order', itU32),
          wbInteger('Collapsed', itU8, wbBoolEnum)
        ])
      ]), -1)
        .SetAfterSet(wbREFLTypesAfterSet(['EffectSequenceMetadataID', 'EffectSequenceObjectMetadata']))
        .IncludeFlag(dfNotAlignable)
    ], cpIgnore).IncludeFlag(dfCollapsed)
                .IncludeFlag(dfInternalEditOnly)
  ];
end;

function TwbGameDefReflection.wbREFLFixedList(const aName        : string;
                                              const aElement     : IwbValueDef;
                                              const aElementType : string;
                                                    aCount       : Integer)
                                                                 : IwbValueDef;
begin
  Result := wbChunk(LIST, aName, [
    wbREFLType('Element Type', aElementType),
    wbInteger('Count', itU32, nil, cpIgnore)
      .SetDefaultNativeValue(aCount)
      .SetDontShow(wbAlwaysDontShow),
    wbArray(aName, aElement, aCount)
  ]);
end;

function TwbGameDefReflection.wbREFLFloat(const aName               : string;
                                          const aDefaultValue       : Double = 0;
                                          const aDefaultBlendAmount : Double = 1;
                                          const aNormalizer         : TwbFloatNormalizer = nil)
                                                                    : IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLString('Operation', wbREFLOperationEnum)
        .SetDefaultEditValue('Replace'),
      wbFloat('Value').SetNormalizer(aNormalizer).SetDefaultNativeValue(aDefaultValue),
      wbFloat('Blend Amount').SetNormalizer(wbNormalizeToRange(0, 1)).SetDefaultNativeValue(aDefaultBlendAmount)
    ]).SetSummaryKey([1])
      .IncludeFlag(dfCollapsed);
end;

function TwbGameDefReflection.wbREFLFloat2(const aName     : string;
                                           const aDefaultX : Double = 0;
                                           const aDefaultY : Double = 0)
                                                           : IwbValueDef;
begin
  Result :=
    wbREFLVector(USER, aName, [
      wbFloat('x').SetDefaultNativeValue(aDefaultX),
      wbFloat('y').SetDefaultNativeValue(aDefaultY)
    ]);
end;

function TwbGameDefReflection.wbREFLFloat2DCurve(const aSig: TwbSignature; const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLFloatCurve(aSig, 'X Curve'),
      wbREFLFloatCurve(aSig, 'Y Curve')
    ]);
end;

function TwbGameDefReflection.wbREFLFloat3(const aName     : string;
                                           const aDefaultX : Double = 0;
                                           const aDefaultY : Double = 0;
                                           const aDefaultZ : Double = 0)
                                                           : IwbValueDef;
begin
  Result :=
    wbREFLVector(USER, aName, [
      wbFloat('X').SetDefaultNativeValue(aDefaultX),
      wbFloat('Y').SetDefaultNativeValue(aDefaultY),
      wbFloat('Z').SetDefaultNativeValue(aDefaultZ)
    ]);
end;

function TwbGameDefReflection.wbREFLFloat3DCurve(const aSig: TwbSignature; const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLFloatCurve(aSig, 'X Curve'),
      wbREFLFloatCurve(aSig, 'Y Curve'),
      wbREFLFloatCurve(aSig, 'Z Curve')
    ]);
end;

function TwbGameDefReflection.wbREFLFloat4(const aName     : string;
                                           const aDefaultX : Double = 0;
                                           const aDefaultY : Double = 0;
                                           const aDefaultZ : Double = 0;
                                           const aDefaultW : Double = 1)
                                                           : IwbValueDef;
begin
  Result :=
    wbREFLVector(USER, aName, [
      wbFloat('X').SetDefaultNativeValue(aDefaultX).SetSetToDefault(wbREFLExactDefault(aDefaultX)),
      wbFloat('Y').SetDefaultNativeValue(aDefaultY).SetSetToDefault(wbREFLExactDefault(aDefaultY)),
      wbFloat('Z').SetDefaultNativeValue(aDefaultZ).SetSetToDefault(wbREFLExactDefault(aDefaultZ)),
      wbFloat('W').SetDefaultNativeValue(aDefaultW).SetSetToDefault(wbREFLExactDefault(aDefaultW))
    ]);
end;

function TwbGameDefReflection.wbREFLFloat4DCurve(const aSig: TwbSignature; const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLFloatCurve(aSig, 'X Curve'),
      wbREFLFloatCurve(aSig, 'Y Curve'),
      wbREFLFloatCurve(aSig, 'Z Curve'),
      wbREFLFloatCurve(aSig, 'W Curve')
    ]);
end;

function TwbGameDefReflection.wbREFLFloatCurve(const aSig          : TwbSignature;
                                               const aName         : string;
                                               const aMinInput     : Double = 0;
                                               const aMaxInput     : Double = 1;
                                               const aMinValue     : Double = 0;
                                               const aMaxValue     : Double = 1;
                                               const aDefaultValue : Double = 0.5)
                                                                   : IwbValueDef;
begin
  var lCurve: TArray<IwbValueDef> := [
    wbREFLType('Class Name', 'BSFloatCurve'),
    wbREFLType('Object Class', 'BSFloatCurve')
  ];
  lCurve := lCurve + wbREFLMembers(aSig, [
    wbEmpty('Controls'),
    wbFloat('Max Input').SetDefaultNativeValue(aMaxInput).SetAfterSet(wbREFLCurveAfterSet('Input')),
    wbFloat('Min Input').SetDefaultNativeValue(aMinInput).SetAfterSet(wbREFLCurveAfterSet('Input')),
    wbFloat('Input Distance', cpIgnore)
      .SetDefaultNativeValue(aMaxInput - aMinInput)
      .IncludeFlag(dfInternalEditOnly),
    wbFloat('Max Value').SetDefaultNativeValue(aMaxValue).SetAfterSet(wbREFLCurveAfterSet('Value')),
    wbFloat('Min Value').SetDefaultNativeValue(aMinValue).SetAfterSet(wbREFLCurveAfterSet('Value')),
    wbFloat('Default Value').SetDefaultNativeValue(aDefaultValue),
    wbREFLString('Type', wbREFLFloatCurveTypeEnum).SetDefaultEditValue('Linear'),
    wbREFLString('Edge', wbREFLFloatCurveEdgeEnum).SetDefaultEditValue('Clamp'),
    wbInteger('Is Sample Interpolating', itU8, wbBoolEnum).SetDefaultNativeValue(1)
  ]);
  lCurve := lCurve + [wbREFLListCount(1)];

  var lControl :=
    wbStruct('Control', wbREFLMembers(aSig, [
      wbFloat('Input'),
      wbFloat('Value')
    ]));

  if Cardinal(aSig) = Cardinal(USRD) then
    lControl.SetSummaryKey([1, 3])
  else
    lControl.SetSummaryKey([0, 1]);

  lControl.IncludeFlag(dfCollapsed);

  Result :=
    wbStruct(aName, [
      wbChunk(aSig, 'Curve', lCurve).SetToStr(wbREFLCurveToStr),
      wbREFLList('Controls', lControl, False, 'BSFloatCurve::Control')
    ]);
end;

function TwbGameDefReflection.wbREFLFormID(const aName : string;
                                           const aSigs : TwbSignatures = [])
                                                       : IwbValueDef;
begin
  Result :=
    wbStructSK([1], aName, [
      wbREFLType('Data Type', 'UInt32'),
      wbFormIDCK(aName, aSigs)
    ]).SetSummaryKey([1])
      .IncludeFlag(dfCollapsed);
end;

function TwbGameDefReflection.wbREFLList(const aName            : string;
                                         const aElement         : IwbValueDef;
                                               aSorted          : Boolean = False;
                                         const aElementType     : string = '';
                                         const aLinkedArrayPath : string = '')
                                                                : IwbValueDef;
begin
  var lArray :=
  if aSorted then
    wbArrayS(aName, aElement, -1)
  else
    wbArray(aName, aElement, -1);

  lArray.IncludeFlag(dfNotAlignable);

  if aElementType <> '' then
    lArray.SetAfterSet(wbREFLTypesAfterSet([aElementType]))
  else
    lArray.IncludeFlag(dfElementsFixed);

  if aLinkedArrayPath <> '' then
    lArray.SetLinkedArrayPath(aLinkedArrayPath);

  Result := wbChunk(LIST, aName, [
    wbREFLType('Element Type', 'Null'),
    lArray
  ]);
end;

function TwbGameDefReflection.wbREFLListCount(aCount: Integer): IwbValueDef;
begin
  Result := wbInteger('List Count', itU32, nil, cpIgnore)
    .SetDefaultNativeValue(aCount)
    .SetDontShow(wbAlwaysDontShow);
end;

function TwbGameDefReflection.wbREFLMap(const aName            : string;
                                        const aKey             : IwbValueDef;
                                        const aValue           : IwbValueDef;
                                        const aKeyType         : string;
                                        const aValueType       : string;
                                        const aLinkedArrayPath : string = '')
                                                               : IwbValueDef;
begin
  var lArray := wbArray(aName, wbStruct('Entry', [aKey, aValue]).SetSummaryKey([0]), -1);

  lArray.IncludeFlag(dfNotAlignable);
  lArray.SetAfterSet(wbREFLTypesAfterSet([aKeyType, aValueType]));

  if aLinkedArrayPath <> '' then
    lArray.SetLinkedArrayPath(aLinkedArrayPath);

  Result := wbChunk(MAPC, aName, [
    wbREFLType('Key Type', 'Null'),
    wbREFLType('Value Type', 'Null'),
    lArray
  ]);
end;

function TwbGameDefReflection.wbREFLMappings(const aSig: TwbSignature): IwbValueDef;
begin
  Result :=
    wbStruct('Mappings', [
      wbREFLList('Mappings',
        wbREFLStruct(aSig, 'Mapping', [
          wbREFLStruct(aSig, 'Address', [
            wbEmpty('Path')
          ]),
          wbREFLController(aSig)
        ]).SetToStr(wbREFLPropertyToStr), False, 'BSBind::Controllers::Mapping', '..\Mappings Tails'),
      wbREFLTails('Mappings Tails', wbStruct('Mapping', [
        wbREFLList('Path', wbREFLString('Path'), False, 'String'),
        wbUnion('Curves', wbREFLTailDecider([
          'BSBind::FloatCurveController',   1,
          'BSBind::Float2DCurveController', 2,
          'BSBind::Float3DCurveController', 3,
          'BSBind::Float4DCurveController', 4,
          'BSBind::ColorCurveController',   5
        ]), [
          {0} wbEmpty('No Curve'),
          {1} wbREFLFloatCurve(aSig, 'Curve'),
          {2} wbREFLFloat2DCurve(aSig, 'Curve'),
          {3} wbREFLFloat3DCurve(aSig, 'Curve'),
          {4} wbREFLFloat4DCurve(aSig, 'Curve'),
          {5} wbREFLColorCurve(aSig, 'Curve')
        ])
      ]))
    ]);
end;

function TwbGameDefReflection.wbREFLMembers(const aSig     : TwbSignature;
                                            const aMembers : TArray<IwbValueDef>)
                                                           : TArray<IwbValueDef>;
begin
  var lDiff := Cardinal(aSig) = Cardinal(USRD);

  Result := nil;
  for var lIndex := Low(aMembers) to High(aMembers) do begin
    if lDiff then
      Result := Result + [
        wbInteger('Field', itU16, nil, cpIgnore)
          .SetDefaultNativeValue(lIndex)
          .SetDontShow(wbAlwaysDontShow)
      ];
    if not Supports(aMembers[lIndex], IwbEmptyDef) then
      Result := Result + [aMembers[lIndex]];
  end;

  if lDiff then
    Result := Result + [wbREFLDiffEnd()];
end;

function TwbGameDefReflection.wbREFLObject(const aName           : string;
                                           const aClasses        : TArray<string>;
                                           const aMembers        : TArray<IwbValueDef>;
                                           const aAllowedClasses : TwbREFLClassesCallback = nil)
                                                                 : IwbValueDef;
begin
  if Length(aClasses) <> Length(aMembers) then
    raise Exception.Create('wbREFLObject "' + aName + '": classes and members must have the same length');

  var lCount := Length(aClasses);
  var lClasses: TArray<string>;
  var lMembers: TArray<IwbValueDef>;

  SetLength(lClasses, lCount);
  SetLength(lMembers, lCount);

  for var lIndex := 0 to Pred(lCount) do
  begin
    lClasses[lIndex] := aClasses[lIndex];
    lMembers[lIndex] := aMembers[lIndex];
  end;

  var lPickList := wbREFLPickList(lClasses);
  var lCanBeNull := IndexStr('Null', lClasses) >= 0;

  lClasses := lClasses + ['Null'];
  lMembers := lMembers + [wbEmpty('Null')];

  var lTypeToStr: TwbIntToStrCallback :=
    function(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string
    begin
      Result := '';
      case aType of
        ctEditType: Result := 'ComboBox';
        ctEditInfo: begin
          if Assigned(aAllowedClasses) then
            Result := wbREFLPickList(aAllowedClasses(aElement));

          if Result = '' then
            Result := lPickList;
        end;
        ctCheck: begin
          Result := wbREFLStringToStr(aInt, aElement, aType);
          if (Result <> '') or not Assigned(aElement) then
            Exit;

          var lClass := wbREFLStringToStr(aInt, aElement, ctToStr);

          if IndexStr(lClass, lClasses) < 0 then
            Result := '<Unknown: ' + lClass + '>'
          else if lClass = 'Null' then
          begin
            if not lCanBeNull then
              Result := '<Error: ' + aName + ' must be set>';
          end
          else
          if Assigned(aAllowedClasses) and
             (IndexStr(lClass, aAllowedClasses(aElement)) < 0)
          then
            Result := '<Error: A ' + lClass + ' may not be placed under a ' + wbREFLTrackClass(aElement) + ' track>';
        end;
      else
        Result := wbREFLStringToStr(aInt, aElement, aType);
      end;
    end;

  var lTypeToInt: TwbStrToIntCallback :=
    function(const aString: string; const aElement: IwbElement): Int64
    begin
      var lClass := IndexStr(aString, lClasses);
      if (lClass < 0) or (lClass >= lCount) then
        raise Exception.Create('"' + aString + '" can not be used here');

      Result := wbREFLStringToInt(aString, aElement);
    end;

  Result :=
    wbStruct(aName, [
      wbInteger('Data Type', itS32, lTypeToStr, lTypeToInt)
        .SetDefaultEditValue(lClasses[0])
        .SetSetToDefault(
          function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Boolean
          begin
            Result := False;
            if not Assigned(aAllowedClasses) or not Assigned(aElement) then
              Exit;

            var lAllowed := aAllowedClasses(aElement);
            if Length(lAllowed) < 1 then
              Exit;

            var lType := wbREFLStringToInt(lAllowed[0], aElement);
            var lDataType: IwbDataContainer;

            Result := Supports(aElement, IwbDataContainer, lDataType) and Assigned(lDataType.DataBasePtr);

            if Result then
              PInteger(lDataType.DataBasePtr)^ := lType;
          end)
        .SetAfterSet(wbREFLValueAfterSet),
      wbUnion('Object',
        function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Integer
        begin
          Result := 0;

          var lData: IwbDataContainer;
          var lIsSelf := Supports(aElement, IwbDataContainer, lData) and
                         (lData.ElementType in [etUnion, etValue]) and
                         (lData.DataBasePtr = aBasePtr) and
                         Assigned(lData.Container);

          var lType: Int64;
          if Assigned(aBasePtr) and not lIsSelf then
            lType := PInteger(PByte(aBasePtr) - SizeOf(Integer))^
          else begin
            var lContainer: IwbContainer;
            if not wbTryGetContainerFromUnion(aElement, lContainer) or (lContainer.ElementCount < 1) then
              Exit;

            var lValue := lContainer.Elements[0].NativeValue;
            if not VarIsOrdinal(lValue) then
              Exit;

            lType := lValue;
          end;

          var lClass := IndexStr(wbREFLStringToStr(lType, aElement, ctToStr), lClasses);
          if lClass > 0 then
            Result := lClass;
        end,
        lMembers).IncludeFlag(dfUnionLinked)
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed);
end;

function TwbGameDefReflection.wbREFLObjectAttachment(const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLAttachmentConfiguration('Config', True, True, True, 'NiNode'),
      wbREFLObject('Object To Attach', [
        'BSAttachConfig::ArtObjectAttach'
      ], [
        wbStruct('Art Object Attach', [
          wbREFLFormID('Art Form', [ARTO])
        ])
      ])
    ]);
end;

function TwbGameDefReflection.wbREFLParticleAttachment(const aName: string): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbREFLString('Particle System Path'),
      wbREFLString('Attach Type', wbREFLAttachTypeEnum).SetDefaultEditValue('None'),
      wbInteger('Respect Scene Transform', itU8, wbBoolEnum),
      wbREFLAttachmentConfiguration('Config', True, True, True),
      wbREFLString('Particle Render State', wbStringEnum([
        'RenderingState_Default',
        'RenderingState_NoPhotoMode',
        'EngineState_PhotoMode',
        'EngineState_HandScanner'
      ])).SetDefaultEditValue('RenderingState_Default'),
      wbInteger('Force Stop On Detach', itU8, wbBoolEnum),
      wbFloat('Prewarm Time').SetNormalizer(wbNormalizeToRange(0, 100))
    ]).SetSummaryKey([0]);
end;

function TwbGameDefReflection.wbREFLParticleSystemDefine: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLParticleAttachment('Attachment'),
    wbREFLString('Name'),
    wbREFLString('Spawn Method', wbStringEnum(['Standard', 'FromScalarAnimSequence', 'FromCode']))
      .SetDefaultEditValue('Standard')
  ];
end;

function TwbGameDefReflection.wbREFLParticleSystemDefines: TArray<IwbValueDef>;
begin
  var lDefine    := wbREFLParticleSystemDefine();
  var lVariables := wbREFLActorValueSnapshot();

  Result := [
    wbREFLList('Defines', wbStruct('Define', lDefine)
      .SetSummaryKey([1, 0])
      .IncludeFlag(dfSummaryMembersNoName), False, 'ParticleSystemDefine', '..\Defines Tails'),
    wbREFLTails('Defines Tails', wbStruct('Variables', lVariables))
  ];
end;

function TwbGameDefReflection.wbREFLPropertyValue(const aName: string): IwbValueDef;
begin
  Result :=
    wbREFLObject(aName, [
      'Float',
      'BSMaterial::Color',
      'BSMaterial::Scale',
      'XMFLOAT3',
      'XMFLOAT4'
    ], [
      wbFloat('Float'),
      wbStruct('Color', [
        wbREFLFloat4('Value')
      ]).SetSummaryKey([0]),
      wbStruct('Scale', [
        wbREFLFloat2('Value', 1, 1)
      ]).SetSummaryKey([0]),
      wbREFLFloat3('XMFLOAT3'),
      wbREFLFloat4('XMFLOAT4')
    ]);
end;

function TwbGameDefReflection.wbREFLSearchMethod(const aName      : string;
                                                       aCanBeNull : Boolean = False;
                                                       aByName    : Boolean = False)
                                                                  : IwbValueDef;
begin
  var lRootNode: IwbValueDef :=
    wbStruct('Search Root Node', [
      wbInteger('Search From Top Level Fade Node', itU8, wbBoolEnum)
    ]);

  var lSingleName: IwbValueDef :=
    wbStruct('Search Single Name Single Node', [
      wbInteger('Fallback To Root', itU8, wbBoolEnum),
      wbInteger('Search From Top Level Fade Node', itU8, wbBoolEnum),
      wbStruct('Node', [
        wbREFLString('Name')
      ])
    ]);

  if aCanBeNull then
    Result := wbREFLObject(aName, [
      'Null',
      'BSAttachConfig::SearchRootNode',
      'BSAttachConfig::SearchSingleNameSingleNode'
    ], [
      wbEmpty('Null'),
      lRootNode,
      lSingleName
    ])
  else if aByName then
    Result := wbREFLObject(aName, [
      'BSAttachConfig::SearchSingleNameSingleNode',
      'BSAttachConfig::SearchRootNode'
    ], [
      lSingleName,
      lRootNode
    ])
  else
    Result := wbREFLObject(aName, [
      'BSAttachConfig::SearchRootNode',
      'BSAttachConfig::SearchSingleNameSingleNode'
    ], [
      lRootNode,
      lSingleName
    ]);
end;

function TwbGameDefReflection.wbREFLSnapshotEntries: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLList('Entries', wbStruct('Entry', [
      wbREFLPropertyValue('Value')
    ]).SetToStr(wbREFLPropertyToStr), False, 'BSBind::Snapshot::Entry', '..\Entries Tails'),
    wbREFLTails('Entries Tails', wbStruct('Path', [
      wbREFLList('Path', wbREFLString('Path'), False, 'String')
    ]))
  ];
end;

function TwbGameDefReflection.wbREFLSoundReference(const aName: string = 'Sound'): IwbValueDef;
begin
  Result :=
    wbStruct(aName, [
      wbStruct('Event Set', [
        wbWwiseGuid('Start Event/Form')
          .SetSplitStorage($FFFFFF0F)
          .SetToStr(wbWwiseGUIDToStr),
        wbWwiseGuid('Stop')
          .SetSplitStorage($FFFFFF0F)
          .SetToStr(wbWwiseGUIDToStr),
        wbREFLFormID('Condition', [CNDF,NULL])
      ]).SetSummaryKey([0,1,2]),
      wbREFLFormID('Start Form', [WWED,NULL])
    ]).SetSummaryKey([0,1])
      .IncludeFlag(dfCollapsed);
end;

function TwbGameDefReflection.wbREFLString(const aName     : string;
                                           const aFormater : IwbStringDefFormater = nil)
                                                           : IwbValueDef;
begin
  Result := wbLenString(aName, 2).SetFormater(aFormater).IncludeFlag(dfHasZeroTerminator).IncludeFlag(dfHasZeroTerminatorWhenEmpty);

  if Assigned(aFormater) then
    Result := Result.SetToStr(
      procedure(var aValue: string; aBasePtr, aEndPtr: Pointer; const aElement: IwbElement; aType: TwbCallbackType)
      begin
        if (aType = ctCheck) and (aValue = '') and Assigned(aElement) then
          aValue := aFormater.Check(aElement.EditValue, aElement);
      end);
end;

function TwbGameDefReflection.wbREFLStruct(const aSig     : TwbSignature;
                                           const aName    : string;
                                           const aMembers : TArray<IwbValueDef>)
                                                          : IwbValueDef;
begin
  var lHasValues := False;
  for var lIndex := Low(aMembers) to High(aMembers) do
    if not Supports(aMembers[lIndex], IwbEmptyDef) then
      lHasValues := True;

  if lHasValues then
    Result := wbStruct(aName, wbREFLMembers(aSig, aMembers))
  else if Cardinal(aSig) = Cardinal(USRD) then
    Result := wbStruct(aName, wbREFLMembers(aSig, aMembers), cpIgnore).SetDontShow(wbAlwaysDontShow)
  else
    Result := wbEmpty(aName);
end;

function TwbGameDefReflection.wbREFLTails(const aName: string; const aElement: IwbValueDef): IwbValueDef;
begin
  Result := wbArray(aName, aElement.SetToStr(wbREFLTailToStr), wbREFLTailCount)
    .IncludeFlag(dfArrayLinked)
    .IncludeFlag(dfNotAlignable);
end;

function TwbGameDefReflection.wbREFLType(const aName: string; const aType: string): IwbValueDef;
begin
  Result :=
    wbInteger(aName, itS32, wbREFLStringToStr, wbREFLStringToInt, cpIgnore)
      .SetDefaultEditValue(aType)
      .IncludeFlag(dfInternalEditOnly);
end;

function TwbGameDefReflection.wbREFLUnknown: IwbValueDef;
begin
  Result := wbUnknown.IncludeFlag(dfDontAssign);
end;

function TwbGameDefReflection.wbREFLVector(const aSig     : TwbSignature;
                                           const aName    : string;
                                           const aMembers : TArray<IwbValueDef>)
                                                          : IwbValueDef;
begin
  var lKey: TArray<Integer>;
  SetLength(lKey, Length(aMembers));
  for var lIndex := 0 to High(lKey) do
    if Cardinal(aSig) = Cardinal(USRD) then
      lKey[lIndex] := Succ(2 * lIndex)
    else
      lKey[lIndex] := lIndex;

  Result :=
    wbStruct(aName, wbREFLMembers(aSig, aMembers))
      .SetSummaryKey(lKey)
      .SetSummaryMemberPrefixSuffix(lKey[0], '(', '')
      .SetSummaryMemberPrefixSuffix(lKey[High(lKey)], '', ')')
      .SetSummaryDelimiter(', ')
      .IncludeFlag(dfSummaryMembersNoName)
      .IncludeFlag(dfCollapsed);
end;

function TwbGameDefReflection.wbREFLWeatherSound(const aSig: TwbSignature; const aName: string): IwbValueDef;
begin
  Result :=
    wbChunk(aSig, aName, [
      wbREFLType('Class Name', 'BGSAudio::WwiseSoundHook'),
      wbREFLSoundReference,
      wbREFLListCount(0)
    ]);
end;

function TwbGameDefReflection.wbREFLClasses(const aClasses : TArray<TwbREFLClassInfo>)
                                                           : IwbValueDef;
begin
  var lInfos := aClasses;

  for var lInfo in lInfos do
    for var lField in lInfo.ciFields do
      if (IndexStr(lField.fiType, wbREFLTypes) < 0) and (wbREFLFindClass(lInfos, lField.fiType) < 0) then
        raise Exception.Create('wbREFLClasses: "' + lInfo.ciName + '" has a field of the class "' + lField.fiType + '", the list needs that one too');

  var lClassNameToStr: TwbIntToStrCallback :=
    function(aInt: Int64; const aElement: IwbElement; aType: TwbCallbackType): string
    begin
      Result := wbREFLStringToStr(aInt, aElement, aType);
      if (aType <> ctCheck) or (Result <> '') then
        Exit;

      Result := wbREFLClassProblem(aElement, lInfos);
    end;

  var lClassNameToInt: TwbStrToIntCallback :=
    function(const aString: string; const aElement: IwbElement): Int64
    begin
      var lInfo := wbREFLFindClass(lInfos, aString);
      if lInfo < 0 then
        raise Exception.Create('"' + aString + '" is not a class of this reflection');

      var lReflection := aElement.ContainingSubRecord as IwbContainerElementRef;
      var lClass      := aElement.Container as IwbContainerElementRef;
      var lClasses    := lClass.Container as IwbContainerElementRef;

      Result := wbREFLStringOffset(lReflection, aString);

      var lFields := lClass.ElementByName['Fields'] as IwbContainerElementRef;
      for var lFieldInfo in lInfos[lInfo].ciFields do
      begin
        var lType := IndexStr(lFieldInfo.fiType, wbREFLTypes);
        if lType >= 0 then
          lType := lType + Low(wbREFLTypes) - 256
        else
          lType := wbREFLClassID(lReflection, lFieldInfo.fiType);

        var lField := lFields.Assign(wbAssignAdd, nil, False) as IwbContainerElementRef;
        with lField do
        begin
          ElementNativeValues['Field Name'] := wbREFLStringOffset(lReflection, lFieldInfo.fiName);
          ElementNativeValues['Field Type'] := lType;
          ElementNativeValues['Offset'] := lFieldInfo.fiOffset;
          ElementNativeValues['Size'] := lFieldInfo.fiSize;
        end;
      end;

      with lClass do
      begin
        ElementNativeValues['Version'] := lInfos[lInfo].ciVersion;
        ElementNativeValues['Flags'] := lInfos[lInfo].ciFlags;
      end;

      var lIndex := 0;
      for var lOther := 0 to Pred(lClasses.ElementCount) do
      begin
        var lOtherName := (lClasses.Elements[lOther] as IwbContainerElementRef).ElementEditValues['Class Name'];
        var lOtherInfo := wbREFLFindClass(lInfos, lOtherName);

        if (lOtherInfo >= 0) and (lOtherInfo < lInfo) then
          lIndex := Succ(lOther);
      end;

      lClasses.MoveElementTo(lClass, lIndex);
    end;

  Result :=
    wbChunkArray('Classes',
      wbChunk(CLAS, 'Class', [
        wbInteger('Class Name', itS32, lClassNameToStr, lClassNameToInt).SetDefaultNativeValue(wbREFLNull),
        wbInteger('Version', itU32),
        wbInteger('Flags', itU16,
          wbFlags(wbSparseFlags([
          2, 'User',
          3, 'Struct'
          ], False, 4))
        ).IncludeFlag(dfCollapsed, clpFlags in DefineOptions.Collapse),
        wbArray('Fields',
          wbStruct('Field', [
            wbInteger('Field Name', itS32, wbREFLStringToStr, wbREFLStringToInt),
            wbInteger('Field Type', itS32, wbREFLStringToStr, wbREFLStringToInt),
            wbInteger('Offset', itU16),
            wbInteger('Size', itU16)
          ]).SetSummaryKey([0])
            .IncludeFlag(dfCollapsed),
        -2).IncludeFlag(dfCollapsed)
      ]).SetSummaryKey([0])
        .IncludeFlag(dfCollapsed)
    ).SetCountPath('Type\Class Count', False)
     .IncludeFlag(dfCollapsed)
     .IncludeFlag(dfInternalEditOnly);
end;

function TwbGameDefReflection.wbREFLClassesATMO: IwbValueDef;
begin
  Result := wbREFLClasses([
    wbREFLClassXMFLOAT4(),
    wbREFLClass('BGSAtmosphere::CelestialBodySettings', [
      'CelestialBodyIlluminanceScale', 'Float', 0, 4
    ]),
    wbREFLClass('BGSAtmosphere::AtmosphereSettings', [
      'pParent',         'Ref',                                    0,  8,
      'Scattering',      'BGSAtmosphere::ScatteringSettings',      8, 96,
      'Stars',           'BGSAtmosphere::StarSettings',          104, 28,
      'CelestialBodies', 'BGSAtmosphere::CelestialBodySettings', 132,  4,
      'Overrides',       'BGSAtmosphere::OverrideSettings',      136,  8,
      'Misc',            'BGSAtmosphere::MiscSettings',          144, 48
    ]),
    wbREFLClass('BGSAtmosphere::OverrideSettings', [
      'pSunPresetOverride', 'Ref', 0, 8
    ]),
    wbREFLClass('BGSAtmosphere::ScatteringSettings::MieSettings', [
      'AerosolDensity',    'Float',    0,  4,
      'AerosolAbsorbtion', 'Float',    4,  4,
      'MieCoef',           'XMFLOAT4', 8, 16
    ]),
    wbREFLClass('BGSAtmosphere::ScatteringSettings::RayleighSettings', [
      'MoleculesPerUnitVolume',          'Float',     0,  4,
      'RefractiveIndexOfAir',            'Float',     4,  4,
      'DepolarizationFactor',            'Float',     8,  4,
      'UseOzoneAbsorptionApproximation', 'Bool',     12,  1,
      'OzoneAbsorptionCoef',             'XMFLOAT4', 16, 16,
      'RayleighCoef',                    'XMFLOAT4', 32, 16
    ]),
    wbREFLClass('BGSAtmosphere', [
      'Settings', 'BGSAtmosphere::AtmosphereSettings', 280, 192
    ]),
    wbREFLClass('BGSAtmosphere::MiscSettings', [
      'AtmosphereType',     'String',  0,  4,
      'InorganicResources', 'List',    8, 16,
      'pImageSpaceDay',     'Ref',    24,  8,
      'pImageSpaceNight',   'Ref',    32,  8,
      'pClimateOverride',   'Ref',    40,  8
    ]),
    wbREFLClass('BGSAtmosphere::StarSettings', [
      'PlanetStarfieldBackgroundScale',          'Float',  0, 4,
      'PlanetStarfieldBackgroundGIContribution', 'Float',  4, 4,
      'PlanetStarfieldStarBrightnessScale',      'Float',  8, 4,
      'PlanetStarGlowBackgroundScale',           'Float', 12, 4,
      'HorizonScatteringBlendScale',             'Float', 16, 4,
      'DisableSimulatedVisibility',              'Bool',  20, 1,
      'StaticVisibility',                        'Float', 24, 4
    ]),
    wbREFLClass('BGSAtmosphere::ScatteringSettings', [
      'Height',                'UInt32',                                               0,  4,
      'UseCustomCoefficients', 'Bool',                                                 4,  1,
      'Rayleigh',              'BGSAtmosphere::ScatteringSettings::RayleighSettings',  8, 48,
      'Mie',                   'BGSAtmosphere::ScatteringSettings::MieSettings',      56, 24,
      'AerosolPhaseFunction',  'Float',                                               80,  4,
      'ScatteringScale',       'Float',                                               84,  4,
      'EdgeEffectExponent',    'Float',                                               88,  4,
      'EdgeEffectCoefficient', 'Float',                                               92,  4
    ])
  ]);
end;

function TwbGameDefReflection.wbREFLClassesIMGS: IwbValueDef;
begin
  var lClasses: TArray<TwbREFLClassInfo> := [
    wbREFLClass('ImageSpaceSettings::ExposureSettings::AutoExposureSettings', [
      'EnableCompensationCurve',   'Bool',                                                               0,  1,
      'ExposureCompensationCurve', 'BSFloatCurve',                                                       8, 64,
      'ExposureMin',               'BSBlendable::FloatValue',                                           72, 12,
      'ExposureMax',               'BSBlendable::FloatValue',                                           84, 12,
      'AdaptSpeedDown',            'BSBlendable::FloatValue',                                           96, 12,
      'AdaptSpeedUp',              'BSBlendable::FloatValue',                                          108, 12,
      'LuminanceHistogram',        'ImageSpaceSettings::ExposureSettings::LuminanceHistogramSettings', 120, 24
    ]),
    wbREFLClass('ImageSpaceSettings::CinematicSettings', [
      'Saturation',          'BSBlendable::FloatValue',  0, 12,
      'Brightness',          'BSBlendable::FloatValue', 12, 12,
      'Contrast',            'BSBlendable::FloatValue', 24, 12,
      'TintColorValue',      'BSBlendable::ColorValue', 36, 24,
      'FadeColorValue',      'BSBlendable::ColorValue', 60, 24,
      'UseOutdoorLUT',       'Bool',                    84,  1,
      'ColorGradingTexture', 'String',                  88,  8,
      'ColorGradingAmount',  'Float',                   96,  4
    ]),
    wbREFLClass('ImageSpaceSettings::BlurSettings', [
      'BlurRadiusValue',           'BSBlendable::FloatValue',  0, 12,
      'DoubleVisionStrengthValue', 'BSBlendable::FloatValue', 12, 12,
      'MotionBlurStrengthValue',   'BSBlendable::FloatValue', 24, 12
    ]),
    wbREFLClass('ImageSpaceSettings::ExposureSettings::CameraExposureSettings', [
      'Aperture', 'BSBlendable::FloatValue',  0, 12,
      'Time',     'BSBlendable::FloatValue', 12, 12,
      'ISO',      'BSBlendable::FloatValue', 24, 12
    ]),
    wbREFLClass('ImageSpaceSettings::ExposureSettings', [
      'CameraExposureMode', 'String',                                                         0,   4,
      'AutoExposure',       'ImageSpaceSettings::ExposureSettings::AutoExposureSettings',     8, 160,
      'FixedValue',         'BSBlendable::FloatValue',                                      168,  12,
      'CameraExposure',     'ImageSpaceSettings::ExposureSettings::CameraExposureSettings', 180,  36
    ]),
    wbREFLClass('ImageSpaceSettings::DepthOfFieldSettings', [
      'Mode',                     'String',                   0,  4,
      'NoSky',                    'Bool',                     4,  1,
      'StrengthValue',            'BSBlendable::FloatValue',  8, 12,
      'FarStartValue',            'BSBlendable::FloatValue', 20, 12,
      'FarPlaneValue',            'BSBlendable::FloatValue', 32, 12,
      'FarOpacityValue',          'BSBlendable::FloatValue', 44, 12,
      'NearStartValue',           'BSBlendable::FloatValue', 56, 12,
      'NearPlaneValue',           'BSBlendable::FloatValue', 68, 12,
      'NearOpacityValue',         'BSBlendable::FloatValue', 80, 12,
      'UseTargetForDepthOfField', 'Bool',                    92,  1
    ]),
    wbREFLClassFloatCurveControl(),
    wbREFLClassColorValue(),
    wbREFLClass('ImageSpaceSettings::BloomSettings', [
      'BloomThresholdOffset', 'BSBlendable::FloatValue',  0, 12,
      'BloomScale',           'BSBlendable::FloatValue', 12, 12,
      'BloomRangeScale',      'BSBlendable::FloatValue', 24, 12
    ]),
    wbREFLClass('BSBind::Controllers', [
      'MappingsA',       'List',  0, 24,
      'UseRandomOffset', 'Bool', 24,  1
    ]),
    wbREFLClass('ImageSpaceSettings::IndirectLightingSettings', [
      'IndirectDiffuseMultiplier',       'BSBlendable::FloatValue',  0, 12,
      'IndirectSpecularMultiplier',      'BSBlendable::FloatValue', 12, 12,
      'WaterIndirectSpecularMultiplier', 'BSBlendable::FloatValue', 24, 12,
      'UseAsInteriorCriteria',           'Bool',                    36,  1,
      'BlockClothWindIfInterior',        'Bool',                    37,  1
    ]),
    wbREFLClass('ImageSpaceSettings', [
      'OverallBlendAmount',  'Float',                                            0,   4,
      'UseOutdoorExposure',  'Bool',                                             4,   1,
      'Exposure',            'ImageSpaceSettings::ExposureSettings',             8, 216,
      'SunAndSky',           'ImageSpaceSettings::SunAndSkySettings',          224, 168,
      'Bloom',               'ImageSpaceSettings::BloomSettings',              392,  36,
      'Cinematic',           'ImageSpaceSettings::CinematicSettings',          432, 112,
      'DepthOfField',        'ImageSpaceSettings::DepthOfFieldSettings',       544,  96,
      'Blur',                'ImageSpaceSettings::BlurSettings',               640,  36,
      'RadialBlur',          'ImageSpaceSettings::RadialBlurSettings',         676,  88,
      'AmbientOcclusion',    'ImageSpaceSettings::AmbientOcclusionSettings',   764,  12,
      'Fog',                 'ImageSpaceSettings::FogSettings',                776,  12,
      'VolumetricLighting',  'ImageSpaceSettings::VolumetricLightingSettings', 788,  48,
      'IndirectLighting',    'ImageSpaceSettings::IndirectLightingSettings',   836,  40,
      'OverrideToneMapping', 'Bool',                                           876,   1,
      'ToneMapping',         'ImageSpaceSettings::ToneMappingSettings',        880,  88
    ]),
    wbREFLClassXMFLOAT4(),
    wbREFLClassFloatCurve(),
    wbREFLClass('ImageSpaceSettings::ExposureSettings::LuminanceHistogramSettings', [
      'IgnoredDarksPercentile',   'BSBlendable::FloatValue',  0, 12,
      'IgnoredBrightsPercentile', 'BSBlendable::FloatValue', 12, 12
    ]),
    wbREFLClass('TESImageSpace', [
      'pParent',     'Ref',                  568,   8,
      'Settings',    'ImageSpaceSettings',   576, 976,
      'Controllers', 'BSBind::Controllers', 1552,  32
    ]),
    wbREFLClassFloatValue(),
    wbREFLClass('ImageSpaceSettings::ToneMappingSettings', [
      'CurveType',             'String',                   0,  1,
      'WhitePointValue',       'BSBlendable::FloatValue',  4, 12,
      'ToneMapE',              'BSBlendable::FloatValue', 16, 12,
      'HableToeStrength',      'BSBlendable::FloatValue', 28, 12,
      'HableToeLength',        'BSBlendable::FloatValue', 40, 12,
      'HableShoulderStrength', 'BSBlendable::FloatValue', 52, 12,
      'HableShoulderLength',   'BSBlendable::FloatValue', 64, 12,
      'HableShoulderAngle',    'BSBlendable::FloatValue', 76, 12
    ]),
    wbREFLClass('ImageSpaceSettings::VolumetricLightingSettings', [
      'FogMapContribution',                      'BSBlendable::FloatValue',  0, 12,
      'VolumetricLightingDirectionalLightScale', 'BSBlendable::FloatValue', 12, 12,
      'VolumetricLightingDirectionalAnisoScale', 'BSBlendable::FloatValue', 24, 12,
      'VolumetricIndirectLightContribution',     'BSBlendable::FloatValue', 36, 12
    ]),
    wbREFLClass('ImageSpaceSettings::FogSettings', [
      'FogScaleValue', 'BSBlendable::FloatValue', 0, 12
    ]),
    wbREFLClass('ImageSpaceSettings::AmbientOcclusionSettings', [
      'IntensityValue', 'BSBlendable::FloatValue', 0, 12
    ]),
    wbREFLClass('ImageSpaceSettings::SunAndSkySettings', [
      'DirectionalLightIlluminanceOverride',           'BSBlendable::FloatValue',   0, 12,
      'IndirectLightingSkyScaleOverride',              'BSBlendable::FloatValue',  12, 12,
      'IndirectLightingSkyTargetEv100',                'BSBlendable::FloatValue',  24, 12,
      'IndirectLightingSkyTargetStrength',             'BSBlendable::FloatValue',  36, 12,
      'SkyLightingMultiplier',                         'BSBlendable::FloatValue',  48, 12,
      'CelestialBodyIlluminanceScaleOverride',         'BSBlendable::FloatValue',  60, 12,
      'CelestialBodyIndirectIlluminanceScaleOverride', 'BSBlendable::FloatValue',  72, 12,
      'SunDiskIlluminanceScaleOverride',               'BSBlendable::FloatValue',  84, 12,
      'SunDiskIndirectIlluminanceScaleOverride',       'BSBlendable::FloatValue',  96, 12,
      'StarfieldBackgroundScaleOverride',              'BSBlendable::FloatValue', 108, 12,
      'StarfieldStarBrightnessScaleOverride',          'BSBlendable::FloatValue', 120, 12,
      'SpaceGlowBackgroundScaleOverride',              'BSBlendable::FloatValue', 132, 12,
      'CloudDirectLightingContribution',               'BSBlendable::FloatValue', 144, 12,
      'CloudIndirectLightingContribution',             'BSBlendable::FloatValue', 156, 12
    ]),
    wbREFLClass('ImageSpaceSettings::RadialBlurSettings', [
      'StrengthValue',          'BSBlendable::FloatValue',  0, 12,
      'RampUpValue',            'BSBlendable::FloatValue', 12, 12,
      'RampDownValue',          'BSBlendable::FloatValue', 24, 12,
      'StartValue',             'BSBlendable::FloatValue', 36, 12,
      'DownStartValue',         'BSBlendable::FloatValue', 48, 12,
      'CenterXValue',           'BSBlendable::FloatValue', 60, 12,
      'CenterYValue',           'BSBlendable::FloatValue', 72, 12,
      'UseTargetForRadialBlur', 'Bool',                    84,  1
    ]),
    wbREFLClassAddress(),
    wbREFLClass('BSBind::Controllers::Mapping', [
      'Address',    'BSBind::Address',  0, 48,
      'Controller', 'Ref',             48,  8
    ]),
    wbREFLClass('BSBind::TimerController', []),
    wbREFLClass('TESImageSpaceModifier', [
      'Settings',        'ImageSpaceSettings',   560, 976,
      'Controllers',     'BSBind::Controllers', 1536,  32,
      'PlayerHUDEffect', 'Bool',                1568,   1
    ])
  ];

  lClasses := lClasses + wbREFLControllerClasses();

  Result := wbREFLClasses(lClasses);
end;

function TwbGameDefReflection.wbREFLClassesPSDC: IwbValueDef;
begin
  var lClasses: TArray<TwbREFLClassInfo> := [
    wbREFLClass('BGSParticleSystemDefineCollection', [
      'Defines', 'List', 280, 24
    ]),
    wbREFLClass('ParticleFormComponent', [
      'Defines',          'List', 64, 24,
      'ReferenceDefines', 'List', 88, 24
    ]),
    wbREFLClass('ParticleSystemDefine', [
      'Attachment',  'BSAttachConfig::ParticleAttachment',   0, 760,
      'Name',        'String',                             760,   8,
      'SpawnMethod', 'String',                             768,   1
    ]),
    wbREFLClass('ParticleSystemDefineOverrides', [
      'OverrideSearchMethod', 'Bool',    0, 1,
      'SearchMethod',         'Ref',     8, 8,
      'OverrideAttachType',   'Bool',   16, 1,
      'AttachType',           'String', 17, 1
    ]),
    wbREFLClass('ParticleSystemReferenceDefine', [
      'pDefineCollection',  'Ref', 0,  8,
      'DefineOverridesMap', 'Map', 8, 64
    ]),
    wbREFLClassXMFLOAT2(),
    wbREFLClassXMFLOAT3(),
    wbREFLClassXMFLOAT4()
  ];

  lClasses := lClasses + wbREFLAttachmentClasses() + wbREFLSnapshotClasses();

  Result := wbREFLClasses(lClasses);
end;

function TwbGameDefReflection.wbREFLClassesSUNP: IwbValueDef;
begin
  Result := wbREFLClasses([
    wbREFLClass('BSGalaxy::BGSSunPresetForm::NightSettings', [
      'DirectionalColor',       'XMFLOAT4',  0, 16,
      'DirectionalIlluminance', 'Float',    16,  4,
      'GlareColor',             'XMFLOAT4', 20, 16
    ]),
    wbREFLClass('BSGalaxy::BGSSunPresetForm', [
      'pParent',              'Ref',                                          280,  8,
      'SunColor',             'XMFLOAT4',                                     288, 16,
      'SunIlluminance',       'Float',                                        304,  4,
      'SunGlareColor',        'XMFLOAT4',                                     308, 16,
      'SunDiskTexture',       'String',                                       328,  8,
      'SunDiskScreenSizeMin', 'Float',                                        336,  4,
      'SunDiskScreenSizeMax', 'Float',                                        340,  4,
      'DuskDawnPreset',       'BSGalaxy::BGSSunPresetForm::DawnDuskSettings', 344, 24,
      'NightPreset',          'BSGalaxy::BGSSunPresetForm::NightSettings',    368, 36
    ]),
    wbREFLClassXMFLOAT4(),
    wbREFLClass('BSGalaxy::BGSSunPresetForm::DawnDuskSettings', [
      'DirectionalColor',     'XMFLOAT4',  0, 16,
      'TransitionStartAngle', 'Float',    16,  4,
      'TransitionEndAngle',   'Float',    20,  4
    ])
  ]);
end;

function TwbGameDefReflection.wbREFLClassesWTHS: IwbValueDef;
begin
  Result := wbREFLClasses([
    wbREFLClassWwiseGUID(),
    wbREFLClass('BGSWeatherSettingsForm::SpellEffect', [
      'pTransitionSpell', 'Ref',  0, 8,
      'pMainSpell',       'Ref',  8, 8,
      'pConditions',      'Ref', 16, 8
    ]),
    wbREFLClass('BGSWeatherSettingsForm::ColorSettings', [
      'EffectLighting', 'BSBlendable::ColorValue',   0, 24,
      'FogFar',         'BSBlendable::ColorValue',  24, 24,
      'FogFarHigh',     'BSBlendable::ColorValue',  48, 24,
      'FogNear',        'BSBlendable::ColorValue',  72, 24,
      'FogNearHigh',    'BSBlendable::ColorValue',  96, 24,
      'Sun',            'BSBlendable::ColorValue', 120, 24,
      'SunGlare',       'BSBlendable::ColorValue', 144, 24,
      'Sunlight',       'BSBlendable::ColorValue', 168, 24,
      'MoonGlare',      'BSBlendable::ColorValue', 192, 24,
      'Moonlight',      'BSBlendable::ColorValue', 216, 24
    ]),
    wbREFLClassColorValue(),
    wbREFLClass('BGSWeatherSettingsForm::WeatherSound', [
      'SoundHook', 'BGSAudio::WwiseSoundHook',  0, 56,
      'Type',      'String',                   56,  1,
      'MinDelay',  'Float',                    60,  4,
      'MaxDelay',  'Float',                    64,  4
    ]),
    wbREFLClass('BGSWeatherSettingsForm::SoundEffectSettings', [
      'pVisualEffect',         'Ref',                                  0,  8,
      'BeginVisualEffect',     'BSBlendable::FloatValue',              8, 12,
      'EndVisualEffect',       'BSBlendable::FloatValue',             20, 12,
      'LightningStrikeEffect', 'BGSWeatherSettingsForm::MagicEffect', 32, 16,
      'WeatherActivateEffect', 'BGSWeatherSettingsForm::MagicEffect', 48, 16,
      'Sounds',                'List',                                64, 24
    ]),
    wbREFLClass('BGSWeatherSettingsForm::PrecipitationSettings', [
      'PrecipFadeIn',         'BSBlendable::FloatValue',   0, 12,
      'PrecipFadeOut',        'BSBlendable::FloatValue',  12, 12,
      'ThunderFadeIn',        'BSBlendable::FloatValue',  24, 12,
      'ThunderFadeOut',       'BSBlendable::FloatValue',  36, 12,
      'LightningColor',       'BSBlendable::ColorValue',  48, 24,
      'pLightningFX',         'Ref',                      72,  8,
      'LightningDistanceMin', 'BSBlendable::FloatValue',  80, 12,
      'LightningDistanceMax', 'BSBlendable::FloatValue',  92, 12,
      'LightningFieldOfView', 'BSBlendable::FloatValue', 104, 12
    ]),
    wbREFLClass('BGSWeatherSettingsForm::SpellSettings', [
      'TransitionThreshold', 'Float', 0,  4,
      'SpellItems',          'List',  8, 24
    ]),
    wbREFLClassFloatValue(),
    wbREFLClass('BGSWeatherSettingsForm::MagicEffect', [
      'pSpell',    'Ref',   0, 8,
      'Threshold', 'Float', 8, 4
    ]),
    wbREFLClass('BGSWeatherSettingsForm', [
      'pParent',                         'Ref',                                           280,   8,
      'pDisplayNameKeyword',             'Ref',                                           288,   8,
      'WeatherChoice',                   'BGSWeatherSettingsForm::WeatherChoiceSettings', 296,  24,
      'pImageSpace',                     'Ref',                                           320,   8,
      'pImageSpaceNight',                'Ref',                                           328,   8,
      'pVolumeticLighting',              'Ref',                                           336,   8,
      'pClouds',                         'Ref',                                           344,   8,
      'Colors',                          'BGSWeatherSettingsForm::ColorSettings',         352, 240,
      'pPrecipitationEffect',            'Ref',                                           592,   8,
      'Precipitation',                   'BGSWeatherSettingsForm::PrecipitationSettings', 600, 120,
      'SoundEffects',                    'BGSWeatherSettingsForm::SoundEffectSettings',   720,  88,
      'pOptionalPhotoModeEffect',        'Ref',                                           808,   8,
      'SpellData',                       'BGSWeatherSettingsForm::SpellSettings',         816,  32,
      'pLensFlare',                      'Ref',                                           848,   8,
      'LensFlareCloudOcclusionStrength', 'Float',                                         856,   4,
      'pWindForce',                      'Ref',                                           864,   8,
      'Foliage',                         'BGSWeatherSettingsForm::FoliageSettings',       872,  20,
      'WindDirectionRange',              'BSBlendable::FloatValue',                       892,  12,
      'WindTurbulence',                  'BSBlendable::FloatValue',                       904,  12,
      'WindDirectionOverrideEnabled',    'Bool',                                          916,   1,
      'WindDirectionOverrideValue',      'BSBlendable::FloatValue',                       920,  12,
      'TransDelta',                      'Float',                                         932,   4,
      'VolatilityMultiplier',            'BSBlendable::FloatValue',                       936,  12,
      'VisibilityMultiplier',            'BSBlendable::FloatValue',                       948,  12,
      'Keywords',                        'List',                                          960,  16
    ]),
    wbREFLClass('BGSWeatherSettingsForm::WeatherChoiceSettings', [
      'Weight',      'UInt32', 0,  4,
      'SubWeathers', 'List',   8, 16
    ]),
    wbREFLClassWwiseSoundHook(),
    wbREFLClassXMFLOAT4(),
    wbREFLClass('BGSWeatherSettingsForm::FoliageSettings', [
      'WindStrengthVariationSpeed', 'Float',  0, 4,
      'WindStrengthVariationMin',   'Float',  4, 4,
      'WindStrengthVariationMax',   'Float',  8, 4,
      'LeafSecondaryMotionAmount',  'Float', 12, 4,
      'LeafSecondaryMotionCutOff',  'Float', 16, 4
    ])
  ]);
end;

function TwbGameDefReflection.wbReflectionATMO: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesATMO(),
    wbChunk(OBJT, 'BGS Atmosphere', [
      wbREFLType('Class Name', 'BGSAtmosphere'),
      wbStruct('Settings', [
        wbREFLFormID('Parent', [ATMO,NULL]),
        wbStruct('Scattering', [
          wbInteger('Height', itU32).SetDefaultNativeValue(80000).SetAfterSet(wbREFLRangeAfterSet(250, 100000000)),
          wbInteger('Use Custom Coefficients', itU8, wbBoolEnum).SetDefaultNativeValue(1),
          wbStruct('Rayleigh', [
            wbFloat('Molecules Per Unit Volume').SetNormalizer(wbNormalizeToRange(1, 1E29)).SetDefaultNativeValue(2.545E25),
            wbFloat('Refractive Index Of Air').SetNormalizer(wbNormalizeToRange(0.1, 2)).SetDefaultNativeValue(1.0003),
            wbFloat('Depolarization Factor').SetNormalizer(wbNormalizeToRange(0.001, 0.854)).SetDefaultNativeValue(0.035),
            wbInteger('Use Ozone Absorption Approximation', itU8, wbBoolEnum),
            wbREFLFloat4('Ozone Absorption Coef', 33 / 255, 96 / 255, 4 / 255),
            wbREFLFloat4('Rayleigh Coef', 29 / 255, 57 / 255, 165 / 255)
          ]),
          wbStruct('Mie', [
            wbFloat('Aerosol Density').SetNormalizer(wbNormalizeToRange(0.1, 10)).SetDefaultNativeValue(1),
            wbFloat('Aerosol Absorbtion').SetNormalizer(wbNormalizeToRange(0, 10)).SetDefaultNativeValue(0.1),
            wbREFLFloat4('Mie Coef', 99 / 255, 102 / 255, 1)
          ]),
          wbFloat('Aerosol Phase Function').SetNormalizer(wbNormalizeToRange(0.01, 1)).SetDefaultNativeValue(0.76),
          wbFloat('Scattering Scale').SetNormalizer(wbNormalizeToRange(0.1, 10)).SetDefaultNativeValue(1),
          wbFloat('Edge Effect Exponent').SetNormalizer(wbNormalizeToRange(1, 5)).SetDefaultEditValue('1'),
          wbFloat('Edge Effect Coefficient').SetNormalizer(wbNormalizeToRange(1, 20)).SetDefaultEditValue('1')
        ]),
        wbStruct('Stars', [
          wbFloat('Planet Starfield Background Scale').SetNormalizer(wbNormalizeToRange(0, 2000)).SetDefaultNativeValue(500),
          wbFloat('Planet Starfield Background GI Contribution').SetNormalizer(wbNormalizeToRange(0, 1)).SetDefaultNativeValue(1),
          wbFloat('Planet Starfield Star Brightness Scale').SetNormalizer(wbNormalizeToRange(0, 2000)).SetDefaultNativeValue(250),
          wbFloat('Planet Star Glow Background Scale').SetNormalizer(wbNormalizeToRange(0, 350)),
          wbFloat('Horizon Scattering Blend Scale').SetNormalizer(wbNormalizeToRange(0, 6)).SetDefaultNativeValue(3),
          wbInteger('Disable Simulated Visibility', itU8, wbBoolEnum),
          wbFloat('Static Visibility').SetNormalizer(wbNormalizeToRange(0, 1))
        ]),
        wbStruct('Celestial Bodies', [
          wbFloat('Celestial Body Illuminance Scale').SetNormalizer(wbNormalizeToRange(0, 6)).SetDefaultNativeValue(1)
        ]),
        wbStruct('Overrides', [
          wbREFLFormID('Sun Preset Override', [SUNP,NULL])
        ]),
        wbStruct('Misc', [
          wbREFLString('Atmosphere Type', wbREFLAtmosphereTypeEnum).SetDefaultEditValue('AT_TYPE_NONE'),
          wbREFLFormID('Image Space Day', [IMGS,NULL]),
          wbREFLFormID('Image Space Night', [IMGS,NULL]),
          wbREFLFormID('Climate Override', [CLMT,NULL])
        ])
      ])
    ]),
    wbREFLList('Inorganic Resources', wbREFLFormID('Inorganic Resource', [IRES]), False, 'Ref')
  ];
end;

function TwbGameDefReflection.wbReflectionATMODiff: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesATMO(),
    wbREFLDiff('BGS Atmosphere Diffs', 'BGSAtmosphere', [
      wbREFLDiffFields('Settings', [
        wbREFLFormID('Parent', [ATMO]).IncludeFlag(dfInternalEditOnly),
        wbREFLDiffFields('Scattering', [
          wbInteger('Height', itU32)
            .SetDefaultNativeValue(80000)
            .SetAfterSet(wbREFLRangeAfterSet(250, 100000000)),
          wbInteger('Use Custom Coefficients', itU8, wbBoolEnum).SetDefaultNativeValue(1),
          wbREFLDiffFields('Rayleigh', [
            wbFloat('Molecules Per Unit Volume')
              .SetNormalizer(wbNormalizeToRange(1, 1E29))
              .SetDefaultNativeValue(2.545E25),
            wbFloat('Refractive Index Of Air')
              .SetNormalizer(wbNormalizeToRange(0.1, 2))
              .SetDefaultNativeValue(1.0003),
            wbFloat('Depolarization Factor')
              .SetNormalizer(wbNormalizeToRange(0.001, 0.854))
              .SetDefaultNativeValue(0.035),
            wbInteger('Use Ozone Absorption Approximation', itU8, wbBoolEnum),
            wbREFLDiffFloat4('Ozone Absorption Coef', 33 / 255, 96 / 255, 4 / 255),
            wbREFLDiffFloat4('Rayleigh Coef', 29 / 255, 57 / 255, 165 / 255)
          ]),
          wbREFLDiffFields('Mie', [
            wbFloat('Aerosol Density')
              .SetNormalizer(wbNormalizeToRange(0.1, 10))
              .SetDefaultNativeValue(1),
            wbFloat('Aerosol Absorbtion')
              .SetNormalizer(wbNormalizeToRange(0, 10))
              .SetDefaultNativeValue(0.1),
            wbREFLDiffFloat4('Mie Coef', 99 / 255, 102 / 255, 1)
          ]),
          wbFloat('Aerosol Phase Function')
            .SetNormalizer(wbNormalizeToRange(0.01, 1))
            .SetDefaultNativeValue(0.76),
          wbFloat('Scattering Scale')
            .SetNormalizer(wbNormalizeToRange(0.1, 10))
            .SetDefaultNativeValue(1),
          wbFloat('Edge Effect Exponent')
            .SetNormalizer(wbNormalizeToRange(1, 5))
            .SetDefaultNativeValue(1),
          wbFloat('Edge Effect Coefficient')
            .SetNormalizer(wbNormalizeToRange(1, 20))
            .SetDefaultNativeValue(1)
        ]),
        wbREFLDiffFields('Stars', [
          wbFloat('Planet Starfield Background Scale')
            .SetNormalizer(wbNormalizeToRange(0, 2000))
            .SetDefaultNativeValue(500),
          wbFloat('Planet Starfield Background GI Contribution')
            .SetNormalizer(wbNormalizeToRange(0, 1))
            .SetDefaultNativeValue(1),
          wbFloat('Planet Starfield Star Brightness Scale')
            .SetNormalizer(wbNormalizeToRange(0, 2000))
            .SetDefaultNativeValue(250),
          wbFloat('Planet Star Glow Background Scale')
            .SetNormalizer(wbNormalizeToRange(0, 350)),
          wbFloat('Horizon Scattering Blend Scale')
            .SetNormalizer(wbNormalizeToRange(0, 6))
            .SetDefaultNativeValue(3),
          wbInteger('Disable Simulated Visibility', itU8, wbBoolEnum),
          wbFloat('Static Visibility').SetNormalizer(wbNormalizeToRange(0, 1))
        ]),
        wbREFLDiffFields('Celestial Bodies', [
          wbFloat('Celestial Body Illuminance Scale')
            .SetNormalizer(wbNormalizeToRange(0, 6))
            .SetDefaultNativeValue(1)
        ]),
        wbREFLDiffFields('Overrides', [
          wbREFLFormID('Sun Preset Override', [SUNP,NULL])
        ]),
        wbREFLDiffFields('Misc', [
          wbREFLString('Atmosphere Type', wbREFLAtmosphereTypeEnum)
            .SetDefaultEditValue('AT_TYPE_NONE'),
          wbEmpty('Inorganic Resources'),
          wbREFLFormID('Image Space Day', [IMGS,NULL]),
          wbREFLFormID('Image Space Night', [IMGS,NULL]),
          wbREFLFormID('Climate Override', [CLMT,NULL])
        ])
      ])
    ]),
    wbREFLDiffChunks('Settings\Misc\Inorganic Resources',
      wbREFLList('Inorganic Resources', wbREFLFormID('Inorganic Resource', [IRES]), False, 'Ref'))
  ];
end;

function TwbGameDefReflection.wbReflectionBaseForms: TArray<IwbValueDef>;

  function LODData(const aName: string; aLevelCount: Integer): IwbValueDef;
  begin
    Result :=
      wbStruct(aName, [
        wbInteger('Enabled', itU8, wbBoolEnum),
        wbInteger('Override Level Count', itU8, wbBoolEnum),
        wbInteger('Desired LOD Level Count', itU32).SetDefaultNativeValue(aLevelCount).SetAfterSet(wbREFLRangeAfterSet(0, aLevelCount))
      ]);
  end;

  function LODMeshes(const aName: string; aCount: Integer): IwbValueDef;
  begin
    Result :=
      wbREFLFixedList(aName, wbStruct('Mesh Override', [
        wbREFLString('Mesh File Override')
      ]).SetSummaryKey([0]), 'LODMeshOverrides', aCount);
  end;

begin
  var lClasses: TArray<TwbREFLClassInfo> := [
    // BGSEffectSequenceComponent
    wbREFLClass('BGSEffectSequenceFormComponent', [
      'upMap', 'Ref', 72, 8
    ]),
    // BGSLodOwner_Component
    wbREFLClass('ConfigurableLODData<4, 4>', [
      'Enabled',              'Bool',    8,  1,
      'MeshOverrides',        'List',   24, 32,
      'OverrideLevelCount',   'Bool',   56,  1,
      'DesiredLODLevelCount', 'UInt32', 60,  4
    ]),
    wbREFLClass('MeshLODDistanceOverride', [
      'Enabled',      'Bool',   8, 1,
      'BaseDistance', 'Float', 12, 4
    ]),
    wbREFLClass('BGSLodOwnerComponent', [
      'SettingsTemplate',        'String',                     72,  8,
      'OverrideMeshLODDistance', 'MeshLODDistanceOverride',    80, 16,
      'MeshLODs',                'ConfigurableLODData<3, 3>',  96, 56,
      'DistantLODs',             'ConfigurableLODData<4, 4>', 152, 64
    ]),
    wbREFLClass('ConfigurableLODData<3, 3>', [
      'Enabled',              'Bool',    8,  1,
      'MeshOverrides',        'List',   24, 24,
      'OverrideLevelCount',   'Bool',   48,  1,
      'DesiredLODLevelCount', 'UInt32', 52,  4
    ]),
    wbREFLClass('LODMeshOverrides', [
      'MeshFileOverride', 'String', 0, 8
    ]),
    // BGSMaterialPropertyComponent
    wbREFLClass('BGSMaterialPropertyComponent', [
      'Materials',                            'List', 72, 16,
      'pTimeOfDayData',                       'Ref',  88,  8,
      'ApplyExternalEmittanceToAllMaterials', 'Bool', 96,  1
    ]),
    wbREFLClass('BGSMaterialPropertyComponent::Entry', [
      'MaterialPath',                 'String',               0,   8,
      'Properties',                   'ActorValueSnapshot',   8, 688,
      'ExternalLuminanceBindingName', 'String',             696,   8,
      'ExternalColorBindingName',     'String',             704,   8
    ], wbREFLUser),
    // BGSSpacePhysicsComponent
    wbREFLClass('NiPoint3', [
      'x', 'Float', 0, 4,
      'y', 'Float', 4, 4,
      'z', 'Float', 8, 4
    ]),
    wbREFLClass('BGSSpacePhysicsFormComponent', [
      'OverrideInitialVelocities',   'Bool',      72,  1,
      'InitialLinearVelocity',       'NiPoint3',  76, 12,
      'InitialLinearVelocityNoise',  'Float',     88,  4,
      'InitialAngularVelocity',      'NiPoint3',  92, 12,
      'InitialAngularVelocityNoise', 'Float',    104,  4,
      'NoLinearDamping',             'Bool',     108,  1,
      'NoLAngularDamping',           'Bool',     109,  1
    ]),
    // LensFlareAttachmentFormComponent
    wbREFLClass('BSAttachConfig::LensFlareAttachment', [
      'Config', 'BSAttachConfig::AttachmentConfiguration', 0, 48
    ]),
    wbREFLClass('LensFlareAttachmentDefine', [
      'Name',       'String',                              0,  8,
      'Attachment', 'BSAttachConfig::LensFlareAttachment', 8, 48
    ]),
    wbREFLClass('LensFlareAttachmentComponent', [
      'LensFlareDefines', 'List', 72, 24
    ]),
    // LightAttachmentFormComponent
    wbREFLClass('LightAttachmentDefine', [
      'Name',       'String',                          0,  8,
      'Attachment', 'BSAttachConfig::LightAttachment', 8, 56
    ]),
    wbREFLClass('LightAttachmentFormComponent', [
      'Defines', 'List', 72, 24
    ]),
    // ObjectAttachmentFormComponent
    wbREFLClass('ObjectAttachmentDefine', [
      'Name',       'String',                           0,  8,
      'Attachment', 'BSAttachConfig::ObjectAttachment', 8, 56
    ]),
    wbREFLClass('ObjectAttachmentFormComponent', [
      'Defines', 'List', 72, 24
    ]),
    // ReflectionProbes_Component
    wbREFLClass('ReflectionProbeInstanceData', [
      'Offset', 'XMFLOAT3', 0, 12
    ]),
    wbREFLClass('ReflectionProbeCellComponent', [
      'Instances', 'List', 72, 48
    ])
  ];

  lClasses := lClasses + wbREFLEffectSequenceClasses();

  var lSequences := wbREFLEffectSequences();

  var lEffectSequence: TArray<IwbValueDef> := [
    wbChunk(OBJT, 'BGS Effect Sequence Form Component', [
      wbREFLType('Class Name', 'BGSEffectSequenceFormComponent'),
      wbREFLObject('Map', [
        'EffectSequenceMap'
      ], [
        wbREFLEffectSequenceMap('Effect Sequence Map')
      ])
    ])
  ] + lSequences;

  var lProperties := wbREFLActorValueSnapshot();

  var lMaterial: TArray<IwbValueDef> := [
    wbChunk(USER, 'Material', [
      wbREFLType('Class Name', 'BGSMaterialPropertyComponent::Entry'),
      wbREFLType('Object Class', 'BGSMaterialPropertyComponent::Entry'),
      wbREFLString('Material Path').SetToStr(wbREFLNotEmptyToStr('Error: Please select a valid material path')),
      wbREFLString('External Luminance Binding Name').SetDefaultEditValue('EmissiveIntensity'),
      wbREFLString('External Color Binding Name').SetDefaultEditValue('FirstLayerEmissiveColor'),
      wbREFLListCount(2)
    ]).SetSummaryKey([2])
  ] + lProperties;

  Result := [
    wbREFLClasses(lClasses),
    wbUnion('', wbREFLBaseFormsDecider, [
      // Unknown
      wbStruct('Reflection Data', [
        wbChunk(OBJT, 'Object', [wbREFLUnknown]),
        wbREFLChunks
      ]),
      // BGSEffectSequenceComponent
      wbStruct('Effect Sequence Data', lEffectSequence),
      // BGSLodOwner_Component
      wbStruct('Lod Owner Data', [
        wbChunk(OBJT, 'BGS Lod Owner Component', [
          wbREFLType('Class Name', 'BGSLodOwnerComponent'),
          wbREFLString('Settings Template').SetDefaultEditValue('Reduction'),
          wbStruct('Override Mesh LOD Distance', [
            wbInteger('Enabled', itU8, wbBoolEnum),
            wbFloat('Base Distance')
          ]),
          LODData('Mesh LODs', 3),
          LODData('Distant LODs', 4)
        ]),
        LODMeshes('Mesh LOD Overrides', 3),
        LODMeshes('Distant LOD Overrides', 4)
      ]),
      // BGSMaterialPropertyComponent
      wbStruct('Material Property Data', [
        wbChunk(OBJT, 'BGS Material Property Component', [
          wbREFLType('Class Name', 'BGSMaterialPropertyComponent'),
          wbREFLFormID('Time Of Day Data', [TODD, NULL]),
          wbInteger('Apply External Emittance To All Materials', itU8, wbBoolEnum)
        ]).SetToStr(wbREFLMaterialsToStr),
        wbChunk(LIST, 'Material List', [
          wbREFLType('Element Type', 'Null'),
          wbInteger('Count', itU32, nil, cpIgnore).IncludeFlag(dfInternalEditOnly)
        ]),
        wbChunkArray('Materials', wbStruct('Material', lMaterial).SetSummaryKey([0]))
          .SetCountPath('Material List\Count', False)
          .SetAfterSet(wbREFLTypesAfterSet(['BGSMaterialPropertyComponent::Entry'], 'Material List'))
          .IncludeFlag(dfNotAlignable)
      ]),
      // BGSSpacePhysicsComponent
      wbStruct('Space Physics Data', [
        wbChunk(OBJT, 'BGS Space Physics Form Component', [
          wbREFLType('Class Name', 'BGSSpacePhysicsFormComponent'),
          wbInteger('Override Initial Velocities', itU8, wbBoolEnum),
          wbREFLFloat3('Initial Linear Velocity'),
          wbFloat('Initial Linear Velocity Noise'),
          wbREFLFloat3('Initial Angular Velocity'),
          wbFloat('Initial Angular Velocity Noise'),
          wbInteger('No Linear Damping', itU8, wbBoolEnum).SetDefaultNativeValue(1),
          wbInteger('No Angular Damping', itU8, wbBoolEnum).SetDefaultNativeValue(1)
        ])
      ]),
      // LensFlareAttachmentFormComponent
      wbStruct('Lens Flare Attachment Data', [
        wbChunk(OBJT, 'Lens Flare Attachment Component', [
          wbREFLType('Class Name', 'LensFlareAttachmentComponent')
        ]),
        wbREFLList('Lens Flares', wbStruct('Lens Flare', [
          wbREFLString('Name'),
          wbStruct('Attachment', [
            wbREFLAttachmentConfiguration('Config', True, False, False, 'NiAVObject', True)
          ])
        ]).SetSummaryKey([0]), False, 'LensFlareAttachmentDefine')
      ]),
      // LightAttachmentFormComponent
      wbStruct('Light Attachment Data', [
        wbChunk(OBJT, 'Light Attachment Form Component', [
          wbREFLType('Class Name', 'LightAttachmentFormComponent')
        ]),
        wbREFLList('Lights', wbStruct('Light', [
          wbREFLString('Name').SetToStr(wbREFLUniqueToStr(True)),
          wbStruct('Attachment', [
            wbREFLAttachmentConfiguration('Config', True, True, False, 'NiNode'),
            wbREFLFormID('Light Form', [LIGH])
          ]).SetSummaryKey([1])
        ]).SetSummaryKey([0, 1]).IncludeFlag(dfSummaryMembersNoName), False, 'LightAttachmentDefine')
      ]),
      // ObjectAttachmentFormComponent
      wbStruct('Object Attachment Data', [
        wbChunk(OBJT, 'Object Attachment Form Component', [
          wbREFLType('Class Name', 'ObjectAttachmentFormComponent')
        ]),
        wbREFLList('Objects', wbStruct('Object', [
          wbREFLString('Name').SetToStr(wbREFLUniqueToStr(True)),
          wbREFLObjectAttachment('Attachment')
        ]).SetSummaryKey([0]), False, 'ObjectAttachmentDefine')
      ]),
      // ReflectionProbes_Component
      wbStruct('Reflection Probes Data', [
        wbChunk(OBJT, 'Reflection Probe Cell Component', [
          wbREFLType('Class Name', 'ReflectionProbeCellComponent')
        ]),
        wbREFLFixedList('Probes', wbStruct('Probe', [
          wbREFLFloat3('Offset')
        ]).SetSummaryKey([0]), 'ReflectionProbeInstanceData', 4)
      ])
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionCLDF: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('BGSCloudForm::ShadowParams', [
        'Enabled',        'Bool',    0, 1,
        'OpacityTexture', 'String',  8, 8,
        'TilingPerKm',    'Float',  16, 4,
        'ElevationKm',    'Float',  20, 4,
        'Strength',       'Float',  24, 4,
        'WindScale',      'Float',  28, 4
      ]),
      wbREFLClassXMCOLOR(),
      wbREFLClass('BGSCloudForm', [
        'Shadows',            'BGSCloudForm::ShadowParams',  280,  32,
        'Layers',             'List',                        312, 480,
        'Planes',             'List',                        792, 416,
        'pCloudCardSequence', 'Ref',                        1208,   8
      ]),
      wbREFLClass('BGSCloudForm::CloudLayer', [
        'Name',                  'String',    0, 8,
        'ColorTexture',          'String',    8, 8,
        'ThicknessTexture',      'String',   16, 8,
        'NormalTexture',         'String',   24, 8,
        'OpacityTexture',        'String',   32, 8,
        'ElevationKm',           'Float',    40, 4,
        'HeightKm',              'Float',    44, 4,
        'DistanceKm',            'Float',    48, 4,
        'Thickness',             'Float',    52, 4,
        'TextureShadowOffset',   'Float',    56, 4,
        'TextureShadowStrength', 'Float',    60, 4,
        'NormalShadowStrength',  'Float',    64, 4,
        'Tiling',                'UInt32',   68, 4,
        'VerticalTiling',        'UInt32',   72, 4,
        'TopBlendDistanceKm',    'Float',    76, 4,
        'TopBlendStartKm',       'Float',    80, 4,
        'BottomBlendDistanceKm', 'Float',    84, 4,
        'BottomBlendStartKm',    'Float',    88, 4,
        'WindScale',             'Float',    92, 4,
        'Density',               'Float',    96, 4,
        'Coverage',              'Float',   100, 4,
        'AlphaAdd',              'Float',   104, 4,
        'AlphaMultiply',         'Float',   108, 4,
        'Tint',                  'XMCOLOR', 112, 4
      ]),
      wbREFLClass('BGSCloudForm::CloudPlane', [
        'Name',                  'String',   0, 8,
        'ColorTexture',          'String',   8, 8,
        'ThicknessTexture',      'String',  16, 8,
        'NormalTexture',         'String',  24, 8,
        'OpacityTexture',        'String',  32, 8,
        'ElevationKm',           'Float',   40, 4,
        'FadeStartKm',           'Float',   44, 4,
        'FadeDistanceKm',        'Float',   48, 4,
        'Thickness',             'Float',   52, 4,
        'TextureShadowOffset',   'Float',   56, 4,
        'TextureShadowStrength', 'Float',   60, 4,
        'NormalShadowStrength',  'Float',   64, 4,
        'TilingPerKm',           'Float',   68, 4,
        'WindScale',             'Float',   72, 4,
        'Density',               'Float',   76, 4,
        'Coverage',              'Float',   80, 4,
        'AlphaAdd',              'Float',   84, 4,
        'AlphaMultiply',         'Float',   88, 4,
        'Tint',                  'XMCOLOR', 92, 4
      ])
    ]),
    wbChunk(OBJT, 'BGS Cloud Form', [
      wbREFLType('Class Name', 'BGSCloudForm'),
      wbStruct('Shadows', [
        wbInteger('Enabled', itU8, wbBoolEnum),
        wbREFLString('Opacity Texture'),
        wbFloat('Tiling Per Km')
          .SetNormalizer(wbNormalizeToRange(0, 100))
          .SetDefaultNativeValue(30),
        wbFloat('Elevation Km')
          .SetNormalizer(wbNormalizeToRange(0, 100))
          .SetDefaultNativeValue(10),
        wbFloat('Strength')
          .SetNormalizer(wbNormalizeToRange(0, 5))
          .SetDefaultNativeValue(1),
        wbFloat('Wind Scale').SetDefaultNativeValue(1)
      ]),
      wbREFLFormID('Cloud Card Sequence', [EFSQ, NULL])
    ]),
    wbREFLFixedList('Layers', wbStruct('Cloud Layer', [
      wbREFLString('Name'),
      wbREFLString('Color Texture'),
      wbREFLString('Thickness Texture'),
      wbREFLString('Normal Texture'),
      wbREFLString('Opacity Texture'),
      wbFloat('Elevation Km')
        .SetNormalizer(wbNormalizeToRange(-100, 100))
        .SetDefaultNativeValue(2),
      wbFloat('Height Km')
        .SetNormalizer(wbNormalizeToRange(0.5, 100))
        .SetDefaultNativeValue(10),
      wbFloat('Distance Km')
        .SetNormalizer(wbNormalizeToRange(1, 100))
        .SetDefaultNativeValue(40),
      wbFloat('Thickness')
        .SetNormalizer(wbNormalizeToRange(0.01, 200))
        .SetDefaultNativeValue(6),
      wbFloat('Texture Shadow Offset')
        .SetNormalizer(wbNormalizeToRange(0, 0.1))
        .SetDefaultNativeValue(0.03),
      wbFloat('Texture Shadow Strength')
        .SetNormalizer(wbNormalizeToRange(0, 1))
        .SetDefaultNativeValue(0.4),
      wbFloat('Normal Shadow Strength')
        .SetNormalizer(wbNormalizeToRange(0, 1))
        .SetDefaultNativeValue(0.6),
      wbInteger('Tiling', itU32)
        .SetDefaultNativeValue(10)
        .SetAfterSet(wbREFLRangeAfterSet(0, 50)),
      wbInteger('Vertical Tiling', itU32)
        .SetDefaultNativeValue(1)
        .SetAfterSet(wbREFLRangeAfterSet(1, 50)),
      wbFloat('Top Blend Distance Km').SetNormalizer(wbNormalizeToRange(0, 100)),
      wbFloat('Top Blend Start Km').SetNormalizer(wbNormalizeToRange(0, 100)),
      wbFloat('Bottom Blend Distance Km').SetNormalizer(wbNormalizeToRange(0, 100)),
      wbFloat('Bottom Blend Start Km').SetNormalizer(wbNormalizeToRange(0, 100)),
      wbFloat('Wind Scale').SetDefaultNativeValue(1),
      wbFloat('Density')
        .SetNormalizer(wbNormalizeToRange(0.01, 2))
        .SetDefaultNativeValue(1),
      wbFloat('Coverage').SetNormalizer(wbNormalizeToRange(0, 1)),
      wbFloat('Alpha Add').SetNormalizer(wbNormalizeToRange(-1, 1)),
      wbFloat('Alpha Multiply')
        .SetNormalizer(wbNormalizeToRange(0, 10))
        .SetDefaultNativeValue(1),
      wbByteRGBA('Tint', 255, 255, 255, 255)
    ]).SetSummaryKey([0]), 'BGSCloudForm::CloudLayer', 4),
    wbREFLFixedList('Planes', wbStruct('Cloud Plane', [
      wbREFLString('Name'),
      wbREFLString('Color Texture'),
      wbREFLString('Thickness Texture'),
      wbREFLString('Normal Texture'),
      wbREFLString('Opacity Texture'),
      wbFloat('Elevation Km')
        .SetNormalizer(wbNormalizeToRange(0, 100))
        .SetDefaultNativeValue(10),
      wbFloat('Fade Start Km')
        .SetNormalizer(wbNormalizeToRange(0, 100))
        .SetDefaultNativeValue(60),
      wbFloat('Fade Distance Km')
        .SetNormalizer(wbNormalizeToRange(0, 100))
        .SetDefaultNativeValue(10),
      wbFloat('Thickness')
        .SetNormalizer(wbNormalizeToRange(0.01, 200))
        .SetDefaultNativeValue(6),
      wbFloat('Texture Shadow Offset')
        .SetNormalizer(wbNormalizeToRange(0, 0.1))
        .SetDefaultNativeValue(0.03),
      wbFloat('Texture Shadow Strength')
        .SetNormalizer(wbNormalizeToRange(0, 1))
        .SetDefaultNativeValue(0.4),
      wbFloat('Normal Shadow Strength')
        .SetNormalizer(wbNormalizeToRange(0, 1))
        .SetDefaultNativeValue(0.6),
      wbFloat('Tiling Per Km')
        .SetNormalizer(wbNormalizeToRange(0, 100))
        .SetDefaultNativeValue(30),
      wbFloat('Wind Scale').SetDefaultNativeValue(1),
      wbFloat('Density')
        .SetNormalizer(wbNormalizeToRange(0.01, 2))
        .SetDefaultNativeValue(1),
      wbFloat('Coverage').SetNormalizer(wbNormalizeToRange(0, 1)),
      wbFloat('Alpha Add').SetNormalizer(wbNormalizeToRange(-1, 1)),
      wbFloat('Alpha Multiply')
        .SetNormalizer(wbNormalizeToRange(0, 10))
        .SetDefaultNativeValue(1),
      wbByteRGBA('Tint', 255, 255, 255, 255)
    ]).SetSummaryKey([0]), 'BGSCloudForm::CloudPlane', 4)
  ];
end;

function TwbGameDefReflection.wbReflectionCUR3: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClassFloat3DCurve(),
      wbREFLClassFloatCurve(),
      wbREFLClass('BGSCurve3DForm', [
        'Curve', 'BSFloat3DCurve', 280, 192
      ]),
      wbREFLClassFloatCurveControl()
    ]),
    wbChunk(OBJT, 'BGS Curve 3D Form', [
      wbREFLType('Class Name', 'BGSCurve3DForm')
    ]),
    wbREFLFloat3DCurve(USER, 'Curve')
  ];
end;

function TwbGameDefReflection.wbReflectionCURV: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClassFloatCurve(),
      wbREFLClass('BGSCurveForm', [
        'Curve', 'BSFloatCurve', 280, 64
      ]),
      wbREFLClassFloatCurveControl()
    ]),
    wbChunk(OBJT, 'BGS Curve Form', [
      wbREFLType('Class Name', 'BGSCurveForm')
    ]),
    wbREFLFloatCurve(USER, 'Curve')
  ];
end;

function TwbGameDefReflection.wbReflectionEFSQ: TArray<IwbValueDef>;
begin
  var lSequences := wbREFLEffectSequences();

  Result := [
    wbREFLClasses(wbREFLEffectSequenceClasses()),
    wbChunk(OBJT, 'BGS Effect Sequence Form', [
      wbREFLType('Class Name', 'BGSEffectSequenceForm'),
      wbREFLEffectSequenceMap('Map'),
      wbREFLString('Preview Model Path'),
      wbREFLFormID('Preview Form', [ACTI, ARMA, ARMO, ARTO, DOOR, EXPL, FURN, HAZD, MSTT, NPC_, NULL, PROJ, STAT, WEAP])
    ])
  ] + lSequences;
end;

function TwbGameDefReflection.wbReflectionFFKW: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('BGSFormFolderKeywordList', [
        'Keywords',       'List',   320, 16,
        'FormFolderPath', 'String', 336,  8
      ])
    ]),
    wbChunk(OBJT, 'BGS Form Folder Keyword List', [
      wbREFLType('Class Name', 'BGSFormFolderKeywordList'),
      wbREFLString('Form Folder Path')
    ]),
    wbREFLList('Keywords', wbREFLFormID('Keyword', [KYWD]), False, 'Ref')
  ];
end;

function TwbGameDefReflection.wbReflectionFOGV: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClassXMCOLOR(),
      wbREFLClass('BGSFogVolumeForm', [
        'Albedo',                 'XMCOLOR',  280,  4,
        'MeanFreePath',           'Float',    284,  4,
        'Anisotropy',             'Float',    288,  4,
        'Emittance',              'XMFLOAT3', 292, 12,
        'EdgeFalloffStart',       'Float',    304,  4,
        'EdgeFalloffEnd',         'Float',    308,  4,
        'NoiseContribution',      'Float',    312,  4,
        'NoiseScale',             'Float',    316,  4,
        'NoiseBias',              'Float',    320,  4,
        'NoiseScrollingVelocity', 'XMFLOAT3', 324, 12
      ]),
      wbREFLClassXMFLOAT3()
    ]),
    wbChunk(OBJT, 'BGS Fog Volume Form', [
      wbREFLType('Class Name', 'BGSFogVolumeForm'),
      wbByteRGBA('Albedo', 255, 255, 255, 255),
      wbFloat('Mean Free Path').SetDefaultNativeValue(10),
      wbFloat('Anisotropy').SetNormalizer(wbNormalizeToRange(-1, 1)),
      wbREFLFloat3('Emittance'),
      wbFloat('Edge Falloff Start')
        .SetNormalizer(wbNormalizeToRange(0, 1))
        .SetAfterSet(wbREFLFalloffAfterSet),
      wbFloat('Edge Falloff End')
        .SetNormalizer(wbNormalizeToRange(0, 1)).
        SetAfterSet(wbREFLFalloffAfterSet),
      wbFloat('Noise Contribution').SetNormalizer(wbNormalizeToRange(0, 1)),
      wbFloat('Noise Scale')
        .SetNormalizer(wbNormalizeToRange(0.01, 500))
        .SetDefaultNativeValue(1),
      wbFloat('Noise Bias').SetNormalizer(wbNormalizeToRange(-1, 1)),
      wbREFLFloat3('Noise Scrolling Velocity')
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionFORC: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('BGSForceData', [
        'Type',                         'String', 280, 4,
        'Channel',                      'String', 284, 4,
        'HorizontalAngle',              'Float',  288, 4,
        'VerticalAngle',                'Float',  292, 4,
        'Speed',                        'Float',  296, 4,
        'Strength',                     'Float',  300, 4,
        'pFalloff',                     'Ref',    320, 8,
        'TurbulenceSpeedAmplitude',     'Float',  328, 4,
        'TurbulenceSpeedFrequency',     'Float',  332, 4,
        'TurbulenceDirectionAmplitude', 'Float',  336, 4,
        'TurbulenceDirectionFrequency', 'Float',  340, 4
      ])
    ]),
    wbChunk(OBJT, 'BGS Force Data', [
      wbREFLType('Class Name', 'BGSForceData'),
      wbREFLString('Type', wbStringEnum(['DIRECTIONAL', 'POINT']))
        .SetDefaultEditValue('DIRECTIONAL'),
      wbREFLString('Channel', wbStringEnum(['CHANNEL_GRAVITY', 'CHANNEL_WIND']))
        .SetDefaultEditValue('CHANNEL_GRAVITY')
        .SetAfterSet(wbREFLForceAfterSet),
      wbFloat('Horizontal Angle').SetNormalizer(wbNormalizeToRange(0, 360)),
      wbFloat('Vertical Angle').SetNormalizer(wbNormalizeToRange(-90, 90)),
      wbFloat('Speed')
        .SetNormalizer(wbNormalizeToRange(-100, 100))
        .SetDefaultNativeValue(1)
        .SetAfterSet(wbREFLForceAfterSet),
      wbFloat('Strength')
        .SetNormalizer(wbNormalizeToRange(0, 100))
        .SetDefaultNativeValue(1),
      wbREFLFormID('Falloff', [CURV,NULL]),
      wbFloat('Turbulence Speed Amplitude')
        .SetNormalizer(wbNormalizeToRange(0, 1))
        .SetDefaultNativeValue(0.25),
      wbFloat('Turbulence Speed Frequency')
        .SetNormalizer(wbNormalizeToRange(0, 10))
        .SetDefaultNativeValue(0.25),
      wbFloat('Turbulence Direction Amplitude')
        .SetNormalizer(wbNormalizeToRange(0, 180))
        .SetDefaultNativeValue(15),
      wbFloat('Turbulence Direction Frequency')
        .SetNormalizer(wbNormalizeToRange(0, 10))
        .SetDefaultNativeValue(0.25)
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionGWED: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('BGSGravityWielderEffectData', [
        'Speed',            'Float', 280, 4,
        'StoppingDistance', 'Float', 284, 4
      ])
    ]),
    wbChunk(OBJT, 'BGS Gravity Wielder Effect Data', [
      wbREFLType('Class Name', 'BGSGravityWielderEffectData'),
      wbFloat('Speed')
        .SetNormalizer(wbNormalizeToRange(0, 100))
        .SetDefaultNativeValue(20),
      wbFloat('Stopping Distance')
        .SetNormalizer(wbNormalizeToRange(0, 10))
        .SetDefaultNativeValue(1)
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionIMAD: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesIMGS(),
    wbREFLDiff('TES Image Space Modifier Diffs', 'TESImageSpaceModifier', [
      wbREFLDiffImageSpaceSettings(True),
      wbREFLDiffFields('Controllers', [
        wbEmpty('Mappings'),
        wbInteger('Use Random Offset', itU8, wbBoolEnum)
      ]),
      wbInteger('Player HUD Effect', itU8, wbBoolEnum).SetDefaultNativeValue(1)
    ]),
    wbREFLDiffChunks('Settings\Exposure\Auto Exposure\Exposure Compensation Curve',
      wbREFLFloatCurve(USRD, 'Exposure Compensation Curve', -3, 11, -3, 3, 0)),
    wbREFLDiffChunks('Controllers\Mappings',
      wbREFLMappings(USRD))
  ];
end;

function TwbGameDefReflection.wbReflectionIMGS: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesIMGS(),
    wbChunk(OBJT, 'TES Image Space', [
      wbREFLType('Class Name', 'TESImageSpace'),
      wbREFLFormID('Parent', [IMGS,NULL]),
      wbStruct('Settings', [
        wbFloat('Overall Blend Amount')
          .SetNormalizer(wbNormalizeToRange(0, 1))
          .SetDefaultNativeValue(1),
        wbInteger('Use Outdoor Exposure', itU8, wbBoolEnum),
        wbStruct('Exposure', [
          wbREFLString('Camera Exposure Mode', wbREFLCameraExposureModeEnum)
            .SetDefaultEditValue('EXPOSURE_MODE_AUTO'),
          wbStruct('Auto Exposure', [
            wbInteger('Enable Compensation Curve', itU8, wbBoolEnum).SetDefaultNativeValue(1),
            wbREFLFloat('Exposure Min', 0, 1, wbNormalizeToRange(-6, 21)),
            wbREFLFloat('Exposure Max', 16, 1, wbNormalizeToRange(-6, 21)),
            wbREFLFloat('Adapt Speed Down', 2),
            wbREFLFloat('Adapt Speed Up', 2),
            wbStruct('Luminance Histogram', [
              wbREFLFloat('Ignored Darks Percentile', 20, 1, wbNormalizeToRange(0, 100)),
              wbREFLFloat('Ignored Brights Percentile', 20, 1, wbNormalizeToRange(0, 100))
            ])
          ]),
          wbREFLFloat('Fixed Value', 12, 1, wbNormalizeToRange(-6, 21)),
          wbStruct('Camera Exposure', [
            wbREFLFloat('Aperture', 16),
            wbREFLFloat('Time', 0.008),
            wbREFLFloat('ISO', 100)
          ])
        ]),
        wbStruct('Sun And Sky', [
          wbREFLFloat('Directional Light Illuminance Override', 6000, 0, wbNormalizeToRange(0, 150000)),
          wbREFLFloat('Indirect Lighting Sky Scale Override', 1, 0, wbNormalizeToRange(0, 20)),
          wbREFLFloat('Indirect Lighting Sky Target Ev100', 0, 0, wbNormalizeToRange(-20, 20)),
          wbREFLFloat('Indirect Lighting Sky Target Strength', 0, 0, wbNormalizeToRange(0, 1)),
          wbREFLFloat('Sky Lighting Multiplier', 1, 0, wbNormalizeToRange(0, 5)),
          wbREFLFloat('Celestial Body Illuminance Scale Override', 1, 0, wbNormalizeToRange(0, 2)),
          wbREFLFloat('Celestial Body Indirect Illuminance Scale Override', 1, 0, wbNormalizeToRange(0, 2)),
          wbREFLFloat('Sun Disk Illuminance Scale Override', 0.1, 0, wbNormalizeToRange(0, 2)),
          wbREFLFloat('Sun Disk Indirect Illuminance Scale Override', 0.1, 0, wbNormalizeToRange(0, 2)),
          wbREFLFloat('Starfield Background Scale Override', 300, 0, wbNormalizeToRange(0, 2000)),
          wbREFLFloat('Starfield Star Brightness Scale Override', 110, 0, wbNormalizeToRange(0, 2000)),
          wbREFLFloat('Space Glow Background Scale Override', 80, 0, wbNormalizeToRange(0, 350)),
          wbREFLFloat('Cloud Direct Lighting Contribution', 1, 0, wbNormalizeToRange(0, 1)),
          wbREFLFloat('Cloud Indirect Lighting Contribution', 1, 0, wbNormalizeToRange(0, 1))
        ]),
        wbStruct('Bloom', [
          wbREFLFloat('Bloom Threshold Offset', 2.7),
          wbREFLFloat('Bloom Scale', 0.5),
          wbREFLFloat('Bloom Range Scale', 1)
        ]),
        wbStruct('Cinematic', [
          wbREFLFloat('Saturation', 1),
          wbREFLFloat('Brightness', 1),
          wbREFLFloat('Contrast', 1),
          wbREFLColor('Tint Color Value'),
          wbREFLColor('Fade Color Value'),
          wbInteger('Use Outdoor LUT', itU8, wbBoolEnum),
          wbREFLString('Color Grading Texture'),
          wbFloat('Color Grading Amount').SetNormalizer(wbNormalizeToRange(0, 1)).SetDefaultNativeValue(1)
        ]),
        wbStruct('Depth Of Field', [
          wbREFLString('Mode', wbREFLDOFModeEnum).SetDefaultEditValue('DOF_FRONT_BACK'),
          wbInteger('No Sky', itU8, wbBoolEnum),
          wbREFLFloat('Strength Value', 0, 1, wbNormalizeToRange(0, 4)),
          wbREFLFloat('Far Start Value'),
          wbREFLFloat('Far Plane Value'),
          wbREFLFloat('Far Opacity Value', 10),
          wbREFLFloat('Near Start Value'),
          wbREFLFloat('Near Plane Value'),
          wbREFLFloat('Near Opacity Value', 10),
          wbInteger('Use Target For Depth Of Field', itU8, wbBoolEnum)
        ]),
        wbStruct('Blur', [
          wbREFLFloat('Blur Radius Value'),
          wbREFLFloat('Double Vision Strength Value'),
          wbREFLFloat('Motion Blur Strength Value')
        ]),
        wbStruct('Radial Blur', [
          wbREFLFloat('Strength Value'),
          wbREFLFloat('Ramp Up Value'),
          wbREFLFloat('Ramp Down Value'),
          wbREFLFloat('Start Value'),
          wbREFLFloat('Down Start Value'),
          wbREFLFloat('Center X Value', 0.5),
          wbREFLFloat('Center Y Value', 0.5),
          wbInteger('Use Target For Radial Blur', itU8, wbBoolEnum)
        ]),
        wbStruct('Ambient Occlusion', [
          wbREFLFloat('Intensity Value', 7)
        ]),
        wbStruct('Fog', [
          wbREFLFloat('Fog Scale Value', 0.15)
        ]),
        wbStruct('Volumetric Lighting', [
          wbREFLFloat('Fog Map Contribution', 1),
          wbREFLFloat('Volumetric Lighting Directional Light Scale', 1, 0, wbNormalizeToRange(0, 2)),
          wbREFLFloat('Volumetric Lighting Directional Aniso Scale', 1, 0, wbNormalizeToRange(0, 1)),
          wbREFLFloat('Volumetric Indirect Light Contribution', 1, 0, wbNormalizeToRange(0, 2))
        ]),
        wbStruct('Indirect Lighting', [
          wbREFLFloat('Indirect Diffuse Multiplier', 1, 1, wbNormalizeToRange(0, 3)),
          wbREFLFloat('Indirect Specular Multiplier', 1, 1, wbNormalizeToRange(0, 3)),
          wbREFLFloat('Water Indirect Specular Multiplier', 1, 1, wbNormalizeToRange(0, 3)),
          wbInteger('Use As Interior Criteria', itU8, wbBoolEnum),
          wbInteger('Block Cloth Wind If Interior', itU8, wbBoolEnum).SetDefaultNativeValue(1)
        ]),
        wbInteger('Override Tone Mapping', itU8, wbBoolEnum),
        wbStruct('Tone Mapping', [
          wbREFLString('Curve Type', wbREFLToneMappingCurveTypeEnum)
            .SetDefaultEditValue('ACESReference'),
          wbREFLFloat('White Point Value', 11.2, 1, wbNormalizeToRange(0, 100)),
          wbREFLFloat('Tone Map E', 0.7),
          wbREFLFloat('Hable Toe Strength', 0, 1, wbNormalizeToRange(0, 1)),
          wbREFLFloat('Hable Toe Length', 0.7, 1, wbNormalizeToRange(0, 1)),
          wbREFLFloat('Hable Shoulder Strength', 5.5, 1, wbNormalizeToRange(0, 10)),
          wbREFLFloat('Hable Shoulder Length', 0.8, 1, wbNormalizeToRange(0, 1)),
          wbREFLFloat('Hable Shoulder Angle', 0, 1, wbNormalizeToRange(0, 1))
        ])
      ]),
      wbStruct('Controllers', [
        wbInteger('Use Random Offset', itU8, wbBoolEnum)
      ])
    ]),
    wbREFLFloatCurve(USER, 'Exposure Compensation Curve', -3, 11, -3, 3, 0),
    wbREFLMappings(USER)
  ];
end;

function TwbGameDefReflection.wbReflectionIMGSDiff: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesIMGS(),
    wbREFLDiff('TES Image Space Diffs', 'TESImageSpace', [
      wbREFLFormID('Parent', [IMGS]).IncludeFlag(dfInternalEditOnly),
      wbREFLDiffImageSpaceSettings(),
      wbREFLDiffFields('Controllers', [
        wbEmpty('Mappings'),
        wbInteger('Use Random Offset', itU8, wbBoolEnum)
      ])
    ]),
    wbREFLDiffChunks('Settings\Exposure\Auto Exposure\Exposure Compensation Curve',
      wbREFLFloatCurve(USRD, 'Exposure Compensation Curve', -3, 11, -3, 3, 0)),
    wbREFLDiffChunks('Controllers\Mappings',
      wbREFLMappings(USRD))
  ];
end;

function TwbGameDefReflection.wbReflectionLMSW: TArray<IwbValueDef>;
begin
  var lProperties := wbREFLSnapshotEntries();

  Result := [
    wbREFLClasses([
      wbREFLClassXMFLOAT2(),
      wbREFLClassXMFLOAT3(),
      wbREFLClassXMFLOAT4(),
      wbREFLClassSnapshotEntry(),
      wbREFLClassMaterialColor(),
      wbREFLClassMaterialScale(),
      wbREFLClassAddress(),
      wbREFLClass('BGSLayeredMaterialSwap', [
        'Keywords',        'List', 312, 16,
        'Entries',         'List', 328, 16,
        'SwapsCollection', 'List', 344, 16
      ]),
      wbREFLClass('BSBind::Snapshot', [
        'Entries', 'List', 8, 400
      ]),
      wbREFLClass('BGSLayeredMaterialSwap::Entry', [
        'Key',                  'String',            0,   8,
        'KeyMaterialPathForm',  'Ref',               8,   8,
        'OverrideMaterialPath', 'String',           16,   8,
        'Properties',           'BSBind::Snapshot', 24, 408
      ])
    ]),
    wbChunk(OBJT, 'BGS Layered Material Swap', [
      wbREFLType('Class Name', 'BGSLayeredMaterialSwap')
    ]),
    wbREFLList('Keywords', wbREFLFormID('Keyword', [KYWD,NULL]), False, 'Ref'),
    wbREFLList('Entries', wbStruct('Entry', [
      wbREFLString('Key').SetAfterSet(wbREFLMaterialPathAfterSet),
      wbREFLFormID('Key Material Path Form', [MTPT,NULL]),
      wbREFLString('Override Material Path').SetAfterSet(wbREFLMaterialPathAfterSet)
    ]).SetSummaryKey([0, 2]), False, 'BGSLayeredMaterialSwap::Entry', '..\Entries Tails'),
    wbREFLTails('Entries Tails', wbStruct('Entry', lProperties)),
    wbREFLList('Swaps Collection', wbREFLFormID('Swaps Collection', [LMSW]), False, 'Ref')
  ];
end;

function TwbGameDefReflection.wbReflectionMTPT: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('BGSMaterialPathForm', [
        'Material', 'String', 280, 8
      ])
    ]),
    wbChunk(OBJT, 'BGS Material Path Form', [
      wbREFLType('Class Name', 'BGSMaterialPathForm'),
      wbREFLString('Material').SetAfterSet(wbREFLMaterialPathAfterSet)
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionPCCC: TArray<IwbValueDef>;
begin
  var lParameter := wbStruct('Parameter', [
    wbREFLType('Class Name', 'BSHoudini::HoudiniAssetData::Parameter'),
    wbInteger('ID', itS32),
    wbInteger('Param Index', itS32),
    wbREFLString('Name'),
    wbREFLString('Label'),
    wbREFLString('Category'),
    wbREFLString('Help Text'),
    wbREFLObject('Value', [
      'Float',
      'String',
      'Int32',
      'Bool',
      'XMFLOAT2',
      'BSMaterial::Color',
      'Null'
    ], [
      wbFloat('Float'),
      wbREFLString('String'),
      wbInteger('Int32', itS32),
      wbInteger('Bool', itU8, wbBoolEnum),
      wbREFLFloat2('XMFLOAT2'),
      wbStruct('Color', [
        wbREFLFloat4('Value')
      ]).SetSummaryKey([0]),
      wbEmpty('Null')
    ])
  ]).SetSummaryKey([3, 7])
    .IncludeFlag(dfSummaryMembersNoName)
    .IncludeFlag(dfCollapsed);

  Result := [
    wbREFLClasses([
      wbREFLClass('BSHoudini::HoudiniAssetData::Parameter', [
        'Id',         'Int32',   0,  4,
        'ParamIndex', 'Int32',   4,  4,
        'Name',       'String',  8,  8,
        'Label',      'String', 16,  8,
        'Category',   'String', 24,  8,
        'HelpText',   'String', 32,  8,
        'Value',      'Ref',    48, 48
      ]),
      wbREFLClassXMFLOAT2(),
      wbREFLClassXMFLOAT4(),
      wbREFLClass('HoudiniDataComponent', [
        'HDAVersion',      'UInt8',  64,  1,
        'HDAComponentIdx', 'String', 65,  1,
        'AssetDataA',      'List',   72, 16
      ]),
      wbREFLClass('BSHoudini::HoudiniAssetData', [
        'HDAFilePath', 'String',  0, 16,
        'AssetName',   'String', 16,  8,
        'ParametersA', 'List',   24, 16,
        'PresetData',  'String', 40, 16
      ]),
      wbREFLClassMaterialColor()
    ]),
    wbChunk(OBJT, 'Houdini Data Component', [
      wbREFLType('Class Name', 'HoudiniDataComponent'),
      wbInteger('HDA Version', itU8).SetDefaultNativeValue(1),
      wbREFLString('HDA Component Idx', wbStringEnum(['PlanetData']))
        .SetDefaultEditValue('PlanetData')
    ]),
    wbREFLList('Asset Data', wbStruct('Asset', [
      wbREFLString('HDA File Path'),
      wbREFLString('Asset Name'),
      wbREFLString('Preset Data')
    ]).SetSummaryKey([1])
      .IncludeFlag(dfCollapsed), False, 'BSHoudini::HoudiniAssetData', '..\Asset Data Tails'),
    wbREFLTails('Asset Data Tails', wbStruct('Parameters', [
      wbREFLList('Parameters', lParameter, False, 'Ref')
    ]))
  ];
end;

function TwbGameDefReflection.wbReflectionPSDC: TArray<IwbValueDef>;
begin
  var lDefines := wbREFLParticleSystemDefines();

  Result := [
    wbREFLClassesPSDC(),
    wbChunk(OBJT, 'BGS Particle System Define Collection', [
      wbREFLType('Class Name', 'BGSParticleSystemDefineCollection')
    ])
  ] + lDefines;
end;

function TwbGameDefReflection.wbReflectionPSDF: TArray<IwbValueDef>;
begin
  var lDefine    := wbREFLParticleSystemDefine();
  var lVariables := wbREFLActorValueSnapshot();

  var lMembers: TArray<IwbValueDef> :=
    [wbREFLType('Class Name', 'ParticleSystemDefine')] + lDefine;

  Result := [
    wbREFLClassesPSDC(),
    wbChunk(OBJT, 'Particle System Define', lMembers),
    wbStruct('Variables', lVariables)
  ];
end;

function TwbGameDefReflection.wbReflectionPTCL: TArray<IwbValueDef>;
begin
  var lDefines := wbREFLParticleSystemDefines();

  Result := [
    wbREFLClassesPSDC(),
    wbChunk(OBJT, 'Particle Form Component', [
      wbREFLType('Class Name', 'ParticleFormComponent')
    ])
  ] + lDefines;

  Result := Result + [
    wbREFLList('Reference Defines', wbStruct('Reference Define', [
      wbREFLFormID('Define Collection', [PSDC, NULL])
    ]).SetSummaryKey([0]), False, 'ParticleSystemReferenceDefine', '..\Reference Defines Tails'),
    wbREFLTails('Reference Defines Tails', wbStruct('Define Overrides', [
      wbREFLMap('Define Overrides',
        wbREFLString('Key'),
        wbStruct('Value', [
          wbInteger('Override Search Method', itU8, wbBoolEnum),
          wbREFLSearchMethod('Search Method', True),
          wbInteger('Override Attach Type', itU8, wbBoolEnum),
          wbREFLString('Attach Type', wbREFLAttachTypeEnum).SetDefaultEditValue('None')
        ]),
        'String', 'ParticleSystemDefineOverrides')
    ]))
  ];
end;

function TwbGameDefReflection.wbReflectionSUNP: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesSUNP(),
    wbChunk(OBJT, 'BGS Sun Preset Form', [
      wbREFLType('Class Name', 'BSGalaxy::BGSSunPresetForm'),
      wbREFLFormID('Parent', [SUNP,NULL]),
      wbREFLFloat4('Sun Color', 1, 1, 1),
      wbFloat('Sun Illuminance')
        .SetNormalizer(wbNormalizeToRange(0, 150000))
        .SetDefaultNativeValue(5000),
      wbREFLFloat4('Sun Glare Color', 1, 1, 1),
      wbREFLString('Sun Disk Texture'),
      wbFloat('Sun Disk Screen Size Min')
        .SetNormalizer(wbNormalizeToRange(0.01, 2))
        .SetDefaultNativeValue(0.1),
      wbFloat('Sun Disk Screen Size Max')
        .SetNormalizer(wbNormalizeToRange(0.01, 2))
        .SetDefaultNativeValue(0.5),
      wbStruct('Dusk Dawn Preset', [
        wbREFLFloat4('Directional Color', 1, 1, 1),
        wbFloat('Transition Start Angle')
          .SetNormalizer(wbNormalizeToRange(0, 180))
          .SetDefaultNativeValue(60),
        wbFloat('Transition End Angle')
          .SetNormalizer(wbNormalizeToRange(0, 180))
          .SetDefaultNativeValue(90)
      ]),
      wbStruct('Night Preset', [
        wbREFLFloat4('Directional Color', 1, 1, 1),
        wbFloat('Directional Illuminance')
          .SetNormalizer(wbNormalizeToRange(0, 1000))
          .SetDefaultNativeValue(100),
        wbREFLFloat4('Glare Color')
      ])
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionSUNPDiff: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesSUNP(),
    wbREFLDiff('BGS Sun Preset Form Diffs', 'BSGalaxy::BGSSunPresetForm', [
      wbREFLFormID('Parent', [SUNP]).IncludeFlag(dfInternalEditOnly),
      wbREFLDiffFloat4('Sun Color', 1, 1, 1),
      wbFloat('Sun Illuminance')
        .SetNormalizer(wbNormalizeToRange(0, 150000))
        .SetDefaultNativeValue(5000),
      wbREFLDiffFloat4('Sun Glare Color', 1, 1, 1),
      wbREFLString('Sun Disk Texture'),
      wbFloat('Sun Disk Screen Size Min')
        .SetNormalizer(wbNormalizeToRange(0.01, 2))
        .SetDefaultNativeValue(0.1),
      wbFloat('Sun Disk Screen Size Max')
        .SetNormalizer(wbNormalizeToRange(0.01, 2))
        .SetDefaultNativeValue(0.5),
      wbREFLDiffFields('Dusk Dawn Preset', [
        wbREFLDiffFloat4('Directional Color', 1, 1, 1),
        wbFloat('Transition Start Angle')
          .SetNormalizer(wbNormalizeToRange(0, 180))
          .SetDefaultNativeValue(60),
        wbFloat('Transition End Angle')
          .SetNormalizer(wbNormalizeToRange(0, 180))
          .SetDefaultNativeValue(90)
      ]),
      wbREFLDiffFields('Night Preset', [
        wbREFLDiffFloat4('Directional Color', 1, 1, 1),
        wbFloat('Directional Illuminance')
          .SetNormalizer(wbNormalizeToRange(0, 1000))
          .SetDefaultNativeValue(100),
        wbREFLDiffFloat4('Glare Color')
      ])
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionTDED: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('BGSTrackDamageEffectData', [
        'TriggerPercentage', 'Float', 280, 4
      ])
    ]),
    wbChunk(OBJT, 'BGS Track Damage Effect Data', [
      wbREFLType('Class Name', 'BGSTrackDamageEffectData'),
      wbFloat('Trigger Percentage')
        .SetNormalizer(wbNormalizeToRange(0.0, 1.0))
        .SetDefaultNativeValue(0.5)
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionTODD: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClassFloatCurve(),
      wbREFLClassColorCurve(),
      wbREFLClass('BGSTimeOfDayData', [
        'ColorAtTime',              'BSColorCurve', 280, 256,
        'LuminanceAtTime',          'BSFloatCurve', 536,  64,
        'LightLuminanceMultiplier', 'Float',        600,   4
      ]),
      wbREFLClassFloatCurveControl()
    ]),
    wbChunk(OBJT, 'Time Of Day Data', [
      wbREFLType('Class Name', 'BGSTimeOfDayData'),
      wbFloat('Light Luminance Multiplier').SetDefaultNativeValue(1)
    ]).SetToStr(wbREFLTimeOfDayToStr),
    wbREFLColorCurve(USER, 'Color At Time', 23.99),
    wbREFLFloatCurve(USER, 'Luminance At Time', 0, 23.99)
  ];
end;

function TwbGameDefReflection.wbReflectionVOLI: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('BGSVolumetricLightingSettings::FogThicknessSettings', [
        'ThicknessNoiseScale', 'Float',  0, 4,
        'ThicknessNoiseBias',  'Float',  4, 4,
        'MinFogThickness',     'Float',  8, 4,
        'MaxFogThickness',     'Float', 12, 4
      ]),
      wbREFLClass('BGSVolumetricLightingSettings::FogMapSettings', [
        'HeightAboveTerrain',    'Float',     0,  4,
        'TerrainMatch',          'Float',     4,  4,
        'Albedo',                'XMFLOAT4',  8, 16,
        'Anisotropy',            'Float',    24,  4,
        'MinMeanFreePath',       'Float',    28,  4,
        'MaxMeanFreePath',       'Float',    32,  4,
        'HeightFalloffExponent', 'Float',    36,  4,
        'Span',                  'Float',    40,  4
      ]),
      wbREFLClass('BGSVolumetricLightingSettings::FogDensitySettings', [
        'DensityNoiseScale',       'Float',  0, 4,
        'DensityNoiseBias',        'Float',  4, 4,
        'MinFogDensity',           'Float',  8, 4,
        'MaxFogDensity',           'Float', 12, 4,
        'DensityStartDistance',    'Float', 16, 4,
        'DensityFullDistance',     'Float', 20, 4,
        'DensityDistanceExponent', 'Float', 24, 4
      ]),
      wbREFLClassXMFLOAT4(),
      wbREFLClass('BGSVolumetricLightingSettings::ExteriorAndInteriorSettings', [
        'ScatteringVolumeNear',           'Float',  0, 4,
        'ScatteringVolumeFar',            'Float',  4, 4,
        'HighFrequencyNoiseScale',        'Float',  8, 4,
        'HighFrequencyNoiseDensityScale', 'Float', 12, 4
      ]),
      wbREFLClass('BGSVolumetricLightingSettings', [
        'ExteriorAndInterior', 'BGSVolumetricLightingSettings::ExteriorAndInteriorSettings',   0,  16,
        'Exterior',            'BGSVolumetricLightingSettings::ExteriorSettings',             16, 104,
        'DistantLighting',     'BGSVolumetricLightingSettings::DistantLightingSettings',     120,   8
      ]),
      wbREFLClass('BGSVolumetricLightingSettings::ExteriorSettings', [
        'FogThickness', 'BGSVolumetricLightingSettings::FogThicknessSettings',  0, 16,
        'FogDensity',   'BGSVolumetricLightingSettings::FogDensitySettings',   16, 28,
        'HorizonFog',   'BGSVolumetricLightingSettings::HorizonFogSettings',   44, 16,
        'FogMap',       'BGSVolumetricLightingSettings::FogMapSettings',       60, 44
      ]),
      wbREFLClass('BGSVolumetricLighting', [
        'Settings', 'BGSVolumetricLightingSettings', 280, 128
      ]),
      wbREFLClass('BGSVolumetricLightingSettings::HorizonFogSettings', [
        'FogThickness',         'Float',  0, 4,
        'FogDensity',           'Float',  4, 4,
        'DensityStartDistance', 'Float',  8, 4,
        'DensityFullDistance',  'Float', 12, 4
      ]),
      wbREFLClass('BGSVolumetricLightingSettings::DistantLightingSettings', [
        'ScatteringTransition', 'Float', 0, 4,
        'ScatteringFar',        'Float', 4, 4
      ])
    ]),
    wbChunk(OBJT, 'Volumetric Lighting', [
      wbREFLType('Class Name', 'BGSVolumetricLighting'),
      wbStruct('Exterior And Interior', [
        wbFloat('Scattering Volume Near', cpNormal, True, 1, 1)
          .SetNormalizer(wbNormalizeToRange(0.1, 5))
          .SetDefaultNativeValue(0.5),
        wbFloat('Scattering Volume Far', cpNormal, True, 1, 0)
          .SetNormalizer(wbNormalizeToRange(10.0, 1000.0))
          .SetDefaultNativeValue(200.0),
        wbFloat('High Frequency Noise Scale', cpNormal, True, 1, 2)
          .SetNormalizer(wbNormalizeToRange(0.1, 10.0))
          .SetDefaultNativeValue(5.0),
        wbFloat('High Frequency Noise Density Scale', cpNormal, True, 1, 1)
          .SetNormalizer(wbNormalizeToRange(0.0, 1.0))
          .SetDefaultNativeValue(0.5)
      ]),
      wbStruct('Exterior Only', [
        wbStruct('Fog Thickness', [
          wbFloat('Thickness Noise Scale', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(1.0, 1000.0))
            .SetDefaultNativeValue(50.0),
          wbFloat('Thickness Noise Bias', cpNormal, True, 1, 1)
            .SetNormalizer(wbNormalizeToRange(-1, 1)),
          wbFloat('Min Fog Thickness', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(0.0, 1000.0))
            .SetDefaultNativeValue(20.0),
          wbFloat('Max Fog Thickness', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(0.0, 1000.0))
            .SetDefaultNativeValue(30.0)
        ]),
        wbStruct('Fog Density', [
          wbFloat('Density Noise Scale', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(1.0, 1000.0))
            .SetDefaultNativeValue(220.0),
          wbFloat('Density Noise Bias', cpNormal, True, 1, 1)
            .SetNormalizer(wbNormalizeToRange(-1.0, 1.0)),
          wbFloat('Min Fog Density', cpNormal, True, 1, 2)
            .SetNormalizer(wbNormalizeToRange(0.0, 1.0))
            .SetDefaultNativeValue(0.2),
          wbFloat('Max Fog Density', cpNormal, True, 1, 2)
            .SetNormalizer(wbNormalizeToRange(0.0, 1.0))
            .SetDefaultNativeValue(0.8),
          wbFloat('Zero Fog Density Distance', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(0.0, 5000.0)),
          wbFloat('Max Fog Density Distance', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(0.0, 5000.0)),
          wbFloat('Fog Density Distance Exponent', cpNormal, True, 1, 2)
            .SetNormalizer(wbNormalizeToRange(0.2, 5.0))
            .SetDefaultNativeValue(1.0)
        ]),
        wbStruct('Horizon Fog', [
          wbFloat('Uniform Fog Thickness', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(0.0, 1000.0)),
          wbFloat('Uniform Fog Density', cpNormal, True, 1, 2)
            .SetNormalizer(wbNormalizeToRange(0.0, 1.0)),
          wbFloat('Zero Fog Density Distance', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(0.0, 10000.0))
            .SetDefaultNativeValue(10000.0),
          wbFloat('Max Fog Density Distance', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(0.0, 10000.0))
            .SetDefaultNativeValue(10000.0)
        ]),
        wbStruct('Fog Map', [
          wbFloat('Height Above Terrain', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(-1000.0, 1000.0))
            .SetDefaultNativeValue(10.0),
          wbFloat('Terrain Match', cpNormal, True, 1, 2)
            .SetNormalizer(wbNormalizeToRange(0.0, 1.0))
            .SetDefaultNativeValue(0.25),
          wbFloatRGBA('Albedo', 255, 255, 255, 255),
          wbFloat('Anisotropy', cpNormal, True, 1, 2)
            .SetNormalizer(wbNormalizeToRange(-1.0, 1.0))
            .SetDefaultNativeValue(0.8),
          wbFloat('Min Mean Free Path', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(1.0, 9999.0))
            .SetDefaultNativeValue(1.0),
          wbFloat('Max Mean Free Path', cpNormal, True, 1, 0)
            .SetNormalizer(wbNormalizeToRange(1.0, 9999.0))
            .SetDefaultNativeValue(30.0),
          wbFloat('Height Falloff Exponent', cpNormal, True, 1, 2)
            .SetNormalizer(wbNormalizeToRange(0.2, 5))
            .SetDefaultNativeValue(1.0),
          wbFloat('Span', cpNormal, True, 1, 4)
            .SetNormalizer(wbNormalizeToRange(100.0, 20000.0))
            .SetDefaultNativeValue(10000.0)
        ])
      ]),
      wbStruct('Distant Volumetric Lighting', [
        wbFloat('Scattering Transition', cpNormal, True, 1, 3)
          .SetNormalizer(wbNormalizeToRange(0.75, 0.999))
          .SetDefaultNativeValue(0.9),
        wbFloat('Scattering Far', cpNormal, True, 1, 0)
          .SetNormalizer(wbNormalizeToRange(1000.0, 9999.0))
          .SetDefaultNativeValue(5000.0)
      ])
    ])
  ];
end;

function TwbGameDefReflection.wbReflectionWTHS: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesWTHS(),
    wbChunk(OBJT, 'Weather Settings Data', [
      wbREFLType('Class Name', 'BGSWeatherSettingsForm'),
      wbREFLFormID('Parent', [WTHS,NULL]),
      wbREFLFormID('Display Name Keyword', [KYWD,NULL]),
      wbStruct('Weather Settings', [
        wbInteger('Weight', itU32).SetDefaultNativeValue(1)
      ]).IncludeFlag(dfCollapsed),
      wbREFLFormID('Image Space', [IMGS,NULL]),
      wbREFLFormID('Nighttime Image Space', [IMGS,NULL]),
      wbREFLFormID('Volumetric Lighting', [VOLI,NULL]),
      wbREFLFormID('Clouds', [CLDF,NULL]),
      wbStruct('Color Settings', [
        wbREFLColor('Effect Lighting'),
        wbREFLColor('Fog Far'),
        wbREFLColor('Fog Far High'),
        wbREFLColor('Fog Near'),
        wbREFLColor('Fog Near High'),
        wbREFLColor('Sun'),
        wbREFLColor('Sun Glare'),
        wbREFLColor('Sunlight'),
        wbREFLColor('Moon Glare'),
        wbREFLColor('Moonlight')
      ]),
      wbREFLFormID('Precipitation Effect', [ARTO,NULL]),
      wbStruct('Precipitation Settings', [
        wbREFLFloat('Precipitation Fade In', 0, 1, wbNormalizeToRange(0, 1)),
        wbREFLFloat('Precipitation Fade Out', 0, 1, wbNormalizeToRange(0, 1)),
        wbREFLFloat('Thunder Fade In', 0, 1, wbNormalizeToRange(0, 1)),
        wbREFLFloat('Thunder Fade Out', 0, 1, wbNormalizeToRange(0, 1)),
        wbREFLColor('Lightning Color'),
        wbREFLFormID('Lightning FX', [EXPL,NULL]),
        wbREFLFloat('Lightning Distance Min', 200),
        wbREFLFloat('Lightning Distance Max', 300),
        wbREFLFloat('Lightning Field Of View', 60, 1, wbNormalizeToRange(0, 180))
      ]),
      wbStruct('Sound And Effects', [
        wbREFLFormID('Visual Effect', [ARTO,NULL]),
        wbREFLFloat('Begin Threshold', 0, 1, wbNormalizeToRange(0, 1)),
        wbREFLFloat('End Threshold', 0, 1, wbNormalizeToRange(0, 1)),
        wbREFLEffect('On Lightning Strike'),
        wbREFLEffect('On Weather Activate')
      ]),
      wbREFLFormID('Optional Photo Mode Effect', [ARTO,NULL]),
      wbStruct('Spell Settings', [
        wbFloat('Transition Threshold')
          .SetNormalizer(wbNormalizeToRange(0, 1))
          .SetDefaultNativeValue(0.5)
      ]).IncludeFlag(dfCollapsed),
      wbREFLFormID('Sun Glare Lens Flare', [LENS,NULL]),
      wbFloat('Sun Glare Cloud Occlusion')
        .SetNormalizer(wbNormalizeToRange(0, 10))
        .SetDefaultNativeValue(1),
      wbREFLFormID('Wind Force', [FORC,NULL]),
      wbStruct('Foliage', [
        wbFloat('Wind Strength Variation: Speed')
          .SetNormalizer(wbNormalizeToRange(0, 4))
          .SetDefaultNativeValue(0.5),
        wbFloat('Wind Strength Variation: Min')
          .SetNormalizer(wbNormalizeToRange(0, 2))
          .SetDefaultNativeValue(1),
        wbFloat('Wind Strength Variation: Max')
          .SetNormalizer(wbNormalizeToRange(0, 2))
          .SetDefaultNativeValue(1),
        wbFloat('Leaf Secondary Motion: Amount')
          .SetNormalizer(wbNormalizeToRange(0, 20)),
        wbFloat('Leaf Secondary Motion: Cutoff')
          .SetNormalizer(wbNormalizeToRange(0, 2))
          .SetDefaultNativeValue(0.2)
      ]),
      wbREFLFloat('Wind Direction Range', 0, 1, wbNormalizeToRange(0, 180)),
      wbREFLFloat('Wind Turbulence', 0, 1, wbNormalizeToRange(0, 1)),
      wbInteger('Wind Direction Override Enabled', itU8, wbBoolEnum),
      wbREFLFloat('Wind Direction Override Value', 0, 1, wbNormalizeToRange(0, 360)),
      wbFloat('Transition Time')
        .SetNormalizer(wbNormalizeToRange(0, 3))
        .SetDefaultNativeValue(0.01),
      wbREFLFloat('Volatility Mult', 1),
      wbREFLFloat('Visibility Mult', 1)
    ]),
    wbREFLList('Sub Weathers', wbREFLFormID('Sub Weather', [WTHS]), True, 'Ref'),
    wbREFLList('Sounds',
      wbStruct('Sound Type', [
        wbREFLString('Type', wbREFLWeatherSoundTypeEnum)
          .SetDefaultEditValue('Default'),
        wbFloat('Min Delay')
          .SetNormalizer(wbNormalizeToRange(0, 120))
          .SetDefaultNativeValue(5),
        wbFloat('Max Delay')
          .SetNormalizer(wbNormalizeToRange(0, 120))
          .SetDefaultNativeValue(30)
      ]).SetSummaryKey([0]), False, 'BGSWeatherSettingsForm::WeatherSound', '..\Sound USERs'),
    wbREFLTails('Sound USERs', wbREFLWeatherSound(USER, 'Sound')),
    wbREFLList('Spells',
      wbStructSK([1,0,2], 'Spell', [
        wbREFLFormID('Transition Spell', [SPEL,NULL]),
        wbREFLFormID('Main Spell', [SPEL,NULL]),
        wbREFLFormID('Condition', [CNDF,NULL])
      ]), True, 'BGSWeatherSettingsForm::SpellEffect'),
    wbREFLList('Keywords', wbREFLFormID('Keyword', [KYWD]), True, 'Ref')
  ];
end;

function TwbGameDefReflection.wbReflectionWTHSDiff: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClassesWTHS(),
    wbREFLDiff('Weather Settings Diffs', 'BGSWeatherSettingsForm', [
      wbREFLFormID('Parent', [WTHS]).IncludeFlag(dfInternalEditOnly),
      wbREFLFormID('Display Name Keyword', [KYWD,NULL]),
      wbREFLDiffFields('Weather Settings', [
        wbInteger('Weight', itU32).SetDefaultNativeValue(1),
        wbEmpty('Sub Weathers')
      ]),
      wbREFLFormID('Image Space', [IMGS,NULL]),
      wbREFLFormID('Nighttime Image Space', [IMGS,NULL]),
      wbREFLFormID('Volumetric Lighting', [VOLI,NULL]),
      wbREFLFormID('Clouds', [CLDF,NULL]),
      wbREFLDiffFields('Color Settings', [
        wbREFLDiffColor('Effect Lighting'),
        wbREFLDiffColor('Fog Far'),
        wbREFLDiffColor('Fog Far High'),
        wbREFLDiffColor('Fog Near'),
        wbREFLDiffColor('Fog Near High'),
        wbREFLDiffColor('Sun'),
        wbREFLDiffColor('Sun Glare'),
        wbREFLDiffColor('Sunlight'),
        wbREFLDiffColor('Moon Glare'),
        wbREFLDiffColor('Moonlight')
      ]),
      wbREFLFormID('Precipitation Effect', [ARTO,NULL]),
      wbREFLDiffFields('Precipitation Settings', [
        wbREFLDiffFloat('Precipitation Fade In', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Precipitation Fade Out', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Thunder Fade In', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('Thunder Fade Out', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffColor('Lightning Color'),
        wbREFLFormID('Lightning FX', [EXPL,NULL]),
        wbREFLDiffFloat('Lightning Distance Min', 200),
        wbREFLDiffFloat('Lightning Distance Max', 300),
        wbREFLDiffFloat('Lightning Field Of View', 60, 'Replace', wbNormalizeToRange(0, 180))
      ]),
      wbREFLDiffFields('Sound And Effects', [
        wbREFLFormID('Visual Effect', [ARTO,NULL]),
        wbREFLDiffFloat('Begin Threshold', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffFloat('End Threshold', 0, 'Replace', wbNormalizeToRange(0, 1)),
        wbREFLDiffEffect('On Lightning Strike'),
        wbREFLDiffEffect('On Weather Activate'),
        wbEmpty('Sounds')
      ]),
      wbREFLFormID('Optional Photo Mode Effect', [ARTO,NULL]),
      wbREFLDiffFields('Spell Settings', [
        wbFloat('Transition Threshold')
          .SetNormalizer(wbNormalizeToRange(0, 1))
          .SetDefaultNativeValue(0.5),
        wbEmpty('Spells')
      ]),
      wbREFLFormID('Sun Glare Lens Flare', [LENS,NULL]),
      wbFloat('Sun Glare Cloud Occlusion')
        .SetNormalizer(wbNormalizeToRange(0, 10))
        .SetDefaultNativeValue(1),
      wbREFLFormID('Wind Force', [FORC,NULL]),
      wbREFLDiffFields('Foliage', [
        wbFloat('Wind Strength Variation: Speed')
          .SetNormalizer(wbNormalizeToRange(0, 4))
          .SetDefaultNativeValue(0.5),
        wbFloat('Wind Strength Variation: Min')
          .SetNormalizer(wbNormalizeToRange(0, 2))
          .SetDefaultNativeValue(1),
        wbFloat('Wind Strength Variation: Max')
          .SetNormalizer(wbNormalizeToRange(0, 2))
          .SetDefaultNativeValue(1),
        wbFloat('Leaf Secondary Motion: Amount')
          .SetNormalizer(wbNormalizeToRange(0, 20)),
        wbFloat('Leaf Secondary Motion: Cutoff')
          .SetNormalizer(wbNormalizeToRange(0, 2))
          .SetDefaultNativeValue(0.2)
      ]),
      wbREFLDiffFloat('Wind Direction Range', 0, 'Replace', wbNormalizeToRange(0, 180)),
      wbREFLDiffFloat('Wind Turbulence', 0, 'Replace', wbNormalizeToRange(0, 1)),
      wbInteger('Wind Direction Override Enabled', itU8, wbBoolEnum),
      wbREFLDiffFloat('Wind Direction Override Value', 0, 'Replace', wbNormalizeToRange(0, 360)),
      wbFloat('Transition Time')
        .SetNormalizer(wbNormalizeToRange(0, 3))
        .SetDefaultNativeValue(0.01),
      wbREFLDiffFloat('Volatility Mult', 1),
      wbREFLDiffFloat('Visibility Mult', 1),
      wbEmpty('Keywords')
    ]),
    wbREFLDiffChunks('Weather Settings\Sub Weathers',
      wbREFLList('Sub Weathers', wbREFLFormID('Sub Weather', [WTHS]), True, 'Ref')),
    wbREFLDiffChunks('Sound And Effects\Sounds',
      wbStruct('Sounds', [
        wbREFLList('Sounds',
          wbStruct('Sound Type', wbREFLMembers(USRD, [
            wbEmpty('Sound'),
            wbREFLString('Type', wbREFLWeatherSoundTypeEnum)
              .SetDefaultEditValue('Default'),
            wbFloat('Min Delay')
              .SetNormalizer(wbNormalizeToRange(0, 120))
              .SetDefaultNativeValue(5),
            wbFloat('Max Delay')
              .SetNormalizer(wbNormalizeToRange(0, 120))
              .SetDefaultNativeValue(30)
          ])).SetSummaryKey([2]), False, 'BGSWeatherSettingsForm::WeatherSound', '..\Sound USRDs'),
        wbREFLTails('Sound USRDs', wbREFLWeatherSound(USRD, 'Sound'))
      ])),
    wbREFLDiffChunks('Spell Settings\Spells',
      wbREFLList('Spells',
        wbStructSK([3,1,5], 'Spell', wbREFLMembers(USRD, [
          wbREFLFormID('Transition Spell', [SPEL,NULL]),
          wbREFLFormID('Main Spell', [SPEL,NULL]),
          wbREFLFormID('Condition', [CNDF,NULL])
        ])), True, 'BGSWeatherSettingsForm::SpellEffect')),
    wbREFLDiffChunks('Keywords',
      wbREFLList('Keywords', wbREFLFormID('Keyword', [KYWD]), True, 'Ref'))
  ];
end;

function TwbGameDefReflection.wbReflectionXNSE: TArray<IwbValueDef>;
begin
  Result := [
    wbREFLClasses([
      wbREFLClass('NavMeshSplineExtraData::ChunkData', [
        'References',         'List',    0, 16,
        'NavMeshAreaFlag',    'String', 16,  2,
        'SplineColor_Packed', 'UInt32', 20,  4
      ]),
      wbREFLClass('NavMeshSplineExtraData::ChunkDataRef', [
        'SplineSide', 'String', 0, 1,
        'RefID',      'UInt32', 4, 4
      ])
    ]),
    wbChunk(OBJT, 'Nav Mesh Spline Extra Data', [
      wbREFLType('Class Name', 'NavMeshSplineExtraData::ChunkData'),
      wbREFLString('Nav Mesh Area Flag', wbStringEnum(['PreferPath', 'Water', 'HeightCheck'])).SetDefaultEditValue('PreferPath'),
      wbByteColors('Spline Color')
    ]),
    wbREFLList('References', wbStruct('Reference', [
      wbREFLString('Spline Side', wbStringEnum(['Start', 'End'])).SetDefaultEditValue('Start'),
      wbFormIDCk('Reference', [REFR])
    ]).SetSummaryKey([0, 1])
      .IncludeFlag(dfCollapsed), False, 'NavMeshSplineExtraData::ChunkDataRef')
  ];
end;

function TwbGameDefReflection.wbREFLLater(const aField: string; const aMember: IwbValueDef): IwbValueDef;
begin
  Assert(IndexStr(aField, wbREFLLaterFields) >= 0);

  Result :=
    wbUnion(aMember.Name,
      function(aBasePtr, aEndPtr: Pointer; const aElement: IwbElement): Integer
      begin
        Result := Ord(Assigned(aElement) and not wbREFLClassHasField(aElement, aField));
      end, [
      aMember,
      wbEmpty(aMember.Name)
    ]);
end;

function TwbGameDefReflection.wbReflection(const aSig  : TwbSignature;
                                           const aData : TwbMakeMembersCallback)
                                                       : IwbRecordMemberDef;
begin
  var lMembers: TwbMakeMembersCallback := function: TArray<IwbValueDef>
  begin
    Result := [
      wbChunk(BETH, 'Reflection Header', [
        wbInteger('Version', itU32).SetDefaultNativeValue(4),
        wbInteger('Chunk Count', itU32)
      ]).IncludeFlag(dfFastAssign)
        .IncludeFlag(dfInternalEditOnly),
      wbChunk(STRT, 'String Table', [
        wbArray('Strings',
          wbString('String')
        ).IncludeFlag(dfNoStringListTerminator)
      ]).SetSummaryKey([0])
        .IncludeFlag(dfCollapsed)
        .IncludeFlag(dfInternalEditOnly),
      wbChunk(&TYPE, 'Type', [
        wbInteger('Class Count', itU32)
      ]).SetSummaryKey([0])
        .SetSummaryMemberPrefixSuffix(0, 'Class Count: ', '')
        .IncludeFlag(dfCollapsed)
        .IncludeFlag(dfInternalEditOnly)
    ] + aData();
  end;

  var lReflection := wbStructOnDemand('', lMembers).SetStoredFormIDs(wbREFLStoredFormIDs).SetLayoutFits(wbREFLFitsClasses);

  lReflection.SetAfterSet(
    procedure(const aElement: IwbElement; const aOldValue, aNewValue: Variant)
    begin
      var lRecord := aElement.Container;

      if Assigned(lRecord) and not (esChangeNotified in lRecord.ElementStates) then
      begin
        wbREFLRecordAfterSet(lRecord, aOldValue, aNewValue);

        if not Assigned(aElement.Container) then
          Exit;
      end;

      if wbCopyIsRunning > 0 then
        Exit;

      wbREFLUpdateClasses(aElement);
      wbREFLUpdateSequences(aElement);
    end);

  Result :=
    wbSubRecord(aSig, 'Reflection', lReflection)
      .IncludeFlag(dfCanContainReflection)
      .IncludeFlag(dfFastAssign)
      .IncludeFlag(dfIsReflection)
      .IncludeFlag(dfInNewRecord, Cardinal(aSig) = Cardinal(REFL));
end;

end.
