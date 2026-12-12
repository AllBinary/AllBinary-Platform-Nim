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
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/game/SimpleTiledLayer as SimpleTiledLayerModule
export SimpleTiledLayerModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/building/event/BuildingEventListenerInterface as BuildingEventListenerInterfaceModule
export BuildingEventListenerInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/layer/event/ScrollMapEvent as ScrollMapEventModule
export ScrollMapEventModule
import org/allbinary/layer/event/ScrollMapEventListenerInterface as ScrollMapEventListenerInterfaceModule
export ScrollMapEventListenerInterfaceModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    VisibleCellPositionsSingleton* = ref object of BuildingEventListenerInterface
        stationaryVisibleCellPositions*: JArray[JArray[int16]]
        visibleCellPositions*: JArray[JArray[int16]]
        currentlyVisibleCellPositions*: JArray[JArray[int16]]
        ALL_VISIBLE_TILEDLAYER*: SimpleTiledLayer
        simpleTiledLayer*: SimpleTiledLayer
        paintSimpleTiledLayer*: SimpleTiledLayer
        currentIndex*: int32

converter jAsScrollMapEventListenerInterface*(value: VisibleCellPositionsSingleton): ScrollMapEventListenerInterface = cast[ScrollMapEventListenerInterface](value)
proc newVisibleCellPositionsSingleton*(): VisibleCellPositionsSingleton
proc initVisibleCellPositionsSingleton*(this: VisibleCellPositionsSingleton)
proc getInstance*(t: typedesc[VisibleCellPositionsSingleton]): VisibleCellPositionsSingleton {.discardable.}
method init*(this: VisibleCellPositionsSingleton, simpleTiledLayer: SimpleTiledLayer) {.base.}
method onEvent*(this: VisibleCellPositionsSingleton, eventObject: AllBinaryEventObject)
method onBuildingEvent*(this: VisibleCellPositionsSingleton, event: RTSLayerEvent)
method onMoveEvent*(this: VisibleCellPositionsSingleton, scrollMapEvent: ScrollMapEvent)
method addStationaryCellPositions*(this: VisibleCellPositionsSingleton, list: BasicArrayList) {.base.}
method removeStationaryCellPositions*(this: VisibleCellPositionsSingleton, list: BasicArrayList) {.base.}
method update*(this: VisibleCellPositionsSingleton) {.base.}
method shouldProcess*(this: VisibleCellPositionsSingleton): bool {.base, discardable.}
method addCellPositions*(this: VisibleCellPositionsSingleton, list: BasicArrayList) {.base.}
method isVisible*(this: VisibleCellPositionsSingleton, cellPosition: CellPosition): bool {.base, discardable.}
method move*(this: VisibleCellPositionsSingleton, dx: int32, dy: int32) {.base.}
method paint*(this: VisibleCellPositionsSingleton, graphics: Graphics) {.base.}
method setSimpleTiledLayer*(this: VisibleCellPositionsSingleton, simpleTiledLayer: SimpleTiledLayer) {.base.}
method getSimpleTiledLayer*(this: VisibleCellPositionsSingleton): SimpleTiledLayer {.base, discardable.}

import org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler as LocalPlayerBuildingEventHandlerModule
export LocalPlayerBuildingEventHandlerModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/layer/event/ScrollMapEventHandler as ScrollMapEventHandlerModule
export ScrollMapEventHandlerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule

var VisibleCellPositionsSingleton_instanceValue: VisibleCellPositionsSingleton
var VisibleCellPositionsSingleton_instanceSet = false
var VisibleCellPositionsSingleton_instanceFailed = false
proc instance*(t: typedesc[VisibleCellPositionsSingleton]): VisibleCellPositionsSingleton =
    if not VisibleCellPositionsSingleton_instanceSet:
        VisibleCellPositionsSingleton_instanceSet = true
        try:
            VisibleCellPositionsSingleton_instanceValue = newVisibleCellPositionsSingleton()
        except JException:
            VisibleCellPositionsSingleton_instanceFailed = true
            raise
    elif VisibleCellPositionsSingleton_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VisibleCellPositionsSingleton")
    VisibleCellPositionsSingleton_instanceValue


# Java field initializers run after the base initializer
proc initFieldsVisibleCellPositionsSingleton(this: VisibleCellPositionsSingleton) =
    this.stationaryVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
    this.visibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
    this.currentlyVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY
    this.ALL_VISIBLE_TILEDLAYER = newSimpleTiledLayer(0, 0, 0, 0)
    this.simpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER
    this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER
    this.currentIndex = 0
    discard

proc getInstance*(t: typedesc[VisibleCellPositionsSingleton]): VisibleCellPositionsSingleton {.discardable.} =
        return VisibleCellPositionsSingleton.instance

