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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    SimpleGeographicMap* = ref object of JObject
        commonStrings*: CommonStrings
        id*: int32
        name*: string
        cellTypeIdToGeographicMapCellType*: JArray[int32]
        tiledLayer*: AllBinaryTiledLayer
        foregroundBasicColor*: BasicColor
        backgroundBasicColor*: BasicColor
        geographicMapCellTypeFactory*: GeographicMapCellTypeFactory

proc newSimpleGeographicMap*(id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor): SimpleGeographicMap
proc initSimpleGeographicMap*(this: SimpleGeographicMap, id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor)
method getId*(this: SimpleGeographicMap): int32 {.base, discardable.}
method getName*(this: SimpleGeographicMap): string {.base, discardable.}
method reset*(this: SimpleGeographicMap) {.base.}
method getAllBinaryTiledLayer*(this: SimpleGeographicMap): AllBinaryTiledLayer {.base, discardable.}
method getCellTypeAt*(this: SimpleGeographicMap, cellPosition: GeographicMapCellPosition): GeographicMapCellType {.base, discardable.}
method getCellTypeFromMapCellTypeInt*(this: SimpleGeographicMap, cellTypeId: int32): int32 {.base, discardable.}
method getForegroundBasicColor*(this: SimpleGeographicMap): BasicColor {.base, discardable.}
method setForegroundBasicColor*(this: SimpleGeographicMap, foregroundBasicColor: BasicColor) {.base.}
method getBackgroundBasicColor*(this: SimpleGeographicMap): BasicColor {.base, discardable.}
method setBackgroundBasicColor*(this: SimpleGeographicMap, backgroundBasicColor: BasicColor) {.base.}

import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule


# Java field initializers run after the base initializer
proc initFieldsSimpleGeographicMap(this: SimpleGeographicMap) =
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    this.foregroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR
    this.backgroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR
    this.geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
    discard

proc initSimpleGeographicMap*(this: SimpleGeographicMap, id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor) =
        this.initFieldsSimpleGeographicMap()
        this.id = id
        this.name = name
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
        this.tiledLayer = tiledLayer
        this.setBackgroundBasicColor(backgroundBasicColor)
        this.setForegroundBasicColor(foregroundBasicColor)

proc newSimpleGeographicMap*(id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor): SimpleGeographicMap =
    result = jnewNamed(SimpleGeographicMap(), "org.allbinary.media.graphics.geography.map.SimpleGeographicMap")
    initSimpleGeographicMap(result, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)

method getId*(this: SimpleGeographicMap): int32 {.base, discardable.} =
        return this.id

method getName*(this: SimpleGeographicMap): string {.base, discardable.} =
        return this.name

method reset*(this: SimpleGeographicMap) {.base.} =
        discard

method getAllBinaryTiledLayer*(this: SimpleGeographicMap): AllBinaryTiledLayer {.base, discardable.} =
        return this.tiledLayer

method getCellTypeAt*(this: SimpleGeographicMap, cellPosition: GeographicMapCellPosition): GeographicMapCellType {.base, discardable.} =
        let i_column: int32 = cellPosition.getColumn()
        let i_row: int32 = cellPosition.getRow()
        var cellTypeId: int32 = this.tiledLayer.getCell(i_column, i_row)
        if cellTypeId < 0:
            cellTypeId = this.tiledLayer.getAnimatedTile(cellTypeId)
        return this.geographicMapCellTypeFactory.get(this.cellTypeIdToGeographicMapCellType[cellTypeId])

method getCellTypeFromMapCellTypeInt*(this: SimpleGeographicMap, cellTypeId: int32): int32 {.base, discardable.} =
        return this.cellTypeIdToGeographicMapCellType[cellTypeId]

method getForegroundBasicColor*(this: SimpleGeographicMap): BasicColor {.base, discardable.} =
        return this.foregroundBasicColor

method setForegroundBasicColor*(this: SimpleGeographicMap, foregroundBasicColor: BasicColor) {.base.} =
        this.foregroundBasicColor = foregroundBasicColor

method getBackgroundBasicColor*(this: SimpleGeographicMap): BasicColor {.base, discardable.} =
        return this.backgroundBasicColor

method setBackgroundBasicColor*(this: SimpleGeographicMap, backgroundBasicColor: BasicColor) {.base.} =
        this.backgroundBasicColor = backgroundBasicColor

