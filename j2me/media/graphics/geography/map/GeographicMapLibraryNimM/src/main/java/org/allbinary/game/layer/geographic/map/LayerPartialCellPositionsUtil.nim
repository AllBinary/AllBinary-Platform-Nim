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

type
    LayerPartialCellPositionsUtil* = ref object of JObject

proc newLayerPartialCellPositionsUtil*(): LayerPartialCellPositionsUtil
method getAll*(this: LayerPartialCellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerInterface: AllBinaryLayer, reusableList: BasicArrayList): BasicArrayList {.base, discardable.}
method getAllDXY*(this: LayerPartialCellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerInterface: AllBinaryLayer, dx: int32, dy: int32, reusableList: BasicArrayList): BasicArrayList {.base, discardable.}
proc getInstance*(t: typedesc[LayerPartialCellPositionsUtil]): LayerPartialCellPositionsUtil {.discardable.}

import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule

var LayerPartialCellPositionsUtil_instanceValue: LayerPartialCellPositionsUtil
var LayerPartialCellPositionsUtil_instanceSet = false
var LayerPartialCellPositionsUtil_instanceFailed = false
proc instance*(t: typedesc[LayerPartialCellPositionsUtil]): LayerPartialCellPositionsUtil =
    if not LayerPartialCellPositionsUtil_instanceSet:
        LayerPartialCellPositionsUtil_instanceSet = true
        try:
            LayerPartialCellPositionsUtil_instanceValue = newLayerPartialCellPositionsUtil()
        except JException:
            LayerPartialCellPositionsUtil_instanceFailed = true
            raise
    elif LayerPartialCellPositionsUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LayerPartialCellPositionsUtil")
    LayerPartialCellPositionsUtil_instanceValue


proc initLayerPartialCellPositionsUtil*(this: LayerPartialCellPositionsUtil) =
    discard

proc newLayerPartialCellPositionsUtil*(): LayerPartialCellPositionsUtil =
    result = jnewNamed(LayerPartialCellPositionsUtil(), "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil")
    initLayerPartialCellPositionsUtil(result)

method getAll*(this: LayerPartialCellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerInterface: AllBinaryLayer, reusableList: BasicArrayList): BasicArrayList {.base, discardable.} =
        reusableList.clear()
        var topLeftGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP())
        var topRightGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() +% layerInterface.getWidth(), layerInterface.getYP())
        var bottomLeftGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP() +% layerInterface.getHeight())
        var bottomRightGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() +% layerInterface.getWidth(), layerInterface.getYP() +% layerInterface.getHeight())
        if (not jSame(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            reusableList.add(topLeftGeographicMapCellPosition)
        if (not jSame(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition:
            reusableList.add(topRightGeographicMapCellPosition)
        if (not jSame(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not reusableList.contains(bottomLeftGeographicMapCellPosition)):
            reusableList.add(bottomLeftGeographicMapCellPosition)
        if (not jSame(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not reusableList.contains(bottomRightGeographicMapCellPosition)):
            reusableList.add(bottomRightGeographicMapCellPosition)
        return reusableList

method getAllDXY*(this: LayerPartialCellPositionsUtil, geographicMapInterface: BasicGeographicMap, layerInterface: AllBinaryLayer, dx: int32, dy: int32, reusableList: BasicArrayList): BasicArrayList {.base, discardable.} =
        reusableList.clear()
        var topLeftGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() +% dx, layerInterface.getYP() +% dy)
        var topRightGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() +% layerInterface.getWidth() +% dx, layerInterface.getYP() +% dy)
        var bottomLeftGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() +% dx, layerInterface.getYP() +% layerInterface.getHeight() +% dy)
        var bottomRightGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() +% layerInterface.getWidth() +% dx, layerInterface.getYP() +% layerInterface.getHeight() +% dy)
        if (not jSame(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            reusableList.add(topLeftGeographicMapCellPosition)
        if (not jSame(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition:
            reusableList.add(topRightGeographicMapCellPosition)
        if (not jSame(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not reusableList.contains(bottomLeftGeographicMapCellPosition)):
            reusableList.add(bottomLeftGeographicMapCellPosition)
        if (not jSame(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not reusableList.contains(bottomRightGeographicMapCellPosition)):
            reusableList.add(bottomRightGeographicMapCellPosition)
        return reusableList

proc getInstance*(t: typedesc[LayerPartialCellPositionsUtil]): LayerPartialCellPositionsUtil {.discardable.} =
        return LayerPartialCellPositionsUtil.instance

when defined(jStaticCheck):
    proc jStaticCheckLayerPartialCellPositionsUtil() {.used.} =
        discard LayerPartialCellPositionsUtil.getInstance()
        discard LayerPartialCellPositionsUtil.instance


when defined(jClinits):
    proc jclinitLayerPartialCellPositionsUtil*() =
        discard LayerPartialCellPositionsUtil.instance


