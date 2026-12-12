#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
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
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule

type
    GeologicalGeographicMapCellPositionFactory* = ref object of GeographicMapCellPositionFactoryInterface
        resourcePerMapCellType*: JArray[int32]

proc newGeologicalGeographicMapCellPositionFactory*(resourcePerMapCellType: JArray[int32]): GeologicalGeographicMapCellPositionFactory
proc initGeologicalGeographicMapCellPositionFactory*(this: GeologicalGeographicMapCellPositionFactory, resourcePerMapCellType: JArray[int32])
method getInstance*(this: GeologicalGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap, i_column: int32, i_row: int32, columns: int32, rows: int32, width: int32, height: int32): GeographicMapCellPosition {.discardable.}

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/game/rand/MyRandomFactory as MyRandomFactoryModule
export MyRandomFactoryModule
import org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition as GeologicalGeographicMapCellPositionModule
export GeologicalGeographicMapCellPositionModule
import org/allbinary/game/layer/geological/resources/GeologicalResource as GeologicalResourceModule
export GeologicalResourceModule


# Java field initializers run after the base initializer
proc initFieldsGeologicalGeographicMapCellPositionFactory(this: GeologicalGeographicMapCellPositionFactory) =
    
    discard

proc initGeologicalGeographicMapCellPositionFactory*(this: GeologicalGeographicMapCellPositionFactory, resourcePerMapCellType: JArray[int32]) =
        this.initFieldsGeologicalGeographicMapCellPositionFactory()
        this.resourcePerMapCellType = resourcePerMapCellType

proc newGeologicalGeographicMapCellPositionFactory*(resourcePerMapCellType: JArray[int32]): GeologicalGeographicMapCellPositionFactory =
    result = jnewNamed(GeologicalGeographicMapCellPositionFactory(), "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory")
    initGeologicalGeographicMapCellPositionFactory(result, resourcePerMapCellType)

method getInstance*(this: GeologicalGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap, i_column: int32, i_row: int32, columns: int32, rows: int32, width: int32, height: int32): GeographicMapCellPosition {.discardable.} =
        var tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var resources: int32 = this.resourcePerMapCellType[tiledLayer.getCell(i_column, i_row)] +% MyRandomFactory.getInstance().getAbsoluteNextInt(1000)
        return newGeologicalGeographicMapCellPosition(i_column, i_row, columns, rows, width, height, newGeologicalResource(resources))

