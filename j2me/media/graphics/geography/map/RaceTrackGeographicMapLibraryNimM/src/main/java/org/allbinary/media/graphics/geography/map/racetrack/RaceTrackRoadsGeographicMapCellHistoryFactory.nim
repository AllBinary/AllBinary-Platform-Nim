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
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule

type
    RaceTrackRoadsGeographicMapCellHistoryFactory* = ref object of JObject

proc newRaceTrackRoadsGeographicMapCellHistoryFactory*(): RaceTrackRoadsGeographicMapCellHistoryFactory
proc initRaceTrackRoadsGeographicMapCellHistoryFactory*(this: RaceTrackRoadsGeographicMapCellHistoryFactory)
proc getInstance*(t: typedesc[RaceTrackRoadsGeographicMapCellHistoryFactory]): GeographicMapCellHistory {.discardable.}


var RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue: GeographicMapCellHistory
var RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet = false
proc geographicMapCellHistory*(t: typedesc[RaceTrackRoadsGeographicMapCellHistoryFactory]): GeographicMapCellHistory =
    if not RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet:
        RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet = true
        RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue = newGeographicMapCellHistory()
    RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue
proc `geographicMapCellHistory=`*(t: typedesc[RaceTrackRoadsGeographicMapCellHistoryFactory], value: GeographicMapCellHistory) =
    RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet = true
    RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue = value


proc initRaceTrackRoadsGeographicMapCellHistoryFactory*(this: RaceTrackRoadsGeographicMapCellHistoryFactory) =
        discard
        discard

proc newRaceTrackRoadsGeographicMapCellHistoryFactory*(): RaceTrackRoadsGeographicMapCellHistoryFactory =
    result = RaceTrackRoadsGeographicMapCellHistoryFactory()
    initRaceTrackRoadsGeographicMapCellHistoryFactory(result)

proc getInstance*(t: typedesc[RaceTrackRoadsGeographicMapCellHistoryFactory]): GeographicMapCellHistory {.discardable.} =
        return RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackRoadsGeographicMapCellHistoryFactory() {.used.} =
        discard RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance()
        discard RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory


