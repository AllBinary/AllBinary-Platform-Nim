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
import org/allbinary/animation/caption/CaptionAnimationHelperBase as CaptionAnimationHelperBaseModule
export CaptionAnimationHelperBaseModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/game/tracking/TrackingEvent as TrackingEventModule
export TrackingEventModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/waypoint/WaypointLogHelper as WaypointLogHelperModule
export WaypointLogHelperModule
import org/allbinary/game/layer/waypoint/Waypoint2LogHelper as Waypoint2LogHelperModule
export Waypoint2LogHelperModule
import org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper as WaypointRunnableLogHelperModule
export WaypointRunnableLogHelperModule

type
    WaypointLayerInterface* = ref object of JObject

proc newWaypointLayerInterface*(): WaypointLayerInterface = WaypointLayerInterface()



method init*(this: WaypointLayerInterface, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPositionBasicArrayList: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "init")

method getMoveOutOfBuildAreaPath*(this: WaypointLayerInterface, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMoveOutOfBuildAreaPath")

method setClosestGeographicMapCellHistory*(this: WaypointLayerInterface, pathsList: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "setClosestGeographicMapCellHistory")

method teleportTo*(this: WaypointLayerInterface, geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        raise newJException("AbstractMethodError", "teleportTo")

method setLoad*(this: WaypointLayerInterface, resource: int32) {.base.} =
        raise newJException("AbstractMethodError", "setLoad")

method getSurroundingGeographicMapCellPositionList*(this: WaypointLayerInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSurroundingGeographicMapCellPositionList")

method isSelected*(this: WaypointLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isSelected")

method shouldAddWaypointFromBuilding*(this: WaypointLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "shouldAddWaypointFromBuilding")

method isShowMoreCaptionStates*(this: WaypointLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isShowMoreCaptionStates")

method trackTo*(this: WaypointLayerInterface, reason: string) {.base.} =
        raise newJException("AbstractMethodError", "trackTo")

method trackToDXY*(this: WaypointLayerInterface, dx: int32, dy: int32) {.base.} =
        raise newJException("AbstractMethodError", "trackToDXY")

method buildingChase*(this: WaypointLayerInterface, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "buildingChase")

method getTrackingEvent*(this: WaypointLayerInterface): TrackingEvent {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTrackingEvent")

method allStop*(this: WaypointLayerInterface) {.base.} =
        raise newJException("AbstractMethodError", "allStop")

method isWaypointListEmptyOrOnlyTargets*(this: WaypointLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isWaypointListEmptyOrOnlyTargets")

method getCurrentGeographicMapCellPosition*(this: WaypointLayerInterface): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentGeographicMapCellPosition")

method getTopLeftGeographicMapCellPosition*(this: WaypointLayerInterface): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTopLeftGeographicMapCellPosition")

method getCaptionAnimationHelper*(this: WaypointLayerInterface): CaptionAnimationHelperBase {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCaptionAnimationHelper")

method getWaypointBehavior*(this: WaypointLayerInterface): WaypointBehaviorBase {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWaypointBehavior")

method getWaypointLogHelper*(this: WaypointLayerInterface): WaypointLogHelper {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWaypointLogHelper")

method getWaypoint2LogHelper*(this: WaypointLayerInterface): Waypoint2LogHelper {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWaypoint2LogHelper")

method getWaypointRunnableLogHelper*(this: WaypointLayerInterface): WaypointRunnableLogHelper {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWaypointRunnableLogHelper")

