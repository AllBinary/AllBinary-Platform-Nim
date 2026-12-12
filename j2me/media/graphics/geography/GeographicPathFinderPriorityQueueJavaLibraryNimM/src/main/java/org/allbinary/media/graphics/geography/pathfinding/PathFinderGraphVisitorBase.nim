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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

#1.4.2
type
    PathFinderGraphVisitorBase* = ref object of JObject

proc newPathFinderGraphVisitorBase*(): PathFinderGraphVisitorBase
method visit*(this: PathFinderGraphVisitorBase, graph: JObject, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList) {.base.}
method fixPath*(this: PathFinderGraphVisitorBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList) {.base.}
method isValid*(this: PathFinderGraphVisitorBase, graphPath: JObject): bool {.base, discardable.}
method getInvalidReason*(this: PathFinderGraphVisitorBase, graphPath: JObject): string {.base, discardable.}



proc initPathFinderGraphVisitorBase*(this: PathFinderGraphVisitorBase) =
    discard

proc newPathFinderGraphVisitorBase*(): PathFinderGraphVisitorBase =
    result = jnewNamed(PathFinderGraphVisitorBase(), "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase")
    initPathFinderGraphVisitorBase(result)

method visit*(this: PathFinderGraphVisitorBase, graph: JObject, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList) {.base.} =
        raise newJException("RuntimeException", "")

method fixPath*(this: PathFinderGraphVisitorBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList) {.base.} =
        raise newJException("RuntimeException", "")

method isValid*(this: PathFinderGraphVisitorBase, graphPath: JObject): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getInvalidReason*(this: PathFinderGraphVisitorBase, graphPath: JObject): string {.base, discardable.} =
        raise newJException("RuntimeException", "")

