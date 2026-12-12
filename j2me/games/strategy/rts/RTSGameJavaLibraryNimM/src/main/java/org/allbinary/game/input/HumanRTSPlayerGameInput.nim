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
import org/allbinary/game/layer/MultiSelectPaintable as MultiSelectPaintableModule
export MultiSelectPaintableModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/RTSLayerInfoPaintable as RTSLayerInfoPaintableModule
export RTSLayerInfoPaintableModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/state/GameStateFactory as GameStateFactoryModule
export GameStateFactoryModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/hud/event/GameNotificationEvent as GameNotificationEventModule
export GameNotificationEventModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule
import org/allbinary/input/motion/button/TouchButtonsBuilderFactory as TouchButtonsBuilderFactoryModule
export TouchButtonsBuilderFactoryModule
import org/allbinary/input/motion/gesture/MotionGestureInput as MotionGestureInputModule
export MotionGestureInputModule
import org/allbinary/input/motion/gesture/TouchMotionGestureFactory as TouchMotionGestureFactoryModule
export TouchMotionGestureFactoryModule
import org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener as BaseMotionGestureEventListenerModule
export BaseMotionGestureEventListenerModule
import org/allbinary/input/motion/gesture/observer/MotionGestureEvent as MotionGestureEventModule
export MotionGestureEventModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/math/RectangleCollisionUtil as RectangleCollisionUtilModule
export RectangleCollisionUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/input/RTSPlayerGameInput as RTSPlayerGameInputModule
export RTSPlayerGameInputModule
import org/allbinary/game/input/LayerPositionFinderInterface as LayerPositionFinderInterfaceModule
export LayerPositionFinderInterfaceModule
import org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface as SelectRTSLayerVisitorFactoryInterfaceModule
export SelectRTSLayerVisitorFactoryInterfaceModule

type
    HumanRTSPlayerGameInput* = ref object of RTSPlayerGameInput
        isDragging*: bool
        gameStateFactory*: GameStateFactory
        rectangleCollisionUtil*: RectangleCollisionUtil
        touchMotionGestureFactory*: TouchMotionGestureFactory
        PRESSED*: MotionGestureInput
        RELEASED*: MotionGestureInput
        touchButtonsBuilderFactory*: TouchButtonsBuilderFactory
        notYoursGameNotificationEvent*: GameNotificationEvent
        selectedRtsLayer*: CollidableDestroyableDamageableLayer
        startPoint*: GPoint
        endPoint*: GPoint
        POSSIBLE*: string
        AT*: string
        METHOD*: string
        ADDING*: string
        SPACE*: string
        multiSelectPaintable*: MultiSelectPaintable

