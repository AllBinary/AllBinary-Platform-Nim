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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Screen as ScreenModule
export ScreenModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/graphics/form/item/ABCustomItemInterface as ABCustomItemInterfaceModule
export ABCustomItemInterfaceModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule

type
    TileLayerItem* = ref object of ABCustomItem
        tiledLayer*: AllBinaryTiledLayer

converter jAsABCustomItemInterface*(value: TileLayerItem): ABCustomItemInterface = cast[ABCustomItemInterface](value)
converter jAsCustomItemInterface*(value: TileLayerItem): CustomItemInterface = cast[CustomItemInterface](value)
proc newTileLayerItem*(label: string, tiledLayer: AllBinaryTiledLayer, layout: int32, altText: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): TileLayerItem
proc initTileLayerItem*(this: TileLayerItem, label: string, tiledLayer: AllBinaryTiledLayer, layout: int32, altText: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor)
method setOwner*(this: TileLayerItem, owner: Screen)
method getMinimumWidth*(this: TileLayerItem): int32 {.discardable.}
method getMinimumHeight*(this: TileLayerItem): int32 {.discardable.}
method getMinContentHeight*(this: TileLayerItem): int32 {.discardable.}
method getMinContentWidth*(this: TileLayerItem): int32 {.discardable.}
method getPrefContentHeight*(this: TileLayerItem, width: int32): int32 {.discardable.}
method getPrefContentWidth*(this: TileLayerItem, height: int32): int32 {.discardable.}
method paintXY*(this: TileLayerItem, graphics: Graphics, x: int32, y: int32)
method paintUnselected*(this: TileLayerItem, graphics: Graphics, x: int32, y: int32)
method getLabel*(this: TileLayerItem): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTileLayerItem(this: TileLayerItem) =
    
    discard

proc initTileLayerItem*(this: TileLayerItem, label: string, tiledLayer: AllBinaryTiledLayer, layout: int32, altText: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor) =
        initABCustomItem(this, label, backgroundBasicColor, foregroundBasicColor)
        this.initFieldsTileLayerItem()
        this.tiledLayer = tiledLayer

proc newTileLayerItem*(label: string, tiledLayer: AllBinaryTiledLayer, layout: int32, altText: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): TileLayerItem =
    result = TileLayerItem()
    initTileLayerItem(result, label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor)

method setOwner*(this: TileLayerItem, owner: Screen) =
        discard

method getMinimumWidth*(this: TileLayerItem): int32 {.discardable.} =
        return this.tiledLayer.getWidth()

method getMinimumHeight*(this: TileLayerItem): int32 {.discardable.} =
        return this.tiledLayer.getHeight()

method getMinContentHeight*(this: TileLayerItem): int32 {.discardable.} =
        return this.tiledLayer.getHeight()

method getMinContentWidth*(this: TileLayerItem): int32 {.discardable.} =
        return this.tiledLayer.getWidth()

method getPrefContentHeight*(this: TileLayerItem, width: int32): int32 {.discardable.} =
        return this.tiledLayer.getHeight()

method getPrefContentWidth*(this: TileLayerItem, height: int32): int32 {.discardable.} =
        return this.tiledLayer.getWidth()

method paintXY*(this: TileLayerItem, graphics: Graphics, x: int32, y: int32) =
        this.tiledLayer.setPosition(x, y, this.tiledLayer.getZP())
        this.tiledLayer.paint(graphics)

method paintUnselected*(this: TileLayerItem, graphics: Graphics, x: int32, y: int32) =
        discard

method getLabel*(this: TileLayerItem): string {.discardable.} =
        return procCall ABCustomItem(this).getLabel()

when declared(newTileLayerItemHook6):
    newTileLayerItemHook6 = proc (label: string, tiledLayer: AllBinaryTiledLayer, layout: int32, altText: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): ABCustomItem = newTileLayerItem(label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor)

