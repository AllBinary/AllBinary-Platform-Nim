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
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/WaypointPathRunnableBase as WaypointPathRunnableBaseModule
export WaypointPathRunnableBaseModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/math/LayerDistanceUtil as LayerDistanceUtilModule
export LayerDistanceUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/thread/ThreadPool as ThreadPoolModule
export ThreadPoolModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/game/layer/unit/BuildingSteeringVisitor as BuildingSteeringVisitorModule
export BuildingSteeringVisitorModule
import org/allbinary/game/layer/unit/UnitWaypointBehavior as UnitWaypointBehaviorModule
export UnitWaypointBehaviorModule
import org/allbinary/game/layer/unit/UnitWaypointStrings as UnitWaypointStringsModule
export UnitWaypointStringsModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule

type
    UnitWaypointBehavior2* = ref object of UnitWaypointBehavior
        logUtil*: LogUtil
        unitWaypointStringsOfUnitWaypointBehavior2*: UnitWaypointStrings
        basicColorFactory*: BasicColorFactory
        layerDistanceUtil*: LayerDistanceUtil
        pathFindingThreadPool*: ThreadPool
        progressTimeDelayHelper*: TimeDelayHelper
        wanderPathsList*: BasicArrayList
        waypointPathRunnable*: WaypointPathRunnableBase
        sensorRange*: int32
        closeRange*: int32
        nextUnvisitedPathGeographicMapCellPosition*: GeographicMapCellPosition
        afterNextUnvisitedPathGeographicMapCellPosition*: GeographicMapCellPosition
        waitingOnTargetPath*: bool
        waitingOnWaypointPath*: bool
        targetWithoutCachedPathLayerInterface*: CollidableDestroyableDamageableLayer
        buildingSteeringVisitor*: BuildingSteeringVisitor

proc newUnitWaypointBehavior2*(ownerAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: AdvancedRTSGameLayer): UnitWaypointBehavior2
proc initUnitWaypointBehavior2*(this: UnitWaypointBehavior2, ownerAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: AdvancedRTSGameLayer)
method initRange*(this: UnitWaypointBehavior2, weaponRange: int32)
method getNextUnvisitedPathGeographicMapCellPosition*(this: UnitWaypointBehavior2): GeographicMapCellPosition {.discardable.}
method isRunning*(this: UnitWaypointBehavior2): bool {.discardable.}
method processTick*(this: UnitWaypointBehavior2, allBinaryLayerManager: AllBinaryLayerManager)
method onEnemyMovement*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer) {.base.}
method processPossibleTarget*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer, anotherTargetDistance: int32) {.base.}
method teleportIfNoProgress*(this: UnitWaypointBehavior2) {.base.}
method setTarget*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer, anotherTargetDistance: int32) {.base.}
method setTargetPath*(this: UnitWaypointBehavior2) {.base.}
method setGeographicMapCellHistoryPath*(this: UnitWaypointBehavior2, geographicMapCellPositionBasicArrayList: BasicArrayList)
method processWaypoint*(this: UnitWaypointBehavior2) {.base.}
method wander*(this: UnitWaypointBehavior2) {.base.}
method visitIfAtMidPoint*(this: UnitWaypointBehavior2, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.}
method processTargetList*(this: UnitWaypointBehavior2) {.base.}
method processTargeting*(this: UnitWaypointBehavior2) {.base.}
method updateCurrentPathGeographicMapCellPosition*(this: UnitWaypointBehavior2) {.base.}
method setWaypointPath*(this: UnitWaypointBehavior2, waypointLayer: AdvancedRTSGameLayer) {.base.}
method runWaypointPathTask*(this: UnitWaypointBehavior2, waypointLayer: AdvancedRTSGameLayer) {.base.}
method removeWaypoint*(this: UnitWaypointBehavior2, waypointLayer: RTSLayer, reason: string) {.base.}
method clearTarget*(this: UnitWaypointBehavior2)
method isWaypointListEmptyOrOnlyTargets*(this: UnitWaypointBehavior2): bool {.discardable.}
method isCloseRange*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer, targetDistance: int32): bool {.base, discardable.}
method isInSensorRange*(this: UnitWaypointBehavior2, layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int32): bool {.discardable.}
method getCurrentTargetingStateString*(this: UnitWaypointBehavior2): string {.discardable.}
method addWaypointFromUser*(this: UnitWaypointBehavior2, advancedRTSGameLayer: AdvancedRTSGameLayer)
method addBuildingChase*(this: UnitWaypointBehavior2, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition)
method buildingChase*(this: UnitWaypointBehavior2, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.base, discardable.}

