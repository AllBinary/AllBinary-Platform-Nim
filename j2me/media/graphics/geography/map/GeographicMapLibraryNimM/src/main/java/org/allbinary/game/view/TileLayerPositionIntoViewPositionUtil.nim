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
# package org.allbinary.game.view

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/view/TileLayerPositionIntoViewPosition as TileLayerPositionIntoViewPositionModule
export TileLayerPositionIntoViewPositionModule
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule

type
    TileLayerPositionIntoViewPositionUtil* = ref object of JObject

proc newTileLayerPositionIntoViewPositionUtil*(): TileLayerPositionIntoViewPositionUtil
proc init*(t: typedesc[TileLayerPositionIntoViewPositionUtil], gameCanvasInterface: AllBinaryGameCanvas, viewPosition: TileLayerPositionIntoViewPosition)

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule


proc initTileLayerPositionIntoViewPositionUtil*(this: TileLayerPositionIntoViewPositionUtil) =
    discard

proc newTileLayerPositionIntoViewPositionUtil*(): TileLayerPositionIntoViewPositionUtil =
    result = jnewNamed(TileLayerPositionIntoViewPositionUtil(), "org.allbinary.game.view.TileLayerPositionIntoViewPositionUtil")
    initTileLayerPositionIntoViewPositionUtil(result)

proc init*(t: typedesc[TileLayerPositionIntoViewPositionUtil], gameCanvasInterface: AllBinaryGameCanvas, viewPosition: TileLayerPositionIntoViewPosition) =
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(gameCanvasInterface.getLayerManager()))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        viewPosition.setTiledLayer(tiledLayer)

when defined(jStaticCheck):
    proc jStaticCheckTileLayerPositionIntoViewPositionUtil() {.used.} =
        TileLayerPositionIntoViewPositionUtil.init(default(AllBinaryGameCanvas), default(TileLayerPositionIntoViewPosition))


