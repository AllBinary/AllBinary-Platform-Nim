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
import org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase as PathFinderGraphVisitorBaseModule
export PathFinderGraphVisitorBaseModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

#1.4.2
type
    BasePathFinderGraphVisitor* = ref object of PathFinderGraphVisitorBase
        geographicMapInterface*: BasicGeographicMap
        edgeMinimum*: int32
        minPathWeight*: int32
        maxPathWeight*: int32

proc newBasePathFinderGraphVisitor*(geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): BasePathFinderGraphVisitor
proc initBasePathFinderGraphVisitor*(this: BasePathFinderGraphVisitor, geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32)
method visit*(this: BasePathFinderGraphVisitor, graph: JObject, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList)
method fixPath*(this: BasePathFinderGraphVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList)
method isValid*(this: BasePathFinderGraphVisitor, graphPath: JObject): bool {.discardable.}
method getInvalidReason*(this: BasePathFinderGraphVisitor, graphPath: JObject): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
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

method visit*(this: BasePathFinderGraphVisitor, graph: JObject, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList) =
        discard

method fixPath*(this: BasePathFinderGraphVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList) =
        var startPathFindingNode: PathFindingNode = nil
        block:
            var index: int32 = startPathFindingNodeList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                startPathFindingNode = PathFindingNode(JObject(startPathFindingNodeList.get(index)))
                pathList.remove(startPathFindingNode.geographicMapCellPosition)
                pathList.addAt(0, startPathFindingNode.geographicMapCellPosition)

method isValid*(this: BasePathFinderGraphVisitor, graphPath: JObject): bool {.discardable.} =
        return false

method getInvalidReason*(this: BasePathFinderGraphVisitor, graphPath: JObject): string {.discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

when declared(newBasePathFinderGraphVisitorHook4):
    newBasePathFinderGraphVisitorHook4 = proc (geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphVisitorBase = newBasePathFinderGraphVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