var UnitWaypointBehavior2_TARGET_DISTANCEValue: string
var UnitWaypointBehavior2_TARGET_DISTANCESet = false
var UnitWaypointBehavior2_TARGET_DISTANCEFailed = false
proc TARGET_DISTANCE*(t: typedesc[UnitWaypointBehavior2]): string =
    if not UnitWaypointBehavior2_TARGET_DISTANCESet:
        UnitWaypointBehavior2_TARGET_DISTANCESet = true
        try:
            UnitWaypointBehavior2_TARGET_DISTANCEValue = "Target Distance"
        except JException:
            UnitWaypointBehavior2_TARGET_DISTANCEFailed = true
            raise
    elif UnitWaypointBehavior2_TARGET_DISTANCEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitWaypointBehavior2")
    UnitWaypointBehavior2_TARGET_DISTANCEValue

var UnitWaypointBehavior2_TARGET_LAYERValue: string
var UnitWaypointBehavior2_TARGET_LAYERSet = false
var UnitWaypointBehavior2_TARGET_LAYERFailed = false
proc TARGET_LAYER*(t: typedesc[UnitWaypointBehavior2]): string =
    if not UnitWaypointBehavior2_TARGET_LAYERSet:
        UnitWaypointBehavior2_TARGET_LAYERSet = true
        try:
            UnitWaypointBehavior2_TARGET_LAYERValue = "Target Layer"
        except JException:
            UnitWaypointBehavior2_TARGET_LAYERFailed = true
            raise
    elif UnitWaypointBehavior2_TARGET_LAYERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitWaypointBehavior2")
    UnitWaypointBehavior2_TARGET_LAYERValue

import org/allbinary/J2MEUtil as J2MEUtilModule
export J2MEUtilModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/layer/SteeringVisitor as SteeringVisitorModule
export SteeringVisitorModule
import org/allbinary/game/layer/MultipassWaypointPathRunnable as MultipassWaypointPathRunnableModule
export MultipassWaypointPathRunnableModule
import org/allbinary/game/layer/WaypointPathRunnable as WaypointPathRunnableModule
export WaypointPathRunnableModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/waypoint/WaypointBase as WaypointBaseModule
export WaypointBaseModule
import org/allbinary/game/tracking/TrackingEventHandler as TrackingEventHandlerModule
export TrackingEventHandlerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/thread/PathFindingThreadPool as PathFindingThreadPoolModule
export PathFindingThreadPoolModule

var UnitWaypointBehavior2_runningWaypointPathListValue: BasicArrayList
var UnitWaypointBehavior2_runningWaypointPathListSet = false
var UnitWaypointBehavior2_runningWaypointPathListFailed = false
proc runningWaypointPathList*(t: typedesc[UnitWaypointBehavior2]): BasicArrayList =
    if not UnitWaypointBehavior2_runningWaypointPathListSet:
        UnitWaypointBehavior2_runningWaypointPathListSet = true
        try:
            UnitWaypointBehavior2_runningWaypointPathListValue = newBasicArrayListD()
        except JException:
            UnitWaypointBehavior2_runningWaypointPathListFailed = true
            raise
    elif UnitWaypointBehavior2_runningWaypointPathListFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitWaypointBehavior2")
    UnitWaypointBehavior2_runningWaypointPathListValue


# Java field initializers run after the base initializer
proc initFieldsUnitWaypointBehavior2(this: UnitWaypointBehavior2) =
    this.logUtil = LogUtil.getInstance()
    this.unitWaypointStringsOfUnitWaypointBehavior2 = UnitWaypointStrings.getInstance()
    this.basicColorFactory = BasicColorFactory.getInstance()
    this.layerDistanceUtil = LayerDistanceUtil.getInstance()
    this.pathFindingThreadPool = PathFindingThreadPool.getInstance()
    
    
    
    this.sensorRange = 0
    this.closeRange = 0
    this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.waitingOnTargetPath = false
    this.waitingOnWaypointPath = false
    this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
    this.buildingSteeringVisitor = newBuildingSteeringVisitor(this)
    discard

