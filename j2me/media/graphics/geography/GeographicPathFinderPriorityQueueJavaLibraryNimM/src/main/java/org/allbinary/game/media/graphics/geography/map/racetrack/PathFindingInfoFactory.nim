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
# package org.allbinary.game.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory as BasePathFindingInfoFactoryModule
export BasePathFindingInfoFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathFinder as PathFinderModule
export PathFinderModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule

#1.4.2
type
    PathFindingInfoFactory* = ref object of BasePathFindingInfoFactory
        pathFindingInfo*: PathFindingInfo
        pathFinder*: PathFinder

proc newPathFindingInfoFactory*(): PathFindingInfoFactory
proc initPathFindingInfoFactory*(this: PathFindingInfoFactory)
proc getInstance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory {.discardable.}
proc initMax*(t: typedesc[PathFindingInfoFactory], max: int32)
method getInstancePathFindingInfo*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, mapArray: JArray[JArray[int32]]): PathFindingInfo {.discardable.}
method init*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]])
method buildPathFindingNodesForCellPosition*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]], cellPosition: GeographicMapCellPosition) {.base.}
method buildPathFindingNodes*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) {.base.}

var PathFindingInfoFactory_MAXValue: int32
var PathFindingInfoFactory_MAXSet = false
var PathFindingInfoFactory_MAXFailed = false
proc MAX*(t: typedesc[PathFindingInfoFactory]): int32 =
    if not PathFindingInfoFactory_MAXSet:
        PathFindingInfoFactory_MAXSet = true
        try:
            PathFindingInfoFactory_MAXValue = 32768
        except JException:
            PathFindingInfoFactory_MAXFailed = true
            raise
    elif PathFindingInfoFactory_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingInfoFactory")
    PathFindingInfoFactory_MAXValue
proc `MAX=`*(t: typedesc[PathFindingInfoFactory], value: int32) =
    PathFindingInfoFactory_MAXSet = true
    PathFindingInfoFactory_MAXValue = value

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory as RaceTrackRoadsGeographicMapCellHistoryFactoryModule
export RaceTrackRoadsGeographicMapCellHistoryFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory as PathFindingNodeCostInfoFactoryModule
export PathFindingNodeCostInfoFactoryModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule

var PathFindingInfoFactory_instanceValue: PathFindingInfoFactory
var PathFindingInfoFactory_instanceSet = false
var PathFindingInfoFactory_instanceFailed = false
proc instance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory =
    if not PathFindingInfoFactory_instanceSet:
        PathFindingInfoFactory_instanceSet = true
        try:
            PathFindingInfoFactory_instanceValue = newPathFindingInfoFactory()
        except JException:
            PathFindingInfoFactory_instanceFailed = true
            raise
    elif PathFindingInfoFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingInfoFactory")
    PathFindingInfoFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPathFindingInfoFactory(this: PathFindingInfoFactory) =
    
    
    discard

proc getInstance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory {.discardable.} =
        return PathFindingInfoFactory.instance

proc initMax*(t: typedesc[PathFindingInfoFactory], max: int32) =
        PathFindingInfoFactory.MAX = max

proc initPathFindingInfoFactory*(this: PathFindingInfoFactory) =
        initBasePathFindingInfoFactory(this)
        this.initFieldsPathFindingInfoFactory()
        this.pathFindingInfo = newPathFindingInfo(newPathFindingNodeCostInfoFactory(PathFindingInfoFactory.MAX), newBasicArrayListS(1), newBasicArrayListS(1))
        this.pathFinder = newPathFinder()

proc newPathFindingInfoFactory*(): PathFindingInfoFactory =
    result = jnewNamed(PathFindingInfoFactory(), "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory")
    initPathFindingInfoFactory(result)

method getInstancePathFindingInfo*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, mapArray: JArray[JArray[int32]]): PathFindingInfo {.discardable.} =
        let pathFindingInfo: PathFindingInfo = newPathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), newBasicArrayListS(1), newBasicArrayListS(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init()
        this.init(geographicMapInterface, pathFindingInfo, mapArray)
        this.pathFinder.init(geographicMapInterface)
        pathFindingInfo.setPathFinder(this.pathFinder)
        return pathFindingInfo

method init*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) =
        jSuperStatement(procCall(BasePathFindingInfoFactory(this).init(geographicMapInterface, pathFindingInfo, mapArray)))
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray)

method buildPathFindingNodesForCellPosition*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]], cellPosition: GeographicMapCellPosition) {.base.} =
        discard

method buildPathFindingNodes*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) {.base.} =
        let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        let totalColumns: int32 = allBinaryTiledLayer.getColumns()
        let totalRows: int32 = allBinaryTiledLayer.getRows()
        block:
            var column: int32 = 0
            while column < totalColumns:
                defer: column = column +% 1
                block:
                    var row: int32 = 0
                    while row < totalRows:
                        defer: row = row +% 1
                        this.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt(column, row))

when defined(jStaticCheck):
    proc jStaticCheckPathFindingInfoFactory() {.used.} =
        discard PathFindingInfoFactory.getInstance()
        PathFindingInfoFactory.initMax(default(int32))
        discard PathFindingInfoFactory.instance


when defined(jClinits):
    proc jclinitPathFindingInfoFactory*() =
        discard PathFindingInfoFactory.instance


when declared(newPathFindingInfoFactoryHook0):
    newPathFindingInfoFactoryHook0 = proc (): BasePathFindingInfoFactory = newPathFindingInfoFactory()

