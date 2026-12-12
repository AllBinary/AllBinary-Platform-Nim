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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    CellPositionsUtil* = ref object of JObject
        reusableSingleThreadedSurroundingList*: BasicArrayList
        surroundArray*: JArray[JArray[int32]]

proc newCellPositionsUtil*(): CellPositionsUtil
proc getInstance*(t: typedesc[CellPositionsUtil]): CellPositionsUtil {.discardable.}
method getAll*(this: CellPositionsUtil, geographicMapInterface: BasicGeographicMap, topRightGeographicMapCellPosition: GeographicMapCellPosition, columns: int32, rows: int32, reusableList: BasicArrayList): BasicArrayList {.base, discardable.}
method getAllSurrounding*(this: CellPositionsUtil, geographicMapInterface: BasicGeographicMap, occupyList: BasicArrayList, reusableList: BasicArrayList): BasicArrayList {.base, discardable.}
method getAllSurroundingAt*(this: CellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerGeographicMapCellPosition: GeographicMapCellPosition, reusableSurroundingList: BasicArrayList): BasicArrayList {.base, discardable.}

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule

var CellPositionsUtil_instanceValue: CellPositionsUtil
var CellPositionsUtil_instanceSet = false
var CellPositionsUtil_instanceFailed = false
proc instance*(t: typedesc[CellPositionsUtil]): CellPositionsUtil =
    if not CellPositionsUtil_instanceSet:
        CellPositionsUtil_instanceSet = true
        try:
            CellPositionsUtil_instanceValue = newCellPositionsUtil()
        except JException:
            CellPositionsUtil_instanceFailed = true
            raise
    elif CellPositionsUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CellPositionsUtil")
    CellPositionsUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCellPositionsUtil(this: CellPositionsUtil) =
    this.reusableSingleThreadedSurroundingList = newBasicArrayListS(8)
    this.surroundArray = newJArrayFrom[JArray[int32]]([newJArrayFromInts[int32]([-1, -1]), newJArrayFromInts[int32]([0, -1]), newJArrayFromInts[int32]([1, -1]), newJArrayFromInts[int32]([-1, 1]), newJArrayFromInts[int32]([0, 1]), newJArrayFromInts[int32]([1, 1]), newJArrayFromInts[int32]([1, 0]), newJArrayFromInts[int32]([-1, 0])])
    discard

proc initCellPositionsUtil*(this: CellPositionsUtil) =
    this.initFieldsCellPositionsUtil()

proc newCellPositionsUtil*(): CellPositionsUtil =
    result = jnewNamed(CellPositionsUtil(), "org.allbinary.media.graphics.geography.map.CellPositionsUtil")
    initCellPositionsUtil(result)

proc getInstance*(t: typedesc[CellPositionsUtil]): CellPositionsUtil {.discardable.} =
        return CellPositionsUtil.instance

method getAll*(this: CellPositionsUtil, geographicMapInterface: BasicGeographicMap, topRightGeographicMapCellPosition: GeographicMapCellPosition, columns: int32, rows: int32, reusableList: BasicArrayList): BasicArrayList {.base, discardable.} =
        reusableList.clear()
        let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        let lastColumn: int32 = topRightGeographicMapCellPosition.getColumn() +% columns
        let lastRow: int32 = topRightGeographicMapCellPosition.getRow() +% rows
        if (columns > 1 and lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns()) or (rows > 1 and lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows()):
            return reusableList
        block:
            var rowIndex: int32 = 0
            while rowIndex < rows:
                defer: rowIndex = rowIndex +% 1
                block:
                    var columnIndex: int32 = 0
                    while columnIndex < columns:
                        defer: columnIndex = columnIndex +% 1
                        var geographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(topRightGeographicMapCellPosition.getColumn() +% columnIndex, topRightGeographicMapCellPosition.getRow() +% rowIndex)
                        reusableList.add(geographicMapCellPosition)
        return reusableList

method getAllSurrounding*(this: CellPositionsUtil, geographicMapInterface: BasicGeographicMap, occupyList: BasicArrayList, reusableList: BasicArrayList): BasicArrayList {.base, discardable.} =
        reusableList.clear()
        block:
            var index: int32 = occupyList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                let layerGeographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(occupyList.get(index)))
                let surroundingGeographicMapCellPositionList: BasicArrayList = this.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList)
                block:
                    var index2: int32 = surroundingGeographicMapCellPositionList.size() -% 1
                    while index2 >= 0:
                        defer: index2 = index2 -% 1
                        let geographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(surroundingGeographicMapCellPositionList.get(index2)))
                        if (not reusableList.contains(geographicMapCellPosition)) and (not occupyList.contains(geographicMapCellPosition)):
                            reusableList.add(geographicMapCellPosition)
        return reusableList

method getAllSurroundingAt*(this: CellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerGeographicMapCellPosition: GeographicMapCellPosition, reusableSurroundingList: BasicArrayList): BasicArrayList {.base, discardable.} =
        reusableSurroundingList.clear()
        let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        var tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var row: int32 = 0
        var column: int32 = 0
        block:
            var index: int32 = 0
            while index < 8:
                defer: index = index +% 1
                column = layerGeographicMapCellPosition.getColumn() +% this.surroundArray[index][0]
                row = layerGeographicMapCellPosition.getRow() +% this.surroundArray[index][1]
                if tiledLayer.isOnTileLayer(column, row):
                    let geographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row)
                    reusableSurroundingList.add(geographicMapCellPosition)
        return reusableSurroundingList

when defined(jStaticCheck):
    proc jStaticCheckCellPositionsUtil() {.used.} =
        discard CellPositionsUtil.getInstance()
        discard CellPositionsUtil.instance


when defined(jClinits):
    proc jclinitCellPositionsUtil*() =
        discard CellPositionsUtil.instance


