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
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase as PathFindingNodeCostInfoFactoryBaseModule
export PathFindingNodeCostInfoFactoryBaseModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo as PathFindingNodeCostInfoModule
export PathFindingNodeCostInfoModule

type
    PathFindingNodeCostInfoFactory* = ref object of PathFindingNodeCostInfoFactoryBase
        pathFindingNodeCostInfoAdjacencyList*: JArray[JArray[PathFindingNodeCostInfo]]

proc newPathFindingNodeCostInfoFactory*(max: int32): PathFindingNodeCostInfoFactory
proc initPathFindingNodeCostInfoFactory*(this: PathFindingNodeCostInfoFactory, max: int32)
method create*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, goingToGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64)
method getInstance*(this: PathFindingNodeCostInfoFactory, goingToGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64): PathFindingNodeCostInfo {.base, discardable.}
method getInstance*(this: PathFindingNodeCostInfoFactory, goingToFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): PathFindingNodeCostInfo {.base, discardable.}
method getTotalCost*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsPathFindingNodeCostInfoFactory(this: PathFindingNodeCostInfoFactory) =
    
    discard

proc initPathFindingNodeCostInfoFactory*(this: PathFindingNodeCostInfoFactory, max: int32) =
        initPathFindingNodeCostInfoFactoryBase(this)
        this.initFieldsPathFindingNodeCostInfoFactory()
        this.pathFindingNodeCostInfoAdjacencyList = newJArrayOf[JArray[PathFindingNodeCostInfo]](max, proc (): JArray[PathFindingNodeCostInfo] = newJArray[PathFindingNodeCostInfo](max, default(PathFindingNodeCostInfo)))

proc newPathFindingNodeCostInfoFactory*(max: int32): PathFindingNodeCostInfoFactory =
    result = jnewNamed(PathFindingNodeCostInfoFactory(), "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory")
    initPathFindingNodeCostInfoFactory(result, max)

method create*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, goingToGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64) =
        this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)

method getInstance*(this: PathFindingNodeCostInfoFactory, goingToGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64): PathFindingNodeCostInfo {.base, discardable.} =
        var pathFindingNodeCostInfo: PathFindingNodeCostInfo = this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition)
        if (jIsNil(pathFindingNodeCostInfo)):
            pathFindingNodeCostInfo = newPathFindingNodeCostInfo(costFromStart, costToEnd)
            pathFindingNodeCostInfo.setCalculatedTotalCost()
            this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToGeographicMapCellPosition.getId()] = pathFindingNodeCostInfo
            discard
        else:
            pathFindingNodeCostInfo.setCostFromStart(costFromStart)
            pathFindingNodeCostInfo.setCostToEnd(costToEnd)
            pathFindingNodeCostInfo.setCalculatedTotalCost()
        return pathFindingNodeCostInfo

method getInstance*(this: PathFindingNodeCostInfoFactory, goingToFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): PathFindingNodeCostInfo {.base, discardable.} =
        return this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToFromGeographicMapCellPosition.getId()]

method getTotalCost*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.discardable.} =
        return this.getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP

when declared(newPathFindingNodeCostInfoFactoryHook1):
    newPathFindingNodeCostInfoFactoryHook1 = proc (max: int32): PathFindingNodeCostInfoFactoryBase = newPathFindingNodeCostInfoFactory(max)