converter jAsBaseMotionGestureEventListener*(value: HumanRTSPlayerGameInput): BaseMotionGestureEventListener = cast[BaseMotionGestureEventListener](value)
converter jAsEventListenerInterface*(value: HumanRTSPlayerGameInput): EventListenerInterface = cast[EventListenerInterface](value)
proc newHumanRTSPlayerGameInput*(gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory: TouchButtonsBuilderFactory): HumanRTSPlayerGameInput
proc initHumanRTSPlayerGameInput*(this: HumanRTSPlayerGameInput, gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory: TouchButtonsBuilderFactory)
method setAllBinaryGameLayerManager*(this: HumanRTSPlayerGameInput, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method processDraggingMotionInput*(this: HumanRTSPlayerGameInput, layerManager: AllBinaryLayerManager): bool {.base, discardable.}
method makeSelection*(this: HumanRTSPlayerGameInput) {.base.}
method processSelectionBoxMotionInput*(this: HumanRTSPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.}
method processMotionInput*(this: HumanRTSPlayerGameInput, layerManager: AllBinaryLayerManager)
method setSelectedRtsFormInput*(this: HumanRTSPlayerGameInput, selectedRtsFormInput: RTSFormInput)
method updateFormForLayer*(this: HumanRTSPlayerGameInput, rtsLayer: RTSLayer) {.base.}
method updateForm*(this: HumanRTSPlayerGameInput, scrollSelectionForm: ScrollSelectionForm, rtfFormInput: RTSFormInput) {.base.}
method setSelectedRTSLayer*(this: HumanRTSPlayerGameInput, rtSLayer: CollidableDestroyableDamageableLayer, geographicMapCellPosition: GeographicMapCellPosition)
method updatePaintable*(this: HumanRTSPlayerGameInput)
method paint*(this: HumanRTSPlayerGameInput, graphics: Graphics)
method onMotionGestureEvent*(this: HumanRTSPlayerGameInput, motionGestureEvent: MotionGestureEvent)
method onScrolledMotionGestureEvent*(this: HumanRTSPlayerGameInput, motionGestureEvent: MotionGestureEvent)
method getSelectedRtsLayer*(this: HumanRTSPlayerGameInput): CollidableDestroyableDamageableLayer {.base, discardable.}
method setSelectedRtsLayer*(this: HumanRTSPlayerGameInput, selectedRtsLayer: CollidableDestroyableDamageableLayer) {.base.}

import org/allbinary/game/layer/RTSGameStrings as RTSGameStringsModule
export RTSGameStringsModule
import org/allbinary/input/motion/button/EndLevelNoBuildingSelectedTouchButtonsBuilder as EndLevelNoBuildingSelectedTouchButtonsBuilderModule
export EndLevelNoBuildingSelectedTouchButtonsBuilderModule
import org/allbinary/input/motion/button/EndLevelTouchButtonsBuilder as EndLevelTouchButtonsBuilderModule
export EndLevelTouchButtonsBuilderModule
import org/allbinary/input/motion/button/NoBuildingSelectedTouchButtonsBuilder as NoBuildingSelectedTouchButtonsBuilderModule
export NoBuildingSelectedTouchButtonsBuilderModule
import org/allbinary/input/motion/button/RTSTouchButtonsBuilder as RTSTouchButtonsBuilderModule
export RTSTouchButtonsBuilderModule
import org/allbinary/media/audio/SelectBuildingSound as SelectBuildingSoundModule
export SelectBuildingSoundModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/game/layer/hud/event/GameNotificationEventHandler as GameNotificationEventHandlerModule
export GameNotificationEventHandlerModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/graphics/paint/NullInitUpdatePaintable as NullInitUpdatePaintableModule
export NullInitUpdatePaintableModule
import org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler as BasicMotionGesturesHandlerModule
export BasicMotionGesturesHandlerModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/audio/ErrorSound as ErrorSoundModule
export ErrorSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule


# Java field initializers run after the base initializer
proc initFieldsHumanRTSPlayerGameInput(this: HumanRTSPlayerGameInput) =
    this.isDragging = false
    this.gameStateFactory = GameStateFactory.getInstance()
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
    this.PRESSED = this.touchMotionGestureFactory.PRESSED
    this.RELEASED = this.touchMotionGestureFactory.RELEASED
    
    
    this.selectedRtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
    this.startPoint = PointFactory.getInstance().ZERO_ZERO
    this.endPoint = PointFactory.getInstance().ZERO_ZERO
    this.POSSIBLE = "Possible: "
    this.AT = "At: "
    this.METHOD = "makeSelection"
    this.ADDING = "Adding: "
    this.SPACE = CommonSeps.getInstance().SPACE
    this.multiSelectPaintable = newMultiSelectPaintable()
    discard

proc initHumanRTSPlayerGameInput*(this: HumanRTSPlayerGameInput, gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory: TouchButtonsBuilderFactory) =
        initRTSPlayerGameInput(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
        this.initFieldsHumanRTSPlayerGameInput()
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        this.notYoursGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NOT_YOURS, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this)

proc newHumanRTSPlayerGameInput*(gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory: TouchButtonsBuilderFactory): HumanRTSPlayerGameInput =
    result = jnewNamed(HumanRTSPlayerGameInput(), "org.allbinary.game.input.HumanRTSPlayerGameInput")
    initHumanRTSPlayerGameInput(result, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory)

method setAllBinaryGameLayerManager*(this: HumanRTSPlayerGameInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.notYoursGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())

method processDraggingMotionInput*(this: HumanRTSPlayerGameInput, layerManager: AllBinaryLayerManager): bool {.base, discardable.} =
        let motionGestureEvent: MotionGestureEvent = MotionGestureEvent(JObject(this.getMotionGestureInputList().get(this.getMotionGestureInputList().size() -% 1)))
        let motionGestureInput: MotionGestureInput = motionGestureEvent.getMotionGesture()
        let rtsFormInput: RTSFormInput = this.getSelectedRtsFormInput()
        if motionGestureInput == this.PRESSED:
            let point: GPoint = motionGestureEvent.getCurrentPoint()
            if this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point):
                this.isDragging = rtsFormInput.processSticky(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point)
        elif motionGestureInput == this.RELEASED:
            let point: GPoint = motionGestureEvent.getCurrentPoint()
            if this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point):
                rtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point)
                discard
            elif rtsFormInput.isStickyItemSelected():
                let previousRtsFormInput: RTSFormInput = rtsFormInput
                this.select(motionGestureEvent)
                this.getSelectedBuildingPlayerGameInput().selectAllPreselected()
                previousRtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point)
                this.getSelectedBuildingPlayerGameInput().deselectAllPreselected()
                discard
            else:
                this.select(motionGestureEvent)
            rtsFormInput.setStickyItemSelected(false)
            rtsFormInput.setSelectedStickyItem(ABCustomItem.getNullInstance())
            rtsFormInput.setSelectedStickyItemIndex(-1)
            return true
        return false

method makeSelection*(this: HumanRTSPlayerGameInput) {.base.} =
        let rtsLayerList: BasicArrayList = this.getRtsPlayerLayerInterface().getPlayerOwnedRTSLayers().rtsLayerList
        var rectX1: int32 = this.startPoint.getX()
        var rectY1: int32 = this.startPoint.getY()
        var rectX2: int32 = this.endPoint.getX()
        var rectY2: int32 = this.endPoint.getY()
        if rectX1 > rectX2:
            rectX2 = rectX1
            rectX1 = this.endPoint.getX()
        if rectY1 > rectY2:
            rectY2 = rectY1
            rectY1 = this.endPoint.getY()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.AT)
        stringBuffer.appendint(rectX1)
        stringBuffer.append(this.SPACE)
        stringBuffer.appendint(rectY1)
        stringBuffer.append(this.SPACE)
        stringBuffer.appendint(rectX2)
        stringBuffer.append(this.SPACE)
        stringBuffer.appendint(rectY2)
        this.logUtil.putF(stringBuffer.toString(), this, this.METHOD)
        var rtsLayer: RTSLayer = nil
        block:
            var index: int32 = rtsLayerList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                rtsLayer = RTSLayer(JObject(rtsLayerList.get(index)))
                stringBuffer.delete(0, stringBuffer.length())
                let viewPosition: ViewPositionBase = rtsLayer.getViewPosition()
                stringBuffer.append(this.POSSIBLE)
                stringBuffer.append(rtsLayer.getName())
                stringBuffer.append(this.SPACE)
                stringBuffer.append(this.AT)
                stringBuffer.appendint((viewPosition.getX() +% rtsLayer.getHalfWidth()))
                stringBuffer.append(this.SPACE)
                stringBuffer.appendint((viewPosition.getY() +% rtsLayer.getHalfHeight()))
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD)
                if this.rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, viewPosition.getX() +% rtsLayer.getHalfWidth(), viewPosition.getY() +% rtsLayer.getHalfHeight()):
                    this.logUtil.putF(newStringMaker().append(this.ADDING).append(rtsLayer.getName()).toString(), this, this.METHOD)
                    rtsLayer.select()
                    this.getSelectedBuildingPlayerGameInput().addSelectedRTSLayer(rtsLayer)
        let gameLayer: CollidableDestroyableDamageableLayer = this.getSelectedBuildingPlayerGameInput().getLastSelectedRtsLayer()
        if (not jSame(gameLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
            let lastRTSLayer: RTSLayer = RTSLayer(JObject(gameLayer))
            if lastRTSLayer.getScrollSelectionForm() != ScrollSelectionForm.getNullScrollSelectionForm():
                this.updateForm(lastRTSLayer.getScrollSelectionForm(), lastRTSLayer.getRTSFormInput())
                this.setSelectedRtsLayer(lastRTSLayer)
        this.updatePaintable()

method processSelectionBoxMotionInput*(this: HumanRTSPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.} =
        block:
            var index: int32 = this.getMotionGestureInputList().size() -% 1
            while index >= 0:
                defer: index = index -% 1
                let motionGestureEvent: MotionGestureEvent = MotionGestureEvent(JObject(this.getMotionGestureInputList().get(index)))
                let motionGestureInput: MotionGestureInput = motionGestureEvent.getMotionGesture()
                let point: GPoint = motionGestureEvent.getCurrentPoint()
                if (jSame(motionGestureInput, this.touchMotionGestureFactory.PRESSED)):
                    this.startPoint = point
                    this.endPoint = point
                    discard
                elif (jSame(motionGestureInput, this.touchMotionGestureFactory.RELEASED)):
                    this.endPoint = point
                    this.makeSelection()
                    this.startPoint = PointFactory.getInstance().ZERO_ZERO
                    this.endPoint = PointFactory.getInstance().ZERO_ZERO
                    discard
                else:
                    this.endPoint = point

method processMotionInput*(this: HumanRTSPlayerGameInput, layerManager: AllBinaryLayerManager) =
        if this.getMotionGestureInputList().size() > 0:
            var endDrag: bool = this.processDraggingMotionInput(layerManager)
            if (not this.isDragging):
                this.processSelectionBoxMotionInput(layerManager)
            if endDrag:
                this.isDragging = false
        this.getMotionGestureInputList().clear()

method setSelectedRtsFormInput*(this: HumanRTSPlayerGameInput, selectedRtsFormInput: RTSFormInput) =
        let logUtil: LogUtil = LogUtil.getInstance()
        this.logUtil.putF(newStringMaker().append(CommonLabels.getInstance().START).append(StringUtil.getInstance().toString(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput")
        jSuperStatement(procCall(RTSPlayerGameInput(this).setSelectedRtsFormInput(selectedRtsFormInput)))
        this.setSelectedRtsLayer(CollidableDestroyableDamageableLayer.getNullInstance())

method updateFormForLayer*(this: HumanRTSPlayerGameInput, rtsLayer: RTSLayer) {.base.} =
        let scrollSelectionForm: ScrollSelectionForm = rtsLayer.getScrollSelectionForm()
        if (not jSame(scrollSelectionForm, ScrollSelectionForm.getNullScrollSelectionForm())) and this.getRtsPlayerLayerInterface().getGroupInterface()[0] == rtsLayer.getGroupInterface()[0]:
            this.updateForm(scrollSelectionForm, rtsLayer.getRTSFormInput())
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
            this.setSelectedRtsLayer(rtsLayer)
            discard
        else:
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm())
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput())
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())

method updateForm*(this: HumanRTSPlayerGameInput, scrollSelectionForm: ScrollSelectionForm, rtfFormInput: RTSFormInput) {.base.} =
        this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(scrollSelectionForm)
        this.setSelectedRtsFormInput(rtfFormInput)

method setSelectedRTSLayer*(this: HumanRTSPlayerGameInput, rtSLayer: CollidableDestroyableDamageableLayer, geographicMapCellPosition: GeographicMapCellPosition) =
        if (not jSame(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance())) and this.getRtsPlayerLayerInterface().getGroupInterface()[0] != rtSLayer.getGroupInterface()[0]:
            this.getRtsPlayerLayerInterface().add(ErrorSound.getInstance())
            GameNotificationEventHandler.getInstance().fireEvent(this.notYoursGameNotificationEvent)
            return
        let gameCanvas: AllBinaryGameCanvas = this.getGameCanvas()
        if (not jSame(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
            this.getRtsPlayerLayerInterface().add(SelectBuildingSound.getInstance())
            let rtsLayer: RTSLayer = RTSLayer(JObject(rtSLayer))
            rtsLayer.select()
            this.updateFormForLayer(rtsLayer)
            if gameCanvas.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE:
                if rtsLayer.isSelfUpgradeable():
                    gameCanvas.updateCurrentTouchInputFactory(newRTSTouchButtonsBuilder())
                    discard
                else:
                    gameCanvas.updateCurrentTouchInputFactory(newNoBuildingSelectedTouchButtonsBuilder())
            else:
                let endLevelTouchButtonsBuilder: EndLevelTouchButtonsBuilder = newEndLevelTouchButtonsBuilder()
                if (not jIsNil(this.touchButtonsBuilderFactory)):
                    endLevelTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance())
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder)
        else:
            this.logUtil.putF("Set Player Default Form", this, "setSelectedRTSLayer")
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm())
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput())
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
            if gameCanvas.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE:
                gameCanvas.updateCurrentTouchInputFactory(newNoBuildingSelectedTouchButtonsBuilder())
                discard
            else:
                let endLevelNoBuildingSelectedTouchButtonsBuilder: EndLevelNoBuildingSelectedTouchButtonsBuilder = newEndLevelNoBuildingSelectedTouchButtonsBuilder()
                if (not jIsNil(this.touchButtonsBuilderFactory)):
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance())
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder)
        this.getSelectedRtsFormInput().setSelectedGeographicCellPosition(geographicMapCellPosition)
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtSLayer)
        this.updatePaintable()

