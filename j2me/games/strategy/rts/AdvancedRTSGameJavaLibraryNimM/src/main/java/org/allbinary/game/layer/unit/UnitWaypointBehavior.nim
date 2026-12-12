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
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/SensorAction as SensorActionModule
export SensorActionModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/game/layer/building/BuildingLayer as BuildingLayerModule
export BuildingLayerModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface as WaypointEventListenerInterfaceModule
export WaypointEventListenerInterfaceModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/unit/UnitWaypointStrings as UnitWaypointStringsModule
export UnitWaypointStringsModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule

type
    UnitWaypointBehavior* = ref object of WaypointBehaviorBase
        commonSeps*: CommonSeps
        unitWaypointStrings*: UnitWaypointStrings
        longWeaponRange*: int32
        sensorAction*: SensorAction
        completeTimeDelayHelper*: TimeDelayHelper
        currentGeographicMapCellHistoryP*: GeographicMapCellHistory
        lastPathGeographicMapCellPosition*: GeographicMapCellPosition
        currentPathGeographicMapCellPosition*: GeographicMapCellPosition
        FAKE_WAYPOINT_LAYER*: CollidableDestroyableDamageableLayer
        targetList*: BasicArrayList
        possibleTargetList*: BasicArrayList
        associatedAdvancedRTSGameLayer*: UnitLayer
        moving*: bool
        movingFromStopped*: bool
        waypointPathsListP*: BasicArrayList
        currentTargetDistance*: int32
        currentTargetLayerInterfaceP*: CollidableDestroyableDamageableLayer
        trackingWaypoint*: bool
        repeatedToLong*: TimeDelayHelper

