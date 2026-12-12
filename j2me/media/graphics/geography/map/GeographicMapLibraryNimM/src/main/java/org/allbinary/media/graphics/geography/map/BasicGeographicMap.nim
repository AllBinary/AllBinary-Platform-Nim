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
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/logic/math/MathUtil as MathUtilModule
export MathUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMap as SimpleGeographicMapModule
export SimpleGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapInterface as GeographicMapInterfaceModule
export GeographicMapInterfaceModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory as GeographicMapCellPositionBaseFactoryModule
export GeographicMapCellPositionBaseFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule

type
    BasicGeographicMap* = ref object of SimpleGeographicMap
        mathUtil*: MathUtil
        geographicMapCellPositionFactory*: BasicGeographicMapCellPositionFactory
        geographicMapCellPositionFactoryInterface*: GeographicMapCellPositionFactoryInterface
        geographicMapCellTypeFactoryOfBasicGeographicMap*: GeographicMapCellTypeFactory

converter jAsGeographicMapInterface*(value: BasicGeographicMap): GeographicMapInterface = cast[GeographicMapInterface](value)
proc newBasicGeographicMap*(id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): BasicGeographicMap
proc initBasicGeographicMap*(this: BasicGeographicMap, id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory)
method getCellPosition*(this: BasicGeographicMap, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.}
method getCellPositionNoThrow*(this: BasicGeographicMap, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.}
method isOfFourDirections*(this: BasicGeographicMap, oldGeographicMapCellPosition: GeographicMapCellPosition, newGeographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.}
method getCellPositionAtXY*(this: BasicGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.}
method getCellPositionAtXYNoThrow*(this: BasicGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.}
method isOnMap*(this: BasicGeographicMap, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.}
method getCellPositionAtNoThrow*(this: BasicGeographicMap, x: int32, y: int32, x2: int32, y2: int32, geographicMapCellPositionList: BasicArrayList): BasicArrayList {.base, discardable.}
method getCellPositionsAt*(this: BasicGeographicMap, layer: Layer, currentCellPositionArray: JArray[JArray[GeographicMapCellPosition]], cellPositionArray: JArray[JArray[GeographicMapCellPosition]]): bool {.discardable.}
method getCellTypeAtXY*(this: BasicGeographicMap, x: int32, y: int32): GeographicMapCellType {.discardable.}
method getGeographicMapCellPositionFactory*(this: BasicGeographicMap): BasicGeographicMapCellPositionFactory {.discardable.}
method getGeographicMapCellPositionFactoryInterface*(this: BasicGeographicMap): GeographicMapCellPositionFactoryInterface {.discardable.}
method getGeographicMapCellTypeFactory*(this: BasicGeographicMap): GeographicMapCellTypeFactory {.base, discardable.}
method getId*(this: BasicGeographicMap): int32 {.discardable.}
method getName*(this: BasicGeographicMap): string {.discardable.}
method reset*(this: BasicGeographicMap)
method getAllBinaryTiledLayer*(this: BasicGeographicMap): AllBinaryTiledLayer {.discardable.}
method getCellTypeFromMapCellTypeInt*(this: BasicGeographicMap, cellTypeId: int32): int32 {.discardable.}
method getCellTypeAt*(this: BasicGeographicMap, cellPosition: GeographicMapCellPosition): GeographicMapCellType {.discardable.}
method getForegroundBasicColor*(this: BasicGeographicMap): BasicColor {.discardable.}
method getBackgroundBasicColor*(this: BasicGeographicMap): BasicColor {.discardable.}

import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule

var BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue: JArray[BasicGeographicMap]
var BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet = false
var BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYFailed = false
proc NULL_BASIC_GEOGRAPHIC_MAP_ARRAY*(t: typedesc[BasicGeographicMap]): JArray[BasicGeographicMap] =
    if not BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet:
        BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet = true
        try:
            BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue = newJArray[BasicGeographicMap](0, default(BasicGeographicMap))
        except JException:
            BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYFailed = true
            raise
    elif BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGeographicMap")
    BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue


# Java field initializers run after the base initializer
proc initFieldsBasicGeographicMap(this: BasicGeographicMap) =
    this.mathUtil = MathUtil.getInstance()
    
    
    
    discard

proc initBasicGeographicMap*(this: BasicGeographicMap, id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory) =
        initSimpleGeographicMap(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        this.initFieldsBasicGeographicMap()
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface
        this.geographicMapCellPositionFactory = geographicMapCellPositionBaseFactory.getInstance(this)
        this.geographicMapCellTypeFactoryOfBasicGeographicMap = geographicMapCellTypeFactory

proc newBasicGeographicMap*(id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): BasicGeographicMap =
    result = jnewNamed(BasicGeographicMap(), "org.allbinary.media.graphics.geography.map.BasicGeographicMap")
    initBasicGeographicMap(result, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)

method getCellPosition*(this: BasicGeographicMap, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.} =
        case direction
        of 0:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() -% 1, oldGeographicMapCellPosition.getRow())
        of 1:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() +% 1, oldGeographicMapCellPosition.getRow())
        of 2:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() -% 1)
        of 3:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() +% 1)
        else:
                raise newJException("Exception", "Only Four Directions")

method getCellPositionNoThrow*(this: BasicGeographicMap, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.} =
        case direction
        of 0:
                if oldGeographicMapCellPosition.getColumn() -% 1 >= 0:
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() -% 1, oldGeographicMapCellPosition.getRow())
                else:
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        of 1:
                if oldGeographicMapCellPosition.getColumn() +% 1 < this.getAllBinaryTiledLayer().getColumns():
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() +% 1, oldGeographicMapCellPosition.getRow())
                else:
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        of 2:
                if oldGeographicMapCellPosition.getRow() -% 1 >= 0:
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() -% 1)
                else:
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        of 3:
                if oldGeographicMapCellPosition.getRow() +% 1 < this.getAllBinaryTiledLayer().getRows():
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() +% 1)
                else:
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        else:
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

method isOfFourDirections*(this: BasicGeographicMap, oldGeographicMapCellPosition: GeographicMapCellPosition, newGeographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        block:
            var index: int32 = 0
            while index < 4:
                defer: index = index +% 1
                if (jSame(newGeographicMapCellPosition, this.getCellPositionNoThrow(index, oldGeographicMapCellPosition))):
                    return true
        return false

method getCellPositionAtXY*(this: BasicGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.} =
        let allBinaryTiledLayer: AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        let i_column: int32 = this.mathUtil.abs(x div allBinaryTiledLayer.getCellHeight())
        let i_row: int32 = this.mathUtil.abs(y div allBinaryTiledLayer.getCellWidth())
        return this.geographicMapCellPositionFactory.getAt(i_column, i_row)

method getCellPositionAtXYNoThrow*(this: BasicGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.} =
        let allBinaryTiledLayer: AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        let i_column: int32 = this.mathUtil.abs(x div allBinaryTiledLayer.getCellHeight())
        let i_row: int32 = this.mathUtil.abs(y div allBinaryTiledLayer.getCellWidth())
        if allBinaryTiledLayer.getColumns() > i_column and allBinaryTiledLayer.getRows() > i_row:
            try:
                return this.geographicMapCellPositionFactory.getAt(i_column, i_row)
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        else:
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

method isOnMap*(this: BasicGeographicMap, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        let allBinaryTiledLayer: AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        let i_column: int32 = geographicMapCellPosition.getColumn()
        let i_row: int32 = geographicMapCellPosition.getRow()
        if allBinaryTiledLayer.getColumns() > i_column and allBinaryTiledLayer.getRows() > i_row:
            return true
        else:
            return false

method getCellPositionAtNoThrow*(this: BasicGeographicMap, x: int32, y: int32, x2: int32, y2: int32, geographicMapCellPositionList: BasicArrayList): BasicArrayList {.base, discardable.} =
        geographicMapCellPositionList.clear()
        let allBinaryTiledLayer: AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        let i_columnMin: int32 = this.mathUtil.abs(x div allBinaryTiledLayer.getCellHeight())
        let i_rowMin: int32 = this.mathUtil.abs(y div allBinaryTiledLayer.getCellWidth())
        let i_columnMax: int32 = this.mathUtil.abs(x2 div allBinaryTiledLayer.getCellHeight()) +% 1
        let i_rowMax: int32 = this.mathUtil.abs(y2 div allBinaryTiledLayer.getCellWidth()) +% 1
        block:
            var columnIndex: int32 = i_columnMin
            while columnIndex < i_columnMax:
                defer: columnIndex = columnIndex +% 1
                block:
                    var rowIndex: int32 = i_rowMin
                    while rowIndex < i_rowMax:
                        defer: rowIndex = rowIndex +% 1
                        if allBinaryTiledLayer.getColumns() > columnIndex and allBinaryTiledLayer.getRows() > rowIndex:
                            geographicMapCellPositionList.add(this.geographicMapCellPositionFactory.getAt(columnIndex, rowIndex))
        return geographicMapCellPositionList

method getCellPositionsAt*(this: BasicGeographicMap, layer: Layer, currentCellPositionArray: JArray[JArray[GeographicMapCellPosition]], cellPositionArray: JArray[JArray[GeographicMapCellPosition]]): bool {.discardable.} =
        var hasChanged: bool = false
        let size: int32 = cellPositionArray.length
        let size2: int32 = cellPositionArray[0].length
        let xPortion: int32 = layer.getXP() div (size -% 1)
        let yPortion: int32 = layer.getYP() div (size -% 1)
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                block:
                    var index2: int32 = 0
                    while index2 < size2:
                        defer: index2 = index2 +% 1
                        let x: int32 = xPortion *% index
                        let y: int32 = yPortion *% index
                        cellPositionArray[index][index2] = this.getCellPositionAtXY(x, y)
                        if currentCellPositionArray[index][index2] != cellPositionArray[index][index2]:
                            hasChanged = true
        return hasChanged

method getCellTypeAtXY*(this: BasicGeographicMap, x: int32, y: int32): GeographicMapCellType {.discardable.} =
        var cellPosition: GeographicMapCellPosition = this.getCellPositionAtXY(x, y)
        return this.getCellTypeAt(cellPosition)

method getGeographicMapCellPositionFactory*(this: BasicGeographicMap): BasicGeographicMapCellPositionFactory {.discardable.} =
        return this.geographicMapCellPositionFactory

method getGeographicMapCellPositionFactoryInterface*(this: BasicGeographicMap): GeographicMapCellPositionFactoryInterface {.discardable.} =
        return this.geographicMapCellPositionFactoryInterface

method getGeographicMapCellTypeFactory*(this: BasicGeographicMap): GeographicMapCellTypeFactory {.base, discardable.} =
        return this.geographicMapCellTypeFactoryOfBasicGeographicMap

method getId*(this: BasicGeographicMap): int32 {.discardable.} =
        return procCall(SimpleGeographicMap(this).getId())

method getName*(this: BasicGeographicMap): string {.discardable.} =
        return procCall(SimpleGeographicMap(this).getName())

method reset*(this: BasicGeographicMap) =
        jSuperStatement(procCall(SimpleGeographicMap(this).reset()))

method getAllBinaryTiledLayer*(this: BasicGeographicMap): AllBinaryTiledLayer {.discardable.} =
        return procCall(SimpleGeographicMap(this).getAllBinaryTiledLayer())

method getCellTypeFromMapCellTypeInt*(this: BasicGeographicMap, cellTypeId: int32): int32 {.discardable.} =
        return procCall(SimpleGeographicMap(this).getCellTypeFromMapCellTypeInt(cellTypeId))

method getCellTypeAt*(this: BasicGeographicMap, cellPosition: GeographicMapCellPosition): GeographicMapCellType {.discardable.} =
        return procCall(SimpleGeographicMap(this).getCellTypeAt(cellPosition))

method getForegroundBasicColor*(this: BasicGeographicMap): BasicColor {.discardable.} =
        return procCall(SimpleGeographicMap(this).getForegroundBasicColor())

method getBackgroundBasicColor*(this: BasicGeographicMap): BasicColor {.discardable.} =
        return procCall(SimpleGeographicMap(this).getBackgroundBasicColor())

when defined(jStaticCheck):
    proc jStaticCheckBasicGeographicMap() {.used.} =
        discard BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY


when defined(jClinits):
    proc jclinitBasicGeographicMap*() =
        discard BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY


when declared(newBasicGeographicMapHook9):
    newBasicGeographicMapHook9 = proc (id: int32, name: string, cellTypeIdToGeographicMapCellType: JArray[int32], tiledLayer: AllBinaryTiledLayer, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): SimpleGeographicMap = newBasicGeographicMap(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)