proc initUnitWaypointBehavior2*(this: UnitWaypointBehavior2, ownerAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: AdvancedRTSGameLayer) =
        initUnitWaypointBehavior(this, ownerAdvancedRTSGameLayer, fakeWaypoint)
        this.initFieldsUnitWaypointBehavior2()
        this.progressTimeDelayHelper = newTimeDelayHelper(5000)
        this.wanderPathsList = newBasicArrayListD()
        let features: Features = Features.getInstance()
        this.waypointPathRunnable = (if J2MEUtil.isHTML(): newMultipassWaypointPathRunnable() else: newWaypointPathRunnable())

proc newUnitWaypointBehavior2*(ownerAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: AdvancedRTSGameLayer): UnitWaypointBehavior2 =
    result = jnewNamed(UnitWaypointBehavior2(), "org.allbinary.game.layer.unit.UnitWaypointBehavior2")
    initUnitWaypointBehavior2(result, ownerAdvancedRTSGameLayer, fakeWaypoint)

method initRange*(this: UnitWaypointBehavior2, weaponRange: int32) =
        jSuperStatement(procCall(UnitWaypointBehavior(this).initRange(weaponRange)))
        this.closeRange = weaponRange
        this.sensorRange = weaponRange *% 4
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange)

method getNextUnvisitedPathGeographicMapCellPosition*(this: UnitWaypointBehavior2): GeographicMapCellPosition {.discardable.} =
        return this.nextUnvisitedPathGeographicMapCellPosition

method isRunning*(this: UnitWaypointBehavior2): bool {.discardable.} =
        if this.waypointPathRunnable.isRunning():
            return true
        else:
            return false

method processTick*(this: UnitWaypointBehavior2, allBinaryLayerManager: AllBinaryLayerManager) =
        if this.waypointPathRunnable.isRunning():
            if this.waypointPathsListP != UnitWaypointBehavior2.runningWaypointPathList:
                this.waypointPathRunnable.setRunning(false)
                if this.waitingOnTargetPath:
                    this.setTargetPath()
                    discard
                elif this.waitingOnWaypointPath:
                    this.setWaypointPath(AdvancedRTSGameLayer(JObject(this.waypointPathRunnable.getTargetLayer())))
                    discard
                else:
                    raise newJException("Exception", "Should not happen")
            else:
                return
        this.processTargetList()
        if (not this.waypointPathRunnable.isRunning()):
            this.processWaypoint()
            discard
        else:
            return
        if (not this.waypointPathRunnable.isRunning()):
            this.processTargeting()
            discard
        else:
            return
        if (not this.waypointPathRunnable.isRunning()):
            this.teleportIfNoProgress()
            discard
        else:
            return

method onEnemyMovement*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer) {.base.} =
        let anotherTargetDistance: int32 = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface)
        if (jSame(layerInterface, this.currentTargetLayerInterfaceP)):
            this.setCurrentTargetDistance(anotherTargetDistance)
            discard
        else:
            this.processPossibleTarget(layerInterface, anotherTargetDistance)

method processPossibleTarget*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer, anotherTargetDistance: int32) {.base.} =
        var isShorterThanCurrentTargetDistance: bool = this.getCurrentTargetDistance() > anotherTargetDistance
        var isCurrentTargetDestroyed: bool = this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() and this.currentTargetLayerInterfaceP.isDestroyed()
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if this.isWaypointListEmptyOrOnlyTargets() and this.isInSensorRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed):
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTarget(layerInterface, anotherTargetDistance)
            discard
        elif this.isCloseRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed):
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTarget(layerInterface, anotherTargetDistance)

method teleportIfNoProgress*(this: UnitWaypointBehavior2) {.base.} =
        if this.isTrackingWaypoint() or this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed():
            if this.progressTimeDelayHelper.isTimeTNT() and (not jSame(this.nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPosition)
            if this.getCompleteTimeDelayHelper().isTimeTNT():
                let geographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() -% 1)))
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)

