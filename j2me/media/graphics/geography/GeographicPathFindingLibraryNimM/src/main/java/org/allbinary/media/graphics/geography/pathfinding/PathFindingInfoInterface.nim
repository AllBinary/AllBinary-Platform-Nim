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
import org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase as GeographicPathFinderBaseModule
export GeographicPathFinderBaseModule

type
    PathFindingInfoInterface* = ref object of JObject

proc newPathFindingInfoInterface*(): PathFindingInfoInterface = PathFindingInfoInterface()



method getStartPathFindingNodeList*(this: PathFindingInfoInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStartPathFindingNodeList")

method getEndPathFindingNodeList*(this: PathFindingInfoInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEndPathFindingNodeList")

method getPathFinder*(this: PathFindingInfoInterface): GeographicPathFinderBase {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPathFinder")

