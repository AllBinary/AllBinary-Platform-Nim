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
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface as GeographicMapCellPositionFactoryInitVisitorInterfaceModule
export GeographicMapCellPositionFactoryInitVisitorInterfaceModule

type
    GeologicalGeographicMapCellPositionFactoryInitVisitor* = ref object of GeographicMapCellPositionFactoryInitVisitorInterface

proc newGeologicalGeographicMapCellPositionFactoryInitVisitor*(): GeologicalGeographicMapCellPositionFactoryInitVisitor
method visit*(this: GeologicalGeographicMapCellPositionFactoryInitVisitor, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition)

import org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition as GeologicalGeographicMapCellPositionModule
export GeologicalGeographicMapCellPositionModule


proc initGeologicalGeographicMapCellPositionFactoryInitVisitor*(this: GeologicalGeographicMapCellPositionFactoryInitVisitor) =
    discard

proc newGeologicalGeographicMapCellPositionFactoryInitVisitor*(): GeologicalGeographicMapCellPositionFactoryInitVisitor =
    result = jnewNamed(GeologicalGeographicMapCellPositionFactoryInitVisitor(), "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactoryInitVisitor")
    initGeologicalGeographicMapCellPositionFactoryInitVisitor(result)

method visit*(this: GeologicalGeographicMapCellPositionFactoryInitVisitor, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition) =
        let geologicalGeographicMapCellPosition: GeologicalGeographicMapCellPosition = (GeologicalGeographicMapCellPosition(JObject(cellPosition)))
        geologicalGeographicMapCellPosition.getGeologicalResource().init()

