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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule

type
    RaceTrackStartPointUtil* = ref object of JObject

proc newRaceTrackStartPointUtil*(): RaceTrackStartPointUtil
proc get*(t: typedesc[RaceTrackStartPointUtil], geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, index: int32): GPoint {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNode as PathFindingNodeModule
export PathFindingNodeModule


proc initRaceTrackStartPointUtil*(this: RaceTrackStartPointUtil) =
    discard

proc newRaceTrackStartPointUtil*(): RaceTrackStartPointUtil =
    result = jnewNamed(RaceTrackStartPointUtil(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil")
    initRaceTrackStartPointUtil(result)

proc get*(t: typedesc[RaceTrackStartPointUtil], geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, index: int32): GPoint {.discardable.} =
        let list: BasicArrayList = pathFindingInfo.getStartPathFindingNodeList()
        let startPathFindingNode: PathFindingNode = PathFindingNode(JObject(list.get(index)))
        let geographicMapCellPosition: GeographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
        let point: GPoint = geographicMapCellPosition.getPoint()
        return PointFactory.getInstance().createXY(point.getX(), point.getY() +% geographicMapInterface.getAllBinaryTiledLayer().getHalfCellHeight())

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackStartPointUtil() {.used.} =
        discard RaceTrackStartPointUtil.get(default(BasicGeographicMap), default(PathFindingInfo), default(int32))


