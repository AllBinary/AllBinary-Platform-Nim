#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    MultiGeographicMapBehavior* = ref object of JObject

proc newMultiGeographicMapBehavior*(): MultiGeographicMapBehavior
method getCellTypeAt*(this: MultiGeographicMapBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition): JArray[GeographicMapCellType] {.base, discardable.}



proc initMultiGeographicMapBehavior*(this: MultiGeographicMapBehavior) =
    discard

proc newMultiGeographicMapBehavior*(): MultiGeographicMapBehavior =
    result = jnewNamed(MultiGeographicMapBehavior(), "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior")
    initMultiGeographicMapBehavior(result)

method getCellTypeAt*(this: MultiGeographicMapBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition): JArray[GeographicMapCellType] {.base, discardable.} =
        let size: int32 = geographicMapInterfaceArray.length
        var cellType: GeographicMapCellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
        block:
            var index: int32 = size
            while jPreDecrement(index) >= 0:
                cellType = geographicMapInterfaceArray[index].getCellTypeAt(geographicMapCellPosition)
                geographicMapCellTypeArray[index] = cellType
        return geographicMapCellTypeArray

