#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/IndexedAnimation as IndexedAnimationModule
export IndexedAnimationModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/RotationAnimation as RotationAnimationModule
export RotationAnimationModule
import org/allbinary/animation/caption/CaptionAnimationHelperBase as CaptionAnimationHelperBaseModule
export CaptionAnimationHelperBaseModule
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/game/combat/damage/DamageFloaters as DamageFloatersModule
export DamageFloatersModule
import org/allbinary/game/health/Health as HealthModule
export HealthModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/identification/GroupCommonFactory as GroupCommonFactoryModule
export GroupCommonFactoryModule
import org/allbinary/game/input/event/GameKeyEvent as GameKeyEventModule
export GameKeyEventModule
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/AdvancedRTSProperties as AdvancedRTSPropertiesModule
export AdvancedRTSPropertiesModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/PathAnimation as PathAnimationModule
export PathAnimationModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/RTSLayerLogHelper as RTSLayerLogHelperModule
export RTSLayerLogHelperModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/game/layer/VehicleProperties as VehiclePropertiesModule
export VehiclePropertiesModule
import org/allbinary/game/layer/building/event/BuildingEventListenerInterface as BuildingEventListenerInterfaceModule
export BuildingEventListenerInterfaceModule
import org/allbinary/game/layer/capital/event/CapitalEvent as CapitalEventModule
export CapitalEventModule
import org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil as LayerPartialCellPositionsUtilModule
export LayerPartialCellPositionsUtilModule
import org/allbinary/game/multiplayer/layer/RemoteInfo as RemoteInfoModule
export RemoteInfoModule
import org/allbinary/game/tracking/TrackingEvent as TrackingEventModule
export TrackingEventModule
import org/allbinary/game/tracking/TrackingEventListenerInterface as TrackingEventListenerInterfaceModule
export TrackingEventListenerInterfaceModule
import org/allbinary/graphics/CellPositionFactory as CellPositionFactoryModule
export CellPositionFactoryModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/paint/Paintable as PaintableModule
export PaintableModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/layer/LayerInterfaceFactoryInterface as LayerInterfaceFactoryInterfaceModule
export LayerInterfaceFactoryInterfaceModule
import org/allbinary/logic/math/BasicDecimal as BasicDecimalModule
export BasicDecimalModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/math/LayerDistanceUtil as LayerDistanceUtilModule
export LayerDistanceUtilModule
import org/allbinary/math/NamedAngle as NamedAngleModule
export NamedAngleModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule
import org/allbinary/game/layer/unit/UnitWaypointBehavior as UnitWaypointBehaviorModule
export UnitWaypointBehaviorModule

type
    UnitLayer* = ref object of AdvancedRTSGameLayer
        basicColorFactory*: BasicColorFactory
        groupCommonFactory*: GroupCommonFactory
        layerPartialCellPositionsUtil*: LayerPartialCellPositionsUtil
        layerDistanceUtilOfUnitLayer*: LayerDistanceUtil
        angleFactory*: AngleFactory
        cellPositionFactory*: CellPositionFactory
        maxResourceLoad*: int16
        vehicleProperties*: VehicleProperties
        accelerationBasicDecimal*: BasicDecimal
        decelerationBasicDecimal*: BasicDecimal
        trackingEvent*: TrackingEvent
        damageFloaters*: DamageFloaters
        damageFloatersPaintableInterface*: Paintable
        healthBar*: Paintable
        moveSoundInterface*: Sound
        initResourceAnimation*: RotationAnimation
        resourceAnimation*: IndexedAnimation
        initPathAnimation*: PathAnimation
        pathAnimation*: Animation
        captionAnimationHelper*: CaptionAnimationHelperBase
        decalAnimation*: RotationAnimation
        waypointLayerInterfaceFactoryInterface*: LayerInterfaceFactoryInterface
        resourceLoad*: int32
        weaponRange*: int32
        rtsLogHelper*: RTSLayerLogHelper
        rotationAnimationInterfaceP*: RotationAnimation
        movementAngle*: NamedAngle
        steeringInsideGeographicMapCellPosition*: GeographicMapCellPosition
        sensorGeographicMapCellPositionList*: BasicArrayList
        CAPITAL_EVENT*: CapitalEvent

