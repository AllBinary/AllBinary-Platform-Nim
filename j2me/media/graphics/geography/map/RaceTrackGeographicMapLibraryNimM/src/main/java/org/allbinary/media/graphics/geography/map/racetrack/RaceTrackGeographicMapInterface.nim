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
import org/allbinary/media/graphics/geography/map/GeographicMapInterface as GeographicMapInterfaceModule
export GeographicMapInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule

type
    RaceTrackGeographicMapInterface* = ref object of GeographicMapInterface

proc newRaceTrackGeographicMapInterface*(): RaceTrackGeographicMapInterface = RaceTrackGeographicMapInterface()



method getRaceTrackInfo*(this: RaceTrackGeographicMapInterface): RaceTrackInfo {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRaceTrackInfo")

method setRaceTrackInfo*(this: RaceTrackGeographicMapInterface, aRaceTrackInfo: RaceTrackInfo) {.base.} =
        raise newJException("AbstractMethodError", "setRaceTrackInfo")

method getRaceTrackData*(this: RaceTrackGeographicMapInterface): RaceTrackData {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRaceTrackData")

method setRaceTrackData*(this: RaceTrackGeographicMapInterface, raceTrackData: RaceTrackData) {.base.} =
        raise newJException("AbstractMethodError", "setRaceTrackData")

