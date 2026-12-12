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
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule
import org/allbinary/game/layer/RTSLayerInfoPaintable as RTSLayerInfoPaintableModule
export RTSLayerInfoPaintableModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/graphics/displayable/event/DisplayChangeEvent as DisplayChangeEventModule
export DisplayChangeEventModule
import org/allbinary/input/motion/gesture/observer/MotionGestureEvent as MotionGestureEventModule
export MotionGestureEventModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/input/PlayerGameInput as PlayerGameInputModule
export PlayerGameInputModule
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule
import org/allbinary/game/input/ScrollMapPlayerGameInput as ScrollMapPlayerGameInputModule
export ScrollMapPlayerGameInputModule
import org/allbinary/game/input/SelectedRTSLayersPlayerGameInput as SelectedRTSLayersPlayerGameInputModule
export SelectedRTSLayersPlayerGameInputModule
import org/allbinary/game/input/LayerPositionFinderInterface as LayerPositionFinderInterfaceModule
export LayerPositionFinderInterfaceModule
import org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface as SelectRTSLayerVisitorFactoryInterfaceModule
export SelectRTSLayerVisitorFactoryInterfaceModule

type
    RTSPlayerGameInput* = ref object of PlayerGameInput
        inputProcessorArray*: JArray[GameInputProcessor]
        removeInputProcessorArray*: JArray[GameInputProcessor]
        inputList*: BasicArrayList
        isSingleKeyProcessing*: bool
        gameCanvas*: AllBinaryGameCanvas
        motionGestureInputList*: BasicArrayList
        scrollPlayerGameInput*: ScrollMapPlayerGameInput
        selectedRTSLayerPlayerGameInput*: SelectedRTSLayersPlayerGameInput
        towerInfoPaintable*: RTSLayerInfoPaintable
        rtsPlayerLayerInterface*: RTSPlayerLayerInterface
        layerPositionFinderInterface*: LayerPositionFinderInterface
        selectedRtsFormInput*: RTSFormInput

proc newRTSPlayerGameInput*(gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface): RTSPlayerGameInput
proc initRTSPlayerGameInput*(this: RTSPlayerGameInput, gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface)
method setAllBinaryGameLayerManager*(this: RTSPlayerGameInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.}
method onDisplayChangeEvent*(this: RTSPlayerGameInput, displayChangeEvent: DisplayChangeEvent) {.base.}
method left*(this: RTSPlayerGameInput) {.base.}
method right*(this: RTSPlayerGameInput) {.base.}
method initInputProcessors*(this: RTSPlayerGameInput) {.base.}
method processInput*(this: RTSPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.}
method processMotionInput*(this: RTSPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.}
method select*(this: RTSPlayerGameInput, motionGestureEvent: MotionGestureEvent) {.base.}
method setSelectedRTSLayer*(this: RTSPlayerGameInput, rtsLayer: CollidableDestroyableDamageableLayer, geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method paint*(this: RTSPlayerGameInput, graphics: Graphics) {.base.}
method updatePaintable*(this: RTSPlayerGameInput) {.base.}
method getSelectedBuildingPlayerGameInput*(this: RTSPlayerGameInput): SelectedRTSLayersPlayerGameInput {.base, discardable.}
method getSelectedRtsFormInput*(this: RTSPlayerGameInput): RTSFormInput {.base, discardable.}
method setSelectedRtsFormInput*(this: RTSPlayerGameInput, selectedRtsFormInput: RTSFormInput) {.base.}
method getRtsPlayerLayerInterface*(this: RTSPlayerGameInput): RTSPlayerLayerInterface {.base, discardable.}
method getRTSLayerInfoPaintable*(this: RTSPlayerGameInput): RTSLayerInfoPaintable {.base, discardable.}
method getMotionGestureInputList*(this: RTSPlayerGameInput): BasicArrayList {.base, discardable.}
method getGameCanvas*(this: RTSPlayerGameInput): AllBinaryGameCanvas {.base, discardable.}
method isIsSingleKeyProcessing*(this: RTSPlayerGameInput): bool {.base, discardable.}
method getScrollPlayerGameInput*(this: RTSPlayerGameInput): ScrollMapPlayerGameInput {.base, discardable.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/InputFeatureFactory as InputFeatureFactoryModule
export InputFeatureFactoryModule
import org/allbinary/game/input/event/GameKeyEvent as GameKeyEventModule
export GameKeyEventModule
import org/allbinary/game/input/form/NullRTSFormInputFactory as NullRTSFormInputFactoryModule
export NullRTSFormInputFactoryModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/game/layer/NullRTSLayer as NullRTSLayerModule
export NullRTSLayerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/audio/SecondaryPlayerQueueFactory as SecondaryPlayerQueueFactoryModule
export SecondaryPlayerQueueFactoryModule
import org/allbinary/media/audio/SelectSound as SelectSoundModule
export SelectSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/game/input/InputFactory as InputFactoryModule
export InputFactoryModule
import org/allbinary/game/input/RTSPlayerLeftGameInputProcessor as RTSPlayerLeftGameInputProcessorModule
export RTSPlayerLeftGameInputProcessorModule
import org/allbinary/game/input/RTSPlayerRightGameInputProcessor as RTSPlayerRightGameInputProcessorModule
export RTSPlayerRightGameInputProcessorModule
import org/allbinary/game/input/RTSPlayerFireGameInputProcessor as RTSPlayerFireGameInputProcessorModule
export RTSPlayerFireGameInputProcessorModule
import org/allbinary/game/input/GameInputProcessorUtil as GameInputProcessorUtilModule
export GameInputProcessorUtilModule


# Java field initializers run after the base initializer
proc initFieldsRTSPlayerGameInput(this: RTSPlayerGameInput) =
    this.inputProcessorArray = newJArray[GameInputProcessor](InputFactory.getInstance().MAX, default(GameInputProcessor))
    this.removeInputProcessorArray = newJArray[GameInputProcessor](InputFactory.getInstance().MAX, default(GameInputProcessor))
    
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
    
    this.motionGestureInputList = newBasicArrayListD()
    
    
    
    
    
    this.selectedRtsFormInput = NullRTSFormInputFactory.getInstance()
    discard

proc initRTSPlayerGameInput*(this: RTSPlayerGameInput, gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface) =
        initPlayerGameInput(this, inputList, newBasicArrayListD(), playerInputId)
        this.initFieldsRTSPlayerGameInput()
        this.initInputProcessors()
        this.gameCanvas = gameCanvas
        this.inputList = inputList
        this.towerInfoPaintable = towerInfoPaintable
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface
        this.selectedRTSLayerPlayerGameInput = newSelectedRTSLayersPlayerGameInput(this.getRTSLayerInfoPaintable(), this.getRtsPlayerLayerInterface(), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface)
        if (not jSame(this.rtsPlayerLayerInterface, NullRTSLayer.NULL_RTS_LAYERStatic)):
            this.setSelectedRtsFormInput(this.rtsPlayerLayerInterface.getRTSFormInput())
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.gameCanvas.getLayerManager()))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.scrollPlayerGameInput = newScrollMapPlayerGameInput(geographicMapInterface, this.inputList, playerInputId)
        this.layerPositionFinderInterface = layerPositionFinderInterface