converter jAsBuildingEventListenerInterface*(value: UnitLayer): BuildingEventListenerInterface = cast[BuildingEventListenerInterface](value)
converter jAsEventListenerInterface*(value: UnitLayer): EventListenerInterface = cast[EventListenerInterface](value)
converter jAsTrackingEventListenerInterface*(value: UnitLayer): TrackingEventListenerInterface = cast[TrackingEventListenerInterface](value)
proc newUnitLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, vehicleProperties: VehicleProperties, healthInterface: Health, maxResourceLoad: int32, moveSoundInterface: Sound, waypointLayerInterfaceFactoryInterface: LayerInterfaceFactoryInterface, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, direction: Direction, x: int32, y: int32, z: int32, viewPosition: ViewPositionBase): UnitLayer
proc initUnitLayer*(this: UnitLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, vehicleProperties: VehicleProperties, healthInterface: Health, maxResourceLoad: int32, moveSoundInterface: Sound, waypointLayerInterfaceFactoryInterface: LayerInterfaceFactoryInterface, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, direction: Direction, x: int32, y: int32, z: int32, viewPosition: ViewPositionBase)
method setAllBinaryGameLayerManager*(this: UnitLayer, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method updateWaypointBehavior*(this: UnitLayer, geographicMapInterface: BasicGeographicMap)
method construct*(this: UnitLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface)
method updateSensorGeographicMapCellPositionList*(this: UnitLayer) {.base.}
method getSensorGeographicMapCellPositionList*(this: UnitLayer): BasicArrayList {.base, discardable.}
method select*(this: UnitLayer)
method deselect*(this: UnitLayer)
method setSelected*(this: UnitLayer, selected: bool)
method setClosestGeographicMapCellHistory*(this: UnitLayer, pathsList: BasicArrayList)
method init*(this: UnitLayer, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPositionBasicArrayList: BasicArrayList)
method onMovement*(this: UnitLayer, trackingEvent: TrackingEvent)
method onMovementFound*(this: UnitLayer, trackingEvent: TrackingEvent)
method initRangeHack*(this: UnitLayer) {.base.}
method processBuiltTick*(this: UnitLayer, allBinaryLayerManager: AllBinaryLayerManager)
method teleportTo*(this: UnitLayer, geographicMapCellPosition: GeographicMapCellPosition)
method getCurrentGeographicMapCellPosition*(this: UnitLayer): GeographicMapCellPosition {.discardable.}
method fire*(this: UnitLayer, layerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)
method left*(this: UnitLayer)
method right*(this: UnitLayer)
method down*(this: UnitLayer)
method up*(this: UnitLayer)
method initInputProcessors*(this: UnitLayer)
method processInput*(this: UnitLayer, layerManager: AllBinaryLayerManager)
method accelerate*(this: UnitLayer, accelerate: BasicDecimal) {.base.}
method fireAll*(this: UnitLayer, layerManager: AllBinaryLayerManager) {.base.}
method downgrade*(this: UnitLayer)
method upgrade*(this: UnitLayer)
method groundFriction*(this: UnitLayer) {.base.}
method trackTo*(this: UnitLayer, reason: string)
method trackToDXY*(this: UnitLayer, dx: int32, dy: int32)
method turnTo*(this: UnitLayer, dx: int32, dy: int32, targetAngle: int32): bool {.base, discardable.}
method handleDeltalX*(this: UnitLayer, dx: int32, dy: int32) {.base.}
method handleDeltalY*(this: UnitLayer, dx: int32, dy: int32) {.base.}
method trackToDXYTargetAngle*(this: UnitLayer, dx: int32, dy: int32, targetAngle: int32) {.base.}
method fireOrMove*(this: UnitLayer) {.base.}
method move*(this: UnitLayer)
method allStop*(this: UnitLayer)
method paint*(this: UnitLayer, graphics: Graphics)
method onBuildingEvent*(this: UnitLayer, event: RTSLayerEvent)
method getVehicleProperties*(this: UnitLayer): VehicleProperties {.base, discardable.}
method damage*(this: UnitLayer, damage: int32, damageType: int32)
method getDamage*(this: UnitLayer, damageType: int32): int32 {.discardable.}
method setDestroyed*(this: UnitLayer, destroyed: bool)
method getLoad*(this: UnitLayer): int32 {.base, discardable.}
method clearResourceAnimation*(this: UnitLayer) {.base.}
method setLoad*(this: UnitLayer, resource: int32)
method addLoad*(this: UnitLayer, resource: int32) {.base.}
method handleCost*(this: UnitLayer, ownerLayer: PathFindingLayerInterface)
method createHudPaintable*(this: UnitLayer): SelectionHudPaintable {.discardable.}
method getHudPaintable*(this: UnitLayer): SelectionHudPaintable {.discardable.}
method getType*(this: UnitLayer): int32 {.discardable.}
proc getStaticType*(t: typedesc[UnitLayer]): int32 {.discardable.}
method getUnitWaypointBehavior*(this: UnitLayer): UnitWaypointBehavior {.base, discardable.}
method getTrackingEvent*(this: UnitLayer): TrackingEvent {.discardable.}
method getCaptionAnimationHelper*(this: UnitLayer): CaptionAnimationHelperBase {.discardable.}
method isSelfUpgradeable*(this: UnitLayer): bool {.discardable.}
method getMaxResourceLoad*(this: UnitLayer): int16 {.base, discardable.}
proc getPartialpositionlist*(t: typedesc[UnitLayer]): BasicArrayList {.discardable.}

var UnitLayer_SENSOR_RANGE_MULTIPLIERValue: int32
var UnitLayer_SENSOR_RANGE_MULTIPLIERSet = false
var UnitLayer_SENSOR_RANGE_MULTIPLIERFailed = false
proc SENSOR_RANGE_MULTIPLIERPrivate*(t: typedesc[UnitLayer]): int32 =
    if not UnitLayer_SENSOR_RANGE_MULTIPLIERSet:
        UnitLayer_SENSOR_RANGE_MULTIPLIERSet = true
        try:
            UnitLayer_SENSOR_RANGE_MULTIPLIERValue = 6
        except JException:
            UnitLayer_SENSOR_RANGE_MULTIPLIERFailed = true
            raise
    elif UnitLayer_SENSOR_RANGE_MULTIPLIERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitLayer")
    UnitLayer_SENSOR_RANGE_MULTIPLIERValue

var UnitLayer_MOVEValue: string
var UnitLayer_MOVESet = false
var UnitLayer_MOVEFailed = false
proc MOVE*(t: typedesc[UnitLayer]): string =
    if not UnitLayer_MOVESet:
        UnitLayer_MOVESet = true
        try:
            UnitLayer_MOVEValue = "Moving"
        except JException:
            UnitLayer_MOVEFailed = true
            raise
    elif UnitLayer_MOVEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitLayer")
    UnitLayer_MOVEValue

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/J2MEUtil as J2MEUtilModule
export J2MEUtilModule
import org/allbinary/ag/weapon/media/audio/ExplosionBasicSound as ExplosionBasicSoundModule
export ExplosionBasicSoundModule
import org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory as FeaturedAnimationInterfaceFactoryInterfaceFactoryModule
export FeaturedAnimationInterfaceFactoryInterfaceFactoryModule
import org/allbinary/animation/NullAnimationFactory as NullAnimationFactoryModule
export NullAnimationFactoryModule
import org/allbinary/animation/NullIndexedAnimationFactory as NullIndexedAnimationFactoryModule
export NullIndexedAnimationFactoryModule
import org/allbinary/animation/caption/CaptionAnimationHelper as CaptionAnimationHelperModule
export CaptionAnimationHelperModule
import org/allbinary/animation/vector/AdjustedCircleAnimation as AdjustedCircleAnimationModule
export AdjustedCircleAnimationModule
import org/allbinary/game/combat/damage/PtsDamageFloaters as PtsDamageFloatersModule
export PtsDamageFloatersModule
import org/allbinary/game/combat/weapon/WeaponProperties as WeaponPropertiesModule
export WeaponPropertiesModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/GameFeatureFactory as GameFeatureFactoryModule
export GameFeatureFactoryModule
import org/allbinary/game/graphics/hud/BasicHudFactory as BasicHudFactoryModule
export BasicHudFactoryModule
import org/allbinary/game/health/HealthBar as HealthBarModule
export HealthBarModule
import org/allbinary/game/health/HealthBarTwodAnimation as HealthBarTwodAnimationModule
export HealthBarTwodAnimationModule
import org/allbinary/game/input/event/GameKeyEventFactory as GameKeyEventFactoryModule
export GameKeyEventFactoryModule
import org/allbinary/game/input/event/GameKeyEventUtil as GameKeyEventUtilModule
export GameKeyEventUtilModule
import org/allbinary/game/input/form/VisibleCellPositionsSingleton as VisibleCellPositionsSingletonModule
export VisibleCellPositionsSingletonModule
import org/allbinary/game/input/form/WaypointRTSFormInput as WaypointRTSFormInputModule
export WaypointRTSFormInputModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/game/layer/LayerCaptionResources as LayerCaptionResourcesModule
export LayerCaptionResourcesModule
import org/allbinary/game/layer/LinePathRelativeAnimation as LinePathRelativeAnimationModule
export LinePathRelativeAnimationModule
import org/allbinary/game/layer/RTSLayer2LogHelper as RTSLayer2LogHelperModule
export RTSLayer2LogHelperModule
import org/allbinary/game/layer/RTSLayer2SelectedLogHelper as RTSLayer2SelectedLogHelperModule
export RTSLayer2SelectedLogHelperModule
import org/allbinary/game/layer/RTSLayerHudPaintable as RTSLayerHudPaintableModule
export RTSLayerHudPaintableModule
import org/allbinary/game/layer/RTSLayerSelectedLogHelper as RTSLayerSelectedLogHelperModule
export RTSLayerSelectedLogHelperModule
import org/allbinary/game/layer/SensorActionFactory as SensorActionFactoryModule
export SensorActionFactoryModule
import org/allbinary/game/layer/SteeringVisitor as SteeringVisitorModule
export SteeringVisitorModule
import org/allbinary/game/layer/TiledLayerUtil as TiledLayerUtilModule
export TiledLayerUtilModule
import org/allbinary/game/layer/VehicleFrictionProperties as VehicleFrictionPropertiesModule
export VehicleFrictionPropertiesModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/game/layer/building/BuildingLayer as BuildingLayerModule
export BuildingLayerModule
import org/allbinary/game/layer/building/event/BuildingEventHandler as BuildingEventHandlerModule
export BuildingEventHandlerModule
import org/allbinary/game/layer/capital/event/CapitalEventHandlerFactory as CapitalEventHandlerFactoryModule
export CapitalEventHandlerFactoryModule
import org/allbinary/game/layer/special/SpecialDownGameInputProcessor as SpecialDownGameInputProcessorModule
export SpecialDownGameInputProcessorModule
import org/allbinary/game/layer/special/SpecialFireGameInputProcessor as SpecialFireGameInputProcessorModule
export SpecialFireGameInputProcessorModule
import org/allbinary/game/layer/special/SpecialLeftGameInputProcessor as SpecialLeftGameInputProcessorModule
export SpecialLeftGameInputProcessorModule
import org/allbinary/game/layer/special/SpecialRightGameInputProcessor as SpecialRightGameInputProcessorModule
export SpecialRightGameInputProcessorModule
import org/allbinary/game/layer/special/SpecialUpGameInputProcessor as SpecialUpGameInputProcessorModule
export SpecialUpGameInputProcessorModule
import org/allbinary/game/layer/waypoint/MultipassNoCacheWaypoint as MultipassNoCacheWaypointModule
export MultipassNoCacheWaypointModule
import org/allbinary/game/layer/waypoint/NoCacheWaypoint as NoCacheWaypointModule
export NoCacheWaypointModule
import org/allbinary/game/layer/waypoint/WaypointBase as WaypointBaseModule
export WaypointBaseModule
import org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory as WaypointEventHandlerFactoryModule
export WaypointEventHandlerFactoryModule
import org/allbinary/game/part/weapon/BasicWeaponPart as BasicWeaponPartModule
export BasicWeaponPartModule
import org/allbinary/game/part/weapon/SalvoInterface as SalvoInterfaceModule
export SalvoInterfaceModule
import org/allbinary/game/physics/velocity/VelocityProperties as VelocityPropertiesModule
export VelocityPropertiesModule
import org/allbinary/game/tracking/TrackingEventHandler as TrackingEventHandlerModule
export TrackingEventHandlerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/paint/NullPaintable as NullPaintableModule
export NullPaintableModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/math/FrameUtil as FrameUtilModule
export FrameUtilModule
import org/allbinary/media/audio/AttackSound as AttackSoundModule
export AttackSoundModule
import org/allbinary/media/audio/SecondaryPlayerQueueFactory as SecondaryPlayerQueueFactoryModule
export SecondaryPlayerQueueFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap as RaceTrackGeographicMapModule
export RaceTrackGeographicMapModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule
import org/allbinary/game/layer/unit/CollidableUnitBehavior as CollidableUnitBehaviorModule
export CollidableUnitBehaviorModule
import org/allbinary/game/layer/unit/UnitWaypointBehavior2 as UnitWaypointBehavior2Module
export UnitWaypointBehavior2Module

var UnitLayer_partialPositionListValue: BasicArrayList
var UnitLayer_partialPositionListSet = false
var UnitLayer_partialPositionListFailed = false
proc partialPositionList*(t: typedesc[UnitLayer]): BasicArrayList =
    if not UnitLayer_partialPositionListSet:
        UnitLayer_partialPositionListSet = true
        try:
            UnitLayer_partialPositionListValue = newBasicArrayListS(4)
        except JException:
            UnitLayer_partialPositionListFailed = true
            raise
    elif UnitLayer_partialPositionListFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitLayer")
    UnitLayer_partialPositionListValue


# Java field initializers run after the base initializer
proc initFieldsUnitLayer(this: UnitLayer) =
    this.basicColorFactory = BasicColorFactory.getInstance()
    this.groupCommonFactory = GroupCommonFactory.getInstance()
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance()
    this.layerDistanceUtilOfUnitLayer = LayerDistanceUtil.getInstance()
    this.angleFactory = AngleFactory.getInstance()
    this.cellPositionFactory = CellPositionFactory.getInstance()
    
    
    this.accelerationBasicDecimal = newBasicDecimal(1600)
    this.decelerationBasicDecimal = newBasicDecimal(-1000)
    
    
    
    
    
    
    this.resourceAnimation = IndexedAnimation(JObject(NullIndexedAnimationFactory.getFactoryInstance().getInstance(0)))
    
    this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0)
    this.captionAnimationHelper = newCaptionAnimationHelper(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LayerCaptionResources.getInstance().RESOURCE).getInstance(0), -23, -25, 6, 0)
    
    
    this.resourceLoad = 0
    this.weaponRange = 0
    this.rtsLogHelper = RTSLayerLogHelper.getInstance()
    
    this.movementAngle = this.angleFactory.NOT_ANGLE
    this.steeringInsideGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.sensorGeographicMapCellPositionList = newBasicArrayListD()
    this.CAPITAL_EVENT = newCapitalEvent(this)
    discard

