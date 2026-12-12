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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule

type
    RaceTrackGeographicMapCellType* = ref object of GeographicMapCellType
        name*: string
        travelCost*: int32

proc newRaceTrackGeographicMapCellType*(name: string, `type`: int32, travelCost: int32, reset: int32): RaceTrackGeographicMapCellType
proc initRaceTrackGeographicMapCellType*(this: RaceTrackGeographicMapCellType, name: string, `type`: int32, travelCost: int32, reset: int32)
method getTravelCost*(this: RaceTrackGeographicMapCellType): int32 {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsRaceTrackGeographicMapCellType(this: RaceTrackGeographicMapCellType) =
    
    
    discard

proc initRaceTrackGeographicMapCellType*(this: RaceTrackGeographicMapCellType, name: string, `type`: int32, travelCost: int32, reset: int32) =
        initGeographicMapCellType(this, `type`, reset)
        this.initFieldsRaceTrackGeographicMapCellType()
        this.name = name
        this.travelCost = travelCost

proc newRaceTrackGeographicMapCellType*(name: string, `type`: int32, travelCost: int32, reset: int32): RaceTrackGeographicMapCellType =
    result = jnewNamed(RaceTrackGeographicMapCellType(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType")
    initRaceTrackGeographicMapCellType(result, name, `type`, travelCost, reset)

method getTravelCost*(this: RaceTrackGeographicMapCellType): int32 {.base, discardable.} =
        return this.travelCost

when declared(newRaceTrackGeographicMapCellTypeHook4):
    newRaceTrackGeographicMapCellTypeHook4 = proc (name: string, `type`: int32, travelCost: int32, reset: int32): GeographicMapCellType = newRaceTrackGeographicMapCellType(name, `type`, travelCost, reset)

