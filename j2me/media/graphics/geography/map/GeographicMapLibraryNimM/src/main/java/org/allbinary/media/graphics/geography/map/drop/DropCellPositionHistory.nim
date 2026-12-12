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
# package org.allbinary.media.graphics.geography.map.drop

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/graphics/CellPositionFactory as CellPositionFactoryModule
export CellPositionFactoryModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule

type
    DropCellPositionHistory* = ref object of JObject
        cellPositionFactory*: CellPositionFactory
        positionList*: BasicArrayList
        layerList*: BasicArrayList

proc newDropCellPositionHistory*(): DropCellPositionHistory
proc getInstance*(t: typedesc[DropCellPositionHistory]): DropCellPositionHistory {.discardable.}
method add*(this: DropCellPositionHistory, cellPosition: CellPosition, layerInterface: AllBinaryLayer) {.base.}
method addAll*(this: DropCellPositionHistory, list: BasicArrayList, layerInterface: AllBinaryLayer) {.base.}
method remove*(this: DropCellPositionHistory, cellPosition: CellPosition) {.base.}
method removeAll*(this: DropCellPositionHistory, layerInterface: AllBinaryLayer) {.base.}
method clear*(this: DropCellPositionHistory) {.base.}
method isCellPositionWithDrop*(this: DropCellPositionHistory, cellPosition: CellPosition): bool {.base, discardable.}
method anyCellPositionWithDrop*(this: DropCellPositionHistory, list: BasicArrayList): bool {.base, discardable.}
method getCellPositionWithDrop*(this: DropCellPositionHistory, list: BasicArrayList): CellPosition {.base, discardable.}
method getLayerInterface*(this: DropCellPositionHistory, cellPosition: CellPosition): AllBinaryLayer {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var DropCellPositionHistory_SINGLETONValue: DropCellPositionHistory
var DropCellPositionHistory_SINGLETONSet = false
var DropCellPositionHistory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[DropCellPositionHistory]): DropCellPositionHistory =
    if not DropCellPositionHistory_SINGLETONSet:
        DropCellPositionHistory_SINGLETONSet = true
        try:
            DropCellPositionHistory_SINGLETONValue = newDropCellPositionHistory()
        except JException:
            DropCellPositionHistory_SINGLETONFailed = true
            raise
    elif DropCellPositionHistory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DropCellPositionHistory")
    DropCellPositionHistory_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsDropCellPositionHistory(this: DropCellPositionHistory) =
    this.cellPositionFactory = CellPositionFactory.getInstance()
    this.positionList = newBasicArrayListD()
    this.layerList = newBasicArrayListD()
    discard

proc initDropCellPositionHistory*(this: DropCellPositionHistory) =
    this.initFieldsDropCellPositionHistory()

proc newDropCellPositionHistory*(): DropCellPositionHistory =
    result = jnewNamed(DropCellPositionHistory(), "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory")
    initDropCellPositionHistory(result)

proc getInstance*(t: typedesc[DropCellPositionHistory]): DropCellPositionHistory {.discardable.} =
        return DropCellPositionHistory.SINGLETON

method add*(this: DropCellPositionHistory, cellPosition: CellPosition, layerInterface: AllBinaryLayer) {.base.} =
        this.positionList.add(cellPosition)
        this.layerList.add(layerInterface)

method addAll*(this: DropCellPositionHistory, list: BasicArrayList, layerInterface: AllBinaryLayer) {.base.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                this.add(CellPosition(JObject(list.get(index))), layerInterface)

method remove*(this: DropCellPositionHistory, cellPosition: CellPosition) {.base.} =
        var index: int32 = this.positionList.indexOf(cellPosition)
        if index >= 0:
            this.positionList.removeAt(index)
            this.layerList.removeAt(index)

method removeAll*(this: DropCellPositionHistory, layerInterface: AllBinaryLayer) {.base.} =
        var index: int32 = 0
        while index != -1:
            index = this.layerList.indexOf(layerInterface)
            if index >= 0:
                this.positionList.removeAt(index)
                this.layerList.removeAt(index)

method clear*(this: DropCellPositionHistory) {.base.} =
        this.positionList.clear()
        this.layerList.clear()

method isCellPositionWithDrop*(this: DropCellPositionHistory, cellPosition: CellPosition): bool {.base, discardable.} =
        return this.positionList.contains(cellPosition)

method anyCellPositionWithDrop*(this: DropCellPositionHistory, list: BasicArrayList): bool {.base, discardable.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                if this.isCellPositionWithDrop(CellPosition(JObject(list.get(index)))):
                    return true
        return false

method getCellPositionWithDrop*(this: DropCellPositionHistory, list: BasicArrayList): CellPosition {.base, discardable.} =
        var cellPosition: CellPosition = nil
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                cellPosition = CellPosition(JObject(list.get(index)))
                if this.isCellPositionWithDrop(cellPosition):
                    return cellPosition
        return this.cellPositionFactory.NONE

method getLayerInterface*(this: DropCellPositionHistory, cellPosition: CellPosition): AllBinaryLayer {.base, discardable.} =
        var index: int32 = this.positionList.indexOf(cellPosition)
        if index >= 0:
            return AllBinaryLayer(JObject(this.layerList.get(index)))
        else:
            return AllBinaryLayer.NULL_ALLBINARY_LAYER

when defined(jStaticCheck):
    proc jStaticCheckDropCellPositionHistory() {.used.} =
        discard DropCellPositionHistory.getInstance()
        discard DropCellPositionHistory.SINGLETON


when defined(jClinits):
    proc jclinitDropCellPositionHistory*() =
        discard DropCellPositionHistory.SINGLETON


