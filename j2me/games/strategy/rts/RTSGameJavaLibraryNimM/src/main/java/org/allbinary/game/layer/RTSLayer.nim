#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule
import org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer as MultiPlayerGameLayerModule
export MultiPlayerGameLayerModule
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
import org/allbinary/game/health/Health as HealthModule
export HealthModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/input/GameInputInterface as GameInputInterfaceModule
export GameInputInterfaceModule
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule
import org/allbinary/game/input/GameKeyEventSourceInterface as GameKeyEventSourceInterfaceModule
export GameKeyEventSourceInterfaceModule
import org/allbinary/game/layer/waypoint/Waypoint2LogHelper as Waypoint2LogHelperModule
export Waypoint2LogHelperModule
import org/allbinary/game/layer/waypoint/WaypointLogHelper as WaypointLogHelperModule
export WaypointLogHelperModule
import org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper as WaypointRunnableLogHelperModule
export WaypointRunnableLogHelperModule
import org/allbinary/game/tick/TickableInterface as TickableInterfaceModule
export TickableInterfaceModule
import org/allbinary/game/tracking/TrackingEvent as TrackingEventModule
export TrackingEventModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/game/multiplayer/layer/RemoteInfo as RemoteInfoModule
export RemoteInfoModule
import org/allbinary/math/LayerDistanceUtil as LayerDistanceUtilModule
export LayerDistanceUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule
import org/allbinary/game/layer/RTSInterface as RTSInterfaceModule
export RTSInterfaceModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/RTSLayer2LogHelper as RTSLayer2LogHelperModule
export RTSLayer2LogHelperModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/RTSLayerUtil as RTSLayerUtilModule
export RTSLayerUtilModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule

type
    RTSLayer* = ref object of MultiPlayerGameLayer
        debug*: bool
        showMoreCaptionStates*: bool
        inputProcessorArray*: JArray[GameInputProcessor]
        rtsLayer2LogHelper*: RTSLayer2LogHelper
        waypointLogHelperP*: WaypointLogHelper
        waypoint2LogHelperP*: Waypoint2LogHelper
        waypointRunnableLogHelperP*: WaypointRunnableLogHelper
        rtsFormInput*: RTSFormInput
        verticleBuildAnimationInterface*: IndexedAnimation
        rangeAnimation*: Animation
        initRangeAnimation*: Animation
        sensorRangeAnimation*: Animation
        initSensorRangeAnimation*: Animation
        baseAnimationInterface*: Animation
        buildFrameTimeHelper*: TimeDelayHelper
        buildAnimationInterface*: Animation
        animationInterface*: Animation
        initAnimationInterface*: IndexedAnimation
        indexedButShouldBeRotationAnimationInterface*: IndexedAnimation
        emptyAnimationInterface*: IndexedAnimation
        destroyAnimationInterface*: IndexedAnimation
        fireTimeHelper*: TimeDelayHelper
        rootName*: string
        hashtable*: ABHashtable
        BUILD_VALUE*: int32
        geographicMapCellPositionAreaBase*: GeographicMapCellPositionAreaBase
        healthInterface*: Health
        level*: int32
        maxLevel*: int32
        hackVerticleBuild*: int32
        slightAngle*: int32
        percentCompleteP*: int32
        destroyed*: bool
        selected*: bool
        rtsLayerUtil*: RTSLayerUtil
        layerDistanceUtil*: LayerDistanceUtil