converter jAsWaypointEventListenerInterface*(value: UnitWaypointBehavior): WaypointEventListenerInterface = cast[WaypointEventListenerInterface](value)
converter jAsEventListenerInterface*(value: UnitWaypointBehavior): EventListenerInterface = cast[EventListenerInterface](value)
proc newUnitWaypointBehavior*(associatedAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: CollidableDestroyableDamageableLayer): UnitWaypointBehavior
proc initUnitWaypointBehavior*(this: UnitWaypointBehavior, associatedAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: CollidableDestroyableDamageableLayer)
method initRange*(this: UnitWaypointBehavior, weaponRange: int32) {.base.}
method onEvent*(this: UnitWaypointBehavior, eventObject: AllBinaryEventObject)
method onWaypointEvent*(this: UnitWaypointBehavior, event: RTSLayerEvent)
method addWaypointFromUser*(this: UnitWaypointBehavior, advancedRTSGameLayer: AdvancedRTSGameLayer) {.base.}
method addWaypointFromBuilding*(this: UnitWaypointBehavior, advancedRTSGameLayer: AdvancedRTSGameLayer) {.base.}
method isWaypointListEmptyOrOnlyTargets*(this: UnitWaypointBehavior): bool {.discardable.}
method insertWaypoint*(this: UnitWaypointBehavior, index: int32, rtsLayer: CollidableDestroyableDamageableLayer): bool {.base, discardable.}
method move*(this: UnitWaypointBehavior) {.base.}
method setRandomGeographicMapCellHistory*(this: UnitWaypointBehavior, pathsList: BasicArrayList) {.base.}
method setGeographicMapCellHistoryPath*(this: UnitWaypointBehavior, geographicMapCellPositionBasicArrayList: BasicArrayList) {.base.}
method canInsertWaypoint*(this: UnitWaypointBehavior, index: int32, rtsLayer: CollidableDestroyableDamageableLayer): bool {.base, discardable.}
method addBuildingChase*(this: UnitWaypointBehavior, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) {.base.}
method moveAwayFromBuilding*(this: UnitWaypointBehavior, buildingLayer: BuildingLayer) {.base.}
method needToMove*(this: UnitWaypointBehavior): bool {.discardable.}
method getMovementLogicAsString*(this: UnitWaypointBehavior): string {.discardable.}
method isMovingFromStopped*(this: UnitWaypointBehavior): bool {.base, discardable.}
method setMovingFromStopped*(this: UnitWaypointBehavior, movingFromStopped: bool) {.base.}
method setWaypointPathsList*(this: UnitWaypointBehavior, waypointPathsList: BasicArrayList)
method getWaypointPathsList*(this: UnitWaypointBehavior): BasicArrayList {.discardable.}
method isMoving*(this: UnitWaypointBehavior): bool {.base, discardable.}
method setMoving*(this: UnitWaypointBehavior, moving: bool) {.base.}
method isTrackingWaypoint*(this: UnitWaypointBehavior): bool {.discardable.}
method getPossibleTargetList*(this: UnitWaypointBehavior): BasicArrayList {.base, discardable.}
method setLastPathGeographicMapCellPosition*(this: UnitWaypointBehavior, lastPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getLastPathGeographicMapCellPosition*(this: UnitWaypointBehavior): GeographicMapCellPosition {.base, discardable.}
method setCurrentPathGeographicMapCellPosition*(this: UnitWaypointBehavior, currentPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getCurrentPathGeographicMapCellPosition*(this: UnitWaypointBehavior): GeographicMapCellPosition {.discardable.}
method setSensorAction*(this: UnitWaypointBehavior, sensorAction: SensorAction) {.base.}
method getSensorAction*(this: UnitWaypointBehavior): SensorAction {.base, discardable.}
method setCurrentTargetLayerInterface*(this: UnitWaypointBehavior, currentTargetLayerInterface: CollidableDestroyableDamageableLayer) {.base.}
method getCurrentTargetLayerInterface*(this: UnitWaypointBehavior): CollidableDestroyableDamageableLayer {.discardable.}
method setCurrentTargetDistance*(this: UnitWaypointBehavior, currentTargetDistance: int32) {.base.}
method getCurrentTargetDistance*(this: UnitWaypointBehavior): int32 {.base, discardable.}
method getCompleteTimeDelayHelper*(this: UnitWaypointBehavior): TimeDelayHelper {.base, discardable.}
method getCurrentGeographicMapCellHistory*(this: UnitWaypointBehavior): GeographicMapCellHistory {.discardable.}
method setTrackingWaypoint*(this: UnitWaypointBehavior, trackingWaypoint: bool) {.base.}

import org/allbinary/game/input/form/PrimaryWaypointHelper as PrimaryWaypointHelperModule
export PrimaryWaypointHelperModule
import org/allbinary/game/layer/SensorActionFactory as SensorActionFactoryModule
export SensorActionFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule


# Java field initializers run after the base initializer
proc initFieldsUnitWaypointBehavior(this: UnitWaypointBehavior) =
    this.commonSeps = CommonSeps.getInstance()
    this.unitWaypointStrings = UnitWaypointStrings.getInstance()
    this.longWeaponRange = 0
    this.sensorAction = SensorActionFactory.getInstance().ATTACK
    
    
    this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    
    
    
    
    this.moving = false
    this.movingFromStopped = false
    this.waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance()
    this.currentTargetDistance = Integer.MAX_VALUE
    this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance()
    this.trackingWaypoint = false
    this.repeatedToLong = newTimeDelayHelper(22000)
    discard

proc initUnitWaypointBehavior*(this: UnitWaypointBehavior, associatedAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: CollidableDestroyableDamageableLayer) =
        initWaypointBehaviorBase(this)
        this.initFieldsUnitWaypointBehavior()
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        this.completeTimeDelayHelper = newTimeDelayHelper(30000)
        this.targetList = newBasicArrayListD()
        this.possibleTargetList = newBasicArrayListD()
        this.setWaypointPathsList(BasicArrayListUtil.getInstance().getImmutableInstance())
        this.currentGeographicMapCellHistoryP = newGeographicMapCellHistory()
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint

proc newUnitWaypointBehavior*(associatedAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: CollidableDestroyableDamageableLayer): UnitWaypointBehavior =
    result = jnewNamed(UnitWaypointBehavior(), "org.allbinary.game.layer.unit.UnitWaypointBehavior")
    initUnitWaypointBehavior(result, associatedAdvancedRTSGameLayer, fakeWaypoint)

method initRange*(this: UnitWaypointBehavior, weaponRange: int32) {.base.} =
        this.longWeaponRange = weaponRange div 2

method onEvent*(this: UnitWaypointBehavior, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onWaypointEvent*(this: UnitWaypointBehavior, event: RTSLayerEvent) =
        let advancedRTSGameLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(event.getRtsLayer()))
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if this.associatedAdvancedRTSGameLayer.isSelected():
            this.addWaypointFromUser(advancedRTSGameLayer)
            discard
        elif advancedRTSGameLayer.shouldAddWaypointFromBuilding():
            this.addWaypointFromBuilding(advancedRTSGameLayer)

method addWaypointFromUser*(this: UnitWaypointBehavior, advancedRTSGameLayer: AdvancedRTSGameLayer) {.base.} =
        discard

method addWaypointFromBuilding*(this: UnitWaypointBehavior, advancedRTSGameLayer: AdvancedRTSGameLayer) {.base.} =
        if (jSame(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance().getWaypointLayer())) or advancedRTSGameLayer.getParentLayer() == this.associatedAdvancedRTSGameLayer.getParentLayer():
            if (not this.targetList.contains(advancedRTSGameLayer)):
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if advancedRTSGameLayer.isDestroyed():
                    raise newJException("Exception", jstr("Trying to add a dead: ") & jstr(advancedRTSGameLayer))
                this.targetList.add(advancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList)

method isWaypointListEmptyOrOnlyTargets*(this: UnitWaypointBehavior): bool {.discardable.} =
        return false

method insertWaypoint*(this: UnitWaypointBehavior, index: int32, rtsLayer: CollidableDestroyableDamageableLayer): bool {.base, discardable.} =
        if this.canInsertWaypoint(index, rtsLayer):
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName())
            if rtsLayer.isDestroyed():
                raise newJException("Exception", jstr("Trying to add a dead: ") & jstr(rtsLayer))
            this.targetList.addAt(index, rtsLayer)
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetList)
            return true
        return false

