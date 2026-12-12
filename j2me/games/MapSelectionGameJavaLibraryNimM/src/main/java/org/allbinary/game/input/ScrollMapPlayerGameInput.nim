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
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/layer/event/ScrollMapEvent as ScrollMapEventModule
export ScrollMapEventModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/game/input/PlayerGameInput as PlayerGameInputModule
export PlayerGameInputModule
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule

type
    ScrollMapPlayerGameInput* = ref object of PlayerGameInput
        inputProcessorArray*: JArray[GameInputProcessor]
        border*: int32
        inputList*: BasicArrayList
        isSingleKeyProcessing*: bool
        geographicMapInterface*: BasicGeographicMap
        maxBottom*: int32
        maxRight*: int32
        scrollMapEvent*: ScrollMapEvent

proc newScrollMapPlayerGameInput*(geographicMapInterface: BasicGeographicMap, list: BasicArrayList, playerInputId: int32): ScrollMapPlayerGameInput
proc initScrollMapPlayerGameInput*(this: ScrollMapPlayerGameInput, geographicMapInterface: BasicGeographicMap, list: BasicArrayList, playerInputId: int32)
method move*(this: ScrollMapPlayerGameInput, dx: int32, dy: int32) {.base.}
method init*(this: ScrollMapPlayerGameInput) {.base.}
method scrollMiddleX*(this: ScrollMapPlayerGameInput) {.base.}
method scrollY*(this: ScrollMapPlayerGameInput, anchor: int32) {.base.}
method up*(this: ScrollMapPlayerGameInput) {.base.}
method down*(this: ScrollMapPlayerGameInput) {.base.}
method right*(this: ScrollMapPlayerGameInput) {.base.}
method left*(this: ScrollMapPlayerGameInput) {.base.}
method initInputProcessors*(this: ScrollMapPlayerGameInput) {.base.}
method processInputKey*(this: ScrollMapPlayerGameInput, key: int32) {.base.}
method processInput*(this: ScrollMapPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.}
method getSpecialHeight*(this: ScrollMapPlayerGameInput): int32 {.base, discardable.}
method getSpecialWidth*(this: ScrollMapPlayerGameInput): int32 {.base, discardable.}
method keepOnMapMaxY*(this: ScrollMapPlayerGameInput, newY: int32): bool {.base, discardable.}
method keepOnMapMinY*(this: ScrollMapPlayerGameInput, newY: int32): bool {.base, discardable.}
method keepOnMapMaxX*(this: ScrollMapPlayerGameInput, newX: int32): bool {.base, discardable.}
method keepOnMapMinX*(this: ScrollMapPlayerGameInput, newX: int32): bool {.base, discardable.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/InputFeatureFactory as InputFeatureFactoryModule
export InputFeatureFactoryModule
import org/allbinary/game/input/event/GameKeyEvent as GameKeyEventModule
export GameKeyEventModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/layer/event/ScrollMapEventHandler as ScrollMapEventHandlerModule
export ScrollMapEventHandlerModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/game/input/InputFactory as InputFactoryModule
export InputFactoryModule
import org/allbinary/game/input/ScrollMapUpGameInputProcessor as ScrollMapUpGameInputProcessorModule
export ScrollMapUpGameInputProcessorModule
import org/allbinary/game/input/ScrollMapDownGameInputProcessor as ScrollMapDownGameInputProcessorModule
export ScrollMapDownGameInputProcessorModule
import org/allbinary/game/input/ScrollMapRightGameInputProcessor as ScrollMapRightGameInputProcessorModule
export ScrollMapRightGameInputProcessorModule
import org/allbinary/game/input/ScrollMapLeftGameInputProcessor as ScrollMapLeftGameInputProcessorModule
export ScrollMapLeftGameInputProcessorModule
import org/allbinary/game/input/GameInputProcessorUtil as GameInputProcessorUtilModule
export GameInputProcessorUtilModule


# Java field initializers run after the base initializer
proc initFieldsScrollMapPlayerGameInput(this: ScrollMapPlayerGameInput) =
    this.inputProcessorArray = newJArray[GameInputProcessor](InputFactory.getInstance().MAX, default(GameInputProcessor))
    this.border = 150
    
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
    
    this.maxBottom = 0
    this.maxRight = 0
    this.scrollMapEvent = newScrollMapEvent(this)
    discard

proc initScrollMapPlayerGameInput*(this: ScrollMapPlayerGameInput, geographicMapInterface: BasicGeographicMap, list: BasicArrayList, playerInputId: int32) =
        initPlayerGameInput(this, list, newBasicArrayListD(), playerInputId)
        this.initFieldsScrollMapPlayerGameInput()
        this.initInputProcessors()
        this.geographicMapInterface = geographicMapInterface
        this.inputList = list
        this.init()

proc newScrollMapPlayerGameInput*(geographicMapInterface: BasicGeographicMap, list: BasicArrayList, playerInputId: int32): ScrollMapPlayerGameInput =
    result = jnewNamed(ScrollMapPlayerGameInput(), "org.allbinary.game.input.ScrollMapPlayerGameInput")
    initScrollMapPlayerGameInput(result, geographicMapInterface, list, playerInputId)

method move*(this: ScrollMapPlayerGameInput, dx: int32, dy: int32) {.base.} =
        var terrainTiledLayer: AllBinaryTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        terrainTiledLayer.moveDXY(-dx, -dy)
        this.scrollMapEvent.setDxDy(-dx, -dy)
        ScrollMapEventHandler.getInstance().fireEvent(this.scrollMapEvent)

method init*(this: ScrollMapPlayerGameInput) {.base.} =
        this.maxBottom = this.getSpecialHeight()
        this.maxRight = this.getSpecialWidth()

method scrollMiddleX*(this: ScrollMapPlayerGameInput) {.base.} =
        var terrainTiledLayer: AllBinaryTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        this.move(-terrainTiledLayer.getXP(), 0)
        if terrainTiledLayer.getWidth() < displayInfo.getLastWidth():
            var diffX: int32 = (ashr((displayInfo.getLastWidth() -% terrainTiledLayer.getWidth()), 1))
            this.move(-diffX, 0)
            discard
        else:
            var diffX: int32 = (ashr((terrainTiledLayer.getWidth() -% displayInfo.getLastWidth()), 1))
            this.move(diffX, 0)

method scrollY*(this: ScrollMapPlayerGameInput, anchor: int32) {.base.} =
        var terrainTiledLayer: AllBinaryTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        if anchor == Graphics.TOP:
            this.logUtil.putF("Top", this, "scrollY")
            discard
        elif anchor == Graphics.BOTTOM:
            this.logUtil.putF("Bottom", this, "scrollY")
            var diffY: int32 = (terrainTiledLayer.getHeight() -% displayInfo.getLastHeight())
            this.move(0, diffY)
            discard
        elif anchor == Graphics.VCENTER:
            this.logUtil.putF("Center", this, "scrollY")
            var diffY: int32 = (terrainTiledLayer.getHeight() -% displayInfo.getLastHeight()) div 2
            this.move(0, diffY)
            discard
        else:
            raise newJException("Exception", "No Such Anchor Supported")

method up*(this: ScrollMapPlayerGameInput) {.base.} =
        var y: int32 = this.geographicMapInterface.getAllBinaryTiledLayer().getYP() -% 10
        if this.keepOnMapMinY(y):
            this.move(0, -10)

method down*(this: ScrollMapPlayerGameInput) {.base.} =
        var y: int32 = -this.geographicMapInterface.getAllBinaryTiledLayer().getYP() +% 10
        if this.keepOnMapMaxY(y):
            this.move(0, 10)

method right*(this: ScrollMapPlayerGameInput) {.base.} =
        var x: int32 = this.geographicMapInterface.getAllBinaryTiledLayer().getYP() +% 10
        if this.keepOnMapMinX(x):
            this.move(10, 0)

method left*(this: ScrollMapPlayerGameInput) {.base.} =
        var x: int32 = -this.geographicMapInterface.getAllBinaryTiledLayer().getYP() -% 10
        if this.keepOnMapMaxX(x):
            this.move(-10, 0)

method initInputProcessors*(this: ScrollMapPlayerGameInput) {.base.} =
        this.inputProcessorArray[Canvas.UP] = newScrollMapUpGameInputProcessor(this)
        this.inputProcessorArray[Canvas.DOWN] = newScrollMapDownGameInputProcessor(this)
        this.inputProcessorArray[Canvas.KEY_NUM9] = newScrollMapRightGameInputProcessor(this)
        this.inputProcessorArray[Canvas.KEY_NUM7] = newScrollMapLeftGameInputProcessor(this)
        GameInputProcessorUtil.init(this.inputProcessorArray)

method processInputKey*(this: ScrollMapPlayerGameInput, key: int32) {.base.} =
        this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE)