converter jAsTickableInterface*(value: RTSLayer): TickableInterface = cast[TickableInterface](value)
converter jAsNamedInterface*(value: RTSLayer): NamedInterface = cast[NamedInterface](value)
converter jAsGameInputInterface*(value: RTSLayer): GameInputInterface = cast[GameInputInterface](value)
converter jAsGameKeyEventSourceInterface*(value: RTSLayer): GameKeyEventSourceInterface = cast[GameKeyEventSourceInterface](value)
converter jAsRTSInterface*(value: RTSLayer): RTSInterface = cast[RTSInterface](value)
converter jAsPathFindingLayerInterface*(value: RTSLayer): PathFindingLayerInterface = cast[PathFindingLayerInterface](value)
converter jAsWaypointLayerInterface*(value: RTSLayer): WaypointLayerInterface = cast[WaypointLayerInterface](value)
converter jAsGroupInterfaceCompositeInterface*(value: RTSLayer): GroupInterfaceCompositeInterface = cast[GroupInterfaceCompositeInterface](value)
converter jAsDestroyableInterface*(value: RTSLayer): DestroyableInterface = cast[DestroyableInterface](value)
proc newRTSLayer*(remoteInfo: RemoteInfo, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase): RTSLayer
proc initRTSLayer*(this: RTSLayer, remoteInfo: RemoteInfo, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase)
proc createSimulatedInstance*(t: typedesc[RTSLayer], remoteInfo: RemoteInfo): RTSLayer {.discardable.}
method setAllBinaryGameLayerManager*(this: RTSLayer, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method updateWaypointBehavior*(this: RTSLayer, geographicMapInterface: BasicGeographicMap) {.base.}
method construct*(this: RTSLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) {.base.}
method select*(this: RTSLayer) {.base.}
method deselect*(this: RTSLayer) {.base.}
method setSelected*(this: RTSLayer, selected: bool) {.base.}
method isSelected*(this: RTSLayer): bool {.discardable.}
method getPercentComplete*(this: RTSLayer): int32 {.discardable.}
method getScrollSelectionForm*(this: RTSLayer): ScrollSelectionForm {.base, discardable.}
method initInputProcessors*(this: RTSLayer)
method processBuiltTick*(this: RTSLayer, allBinaryLayerManager: AllBinaryLayerManager) {.base.}
method processTick*(this: RTSLayer, allBinaryLayerManager: AllBinaryLayerManager)
method processInput*(this: RTSLayer, layerManager: AllBinaryLayerManager)
method reload*(this: RTSLayer) {.base.}
method onMovement*(this: RTSLayer, trackingEvent: TrackingEvent) {.base.}
method onMovementFound*(this: RTSLayer, trackingEvent: TrackingEvent) {.base.}
method paint*(this: RTSLayer, graphics: Graphics)
method damage*(this: RTSLayer, damage: int32, damageType: int32)
method getSourceId*(this: RTSLayer): int32 {.discardable.}
method downgrade*(this: RTSLayer)
method upgrade*(this: RTSLayer)
method isCompleted*(this: RTSLayer): bool {.discardable.}
method build*(this: RTSLayer) {.base.}
method isSelfUpgradeable*(this: RTSLayer): bool {.discardable.}
method getCost*(this: RTSLayer): int32 {.discardable.}
method getDowngradeCost*(this: RTSLayer): int32 {.discardable.}
method getUpgradeCost*(this: RTSLayer): int32 {.discardable.}
method isUpgradeable*(this: RTSLayer): bool {.discardable.}
method isDowngradeable*(this: RTSLayer): bool {.discardable.}
method getLevel*(this: RTSLayer): int32 {.discardable.}
method setLevel*(this: RTSLayer, level: int32) {.base.}
method getVerticleBuildAnimationInterface*(this: RTSLayer): Animation {.base, discardable.}
method getAnimationInterface*(this: RTSLayer): Animation {.base, discardable.}
method setAnimationInterface*(this: RTSLayer, animationInterface: Animation) {.base.}
method setTarget*(this: RTSLayer, targetGameLayer: PathFindingLayerInterface)
method createHudPaintable*(this: RTSLayer): SelectionHudPaintable {.base, discardable.}
method getHudPaintable*(this: RTSLayer): SelectionHudPaintable {.discardable.}
method getMaxLevel*(this: RTSLayer): int32 {.discardable.}
method setMaxLevel*(this: RTSLayer, maxLevel: int32) {.base.}
method getHealthInterface*(this: RTSLayer): Health {.base, discardable.}
method setHealthInterface*(this: RTSLayer, healthInterface: Health) {.base.}
method getRTSFormInput*(this: RTSLayer): RTSFormInput {.base, discardable.}
method isDestroyed*(this: RTSLayer): bool {.discardable.}
method setDestroyed*(this: RTSLayer, destroyed: bool) {.base.}
method getEndGeographicMapCellPositionList*(this: RTSLayer): BasicArrayList {.discardable.}
method getGeographicMapCellPositionArea*(this: RTSLayer): GeographicMapCellPositionAreaBase {.discardable.}
method shouldHandleStartSameAsEnd*(this: RTSLayer): bool {.discardable.}
method handleCost*(this: RTSLayer, ownerLayer: PathFindingLayerInterface)
method getWaypointBehavior*(this: RTSLayer): WaypointBehaviorBase {.discardable.}
method getParentLayer*(this: RTSLayer): PathFindingLayerInterface {.discardable.}
method getRTSLayer2LogHelper*(this: RTSLayer): RTSLayer2LogHelper {.discardable.}
method getWaypointLogHelper*(this: RTSLayer): WaypointLogHelper {.discardable.}
method getWaypoint2LogHelper*(this: RTSLayer): Waypoint2LogHelper {.discardable.}
method getWaypointRunnableLogHelper*(this: RTSLayer): WaypointRunnableLogHelper {.discardable.}
method shouldAddWaypointFromBuilding*(this: RTSLayer): bool {.discardable.}
method getCaptionAnimationHelper*(this: RTSLayer): CaptionAnimationHelperBase {.discardable.}
method isShowMoreCaptionStates*(this: RTSLayer): bool {.discardable.}
method init*(this: RTSLayer, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPositionBasicArrayList: BasicArrayList)
method getCurrentGeographicMapCellPosition*(this: RTSLayer): GeographicMapCellPosition {.discardable.}
method getTopLeftGeographicMapCellPosition*(this: RTSLayer): GeographicMapCellPosition {.discardable.}
method getMoveOutOfBuildAreaPath*(this: RTSLayer, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.}
method setClosestGeographicMapCellHistory*(this: RTSLayer, pathsList: BasicArrayList)
method teleportTo*(this: RTSLayer, geographicMapCellPosition: GeographicMapCellPosition)
method setLoad*(this: RTSLayer, resource: int32)
method getSurroundingGeographicMapCellPositionList*(this: RTSLayer): BasicArrayList {.discardable.}
method trackTo*(this: RTSLayer, reason: string)
method trackToDXY*(this: RTSLayer, dx: int32, dy: int32)
method isWaypointListEmptyOrOnlyTargets*(this: RTSLayer): bool {.discardable.}
method getTrackingEvent*(this: RTSLayer): TrackingEvent {.discardable.}
method buildingChase*(this: RTSLayer, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.discardable.}
method allStop*(this: RTSLayer)
proc getMinStaticType*(t: typedesc[RTSLayer]): int32 {.discardable.}
proc getMaxStaticType*(t: typedesc[RTSLayer]): int32 {.discardable.}
proc isRTSLayer*(t: typedesc[RTSLayer], layerInterface: AllBinaryLayer): bool {.discardable.}
method implmentsTickableInterface*(this: RTSLayer): bool {.discardable.}
method implmentsGameInputInterface*(this: RTSLayer): bool {.discardable.}
method getRootName*(this: RTSLayer): string {.base, discardable.}
method getRotationAnimationInterface*(this: RTSLayer): RotationAnimation {.base, discardable.}
method setFrame*(this: RTSLayer, index: int32) {.base.}
method setRotationAnimationInterface*(this: RTSLayer, rotationAnimationInterface: RotationAnimation) {.base.}

var RTSLayer_idValue: int32
var RTSLayer_idSet = false
var RTSLayer_idFailed = false
proc id*(t: typedesc[RTSLayer]): int32 =
    if not RTSLayer_idSet:
        RTSLayer_idSet = true
        try:
            RTSLayer_idValue = 0
        except JException:
            RTSLayer_idFailed = true
            raise
    elif RTSLayer_idFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayer")
    RTSLayer_idValue

var RTSLayer_MAIN_INDEXValue: int32
var RTSLayer_MAIN_INDEXSet = false
var RTSLayer_MAIN_INDEXFailed = false
proc MAIN_INDEX*(t: typedesc[RTSLayer]): int32 =
    if not RTSLayer_MAIN_INDEXSet:
        RTSLayer_MAIN_INDEXSet = true
        try:
            RTSLayer_MAIN_INDEXValue = 0
        except JException:
            RTSLayer_MAIN_INDEXFailed = true
            raise
    elif RTSLayer_MAIN_INDEXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayer")
    RTSLayer_MAIN_INDEXValue

var RTSLayer_SECONDARY_INDEXValue: int32
var RTSLayer_SECONDARY_INDEXSet = false
var RTSLayer_SECONDARY_INDEXFailed = false
proc SECONDARY_INDEX*(t: typedesc[RTSLayer]): int32 =
    if not RTSLayer_SECONDARY_INDEXSet:
        RTSLayer_SECONDARY_INDEXSet = true
        try:
            RTSLayer_SECONDARY_INDEXValue = 1
        except JException:
            RTSLayer_SECONDARY_INDEXFailed = true
            raise
    elif RTSLayer_SECONDARY_INDEXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayer")
    RTSLayer_SECONDARY_INDEXValue

import org/allbinary/animation/NullAnimationFactory as NullAnimationFactoryModule
export NullAnimationFactoryModule
import org/allbinary/animation/NullIndexedAnimationFactory as NullIndexedAnimationFactoryModule
export NullIndexedAnimationFactoryModule
import org/allbinary/game/combat/destroy/DestroyedLayerProcessor as DestroyedLayerProcessorModule
export DestroyedLayerProcessorModule
import org/allbinary/game/identification/GroupFactory as GroupFactoryModule
export GroupFactoryModule
import org/allbinary/game/input/GameInputProcessorUtil as GameInputProcessorUtilModule
export GameInputProcessorUtilModule
import org/allbinary/game/input/InputFactory as InputFactoryModule
export InputFactoryModule
import org/allbinary/game/input/form/NullRTSFormInputFactory as NullRTSFormInputFactoryModule
export NullRTSFormInputFactoryModule
import org/allbinary/game/view/TileLayerPositionIntoViewPosition as TileLayerPositionIntoViewPositionModule
export TileLayerPositionIntoViewPositionModule
import org/allbinary/graphics/RectangleFactory as RectangleFactoryModule
export RectangleFactoryModule
import org/allbinary/view/event/ViewPositionEventHandler as ViewPositionEventHandlerModule
export ViewPositionEventHandlerModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/game/layer/GeographicMapCellPositionArea as GeographicMapCellPositionAreaModule
export GeographicMapCellPositionAreaModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule


# Java field initializers run after the base initializer
proc initFieldsRTSLayer(this: RTSLayer) =
    this.debug = true
    this.showMoreCaptionStates = this.debug
    this.inputProcessorArray = newJArray[GameInputProcessor](InputFactory.getInstance().MAX, default(GameInputProcessor))
    this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance()
    this.waypointLogHelperP = WaypointLogHelper.getInstance()
    this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance()
    this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance()
    
    
    
    
    
    
    
    this.buildFrameTimeHelper = newTimeDelayHelper(50)
    
    
    
    
    
    
    this.fireTimeHelper = newTimeDelayHelper(700)
    
    this.hashtable = StdUtil.getInstance().createHashtable()
    this.BUILD_VALUE = 63
    
    this.healthInterface = Health.NULL_HEALTH
    this.level = 1
    this.maxLevel = 1
    this.hackVerticleBuild = this.BUILD_VALUE
    this.slightAngle = 0
    this.percentCompleteP = 0
    this.destroyed = false
    this.selected = false
    this.rtsLayerUtil = RTSLayerUtil.getInstance()
    this.layerDistanceUtil = LayerDistanceUtil.getInstance()
    discard

proc createSimulatedInstance*(t: typedesc[RTSLayer], remoteInfo: RemoteInfo): RTSLayer {.discardable.} =
        let nullAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
        let nullIndexedAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
        return newRTSLayer(RemoteInfo.REMOTE_INFOStatic, GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, newTileLayerPositionIntoViewPosition())

proc initRTSLayer*(this: RTSLayer, remoteInfo: RemoteInfo, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase) =
        initMultiPlayerGameLayer(this, remoteInfo, groupInterface, name, rectangle, viewPosition)
        this.initFieldsRTSLayer()
        this.initInputProcessors()
        this.rootName = rootName
        this.healthInterface = healthInterface
        this.rtsFormInput = rtsFormInput
        this.setPosition(x, y, this.z)
        this.verticleBuildAnimationInterface = IndexedAnimation(JObject(verticleBuildAnimationInterfaceFactoryInterface.getInstance(0)))
        this.buildAnimationInterface = buildAnimationInterfaceFactoryInterface.getInstance(0)
        this.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance(0)
        this.emptyAnimationInterface = IndexedAnimation(JObject(emptyAnimationInterfaceFactoryInterface.getInstance(0)))
        this.indexedButShouldBeRotationAnimationInterface = IndexedAnimation(JObject(animationInterfaceFactoryInterface.getInstance(0)))
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface
        this.destroyAnimationInterface = IndexedAnimation(JObject(proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation(this.indexedButShouldBeRotationAnimationInterface)))
        let animation: Animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
        this.rangeAnimation = animation
        this.initRangeAnimation = animation
        this.sensorRangeAnimation = animation
        this.initSensorRangeAnimation = animation
        this.animationInterface = this.initAnimationInterface
        this.geographicMapCellPositionAreaBase = newGeographicMapCellPositionArea(this)

proc newRTSLayer*(remoteInfo: RemoteInfo, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase): RTSLayer =
    result = jnewNamed(RTSLayer(), "org.allbinary.game.layer.RTSLayer")
    initRTSLayer(result, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)

method setAllBinaryGameLayerManager*(this: RTSLayer, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(MultiPlayerGameLayer(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.allBinaryGameLayerManagerP))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        let viewPosition2: TileLayerPositionIntoViewPosition = TileLayerPositionIntoViewPosition(JObject(this.getViewPosition()))
        viewPosition2.setTiledLayer(tiledLayer)
        this.updateWaypointBehavior(geographicMapInterface)

method updateWaypointBehavior*(this: RTSLayer, geographicMapInterface: BasicGeographicMap) {.base.} =
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface)

method construct*(this: RTSLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) {.base.} =
        ViewPositionEventHandler.getInstance().addListener(AllBinaryLayer(JObject(this)))
        this.animationInterface = this.buildAnimationInterface
        this.hackVerticleBuild = 0

method select*(this: RTSLayer) {.base.} =
        this.rangeAnimation = this.initRangeAnimation
        this.sensorRangeAnimation = this.initSensorRangeAnimation
        this.setSelected(true)

method deselect*(this: RTSLayer) {.base.} =
        let animation: Animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
        this.rangeAnimation = animation
        this.sensorRangeAnimation = animation
        this.setSelected(false)

method setSelected*(this: RTSLayer, selected: bool) {.base.} =
        this.selected = selected

method isSelected*(this: RTSLayer): bool {.discardable.} =
        return this.selected

method getPercentComplete*(this: RTSLayer): int32 {.discardable.} =
        return this.percentCompleteP

method getScrollSelectionForm*(this: RTSLayer): ScrollSelectionForm {.base, discardable.} =
        return ScrollSelectionForm.getNullScrollSelectionForm()

method initInputProcessors*(this: RTSLayer) =
        GameInputProcessorUtil.init(this.inputProcessorArray)

method processBuiltTick*(this: RTSLayer, allBinaryLayerManager: AllBinaryLayerManager) {.base.} =
        this.animationInterface = this.indexedButShouldBeRotationAnimationInterface

method processTick*(this: RTSLayer, allBinaryLayerManager: AllBinaryLayerManager) =
        try:
            if this.isCompleted():
                this.processBuiltTick(allBinaryLayerManager)
                discard
            else:
                this.build()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e)

