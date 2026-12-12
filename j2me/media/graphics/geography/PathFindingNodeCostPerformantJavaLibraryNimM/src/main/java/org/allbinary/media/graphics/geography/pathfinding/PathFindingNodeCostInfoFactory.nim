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

type
    PathFindingNodeCostInfoFactory* = ref object of PathFindingNodeCostInfoFactoryBase

proc newPathFindingNodeCostInfoFactory*(max: int32): PathFindingNodeCostInfoFactory
proc initPathFindingNodeCostInfoFactory*(this: PathFindingNodeCostInfoFactory, max: int32)
method create*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, goingToGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64)
method getTotalCost*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.discardable.}

import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule


proc initPathFindingNodeCostInfoFactory*(this: PathFindingNodeCostInfoFactory, max: int32) =
        initPathFindingNodeCostInfoFactoryBase(this)
        discard
        discard

proc newPathFindingNodeCostInfoFactory*(max: int32): PathFindingNodeCostInfoFactory =
    result = jnewNamed(PathFindingNodeCostInfoFactory(), "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory")
    initPathFindingNodeCostInfoFactory(result, max)

method create*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, goingToGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition, costFromStart: int64, costToEnd: int64) =
        discard

method getTotalCost*(this: PathFindingNodeCostInfoFactory, geographicMapInterface: BasicGeographicMap, comingFromGeographicMapCellPosition: GeographicMapCellPosition, geographicMapCellPosition: GeographicMapCellPosition): int64 {.discardable.} =
        let geographicMapCellType: GeographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition)
        let geographicMapCellType2: GeographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition)
        let raceTrackGeographicMapCellType: RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(JObject(geographicMapCellType))
        let raceTrackGeographicMapCellType2: RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(JObject(geographicMapCellType2))
        return int64(raceTrackGeographicMapCellType.getTravelCost()) +% int64(raceTrackGeographicMapCellType2.getTravelCost())

when declared(newPathFindingNodeCostInfoFactoryHook1):
    newPathFindingNodeCostInfoFactoryHook1 = proc (max: int32): PathFindingNodeCostInfoFactoryBase = newPathFindingNodeCostInfoFactory(max)

