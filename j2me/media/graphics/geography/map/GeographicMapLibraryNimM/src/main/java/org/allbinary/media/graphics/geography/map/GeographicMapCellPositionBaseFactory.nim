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
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    GeographicMapCellPositionBaseFactory* = ref object of JObject

proc newGeographicMapCellPositionBaseFactory*(): GeographicMapCellPositionBaseFactory
method getInstance*(this: GeographicMapCellPositionBaseFactory, geographicMapInterface: BasicGeographicMap): BasicGeographicMapCellPositionFactory {.base, discardable.}



proc initGeographicMapCellPositionBaseFactory*(this: GeographicMapCellPositionBaseFactory) =
    discard

proc newGeographicMapCellPositionBaseFactory*(): GeographicMapCellPositionBaseFactory =
    result = jnewNamed(GeographicMapCellPositionBaseFactory(), "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory")
    initGeographicMapCellPositionBaseFactory(result)

method getInstance*(this: GeographicMapCellPositionBaseFactory, geographicMapInterface: BasicGeographicMap): BasicGeographicMapCellPositionFactory {.base, discardable.} =
        return newBasicGeographicMapCellPositionFactory(geographicMapInterface)

