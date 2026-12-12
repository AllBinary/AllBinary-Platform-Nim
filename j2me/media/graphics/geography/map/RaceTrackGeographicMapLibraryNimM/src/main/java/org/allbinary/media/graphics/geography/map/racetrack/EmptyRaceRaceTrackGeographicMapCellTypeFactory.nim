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
    EmptyRaceRaceTrackGeographicMapCellTypeFactory* = ref object of RaceTrackGeographicMapCellTypeFactory

proc newEmptyRaceRaceTrackGeographicMapCellTypeFactory*(): EmptyRaceRaceTrackGeographicMapCellTypeFactory
proc initEmptyRaceRaceTrackGeographicMapCellTypeFactory*(this: EmptyRaceRaceTrackGeographicMapCellTypeFactory)
proc getInstance*(t: typedesc[EmptyRaceRaceTrackGeographicMapCellTypeFactory]): EmptyRaceRaceTrackGeographicMapCellTypeFactory {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoData as PathFindingNodeCostInfoDataModule
export PathFindingNodeCostInfoDataModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule

var EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCValue: EmptyRaceRaceTrackGeographicMapCellTypeFactory
var EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCSet = false
var EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCFailed = false
proc instanceC*(t: typedesc[EmptyRaceRaceTrackGeographicMapCellTypeFactory]): EmptyRaceRaceTrackGeographicMapCellTypeFactory =
    if not EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCSet:
        EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCSet = true
        try:
            EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCValue = newEmptyRaceRaceTrackGeographicMapCellTypeFactory()
        except JException:
            EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCFailed = true
            raise
    elif EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmptyRaceRaceTrackGeographicMapCellTypeFactory")
    EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCValue


proc getInstance*(t: typedesc[EmptyRaceRaceTrackGeographicMapCellTypeFactory]): EmptyRaceRaceTrackGeographicMapCellTypeFactory {.discardable.} =
        return EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC

proc initEmptyRaceRaceTrackGeographicMapCellTypeFactory*(this: EmptyRaceRaceTrackGeographicMapCellTypeFactory) =
        initRaceTrackGeographicMapCellTypeFactory(this)
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.EMPTY_CELL_TYPE = newRaceTrackGeographicMapCellType(commonStrings.EMPTY, 0, PathFindingNodeCostInfoData.getInstance().MAX_NODE_COST, 1)
        this.EASY_CELL_TYPE = newRaceTrackGeographicMapCellType("Easy", 19, 1, 0)
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE

proc newEmptyRaceRaceTrackGeographicMapCellTypeFactory*(): EmptyRaceRaceTrackGeographicMapCellTypeFactory =
    result = jnewNamed(EmptyRaceRaceTrackGeographicMapCellTypeFactory(), "org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory")
    initEmptyRaceRaceTrackGeographicMapCellTypeFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckEmptyRaceRaceTrackGeographicMapCellTypeFactory() {.used.} =
        discard EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance()
        discard EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC


when defined(jClinits):
    proc jclinitEmptyRaceRaceTrackGeographicMapCellTypeFactory*() =
        discard EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC


when declared(newEmptyRaceRaceTrackGeographicMapCellTypeFactoryHook0):
    newEmptyRaceRaceTrackGeographicMapCellTypeFactoryHook0 = proc (): RaceTrackGeographicMapCellTypeFactory = newEmptyRaceRaceTrackGeographicMapCellTypeFactory()