method setTarget*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer, anotherTargetDistance: int32) {.base.} =
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.TARGET, BasicColorFactory.getInstance().GREEN)
        this.associatedAdvancedRTSGameLayer.setLoad(0)
        this.setCurrentTargetDistance(anotherTargetDistance)
        this.setCurrentTargetLayerInterface(layerInterface)
        this.setTrackingWaypoint(false)
        this.targetList.clear()
        if (not this.isCloseRange(layerInterface, anotherTargetDistance)) and this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP):
            let geographicMapCellPosition: GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            let pathFindingLayerInterface: PathFindingLayerInterface = (PathFindingLayerInterface(JObject(this.currentTargetLayerInterfaceP)))
            let waypoint: WaypointBase = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
            let list: BasicArrayList = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
            this.setWaypointPathsList(list)
            if (jIsNil(this.waypointPathsListP)):
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP
                discard
            elif this.waypointPathsListP.size() != 0:
                this.setTargetPath()

method setTargetPath*(this: UnitWaypointBehavior2) {.base.} =
        if this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance():
            if this.currentTargetLayerInterfaceP.isDestroyed():
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.KILL, this.basicColorFactory.ORANGE)
                this.clearTarget()
                return
            if this.currentTargetLayerInterfaceP == this.waypointPathRunnable.getTargetLayer():
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this)
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP)
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP)

method setGeographicMapCellHistoryPath*(this: UnitWaypointBehavior2, geographicMapCellPositionBasicArrayList: BasicArrayList) =
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        jSuperStatement(procCall(UnitWaypointBehavior(this).setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)))

method processWaypoint*(this: UnitWaypointBehavior2) {.base.} =
        let size: int32 = this.targetList.size()
        if size > 0:
            let targetLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(this.targetList.get(0)))
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if targetLayer.isDestroyed():
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory.YELLOW)
                this.removeWaypoint(targetLayer, this.unitWaypointStringsOfUnitWaypointBehavior2.WAYPOINT_DESTROYED)
                discard
            else:
                let geographicMapCellPosition: GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if this.isTrackingWaypoint():
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(this.associatedAdvancedRTSGameLayer, this)
                    if this.visitIfAtMidPoint(geographicMapCellPosition):
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    if this.currentGeographicMapCellHistoryP.isAllVisited2() and this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance():
                        let oldWaypointLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(this.currentTargetLayerInterfaceP))
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.ALL_VISITED_SHORT, this.basicColorFactory.GREEN)
                        this.removeWaypoint(AdvancedRTSGameLayer(JObject(this.currentTargetLayerInterfaceP)), this.unitWaypointStringsOfUnitWaypointBehavior2.ALL_VISITED)
                elif (jIsNil(this.currentTargetLayerInterfaceP)) or this.waypointOverridesAttacking:
                    let list: BasicArrayList = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                    this.setWaypointPathsList(list)
                    if (jIsNil(this.waypointPathsListP)):
                        this.waitingOnWaypointPath = true
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.THINKING, this.basicColorFactory.GREEN)
                        this.runWaypointPathTask(targetLayer)
                        return
                    this.setWaypointPath(targetLayer)

method wander*(this: UnitWaypointBehavior2) {.base.} =
        if this.currentGeographicMapCellHistoryP.isAllVisited2():
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.WANDERING, this.basicColorFactory.RED)
            this.wanderPathsList.clear()
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            this.setRandomGeographicMapCellHistory(this.wanderPathsList)
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition())
        this.updateCurrentPathGeographicMapCellPosition()
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStringsOfUnitWaypointBehavior2.NEXT_PATH_NODE)

