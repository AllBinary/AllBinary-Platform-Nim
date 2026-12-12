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
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory as RaceTrackGeographicMapCellTypeFactoryModule
export RaceTrackGeographicMapCellTypeFactoryModule

type
    CloseLoopRaceTrackGeographicMapCellTypeFactory* = ref object of RaceTrackGeographicMapCellTypeFactory

proc newCloseLoopRaceTrackGeographicMapCellTypeFactory*(): CloseLoopRaceTrackGeographicMapCellTypeFactory
proc initCloseLoopRaceTrackGeographicMapCellTypeFactory*(this: CloseLoopRaceTrackGeographicMapCellTypeFactory)
proc getInstance*(t: typedesc[CloseLoopRaceTrackGeographicMapCellTypeFactory]): CloseLoopRaceTrackGeographicMapCellTypeFactory {.discardable.}

import org/allbinary/media/graphics/geography/map/racetrack/EmptyRaceRaceTrackGeographicMapCellTypeFactory as EmptyRaceRaceTrackGeographicMapCellTypeFactoryModule
export EmptyRaceRaceTrackGeographicMapCellTypeFactoryModule

var CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCValue: CloseLoopRaceTrackGeographicMapCellTypeFactory
var CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCSet = false
var CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCFailed = false
proc instanceC*(t: typedesc[CloseLoopRaceTrackGeographicMapCellTypeFactory]): CloseLoopRaceTrackGeographicMapCellTypeFactory =
    if not CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCSet:
        CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCSet = true
        try:
            CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCValue = newCloseLoopRaceTrackGeographicMapCellTypeFactory()
        except JException:
            CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCFailed = true
            raise
    elif CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CloseLoopRaceTrackGeographicMapCellTypeFactory")
    CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCValue


proc getInstance*(t: typedesc[CloseLoopRaceTrackGeographicMapCellTypeFactory]): CloseLoopRaceTrackGeographicMapCellTypeFactory {.discardable.} =
        return CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC

proc initCloseLoopRaceTrackGeographicMapCellTypeFactory*(this: CloseLoopRaceTrackGeographicMapCellTypeFactory) =
        initRaceTrackGeographicMapCellTypeFactory(this)
        this.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE
        this.FINISH_LINE_ROAD_CELL_TYPE = this.START_LINE_ROAD_CELL_TYPE

proc newCloseLoopRaceTrackGeographicMapCellTypeFactory*(): CloseLoopRaceTrackGeographicMapCellTypeFactory =
    result = jnewNamed(CloseLoopRaceTrackGeographicMapCellTypeFactory(), "org.allbinary.media.graphics.geography.map.racetrack.CloseLoopRaceTrackGeographicMapCellTypeFactory")
    initCloseLoopRaceTrackGeographicMapCellTypeFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckCloseLoopRaceTrackGeographicMapCellTypeFactory() {.used.} =
        discard CloseLoopRaceTrackGeographicMapCellTypeFactory.getInstance()
        discard CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC


when defined(jClinits):
    proc jclinitCloseLoopRaceTrackGeographicMapCellTypeFactory*() =
        discard CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC


when declared(newCloseLoopRaceTrackGeographicMapCellTypeFactoryHook0):
    newCloseLoopRaceTrackGeographicMapCellTypeFactoryHook0 = proc (): RaceTrackGeographicMapCellTypeFactory = newCloseLoopRaceTrackGeographicMapCellTypeFactory()

