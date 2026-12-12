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
    NormalRaceTrackGeographicMapCellTypeFactory* = ref object of RaceTrackGeographicMapCellTypeFactory

proc newNormalRaceTrackGeographicMapCellTypeFactory*(): NormalRaceTrackGeographicMapCellTypeFactory
proc initNormalRaceTrackGeographicMapCellTypeFactory*(this: NormalRaceTrackGeographicMapCellTypeFactory)
proc getInstance*(t: typedesc[NormalRaceTrackGeographicMapCellTypeFactory]): NormalRaceTrackGeographicMapCellTypeFactory {.discardable.}

import org/allbinary/media/graphics/geography/map/racetrack/EmptyRaceRaceTrackGeographicMapCellTypeFactory as EmptyRaceRaceTrackGeographicMapCellTypeFactoryModule
export EmptyRaceRaceTrackGeographicMapCellTypeFactoryModule

var NormalRaceTrackGeographicMapCellTypeFactory_instanceCValue: NormalRaceTrackGeographicMapCellTypeFactory
var NormalRaceTrackGeographicMapCellTypeFactory_instanceCSet = false
var NormalRaceTrackGeographicMapCellTypeFactory_instanceCFailed = false
proc instanceC*(t: typedesc[NormalRaceTrackGeographicMapCellTypeFactory]): NormalRaceTrackGeographicMapCellTypeFactory =
    if not NormalRaceTrackGeographicMapCellTypeFactory_instanceCSet:
        NormalRaceTrackGeographicMapCellTypeFactory_instanceCSet = true
        try:
            NormalRaceTrackGeographicMapCellTypeFactory_instanceCValue = newNormalRaceTrackGeographicMapCellTypeFactory()
        except JException:
            NormalRaceTrackGeographicMapCellTypeFactory_instanceCFailed = true
            raise
    elif NormalRaceTrackGeographicMapCellTypeFactory_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NormalRaceTrackGeographicMapCellTypeFactory")
    NormalRaceTrackGeographicMapCellTypeFactory_instanceCValue


proc getInstance*(t: typedesc[NormalRaceTrackGeographicMapCellTypeFactory]): NormalRaceTrackGeographicMapCellTypeFactory {.discardable.} =
        return NormalRaceTrackGeographicMapCellTypeFactory.instanceC

proc initNormalRaceTrackGeographicMapCellTypeFactory*(this: NormalRaceTrackGeographicMapCellTypeFactory) =
        initRaceTrackGeographicMapCellTypeFactory(this)
        this.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE

proc newNormalRaceTrackGeographicMapCellTypeFactory*(): NormalRaceTrackGeographicMapCellTypeFactory =
    result = jnewNamed(NormalRaceTrackGeographicMapCellTypeFactory(), "org.allbinary.media.graphics.geography.map.racetrack.NormalRaceTrackGeographicMapCellTypeFactory")
    initNormalRaceTrackGeographicMapCellTypeFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckNormalRaceTrackGeographicMapCellTypeFactory() {.used.} =
        discard NormalRaceTrackGeographicMapCellTypeFactory.getInstance()
        discard NormalRaceTrackGeographicMapCellTypeFactory.instanceC


when defined(jClinits):
    proc jclinitNormalRaceTrackGeographicMapCellTypeFactory*() =
        discard NormalRaceTrackGeographicMapCellTypeFactory.instanceC


when declared(newNormalRaceTrackGeographicMapCellTypeFactoryHook0):
    newNormalRaceTrackGeographicMapCellTypeFactoryHook0 = proc (): RaceTrackGeographicMapCellTypeFactory = newNormalRaceTrackGeographicMapCellTypeFactory()

