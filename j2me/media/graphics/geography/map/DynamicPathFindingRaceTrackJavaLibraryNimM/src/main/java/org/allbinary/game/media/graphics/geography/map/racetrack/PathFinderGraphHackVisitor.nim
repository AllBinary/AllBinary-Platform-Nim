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
import org/jgrapht/GraphPath as GraphPathModule
export GraphPathModule
import org/jgrapht/graph/DefaultWeightedEdge as DefaultWeightedEdgeModule
export DefaultWeightedEdgeModule
import org/jgrapht/graph/SimpleWeightedGraph as SimpleWeightedGraphModule
export SimpleWeightedGraphModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/game/media/graphics/geography/map/racetrack/BasePathFinderGraphVisitor as BasePathFinderGraphVisitorModule
export BasePathFinderGraphVisitorModule

type
    PathFinderGraphHackVisitor* = ref object of BasePathFinderGraphVisitor
        logUtil*: LogUtil

proc newPathFinderGraphHackVisitor*(geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphHackVisitor
proc initPathFinderGraphHackVisitor*(this: PathFinderGraphHackVisitor, geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32)
method visit*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList)
method fixStart*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph, startPathFindingNodeList: BasicArrayList) {.base.}
method fixEnd*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph, endPathFindingNodeList: BasicArrayList) {.base.}
method fixOverPassEdges*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph) {.base.}
method fixPath*(this: PathFinderGraphHackVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList)
method removeOverPassEdges*(this: PathFinderGraphHackVisitor, pathList: BasicArrayList) {.base.}
method isValid*(this: PathFinderGraphHackVisitor, graphPath: GraphPath): bool {.discardable.}

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil as BasicGeographicMapUtilModule
export BasicGeographicMapUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap as RaceTrackGeographicMapModule
export RaceTrackGeographicMapModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNode as PathFindingNodeModule
export PathFindingNodeModule


# Java field initializers run after the base initializer
proc initFieldsPathFinderGraphHackVisitor(this: PathFinderGraphHackVisitor) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initPathFinderGraphHackVisitor*(this: PathFinderGraphHackVisitor, geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32) =
        initBasePathFinderGraphVisitor(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        this.initFieldsPathFinderGraphHackVisitor()

proc newPathFinderGraphHackVisitor*(geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphHackVisitor =
    result = jnewNamed(PathFinderGraphHackVisitor(), "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor")
    initPathFinderGraphHackVisitor(result, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

method visit*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList) =
        this.fixStart(graph, startPathFindingNodeList)
        this.fixEnd(graph, endPathFindingNodeList)
        this.fixOverPassEdges(graph)

method fixStart*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph, startPathFindingNodeList: BasicArrayList) {.base.} =
        var geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory()
        var tiledLayer: AllBinaryTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        block:
            var index: int32 = startPathFindingNodeList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var startPathFindingNode: PathFindingNode = PathFindingNode(JObject(startPathFindingNodeList.get(index)))
                var geographicMapCellPosition: GeographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
                var column: int32 = geographicMapCellPosition.getColumn()
                var row: int32 = geographicMapCellPosition.getRow()
                var nextRow: int32 = row +% 1
                if tiledLayer.isOnTileLayer(column, nextRow):
                    var geographicMapCellPositionNeighbor: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, nextRow)
                    graph.removeEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor)

method fixEnd*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph, endPathFindingNodeList: BasicArrayList) {.base.} =
        var geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory()
        var tiledLayer: AllBinaryTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        block:
            var index: int32 = endPathFindingNodeList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var endPathFindingNode: PathFindingNode = PathFindingNode(JObject(endPathFindingNodeList.get(index)))
                var geographicMapCellPosition: GeographicMapCellPosition = endPathFindingNode.geographicMapCellPosition
                graph.addVertex(geographicMapCellPosition)
                var column: int32 = geographicMapCellPosition.getColumn()
                var row: int32 = geographicMapCellPosition.getRow()
                var nextRow: int32 = row +% 1
                if tiledLayer.isOnTileLayer(column, nextRow):
                    var geographicMapCellPositionNeighbor: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, nextRow)
                    graph.addEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor)

method fixOverPassEdges*(this: PathFinderGraphHackVisitor, graph: SimpleWeightedGraph) {.base.} =
        var geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory()
        var raceTrackGeographicMap: RaceTrackGeographicMap = RaceTrackGeographicMap(JObject(this.geographicMapInterface))
        var CellPositionArray: JArray[CellPosition] = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray()
        block:
            var index: int32 = CellPositionArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                var overPassGeographicMapCellPosition: CellPosition = CellPositionArray[index]
                this.logUtil.putF(jstr(jstr(jstr("Fixing Over Pass: ") & jstr(overPassGeographicMapCellPosition.getColumn())) & jstr(", ")) & jstr(overPassGeographicMapCellPosition.getRow()), this, "fixOverPassEdges")
                var underPassGeographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow())
                var rightUnderPassGeographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() +% 1, overPassGeographicMapCellPosition.getRow())
                var leftUnderPassGeographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() -% 1, overPassGeographicMapCellPosition.getRow())
                graph.removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
                graph.removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
                graph.addVertex(overPassGeographicMapCellPosition)
                graph.addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
                graph.addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)

method fixPath*(this: PathFinderGraphHackVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList) =
        block:
            var index: int32 = startPathFindingNodeList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var endPathFindingNode: PathFindingNode = PathFindingNode(JObject(endPathFindingNodeList.get(index)))
                var startPathFindingNode: PathFindingNode = PathFindingNode(JObject(startPathFindingNodeList.get(index)))
                if BasicGeographicMapUtil.getInstance().isSameCellPosition(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition):
                    if pathList.remove(endPathFindingNode.geographicMapCellPosition):
                        pathList.remove(startPathFindingNode.geographicMapCellPosition)
                        pathList.addAt(0, startPathFindingNode.geographicMapCellPosition)
        this.removeOverPassEdges(pathList)

method removeOverPassEdges*(this: PathFinderGraphHackVisitor, pathList: BasicArrayList) {.base.} =
        var geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory()
        var raceTrackGeographicMap: RaceTrackGeographicMap = RaceTrackGeographicMap(JObject(this.geographicMapInterface))
        var CellPositionArray: JArray[CellPosition] = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray()
        block:
            var index: int32 = CellPositionArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                var overPassGeographicMapCellPosition: CellPosition = CellPositionArray[index]
                var underPassGeographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow())
                var indexOf: int32 = pathList.indexOf(overPassGeographicMapCellPosition)
                if indexOf != -1:
                    pathList.set(indexOf, underPassGeographicMapCellPosition)

method isValid*(this: PathFinderGraphHackVisitor, graphPath: GraphPath): bool {.discardable.} =
        if graphPath.getEdgeList().size() > this.edgeMinimum and graphPath.getWeight() < this.maxPathWeight and graphPath.getWeight() > this.minPathWeight:
            return true
        else:
            return false

when declared(newPathFinderGraphHackVisitorHook4):
    newPathFinderGraphHackVisitorHook4 = proc (geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): BasePathFinderGraphVisitor = newPathFinderGraphHackVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