proc initUnitLayer*(this: UnitLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, vehicleProperties: VehicleProperties, healthInterface: Health, maxResourceLoad: int32, moveSoundInterface: Sound, waypointLayerInterfaceFactoryInterface: LayerInterfaceFactoryInterface, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, direction: Direction, x: int32, y: int32, z: int32, viewPosition: ViewPositionBase) =
        initAdvancedRTSGameLayer(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, newWaypointRTSFormInput(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        this.initFieldsUnitLayer()
        this.setCollidableInferface(newCollidableUnitBehavior(true))
        this.waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface
        this.maxResourceLoad = maxResourceLoad.shortValue()
        this.moveSoundInterface = moveSoundInterface
        if Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS):
            this.damageFloaters = newPtsDamageFloaters(this)
            this.damageFloatersPaintableInterface = this.damageFloaters
            discard
        else:
            this.damageFloatersPaintableInterface = NullPaintable.getInstance()
            this.damageFloaters = newDamageFloaters()
        if Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS):
            this.healthBar = newHealthBar(this, this.getHealthInterface(), newHealthBarTwodAnimation(AllBinaryLayer(JObject(this)), BasicHudFactory.getInstance().BOTTOMLEFT), -1)
            discard
        else:
            this.healthBar = NullPaintable.getInstance()
        this.decalAnimation = RotationAnimation(JObject(decalAnimationInterfaceFactoryInterface.getInstance(0)))
        this.initResourceAnimation = RotationAnimation(JObject(resourceAnimationInterfaceFactoryInterface.getInstance(0)))
        this.initResourceAnimation.setFrameByDirection(direction)
        this.decalAnimation.setFrameByDirection(direction)
        this.rotationAnimationInterfaceP = RotationAnimation(JObject(this.indexedButShouldBeRotationAnimationInterface))
        this.rotationAnimationInterfaceP.setFrameByDirection(direction)
        this.setMaxLevel(12)
        this.vehicleProperties = vehicleProperties
        this.trackingEvent = newTrackingEvent(this)
        this.initPathAnimation = newPathAnimation(this, LinePathRelativeAnimation.getInstance())