method move*(this: UnitWaypointBehavior) {.base.} =
        if this.isMoving():
            this.setMovingFromStopped(false)
            discard
        else:
            this.setMovingFromStopped(true)
        this.setMoving(false)

method setRandomGeographicMapCellHistory*(this: UnitWaypointBehavior, pathsList: BasicArrayList) {.base.} =
        let size: int32 = pathsList.size()
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList)
        if size > 0:
            let geographicMapCellPositionBasicArrayList: BasicArrayList = BasicArrayList(JObject(BasicArrayListUtil.getInstance().getRandom(pathsList)))
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)

method setGeographicMapCellHistoryPath*(this: UnitWaypointBehavior, geographicMapCellPositionBasicArrayList: BasicArrayList) {.base.} =
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if this.associatedAdvancedRTSGameLayer.showMoreCaptionStates:
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN)
        this.currentGeographicMapCellHistoryP.init()
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        this.setTrackingWaypoint(true)
        this.getCompleteTimeDelayHelper().setStartTimeTNT()

method canInsertWaypoint*(this: UnitWaypointBehavior, index: int32, rtsLayer: CollidableDestroyableDamageableLayer): bool {.base, discardable.} =
        if this.targetList.size() > 4:
            discard
        elif this.targetList.contains(rtsLayer):
            discard
        else:
            return true
        return false

method addBuildingChase*(this: UnitWaypointBehavior, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) {.base.} =
        discard

method moveAwayFromBuilding*(this: UnitWaypointBehavior, buildingLayer: BuildingLayer) {.base.} =
        let geographicMapCellPosition: GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
        let list: BasicArrayList = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        if list.contains(geographicMapCellPosition):
            if this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER):
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer)
                this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer(JObject(this.FAKE_WAYPOINT_LAYER)))
                let pathsList: BasicArrayList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition)
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList)

method needToMove*(this: UnitWaypointBehavior): bool {.discardable.} =
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(this.associatedAdvancedRTSGameLayer, this)
        if this.isTrackingWaypoint() or (jSame(this.sensorAction, SensorActionFactory.getInstance().EVADE)) or ((not jSame(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) and this.getCurrentTargetDistance() >= this.longWeaponRange +% this.currentTargetLayerInterfaceP.getHalfHeight()):
            this.repeatedToLong.setStartTimeTNT()
            return true
        if this.repeatedToLong.isTimeTNT():
            let message: string = jstr("Repeating too long: ") & jstr(this.getMovementLogicAsString())
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer)
        return false