method updatePaintable*(this: HumanRTSPlayerGameInput) =
        let list: BasicArrayList = this.getSelectedBuildingPlayerGameInput().getSelectedBasicArrayList()
        if list.size() > 1:
            let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.getGameCanvas()))
            let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            this.multiSelectPaintable.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
            this.multiSelectPaintable.update(list)
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(this.multiSelectPaintable)
            discard
        elif list.size() == 1:
            var rtsLayer: RTSLayer = RTSLayer(JObject(list.get(0)))
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(rtsLayer.createHudPaintable())
            discard
        else:
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoInit(NullInitUpdatePaintable.getInstance())

method paint*(this: HumanRTSPlayerGameInput, graphics: Graphics) =
        jSuperStatement(procCall(RTSPlayerGameInput(this).paint(graphics)))
        if (not jSame(this.startPoint, PointFactory.getInstance().ZERO_ZERO)) and (not jSame(this.endPoint, PointFactory.getInstance().ZERO_ZERO)):
            graphics.setColor(BasicColorFactory.getInstance().RED.intValue())
            var rectX1: int32 = this.startPoint.getX()
            var rectY1: int32 = this.startPoint.getY()
            var rectX2: int32 = this.endPoint.getX()
            var rectY2: int32 = this.endPoint.getY()
            if rectX1 > rectX2:
                rectX2 = rectX1
                rectX1 = this.endPoint.getX()
            if rectY1 > rectY2:
                rectY2 = rectY1
                rectY1 = this.endPoint.getY()
            graphics.drawRect(rectX1, rectY1, rectX2 -% rectX1, rectY2 -% rectY1)

method onMotionGestureEvent*(this: HumanRTSPlayerGameInput, motionGestureEvent: MotionGestureEvent) =
        this.getMotionGestureInputList().add(motionGestureEvent)

method onScrolledMotionGestureEvent*(this: HumanRTSPlayerGameInput, motionGestureEvent: MotionGestureEvent) =
        discard

method getSelectedRtsLayer*(this: HumanRTSPlayerGameInput): CollidableDestroyableDamageableLayer {.base, discardable.} =
        return this.selectedRtsLayer

method setSelectedRtsLayer*(this: HumanRTSPlayerGameInput, selectedRtsLayer: CollidableDestroyableDamageableLayer) {.base.} =
        this.selectedRtsLayer = selectedRtsLayer

when declared(newHumanRTSPlayerGameInputHook8):
    newHumanRTSPlayerGameInputHook8 = proc (gameCanvas: AllBinaryGameCanvas, inputList: BasicArrayList, playerInputId: int32, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerPositionFinderInterface: LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory: TouchButtonsBuilderFactory): RTSPlayerGameInput = newHumanRTSPlayerGameInput(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory)