proc newUnitLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, vehicleProperties: VehicleProperties, healthInterface: Health, maxResourceLoad: int32, moveSoundInterface: Sound, waypointLayerInterfaceFactoryInterface: LayerInterfaceFactoryInterface, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, direction: Direction, x: int32, y: int32, z: int32, viewPosition: ViewPositionBase): UnitLayer =
    result = jnewNamed(UnitLayer(), "org.allbinary.game.layer.unit.UnitLayer")
    initUnitLayer(result, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition)

method setAllBinaryGameLayerManager*(this: UnitLayer, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        this.initPathAnimation.setAllBinaryGameLayerManager(allBinaryGameLayerManager)

method updateWaypointBehavior*(this: UnitLayer, geographicMapInterface: BasicGeographicMap) =
        let hashtable: ABHashtable = StdUtil.getInstance().createHashtable()
        hashtable.put(this.groupCommonFactory.ID, this.getGroupInterface())
        hashtable.put(Layer.ID, this)
        hashtable.put(AllBinaryGameLayerManager.ID, this.allBinaryGameLayerManagerP)
        this.setWaypointBehavior(newUnitWaypointBehavior2(this, AdvancedRTSGameLayer(JObject(this.waypointLayerInterfaceFactoryInterface.getNextInstance(hashtable, this.x, this.y, this.z)))))
        let features: Features = Features.getInstance()
        let waypoint: WaypointBase = (if J2MEUtil.isHTML(): newMultipassNoCacheWaypoint(this, AttackSound.getInstance()) else: newNoCacheWaypoint(this, AttackSound.getInstance()))
        this.getWaypointBehavior().setWaypoint(waypoint)
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).updateWaypointBehavior(geographicMapInterface)))
        this.initRangeHack()

method construct*(this: UnitLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).construct(rtsPlayerLayerInterface)))
        TrackingEventHandler.getInstance().addListenerInterface(this)
        WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).addListenerInterface(this.getUnitWaypointBehavior())
        BuildingEventHandler.getInstance().addListenerInterface(this)
        this.getUnitWaypointBehavior().setCurrentPathGeographicMapCellPosition(this.getCurrentGeographicMapCellPosition())
        this.updateSensorGeographicMapCellPositionList()
        this.getUnitWaypointBehavior().setLastPathGeographicMapCellPosition(this.getUnitWaypointBehavior().getCurrentPathGeographicMapCellPosition())

