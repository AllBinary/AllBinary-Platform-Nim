#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    GeographicMapCellPositionAreaInterface* = ref object of JObject

proc newGeographicMapCellPositionAreaInterface*(): GeographicMapCellPositionAreaInterface = GeographicMapCellPositionAreaInterface()



method getNextSurroundingGeographicMapCellPosition*(this: GeographicMapCellPositionAreaInterface): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNextSurroundingGeographicMapCellPosition")

method getOccupyingGeographicMapCellPositionList*(this: GeographicMapCellPositionAreaInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOccupyingGeographicMapCellPositionList")

method getSurroundingGeographicMapCellPositionList*(this: GeographicMapCellPositionAreaInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSurroundingGeographicMapCellPositionList")

method update*(this: GeographicMapCellPositionAreaInterface, geographicMapInterface: BasicGeographicMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