method processInput*(this: ScrollMapPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.} =
        try:
            var size: int32 = this.inputList.size()
            var key: int32 = 0
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var gameKeyEvent: GameKeyEvent = GameKeyEvent(JObject(this.inputList.get(index)))
                    key = gameKeyEvent.getKey()
                    this.processInputKey(key)
            if this.isSingleKeyProcessing:
                this.clear()
                discard
            else:
                this.update()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)

method getSpecialHeight*(this: ScrollMapPlayerGameInput): int32 {.base, discardable.} =
        var terrainTiledLayer: AllBinaryTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        if terrainTiledLayer.getHeight() > displayInfo.getLastHeight():
            return terrainTiledLayer.getHeight() -% displayInfo.getLastHeight()
        else:
            return displayInfo.getLastHeight() -% terrainTiledLayer.getHeight() +% terrainTiledLayer.getCellHeight()

method getSpecialWidth*(this: ScrollMapPlayerGameInput): int32 {.base, discardable.} =
        var terrainTiledLayer: AllBinaryTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer()
        var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        if terrainTiledLayer.getWidth() > displayInfo.getLastWidth():
            return terrainTiledLayer.getWidth() -% displayInfo.getLastWidth()
        else:
            return displayInfo.getLastWidth() -% terrainTiledLayer.getWidth() +% terrainTiledLayer.getCellWidth()

