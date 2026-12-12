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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/game/media/graphics/geography/map/racetrack/BasePathFinderGraphVisitor as BasePathFinderGraphVisitorModule
export BasePathFinderGraphVisitorModule

#1.4.2
type
    PathFinderGraphHackVisitor* = ref object of BasePathFinderGraphVisitor

proc newPathFinderGraphHackVisitor*(geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphHackVisitor
proc initPathFinderGraphHackVisitor*(this: PathFinderGraphHackVisitor, geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32)
method visit*(this: PathFinderGraphHackVisitor, graph: JObject, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList)
method fixStart*(this: PathFinderGraphHackVisitor, graph: JObject, startPathFindingNodeList: BasicArrayList) {.base.}
method fixEnd*(this: PathFinderGraphHackVisitor, graph: JObject, endPathFindingNodeList: BasicArrayList) {.base.}
method fixOverPassEdges*(this: PathFinderGraphHackVisitor, graph: JObject) {.base.}
method fixPath*(this: PathFinderGraphHackVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList)
method removeOverPassEdges*(this: PathFinderGraphHackVisitor, pathList: BasicArrayList) {.base.}
method isValid*(this: PathFinderGraphHackVisitor, graphPath: JObject): bool {.discardable.}



proc initPathFinderGraphHackVisitor*(this: PathFinderGraphHackVisitor, geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32) =
        initBasePathFinderGraphVisitor(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

proc newPathFinderGraphHackVisitor*(geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphHackVisitor =
    result = jnewNamed(PathFinderGraphHackVisitor(), "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor")
    initPathFinderGraphHackVisitor(result, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

method visit*(this: PathFinderGraphHackVisitor, graph: JObject, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList) =
        this.fixStart(graph, startPathFindingNodeList)
        this.fixEnd(graph, endPathFindingNodeList)
        this.fixOverPassEdges(graph)

method fixStart*(this: PathFinderGraphHackVisitor, graph: JObject, startPathFindingNodeList: BasicArrayList) {.base.} =
        discard

method fixEnd*(this: PathFinderGraphHackVisitor, graph: JObject, endPathFindingNodeList: BasicArrayList) {.base.} =
        discard

method fixOverPassEdges*(this: PathFinderGraphHackVisitor, graph: JObject) {.base.} =
        discard

method fixPath*(this: PathFinderGraphHackVisitor, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, pathList: BasicArrayList) =
        discard

method removeOverPassEdges*(this: PathFinderGraphHackVisitor, pathList: BasicArrayList) {.base.} =
        discard

method isValid*(this: PathFinderGraphHackVisitor, graphPath: JObject): bool {.discardable.} =
        return false

when declared(newPathFinderGraphHackVisitorHook4):
    newPathFinderGraphHackVisitorHook4 = proc (geographicMapInterface: BasicGeographicMap, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): BasePathFinderGraphVisitor = newPathFinderGraphHackVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)

