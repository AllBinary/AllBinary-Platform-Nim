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
# package org.allbinary.game.view

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/view/ViewPosition as ViewPositionModule
export ViewPositionModule

type
    TileLayerPositionIntoViewPosition* = ref object of ViewPosition
        tiledLayer*: Layer

proc newTileLayerPositionIntoViewPosition*(): TileLayerPositionIntoViewPosition
proc initTileLayerPositionIntoViewPosition*(this: TileLayerPositionIntoViewPosition)
method getX*(this: TileLayerPositionIntoViewPosition): int32 {.discardable.}
method getY*(this: TileLayerPositionIntoViewPosition): int32 {.discardable.}
method getZ*(this: TileLayerPositionIntoViewPosition): int32 {.discardable.}
method setTiledLayer*(this: TileLayerPositionIntoViewPosition, tiledLayer: AllBinaryTiledLayer) {.base.}

import org/allbinary/layer/NullLayer as NullLayerModule
export NullLayerModule


# Java field initializers run after the base initializer
proc initFieldsTileLayerPositionIntoViewPosition(this: TileLayerPositionIntoViewPosition) =
    this.tiledLayer = NullLayer.getInstance()
    discard

proc initTileLayerPositionIntoViewPosition*(this: TileLayerPositionIntoViewPosition) =
        initViewPosition(this, 0, 0, 0)
        this.initFieldsTileLayerPositionIntoViewPosition()

proc newTileLayerPositionIntoViewPosition*(): TileLayerPositionIntoViewPosition =
    result = jnewNamed(TileLayerPositionIntoViewPosition(), "org.allbinary.game.view.TileLayerPositionIntoViewPosition")
    initTileLayerPositionIntoViewPosition(result)

method getX*(this: TileLayerPositionIntoViewPosition): int32 {.discardable.} =
        return procCall(ViewPosition(this).getX()) -% this.tiledLayer.getXP()

method getY*(this: TileLayerPositionIntoViewPosition): int32 {.discardable.} =
        return procCall(ViewPosition(this).getY()) -% this.tiledLayer.getYP()

method getZ*(this: TileLayerPositionIntoViewPosition): int32 {.discardable.} =
        return procCall(ViewPosition(this).getZ()) -% this.tiledLayer.getZP()

method setTiledLayer*(this: TileLayerPositionIntoViewPosition, tiledLayer: AllBinaryTiledLayer) {.base.} =
        this.tiledLayer = tiledLayer

when declared(newTileLayerPositionIntoViewPositionHook0):
    newTileLayerPositionIntoViewPositionHook0 = proc (): ViewPosition = newTileLayerPositionIntoViewPosition()

