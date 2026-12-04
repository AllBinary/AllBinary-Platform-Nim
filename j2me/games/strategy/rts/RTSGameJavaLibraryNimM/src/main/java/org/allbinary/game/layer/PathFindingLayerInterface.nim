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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/combat/destroy/DestroyableInterface as DestroyableInterfaceModule
export DestroyableInterfaceModule
import org/allbinary/game/identification/GroupInterfaceCompositeInterface as GroupInterfaceCompositeInterfaceModule
export GroupInterfaceCompositeInterfaceModule
import org/allbinary/game/input/GameKeyEventSourceInterface as GameKeyEventSourceInterfaceModule
export GameKeyEventSourceInterfaceModule
import org/allbinary/game/layer/waypoint/WaypointLayerInterface as WaypointLayerInterfaceModule
export WaypointLayerInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/game/layer/RTSLayer2LogHelper as RTSLayer2LogHelperModule
export RTSLayer2LogHelperModule

type
    PathFindingLayerInterface* = ref object of WaypointLayerInterface

converter jAsGameKeyEventSourceInterface*(value: PathFindingLayerInterface): GameKeyEventSourceInterface = cast[GameKeyEventSourceInterface](value)
converter jAsGroupInterfaceCompositeInterface*(value: PathFindingLayerInterface): GroupInterfaceCompositeInterface = cast[GroupInterfaceCompositeInterface](value)
converter jAsDestroyableInterface*(value: PathFindingLayerInterface): DestroyableInterface = cast[DestroyableInterface](value)
converter jAsNamedInterface*(value: PathFindingLayerInterface): NamedInterface = cast[NamedInterface](value)
proc newPathFindingLayerInterface*(): PathFindingLayerInterface = PathFindingLayerInterface()



method getEndGeographicMapCellPositionList*(this: PathFindingLayerInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEndGeographicMapCellPositionList")

method shouldHandleStartSameAsEnd*(this: PathFindingLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "shouldHandleStartSameAsEnd")

method getGeographicMapCellPositionArea*(this: PathFindingLayerInterface): GeographicMapCellPositionAreaBase {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGeographicMapCellPositionArea")

method getHudPaintable*(this: PathFindingLayerInterface): SelectionHudPaintable {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHudPaintable")

method handleCost*(this: PathFindingLayerInterface, ownerLayer: PathFindingLayerInterface) {.base.} =
        raise newJException("AbstractMethodError", "handleCost")

method getParentLayer*(this: PathFindingLayerInterface): PathFindingLayerInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getParentLayer")

method getRTSLayer2LogHelper*(this: PathFindingLayerInterface): RTSLayer2LogHelper {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRTSLayer2LogHelper")

method setTarget*(this: PathFindingLayerInterface, targetGameLayer: PathFindingLayerInterface) {.base.} =
        raise newJException("AbstractMethodError", "setTarget")

