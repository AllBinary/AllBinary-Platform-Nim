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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    CurrentGeographicMapCellPositionInterface* = ref object of JObject

proc newCurrentGeographicMapCellPositionInterface*(): CurrentGeographicMapCellPositionInterface = CurrentGeographicMapCellPositionInterface()



method getCurrentGeographicMapCellPosition*(this: CurrentGeographicMapCellPositionInterface): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentGeographicMapCellPosition")

