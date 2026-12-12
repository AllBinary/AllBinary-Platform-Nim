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
import org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorFactoryBase as PathFinderGraphVisitorFactoryBaseModule
export PathFinderGraphVisitorFactoryBaseModule
import org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase as PathFinderGraphVisitorBaseModule
export PathFinderGraphVisitorBaseModule

type
    PathFinderGraphHackVisitorFactory* = ref object of PathFinderGraphVisitorFactoryBase
        edgeMinimum*: int32
        minPathWeight*: int32
        maxPathWeight*: int32

proc newPathFinderGraphHackVisitorFactory*(edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphHackVisitorFactory
proc initPathFinderGraphHackVisitorFactory*(this: PathFinderGraphHackVisitorFactory, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32)
method getInstance*(this: PathFinderGraphHackVisitorFactory, geographicMapInterface: BasicGeographicMap): PathFinderGraphVisitorBase {.discardable.}

import org/allbinary/game/media/graphics/geography/map/racetrack/PathFinderGraphHackVisitor as PathFinderGraphHackVisitorModule
export PathFinderGraphHackVisitorModule


# Java field initializers run after the base initializer
proc initFieldsPathFinderGraphHackVisitorFactory(this: PathFinderGraphHackVisitorFactory) =
    
    
    
    discard

proc initPathFinderGraphHackVisitorFactory*(this: PathFinderGraphHackVisitorFactory, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32) =
        initPathFinderGraphVisitorFactoryBase(this)
        this.initFieldsPathFinderGraphHackVisitorFactory()
        this.edgeMinimum = edgeMinimum
        this.minPathWeight = minPathWeight
        this.maxPathWeight = maxPathWeight

proc newPathFinderGraphHackVisitorFactory*(edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphHackVisitorFactory =
    result = jnewNamed(PathFinderGraphHackVisitorFactory(), "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitorFactory")
    initPathFinderGraphHackVisitorFactory(result, edgeMinimum, minPathWeight, maxPathWeight)

method getInstance*(this: PathFinderGraphHackVisitorFactory, geographicMapInterface: BasicGeographicMap): PathFinderGraphVisitorBase {.discardable.} =
        return newPathFinderGraphHackVisitor(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight)

when declared(newPathFinderGraphHackVisitorFactoryHook3):
    newPathFinderGraphHackVisitorFactoryHook3 = proc (edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphVisitorFactoryBase = newPathFinderGraphHackVisitorFactory(edgeMinimum, minPathWeight, maxPathWeight)

