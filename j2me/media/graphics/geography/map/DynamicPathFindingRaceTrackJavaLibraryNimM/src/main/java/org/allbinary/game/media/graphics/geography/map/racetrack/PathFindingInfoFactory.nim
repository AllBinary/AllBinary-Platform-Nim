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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory as BasePathFindingInfoFactoryModule
export BasePathFindingInfoFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapGraph as BasicGeographicMapGraphModule
export BasicGeographicMapGraphModule
import org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapPathFinder as BasicGeographicMapPathFinderModule
export BasicGeographicMapPathFinderModule
import org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorFactoryBase as PathFinderGraphVisitorFactoryBaseModule
export PathFinderGraphVisitorFactoryBaseModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule

type
    PathFindingInfoFactory* = ref object of BasePathFindingInfoFactory
        MAX_DIRECTIONS*: int32
        pathFindingInfo*: PathFindingInfo
        basicGeographicMapGraph*: BasicGeographicMapGraph
        basicGeographicMapPathFinder*: BasicGeographicMapPathFinder
        pathFinderGraphVisitorFactoryInterface*: PathFinderGraphVisitorFactoryBase

proc newPathFindingInfoFactory*(pathFinderGraphVisitorFactoryInterface: PathFinderGraphVisitorFactoryBase, max: int32): PathFindingInfoFactory
proc initPathFindingInfoFactory*(this: PathFindingInfoFactory, pathFinderGraphVisitorFactoryInterface: PathFinderGraphVisitorFactoryBase, max: int32)
proc getInstance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory {.discardable.}
proc initMax*(t: typedesc[PathFindingInfoFactory], max: int32)
method getInstancePathFindingInfo*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, mapArray: JArray[JArray[int32]]): PathFindingInfo {.discardable.}
method init*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]])
method buildPathFindingNodesForCellPosition*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]], cellPosition: GeographicMapCellPosition) {.base.}
method buildPathFindingNodes*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) {.base.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil as BasicGeographicMapUtilModule
export BasicGeographicMapUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory as RaceTrackRoadsGeographicMapCellHistoryFactoryModule
export RaceTrackRoadsGeographicMapCellHistoryFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase as PathFindingNodeCostInfoFactoryBaseModule
export PathFindingNodeCostInfoFactoryBaseModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory as PathFindingNodeCostInfoFactoryModule
export PathFindingNodeCostInfoFactoryModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule
import org/allbinary/game/media/graphics/geography/map/racetrack/SimplePathFinderGraphVisitorFactory as SimplePathFinderGraphVisitorFactoryModule
export SimplePathFinderGraphVisitorFactoryModule

var PathFindingInfoFactory_instanceValue: PathFindingInfoFactory
var PathFindingInfoFactory_instanceSet = false
var PathFindingInfoFactory_instanceFailed = false
proc instance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory =
    if not PathFindingInfoFactory_instanceSet:
        PathFindingInfoFactory_instanceSet = true
        try:
            PathFindingInfoFactory_instanceValue = nil
        except JException:
            PathFindingInfoFactory_instanceFailed = true
            raise
    elif PathFindingInfoFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingInfoFactory")
    PathFindingInfoFactory_instanceValue
proc `instance=`*(t: typedesc[PathFindingInfoFactory], value: PathFindingInfoFactory) =
    PathFindingInfoFactory_instanceSet = true
    PathFindingInfoFactory_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsPathFindingInfoFactory(this: PathFindingInfoFactory) =
    this.MAX_DIRECTIONS = 4
    
    
    
    
    discard

proc getInstance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory {.discardable.} =
        return PathFindingInfoFactory.instance

proc initMax*(t: typedesc[PathFindingInfoFactory], max: int32) =
        PathFindingInfoFactory.instance = newPathFindingInfoFactory(newSimplePathFinderGraphVisitorFactory(1, 1, Integer.MAX_VALUE), max)

proc initPathFindingInfoFactory*(this: PathFindingInfoFactory, pathFinderGraphVisitorFactoryInterface: PathFinderGraphVisitorFactoryBase, max: int32) =
        initBasePathFindingInfoFactory(this)
        this.initFieldsPathFindingInfoFactory()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        PreLogUtil.put("Using Dynamic Path Finding", this, commonStrings.GET_INSTANCE)
        this.basicGeographicMapPathFinder = newBasicGeographicMapPathFinder(max)
        this.pathFindingInfo = newPathFindingInfo(newPathFindingNodeCostInfoFactory(max), newBasicArrayListS(1), newBasicArrayListS(1))
        this.basicGeographicMapGraph = newBasicGeographicMapGraph(PathFindingNodeCostInfoFactory(JObject(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface())))
        this.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface

proc newPathFindingInfoFactory*(pathFinderGraphVisitorFactoryInterface: PathFinderGraphVisitorFactoryBase, max: int32): PathFindingInfoFactory =
    result = jnewNamed(PathFindingInfoFactory(), "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory")
    initPathFindingInfoFactory(result, pathFinderGraphVisitorFactoryInterface, max)

method getInstancePathFindingInfo*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, mapArray: JArray[JArray[int32]]): PathFindingInfo {.discardable.} =
        let pathFindingInfo: PathFindingInfo = newPathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), newBasicArrayListS(1), newBasicArrayListS(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init()
        this.init(geographicMapInterface, pathFindingInfo, mapArray)
        this.basicGeographicMapPathFinder.init(geographicMapInterface, this.basicGeographicMapGraph, this.pathFinderGraphVisitorFactoryInterface.getInstance(geographicMapInterface))
        pathFindingInfo.setPathFinder(this.basicGeographicMapPathFinder)
        return pathFindingInfo

method init*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) =
        jSuperStatement(procCall(BasePathFindingInfoFactory(this).init(geographicMapInterface, pathFindingInfo, mapArray)))
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray)

method buildPathFindingNodesForCellPosition*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]], cellPosition: GeographicMapCellPosition) {.base.} =
        let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        let cellTypeId: int32 = mapArray[cellPosition.getRow()][cellPosition.getColumn()]
        let geographicMapCellType: GeographicMapCellType = GeographicMapCellTypeFactory.getInstance().get(geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId))
        let raceTrackGeographicMapCellType: RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(JObject(geographicMapCellType))
        let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        let pathFindingNodeCostInfoFactoryInterface: PathFindingNodeCostInfoFactoryBase = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface()
        let basicGeographicMapUtil: BasicGeographicMapUtil = BasicGeographicMapUtil.getInstance()
        var row: int32 = 0
        var column: int32 = 0
        var goingToGeographicMapCellPosition: GeographicMapCellPosition = nil
        var costFromStart: int32 = 0
        var costToEnd: int32 = 0
        block:
            var index: int32 = 0
            while index < this.MAX_DIRECTIONS:
                defer: index = index +% 1
                row = basicGeographicMapUtil.getBorderingRow(index, cellPosition)
                column = basicGeographicMapUtil.getBorderingColumn(index, cellPosition)
                if row < allBinaryTiledLayer.getRows() and column < allBinaryTiledLayer.getColumns() and row >= 0 and column >= 0:
                    goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row)
                    costFromStart = raceTrackGeographicMapCellType.getTravelCost()
                    costToEnd = costFromStart
                    pathFindingNodeCostInfoFactoryInterface.create(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd)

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


when declared(newPathFindingInfoFactoryHook2):
    newPathFindingInfoFactoryHook2 = proc (pathFinderGraphVisitorFactoryInterface: PathFinderGraphVisitorFactoryBase, max: int32): BasePathFindingInfoFactory = newPathFindingInfoFactory(pathFinderGraphVisitorFactoryInterface, max)

