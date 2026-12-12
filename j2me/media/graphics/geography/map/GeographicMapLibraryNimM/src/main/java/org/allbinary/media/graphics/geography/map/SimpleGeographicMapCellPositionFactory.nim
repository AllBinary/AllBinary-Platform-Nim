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
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    SimpleGeographicMapCellPositionFactory* = ref object of GeographicMapCellPositionFactoryInterface

proc newSimpleGeographicMapCellPositionFactory*(): SimpleGeographicMapCellPositionFactory
method getInstance*(this: SimpleGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap, i_column: int32, i_row: int32, columns: int32, rows: int32, width: int32, height: int32): GeographicMapCellPosition {.discardable.}


var SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue: GeographicMapCellPosition
var SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet = false
var SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONFailed = false
proc NULL_GEOGRAPHIC_MAP_CELL_POSITION*(t: typedesc[SimpleGeographicMapCellPositionFactory]): GeographicMapCellPosition =
    if not SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet:
        SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet = true
        try:
            SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue = newGeographicMapCellPosition(-1, -1, -1, -1, -1, -1)
        except JException:
            SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONFailed = true
            raise
    elif SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SimpleGeographicMapCellPositionFactory")
    SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue


proc initSimpleGeographicMapCellPositionFactory*(this: SimpleGeographicMapCellPositionFactory) =
    discard

proc newSimpleGeographicMapCellPositionFactory*(): SimpleGeographicMapCellPositionFactory =
    result = jnewNamed(SimpleGeographicMapCellPositionFactory(), "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
    initSimpleGeographicMapCellPositionFactory(result)

method getInstance*(this: SimpleGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap, i_column: int32, i_row: int32, columns: int32, rows: int32, width: int32, height: int32): GeographicMapCellPosition {.discardable.} =
        return newGeographicMapCellPosition(i_column, i_row, columns, rows, width, height)

when defined(jStaticCheck):
    proc jStaticCheckSimpleGeographicMapCellPositionFactory() {.used.} =
        discard SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION


when defined(jClinits):
    proc jclinitSimpleGeographicMapCellPositionFactory*() =
        discard SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION


