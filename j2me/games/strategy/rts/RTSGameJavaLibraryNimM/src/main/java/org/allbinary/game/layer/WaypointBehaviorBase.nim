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
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/game/layer/waypoint/WaypointBase as WaypointBaseModule
export WaypointBaseModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/tick/TickableInterface as TickableInterfaceModule
export TickableInterfaceModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    WaypointBehaviorBase* = ref object of TickableInterface
        ownedWaypointList*: BasicArrayList
        waypointOverridesAttacking*: bool
        waypoint*: WaypointBase
        steeringVisitorList*: BasicArrayList

proc newWaypointBehaviorBase*(): WaypointBehaviorBase
proc initWaypointBehaviorBase*(this: WaypointBehaviorBase)
method getName*(this: WaypointBehaviorBase): string {.discardable.}
method isRunning*(this: WaypointBehaviorBase): bool {.base, discardable.}
method processTick*(this: WaypointBehaviorBase, allBinaryLayerManager: AllBinaryLayerManager)
method getOwnedWaypointList*(this: WaypointBehaviorBase): BasicArrayList {.base, discardable.}
method getWaypoint*(this: WaypointBehaviorBase): WaypointBase {.base, discardable.}
method setWaypoint*(this: WaypointBehaviorBase, waypoint: WaypointBase) {.base.}
method getSteeringVisitorList*(this: WaypointBehaviorBase): BasicArrayList {.base, discardable.}
method getMovementLogicAsString*(this: WaypointBehaviorBase): string {.base, discardable.}
method isWaypointListEmptyOrOnlyTargets*(this: WaypointBehaviorBase): bool {.base, discardable.}
method isInSensorRange*(this: WaypointBehaviorBase, layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int32): bool {.base, discardable.}
method getCurrentTargetLayerInterface*(this: WaypointBehaviorBase): CollidableDestroyableDamageableLayer {.base, discardable.}
method getCurrentTargetingStateString*(this: WaypointBehaviorBase): string {.base, discardable.}
method isTrackingWaypoint*(this: WaypointBehaviorBase): bool {.base, discardable.}
method getCurrentPathGeographicMapCellPosition*(this: WaypointBehaviorBase): GeographicMapCellPosition {.base, discardable.}
method getCurrentGeographicMapCellHistory*(this: WaypointBehaviorBase): GeographicMapCellHistory {.base, discardable.}
method isWaypointOverridesAttacking*(this: WaypointBehaviorBase): bool {.base, discardable.}
method getNextUnvisitedPathGeographicMapCellPosition*(this: WaypointBehaviorBase): GeographicMapCellPosition {.base, discardable.}
method needToMove*(this: WaypointBehaviorBase): bool {.base, discardable.}
method setWaypointPathsList*(this: WaypointBehaviorBase, waypointPathsList: BasicArrayList) {.base.}
method getWaypointPathsList*(this: WaypointBehaviorBase): BasicArrayList {.base, discardable.}
method setTarget*(this: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface) {.base.}
method setTargetWithDistance*(this: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.}
method clearTarget*(this: WaypointBehaviorBase) {.base.}
method updatePathOnTargetMove*(this: WaypointBehaviorBase, reason: string) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule


# Java field initializers run after the base initializer
proc initFieldsWaypointBehaviorBase(this: WaypointBehaviorBase) =
    
    this.waypointOverridesAttacking = true
    this.waypoint = WaypointBase.NULL_WAYPOINT_BASE
    this.steeringVisitorList = newBasicArrayListD()
    discard

proc initWaypointBehaviorBase*(this: WaypointBehaviorBase) =
        this.initFieldsWaypointBehaviorBase()
        this.ownedWaypointList = newBasicArrayListS(1)

proc newWaypointBehaviorBase*(): WaypointBehaviorBase =
    result = jnewNamed(WaypointBehaviorBase(), "org.allbinary.game.layer.WaypointBehaviorBase")
    initWaypointBehaviorBase(result)

method getName*(this: WaypointBehaviorBase): string {.discardable.} =
        return jClassName(this)

method isRunning*(this: WaypointBehaviorBase): bool {.base, discardable.} =
        return false

method processTick*(this: WaypointBehaviorBase, allBinaryLayerManager: AllBinaryLayerManager) =
        discard

method getOwnedWaypointList*(this: WaypointBehaviorBase): BasicArrayList {.base, discardable.} =
        return this.ownedWaypointList

method getWaypoint*(this: WaypointBehaviorBase): WaypointBase {.base, discardable.} =
        return this.waypoint

method setWaypoint*(this: WaypointBehaviorBase, waypoint: WaypointBase) {.base.} =
        this.waypoint = waypoint

method getSteeringVisitorList*(this: WaypointBehaviorBase): BasicArrayList {.base, discardable.} =
        return this.steeringVisitorList

method getMovementLogicAsString*(this: WaypointBehaviorBase): string {.base, discardable.} =
        raise newJException("RuntimeException", "")

method isWaypointListEmptyOrOnlyTargets*(this: WaypointBehaviorBase): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

method isInSensorRange*(this: WaypointBehaviorBase, layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int32): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getCurrentTargetLayerInterface*(this: WaypointBehaviorBase): CollidableDestroyableDamageableLayer {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getCurrentTargetingStateString*(this: WaypointBehaviorBase): string {.base, discardable.} =
        raise newJException("RuntimeException", "")

method isTrackingWaypoint*(this: WaypointBehaviorBase): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getCurrentPathGeographicMapCellPosition*(this: WaypointBehaviorBase): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getCurrentGeographicMapCellHistory*(this: WaypointBehaviorBase): GeographicMapCellHistory {.base, discardable.} =
        raise newJException("RuntimeException", "")

method isWaypointOverridesAttacking*(this: WaypointBehaviorBase): bool {.base, discardable.} =
        return this.waypointOverridesAttacking

method getNextUnvisitedPathGeographicMapCellPosition*(this: WaypointBehaviorBase): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("RuntimeException", "")

method needToMove*(this: WaypointBehaviorBase): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

method setWaypointPathsList*(this: WaypointBehaviorBase, waypointPathsList: BasicArrayList) {.base.} =
        raise newJException("RuntimeException", "")

method getWaypointPathsList*(this: WaypointBehaviorBase): BasicArrayList {.base, discardable.} =
        raise newJException("RuntimeException", "")

method setTarget*(this: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface) {.base.} =
        raise newJException("RuntimeException", "")

method setTargetWithDistance*(this: WaypointBehaviorBase, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int32) {.base.} =
        raise newJException("RuntimeException", "")

method clearTarget*(this: WaypointBehaviorBase) {.base.} =
        raise newJException("RuntimeException", "")

method updatePathOnTargetMove*(this: WaypointBehaviorBase, reason: string) {.base.} =
        discard

