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
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/lcdui/Font as FontModule
export FontModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/game/TiledLayer as TiledLayerModule
export TiledLayerModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule

type
    AllBinaryJ2METiledLayer* = ref object of AllBinaryTiledLayer
        tiledLayerP*: TiledLayer
        debugColor*: int32
        font2*: Font

proc newAllBinaryJ2METiledLayer*(dataId: int32, tiledLayer: TiledLayer, mapTwoDArray: JArray[JArray[int32]], debugColor: int32): AllBinaryJ2METiledLayer
proc initAllBinaryJ2METiledLayer*(this: AllBinaryJ2METiledLayer, dataId: int32, tiledLayer: TiledLayer, mapTwoDArray: JArray[JArray[int32]], debugColor: int32)
method paint*(this: AllBinaryJ2METiledLayer, graphics: Graphics)
method paintDebug*(this: AllBinaryJ2METiledLayer, graphics: Graphics) {.base.}
method moveDXY*(this: AllBinaryJ2METiledLayer, dx: int32, dy: int32)
method setPosition*(this: AllBinaryJ2METiledLayer, x: int32, y: int32, z: int32)
method getTiledLayer*(this: AllBinaryJ2METiledLayer): TiledLayer {.base, discardable.}
method getCellWidth*(this: AllBinaryJ2METiledLayer): int32 {.discardable.}
method getCellHeight*(this: AllBinaryJ2METiledLayer): int32 {.discardable.}
method getCell*(this: AllBinaryJ2METiledLayer, col: int32, row: int32): int32 {.discardable.}
method getColumns*(this: AllBinaryJ2METiledLayer): int32 {.discardable.}
method getRows*(this: AllBinaryJ2METiledLayer): int32 {.discardable.}
method setCell*(this: AllBinaryJ2METiledLayer, col: int32, row: int32, index: int32)
method getAnimatedTile*(this: AllBinaryJ2METiledLayer, animationTileIndex: int32): int32 {.discardable.}

import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryJ2METiledLayer(this: AllBinaryJ2METiledLayer) =
    
    
    this.font2 = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 4)
    discard

proc initAllBinaryJ2METiledLayer*(this: AllBinaryJ2METiledLayer, dataId: int32, tiledLayer: TiledLayer, mapTwoDArray: JArray[JArray[int32]], debugColor: int32) =
        initAllBinaryTiledLayer(this, dataId, tiledLayer.getWidth(), tiledLayer.getHeight(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight())
        this.initFieldsAllBinaryJ2METiledLayer()
        this.tiledLayerP = tiledLayer
        this.debugColor = debugColor
        this.setCells(mapTwoDArray)

proc newAllBinaryJ2METiledLayer*(dataId: int32, tiledLayer: TiledLayer, mapTwoDArray: JArray[JArray[int32]], debugColor: int32): AllBinaryJ2METiledLayer =
    result = jnewNamed(AllBinaryJ2METiledLayer(), "org.allbinary.game.layer.AllBinaryJ2METiledLayer")
    initAllBinaryJ2METiledLayer(result, dataId, tiledLayer, mapTwoDArray, debugColor)

method paint*(this: AllBinaryJ2METiledLayer, graphics: Graphics) =
        this.tiledLayerP.paint(graphics)

method paintDebug*(this: AllBinaryJ2METiledLayer, graphics: Graphics) {.base.} =
        let font: Font = graphics.getFont()
        graphics.setFont(this.font2)
        graphics.setColor(this.debugColor)
        var x: int32 = this.tiledLayerP.getX()
        var y: int32 = this.tiledLayerP.getY()
        var firstColumn: int32 = 0
        var firstRow: int32 = 0
        let totalColumns: int32 = this.tiledLayerP.getColumns()
        let totalRows: int32 = this.tiledLayerP.getRows()
        var x0: int32 = x
        var tile: int32 = 0
        let tileHeight: int32 = this.tiledLayerP.getCellHeight()
        let tileWidth: int32 = this.tiledLayerP.getCellWidth()
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let stringMaker: StringMaker = newStringMaker()
        block:
            var rowIndex: int32 = firstRow
            while rowIndex < totalRows:
                defer:
                    rowIndex = rowIndex +% 1
                    y = y +% tileHeight
                x = x0
                block:
                    var columnIndex: int32 = firstColumn
                    while columnIndex < totalColumns:
                        defer:
                            columnIndex = columnIndex +% 1
                            x = x +% tileWidth
                        tile = this.tiledLayerP.getCell(columnIndex, rowIndex)
                        if tile < 0:
                            tile = this.tiledLayerP.getAnimatedTile(tile)
                        if tile == 0:
                            continue
                        tile = tile -% 1
                        stringMaker.delete(0, stringMaker.length())
                        graphics.drawString(stringMaker.appendint(columnIndex).append(commonSeps.COMMA).appendint(rowIndex).append(commonSeps.COLON).appendint(tile).toString(), x +% 5, y +% 10, 0)
        graphics.setFont(font)

method moveDXY*(this: AllBinaryJ2METiledLayer, dx: int32, dy: int32) =
        this.tiledLayerP.move(dx, dy)
        jSuperStatement(procCall(AllBinaryTiledLayer(this).moveDXY(-dx, -dy)))

method setPosition*(this: AllBinaryJ2METiledLayer, x: int32, y: int32, z: int32) =
        this.tiledLayerP.setPosition(x, y)
        jSuperStatement(procCall(AllBinaryTiledLayer(this).setPosition(-x, -y, z)))

method getTiledLayer*(this: AllBinaryJ2METiledLayer): TiledLayer {.base, discardable.} =
        return this.tiledLayerP

method getCellWidth*(this: AllBinaryJ2METiledLayer): int32 {.discardable.} =
        return this.tiledLayerP.getCellWidth()

method getCellHeight*(this: AllBinaryJ2METiledLayer): int32 {.discardable.} =
        return this.tiledLayerP.getCellHeight()

method getCell*(this: AllBinaryJ2METiledLayer, col: int32, row: int32): int32 {.discardable.} =
        return this.tiledLayerP.getCell(col, row)

method getColumns*(this: AllBinaryJ2METiledLayer): int32 {.discardable.} =
        return this.tiledLayerP.getColumns()

method getRows*(this: AllBinaryJ2METiledLayer): int32 {.discardable.} =
        return this.tiledLayerP.getRows()

method setCell*(this: AllBinaryJ2METiledLayer, col: int32, row: int32, index: int32) =
        this.tiledLayerP.setCell(col, row, index)

method getAnimatedTile*(this: AllBinaryJ2METiledLayer, animationTileIndex: int32): int32 {.discardable.} =
        return this.tiledLayerP.getAnimatedTile(animationTileIndex)

when declared(newAllBinaryJ2METiledLayerHook4):
    newAllBinaryJ2METiledLayerHook4 = proc (dataId: int32, tiledLayer: TiledLayer, mapTwoDArray: JArray[JArray[int32]], debugColor: int32): AllBinaryTiledLayer = newAllBinaryJ2METiledLayer(dataId, tiledLayer, mapTwoDArray, debugColor)

