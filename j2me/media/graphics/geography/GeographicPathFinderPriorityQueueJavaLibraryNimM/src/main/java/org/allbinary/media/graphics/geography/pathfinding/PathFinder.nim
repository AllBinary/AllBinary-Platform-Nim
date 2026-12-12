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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/math/MathUtil as MathUtilModule
export MathUtilModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/ABHashSet as ABHashSetModule
export ABHashSetModule
import org/allbinary/util/ABPriorityQueue as ABPriorityQueueModule
export ABPriorityQueueModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase as GeographicPathFinderBaseModule
export GeographicPathFinderBaseModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCost as PathFindingNodeCostModule
export PathFindingNodeCostModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNode as PathFindingNodeModule
export PathFindingNodeModule
import org/allbinary/media/graphics/geography/pathfinding/MultipassState as MultipassStateModule
export MultipassStateModule

type
    PathFinder* = ref object of GeographicPathFinderBase
        logUtil*: LogUtil
        basicArrayListUtil*: BasicArrayListUtil
        mathUtil*: MathUtil
        openPriorityQueue*: ABPriorityQueue
        closedSet*: ABHashSet
        geographicMapInterface*: JObject
        costArray*: JArray[JArray[PathFindingNodeCost]]

proc newPathFinder*(): PathFinder
method init*(this: PathFinder, geographicMapInterface: BasicGeographicMap) {.base.}
method searchTotalPath*(this: PathFinder, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32): BasicArrayList {.discardable.}
method searchTotalPathN*(this: PathFinder, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32, multipassState: MultipassState): BasicArrayList {.discardable.}
method search*(this: PathFinder, startPathFindingNode: PathFindingNode, endPathFindingNode: PathFindingNode): BasicArrayList {.base, discardable.}
method searchStart*(this: PathFinder, startPathFindingNode: PathFindingNode, endPathFindingNode: PathFindingNode, multipassState: MultipassState) {.base.}
method searchN*(this: PathFinder, startPathFindingNode: PathFindingNode, endPathFindingNode: PathFindingNode, multipassState: MultipassState): BasicArrayList {.base, discardable.}
method findPath*(this: PathFinder, start: GeographicMapCellPosition, target: GeographicMapCellPosition): BasicArrayList {.base, discardable.}
method findPathStart*(this: PathFinder, start: GeographicMapCellPosition, target: GeographicMapCellPosition, multipassState: MultipassState) {.base.}
method findPathEnd*(this: PathFinder, start: GeographicMapCellPosition, target: GeographicMapCellPosition, multipassState: MultipassState): BasicArrayList {.base, discardable.}
method extractPath*(this: PathFinder, start: GeographicMapCellPosition, current: PathFindingNodeCost): BasicArrayList {.base, discardable.}

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo as PathFindingNodeCostInfoModule
export PathFindingNodeCostInfoModule


# Java field initializers run after the base initializer
proc initFieldsPathFinder(this: PathFinder) =
    this.logUtil = LogUtil.getInstance()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    this.mathUtil = MathUtil.getInstance()
    this.openPriorityQueue = newABPriorityQueue()
    this.closedSet = newABHashSet()
    this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT
    this.costArray = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
    discard

proc initPathFinder*(this: PathFinder) =
    initGeographicPathFinderBase(this)
    this.initFieldsPathFinder()

proc newPathFinder*(): PathFinder =
    result = jnewNamed(PathFinder(), "org.allbinary.media.graphics.geography.pathfinding.PathFinder")
    initPathFinder(result)

method init*(this: PathFinder, geographicMapInterface: BasicGeographicMap) {.base.} =
        this.geographicMapInterface = geographicMapInterface
        let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        this.costArray = newJArrayOf[JArray[PathFindingNodeCost]](tiledLayer.getColumns(), proc (): JArray[PathFindingNodeCost] = newJArray[PathFindingNodeCost](tiledLayer.getRows(), default(PathFindingNodeCost)))
        let basicGeographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var node: PathFindingNodeCost = nil
        let sizeX: int32 = this.costArray.length
        let sizeY: int32 = this.costArray[0].length
        block:
            var column: int32 = 0
            while column < sizeX:
                defer: column = column +% 1
                block:
                    var row: int32 = 0
                    while row < sizeY:
                        defer: row = row +% 1
                        let geographicMapCellType: GeographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory.getAt(column, row))
                        let raceTrackGeographicMapCellType: RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(JObject(geographicMapCellType))
                        node = newPathFindingNodeCost(NullUtil.getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt(column, row), newPathFindingNodeCostInfo(int64(raceTrackGeographicMapCellType.getTravelCost()), int64(-1)))
                        this.costArray[column][row] = node

