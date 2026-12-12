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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/animation/vector/CircleFilledAnimation as CircleFilledAnimationModule
export CircleFilledAnimationModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEvent as GeographicMapCellPositionEventModule
export GeographicMapCellPositionEventModule
import org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventListenerInterface as GeographicMapCellPositionEventListenerInterfaceModule
export GeographicMapCellPositionEventListenerInterfaceModule
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule

type
    MiniMapLayer* = ref object of AllBinaryLayer
        allBinaryTiledLayer*: AllBinaryTiledLayer
        geographicMapCellPositionFactory*: BasicGeographicMapCellPositionFactory
        list*: BasicArrayList
        basicColorList*: BasicArrayList
        positionList*: BasicArrayList
        animationInterface*: CircleFilledAnimation

converter jAsGeographicMapCellPositionEventListenerInterface*(value: MiniMapLayer): GeographicMapCellPositionEventListenerInterface = cast[GeographicMapCellPositionEventListenerInterface](value)
converter jAsEventListenerInterface*(value: MiniMapLayer): EventListenerInterface = cast[EventListenerInterface](value)
proc newMiniMapLayer*(geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase): MiniMapLayer
proc initMiniMapLayer*(this: MiniMapLayer, geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase)
method init*(this: MiniMapLayer) {.base.}
method onEvent*(this: MiniMapLayer, eventObject: AllBinaryEventObject)
method onRemoveGeographicMapCellPositionEvent*(this: MiniMapLayer, geographicMapCellPositionEvent: GeographicMapCellPositionEvent)
method onGeographicMapCellPositionEvent*(this: MiniMapLayer, geographicMapCellPositionEvent: GeographicMapCellPositionEvent)
method paintDots*(this: MiniMapLayer, graphics: Graphics) {.base.}
method paint*(this: MiniMapLayer, graphics: Graphics)

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/color/ColorCompositeInterface as ColorCompositeInterfaceModule
export ColorCompositeInterfaceModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler as GeographicMapCellPositionEventHandlerModule
export GeographicMapCellPositionEventHandlerModule


# Java field initializers run after the base initializer
proc initFieldsMiniMapLayer(this: MiniMapLayer) =
    
    
    
    
    
    
    discard

proc initMiniMapLayer*(this: MiniMapLayer, geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase) =
        initAllBinaryLayer(this, StringUtil.getInstance().EMPTY_STRING, newRectangle(PointFactory.getInstance().createXY(0, viewPosition.getY()), geographicMapInterface.getAllBinaryTiledLayer().getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getHeight()), viewPosition)
        this.initFieldsMiniMapLayer()
        this.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        this.geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        this.animationInterface = newCircleFilledAnimation(this.allBinaryTiledLayer.getCellWidth(), this.allBinaryTiledLayer.getCellHeight(), BasicColorFactory.getInstance().WHITE)
        this.list = newBasicArrayListD()
        this.basicColorList = newBasicArrayListD()
        this.positionList = newBasicArrayListD()
        GeographicMapCellPositionEventHandler.getInstance().addListener(this)
        this.init()

proc newMiniMapLayer*(geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase): MiniMapLayer =
    result = jnewNamed(MiniMapLayer(), "org.allbinary.game.layer.geographic.map.MiniMapLayer")
    initMiniMapLayer(result, geographicMapInterface, viewPosition)

method init*(this: MiniMapLayer) {.base.} =
        this.allBinaryTiledLayer.setPosition(this.x, this.y, this.z)

method onEvent*(this: MiniMapLayer, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onRemoveGeographicMapCellPositionEvent*(this: MiniMapLayer, geographicMapCellPositionEvent: GeographicMapCellPositionEvent) =
        let colorCompositeInterface: ColorCompositeInterface = ColorCompositeInterface(JObject(geographicMapCellPositionEvent.getSource()))
        let index: int32 = this.list.indexOf(colorCompositeInterface)
        if index >= 0:
            this.list.removeAt(index)
            this.basicColorList.removeAt(index)
            this.positionList.removeAt(index)

method onGeographicMapCellPositionEvent*(this: MiniMapLayer, geographicMapCellPositionEvent: GeographicMapCellPositionEvent) =
        let colorCompositeInterface: ColorCompositeInterface = ColorCompositeInterface(JObject(geographicMapCellPositionEvent.getSource()))
        var layerIndex: int32 = -1
        var size: int32 = this.list.size()
        var nextColorCompositeInterface: ColorCompositeInterface = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                nextColorCompositeInterface = ColorCompositeInterface(JObject(this.list.get(index)))
                if nextColorCompositeInterface == colorCompositeInterface:
                    layerIndex = index
                    break
        let geographicMapCellPosition: GeographicMapCellPosition = this.geographicMapCellPositionFactory.getInstance(geographicMapCellPositionEvent.getGeographicMapCellPosition())
        var point: GPoint = geographicMapCellPosition.getPoint()
        if layerIndex == -1:
            this.list.add(colorCompositeInterface)
            var basicColor: BasicColor = colorCompositeInterface.getBasicColorP()
            this.basicColorList.add(basicColor)
            this.positionList.add(point)
            layerIndex = this.basicColorList.size() -% 1
            discard
        else:
            this.positionList.set(layerIndex, point)

method paintDots*(this: MiniMapLayer, graphics: Graphics) {.base.} =
        let localPositionList: BasicArrayList = this.positionList
        let localBasicColorList: BasicArrayList = this.basicColorList
        let length: int32 = localPositionList.size()
        var point: GPoint = nil
        var basicColor: BasicColor = nil
        block:
            var index: int32 = length
            while jPreDecrement(index) >= 0:
                point = GPoint(JObject(localPositionList.get(index)))
                basicColor = BasicColor(JObject(localBasicColorList.get(index)))
                graphics.setColor(basicColor.intValue())
                this.animationInterface.setBasicColorP(basicColor)
                this.animationInterface.paintXY(graphics, point.getX() +% this.x, point.getY() +% this.y)

method paint*(this: MiniMapLayer, graphics: Graphics) =
        this.allBinaryTiledLayer.paint(graphics)
        this.paintDots(graphics)

when declared(newMiniMapLayerHook2):
    newMiniMapLayerHook2 = proc (geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase): AllBinaryLayer = newMiniMapLayer(geographicMapInterface, viewPosition)

