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
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    GeographicMapCellPathHistoryInfo* = ref object of JObject
        previousGeographicMapCellPosition*: GeographicMapCellPosition
        previousOnPathGeographicMapCellPosition*: GeographicMapCellPosition
        nextUnvisitedOnPathGeographicMapCellPosition*: GeographicMapCellPosition
        nextOnPathGeographicMapCellPosition*: GeographicMapCellPosition
        nextChosenOnPathGeographicMapCellPosition*: GeographicMapCellPosition

proc newGeographicMapCellPathHistoryInfo*(): GeographicMapCellPathHistoryInfo
method getPreviousGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.}
method setPreviousGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, previousGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getPreviousOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.}
method setPreviousOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, previousOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getNextUnvisitedOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.}
method setNextUnvisitedOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, nextUnvisitedOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getNextOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.}
method setNextOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, nextOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getNextChosenOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.}
method setNextChosenOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, nextChosenOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.}

import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPathHistoryInfo(this: GeographicMapCellPathHistoryInfo) =
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.previousOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.nextUnvisitedOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.nextOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.nextChosenOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    discard

proc initGeographicMapCellPathHistoryInfo*(this: GeographicMapCellPathHistoryInfo) =
    this.initFieldsGeographicMapCellPathHistoryInfo()

proc newGeographicMapCellPathHistoryInfo*(): GeographicMapCellPathHistoryInfo =
    result = jnewNamed(GeographicMapCellPathHistoryInfo(), "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo")
    initGeographicMapCellPathHistoryInfo(result)

method getPreviousGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.} =
        return this.previousGeographicMapCellPosition

method setPreviousGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, previousGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.previousGeographicMapCellPosition = previousGeographicMapCellPosition

method getPreviousOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.} =
        return this.previousOnPathGeographicMapCellPosition

method setPreviousOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, previousOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition

method getNextUnvisitedOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.} =
        return this.nextUnvisitedOnPathGeographicMapCellPosition

method setNextUnvisitedOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, nextUnvisitedOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition

method getNextOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.} =
        return this.nextOnPathGeographicMapCellPosition

method setNextOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, nextOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition

method getNextChosenOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo): GeographicMapCellPosition {.base, discardable.} =
        return this.nextChosenOnPathGeographicMapCellPosition

method setNextChosenOnPathGeographicMapCellPosition*(this: GeographicMapCellPathHistoryInfo, nextChosenOnPathGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition

