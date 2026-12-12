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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    GeographicMapDirectionUtil* = ref object of JObject
        MESSAGE*: string
        ERROR*: string
        EQUAL*: string

proc newGeographicMapDirectionUtil*(): GeographicMapDirectionUtil
proc initGeographicMapDirectionUtil*(this: GeographicMapDirectionUtil)
proc getInstance*(t: typedesc[GeographicMapDirectionUtil]): GeographicMapDirectionUtil {.discardable.}
method getDirectionFromCellPositionToAdjacentCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.}
method getEightDirectionFromCellPositionToAdjacentCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.}
method getDirectionFromCellPositionToCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.}
method getEightDirectionFromCellPositionToCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule

var GeographicMapDirectionUtil_instanceValue: GeographicMapDirectionUtil
var GeographicMapDirectionUtil_instanceSet = false
var GeographicMapDirectionUtil_instanceFailed = false
proc instance*(t: typedesc[GeographicMapDirectionUtil]): GeographicMapDirectionUtil =
    if not GeographicMapDirectionUtil_instanceSet:
        GeographicMapDirectionUtil_instanceSet = true
        try:
            GeographicMapDirectionUtil_instanceValue = newGeographicMapDirectionUtil()
        except JException:
            GeographicMapDirectionUtil_instanceFailed = true
            raise
    elif GeographicMapDirectionUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapDirectionUtil")
    GeographicMapDirectionUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGeographicMapDirectionUtil(this: GeographicMapDirectionUtil) =
    this.MESSAGE = "Cell Position should have been cached!!!"
    this.ERROR = "Error: "
    this.EQUAL = " == "
    discard

proc getInstance*(t: typedesc[GeographicMapDirectionUtil]): GeographicMapDirectionUtil {.discardable.} =
        return GeographicMapDirectionUtil.instance

proc initGeographicMapDirectionUtil*(this: GeographicMapDirectionUtil) =
        this.initFieldsGeographicMapDirectionUtil()
        discard

proc newGeographicMapDirectionUtil*(): GeographicMapDirectionUtil =
    result = jnewNamed(GeographicMapDirectionUtil(), "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil")
    initGeographicMapDirectionUtil(result)

method getDirectionFromCellPositionToAdjacentCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.} =
        var fromColumn: int32 = fromGeographicMapCellPosition.getColumn()
        var fromRow: int32 = fromGeographicMapCellPosition.getRow()
        var goColumn: int32 = toGeographicMapCellPosition.getColumn()
        var goRow: int32 = toGeographicMapCellPosition.getRow()
        var directionFactory: DirectionFactory = DirectionFactory.getInstance()
        if fromColumn -% 1 == goColumn:
            return directionFactory.LEFT
        elif fromColumn +% 1 == goColumn:
            return directionFactory.RIGHT
        elif fromRow -% 1 == goRow:
            return directionFactory.UP
        elif fromRow +% 1 == goRow:
            return directionFactory.DOWN
        elif fromGeographicMapCellPosition == toGeographicMapCellPosition:
            return directionFactory.NO_DIRECTION
        elif fromRow == goRow and fromColumn == goColumn:
            raise newJException("Exception", this.MESSAGE)
        return directionFactory.NOT_BORDERED_WITH

method getEightDirectionFromCellPositionToAdjacentCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.} =
        var fromColumn: int32 = fromGeographicMapCellPosition.getColumn()
        var fromRow: int32 = fromGeographicMapCellPosition.getRow()
        var goColumn: int32 = toGeographicMapCellPosition.getColumn()
        var goRow: int32 = toGeographicMapCellPosition.getRow()
        var directionFactory: DirectionFactory = DirectionFactory.getInstance()
        if fromRow == goRow:
            if fromColumn -% 1 == goColumn:
                return directionFactory.LEFT
            elif fromColumn +% 1 == goColumn:
                return directionFactory.RIGHT
        elif fromRow -% 1 == goRow:
            if fromColumn == goColumn:
                return directionFactory.UP
            if fromColumn -% 1 == goColumn:
                return directionFactory.UP_LEFT
            elif fromColumn +% 1 == goColumn:
                return directionFactory.UP_RIGHT
        elif fromRow +% 1 == goRow:
            if fromColumn == goColumn:
                return directionFactory.DOWN
            if fromColumn -% 1 == goColumn:
                return directionFactory.DOWN_LEFT
            elif fromColumn +% 1 == goColumn:
                return directionFactory.DOWN_RIGHT
        elif fromGeographicMapCellPosition == toGeographicMapCellPosition:
            return directionFactory.NO_DIRECTION
        elif fromRow == goRow and fromColumn == goColumn:
            raise newJException("Exception", this.MESSAGE)
        return directionFactory.NOT_BORDERED_WITH

method getDirectionFromCellPositionToCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.} =
        var fromColumn: int32 = fromGeographicMapCellPosition.getColumn()
        var fromRow: int32 = fromGeographicMapCellPosition.getRow()
        var goColumn: int32 = toGeographicMapCellPosition.getColumn()
        var goRow: int32 = toGeographicMapCellPosition.getRow()
        var directionFactory: DirectionFactory = DirectionFactory.getInstance()
        if fromColumn > goColumn:
            return directionFactory.LEFT
        elif fromColumn < goColumn:
            return directionFactory.RIGHT
        elif fromRow > goRow:
            return directionFactory.UP
        elif fromRow < goRow:
            return directionFactory.DOWN
        let stringMaker: StringMaker = newStringMaker()
        let string: string = stringMaker.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition)).append(" == ").append(CellPosition.toStringCellPosition(toGeographicMapCellPosition)).toString()
        stringMaker.delete(0, stringMaker.length())
        raise newJException("Exception", stringMaker.append("Error: ").append(string).toString())

method getEightDirectionFromCellPositionToCellPosition*(this: GeographicMapDirectionUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): Direction {.base, discardable.} =
        var fromColumn: int32 = fromGeographicMapCellPosition.getColumn()
        var fromRow: int32 = fromGeographicMapCellPosition.getRow()
        var goColumn: int32 = toGeographicMapCellPosition.getColumn()
        var goRow: int32 = toGeographicMapCellPosition.getRow()
        var directionFactory: DirectionFactory = DirectionFactory.getInstance()
        if fromGeographicMapCellPosition == toGeographicMapCellPosition:
            return directionFactory.NO_DIRECTION
        elif fromRow == goRow:
            if fromColumn > goColumn:
                return directionFactory.LEFT
            elif fromColumn < goColumn:
                return directionFactory.RIGHT
        elif fromRow > goRow:
            if fromColumn > goColumn:
                return directionFactory.UP_LEFT
            elif fromColumn < goColumn:
                return directionFactory.UP_RIGHT
            elif fromColumn == goColumn:
                return directionFactory.UP
        elif fromRow < goRow:
            if fromColumn > goColumn:
                return directionFactory.DOWN_LEFT
            elif fromColumn < goColumn:
                return directionFactory.DOWN_RIGHT
            elif fromColumn == goColumn:
                return directionFactory.DOWN
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.ERROR)
        stringBuffer.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition))
        stringBuffer.append(this.EQUAL)
        stringBuffer.append(CellPosition.toStringCellPosition(toGeographicMapCellPosition))
        raise newJException("Exception", stringBuffer.toString())

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapDirectionUtil() {.used.} =
        discard GeographicMapDirectionUtil.getInstance()
        discard GeographicMapDirectionUtil.instance


when defined(jClinits):
    proc jclinitGeographicMapDirectionUtil*() =
        discard GeographicMapDirectionUtil.instance


