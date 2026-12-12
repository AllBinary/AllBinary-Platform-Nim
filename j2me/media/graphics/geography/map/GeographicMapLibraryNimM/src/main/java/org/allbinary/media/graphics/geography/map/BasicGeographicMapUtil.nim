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
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    BasicGeographicMapUtil* = ref object of JObject
        logUtil*: LogUtil

proc newBasicGeographicMapUtil*(): BasicGeographicMapUtil
proc getInstance*(t: typedesc[BasicGeographicMapUtil]): BasicGeographicMapUtil {.discardable.}
method getBorderingRow*(this: BasicGeographicMapUtil, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.}
method getBorderingColumn*(this: BasicGeographicMapUtil, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.}
method isSameCellPosition*(this: BasicGeographicMapUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.}
method createAllBinaryTiledLayerArray*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap]): JArray[Layer] {.base, discardable.}
method getAllBinaryTiledLayerArray*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap], tiledLayerArray: JArray[Layer], startIndex: int32): JArray[Layer] {.base, discardable.}
method move*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap], dx: int32, dy: int32) {.base.}
method setPosition*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32) {.base.}


var BasicGeographicMapUtil_instanceValue: BasicGeographicMapUtil
var BasicGeographicMapUtil_instanceSet = false
var BasicGeographicMapUtil_instanceFailed = false
proc instance*(t: typedesc[BasicGeographicMapUtil]): BasicGeographicMapUtil =
    if not BasicGeographicMapUtil_instanceSet:
        BasicGeographicMapUtil_instanceSet = true
        try:
            BasicGeographicMapUtil_instanceValue = newBasicGeographicMapUtil()
        except JException:
            BasicGeographicMapUtil_instanceFailed = true
            raise
    elif BasicGeographicMapUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGeographicMapUtil")
    BasicGeographicMapUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicGeographicMapUtil(this: BasicGeographicMapUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initBasicGeographicMapUtil*(this: BasicGeographicMapUtil) =
    this.initFieldsBasicGeographicMapUtil()

proc newBasicGeographicMapUtil*(): BasicGeographicMapUtil =
    result = jnewNamed(BasicGeographicMapUtil(), "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
    initBasicGeographicMapUtil(result)

proc getInstance*(t: typedesc[BasicGeographicMapUtil]): BasicGeographicMapUtil {.discardable.} =
        return BasicGeographicMapUtil.instance

method getBorderingRow*(this: BasicGeographicMapUtil, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.} =
        let LOCATION_CHANGE: int32 = 1
        case direction
        of 0:
                return oldGeographicMapCellPosition.getRow()
        of 1:
                return oldGeographicMapCellPosition.getRow()
        of 2:
                return oldGeographicMapCellPosition.getRow() +% LOCATION_CHANGE
        of 3:
                return oldGeographicMapCellPosition.getRow() -% LOCATION_CHANGE
        else:
                raise newJException("Exception", "Only Four Directions")

method getBorderingColumn*(this: BasicGeographicMapUtil, direction: int32, oldGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.} =
        let LOCATION_CHANGE: int32 = 1
        case direction
        of 0:
                return oldGeographicMapCellPosition.getColumn() -% LOCATION_CHANGE
        of 1:
                return oldGeographicMapCellPosition.getColumn() +% LOCATION_CHANGE
        of 2:
                return oldGeographicMapCellPosition.getColumn()
        of 3:
                return oldGeographicMapCellPosition.getColumn()
        else:
                raise newJException("Exception", "Only Four Directions")

method isSameCellPosition*(this: BasicGeographicMapUtil, fromGeographicMapCellPosition: GeographicMapCellPosition, toGeographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        let fromColumn: int32 = fromGeographicMapCellPosition.getColumn()
        let fromRow: int32 = fromGeographicMapCellPosition.getRow()
        let goColumn: int32 = toGeographicMapCellPosition.getColumn()
        let goRow: int32 = toGeographicMapCellPosition.getRow()
        if fromColumn == goColumn and fromRow == goRow:
            return true
        else:
            return false

method createAllBinaryTiledLayerArray*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap]): JArray[Layer] {.base, discardable.} =
        let tiledLayerArray: JArray[Layer] = newJArray[Layer](geographicMapInterfaceArray.length, default(Layer))
        return this.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0)

method getAllBinaryTiledLayerArray*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap], tiledLayerArray: JArray[Layer], startIndex: int32): JArray[Layer] {.base, discardable.} =
        var geographicMapInterface: BasicGeographicMap = nil
        let size: int32 = geographicMapInterfaceArray.length
        var count: int32 = 0
        block:
            var index: int32 = size +% startIndex
            while jPreDecrement(index) >= startIndex:
                geographicMapInterface = geographicMapInterfaceArray[index]
                tiledLayerArray[jPostIncrement(count)] = geographicMapInterface.getAllBinaryTiledLayer()
        return tiledLayerArray

method move*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap], dx: int32, dy: int32) {.base.} =
        var geographicMapInterface: BasicGeographicMap = nil
        let size: int32 = geographicMapInterfaceArray.length
        block:
            var index: int32 = size
            while jPreDecrement(index) >= 0:
                geographicMapInterface = geographicMapInterfaceArray[index]
                geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy)

method setPosition*(this: BasicGeographicMapUtil, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32) {.base.} =
        var geographicMapInterface: BasicGeographicMap = nil
        let size: int32 = geographicMapInterfaceArray.length
        block:
            var index: int32 = size
            while jPreDecrement(index) >= 0:
                geographicMapInterface = geographicMapInterfaceArray[index]
                geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP())

when defined(jStaticCheck):
    proc jStaticCheckBasicGeographicMapUtil() {.used.} =
        discard BasicGeographicMapUtil.getInstance()
        discard BasicGeographicMapUtil.instance


when defined(jClinits):
    proc jclinitBasicGeographicMapUtil*() =
        discard BasicGeographicMapUtil.instance