method visitIfAtMidPoint*(this: UnitWaypointBehavior2, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        let unitLayer: UnitLayer = this.associatedAdvancedRTSGameLayer
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and this.nextUnvisitedPathGeographicMapCellPosition == geographicMapCellPosition:
            let point: GPoint = geographicMapCellPosition.getMidPoint()
            let afterNextPoint: GPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint()
            var beyondMidPoint: bool = true
            if geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn():
                discard
            elif point.getX() < afterNextPoint.getX():
                if unitLayer.getXP() +% unitLayer.getHalfWidth() < point.getX():
                    beyondMidPoint = false
            else:
                if unitLayer.getXP() +% unitLayer.getHalfWidth() > point.getX():
                    beyondMidPoint = false
            if geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow():
                discard
            elif point.getY() < afterNextPoint.getY():
                if unitLayer.getYP() +% unitLayer.getHalfHeight() < point.getY():
                    beyondMidPoint = false
            else:
                if unitLayer.getYP() +% unitLayer.getHalfHeight() > point.getY():
                    beyondMidPoint = false
            if beyondMidPoint:
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
        return false

method processTargetList*(this: UnitWaypointBehavior2) {.base.} =
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        block:
            var index: int32 = this.getPossibleTargetList().size() -% 1
            while index >= 0:
                defer: index = index -% 1
                let layerInterface: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(this.getPossibleTargetList().get(index)))
                if layerInterface.isDestroyed():
                    this.getPossibleTargetList().remove(layerInterface)
                    discard
                else:
                    this.onEnemyMovement(layerInterface)
        if (not jSame(this.targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())):
            this.waitingOnTargetPath = true
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.THINKING_ABOUT_TARGET, this.basicColorFactory.GREEN)
            this.runWaypointPathTask(AdvancedRTSGameLayer(JObject(this.currentTargetLayerInterfaceP)))
        this.getPossibleTargetList().clear()

method processTargeting*(this: UnitWaypointBehavior2) {.base.} =
        if this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() and (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) or this.isTrackingWaypoint()):
            if this.currentTargetLayerInterfaceP.isDestroyed():
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.KILL, this.basicColorFactory.ORANGE)
                this.clearTarget()
                return
            var dx: int32 = 0
            var dy: int32 = 0
            if this.isTrackingWaypoint():
                this.updateCurrentPathGeographicMapCellPosition()
                let point: GPoint = this.nextUnvisitedPathGeographicMapCellPosition.getMidPoint()
                dx = this.associatedAdvancedRTSGameLayer.getXP() +% this.associatedAdvancedRTSGameLayer.getHalfWidth() -% point.getX()
                dy = this.associatedAdvancedRTSGameLayer.getYP() +% this.associatedAdvancedRTSGameLayer.getHalfHeight() -% point.getY()
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy)
                discard
            else:
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (this.associatedAdvancedRTSGameLayer.getXP() +% this.associatedAdvancedRTSGameLayer.getHalfWidth()) -% (this.currentTargetLayerInterfaceP.getXP() +% this.currentTargetLayerInterfaceP.getHalfWidth())
                dy = (this.associatedAdvancedRTSGameLayer.getYP() +% this.associatedAdvancedRTSGameLayer.getHalfHeight()) -% (this.currentTargetLayerInterfaceP.getYP() +% this.currentTargetLayerInterfaceP.getHalfHeight())
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
            discard
        else:
            if this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed():
                this.wander()
                discard
            else:
                if this.associatedAdvancedRTSGameLayer.showMoreCaptionStates:
                    this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.STOP, this.basicColorFactory.YELLOW)
                this.associatedAdvancedRTSGameLayer.allStop()

method updateCurrentPathGeographicMapCellPosition*(this: UnitWaypointBehavior2) {.base.} =
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition())
        this.setCurrentPathGeographicMapCellPosition(this.nextUnvisitedPathGeographicMapCellPosition)
        this.nextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getFirstUnvisited()
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPosition)
        if (not jSame(this.getCurrentPathGeographicMapCellPosition(), this.nextUnvisitedPathGeographicMapCellPosition)):
            this.progressTimeDelayHelper.setStartTimeTNT()

method setWaypointPath*(this: UnitWaypointBehavior2, waypointLayer: AdvancedRTSGameLayer) {.base.} =
        if this.waypointPathsListP.size() != 0:
            this.setCurrentTargetLayerInterface(waypointLayer)
            let MAX: int32 = Integer.MAX_VALUE
            this.setCurrentTargetDistance(MAX)
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
            discard
        else:
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStringsOfUnitWaypointBehavior2.ALREADY_THERE_SHORT, this.basicColorFactory.YELLOW)
            this.removeWaypoint(waypointLayer, this.unitWaypointStringsOfUnitWaypointBehavior2.ALREADY_THERE)

