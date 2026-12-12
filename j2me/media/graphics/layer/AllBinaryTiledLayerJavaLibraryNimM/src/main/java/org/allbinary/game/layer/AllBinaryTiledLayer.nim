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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/paint/PaintableInterface as PaintableInterfaceModule
export PaintableInterfaceModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/layer/NamedInterface as NamedInterfaceModule
export NamedInterfaceModule

type
    AllBinaryTiledLayer* = ref object of Layer
        cellWidth*: int32
        cellHeight*: int32
        halfWidth*: int32
        halfHeight*: int32
        halfCellWidth*: int32
        halfCellHeight*: int32
        dataId*: int32

converter jAsNamedInterface*(value: AllBinaryTiledLayer): NamedInterface = cast[NamedInterface](value)
converter jAsPaintableInterface*(value: AllBinaryTiledLayer): PaintableInterface = cast[PaintableInterface](value)
proc newAllBinaryTiledLayer*(dataId: int32, width: int32, height: int32, cellWidth: int32, cellHeight: int32): AllBinaryTiledLayer
proc initAllBinaryTiledLayer*(this: AllBinaryTiledLayer, dataId: int32, width: int32, height: int32, cellWidth: int32, cellHeight: int32)
method setCells*(this: AllBinaryTiledLayer, mapTwoDArray: JArray[JArray[int32]]) {.base.}
method updateCells*(this: AllBinaryTiledLayer, mapTwoDArray: JArray[JArray[int32]], fromTileId: int32, toTileId: int32) {.base.}
method getName*(this: AllBinaryTiledLayer): string {.discardable.}
method paint*(this: AllBinaryTiledLayer, graphics: Graphics)
method paintThreed*(this: AllBinaryTiledLayer, graphics: Graphics)
method getX2*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getY2*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getZ2*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getCellWidth*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getCellHeight*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getCell*(this: AllBinaryTiledLayer, col: int32, row: int32): int32 {.base, discardable.}
method getColumns*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getRows*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method setCell*(this: AllBinaryTiledLayer, col: int32, row: int32, tileIndex: int32) {.base.}
method getHalfWidth*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getHalfHeight*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getDataId*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getHalfCellWidth*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method getHalfCellHeight*(this: AllBinaryTiledLayer): int32 {.base, discardable.}
method isOnTileLayer*(this: AllBinaryTiledLayer, column: int32, row: int32): bool {.base, discardable.}
method getAnimatedTile*(this: AllBinaryTiledLayer, animationTileIndex: int32): int32 {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryTiledLayer(this: AllBinaryTiledLayer) =
    
    
    
    
    
    
    
    discard

proc initAllBinaryTiledLayer*(this: AllBinaryTiledLayer, dataId: int32, width: int32, height: int32, cellWidth: int32, cellHeight: int32) =
        initLayer(this, 0, 0)
        this.initFieldsAllBinaryTiledLayer()
        this.dataId = dataId
        this.setLayerWidth(width)
        this.setLayerHeight(height)
        jSuperStatement(procCall(Layer(this).setPosition(0, 0, 0)))
        this.cellWidth = cellWidth
        this.cellHeight = cellHeight
        this.halfWidth = (ashr(this.getWidth(), 1))
        this.halfHeight = (ashr(this.getHeight(), 1))
        this.halfCellWidth = (ashr(cellWidth, 1))
        this.halfCellHeight = (ashr(cellHeight, 1))

proc newAllBinaryTiledLayer*(dataId: int32, width: int32, height: int32, cellWidth: int32, cellHeight: int32): AllBinaryTiledLayer =
    result = jnewNamed(AllBinaryTiledLayer(), "org.allbinary.game.layer.AllBinaryTiledLayer")
    initAllBinaryTiledLayer(result, dataId, width, height, cellWidth, cellHeight)

method setCells*(this: AllBinaryTiledLayer, mapTwoDArray: JArray[JArray[int32]]) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Start: r: ")
        stringBuffer.appendint(mapTwoDArray.length)
        stringBuffer.append(" c: ")
        stringBuffer.appendint(mapTwoDArray[0].length)
        stringBuffer.append(" rows: ")
        stringBuffer.appendint(this.getRows())
        stringBuffer.append(" columns: ")
        stringBuffer.appendint(this.getColumns())
        this.logUtil.putF(stringBuffer.toString(), this, "setCells")
        let rows: int32 = this.getRows()
        let columns: int32 = this.getColumns()
        block:
            var col: int32 = 0
            while col < columns:
                defer: col = col +% 1
                block:
                    var row: int32 = 0
                    while row < rows:
                        defer: row = row +% 1
                        this.setCell(col, row, mapTwoDArray[row][col])

method updateCells*(this: AllBinaryTiledLayer, mapTwoDArray: JArray[JArray[int32]], fromTileId: int32, toTileId: int32) {.base.} =
        let rows: int32 = this.getRows()
        let columns: int32 = this.getColumns()
        block:
            var col: int32 = 0
            while col < columns:
                defer: col = col +% 1
                block:
                    var row: int32 = 0
                    while row < rows:
                        defer: row = row +% 1
                        if fromTileId == mapTwoDArray[row][col]:
                            mapTwoDArray[row][col] = toTileId
                            this.setCell(col, row, mapTwoDArray[row][col])

method getName*(this: AllBinaryTiledLayer): string {.discardable.} =
        return jClassName(this)

method paint*(this: AllBinaryTiledLayer, graphics: Graphics) =
        discard

method paintThreed*(this: AllBinaryTiledLayer, graphics: Graphics) =
        discard

method getX2*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.x +% this.getWidth()

method getY2*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.y +% this.getHeight()

method getZ2*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return int32((this.z +% this.getDepth()))

method getCellWidth*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.cellWidth

method getCellHeight*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.cellHeight

method getCell*(this: AllBinaryTiledLayer, col: int32, row: int32): int32 {.base, discardable.} =
        return -1

method getColumns*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return -1

method getRows*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return -1

method setCell*(this: AllBinaryTiledLayer, col: int32, row: int32, tileIndex: int32) {.base.} =
        discard

method getHalfWidth*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.halfWidth

method getHalfHeight*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.halfHeight

method getDataId*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.dataId

method getHalfCellWidth*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.halfCellWidth

method getHalfCellHeight*(this: AllBinaryTiledLayer): int32 {.base, discardable.} =
        return this.halfCellHeight

method isOnTileLayer*(this: AllBinaryTiledLayer, column: int32, row: int32): bool {.base, discardable.} =
        if this.getColumns() > column and this.getRows() > row and row >= 0 and column >= 0:
            return true
        else:
            return false

method getAnimatedTile*(this: AllBinaryTiledLayer, animationTileIndex: int32): int32 {.base, discardable.} =
        return animationTileIndex

when declared(newAllBinaryTiledLayerHook5):
    newAllBinaryTiledLayerHook5 = proc (dataId: int32, width: int32, height: int32, cellWidth: int32, cellHeight: int32): Layer = newAllBinaryTiledLayer(dataId, width, height, cellWidth, cellHeight)

