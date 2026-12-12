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
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface as GeographicMapCellPositionFactoryInitVisitorInterfaceModule
export GeographicMapCellPositionFactoryInitVisitorInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    NoGeographicMapCellPositionFactoryInitVisitor* = ref object of GeographicMapCellPositionFactoryInitVisitorInterface

proc newNoGeographicMapCellPositionFactoryInitVisitor*(): NoGeographicMapCellPositionFactoryInitVisitor
method visit*(this: NoGeographicMapCellPositionFactoryInitVisitor, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition)



proc initNoGeographicMapCellPositionFactoryInitVisitor*(this: NoGeographicMapCellPositionFactoryInitVisitor) =
    discard

proc newNoGeographicMapCellPositionFactoryInitVisitor*(): NoGeographicMapCellPositionFactoryInitVisitor =
    result = jnewNamed(NoGeographicMapCellPositionFactoryInitVisitor(), "org.allbinary.media.graphics.geography.map.NoGeographicMapCellPositionFactoryInitVisitor")
    initNoGeographicMapCellPositionFactoryInitVisitor(result)

method visit*(this: NoGeographicMapCellPositionFactoryInitVisitor, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition) =
        discard

