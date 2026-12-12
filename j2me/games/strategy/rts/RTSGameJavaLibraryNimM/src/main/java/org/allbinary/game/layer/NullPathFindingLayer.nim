#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/animation/caption/CaptionAnimationHelperBase as CaptionAnimationHelperBaseModule
export CaptionAnimationHelperBaseModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/waypoint/Waypoint2LogHelper as Waypoint2LogHelperModule
export Waypoint2LogHelperModule
import org/allbinary/game/layer/waypoint/WaypointLogHelper as WaypointLogHelperModule
export WaypointLogHelperModule
import org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper as WaypointRunnableLogHelperModule
export WaypointRunnableLogHelperModule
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
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/game/layer/RTSLayer2LogHelper as RTSLayer2LogHelperModule
export RTSLayer2LogHelperModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule

type
    NullPathFindingLayer* = ref object of PathFindingLayerInterface

proc newNullPathFindingLayer*(): NullPathFindingLayer
method getName*(this: NullPathFindingLayer): string {.discardable.}
method getEndGeographicMapCellPositionList*(this: NullPathFindingLayer): BasicArrayList {.discardable.}
method shouldHandleStartSameAsEnd*(this: NullPathFindingLayer): bool {.discardable.}
method getGeographicMapCellPositionArea*(this: NullPathFindingLayer): GeographicMapCellPositionAreaBase {.discardable.}
method getHudPaintable*(this: NullPathFindingLayer): SelectionHudPaintable {.discardable.}
method handleCost*(this: NullPathFindingLayer, ownerLayer: PathFindingLayerInterface)
method getParentLayer*(this: NullPathFindingLayer): PathFindingLayerInterface {.discardable.}
method getRTSLayer2LogHelper*(this: NullPathFindingLayer): RTSLayer2LogHelper {.discardable.}
method setTarget*(this: NullPathFindingLayer, targetGameLayer: PathFindingLayerInterface)
method init*(this: NullPathFindingLayer, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPositionBasicArrayList: BasicArrayList)
method getMoveOutOfBuildAreaPath*(this: NullPathFindingLayer, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.}
method setClosestGeographicMapCellHistory*(this: NullPathFindingLayer, pathsList: BasicArrayList)
method teleportTo*(this: NullPathFindingLayer, geographicMapCellPosition: GeographicMapCellPosition)
method setLoad*(this: NullPathFindingLayer, resource: int32)
method getSurroundingGeographicMapCellPositionList*(this: NullPathFindingLayer): BasicArrayList {.discardable.}
method isSelected*(this: NullPathFindingLayer): bool {.discardable.}
method shouldAddWaypointFromBuilding*(this: NullPathFindingLayer): bool {.discardable.}
method isShowMoreCaptionStates*(this: NullPathFindingLayer): bool {.discardable.}
method trackTo*(this: NullPathFindingLayer, reason: string)
method trackToDXY*(this: NullPathFindingLayer, dx: int32, dy: int32)
method buildingChase*(this: NullPathFindingLayer, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.discardable.}
method getTrackingEvent*(this: NullPathFindingLayer): TrackingEvent {.discardable.}
method allStop*(this: NullPathFindingLayer)
method isWaypointListEmptyOrOnlyTargets*(this: NullPathFindingLayer): bool {.discardable.}
method getCurrentGeographicMapCellPosition*(this: NullPathFindingLayer): GeographicMapCellPosition {.discardable.}
method getTopLeftGeographicMapCellPosition*(this: NullPathFindingLayer): GeographicMapCellPosition {.discardable.}
method getCaptionAnimationHelper*(this: NullPathFindingLayer): CaptionAnimationHelperBase {.discardable.}
method getWaypointBehavior*(this: NullPathFindingLayer): WaypointBehaviorBase {.discardable.}
method getWaypointLogHelper*(this: NullPathFindingLayer): WaypointLogHelper {.discardable.}
method getWaypoint2LogHelper*(this: NullPathFindingLayer): Waypoint2LogHelper {.discardable.}
method getWaypointRunnableLogHelper*(this: NullPathFindingLayer): WaypointRunnableLogHelper {.discardable.}
method getGroupInterface*(this: NullPathFindingLayer): JArray[Group] {.discardable.}
method isDestroyed*(this: NullPathFindingLayer): bool {.discardable.}
method getSourceId*(this: NullPathFindingLayer): int32 {.discardable.}


var NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticValue: NullPathFindingLayer
var NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticSet = false
var NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticFailed = false
proc NULL_PATH_FINDING_LAYERStatic*(t: typedesc[NullPathFindingLayer]): NullPathFindingLayer =
    if not NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticSet:
        NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticSet = true
        try:
            NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticValue = newNullPathFindingLayer()
        except JException:
            NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticFailed = true
            raise
    elif NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullPathFindingLayer")
    NullPathFindingLayer_NULL_PATH_FINDING_LAYERStaticValue


