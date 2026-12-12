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
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBaseInterface as PathFindingNodeCostInfoFactoryBaseInterfaceModule
export PathFindingNodeCostInfoFactoryBaseInterfaceModule

type
    PathFindingNodeCostInfoFactoryBase* = ref object of PathFindingNodeCostInfoFactoryBaseInterface

proc newPathFindingNodeCostInfoFactoryBase*(): PathFindingNodeCostInfoFactoryBase
method create*(this: PathFindingNodeCostInfoFactoryBase, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64)
method getTotalCost*(this: PathFindingNodeCostInfoFactoryBase, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.discardable.}


var PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue: PathFindingNodeCostInfoFactoryBase
var PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet = false
var PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEFailed = false
proc NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE*(t: typedesc[PathFindingNodeCostInfoFactoryBase]): PathFindingNodeCostInfoFactoryBase =
    if not PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet:
        PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet = true
        try:
            PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue = newPathFindingNodeCostInfoFactoryBase()
        except JException:
            PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEFailed = true
            raise
    elif PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingNodeCostInfoFactoryBase")
    PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue


proc initPathFindingNodeCostInfoFactoryBase*(this: PathFindingNodeCostInfoFactoryBase) =
    discard

proc newPathFindingNodeCostInfoFactoryBase*(): PathFindingNodeCostInfoFactoryBase =
    result = jnewNamed(PathFindingNodeCostInfoFactoryBase(), "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase")
    initPathFindingNodeCostInfoFactoryBase(result)

method create*(this: PathFindingNodeCostInfoFactoryBase, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64) =
        raise newJException("RuntimeException", "")

method getTotalCost*(this: PathFindingNodeCostInfoFactoryBase, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckPathFindingNodeCostInfoFactoryBase() {.used.} =
        discard PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE


when defined(jClinits):
    proc jclinitPathFindingNodeCostInfoFactoryBase*() =
        discard PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE


