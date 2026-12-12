#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/layer/geological/resources/GeologicalResource as GeologicalResourceModule
export GeologicalResourceModule

type
    GeologicalGeographicMapCellPosition* = ref object of GeographicMapCellPosition
        geologicalResource*: GeologicalResource

proc newGeologicalGeographicMapCellPosition*(column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32, geologicalResource: GeologicalResource): GeologicalGeographicMapCellPosition
proc initGeologicalGeographicMapCellPosition*(this: GeologicalGeographicMapCellPosition, column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32, geologicalResource: GeologicalResource)
method getGeologicalResource*(this: GeologicalGeographicMapCellPosition): GeologicalResource {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsGeologicalGeographicMapCellPosition(this: GeologicalGeographicMapCellPosition) =
    
    discard

proc initGeologicalGeographicMapCellPosition*(this: GeologicalGeographicMapCellPosition, column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32, geologicalResource: GeologicalResource) =
        initGeographicMapCellPosition(this, column, row, columns, rows, width, height)
        this.initFieldsGeologicalGeographicMapCellPosition()
        this.geologicalResource = geologicalResource

proc newGeologicalGeographicMapCellPosition*(column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32, geologicalResource: GeologicalResource): GeologicalGeographicMapCellPosition =
    result = jnewNamed(GeologicalGeographicMapCellPosition(), "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition")
    initGeologicalGeographicMapCellPosition(result, column, row, columns, rows, width, height, geologicalResource)

method getGeologicalResource*(this: GeologicalGeographicMapCellPosition): GeologicalResource {.base, discardable.} =
        return this.geologicalResource

when declared(newGeologicalGeographicMapCellPositionHook7):
    newGeologicalGeographicMapCellPositionHook7 = proc (column: int32, row: int32, columns: int32, rows: int32, width: int32, height: int32, geologicalResource: GeologicalResource): GeographicMapCellPosition = newGeologicalGeographicMapCellPosition(column, row, columns, rows, width, height, geologicalResource)