method processInput*(this: RTSLayer, layerManager: AllBinaryLayerManager) =
        discard

method reload*(this: RTSLayer) {.base.} =
        discard

method onMovement*(this: RTSLayer, trackingEvent: TrackingEvent) {.base.} =
        discard

method onMovementFound*(this: RTSLayer, trackingEvent: TrackingEvent) {.base.} =
        discard

method paint*(this: RTSLayer, graphics: Graphics) =
        jSuperStatement(procCall(MultiPlayerGameLayer(this).paintFirst(graphics)))
        let viewPosition: ViewPositionBase = this.getViewPosition()
        let viewX: int32 = viewPosition.getX()
        let viewY: int32 = viewPosition.getY()
        this.getAnimationInterface().paintXY(graphics, viewX, viewY)

method damage*(this: RTSLayer, damage: int32, damageType: int32) =
        discard

method getSourceId*(this: RTSLayer): int32 {.discardable.} =
        return RTSLayer.id

method downgrade*(this: RTSLayer) =
        this.rtsLayerUtil.downgrade(this)

method upgrade*(this: RTSLayer) =
        this.rtsLayerUtil.upgrade(this)

method isCompleted*(this: RTSLayer): bool {.discardable.} =
        if this.hackVerticleBuild < this.BUILD_VALUE:
            return false
        else:
            return true

