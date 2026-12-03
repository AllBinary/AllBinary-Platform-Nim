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
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    GeographicMapCellPositionFactoryInitVisitorInterface* = ref object of JObject

proc newGeographicMapCellPositionFactoryInitVisitorInterface*(): GeographicMapCellPositionFactoryInitVisitorInterface = GeographicMapCellPositionFactoryInitVisitorInterface()



method visit*(this: GeographicMapCellPositionFactoryInitVisitorInterface, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition) {.base.} =
        raise newJException("AbstractMethodError", "visit")