proc initNullPathFindingLayer*(this: NullPathFindingLayer) =
    discard

proc newNullPathFindingLayer*(): NullPathFindingLayer =
    result = jnewNamed(NullPathFindingLayer(), "org.allbinary.game.layer.NullPathFindingLayer")
    initNullPathFindingLayer(result)

method getName*(this: NullPathFindingLayer): string {.discardable.} =
        raise newJException("RuntimeException", "")

method getEndGeographicMapCellPositionList*(this: NullPathFindingLayer): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method shouldHandleStartSameAsEnd*(this: NullPathFindingLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getGeographicMapCellPositionArea*(this: NullPathFindingLayer): GeographicMapCellPositionAreaBase {.discardable.} =
        raise newJException("RuntimeException", "")

method getHudPaintable*(this: NullPathFindingLayer): SelectionHudPaintable {.discardable.} =
        raise newJException("RuntimeException", "")

method handleCost*(this: NullPathFindingLayer, ownerLayer: PathFindingLayerInterface) =
        raise newJException("RuntimeException", "")

method getParentLayer*(this: NullPathFindingLayer): PathFindingLayerInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getRTSLayer2LogHelper*(this: NullPathFindingLayer): RTSLayer2LogHelper {.discardable.} =
        raise newJException("RuntimeException", "")

method setTarget*(this: NullPathFindingLayer, targetGameLayer: PathFindingLayerInterface) =
        raise newJException("RuntimeException", "")

method init*(this: NullPathFindingLayer, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPositionBasicArrayList: BasicArrayList) =
        raise newJException("RuntimeException", "")

method getMoveOutOfBuildAreaPath*(this: NullPathFindingLayer, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method setClosestGeographicMapCellHistory*(this: NullPathFindingLayer, pathsList: BasicArrayList) =
        raise newJException("RuntimeException", "")

method teleportTo*(this: NullPathFindingLayer, geographicMapCellPosition: GeographicMapCellPosition) =
        raise newJException("RuntimeException", "")

method setLoad*(this: NullPathFindingLayer, resource: int32) =
        raise newJException("RuntimeException", "")

method getSurroundingGeographicMapCellPositionList*(this: NullPathFindingLayer): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method isSelected*(this: NullPathFindingLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method shouldAddWaypointFromBuilding*(this: NullPathFindingLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method isShowMoreCaptionStates*(this: NullPathFindingLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method trackTo*(this: NullPathFindingLayer, reason: string) =
        raise newJException("RuntimeException", "")

method trackToDXY*(this: NullPathFindingLayer, dx: int32, dy: int32) =
        raise newJException("RuntimeException", "")

method buildingChase*(this: NullPathFindingLayer, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getTrackingEvent*(this: NullPathFindingLayer): TrackingEvent {.discardable.} =
        raise newJException("RuntimeException", "")

method allStop*(this: NullPathFindingLayer) =
        raise newJException("RuntimeException", "")

method isWaypointListEmptyOrOnlyTargets*(this: NullPathFindingLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getCurrentGeographicMapCellPosition*(this: NullPathFindingLayer): GeographicMapCellPosition {.discardable.} =
        raise newJException("RuntimeException", "")

method getTopLeftGeographicMapCellPosition*(this: NullPathFindingLayer): GeographicMapCellPosition {.discardable.} =
        raise newJException("RuntimeException", "")

method getCaptionAnimationHelper*(this: NullPathFindingLayer): CaptionAnimationHelperBase {.discardable.} =
        raise newJException("RuntimeException", "")

method getWaypointBehavior*(this: NullPathFindingLayer): WaypointBehaviorBase {.discardable.} =
        raise newJException("RuntimeException", "")

method getWaypointLogHelper*(this: NullPathFindingLayer): WaypointLogHelper {.discardable.} =
        raise newJException("RuntimeException", "")

method getWaypoint2LogHelper*(this: NullPathFindingLayer): Waypoint2LogHelper {.discardable.} =
        raise newJException("RuntimeException", "")

method getWaypointRunnableLogHelper*(this: NullPathFindingLayer): WaypointRunnableLogHelper {.discardable.} =
        raise newJException("RuntimeException", "")

method getGroupInterface*(this: NullPathFindingLayer): JArray[Group] {.discardable.} =
        raise newJException("RuntimeException", "")

method isDestroyed*(this: NullPathFindingLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getSourceId*(this: NullPathFindingLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckNullPathFindingLayer() {.used.} =
        discard NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic


when defined(jClinits):
    proc jclinitNullPathFindingLayer*() =
        discard NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic


