#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
  
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
  
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
  
  Created By: Travis Berthelot 
   
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/math/PositionStrings as PositionStringsModule
export PositionStringsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/waypoint/Waypoint2LogHelper as Waypoint2LogHelperModule
export Waypoint2LogHelperModule

type
    Waypoint2SelectedLogHelper* = ref object of Waypoint2LogHelper
        logUtil*: LogUtil
        commonSeps*: CommonSeps
        positionStrings*: PositionStrings
        stringUtil*: StringUtil
        ENEMY_POSSIBLE_TARGET*: string
        CLOSE_RANGE*: string
        SENSOR_RANGE*: string
        ONLY_TARGETS*: string
        SHORTER_THAN_CURRENT_TARGET_DISTANCE*: string
        CURRENT_TARGET_DESTROYED*: string
        CURRENT_TARGET_NOT_AVAILABLE*: string
        PROCESS_POSSIBLE_TARGET*: string

proc newWaypoint2SelectedLogHelper*(): Waypoint2SelectedLogHelper
proc getInstance*(t: typedesc[Waypoint2SelectedLogHelper]): Waypoint2LogHelper {.discardable.}
method initRange*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, closeRange: int32, sensorRange: int32)
method processPossibleTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32, isShorterThanCurrentTargetDistance: bool, isCurrentTargetDestroyed: bool)
method processSetTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32)
method processPossibleTargetCloser*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32)
method setTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32)
method setTargetPath*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method setTargetPathIgnoreNewPath*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase)
method processWaypoint*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, targetLayer: PathFindingLayerInterface, size: int32)
method processWaypointTracked*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase)
method processWaypointTrackedVisit*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellPosition: GeographicMapCellPosition)
method processWaypointTrackedWithoutProgress*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, reason: string)
method wander*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method targetDestroyed*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method processTargeting*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32)
method processTargetingNonWayPoint*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32)
method removeWaypoint*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, waypointLayer: PathFindingLayerInterface, reason: string)
method removeWaypointList*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, list: BasicArrayList)
method removeWaypointClear*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method clearTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method addWaypointFromUser*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface)
method targetMovedSoRetarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)

import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var Waypoint2SelectedLogHelper_instanceCValue: Waypoint2SelectedLogHelper
var Waypoint2SelectedLogHelper_instanceCSet = false
var Waypoint2SelectedLogHelper_instanceCFailed = false
proc instanceC*(t: typedesc[Waypoint2SelectedLogHelper]): Waypoint2SelectedLogHelper =
    if not Waypoint2SelectedLogHelper_instanceCSet:
        Waypoint2SelectedLogHelper_instanceCSet = true
        try:
            Waypoint2SelectedLogHelper_instanceCValue = newWaypoint2SelectedLogHelper()
        except JException:
            Waypoint2SelectedLogHelper_instanceCFailed = true
            raise
    elif Waypoint2SelectedLogHelper_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Waypoint2SelectedLogHelper")
    Waypoint2SelectedLogHelper_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsWaypoint2SelectedLogHelper(this: Waypoint2SelectedLogHelper) =
    this.logUtil = LogUtil.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.positionStrings = PositionStrings.getInstance()
    this.stringUtil = StringUtil.getInstance()
    this.ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: "
    this.CLOSE_RANGE = "closeRange: "
    this.SENSOR_RANGE = " sensorRange: "
    this.ONLY_TARGETS = " Only Targets: "
    this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: "
    this.CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: "
    this.CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: "
    this.PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1"
    discard

proc initWaypoint2SelectedLogHelper*(this: Waypoint2SelectedLogHelper) =
    initWaypoint2LogHelper(this)
    this.initFieldsWaypoint2SelectedLogHelper()

proc newWaypoint2SelectedLogHelper*(): Waypoint2SelectedLogHelper =
    result = jnewNamed(Waypoint2SelectedLogHelper(), "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper")
    initWaypoint2SelectedLogHelper(result)

proc getInstance*(t: typedesc[Waypoint2SelectedLogHelper]): Waypoint2LogHelper {.discardable.} =
        return Waypoint2SelectedLogHelper.instanceC

method initRange*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, closeRange: int32, sensorRange: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.CLOSE_RANGE)
        stringBuffer.appendint(closeRange)
        stringBuffer.append(this.SENSOR_RANGE)
        stringBuffer.appendint(sensorRange)
        this.logUtil.putF(stringBuffer.toString(), this, "selected: initRange")

method processPossibleTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32, isShorterThanCurrentTargetDistance: bool, isCurrentTargetDestroyed: bool) =
        if waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets() and waypointBehaviorBase.isInSensorRange(CollidableDestroyableDamageableLayer(JObject(layerInterface)), anotherTargetDistance):
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
            stringBuffer.append(this.ONLY_TARGETS)
            stringBuffer.appendboolean(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets())
            stringBuffer.append(this.SHORTER_THAN_CURRENT_TARGET_DISTANCE)
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance)
            stringBuffer.append(this.CURRENT_TARGET_DESTROYED)
            stringBuffer.appendboolean(isCurrentTargetDestroyed)
            stringBuffer.append(this.CURRENT_TARGET_NOT_AVAILABLE)
            stringBuffer.appendboolean(((jIsNil(waypointBehaviorBase.getCurrentTargetLayerInterface()))))
            this.logUtil.putF(stringBuffer.toString(), this, this.PROCESS_POSSIBLE_TARGET)

method processSetTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString())
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET)
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" anotherTargetDistance: ")
        stringBuffer.appendint(anotherTargetDistance)
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget2")

method processPossibleTargetCloser*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString())
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET)
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" anotherTargetDistance: ")
        stringBuffer.appendint(anotherTargetDistance)
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget3")

method setTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(waypointBehaviorBase.getName())
        stringBuffer.append(" targeting: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" at: ")
        stringBuffer.appendint(anotherTargetDistance)
        stringBuffer.append(" instead of: ")
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString())
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setTarget")

method setTargetPath*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF("Target Destroyed", this, "selected: setTargetPath")

method setTargetPathIgnoreNewPath*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Set Path To Target: ")
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetLayerInterface().getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setTargetPath")

method processWaypoint*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase, targetLayer: PathFindingLayerInterface, size: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Size: ")
        stringBuffer.appendint(size)
        stringBuffer.append(" Waypoint: ")
        stringBuffer.append(targetLayer.getName())
        stringBuffer.append(" Target: ")
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()))
        stringBuffer.append(" isTrackingWaypoint: ")
        stringBuffer.appendboolean(waypointBehaviorBase.isTrackingWaypoint())
        stringBuffer.append(" WaypointOverridesAttacking: ")
        stringBuffer.appendboolean(waypointBehaviorBase.isWaypointOverridesAttacking())
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint")

method processWaypointTracked*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, waypointBehaviorBase: WaypointBehaviorBase) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" currentPathGeographicMapCellPosition: ")
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition()))
        stringBuffer.append(" nextUnvisitedPathGeographicMapCellPosition: ")
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()))
        stringBuffer.append(" Tracked: ")
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentGeographicMapCellHistory().getTracked()))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint")

method processWaypointTrackedVisit*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellPosition: GeographicMapCellPosition) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Visited: ")
        stringBuffer.append(this.stringUtil.toString(geographicMapCellPosition))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint")

method processWaypointTrackedWithoutProgress*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, reason: string) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(reason).toString(), this, "turnTo")

method wander*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(associatedAdvancedRTSGameLayer.getName(), this, "wander")

method targetDestroyed*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Target Destroyed").toString(), this, "selected: processTargeting")

method processTargeting*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(this.positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(this.positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting")

method processTargetingNonWayPoint*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Targeting Non Waypoint ")
        stringBuffer.append(this.positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(this.positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting")

method removeWaypoint*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, waypointLayer: PathFindingLayerInterface, reason: string) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(unitWaypointBehavior2.getName())
        stringBuffer.append(" remove: ")
        stringBuffer.append(waypointLayer.getName())
        stringBuffer.append(" because: ")
        stringBuffer.append(reason)
        this.logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint")

method removeWaypointList*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, list: BasicArrayList) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(unitWaypointBehavior2.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(this.stringUtil.toString(list))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint")

method removeWaypointClear*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Clearing removed waypoint").toString(), this, "selected: removeWaypoint")

method clearTarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Cleared Target").toString(), this, "selected: clearTarget")

method addWaypointFromUser*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Adding Waypoint to Selected: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        if (not jIsNil(advancedRTSGameLayer.getParentLayer())):
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent")

method targetMovedSoRetarget*(this: Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" - target moved so retargeting").toString(), this, "turnTo")

when defined(jStaticCheck):
    proc jStaticCheckWaypoint2SelectedLogHelper() {.used.} =
        discard Waypoint2SelectedLogHelper.getInstance()
        discard Waypoint2SelectedLogHelper.instanceC


when defined(jClinits):
    proc jclinitWaypoint2SelectedLogHelper*() =
        discard Waypoint2SelectedLogHelper.instanceC


when declared(newWaypoint2SelectedLogHelperHook0):
    newWaypoint2SelectedLogHelperHook0 = proc (): Waypoint2LogHelper = newWaypoint2SelectedLogHelper()

