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
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule

type
    GeographicMapCellPosition* = ref object of CellPosition
        point*: GPoint
        midPoint*: GPoint

proc newGeographicMapCellPosition*(column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32): GeographicMapCellPosition
proc initGeographicMapCellPosition*(this: GeographicMapCellPosition, column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32)
method getPoint*(this: GeographicMapCellPosition): GPoint {.base, discardable.}
method getMidPoint*(this: GeographicMapCellPosition): GPoint {.base, discardable.}
method setMidPoint*(this: GeographicMapCellPosition, midPoint: GPoint) {.base.}

import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPosition(this: GeographicMapCellPosition) =
    
    
    discard

proc initGeographicMapCellPosition*(this: GeographicMapCellPosition, column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32) =
        initCellPosition(this, column, row, columns, rows)
        this.initFieldsGeographicMapCellPosition()
        var x: int32 = this.getColumn() *% width
        var y: int32 = this.getRow() *% height
        let pointFactory: PointFactory = PointFactory.getInstance()
        this.point = pointFactory.createXY(x, y)
        this.midPoint = pointFactory.createXY(x +% (ashr(width, 1)), y +% (ashr(height, 1)))

proc newGeographicMapCellPosition*(column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32): GeographicMapCellPosition =
    result = jnewNamed(GeographicMapCellPosition(), "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
    initGeographicMapCellPosition(result, column, row, columns, rows, width, height)

method getPoint*(this: GeographicMapCellPosition): GPoint {.base, discardable.} =
        return this.point

method getMidPoint*(this: GeographicMapCellPosition): GPoint {.base, discardable.} =
        return this.midPoint

method setMidPoint*(this: GeographicMapCellPosition, midPoint: GPoint) {.base.} =
        this.midPoint = midPoint

when declared(newGeographicMapCellPositionHook6):
    newGeographicMapCellPositionHook6 = proc (column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32): CellPosition = newGeographicMapCellPosition(column, row, columns, rows, width, height)

