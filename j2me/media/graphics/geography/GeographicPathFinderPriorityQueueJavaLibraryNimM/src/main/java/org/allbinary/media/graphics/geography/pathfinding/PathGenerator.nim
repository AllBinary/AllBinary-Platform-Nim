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
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/graphics/geography/pathfinding/PathGeneratorInterface as PathGeneratorInterfaceModule
export PathGeneratorInterfaceModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule
import org/allbinary/media/graphics/geography/pathfinding/MultipassState as MultipassStateModule
export MultipassStateModule

type
    PathGenerator* = ref object of PathGeneratorInterface

proc newPathGenerator*(): PathGenerator
proc initPathGenerator*(this: PathGenerator)
proc getInstance*(t: typedesc[PathGenerator]): PathGenerator {.discardable.}
method init*(this: PathGenerator, geographicMapInterface: JObject, totalPaths: int32) {.base.}
method getInstanceNoCache*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.base, discardable.}
method createList*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, geographicMapCellHistory: GeographicMapCellHistory, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.discardable.}
method create*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.base, discardable.}
method createN*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, totalPaths: int32, multipassState: MultipassState): BasicArrayList {.base, discardable.}
method isValid*(this: PathGenerator, pathList: BasicArrayList, geographicMapCellHistory: GeographicMapCellHistory): bool {.base, discardable.}

import org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase as GeographicPathFinderBaseModule
export GeographicPathFinderBaseModule

var PathGenerator_SINGLETONValue: PathGenerator
var PathGenerator_SINGLETONSet = false
var PathGenerator_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[PathGenerator]): PathGenerator =
    if not PathGenerator_SINGLETONSet:
        PathGenerator_SINGLETONSet = true
        try:
            PathGenerator_SINGLETONValue = newPathGenerator()
        except JException:
            PathGenerator_SINGLETONFailed = true
            raise
    elif PathGenerator_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathGenerator")
    PathGenerator_SINGLETONValue


proc getInstance*(t: typedesc[PathGenerator]): PathGenerator {.discardable.} =
        return PathGenerator.SINGLETON

proc initPathGenerator*(this: PathGenerator) =
        discard
        discard

proc newPathGenerator*(): PathGenerator =
    result = jnewNamed(PathGenerator(), "org.allbinary.media.graphics.geography.pathfinding.PathGenerator")
    initPathGenerator(result)

method init*(this: PathGenerator, geographicMapInterface: JObject, totalPaths: int32) {.base.} =
        discard

method getInstanceNoCache*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.base, discardable.} =
        let geographicMapCellPositionBasicArrayList: BasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths)
        return geographicMapCellPositionBasicArrayList

method createList*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, geographicMapCellHistory: GeographicMapCellHistory, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method create*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.base, discardable.} =
        let startPathFindingNodeList: BasicArrayList = pathFindingInfo.getStartPathFindingNodeList()
        let endPathFindingNodeList: BasicArrayList = pathFindingInfo.getEndPathFindingNodeList()
        let geographicPathFinderInterface: GeographicPathFinderBase = pathFindingInfo.getPathFinder()
        let geographicMapCellPositionBasicArrayList: BasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        return geographicMapCellPositionBasicArrayList

method createN*(this: PathGenerator, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, totalPaths: int32, multipassState: MultipassState): BasicArrayList {.base, discardable.} =
        let startPathFindingNodeList: BasicArrayList = pathFindingInfo.getStartPathFindingNodeList()
        let endPathFindingNodeList: BasicArrayList = pathFindingInfo.getEndPathFindingNodeList()
        let geographicPathFinderInterface: GeographicPathFinderBase = pathFindingInfo.getPathFinder()
        let geographicMapCellPositionBasicArrayList: BasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
        return geographicMapCellPositionBasicArrayList

method isValid*(this: PathGenerator, pathList: BasicArrayList, geographicMapCellHistory: GeographicMapCellHistory): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckPathGenerator() {.used.} =
        discard PathGenerator.getInstance()
        discard PathGenerator.SINGLETON


when defined(jClinits):
    proc jclinitPathGenerator*() =
        discard PathGenerator.SINGLETON


