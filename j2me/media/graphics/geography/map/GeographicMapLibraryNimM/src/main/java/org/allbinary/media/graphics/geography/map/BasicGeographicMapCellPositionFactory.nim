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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface as GeographicMapCellPositionFactoryInitVisitorInterfaceModule
export GeographicMapCellPositionFactoryInitVisitorInterfaceModule

type
    BasicGeographicMapCellPositionFactory* = ref object of JObject
        logUtil*: LogUtil
        geographicMapCellPositionArray*: JArray[JArray[GeographicMapCellPosition]]
        geographicMapInterface*: BasicGeographicMap
        geographicMapCellPositionFactoryInterface*: GeographicMapCellPositionFactoryInterface
        columns*: int32
        rows*: int32
        tiledLayer*: AllBinaryTiledLayer

proc newBasicGeographicMapCellPositionFactory*(geographicMapInterface: BasicGeographicMap): BasicGeographicMapCellPositionFactory
proc initBasicGeographicMapCellPositionFactory*(this: BasicGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap)
method init*(this: BasicGeographicMapCellPositionFactory) {.base.}
method visit*(this: BasicGeographicMapCellPositionFactory, geographicMapCelPositionFactoryInitVisitorInterface: GeographicMapCellPositionFactoryInitVisitorInterface) {.base.}
method getAt*(this: BasicGeographicMapCellPositionFactory, i_column: int32, i_row: int32): GeographicMapCellPosition {.base, discardable.}
method getInstance*(this: BasicGeographicMapCellPositionFactory, anotherMapGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.}
method createInstance*(this: BasicGeographicMapCellPositionFactory, i_column: int32, i_row: int32, width: int32, height: int32): GeographicMapCellPosition {.base, discardable.}
method getColumns*(this: BasicGeographicMapCellPositionFactory): int32 {.base, discardable.}
method getRows*(this: BasicGeographicMapCellPositionFactory): int32 {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsBasicGeographicMapCellPositionFactory(this: BasicGeographicMapCellPositionFactory) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    
    discard

proc initBasicGeographicMapCellPositionFactory*(this: BasicGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap) =
        this.initFieldsBasicGeographicMapCellPositionFactory()
        this.geographicMapInterface = geographicMapInterface
        this.geographicMapCellPositionFactoryInterface = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface()
        this.tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        this.columns = this.tiledLayer.getColumns()
        this.rows = this.tiledLayer.getRows()
        this.geographicMapCellPositionArray = newJArrayOf[JArray[GeographicMapCellPosition]](this.rows, proc (): JArray[GeographicMapCellPosition] = newJArray[GeographicMapCellPosition](this.columns, default(GeographicMapCellPosition)))
        this.init()

proc newBasicGeographicMapCellPositionFactory*(geographicMapInterface: BasicGeographicMap): BasicGeographicMapCellPositionFactory =
    result = jnewNamed(BasicGeographicMapCellPositionFactory(), "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory")
    initBasicGeographicMapCellPositionFactory(result, geographicMapInterface)

method init*(this: BasicGeographicMapCellPositionFactory) {.base.} =
        let tiledLayer: AllBinaryTiledLayer = this.tiledLayer
        let columns: int32 = this.getColumns()
        let rows: int32 = this.getRows()
        let width: int32 = tiledLayer.getCellWidth()
        let height: int32 = tiledLayer.getCellHeight()
        block:
            var column: int32 = 0
            while column < columns:
                defer: column = column +% 1
                block:
                    var row: int32 = 0
                    while row < rows:
                        defer: row = row +% 1
                        this.createInstance(column, row, width, height)

method visit*(this: BasicGeographicMapCellPositionFactory, geographicMapCelPositionFactoryInitVisitorInterface: GeographicMapCellPositionFactoryInitVisitorInterface) {.base.} =
        let tiledLayer: AllBinaryTiledLayer = this.tiledLayer
        let columns: int32 = this.getColumns()
        let rows: int32 = this.getRows()
        try:
            var cellPosition: GeographicMapCellPosition = nil
            block:
                var column: int32 = 0
                while column < columns:
                    defer: column = column +% 1
                    block:
                        var row: int32 = 0
                        while row < rows:
                            defer: row = row +% 1
                            cellPosition = this.getAt(column, row)
                            geographicMapCelPositionFactoryInitVisitorInterface.visit(tiledLayer, cellPosition)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonSeps: CommonSeps = CommonSeps.getInstance()
            this.logUtil.put(newStringMaker().append(commonSeps.BRACKET_OPEN).appendint(rows).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(columns).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e)
            raise e

method getAt*(this: BasicGeographicMapCellPositionFactory, i_column: int32, i_row: int32): GeographicMapCellPosition {.base, discardable.} =
        return this.geographicMapCellPositionArray[i_row][i_column]

method getInstance*(this: BasicGeographicMapCellPositionFactory, anotherMapGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.} =
        return this.getAt(anotherMapGeographicMapCellPosition.getColumn(), anotherMapGeographicMapCellPosition.getRow())

method createInstance*(this: BasicGeographicMapCellPositionFactory, i_column: int32, i_row: int32, width: int32, height: int32): GeographicMapCellPosition {.base, discardable.} =
        var cellPositionCanBeNull: JObject = this.geographicMapCellPositionArray[i_row][i_column]
        if (jIsNil(cellPositionCanBeNull)):
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.columns, this.rows, width, height)
            this.geographicMapCellPositionArray[i_row][i_column] = GeographicMapCellPosition(JObject(cellPositionCanBeNull))
        return GeographicMapCellPosition(JObject(cellPositionCanBeNull))

method getColumns*(this: BasicGeographicMapCellPositionFactory): int32 {.base, discardable.} =
        return this.columns

method getRows*(this: BasicGeographicMapCellPositionFactory): int32 {.base, discardable.} =
        return this.rows