method searchTotalPath*(this: PathFinder, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32): BasicArrayList {.discardable.} =
        try:
            return this.search(PathFindingNode(JObject(startPathFindingNodeList.get(0))), PathFindingNode(JObject(endPathFindingNodeList.get(0))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "search", e)
            return this.basicArrayListUtil.getImmutableInstance()

method searchTotalPathN*(this: PathFinder, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32, multipassState: MultipassState): BasicArrayList {.discardable.} =
        if multipassState.step == 0:
            multipassState.step = multipassState.step +% 1
            discard
        elif multipassState.step == 1:
            this.searchStart(PathFindingNode(JObject(startPathFindingNodeList.get(0))), PathFindingNode(JObject(endPathFindingNodeList.get(0))), multipassState)
            discard
        elif multipassState.step == 2:
            return this.searchN(PathFindingNode(JObject(startPathFindingNodeList.get(0))), PathFindingNode(JObject(endPathFindingNodeList.get(0))), multipassState)
        return this.basicArrayListUtil.getImmutableInstance()

method search*(this: PathFinder, startPathFindingNode: PathFindingNode, endPathFindingNode: PathFindingNode): BasicArrayList {.base, discardable.} =
        let list: BasicArrayList = this.findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
        let pathList: BasicArrayList = newBasicArrayListD()
        pathList.add(list)
        return pathList

method searchStart*(this: PathFinder, startPathFindingNode: PathFindingNode, endPathFindingNode: PathFindingNode, multipassState: MultipassState) {.base.} =
        this.findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)

method searchN*(this: PathFinder, startPathFindingNode: PathFindingNode, endPathFindingNode: PathFindingNode, multipassState: MultipassState): BasicArrayList {.base, discardable.} =
        let list: BasicArrayList = this.findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
        if (jIsNil(list)):
            return this.basicArrayListUtil.getImmutableInstance()
        let pathList: BasicArrayList = newBasicArrayListD()
        pathList.add(list)
        multipassState.iteration = 0
        multipassState.step = 0
        return pathList

method findPath*(this: PathFinder, start: GeographicMapCellPosition, target: GeographicMapCellPosition): BasicArrayList {.base, discardable.} =
        this.openPriorityQueue.clear()
        this.closedSet.clear()
        var discoveryCalculation: int64 = 0
        var node: PathFindingNodeCost = nil
        let targetColumn: int32 = target.getColumn()
        let targetRow: int32 = target.getRow()
        let sizeX: int32 = this.costArray.length
        let sizeY: int32 = this.costArray[0].length
        block:
            var column: int32 = 0
            while column < sizeX:
                defer: column = column +% 1
                block:
                    var row: int32 = 0
                    while row < sizeY:
                        defer: row = row +% 1
                        discoveryCalculation = int64(this.mathUtil.abs(column -% targetColumn)) +% int64(this.mathUtil.abs(row -% targetRow))
                        node = this.costArray[column][row]
                        node.pathFindingNodeCostInfoP.totalCostP = 0'i64
                        node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
        let startNode: PathFindingNodeCost = this.costArray[start.getColumn()][start.getRow()]
        this.openPriorityQueue.add(startNode)
        let geographicMapInterface: BasicGeographicMap = BasicGeographicMap(JObject(this.geographicMapInterface))
        let basicGeographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        let targetNode: PathFindingNodeCost = this.costArray[target.getColumn()][target.getRow()]
        var current: PathFindingNodeCost = nil
        while true:
            current = PathFindingNodeCost(JObject(this.openPriorityQueue.poll()))
            this.closedSet.add(current)
            if current.equals(targetNode):
                return this.extractPath(start, current)
            var neighbor: PathFindingNodeCost = nil
            var neighborInfo: PathFindingNodeCostInfo = nil
            var calculatedCost: int64 = 0
            block:
                var column: int32 = current.geographicMapCellPosition.getColumn() -% 1
                while column < current.geographicMapCellPosition.getColumn() +% 2:
                    defer: column = column +% 1
                    block:
                        var row: int32 = current.geographicMapCellPosition.getRow() -% 1
                        while row < current.geographicMapCellPosition.getRow() +% 2:
                            defer: row = row +% 1
                            if column > 0 and row > 0 and column < allBinaryTiledLayer.getColumns() and row < allBinaryTiledLayer.getRows() and geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row)):
                                neighbor = this.costArray[column][row]
                                if this.closedSet.contains(neighbor):
                                    continue
                                neighborInfo = neighbor.pathFindingNodeCostInfoP
                                calculatedCost = neighborInfo.costToEndP +% neighborInfo.costFromStartP +% current.pathFindingNodeCostInfoP.totalCostP
                                if calculatedCost < neighborInfo.totalCostP or (not this.openPriorityQueue.contains(neighbor)):
                                    neighborInfo.totalCostP = calculatedCost
                                    neighbor.parent = current
                                    if (not this.openPriorityQueue.contains(neighbor)):
                                        if geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition):
                                            this.openPriorityQueue.add(neighbor)
            if not ((not this.openPriorityQueue.isEmpty())): break
        raise newJException("RuntimeException", "")

