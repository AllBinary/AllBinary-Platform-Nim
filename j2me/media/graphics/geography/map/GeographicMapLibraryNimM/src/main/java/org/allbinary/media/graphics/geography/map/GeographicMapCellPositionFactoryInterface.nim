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
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    GeographicMapCellPositionFactoryInterface* = ref object of JObject

proc newGeographicMapCellPositionFactoryInterface*(): GeographicMapCellPositionFactoryInterface = GeographicMapCellPositionFactoryInterface()



method getInstance*(this: GeographicMapCellPositionFactoryInterface, geographicMapInterface: BasicGeographicMap, i_column: int32, i_row: int32, columns: int32, rows: int32, width: int32, height: int32): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

