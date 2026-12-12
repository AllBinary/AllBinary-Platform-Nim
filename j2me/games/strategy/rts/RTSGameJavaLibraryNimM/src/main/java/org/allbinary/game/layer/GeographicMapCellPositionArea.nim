#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/CircularIndexUtil as CircularIndexUtilModule
export CircularIndexUtilModule
import org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil as LayerCoveringCellPositionsUtilModule
export LayerCoveringCellPositionsUtilModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/CellPositionsUtil as CellPositionsUtilModule
export CellPositionsUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule

type
    GeographicMapCellPositionArea* = ref object of GeographicMapCellPositionAreaBase
        cellPositionsUtil*: CellPositionsUtil
        layerCoveringCellPositionsUtil*: LayerCoveringCellPositionsUtil
        reusableOccupyingGeographicMapCellPositionList*: BasicArrayList
        reusableSurroundingGeographicMapCellPositionList*: BasicArrayList
        surroundingCircularIndexUtil*: CircularIndexUtil
        layerInterface*: AllBinaryLayer
        LIST*: BasicArrayList
        occupyingGeographicMapCellPositionList*: BasicArrayList
        surroundingGeographicMapCellPositionList*: BasicArrayList

proc newGeographicMapCellPositionArea*(layerInterface: AllBinaryLayer): GeographicMapCellPositionArea
proc initGeographicMapCellPositionArea*(this: GeographicMapCellPositionArea, layerInterface: AllBinaryLayer)
method update*(this: GeographicMapCellPositionArea, geographicMapInterface: BasicGeographicMap)
method getOccupyingGeographicMapCellPositionList*(this: GeographicMapCellPositionArea): BasicArrayList {.discardable.}
method getSurroundingGeographicMapCellPositionList*(this: GeographicMapCellPositionArea): BasicArrayList {.discardable.}
method getNextSurroundingGeographicMapCellPosition*(this: GeographicMapCellPositionArea): GeographicMapCellPosition {.discardable.}

import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPositionArea(this: GeographicMapCellPositionArea) =
    this.cellPositionsUtil = CellPositionsUtil.getInstance()
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance()
    this.reusableOccupyingGeographicMapCellPositionList = newBasicArrayListS(4)
    this.reusableSurroundingGeographicMapCellPositionList = newBasicArrayListS(12)
    this.surroundingCircularIndexUtil = CircularIndexUtil.createInstance(0)
    
    this.LIST = BasicArrayListUtil.getInstance().getImmutableInstance()
    this.occupyingGeographicMapCellPositionList = this.LIST
    this.surroundingGeographicMapCellPositionList = this.LIST
    discard

proc initGeographicMapCellPositionArea*(this: GeographicMapCellPositionArea, layerInterface: AllBinaryLayer) =
        initGeographicMapCellPositionAreaBase(this)
        this.initFieldsGeographicMapCellPositionArea()
        this.layerInterface = layerInterface

proc newGeographicMapCellPositionArea*(layerInterface: AllBinaryLayer): GeographicMapCellPositionArea =
    result = jnewNamed(GeographicMapCellPositionArea(), "org.allbinary.game.layer.GeographicMapCellPositionArea")
    initGeographicMapCellPositionArea(result, layerInterface)

method update*(this: GeographicMapCellPositionArea, geographicMapInterface: BasicGeographicMap) =
        this.occupyingGeographicMapCellPositionList = this.layerCoveringCellPositionsUtil.getAllXY(geographicMapInterface, this.layerInterface, this.layerInterface.getXP(), this.layerInterface.getYP(), this.reusableOccupyingGeographicMapCellPositionList)
        this.surroundingGeographicMapCellPositionList = this.cellPositionsUtil.getAllSurrounding(geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList)
        this.surroundingCircularIndexUtil.setSize(this.surroundingGeographicMapCellPositionList.size())

method getOccupyingGeographicMapCellPositionList*(this: GeographicMapCellPositionArea): BasicArrayList {.discardable.} =
        return this.occupyingGeographicMapCellPositionList

method getSurroundingGeographicMapCellPositionList*(this: GeographicMapCellPositionArea): BasicArrayList {.discardable.} =
        return this.surroundingGeographicMapCellPositionList

method getNextSurroundingGeographicMapCellPosition*(this: GeographicMapCellPositionArea): GeographicMapCellPosition {.discardable.} =
        let geographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(this.surroundingGeographicMapCellPositionList.get(this.surroundingCircularIndexUtil.getIndex())))
        this.surroundingCircularIndexUtil.next()
        return geographicMapCellPosition

when declared(newGeographicMapCellPositionAreaHook1):
    newGeographicMapCellPositionAreaHook1 = proc (layerInterface: AllBinaryLayer): GeographicMapCellPositionAreaBase = newGeographicMapCellPositionArea(layerInterface)