proc initVisibleCellPositionsSingleton*(this: VisibleCellPositionsSingleton) =
        this.initFieldsVisibleCellPositionsSingleton()
        LocalPlayerBuildingEventHandler.getInstance().addListenerInterface(this)
        ScrollMapEventHandler.getInstance().addListenerInterface(this)

proc newVisibleCellPositionsSingleton*(): VisibleCellPositionsSingleton =
    result = jnewNamed(VisibleCellPositionsSingleton(), "org.allbinary.game.input.form.VisibleCellPositionsSingleton")
    initVisibleCellPositionsSingleton(result)

method init*(this: VisibleCellPositionsSingleton, simpleTiledLayer: SimpleTiledLayer) {.base.} =
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER
        this.currentIndex = 0
        var rows: int32 = simpleTiledLayer.getRows()
        var columns: int32 = simpleTiledLayer.getColumns()
        this.stationaryVisibleCellPositions = newJArrayOf[JArray[int16]](rows, proc (): JArray[int16] = newJArray[int16](columns, default(int16)))
        this.visibleCellPositions = newJArrayOf[JArray[int16]](rows, proc (): JArray[int16] = newJArray[int16](columns, default(int16)))
        this.currentlyVisibleCellPositions = newJArrayOf[JArray[int16]](rows, proc (): JArray[int16] = newJArray[int16](columns, default(int16)))
        this.setSimpleTiledLayer(simpleTiledLayer)

method onEvent*(this: VisibleCellPositionsSingleton, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onBuildingEvent*(this: VisibleCellPositionsSingleton, event: RTSLayerEvent) =
        this.paintSimpleTiledLayer = this.simpleTiledLayer

method onMoveEvent*(this: VisibleCellPositionsSingleton, scrollMapEvent: ScrollMapEvent) =
        this.move(scrollMapEvent.getDx(), scrollMapEvent.getDy())

method addStationaryCellPositions*(this: VisibleCellPositionsSingleton, list: BasicArrayList) {.base.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var cellPosition: CellPosition = CellPosition(JObject(list.get(index)))
                this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] = this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] +% 1

method removeStationaryCellPositions*(this: VisibleCellPositionsSingleton, list: BasicArrayList) {.base.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var cellPosition: CellPosition = CellPosition(JObject(list.get(index)))
                this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] = this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] -% 1

method update*(this: VisibleCellPositionsSingleton) {.base.} =
        if this.currentIndex == 0:
            let temp: JArray[JArray[int16]] = this.currentlyVisibleCellPositions
            this.currentlyVisibleCellPositions = this.visibleCellPositions
            this.visibleCellPositions = temp
            block:
                var index: int32 = this.visibleCellPositions.length -% 1
                while index >= 0:
                    defer: index = index -% 1
                    block:
                        var index2: int32 = this.visibleCellPositions[0].length -% 1
                        while index2 >= 0:
                            defer: index2 = index2 -% 1
                            this.visibleCellPositions[index][index2] = this.stationaryVisibleCellPositions[index][index2]
        this.currentIndex = this.currentIndex +% 1
        if this.currentIndex > 10:
            this.currentIndex = 0

method shouldProcess*(this: VisibleCellPositionsSingleton): bool {.base, discardable.} =
        if this.currentIndex == 0:
            return true
        else:
            return false

method addCellPositions*(this: VisibleCellPositionsSingleton, list: BasicArrayList) {.base.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var cellPosition: CellPosition = CellPosition(JObject(list.get(index)))
                this.visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] = this.visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] +% 1

method isVisible*(this: VisibleCellPositionsSingleton, cellPosition: CellPosition): bool {.base, discardable.} =
        if this.visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] > 0:
            return true
        else:
            return false

method move*(this: VisibleCellPositionsSingleton, dx: int32, dy: int32) {.base.} =
        this.getSimpleTiledLayer().moveDXY(dx, dy)

method paint*(this: VisibleCellPositionsSingleton, graphics: Graphics) {.base.} =
        this.paintSimpleTiledLayer.paint(graphics, this.currentlyVisibleCellPositions)

method setSimpleTiledLayer*(this: VisibleCellPositionsSingleton, simpleTiledLayer: SimpleTiledLayer) {.base.} =
        this.simpleTiledLayer = simpleTiledLayer

method getSimpleTiledLayer*(this: VisibleCellPositionsSingleton): SimpleTiledLayer {.base, discardable.} =
        return this.simpleTiledLayer

when defined(jStaticCheck):
    proc jStaticCheckVisibleCellPositionsSingleton() {.used.} =
        discard VisibleCellPositionsSingleton.getInstance()
        discard VisibleCellPositionsSingleton.instance


when defined(jClinits):
    proc jclinitVisibleCellPositionsSingleton*() =
        discard VisibleCellPositionsSingleton.instance