method updateSensorGeographicMapCellPositionList*(this: UnitLayer) {.base.} =
        if VisibleCellPositionsSingleton.getInstance().shouldProcess():
            let currentGeographicMapCellPosition: GeographicMapCellPosition = this.getCurrentGeographicMapCellPosition()
            this.sensorGeographicMapCellPositionList.clear()
            this.sensorGeographicMapCellPositionList.add(currentGeographicMapCellPosition)
            let sensorRange: int32 = this.weaponRange *% UnitLayer.SENSOR_RANGE_MULTIPLIERPrivate
            let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.allBinaryGameLayerManagerP))
            let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
            let totalCells: int32 = (sensorRange div tiledLayer.getCellHeight()) div 2
            let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
            let column: int32 = currentGeographicMapCellPosition.getColumn()
            let row: int32 = currentGeographicMapCellPosition.getRow()
            var lastColumn: int32 = column +% totalCells
            var lastRow: int32 = row +% totalCells
            if lastColumn > tiledLayer.getColumns():
                lastColumn = tiledLayer.getColumns()
            if lastRow > tiledLayer.getRows():
                lastRow = tiledLayer.getRows()
            var firstColumn: int32 = column -% totalCells
            var firstRow: int32 = row -% totalCells
            if firstColumn < 0:
                firstColumn = 0
            if firstRow < 0:
                firstRow = 0
            block:
                var index: int32 = lastColumn -% 1
                while index >= firstColumn:
                    defer: index = index -% 1
                    block:
                        var index2: int32 = lastRow -% 1
                        while index2 >= firstRow:
                            defer: index2 = index2 -% 1
                            let geographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2)
                            if (not this.sensorGeographicMapCellPositionList.contains(geographicMapCellPosition)):
                                this.sensorGeographicMapCellPositionList.add(geographicMapCellPosition)

method getSensorGeographicMapCellPositionList*(this: UnitLayer): BasicArrayList {.base, discardable.} =
        return this.sensorGeographicMapCellPositionList

method select*(this: UnitLayer) =
        this.pathAnimation = this.initPathAnimation
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).select()))

method deselect*(this: UnitLayer) =
        this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0)
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).deselect()))

method setSelected*(this: UnitLayer, selected: bool) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).setSelected(selected)))
        if selected:
            if this.debug:
                this.rtsLogHelper = RTSLayerSelectedLogHelper.getInstance()
            this.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper.getInstance()
            discard
        else:
            if this.debug:
                this.rtsLogHelper = RTSLayerLogHelper.getInstance()
            this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance()

method setClosestGeographicMapCellHistory*(this: UnitLayer, pathsList: BasicArrayList) =
        this.rtsLogHelper.setClosestGeographicMapCellHistory(this, pathsList)
        var closestIndex: int32 = -1
        var shortestDistance: int32 = Integer.MAX_VALUE
        var currentDistance: int32 = Integer.MAX_VALUE
        block:
            var index: int32 = pathsList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                let geographicMapCellPositionBasicArrayList: BasicArrayList = BasicArrayList(JObject(pathsList.get(index)))
                let geographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(geographicMapCellPositionBasicArrayList.get(geographicMapCellPositionBasicArrayList.size() -% 1)))
                currentDistance = this.layerDistanceUtilOfUnitLayer.getDistanceAt(this, geographicMapCellPosition.getMidPoint())
                if currentDistance < shortestDistance:
                    shortestDistance = currentDistance
                    closestIndex = index
        if closestIndex >= 0:
            let geographicMapCellPositionBasicArrayList: BasicArrayList = BasicArrayList(JObject(pathsList.get(closestIndex)))
            let geographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(geographicMapCellPositionBasicArrayList.get(0)))
            this.teleportTo(geographicMapCellPosition)

method init*(this: UnitLayer, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPositionBasicArrayList: BasicArrayList) =
        geographicMapCellHistory.trackAll(geographicMapCellPositionBasicArrayList)

method onMovement*(this: UnitLayer, trackingEvent: TrackingEvent) =
        try:
            let layerInterface: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(trackingEvent.getLayerInterface()))
            if layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]:
                this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface)
                layerInterface.onMovementFound(this.getTrackingEvent())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e)

method onMovementFound*(this: UnitLayer, trackingEvent: TrackingEvent) =
        let layerInterface: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(trackingEvent.getLayerInterface()))
        if layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]:
            this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface)

method initRangeHack*(this: UnitLayer) {.base.} =
        let basicWeaponPart: BasicWeaponPart = BasicWeaponPart(JObject(this.getPartInterfaceArray()[0]))
        let weaponProperties: WeaponProperties = basicWeaponPart.getWeaponProperties()
        this.weaponRange = weaponProperties.getRange()
        this.initRangeAnimation = AdjustedCircleAnimation.createW(this.weaponRange, this.weaponRange, this.getWidth(), this.basicColorFactory.GREEN)
        let sensorRange: int32 = this.weaponRange *% UnitLayer.SENSOR_RANGE_MULTIPLIERPrivate
        this.initSensorRangeAnimation = AdjustedCircleAnimation.createW(sensorRange, sensorRange, this.getWidth(), this.basicColorFactory.RED)
        this.getUnitWaypointBehavior().initRange(this.weaponRange)
        this.fireTimeHelper.delay = (jToInt32(weaponProperties.getReloadTime()))

method processBuiltTick*(this: UnitLayer, allBinaryLayerManager: AllBinaryLayerManager) =
        if (not this.getHealthInterface().isAlive()):
            if this.isReadyForExplosion():
                let currentFrame: int32 = this.destroyAnimationInterface.getFrame()
                let size: int32 = this.destroyAnimationInterface.getSize() -% 1
                if currentFrame == size:
                    if (not this.getHealthInterface().isAlive()):
                        this.setDestroyed(true)
                else:
                    this.destroyAnimationInterface.nextFrame()
            else:
                this.setAnimationInterface(this.destroyAnimationInterface)
                SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance())
                this.shakeListener.onSmallShakeEvent()
                this.vibration.vibrate(this.duration, 0, 0)
                this.setReadyForExplosion(true)
        else:
            jSuperStatement(procCall(AdvancedRTSGameLayer(this).processBuiltTick(allBinaryLayerManager)))
        this.captionAnimationHelper.tick()
        this.getUnitWaypointBehavior().processTick(allBinaryLayerManager)

method teleportTo*(this: UnitLayer, geographicMapCellPosition: GeographicMapCellPosition) =
        let point: GPoint = geographicMapCellPosition.getMidPoint()
        this.setPosition(point.getX() -% this.getHalfWidth(), point.getY() -% this.getHalfHeight(), this.z)

method getCurrentGeographicMapCellPosition*(this: UnitLayer): GeographicMapCellPosition {.discardable.} =
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.allBinaryGameLayerManagerP))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let geographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(this.x +% this.getHalfWidth(), this.y +% this.getHalfHeight())
        let raceTrackGeographicMap: RaceTrackGeographicMap = RaceTrackGeographicMap(JObject(geographicMapInterface))
        if (not raceTrackGeographicMap.isValid(geographicMapCellPosition)):
            raise newJException("Exception", jstr("Position is not really on the map: ") & jstr(geographicMapCellPosition))
        return geographicMapCellPosition

method fire*(this: UnitLayer, layerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        if this.fireTimeHelper.isTimeTNT():
            this.fireAll(layerManager)
            discard
        else:
            this.reload()

method left*(this: UnitLayer) =
        this.initResourceAnimation.previousRotation()
        this.decalAnimation.previousRotation()
        this.rotationAnimationInterfaceP.previousRotation()

method right*(this: UnitLayer) =
        this.initResourceAnimation.nextRotation()
        this.decalAnimation.nextRotation()
        this.rotationAnimationInterfaceP.nextRotation()

method down*(this: UnitLayer) =
        let velocityProperties: VelocityProperties = this.getVehicleProperties().getVelocityProperties()
        if (not velocityProperties.isOverXYMaxForwardVelocity()):
            this.accelerate(this.decelerationBasicDecimal)

method up*(this: UnitLayer) =
        let velocityProperties: VelocityProperties = this.getVehicleProperties().getVelocityProperties()
        if (not velocityProperties.isOverXYMaxForwardVelocity()):
            this.accelerate(this.accelerationBasicDecimal)

method initInputProcessors*(this: UnitLayer) =
        this.inputProcessorArray[Canvas.RIGHT] = newSpecialRightGameInputProcessor(this)
        this.inputProcessorArray[Canvas.LEFT] = newSpecialLeftGameInputProcessor(this)
        this.inputProcessorArray[Canvas.KEY_NUM0] = newSpecialFireGameInputProcessor(this)
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.KEY_NUM0]
        this.inputProcessorArray[Canvas.DOWN] = newSpecialDownGameInputProcessor(this)
        this.inputProcessorArray[Canvas.UP] = newSpecialUpGameInputProcessor(this)
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).initInputProcessors()))

method processInput*(this: UnitLayer, layerManager: AllBinaryLayerManager) =
        let list: BasicArrayList = this.getGameKeyEventList()
        let size: int32 = list.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var anyType: JObject = list.get(index)
                var key: int32 = GameKeyEventUtil.getKey(anyType)
                this.inputProcessorArray[key].processEvent(layerManager, GameKeyEvent.NONE)
        list.clear()
        this.groundFriction()
        this.move()

method accelerate*(this: UnitLayer, accelerate: BasicDecimal) {.base.} =
        this.getVehicleProperties().getVelocityProperties().addVelocityi(accelerate.getUnscaled(), int32(this.rotationAnimationInterfaceP.getAngleInfoP().getAngle()), 90)

method fireAll*(this: UnitLayer, layerManager: AllBinaryLayerManager) {.base.} =
        let angleInfo: AngleInfo = this.rotationAnimationInterfaceP.getAngleInfoP()
        let angle: int32 = int32((angleInfo.getAngle() +% this.slightAngle))
        this.hashtable.put(SmallIntegerSingletonFactory.getInstance().getAt(1), SmallIntegerSingletonFactory.getInstance().getAt(int32(AngleFactory.getInstance().getAt(angle).getValue())))
        let salvoInterface: SalvoInterface = SalvoInterface(JObject(this.getPartInterfaceArray()[0]))
        salvoInterface.process(layerManager, jToInt16(angle), jToInt16(90))

method downgrade*(this: UnitLayer) =
        if this.getLevel() > 1:
            jSuperStatement(procCall(AdvancedRTSGameLayer(this).downgrade()))

method upgrade*(this: UnitLayer) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).upgrade()))
        this.initRangeHack()

method groundFriction*(this: UnitLayer) {.base.} =
        let vehicleFrictionProperties: VehicleFrictionProperties = this.getVehicleProperties().getVehicleFrictionProperties()
        this.getVehicleProperties().getVehicleFrictionProperties().friction(this.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getTireFrictionNominator())