method findPathStart*(this: PathFinder, start: GeographicMapCellPosition, target: GeographicMapCellPosition, multipassState: MultipassState) {.base.} =
        this.openPriorityQueue.clear()
        this.closedSet.clear()
        var discoveryCalculation: int64 = 0
        var node: PathFindingNodeCost = nil
        let targetColumn: int32 = target.getColumn()
        let targetRow: int32 = target.getRow()
        let sizeX: int32 = this.costArray.length
        let sizeY: int32 = this.costArray[0].length
        block:
            var column: int32 = 0
            while column < sizeX:
                defer: column = column +% 1
                block:
                    var row: int32 = 0
                    while row < sizeY:
                        defer: row = row +% 1
                        discoveryCalculation = int64(this.mathUtil.abs(column -% targetColumn)) +% int64(this.mathUtil.abs(row -% targetRow))
                        node = this.costArray[column][row]
                        node.pathFindingNodeCostInfoP.totalCostP = 0'i64
                        node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
        let startNode: PathFindingNodeCost = this.costArray[start.getColumn()][start.getRow()]
        this.openPriorityQueue.add(startNode)
        multipassState.step = multipassState.step +% 1

method findPathEnd*(this: PathFinder, start: GeographicMapCellPosition, target: GeographicMapCellPosition, multipassState: MultipassState): BasicArrayList {.base, discardable.} =
        let geographicMapInterface: BasicGeographicMap = BasicGeographicMap(JObject(this.geographicMapInterface))
        let basicGeographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        let targetNode: PathFindingNodeCost = this.costArray[target.getColumn()][target.getRow()]
        var current: PathFindingNodeCost = nil
        var total: int32 = 0
        while true:
            current = PathFindingNodeCost(JObject(this.openPriorityQueue.poll()))
            this.closedSet.add(current)
            if current.equals(targetNode):
                return this.extractPath(start, current)
            var neighbor: PathFindingNodeCost = nil
            var neighborInfo: PathFindingNodeCostInfo = nil
            var calculatedCost: int64 = 0
            block:
                var column: int32 = current.geographicMapCellPosition.getColumn() -% 1
                while column < current.geographicMapCellPosition.getColumn() +% 2:
                    defer: column = column +% 1
                    block:
                        var row: int32 = current.geographicMapCellPosition.getRow() -% 1
                        while row < current.geographicMapCellPosition.getRow() +% 2:
                            defer: row = row +% 1
                            if column > 0 and row > 0 and column < allBinaryTiledLayer.getColumns() and row < allBinaryTiledLayer.getRows() and geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row)):
                                neighbor = this.costArray[column][row]
                                if this.closedSet.contains(neighbor):
                                    continue
                                neighborInfo = neighbor.pathFindingNodeCostInfoP
                                calculatedCost = neighborInfo.costToEndP +% neighborInfo.costFromStartP +% current.pathFindingNodeCostInfoP.totalCostP
                                if calculatedCost < neighborInfo.totalCostP or (not this.openPriorityQueue.contains(neighbor)):
                                    neighborInfo.totalCostP = calculatedCost
                                    neighbor.parent = current
                                    if (not this.openPriorityQueue.contains(neighbor)):
                                        if geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition):
                                            this.openPriorityQueue.add(neighbor)
            total = total +% 1
            if total > 10:
                return this.basicArrayListUtil.getImmutableInstance()
            if not ((not this.openPriorityQueue.isEmpty())): break
        raise newJException("RuntimeException", "")

method extractPath*(this: PathFinder, start: GeographicMapCellPosition, current: PathFindingNodeCost): BasicArrayList {.base, discardable.} =
        var current = current
        let path: BasicArrayList = newBasicArrayListD()
        while current.parent != NullUtil.getInstance().NULL_OBJECT:
            path.add(current.geographicMapCellPosition)
            current = PathFindingNodeCost(JObject(current.parent))
        path.add(start)
        this.basicArrayListUtil.reverse(path)
        return path

when declared(newPathFinderHook0):
    newPathFinderHook0 = proc (): GeographicPathFinderBase = newPathFinder()

