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
# package org.allbinary.game.layer.waypoint

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule

type
    WaypointCellPositionHistory* = ref object of JObject
        positionList*: BasicArrayList
        layerList*: BasicArrayList

proc newWaypointCellPositionHistory*(): WaypointCellPositionHistory
proc getInstance*(t: typedesc[WaypointCellPositionHistory]): WaypointCellPositionHistory {.discardable.}
method add*(this: WaypointCellPositionHistory, cellPosition: CellPosition, layerInterface: AllBinaryLayer) {.base.}
method addList*(this: WaypointCellPositionHistory, list: BasicArrayList, layerInterface: AllBinaryLayer) {.base.}
method remove*(this: WaypointCellPositionHistory, cellPosition: CellPosition) {.base.}
method removeLayer*(this: WaypointCellPositionHistory, layerInterface: AllBinaryLayer) {.base.}
method clear*(this: WaypointCellPositionHistory) {.base.}
method isCellPositionWithDrop*(this: WaypointCellPositionHistory, cellPosition: CellPosition): bool {.base, discardable.}
method anyCellPositionWithDrop*(this: WaypointCellPositionHistory, list: BasicArrayList): bool {.base, discardable.}
method getLayerInterface*(this: WaypointCellPositionHistory, cellPosition: CellPosition): AllBinaryLayer {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var WaypointCellPositionHistory_SINGLETONValue: WaypointCellPositionHistory
var WaypointCellPositionHistory_SINGLETONSet = false
var WaypointCellPositionHistory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[WaypointCellPositionHistory]): WaypointCellPositionHistory =
    if not WaypointCellPositionHistory_SINGLETONSet:
        WaypointCellPositionHistory_SINGLETONSet = true
        try:
            WaypointCellPositionHistory_SINGLETONValue = newWaypointCellPositionHistory()
        except JException:
            WaypointCellPositionHistory_SINGLETONFailed = true
            raise
    elif WaypointCellPositionHistory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointCellPositionHistory")
    WaypointCellPositionHistory_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsWaypointCellPositionHistory(this: WaypointCellPositionHistory) =
    this.positionList = newBasicArrayListD()
    this.layerList = newBasicArrayListD()
    discard

proc initWaypointCellPositionHistory*(this: WaypointCellPositionHistory) =
    this.initFieldsWaypointCellPositionHistory()

proc newWaypointCellPositionHistory*(): WaypointCellPositionHistory =
    result = jnewNamed(WaypointCellPositionHistory(), "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory")
    initWaypointCellPositionHistory(result)

proc getInstance*(t: typedesc[WaypointCellPositionHistory]): WaypointCellPositionHistory {.discardable.} =
        return WaypointCellPositionHistory.SINGLETON

method add*(this: WaypointCellPositionHistory, cellPosition: CellPosition, layerInterface: AllBinaryLayer) {.base.} =
        this.positionList.add(cellPosition)
        this.layerList.add(layerInterface)

method addList*(this: WaypointCellPositionHistory, list: BasicArrayList, layerInterface: AllBinaryLayer) {.base.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                this.add(CellPosition(JObject(list.get(index))), layerInterface)

method remove*(this: WaypointCellPositionHistory, cellPosition: CellPosition) {.base.} =
        var index: int32 = this.positionList.indexOf(cellPosition)
        if index >= 0:
            this.positionList.removeAt(index)
            this.layerList.removeAt(index)

method removeLayer*(this: WaypointCellPositionHistory, layerInterface: AllBinaryLayer) {.base.} =
        var index: int32 = 0
        while index != -1:
            index = this.layerList.indexOf(layerInterface)
            if index >= 0:
                this.positionList.removeAt(index)
                this.layerList.removeAt(index)

method clear*(this: WaypointCellPositionHistory) {.base.} =
        this.positionList.clear()
        this.layerList.clear()

method isCellPositionWithDrop*(this: WaypointCellPositionHistory, cellPosition: CellPosition): bool {.base, discardable.} =
        return this.positionList.contains(cellPosition)

method anyCellPositionWithDrop*(this: WaypointCellPositionHistory, list: BasicArrayList): bool {.base, discardable.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                if this.isCellPositionWithDrop(CellPosition(JObject(list.get(index)))):
                    return true
        return false

method getLayerInterface*(this: WaypointCellPositionHistory, cellPosition: CellPosition): AllBinaryLayer {.base, discardable.} =
        var index: int32 = this.positionList.indexOf(cellPosition)
        if index >= 0:
            return AllBinaryLayer(JObject(this.layerList.get(index)))
        else:
            return AllBinaryLayer.NULL_ALLBINARY_LAYER

when defined(jStaticCheck):
    proc jStaticCheckWaypointCellPositionHistory() {.used.} =
        discard WaypointCellPositionHistory.getInstance()
        discard WaypointCellPositionHistory.SINGLETON


when defined(jClinits):
    proc jclinitWaypointCellPositionHistory*() =
        discard WaypointCellPositionHistory.SINGLETON


