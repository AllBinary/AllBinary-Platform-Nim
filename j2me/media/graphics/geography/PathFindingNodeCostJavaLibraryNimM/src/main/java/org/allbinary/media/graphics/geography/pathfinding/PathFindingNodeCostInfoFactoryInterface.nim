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
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBaseInterface as PathFindingNodeCostInfoFactoryBaseInterfaceModule
export PathFindingNodeCostInfoFactoryBaseInterfaceModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo as PathFindingNodeCostInfoModule
export PathFindingNodeCostInfoModule

type
    PathFindingNodeCostInfoFactoryInterface* = ref object of PathFindingNodeCostInfoFactoryBaseInterface

proc newPathFindingNodeCostInfoFactoryInterface*(): PathFindingNodeCostInfoFactoryInterface = PathFindingNodeCostInfoFactoryInterface()



method getInstance*(this: PathFindingNodeCostInfoFactoryInterface, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64): PathFindingNodeCostInfo {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getInstance*(this: PathFindingNodeCostInfoFactoryInterface, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): PathFindingNodeCostInfo {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getTotalCost*(this: PathFindingNodeCostInfoFactoryInterface, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotalCost")