method trackTo*(this: UnitLayer, reason: string) =
        let waypointBehaviorBase: WaypointBehaviorBase = WaypointBehaviorBase(JObject(this.waypointBehaviorBase))
        let nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        let point: GPoint = nextUnvisitedPathGeographicMapCellPosition.getMidPoint()
        let dx: int32 = (this.getXP() +% this.getHalfWidth()) -% point.getX()
        let dy: int32 = (this.getYP() +% this.getHalfHeight()) -% point.getY()
        this.rtsLogHelper.trackTo(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
        this.trackToDXY(dx, dy)

method trackToDXY*(this: UnitLayer, dx: int32, dy: int32) =
        let angleOfTarget: int32 = 0
        this.trackToDXYTargetAngle(dx, dy, angleOfTarget)

method turnTo*(this: UnitLayer, dx: int32, dy: int32, targetAngle: int32): bool {.base, discardable.} =
        var targetAngle = targetAngle
        let waypointBehaviorBase: WaypointBehaviorBase = WaypointBehaviorBase(JObject(this.waypointBehaviorBase))
        let nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        var evading: bool = false
        if this.getUnitWaypointBehavior().getSensorAction() == SensorActionFactory.getInstance().EVADE:
            this.rtsLogHelper.evade(this)
            evading = true
            targetAngle = targetAngle +% 180
        let angleInfo: AngleInfo = this.rotationAnimationInterfaceP.getAngleInfoP()
        let angle: int32 = FrameUtil.getInstance().adjustAngleToFrameAngle(int32(angleInfo.getAngle()) -% 270)
        this.rtsLogHelper.turnTo(this, dx, dy, angleInfo, angle, this.movementAngle, evading, targetAngle)
        let gameKeyEventFactory: GameKeyEventFactory = GameKeyEventFactory.getInstance()
        if dx == 0 and dy == 0:
            this.rtsLogHelper.doneMoving(this)
            return true
        elif (int32(this.movementAngle.getValue())) == angle:
            if dx > 0 and (jSame(this.movementAngle, this.angleFactory.LEFT)):
                this.rtsLogHelper.movingLeft(this)
                return false
            if dx < 0 and (jSame(this.movementAngle, this.angleFactory.RIGHT)):
                this.rtsLogHelper.movingRight(this)
                return false
            if dy > 0 and (jSame(this.movementAngle, this.angleFactory.UP)):
                this.rtsLogHelper.movingUp(this)
                return false
            if dy < 0 and (jSame(this.movementAngle, this.angleFactory.DOWN)):
                this.rtsLogHelper.movingDown(this)
                return false
            this.rtsLogHelper.currentMoveEnded(this)
            if (jSame(this.movementAngle, this.angleFactory.LEFT)) or (jSame(this.movementAngle, this.angleFactory.RIGHT)):
                this.handleDeltalY(dx, dy)
                discard
            elif (jSame(this.movementAngle, this.angleFactory.UP)) or (jSame(this.movementAngle, this.angleFactory.DOWN)):
                this.handleDeltalX(dx, dy)
            return true
        else:
            if (not jSame(nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
                if this.steeringInsideGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition:
                    if abs(dx) > abs(dy) and dy != 0:
                        this.handleDeltalY(dx, dy)
                        discard
                    elif dx != 0:
                        this.handleDeltalX(dx, dy)
                        discard
                    else:
                        this.handleDeltalY(dx, dy)
                var deltaAngle2: int32 = this.movementAngle.getValue() -% angle
                if deltaAngle2 > 0:
                    this.rtsLogHelper.rotateRight(this)
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                    discard
                else:
                    this.rtsLogHelper.rotateLeft(this)
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                return true
            else:
                this.rtsLogHelper.noRotation(this)
            return false

method handleDeltalX*(this: UnitLayer, dx: int32, dy: int32) {.base.} =
        let waypointBehaviorBase: WaypointBehaviorBase = WaypointBehaviorBase(JObject(this.waypointBehaviorBase))
        let nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        if dx > 0:
            this.movementAngle = this.angleFactory.LEFT
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
            discard
        else:
            this.movementAngle = this.angleFactory.RIGHT
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        this.rtsLogHelper.handle(this, this.movementAngle)

method handleDeltalY*(this: UnitLayer, dx: int32, dy: int32) {.base.} =
        let waypointBehaviorBase: WaypointBehaviorBase = WaypointBehaviorBase(JObject(this.waypointBehaviorBase))
        let nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()
        if dy > 0:
            this.movementAngle = this.angleFactory.UP
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
            discard
        else:
            this.movementAngle = this.angleFactory.DOWN
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        this.rtsLogHelper.handle(this, this.movementAngle)

method trackToDXYTargetAngle*(this: UnitLayer, dx: int32, dy: int32, targetAngle: int32) {.base.} =
        let list: BasicArrayList = this.getUnitWaypointBehavior().getSteeringVisitorList()
        if list.size() > 0:
            block:
                var index: int32 = list.size() -% 1
                while index >= 0:
                    defer: index = index -% 1
                    let steeringVisitor: SteeringVisitor = SteeringVisitor(JObject(list.get(index)))
                    let anyType: JObject = steeringVisitor.visit(this)
                    if (jIsNil(anyType)):
                        list.removeAt(index)
            this.fireOrMove()
            discard
        elif (not this.turnTo(dx, dy, targetAngle)):
            this.fireOrMove()

method fireOrMove*(this: UnitLayer) {.base.} =
        let gameKeyEventFactory: GameKeyEventFactory = GameKeyEventFactory.getInstance()
        if this.getUnitWaypointBehavior().needToMove():
            this.rtsLayer2LogHelper.steeringUp(this)
            if this.showMoreCaptionStates and (not this.captionAnimationHelper.isShowing()):
                this.captionAnimationHelper.update(UnitLayer.MOVE, this.basicColorFactory.GREEN)
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.UP))
            discard
        else:
            this.captionAnimationHelper.update(CommonPhoneStrings.getInstance().FIRE, this.basicColorFactory.RED)
            this.rtsLayer2LogHelper.steeringFireOrStop(this)
            this.allStop()
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.KEY_NUM0))
            TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent())

method move*(this: UnitLayer) =
        try:
            let velocityProperties: VelocityProperties = this.getVehicleProperties().getVelocityProperties()
            let velocityXScaled: int64 = int64(velocityProperties.getVelocityXBasicDecimalP().getScaled())
            let velocityYScaled: int64 = int64(velocityProperties.getVelocityYBasicDecimalP().getScaled())
            this.getUnitWaypointBehavior().move()
            if velocityXScaled != 0'i64 or velocityYScaled != 0'i64:
                this.getUnitWaypointBehavior().setMoving(true)
                let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.allBinaryGameLayerManagerP))
                let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                this.layerPartialCellPositionsUtil.getAllDXY(geographicMapInterface, this, jToInt32(velocityXScaled), jToInt32(velocityYScaled), UnitLayer.getPartialpositionlist())
                let cellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(DropCellPositionHistory.getInstance().getCellPositionWithDrop(UnitLayer.getPartialpositionlist())))
                if (jSame(cellPosition, this.cellPositionFactory.NONE)):
                    let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                    let tiledLayerUtil: TiledLayerUtil = TiledLayerUtil.getInstance()
                    var x: int32 = this.x +% jToInt32(velocityXScaled)
                    var y: int32 = this.y +% jToInt32(velocityYScaled)
                    x = tiledLayerUtil.keepOnMapX(tiledLayer, x, this.getWidth())
                    y = tiledLayerUtil.keepOnMapY(tiledLayer, y, this.getHeight())
                    this.setPosition(x, y, this.z)
                    discard
                else:
                    let allbinaryLayer: AllBinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(cellPosition)
                    this.getUnitWaypointBehavior().setMovingFromStopped(false)
                    this.getUnitWaypointBehavior().addBuildingChase(allbinaryLayer, cellPosition)
            if this.getUnitWaypointBehavior().isMoving():
                TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent())
                discard
            else:
                this.getUnitWaypointBehavior().setMovingFromStopped(false)
            if this.getUnitWaypointBehavior().isMovingFromStopped() and this.isVisible():
                SecondaryPlayerQueueFactory.getInstance().add(this.moveSoundInterface)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "move", e)

