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
    SimplePathFinderGraphVisitorFactory* = ref object of PathFinderGraphVisitorFactoryBase
        edgeMinimum*: int32
        minPathWeight*: int32
        maxPathWeight*: int32

proc newSimplePathFinderGraphVisitorFactory*(edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): SimplePathFinderGraphVisitorFactory
proc initSimplePathFinderGraphVisitorFactory*(this: SimplePathFinderGraphVisitorFactory, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32)
method getInstance*(this: SimplePathFinderGraphVisitorFactory, geographicMapInterface: BasicGeographicMap): PathFinderGraphVisitorBase {.discardable.}

import org/allbinary/game/media/graphics/geography/map/racetrack/BasePathFinderGraphVisitor as BasePathFinderGraphVisitorModule
export BasePathFinderGraphVisitorModule


# Java field initializers run after the base initializer
proc initFieldsSimplePathFinderGraphVisitorFactory(this: SimplePathFinderGraphVisitorFactory) =
    
    
    
    discard

proc initSimplePathFinderGraphVisitorFactory*(this: SimplePathFinderGraphVisitorFactory, edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32) =
        initPathFinderGraphVisitorFactoryBase(this)
        this.initFieldsSimplePathFinderGraphVisitorFactory()
        this.edgeMinimum = edgeMinimum
        this.minPathWeight = minPathWeight
        this.maxPathWeight = maxPathWeight

proc newSimplePathFinderGraphVisitorFactory*(edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): SimplePathFinderGraphVisitorFactory =
    result = jnewNamed(SimplePathFinderGraphVisitorFactory(), "org.allbinary.game.media.graphics.geography.map.racetrack.SimplePathFinderGraphVisitorFactory")
    initSimplePathFinderGraphVisitorFactory(result, edgeMinimum, minPathWeight, maxPathWeight)

method getInstance*(this: SimplePathFinderGraphVisitorFactory, geographicMapInterface: BasicGeographicMap): PathFinderGraphVisitorBase {.discardable.} =
        return newBasePathFinderGraphVisitor(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight)

when declared(newSimplePathFinderGraphVisitorFactoryHook3):
    newSimplePathFinderGraphVisitorFactoryHook3 = proc (edgeMinimum: int32, minPathWeight: int32, maxPathWeight: int32): PathFinderGraphVisitorFactoryBase = newSimplePathFinderGraphVisitorFactory(edgeMinimum, minPathWeight, maxPathWeight)

