#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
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
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    PathFindingNodeCostInfoFactoryBaseInterface* = ref object of JObject

proc newPathFindingNodeCostInfoFactoryBaseInterface*(): PathFindingNodeCostInfoFactoryBaseInterface = PathFindingNodeCostInfoFactoryBaseInterface()



method create*(this: PathFindingNodeCostInfoFactoryBaseInterface, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64) {.base.} =
        raise newJException("AbstractMethodError", "create")

method getTotalCost*(this: PathFindingNodeCostInfoFactoryBaseInterface, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotalCost")