method runWaypointPathTask*(this: UnitWaypointBehavior2, waypointLayer: AdvancedRTSGameLayer) {.base.} =
        this.setWaypointPathsList(UnitWaypointBehavior2.runningWaypointPathList)
        if this.waypointPathRunnable.isRunning():
            raise newJException("Exception", "Should never be running here")
        this.waypointPathRunnable.setRunning(true)
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer)
        this.waypointPathRunnable.setTargetLayer(waypointLayer)
        this.pathFindingThreadPool.runTask(this.waypointPathRunnable)

method removeWaypoint*(this: UnitWaypointBehavior2, waypointLayer: RTSLayer, reason: string) {.base.} =
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        this.targetList.remove(waypointLayer)
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetList)
        if (jSame(this.currentTargetLayerInterfaceP, waypointLayer)):
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(this.associatedAdvancedRTSGameLayer)
            this.clearTarget()

method clearTarget*(this: UnitWaypointBehavior2) =
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(this.associatedAdvancedRTSGameLayer)
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        this.setTrackingWaypoint(false)
        let MAX: int32 = Integer.MAX_VALUE
        this.setCurrentTargetDistance(MAX)
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent())

method isWaypointListEmptyOrOnlyTargets*(this: UnitWaypointBehavior2): bool {.discardable.} =
        let list: BasicArrayList = this.targetList
        if list.size() == 0:
            return true
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                let layerInterface: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(list.get(index)))
                if layerInterface.isWaypointListEmptyOrOnlyTargets():
                    return false
        return true

method isCloseRange*(this: UnitWaypointBehavior2, layerInterface: AdvancedRTSGameLayer, targetDistance: int32): bool {.base, discardable.} =
        return targetDistance < this.closeRange +% layerInterface.getHalfHeight()

method isInSensorRange*(this: UnitWaypointBehavior2, layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int32): bool {.discardable.} =
        return targetDistance < this.sensorRange +% layerInterface.getHalfHeight()

method getCurrentTargetingStateString*(this: UnitWaypointBehavior2): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        if this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance():
            stringBuffer.append(UnitWaypointBehavior2.TARGET_LAYER)
            stringBuffer.append(this.commonSeps.SPACE)
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName())
            stringBuffer.append(" with ")
            stringBuffer.append(UnitWaypointBehavior2.TARGET_DISTANCE)
            stringBuffer.append(this.commonSeps.SPACE)
            stringBuffer.appendint(this.getCurrentTargetDistance())
        return stringBuffer.toString()

method addWaypointFromUser*(this: UnitWaypointBehavior2, advancedRTSGameLayer: AdvancedRTSGameLayer) =
        if advancedRTSGameLayer.isDestroyed():
            raise newJException("Exception", jstr("Trying to add a dead: ") & jstr(advancedRTSGameLayer))
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        this.targetList.clear()
        this.targetList.add(advancedRTSGameLayer)
        this.clearTarget()

method addBuildingChase*(this: UnitWaypointBehavior2, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) =
        if (not this.buildingSteeringVisitor.getList().contains(allbinaryLayer)):
            this.buildingSteeringVisitor.getList().add(allbinaryLayer)
            this.buildingSteeringVisitor.getPositionList().add(cellPosition)
        if (not this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)):
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor)

method buildingChase*(this: UnitWaypointBehavior2, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)

when defined(jStaticCheck):
    proc jStaticCheckUnitWaypointBehavior2() {.used.} =
        discard UnitWaypointBehavior2.runningWaypointPathList


when defined(jClinits):
    proc jclinitUnitWaypointBehavior2*() =
        discard UnitWaypointBehavior2.runningWaypointPathList


when declared(newUnitWaypointBehavior2Hook2):
    newUnitWaypointBehavior2Hook2 = proc (ownerAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: AdvancedRTSGameLayer): UnitWaypointBehavior = newUnitWaypointBehavior2(ownerAdvancedRTSGameLayer, fakeWaypoint)

