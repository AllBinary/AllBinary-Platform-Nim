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
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule

type
    RaceTrackGeographicMapCellTypes* = ref object of JObject
        BOTTOM_LEFT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        TOP_LEFT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        TOP_RIGHT_TURN_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        VERTICAL_STRAIGHT_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        START_LINE_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType
        DEFAULT_FINISH_LINE_ROAD_CELL_TYPE*: RaceTrackGeographicMapCellType

proc newRaceTrackGeographicMapCellTypes*(): RaceTrackGeographicMapCellTypes
proc initRaceTrackGeographicMapCellTypes*(this: RaceTrackGeographicMapCellTypes)
proc getInstance*(t: typedesc[RaceTrackGeographicMapCellTypes]): RaceTrackGeographicMapCellTypes {.discardable.}


var RaceTrackGeographicMapCellTypes_instanceValue: RaceTrackGeographicMapCellTypes
var RaceTrackGeographicMapCellTypes_instanceSet = false
var RaceTrackGeographicMapCellTypes_instanceFailed = false
proc instance*(t: typedesc[RaceTrackGeographicMapCellTypes]): RaceTrackGeographicMapCellTypes =
    if not RaceTrackGeographicMapCellTypes_instanceSet:
        RaceTrackGeographicMapCellTypes_instanceSet = true
        try:
            RaceTrackGeographicMapCellTypes_instanceValue = newRaceTrackGeographicMapCellTypes()
        except JException:
            RaceTrackGeographicMapCellTypes_instanceFailed = true
            raise
    elif RaceTrackGeographicMapCellTypes_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RaceTrackGeographicMapCellTypes")
    RaceTrackGeographicMapCellTypes_instanceValue


# Java field initializers run after the base initializer
proc initFieldsRaceTrackGeographicMapCellTypes(this: RaceTrackGeographicMapCellTypes) =
    
    
    
    
    
    
    
    
    discard

proc getInstance*(t: typedesc[RaceTrackGeographicMapCellTypes]): RaceTrackGeographicMapCellTypes {.discardable.} =
        return RaceTrackGeographicMapCellTypes.instance

proc initRaceTrackGeographicMapCellTypes*(this: RaceTrackGeographicMapCellTypes) =
        this.initFieldsRaceTrackGeographicMapCellTypes()
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Bottom Left Turn", 1, 1, 0)
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Bottom Right Turn", 2, 1, 0)
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Top Left Turn", 3, 1, 0)
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Top Right Turne", 4, 1, 0)
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Horizontal Straight", 5, 1, 0)
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Vertical Straight", 6, 1, 0)
        this.START_LINE_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Start Line", 7, 1, 0)
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = newRaceTrackGeographicMapCellType("Finish Line", 8, 1, 0)

proc newRaceTrackGeographicMapCellTypes*(): RaceTrackGeographicMapCellTypes =
    result = jnewNamed(RaceTrackGeographicMapCellTypes(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes")
    initRaceTrackGeographicMapCellTypes(result)

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackGeographicMapCellTypes() {.used.} =
        discard RaceTrackGeographicMapCellTypes.getInstance()
        discard RaceTrackGeographicMapCellTypes.instance


when defined(jClinits):
    proc jclinitRaceTrackGeographicMapCellTypes*() =
        discard RaceTrackGeographicMapCellTypes.instance


