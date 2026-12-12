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
# package org.allbinary.game.layer.geographic.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/CellPositionsUtil as CellPositionsUtilModule
export CellPositionsUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    LayerCoveringCellPositionsUtil* = ref object of JObject
        cellPositionsUtil*: CellPositionsUtil

proc newLayerCoveringCellPositionsUtil*(): LayerCoveringCellPositionsUtil
proc getInstance*(t: typedesc[LayerCoveringCellPositionsUtil]): LayerCoveringCellPositionsUtil {.discardable.}
method getAllXY*(this: LayerCoveringCellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerInterface: AllBinaryLayer, x: int32, y: int32, reusableList: BasicArrayList): BasicArrayList {.base, discardable.}
method getAll*(this: LayerCoveringCellPositionsUtil, geographicMapInterface: BasicGeographicMap, topLeftGeographicMapCellPosition: GeographicMapCellPosition, layerInterface: AllBinaryLayer, reusableList: BasicArrayList): BasicArrayList {.base, discardable.}


var LayerCoveringCellPositionsUtil_instanceValue: LayerCoveringCellPositionsUtil
var LayerCoveringCellPositionsUtil_instanceSet = false
var LayerCoveringCellPositionsUtil_instanceFailed = false
proc instance*(t: typedesc[LayerCoveringCellPositionsUtil]): LayerCoveringCellPositionsUtil =
    if not LayerCoveringCellPositionsUtil_instanceSet:
        LayerCoveringCellPositionsUtil_instanceSet = true
        try:
            LayerCoveringCellPositionsUtil_instanceValue = newLayerCoveringCellPositionsUtil()
        except JException:
            LayerCoveringCellPositionsUtil_instanceFailed = true
            raise
    elif LayerCoveringCellPositionsUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LayerCoveringCellPositionsUtil")
    LayerCoveringCellPositionsUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLayerCoveringCellPositionsUtil(this: LayerCoveringCellPositionsUtil) =
    this.cellPositionsUtil = CellPositionsUtil.getInstance()
    discard

proc initLayerCoveringCellPositionsUtil*(this: LayerCoveringCellPositionsUtil) =
    this.initFieldsLayerCoveringCellPositionsUtil()

proc newLayerCoveringCellPositionsUtil*(): LayerCoveringCellPositionsUtil =
    result = jnewNamed(LayerCoveringCellPositionsUtil(), "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil")
    initLayerCoveringCellPositionsUtil(result)

proc getInstance*(t: typedesc[LayerCoveringCellPositionsUtil]): LayerCoveringCellPositionsUtil {.discardable.} =
        return LayerCoveringCellPositionsUtil.instance

method getAllXY*(this: LayerCoveringCellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerInterface: AllBinaryLayer, x: int32, y: int32, reusableList: BasicArrayList): BasicArrayList {.base, discardable.} =
        let topLeftGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y)
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)

method getAll*(this: LayerCoveringCellPositionsUtil, geographicMapInterface: BasicGeographicMap, topLeftGeographicMapCellPosition: GeographicMapCellPosition, layerInterface: AllBinaryLayer, reusableList: BasicArrayList): BasicArrayList {.base, discardable.} =
        reusableList.clear()
        var columns: int32 = layerInterface.getWidth() div geographicMapInterface.getAllBinaryTiledLayer().getCellWidth()
        var rows: int32 = layerInterface.getHeight() div geographicMapInterface.getAllBinaryTiledLayer().getCellHeight()
        if columns == 0:
            columns = 1
        if rows == 0:
            rows = 1
        return this.cellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList)

when defined(jStaticCheck):
    proc jStaticCheckLayerCoveringCellPositionsUtil() {.used.} =
        discard LayerCoveringCellPositionsUtil.getInstance()
        discard LayerCoveringCellPositionsUtil.instance


when defined(jClinits):
    proc jclinitLayerCoveringCellPositionsUtil*() =
        discard LayerCoveringCellPositionsUtil.instance


