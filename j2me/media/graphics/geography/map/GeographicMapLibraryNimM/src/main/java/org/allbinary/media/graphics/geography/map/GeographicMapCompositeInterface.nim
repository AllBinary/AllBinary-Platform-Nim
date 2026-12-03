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
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    GeographicMapCompositeInterface* = ref object of JObject

proc newGeographicMapCompositeInterface*(): GeographicMapCompositeInterface = GeographicMapCompositeInterface()



method geographicMapCellTypeArray*(this: GeographicMapCompositeInterface): JArray[GeographicMapCellType] {.base, discardable.} =
        raise newJException("AbstractMethodError", "geographicMapCellTypeArray")

method getGeographicMapInterface*(this: GeographicMapCompositeInterface): JArray[BasicGeographicMap] {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGeographicMapInterface")

method setGeographicMapInterface*(this: GeographicMapCompositeInterface, geographicMapInterface: JArray[BasicGeographicMap]) {.base.} =
        raise newJException("AbstractMethodError", "setGeographicMapInterface")