method build*(this: RTSLayer) {.base.} =
        if this.buildFrameTimeHelper.isTimeTNT():
            this.animationInterface = this.buildAnimationInterface
            this.verticleBuildAnimationInterface.nextFrame()
            this.hackVerticleBuild = this.hackVerticleBuild +% 1
        this.percentCompleteP = 100 *% this.hackVerticleBuild div this.BUILD_VALUE
        this.getHudPaintable().updateInfo()

method isSelfUpgradeable*(this: RTSLayer): bool {.discardable.} =
        return true

method getCost*(this: RTSLayer): int32 {.discardable.} =
        return this.rtsLayerUtil.getCost(this)

method getDowngradeCost*(this: RTSLayer): int32 {.discardable.} =
        return this.rtsLayerUtil.getDowngradeCost(this)

method getUpgradeCost*(this: RTSLayer): int32 {.discardable.} =
        return this.rtsLayerUtil.getUpgradeCost(this)

method isUpgradeable*(this: RTSLayer): bool {.discardable.} =
        if this.getLevel() < this.getMaxLevel():
            return true
        else:
            return false

method isDowngradeable*(this: RTSLayer): bool {.discardable.} =
        if this.getLevel() > 1:
            return true
        else:
            return false

method getLevel*(this: RTSLayer): int32 {.discardable.} =
        return this.level

method setLevel*(this: RTSLayer, level: int32) {.base.} =
        this.level = level

method getVerticleBuildAnimationInterface*(this: RTSLayer): Animation {.base, discardable.} =
        return this.verticleBuildAnimationInterface

method getAnimationInterface*(this: RTSLayer): Animation {.base, discardable.} =
        return this.animationInterface

method setAnimationInterface*(this: RTSLayer, animationInterface: Animation) {.base.} =
        this.animationInterface = animationInterface

method setTarget*(this: RTSLayer, targetGameLayer: PathFindingLayerInterface) =
        let anotherTargetDistance: int32 = this.layerDistanceUtil.getDistance(AllBinaryLayer(JObject(this)), AllBinaryLayer(JObject(targetGameLayer)))
        let waypointBehaviorBase: WaypointBehaviorBase = this.getWaypointBehavior()
        waypointBehaviorBase.setTargetWithDistance(PathFindingLayerInterface(JObject(targetGameLayer)), anotherTargetDistance)

method createHudPaintable*(this: RTSLayer): SelectionHudPaintable {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getHudPaintable*(this: RTSLayer): SelectionHudPaintable {.discardable.} =
        raise newJException("RuntimeException", "")

method getMaxLevel*(this: RTSLayer): int32 {.discardable.} =
        return this.maxLevel

method setMaxLevel*(this: RTSLayer, maxLevel: int32) {.base.} =
        this.maxLevel = maxLevel

method getHealthInterface*(this: RTSLayer): Health {.base, discardable.} =
        return this.healthInterface

method setHealthInterface*(this: RTSLayer, healthInterface: Health) {.base.} =
        this.healthInterface = healthInterface

method getRTSFormInput*(this: RTSLayer): RTSFormInput {.base, discardable.} =
        return this.rtsFormInput

method isDestroyed*(this: RTSLayer): bool {.discardable.} =
        return this.destroyed

method setDestroyed*(this: RTSLayer, destroyed: bool) {.base.} =
        this.destroyed = destroyed
        if this.isDestroyed():
            DestroyedLayerProcessor.getInstance().add(this)
            ViewPositionEventHandler.getInstance().removeListener(this)

method getEndGeographicMapCellPositionList*(this: RTSLayer): BasicArrayList {.discardable.} =
        return this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()

method getGeographicMapCellPositionArea*(this: RTSLayer): GeographicMapCellPositionAreaBase {.discardable.} =
        return this.geographicMapCellPositionAreaBase

method shouldHandleStartSameAsEnd*(this: RTSLayer): bool {.discardable.} =
        return true

method handleCost*(this: RTSLayer, ownerLayer: PathFindingLayerInterface) =
        discard

method getWaypointBehavior*(this: RTSLayer): WaypointBehaviorBase {.discardable.} =
        raise newJException("RuntimeException", "")

method getParentLayer*(this: RTSLayer): PathFindingLayerInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getRTSLayer2LogHelper*(this: RTSLayer): RTSLayer2LogHelper {.discardable.} =
        return this.rtsLayer2LogHelper

method getWaypointLogHelper*(this: RTSLayer): WaypointLogHelper {.discardable.} =
        return this.waypointLogHelperP

method getWaypoint2LogHelper*(this: RTSLayer): Waypoint2LogHelper {.discardable.} =
        return this.waypoint2LogHelperP

method getWaypointRunnableLogHelper*(this: RTSLayer): WaypointRunnableLogHelper {.discardable.} =
        return this.waypointRunnableLogHelperP

method shouldAddWaypointFromBuilding*(this: RTSLayer): bool {.discardable.} =
        return false

method getCaptionAnimationHelper*(this: RTSLayer): CaptionAnimationHelperBase {.discardable.} =
        raise newJException("RuntimeException", "")

method isShowMoreCaptionStates*(this: RTSLayer): bool {.discardable.} =
        return this.showMoreCaptionStates

method init*(this: RTSLayer, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPositionBasicArrayList: BasicArrayList) =
        discard

method getCurrentGeographicMapCellPosition*(this: RTSLayer): GeographicMapCellPosition {.discardable.} =
        raise newJException("RuntimeException", "")

method getTopLeftGeographicMapCellPosition*(this: RTSLayer): GeographicMapCellPosition {.discardable.} =
        raise newJException("RuntimeException", "")

method getMoveOutOfBuildAreaPath*(this: RTSLayer, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method setClosestGeographicMapCellHistory*(this: RTSLayer, pathsList: BasicArrayList) =
        discard

method teleportTo*(this: RTSLayer, geographicMapCellPosition: GeographicMapCellPosition) =
        discard

method setLoad*(this: RTSLayer, resource: int32) =
        discard

method getSurroundingGeographicMapCellPositionList*(this: RTSLayer): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method trackTo*(this: RTSLayer, reason: string) =
        discard

method trackToDXY*(this: RTSLayer, dx: int32, dy: int32) =
        discard

method isWaypointListEmptyOrOnlyTargets*(this: RTSLayer): bool {.discardable.} =
        return false

method getTrackingEvent*(this: RTSLayer): TrackingEvent {.discardable.} =
        raise newJException("RuntimeException", "")

method buildingChase*(this: RTSLayer, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.discardable.} =
        return false

method allStop*(this: RTSLayer) =
        discard

proc getMinStaticType*(t: typedesc[RTSLayer]): int32 {.discardable.} =
        return 1

proc getMaxStaticType*(t: typedesc[RTSLayer]): int32 {.discardable.} =
        return 4

proc isRTSLayer*(t: typedesc[RTSLayer], layerInterface: AllBinaryLayer): bool {.discardable.} =
        if layerInterface.getType() >= RTSLayer.getMinStaticType() and layerInterface.getType() <= RTSLayer.getMaxStaticType():
            return true
        return false

method implmentsTickableInterface*(this: RTSLayer): bool {.discardable.} =
        return true

method implmentsGameInputInterface*(this: RTSLayer): bool {.discardable.} =
        return true

method getRootName*(this: RTSLayer): string {.base, discardable.} =
        return this.rootName

method getRotationAnimationInterface*(this: RTSLayer): RotationAnimation {.base, discardable.} =
        return RotationAnimation(JObject(this.indexedButShouldBeRotationAnimationInterface))

method setFrame*(this: RTSLayer, index: int32) {.base.} =
        this.getRotationAnimationInterface().setFrame(index)

method setRotationAnimationInterface*(this: RTSLayer, rotationAnimationInterface: RotationAnimation) {.base.} =
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface

when defined(jStaticCheck):
    proc jStaticCheckRTSLayer() {.used.} =
        discard RTSLayer.createSimulatedInstance(default(RemoteInfo))
        discard RTSLayer.getMinStaticType()
        discard RTSLayer.getMaxStaticType()
        discard RTSLayer.isRTSLayer(default(AllBinaryLayer))


when declared(newRTSLayerHook16):
    newRTSLayerHook16 = proc (remoteInfo: RemoteInfo, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase): MultiPlayerGameLayer = newRTSLayer(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)

