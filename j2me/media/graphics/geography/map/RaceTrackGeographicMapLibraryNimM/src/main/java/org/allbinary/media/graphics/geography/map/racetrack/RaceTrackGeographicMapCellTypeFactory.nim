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
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule

type
    RaceTrackGeographicMapCellTypeFactory* = ref object of GeographicMapCellTypeFactory
        EMPTY_CELL_TYPE*: GeographicMapCellType
        EASY_CELL_TYPE*: GeographicMapCellType
        BOTTOM_LEFT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        TOP_LEFT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        TOP_RIGHT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        VERTICAL_STRAIGHT_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        START_LINE_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        DEFAULT_FINISH_LINE_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        FINISH_LINE_ROAD_CELL_TYPE*: GeographicMapCellType

proc newRaceTrackGeographicMapCellTypeFactory*(): RaceTrackGeographicMapCellTypeFactory
proc initRaceTrackGeographicMapCellTypeFactory*(this: RaceTrackGeographicMapCellTypeFactory)
proc getInstance*(t: typedesc[RaceTrackGeographicMapCellTypeFactory]): RaceTrackGeographicMapCellTypeFactory {.discardable.}
method getStartType*(this: RaceTrackGeographicMapCellTypeFactory): int32 {.discardable.}
method getEndType*(this: RaceTrackGeographicMapCellTypeFactory): int32 {.discardable.}
method getEmptyType*(this: RaceTrackGeographicMapCellTypeFactory): int32 {.discardable.}
method isPath*(this: RaceTrackGeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.discardable.}

import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypes as RaceTrackGeographicMapCellTypesModule
export RaceTrackGeographicMapCellTypesModule

var RaceTrackGeographicMapCellTypeFactory_instanceCValue: RaceTrackGeographicMapCellTypeFactory
var RaceTrackGeographicMapCellTypeFactory_instanceCSet = false
var RaceTrackGeographicMapCellTypeFactory_instanceCFailed = false
proc instanceC*(t: typedesc[RaceTrackGeographicMapCellTypeFactory]): RaceTrackGeographicMapCellTypeFactory =
    if not RaceTrackGeographicMapCellTypeFactory_instanceCSet:
        RaceTrackGeographicMapCellTypeFactory_instanceCSet = true
        try:
            RaceTrackGeographicMapCellTypeFactory_instanceCValue = newRaceTrackGeographicMapCellTypeFactory()
        except JException:
            RaceTrackGeographicMapCellTypeFactory_instanceCFailed = true
            raise
    elif RaceTrackGeographicMapCellTypeFactory_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RaceTrackGeographicMapCellTypeFactory")
    RaceTrackGeographicMapCellTypeFactory_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsRaceTrackGeographicMapCellTypeFactory(this: RaceTrackGeographicMapCellTypeFactory) =
    this.EMPTY_CELL_TYPE = newGeographicMapCellType(0, -1)
    this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE
    
    
    
    
    
    
    
    
    this.FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
    discard

proc getInstance*(t: typedesc[RaceTrackGeographicMapCellTypeFactory]): RaceTrackGeographicMapCellTypeFactory {.discardable.} =
        return RaceTrackGeographicMapCellTypeFactory.instanceC

proc initRaceTrackGeographicMapCellTypeFactory*(this: RaceTrackGeographicMapCellTypeFactory) =
        initGeographicMapCellTypeFactory(this)
        this.initFieldsRaceTrackGeographicMapCellTypeFactory()
        let raceTrackGeographicMapCellTypes: RaceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes.getInstance()
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        this.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE

proc newRaceTrackGeographicMapCellTypeFactory*(): RaceTrackGeographicMapCellTypeFactory =
    result = jnewNamed(RaceTrackGeographicMapCellTypeFactory(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory")
    initRaceTrackGeographicMapCellTypeFactory(result)

method getStartType*(this: RaceTrackGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.START_LINE_ROAD_CELL_TYPE.getType()

method getEndType*(this: RaceTrackGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.FINISH_LINE_ROAD_CELL_TYPE.getType()

method getEmptyType*(this: RaceTrackGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.EMPTY_CELL_TYPE.getType()

method isPath*(this: RaceTrackGeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.discardable.} =
        if cellType != this.EMPTY_CELL_TYPE and cellType != this.EASY_CELL_TYPE:
            return true
        return false

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackGeographicMapCellTypeFactory() {.used.} =
        discard RaceTrackGeographicMapCellTypeFactory.getInstance()
        discard RaceTrackGeographicMapCellTypeFactory.instanceC


when defined(jClinits):
    proc jclinitRaceTrackGeographicMapCellTypeFactory*() =
        discard RaceTrackGeographicMapCellTypeFactory.instanceC


when declared(newRaceTrackGeographicMapCellTypeFactoryHook0):
    newRaceTrackGeographicMapCellTypeFactoryHook0 = proc (): GeographicMapCellTypeFactory = newRaceTrackGeographicMapCellTypeFactory()