method keepOnMapMaxY*(this: ScrollMapPlayerGameInput, newY: int32): bool {.base, discardable.} =
        var y: int32 = this.geographicMapInterface.getAllBinaryTiledLayer().getYP()
        if y > this.maxBottom +% this.border:
            return false
        else:
            return true

method keepOnMapMinY*(this: ScrollMapPlayerGameInput, newY: int32): bool {.base, discardable.} =
        var y: int32 = this.geographicMapInterface.getAllBinaryTiledLayer().getYP()
        if y < -this.border:
            return false
        else:
            return true

method keepOnMapMaxX*(this: ScrollMapPlayerGameInput, newX: int32): bool {.base, discardable.} =
        var x: int32 = this.geographicMapInterface.getAllBinaryTiledLayer().getXP()
        if x < -this.maxRight -% this.border:
            return false
        else:
            return true

method keepOnMapMinX*(this: ScrollMapPlayerGameInput, newX: int32): bool {.base, discardable.} =
        var x: int32 = this.geographicMapInterface.getAllBinaryTiledLayer().getXP()
        if x > this.border:
            return false
        else:
            return true

when declared(newScrollMapPlayerGameInputHook3):
    newScrollMapPlayerGameInputHook3 = proc (geographicMapInterface: BasicGeographicMap, list: BasicArrayList, playerInputId: int32): PlayerGameInput = newScrollMapPlayerGameInput(geographicMapInterface, list, playerInputId)

