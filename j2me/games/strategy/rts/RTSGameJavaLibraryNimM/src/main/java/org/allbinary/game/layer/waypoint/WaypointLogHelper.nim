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
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    WaypointLogHelper* = ref object of JObject

proc newWaypointLogHelper*(): WaypointLogHelper
proc getInstance*(t: typedesc[WaypointLogHelper]): WaypointLogHelper {.discardable.}
method onWaypointEvent*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method addWaypointFromBuilding*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method addWaypointFromBuildingList*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface, list: BasicArrayList) {.base.}
method insertWaypoint*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string) {.base.}
method insertWaypointList*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string, list: BasicArrayList) {.base.}
method setRandomGeographicMapCellHistoryList*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList) {.base.}
method moveAwayFromBuilding*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method needToMove*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior: WaypointBehaviorBase) {.base.}
method setRandomGeographicMapCellHistory*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method setCurrentPathGeographicMapCellPosition*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingCurrentPathGeographicMapCellPosition: GeographicMapCellPosition, currentPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method setNextUnvisitedPathGeographicMapCellPosition*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingNextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}


var WaypointLogHelper_instanceValue: WaypointLogHelper
var WaypointLogHelper_instanceSet = false
var WaypointLogHelper_instanceFailed = false
proc instance*(t: typedesc[WaypointLogHelper]): WaypointLogHelper =
    if not WaypointLogHelper_instanceSet:
        WaypointLogHelper_instanceSet = true
        try:
            WaypointLogHelper_instanceValue = newWaypointLogHelper()
        except JException:
            WaypointLogHelper_instanceFailed = true
            raise
    elif WaypointLogHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointLogHelper")
    WaypointLogHelper_instanceValue


proc initWaypointLogHelper*(this: WaypointLogHelper) =
    discard

proc newWaypointLogHelper*(): WaypointLogHelper =
    result = jnewNamed(WaypointLogHelper(), "org.allbinary.game.layer.waypoint.WaypointLogHelper")
    initWaypointLogHelper(result)

proc getInstance*(t: typedesc[WaypointLogHelper]): WaypointLogHelper {.discardable.} =
        return WaypointLogHelper.instance

method onWaypointEvent*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method addWaypointFromBuilding*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method addWaypointFromBuildingList*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface, list: BasicArrayList) {.base.} =
        discard

method insertWaypoint*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string) {.base.} =
        discard

method insertWaypointList*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string, list: BasicArrayList) {.base.} =
        discard

method setRandomGeographicMapCellHistoryList*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList) {.base.} =
        discard

method moveAwayFromBuilding*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method needToMove*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior: WaypointBehaviorBase) {.base.} =
        discard

method setRandomGeographicMapCellHistory*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method setCurrentPathGeographicMapCellPosition*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingCurrentPathGeographicMapCellPosition: GeographicMapCellPosition, currentPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        discard

method setNextUnvisitedPathGeographicMapCellPosition*(this: WaypointLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingNextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckWaypointLogHelper() {.used.} =
        discard WaypointLogHelper.getInstance()
        discard WaypointLogHelper.instance


when defined(jClinits):
    proc jclinitWaypointLogHelper*() =
        discard WaypointLogHelper.instance