proc newRTSPlayerGameInput*(gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface): RTSPlayerGameInput =
    result = jnewNamed(RTSPlayerGameInput(), "org.allbinary.game.input.RTSPlayerGameInput")
    initRTSPlayerGameInput(result, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)

method setAllBinaryGameLayerManager*(this: RTSPlayerGameInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.} =
        this.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        if (not jSame(this.selectedRtsFormInput, NullRTSFormInputFactory.getInstance())):
            this.selectedRtsFormInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager)

method onDisplayChangeEvent*(this: RTSPlayerGameInput, displayChangeEvent: DisplayChangeEvent) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "onDisplayChangeEvent")
            this.getRTSLayerInfoPaintable().update()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e)

method left*(this: RTSPlayerGameInput) {.base.} =
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.LEFT)

method right*(this: RTSPlayerGameInput) {.base.} =
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.RIGHT)

method initInputProcessors*(this: RTSPlayerGameInput) {.base.} =
        this.inputProcessorArray[Canvas.LEFT] = newRTSPlayerLeftGameInputProcessor(this)
        this.inputProcessorArray[Canvas.KEY_NUM0] = this.inputProcessorArray[Canvas.LEFT]
        this.inputProcessorArray[Canvas.RIGHT] = newRTSPlayerRightGameInputProcessor(this)
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.RIGHT]
        this.removeInputProcessorArray[Canvas.KEY_NUM1] = newRTSPlayerFireGameInputProcessor(this)
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1]
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1]
        this.removeInputProcessorArray[Canvas.LEFT] = this.removeInputProcessorArray[Canvas.KEY_NUM1]
        this.removeInputProcessorArray[Canvas.RIGHT] = this.removeInputProcessorArray[Canvas.KEY_NUM1]
        this.removeInputProcessorArray[Canvas.KEY_NUM0] = this.removeInputProcessorArray[Canvas.KEY_NUM1]
        this.removeInputProcessorArray[Canvas.KEY_POUND] = this.removeInputProcessorArray[Canvas.KEY_NUM1]
        GameInputProcessorUtil.init(this.inputProcessorArray)
        GameInputProcessorUtil.init(this.removeInputProcessorArray)

method processInput*(this: RTSPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.} =
        try:
            this.processMotionInput(layerManager)
            var size: int32 = this.inputList.size()
            var key: int32 = 0
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var gameKeyEvent: GameKeyEvent = GameKeyEvent(JObject(this.inputList.get(index)))
                    key = gameKeyEvent.getKey()
                    this.getScrollPlayerGameInput().processInputKey(key)
                    this.getSelectedBuildingPlayerGameInput().processInputKey(key)
                    this.inputProcessorArray[key].processEvent(layerManager, gameKeyEvent)
                    this.removeInputProcessorArray[key].processEvent(layerManager, gameKeyEvent)
            if this.isIsSingleKeyProcessing():
                this.clear()
                discard
            else:
                this.update()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)

