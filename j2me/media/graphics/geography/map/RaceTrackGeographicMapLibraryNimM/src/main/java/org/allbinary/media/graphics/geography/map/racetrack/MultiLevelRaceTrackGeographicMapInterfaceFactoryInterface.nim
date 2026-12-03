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
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterfaceFactoryInterface as RaceTrackGeographicMapInterfaceFactoryInterfaceModule
export RaceTrackGeographicMapInterfaceFactoryInterfaceModule

type
    MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface* = ref object of RaceTrackGeographicMapInterfaceFactoryInterface

proc newMultiLevelRaceTrackGeographicMapInterfaceFactoryInterface*(): MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface = MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface()



method getFirstWaveWithTrack*(this: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, track: int32): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFirstWaveWithTrack")

method getTotalTracks*(this: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotalTracks")

method getTotalLevels*(this: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotalLevels")

