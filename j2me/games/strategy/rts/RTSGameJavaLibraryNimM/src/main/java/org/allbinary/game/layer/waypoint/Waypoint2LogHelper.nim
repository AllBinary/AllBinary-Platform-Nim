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
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    Waypoint2LogHelper* = ref object of JObject

proc newWaypoint2LogHelper*(): Waypoint2LogHelper
proc getInstance*(t: typedesc[Waypoint2LogHelper]): Waypoint2LogHelper {.discardable.}
method initRange*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, closeRange: int32, sensorRange: int32) {.base.}
method processPossibleTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32, isShorterThanCurrentTargetDistance: bool, isCurrentTargetDestroyed: bool) {.base.}
method processSetTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.}
method processPossibleTargetCloser*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.}
method setTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.}
method setTargetPath*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method setTargetPathIgnoreNewPath*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase) {.base.}
method processWaypoint*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, targetLayer: PathFindingLayerInterface, size: int32) {.base.}
method processWaypointTracked*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase) {.base.}
method processWaypointTrackedVisit*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method processWaypointTrackedWithoutProgress*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, reason: string) {.base.}
method wander*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method targetDestroyed*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method processTargeting*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32) {.base.}
method processTargetingNonWayPoint*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32) {.base.}
method removeWaypoint*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, waypointLayer: PathFindingLayerInterface, reason: string) {.base.}
method removeWaypointList*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, list: BasicArrayList) {.base.}
method removeWaypointClear*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method clearTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method addWaypointFromUser*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method targetMovedSoRetarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}


var Waypoint2LogHelper_instanceValue: Waypoint2LogHelper
var Waypoint2LogHelper_instanceSet = false
var Waypoint2LogHelper_instanceFailed = false
proc instance*(t: typedesc[Waypoint2LogHelper]): Waypoint2LogHelper =
    if not Waypoint2LogHelper_instanceSet:
        Waypoint2LogHelper_instanceSet = true
        try:
            Waypoint2LogHelper_instanceValue = newWaypoint2LogHelper()
        except JException:
            Waypoint2LogHelper_instanceFailed = true
            raise
    elif Waypoint2LogHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Waypoint2LogHelper")
    Waypoint2LogHelper_instanceValue


proc initWaypoint2LogHelper*(this: Waypoint2LogHelper) =
    discard

proc newWaypoint2LogHelper*(): Waypoint2LogHelper =
    result = jnewNamed(Waypoint2LogHelper(), "org.allbinary.game.layer.waypoint.Waypoint2LogHelper")
    initWaypoint2LogHelper(result)

proc getInstance*(t: typedesc[Waypoint2LogHelper]): Waypoint2LogHelper {.discardable.} =
        return Waypoint2LogHelper.instance

method initRange*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, closeRange: int32, sensorRange: int32) {.base.} =
        discard

method processPossibleTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32, isShorterThanCurrentTargetDistance: bool, isCurrentTargetDestroyed: bool) {.base.} =
        discard

method processSetTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.} =
        discard

method processPossibleTargetCloser*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.} =
        discard

method setTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.} =
        discard

method setTargetPath*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method setTargetPathIgnoreNewPath*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase) {.base.} =
        discard

method processWaypoint*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, targetLayer: PathFindingLayerInterface, size: int32) {.base.} =
        discard

method processWaypointTracked*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase) {.base.} =
        discard

method processWaypointTrackedVisit*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        discard

method processWaypointTrackedWithoutProgress*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, reason: string) {.base.} =
        discard

method wander*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method targetDestroyed*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method processTargeting*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32) {.base.} =
        discard

method processTargetingNonWayPoint*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32) {.base.} =
        discard

method removeWaypoint*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, waypointLayer: PathFindingLayerInterface, reason: string) {.base.} =
        discard

method removeWaypointList*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior2: WaypointBehaviorBase, list: BasicArrayList) {.base.} =
        discard

method removeWaypointClear*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method clearTarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method addWaypointFromUser*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method targetMovedSoRetarget*(this: Waypoint2LogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckWaypoint2LogHelper() {.used.} =
        discard Waypoint2LogHelper.getInstance()
        discard Waypoint2LogHelper.instance


when defined(jClinits):
    proc jclinitWaypoint2LogHelper*() =
        discard Waypoint2LogHelper.instance