method processMotionInput*(this: RTSPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.} =
        discard

method select*(this: RTSPlayerGameInput, motionGestureEvent: MotionGestureEvent) {.base.} =
        let point: GPoint = motionGestureEvent.getCurrentPoint()
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.gameCanvas.getLayerManager()))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        let x: int32 = point.getX() +% allBinaryTiledLayer.getXP()
        let y: int32 = point.getY() +% allBinaryTiledLayer.getYP()
        var geographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y)
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance())
            var layer: AllBinaryLayer = this.layerPositionFinderInterface.getLayerInterface(geographicMapCellPosition)
            if (jSame(layer, AllBinaryLayer.NULL_ALLBINARY_LAYER)):
                layer = CollidableDestroyableDamageableLayer.getNullInstance()
                discard
            else:
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP(), layer.getYP())
            let foundRTSLayer: CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(JObject(layer))
            this.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition)
            discard
        else:
            let commonLabels: CommonLabels = CommonLabels.getInstance()
            this.logUtil.putF(newStringMaker().append("Off Of Map -").append(commonLabels.WIDTH_LABEL).appendint(allBinaryTiledLayer.getWidth()).append(commonLabels.HEIGHT_LABEL).appendint(allBinaryTiledLayer.getHeight()).toString(), this, "select")

method setSelectedRTSLayer*(this: RTSPlayerGameInput, rtsLayer: CollidableDestroyableDamageableLayer, geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtsLayer)

method paint*(this: RTSPlayerGameInput, graphics: Graphics) {.base.} =
        let geographicMapCellPosition: GeographicMapCellPosition = this.getSelectedRtsFormInput().getSelectedGeographicCellPosition()
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.gameCanvas.getLayerManager()))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        graphics.setColor(BasicColorFactory.getInstance().GREEN.intValue())
        var list: BasicArrayList = this.getSelectedBuildingPlayerGameInput().getPaintSelectedRTSLayersList()
        var width: int32 = 0
        var height: int32 = 0
        if list.size() > 0:
            block:
                var index: int32 = list.size() -% 1
                while index >= 0:
                    defer: index = index -% 1
                    var rtsLayer: RTSLayer = RTSLayer(JObject(list.get(index)))
                    width = rtsLayer.getWidth()
                    height = rtsLayer.getHeight()
                    graphics.drawRect(rtsLayer.getXP() -% allBinaryTiledLayer.getXP(), rtsLayer.getYP() -% allBinaryTiledLayer.getYP(), width, height)
        elif (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            var point: GPoint = geographicMapCellPosition.getPoint()
            width = allBinaryTiledLayer.getCellWidth()
            height = allBinaryTiledLayer.getCellHeight()
            graphics.drawRect(point.getX() -% allBinaryTiledLayer.getXP(), point.getY() -% allBinaryTiledLayer.getYP(), width, height)

method updatePaintable*(this: RTSPlayerGameInput) {.base.} =
        discard

method getSelectedBuildingPlayerGameInput*(this: RTSPlayerGameInput): SelectedRTSLayersPlayerGameInput {.base, discardable.} =
        return this.selectedRTSLayerPlayerGameInput

method getSelectedRtsFormInput*(this: RTSPlayerGameInput): RTSFormInput {.base, discardable.} =
        return this.selectedRtsFormInput

method setSelectedRtsFormInput*(this: RTSPlayerGameInput, selectedRtsFormInput: RTSFormInput) {.base.} =
        this.logUtil.putF(newStringMaker().append("RTSFormInput: ").append(StringUtil.getInstance().toString(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput")
        this.selectedRtsFormInput = selectedRtsFormInput

method getRtsPlayerLayerInterface*(this: RTSPlayerGameInput): RTSPlayerLayerInterface {.base, discardable.} =
        return this.rtsPlayerLayerInterface

method getRTSLayerInfoPaintable*(this: RTSPlayerGameInput): RTSLayerInfoPaintable {.base, discardable.} =
        return this.towerInfoPaintable

method getMotionGestureInputList*(this: RTSPlayerGameInput): BasicArrayList {.base, discardable.} =
        return this.motionGestureInputList

method getGameCanvas*(this: RTSPlayerGameInput): AllBinaryGameCanvas {.base, discardable.} =
        return this.gameCanvas

method isIsSingleKeyProcessing*(this: RTSPlayerGameInput): bool {.base, discardable.} =
        return this.isSingleKeyProcessing

method getScrollPlayerGameInput*(this: RTSPlayerGameInput): ScrollMapPlayerGameInput {.base, discardable.} =
        return this.scrollPlayerGameInput

when declared(newRTSPlayerGameInputHook7):
    newRTSPlayerGameInputHook7 = proc (gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface): PlayerGameInput = newRTSPlayerGameInput(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)

