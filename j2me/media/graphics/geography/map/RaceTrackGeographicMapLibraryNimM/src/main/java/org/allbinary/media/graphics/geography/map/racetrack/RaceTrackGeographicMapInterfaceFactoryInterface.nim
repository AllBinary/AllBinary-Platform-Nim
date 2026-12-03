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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap as RaceTrackGeographicMapModule
export RaceTrackGeographicMapModule

type
    RaceTrackGeographicMapInterfaceFactoryInterface* = ref object of JObject

proc newRaceTrackGeographicMapInterfaceFactoryInterface*(): RaceTrackGeographicMapInterfaceFactoryInterface = RaceTrackGeographicMapInterfaceFactoryInterface()



method getLevelInstance*(this: RaceTrackGeographicMapInterfaceFactoryInterface, id: int32): RaceTrackGeographicMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLevelInstance")

method getTrackInstance*(this: RaceTrackGeographicMapInterfaceFactoryInterface, id: int32): RaceTrackGeographicMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTrackInstance")

