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
import org/jgrapht/graph/SimpleWeightedGraph as SimpleWeightedGraphModule
export SimpleWeightedGraphModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase as PathFinderGraphVisitorBaseModule
export PathFinderGraphVisitorBaseModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BasePathFinderGraphVisitor* = ref object of PathFinderGraphVisitorBase
        geographicMapInterface*: BasicGeographicMap
        edgeMinimum*: int32
        minPathWeight*: int32
        maxPathWeight*: int32

proc newBasePathFinderGraphVisitor*(geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): BasePathFinderGraphVisitor
proc initBasePathFinderGraphVisitor*(this: BasePathFinderGraphVisitor, geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32)
method visit*(this: BasePathFinderGraphVisitor, graph: SimpleWeightedGraph, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList)
method fixPath*(this: BasePathFinderGraphVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList)
method isValid*(this: BasePathFinderGraphVisitor, graphPath: GraphPath): bool {.discardable.}
method getInvalidReason*(this: BasePathFinderGraphVisitor, graphPath: GraphPath): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNode as PathFindingNodeModule
export PathFindingNodeModule


# Java field initializers run after the base initializer
proc initFieldsBasePathFinderGraphVisitor(this: BasePathFinderGraphVisitor) =
    
    
    
    
    discard

proc initBasePathFinderGraphVisitor*(this: BasePathFinderGraphVisitor, geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32) =
        initPathFinderGraphVisitorBase(this)
        this.initFieldsBasePathFinderGraphVisitor()
        this.geographicMapInterface = geographicMapInterface
        this.edgeMinimum = edgeMinimum
        this.minPathWeight = minPathWeight
        this.maxPathWeight = maxPathWeight

proc newBasePathFinderGraphVisitor*(geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): BasePathFinderGraphVisitor =
    result = jnewNamed(BasePathFinderGraphVisitor(), "org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor")
    initBasePathFinderGraphVisitor(result, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

method visit*(this: BasePathFinderGraphVisitor, graph: SimpleWeightedGraph, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList) =
        discard

method fixPath*(this: BasePathFinderGraphVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList) =
        block:
            var index: int32 = startPathFindingNodeList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var startPathFindingNode: PathFindingNode = PathFindingNode(JObject(startPathFindingNodeList.get(index)))
                pathList.remove(startPathFindingNode.geographicMapCellPosition)
                pathList.addAt(0, startPathFindingNode.geographicMapCellPosition)

method isValid*(this: BasePathFinderGraphVisitor, graphPath: GraphPath): bool {.discardable.} =
        if graphPath.getEdgeList().size() > this.edgeMinimum and graphPath.getWeight() < this.maxPathWeight and graphPath.getWeight() > this.minPathWeight:
            return true
        else:
            return false

method getInvalidReason*(this: BasePathFinderGraphVisitor, graphPath: GraphPath): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        if graphPath.getEdgeList().size() < this.edgeMinimum:
            stringBuffer.append(jstr("Ignoring Small: ") & jstr(graphPath.getEdgeList().size()))
        if graphPath.getWeight() <= this.minPathWeight:
            stringBuffer.append(jstr(" Low Weighted Path: ") & jstr(graphPath.getWeight()))
        if graphPath.getWeight() >= this.maxPathWeight:
            stringBuffer.append(jstr(" To High Weighted Path: ") & jstr(graphPath.getWeight()))
        return stringBuffer.toString()

when declared(newBasePathFinderGraphVisitorHook4):
    newBasePathFinderGraphVisitorHook4 = proc (geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphVisitorBase = newBasePathFinderGraphVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