method getMovementLogicAsString*(this: UnitWaypointBehavior): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("isTrackingWaypoint: ")
        stringBuffer.appendboolean(this.isTrackingWaypoint())
        stringBuffer.append(" sensorAction: ")
        stringBuffer.append(this.sensorAction.name)
        stringBuffer.append(" getCurrentTargetLayerInterface: ")
        stringBuffer.append(StringUtil.getInstance().toString(this.currentTargetLayerInterfaceP))
        if (not jSame(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())):
            stringBuffer.append(" Target Range: ")
            stringBuffer.appendint(this.getCurrentTargetDistance())
            stringBuffer.append(" >= ")
            stringBuffer.appendint(this.longWeaponRange +% this.currentTargetLayerInterfaceP.getHalfHeight())
        return stringBuffer.toString()

method isMovingFromStopped*(this: UnitWaypointBehavior): bool {.base, discardable.} =
        return this.movingFromStopped

method setMovingFromStopped*(this: UnitWaypointBehavior, movingFromStopped: bool) {.base.} =
        this.movingFromStopped = movingFromStopped

method setWaypointPathsList*(this: UnitWaypointBehavior, waypointPathsList: BasicArrayList) =
        this.waypointPathsListP = waypointPathsList

method getWaypointPathsList*(this: UnitWaypointBehavior): BasicArrayList {.discardable.} =
        return this.waypointPathsListP

method isMoving*(this: UnitWaypointBehavior): bool {.base, discardable.} =
        return this.moving

method setMoving*(this: UnitWaypointBehavior, moving: bool) {.base.} =
        this.moving = moving

method isTrackingWaypoint*(this: UnitWaypointBehavior): bool {.discardable.} =
        return this.trackingWaypoint

method getPossibleTargetList*(this: UnitWaypointBehavior): BasicArrayList {.base, discardable.} =
        return this.possibleTargetList

method setLastPathGeographicMapCellPosition*(this: UnitWaypointBehavior, lastPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition

method getLastPathGeographicMapCellPosition*(this: UnitWaypointBehavior): GeographicMapCellPosition {.base, discardable.} =
        return this.lastPathGeographicMapCellPosition

method setCurrentPathGeographicMapCellPosition*(this: UnitWaypointBehavior, currentPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition

method getCurrentPathGeographicMapCellPosition*(this: UnitWaypointBehavior): GeographicMapCellPosition {.discardable.} =
        return this.currentPathGeographicMapCellPosition

method setSensorAction*(this: UnitWaypointBehavior, sensorAction: SensorAction) {.base.} =
        this.sensorAction = sensorAction

method getSensorAction*(this: UnitWaypointBehavior): SensorAction {.base, discardable.} =
        return this.sensorAction

method setCurrentTargetLayerInterface*(this: UnitWaypointBehavior, currentTargetLayerInterface: CollidableDestroyableDamageableLayer) {.base.} =
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface

method getCurrentTargetLayerInterface*(this: UnitWaypointBehavior): CollidableDestroyableDamageableLayer {.discardable.} =
        return this.currentTargetLayerInterfaceP

method setCurrentTargetDistance*(this: UnitWaypointBehavior, currentTargetDistance: int32) {.base.} =
        this.currentTargetDistance = currentTargetDistance

method getCurrentTargetDistance*(this: UnitWaypointBehavior): int32 {.base, discardable.} =
        return this.currentTargetDistance

method getCompleteTimeDelayHelper*(this: UnitWaypointBehavior): TimeDelayHelper {.base, discardable.} =
        return this.completeTimeDelayHelper

method getCurrentGeographicMapCellHistory*(this: UnitWaypointBehavior): GeographicMapCellHistory {.discardable.} =
        return this.currentGeographicMapCellHistoryP

method setTrackingWaypoint*(this: UnitWaypointBehavior, trackingWaypoint: bool) {.base.} =
        this.trackingWaypoint = trackingWaypoint

when declared(newUnitWaypointBehaviorHook2):
    newUnitWaypointBehaviorHook2 = proc (associatedAdvancedRTSGameLayer: UnitLayer, fakeWaypoint: CollidableDestroyableDamageableLayer): WaypointBehaviorBase = newUnitWaypointBehavior(associatedAdvancedRTSGameLayer, fakeWaypoint)