method allStop*(this: UnitLayer) =
        let velocityProperties: VelocityProperties = this.getVehicleProperties().getVelocityProperties()
        velocityProperties.getVelocityXBasicDecimalP().setint(0)
        velocityProperties.getVelocityYBasicDecimalP().setint(0)

method paint*(this: UnitLayer, graphics: Graphics) =
        if this.isVisible():
            jSuperStatement(procCall(AdvancedRTSGameLayer(this).paint(graphics)))
            let viewPosition: ViewPositionBase = this.getViewPosition()
            var viewX: int32 = viewPosition.getX()
            var viewY: int32 = viewPosition.getY()
            this.decalAnimation.paintXY(graphics, viewX, viewY)
            this.rangeAnimation.paintXY(graphics, viewX, viewY)
            this.sensorRangeAnimation.paintXY(graphics, viewX, viewY)
            this.damageFloatersPaintableInterface.paint(graphics)
            this.healthBar.paint(graphics)
            this.captionAnimationHelper.paintXY(graphics, viewX, viewY)
            this.pathAnimation.paintXY(graphics, viewX, viewY)
            this.resourceAnimation.paintXY(graphics, viewX, viewY)

method onBuildingEvent*(this: UnitLayer, event: RTSLayerEvent) =
        var buildingLayer: BuildingLayer = BuildingLayer(JObject(event.getRtsLayer()))
        this.getUnitWaypointBehavior().moveAwayFromBuilding(buildingLayer)

method getVehicleProperties*(this: UnitLayer): VehicleProperties {.base, discardable.} =
        return this.vehicleProperties

method damage*(this: UnitLayer, damage: int32, damageType: int32) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).damage(damage, damageType)))
        this.damageFloaters.add(damage)
        if damage > 0:
            this.getHealthInterface().damage(damage)

method getDamage*(this: UnitLayer, damageType: int32): int32 {.discardable.} =
        return 0

method setDestroyed*(this: UnitLayer, destroyed: bool) =
        this.logUtil.putF(this.commonStrings.START, this, "setDestroyed")
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).setDestroyed(destroyed)))
        if this.isDestroyed():
            WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).removeListener(this.getUnitWaypointBehavior())
            TrackingEventHandler.getInstance().removeListener(this)
            BuildingEventHandler.getInstance().removeListener(this)
            if (not this.getHealthInterface().isAlive()):
                let damage: int32 = this.getHealthInterface().getMaxHealth()
                if damage > 10:
                    SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance())
                    if damage < 100:
                        this.shakeListener.onSmallShakeEvent()
                        this.vibration.vibrate(this.duration, 0, 0)
                        discard
                    elif damage < 1000:
                        this.shakeListener.onMediumShakeEvent()
                        this.vibration.vibrate(this.duration *% 2, 0, 0)
                        discard
                    elif damage < 3000:
                        this.shakeListener.onLargeShakeEvent()
                        this.vibration.vibrate(this.duration *% 4, 0, 0)

method getLoad*(this: UnitLayer): int32 {.base, discardable.} =
        return this.resourceLoad

method clearResourceAnimation*(this: UnitLayer) {.base.} =
        this.resourceAnimation = IndexedAnimation(JObject(NullIndexedAnimationFactory.getFactoryInstance().getInstance(0)))

method setLoad*(this: UnitLayer, resource: int32) =
        if resource > 0:
            this.resourceAnimation = this.initResourceAnimation
            discard
        else:
            this.clearResourceAnimation()
        this.resourceLoad = resource

method addLoad*(this: UnitLayer, resource: int32) {.base.} =
        this.resourceLoad = this.resourceLoad +% resource

method handleCost*(this: UnitLayer, ownerLayer: PathFindingLayerInterface) =
        if this.getLoad() > 0:
            this.CAPITAL_EVENT.setValue(this.getLoad())
            CapitalEventHandlerFactory.getInstance(ownerLayer.getGroupInterface()[0]).fireEvent(this.CAPITAL_EVENT)
            this.setLoad(0)

method createHudPaintable*(this: UnitLayer): SelectionHudPaintable {.discardable.} =
        let rtsLayerHudPaintable: RTSLayerHudPaintable = RTSLayerHudPaintable.getInstance()
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable.setRtsLayer(this)
        return rtsLayerHudPaintable

method getHudPaintable*(this: UnitLayer): SelectionHudPaintable {.discardable.} =
        let rtsLayerHudPaintable: RTSLayerHudPaintable = RTSLayerHudPaintable.getInstance()
        return rtsLayerHudPaintable

method getType*(this: UnitLayer): int32 {.discardable.} =
        return 1

proc getStaticType*(t: typedesc[UnitLayer]): int32 {.discardable.} =
        return 1

method getUnitWaypointBehavior*(this: UnitLayer): UnitWaypointBehavior {.base, discardable.} =
        return UnitWaypointBehavior(JObject(this.getWaypointBehavior()))

method getTrackingEvent*(this: UnitLayer): TrackingEvent {.discardable.} =
        return this.trackingEvent

method getCaptionAnimationHelper*(this: UnitLayer): CaptionAnimationHelperBase {.discardable.} =
        return this.captionAnimationHelper

method isSelfUpgradeable*(this: UnitLayer): bool {.discardable.} =
        return false

method getMaxResourceLoad*(this: UnitLayer): int16 {.base, discardable.} =
        return this.maxResourceLoad

proc getPartialpositionlist*(t: typedesc[UnitLayer]): BasicArrayList {.discardable.} =
        return UnitLayer.partialPositionList

when defined(jStaticCheck):
    proc jStaticCheckUnitLayer() {.used.} =
        discard UnitLayer.getStaticType()
        discard UnitLayer.getPartialpositionlist()
        discard UnitLayer.partialPositionList


when defined(jClinits):
    proc jclinitUnitLayer*() =
        discard UnitLayer.partialPositionList


when declared(newUnitLayerHook25):
    newUnitLayerHook25 = proc (remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, vehicleProperties: VehicleProperties, healthInterface: Health, maxResourceLoad: int32, moveSoundInterface: Sound, waypointLayerInterfaceFactoryInterface: LayerInterfaceFactoryInterface, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, direction: Direction, x: int32, y: int32, z: int32, viewPosition: ViewPositionBase): AdvancedRTSGameLayer = newUnitLayer(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition)

