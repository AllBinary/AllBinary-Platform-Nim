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
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/RTSLayerInfoPaintable as RTSLayerInfoPaintableModule
export RTSLayerInfoPaintableModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/hud/event/GameNotificationEvent as GameNotificationEventModule
export GameNotificationEventModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/logic/util/visitor/Visitor as VisitorModule
export VisitorModule
import org/allbinary/game/input/PlayerGameInput as PlayerGameInputModule
export PlayerGameInputModule
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule
import org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface as SelectRTSLayerVisitorFactoryInterfaceModule
export SelectRTSLayerVisitorFactoryInterfaceModule

type
    SelectedRTSLayersPlayerGameInput* = ref object of PlayerGameInput
        inputProcessorArray*: JArray[GameInputProcessor]
        list*: BasicArrayList
        isSingleKeyProcessing*: bool
        selectedRTSLayersList*: BasicArrayList
        preSelectedRTSLayersList*: BasicArrayList
        paintSelectedRTSLayersList*: BasicArrayList
        rtsPlayerLayerInterface*: RTSPlayerLayerInterface
        selectRTSLayerVisitorInterface*: Visitor
        upgradeGameNotificationEvent*: GameNotificationEvent
        noMoneyGameNotificationEvent*: GameNotificationEvent
        downgradeGameNotificationEvent*: GameNotificationEvent

proc newSelectedRTSLayersPlayerGameInput*(towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, list: BasicArrayList, playerInputId: int32, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface): SelectedRTSLayersPlayerGameInput
proc initSelectedRTSLayersPlayerGameInput*(this: SelectedRTSLayersPlayerGameInput, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, list: BasicArrayList, playerInputId: int32, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface)
method setAllBinaryGameLayerManager*(this: SelectedRTSLayersPlayerGameInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.}
method isSelected*(this: SelectedRTSLayersPlayerGameInput, rtsLayer: RTSLayer): bool {.base, discardable.}
method upgrade*(this: SelectedRTSLayersPlayerGameInput) {.base.}
method downgrade*(this: SelectedRTSLayersPlayerGameInput) {.base.}
method initInputProcessors*(this: SelectedRTSLayersPlayerGameInput) {.base.}
method processInputKey*(this: SelectedRTSLayersPlayerGameInput, key: int32) {.base.}
method processInput*(this: SelectedRTSLayersPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.}
method getSelectedBasicArrayList*(this: SelectedRTSLayersPlayerGameInput): BasicArrayList {.base, discardable.}
method addSelectedRTSLayer*(this: SelectedRTSLayersPlayerGameInput, selectedLayer: RTSLayer) {.base.}
method setSelectedRTSLayer*(this: SelectedRTSLayersPlayerGameInput, selectedLayer: CollidableDestroyableDamageableLayer) {.base.}
method getLastSelectedRtsLayer*(this: SelectedRTSLayersPlayerGameInput): CollidableDestroyableDamageableLayer {.base, discardable.}
method selectAllPreselected*(this: SelectedRTSLayersPlayerGameInput) {.base.}
method deselectAllPreselected*(this: SelectedRTSLayersPlayerGameInput) {.base.}
method deselectAll*(this: SelectedRTSLayersPlayerGameInput) {.base.}
method isAnyRTSLayerSelected*(this: SelectedRTSLayersPlayerGameInput): bool {.base, discardable.}
method getPaintSelectedRTSLayersList*(this: SelectedRTSLayersPlayerGameInput): BasicArrayList {.base, discardable.}
method getPreSelectedRTSLayersList*(this: SelectedRTSLayersPlayerGameInput): BasicArrayList {.base, discardable.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/game/layer/RTSGameStrings as RTSGameStringsModule
export RTSGameStringsModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule
import org/allbinary/media/audio/DowngradeSound as DowngradeSoundModule
export DowngradeSoundModule
import org/allbinary/media/audio/UpgradeSound as UpgradeSoundModule
export UpgradeSoundModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/InputFeatureFactory as InputFeatureFactoryModule
export InputFeatureFactoryModule
import org/allbinary/game/input/event/GameKeyEvent as GameKeyEventModule
export GameKeyEventModule
import org/allbinary/game/layer/hud/event/GameNotificationEventHandler as GameNotificationEventHandlerModule
export GameNotificationEventHandlerModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/audio/ErrorSound as ErrorSoundModule
export ErrorSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/game/input/InputFactory as InputFactoryModule
export InputFactoryModule
import org/allbinary/game/input/RTSPlayerGameInput as RTSPlayerGameInputModule
export RTSPlayerGameInputModule
import org/allbinary/game/input/SelectedRTSLayersPlayerUpgradeGameInputProcessor as SelectedRTSLayersPlayerUpgradeGameInputProcessorModule
export SelectedRTSLayersPlayerUpgradeGameInputProcessorModule
import org/allbinary/game/input/SelectedRTSLayersPlayerDowngradeGameInputProcessor as SelectedRTSLayersPlayerDowngradeGameInputProcessorModule
export SelectedRTSLayersPlayerDowngradeGameInputProcessorModule
import org/allbinary/game/input/GameInputProcessorUtil as GameInputProcessorUtilModule
export GameInputProcessorUtilModule


# Java field initializers run after the base initializer
proc initFieldsSelectedRTSLayersPlayerGameInput(this: SelectedRTSLayersPlayerGameInput) =
    this.inputProcessorArray = newJArray[GameInputProcessor](InputFactory.getInstance().MAX, default(GameInputProcessor))
    
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
    this.selectedRTSLayersList = newBasicArrayListD()
    this.preSelectedRTSLayersList = newBasicArrayListD()
    this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance()
    
    
    
    
    
    discard

proc initSelectedRTSLayersPlayerGameInput*(this: SelectedRTSLayersPlayerGameInput, towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, list: BasicArrayList, playerInputId: int32, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface) =
        initPlayerGameInput(this, list, newBasicArrayListD(), playerInputId)
        this.initFieldsSelectedRTSLayersPlayerGameInput()
        this.initInputProcessors()
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface
        this.list = list
        this.selectRTSLayerVisitorInterface = selectRTSLayerVisitorFactoryInterface.create(this)
        let smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        this.upgradeGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().UPGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.downgradeGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().DOWNGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)

proc newSelectedRTSLayersPlayerGameInput*(towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, list: BasicArrayList, playerInputId: int32, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface): SelectedRTSLayersPlayerGameInput =
    result = jnewNamed(SelectedRTSLayersPlayerGameInput(), "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput")
    initSelectedRTSLayersPlayerGameInput(result, towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface)

method setAllBinaryGameLayerManager*(this: SelectedRTSLayersPlayerGameInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.} =
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.upgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.downgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())

method isSelected*(this: SelectedRTSLayersPlayerGameInput, rtsLayer: RTSLayer): bool {.base, discardable.} =
        if this.selectedRTSLayersList.contains(rtsLayer):
            return true
        else:
            return false

method upgrade*(this: SelectedRTSLayersPlayerGameInput) {.base.} =
        var anyChanged: bool = false
        block:
            var index: int32 = this.selectedRTSLayersList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var rtsLayer: RTSLayer = RTSLayer(JObject(this.selectedRTSLayersList.get(index)))
                if rtsLayer.isUpgradeable():
                    var capital: Capital = this.rtsPlayerLayerInterface.getCapital()
                    var upgradeCost: int32 = rtsLayer.getUpgradeCost()
                    if upgradeCost <= capital.getTotalMoney():
                        anyChanged = true
                        this.rtsPlayerLayerInterface.add(UpgradeSound.getInstance())
                        rtsLayer.upgrade()
                        capital.removeMoney(upgradeCost)
                        if (not this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                            GameNotificationEventHandler.getInstance().fireEvent(this.upgradeGameNotificationEvent)
                    else:
                        this.rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                        if (not this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                            GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent)
        if anyChanged:
            let rtsPlayerGameInput: RTSPlayerGameInput = (RTSPlayerGameInput(JObject(this.rtsPlayerLayerInterface.getPlayerGameInput())))
            rtsPlayerGameInput.updatePaintable()

method downgrade*(this: SelectedRTSLayersPlayerGameInput) {.base.} =
        var anyChanged: bool = false
        block:
            var index: int32 = this.selectedRTSLayersList.size()
            while jPreDecrement(index) >= 0:
                var rtsLayer: RTSLayer = RTSLayer(JObject(this.selectedRTSLayersList.get(index)))
                if rtsLayer.isDowngradeable():
                    anyChanged = true
                    this.rtsPlayerLayerInterface.add(DowngradeSound.getInstance())
                    var downgradeCost: int32 = rtsLayer.getDowngradeCost()
                    rtsLayer.downgrade()
                    var capital: Capital = this.rtsPlayerLayerInterface.getCapital()
                    capital.addMoney(downgradeCost)
                    if (not this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                        GameNotificationEventHandler.getInstance().fireEvent(this.downgradeGameNotificationEvent)
        if anyChanged:
            let rtsPlayerGameInput: RTSPlayerGameInput = (RTSPlayerGameInput(JObject(this.rtsPlayerLayerInterface.getPlayerGameInput())))
            rtsPlayerGameInput.updatePaintable()

method initInputProcessors*(this: SelectedRTSLayersPlayerGameInput) {.base.} =
        this.inputProcessorArray[Canvas.KEY_NUM1] = newSelectedRTSLayersPlayerUpgradeGameInputProcessor(this)
        this.inputProcessorArray[Canvas.KEY_NUM3] = newSelectedRTSLayersPlayerDowngradeGameInputProcessor(this)
        GameInputProcessorUtil.init(this.inputProcessorArray)

method processInputKey*(this: SelectedRTSLayersPlayerGameInput, key: int32) {.base.} =
        if (not jIsNil(this.selectedRTSLayersList)):
            this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE)

method processInput*(this: SelectedRTSLayersPlayerGameInput, layerManager: AllBinaryLayerManager) {.base.} =
        try:
            var size: int32 = this.list.size()
            var key: int32 = 0
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var gameKeyEvent: GameKeyEvent = GameKeyEvent(JObject(this.list.get(index)))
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

method getSelectedBasicArrayList*(this: SelectedRTSLayersPlayerGameInput): BasicArrayList {.base, discardable.} =
        return this.selectedRTSLayersList

method addSelectedRTSLayer*(this: SelectedRTSLayersPlayerGameInput, selectedLayer: RTSLayer) {.base.} =
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance()
        if (jSame(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
            this.deselectAll()
            this.selectedRTSLayersList.clear()
            discard
        else:
            if (not this.selectedRTSLayersList.contains(selectedLayer)):
                this.selectedRTSLayersList.add(selectedLayer)
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList

method setSelectedRTSLayer*(this: SelectedRTSLayersPlayerGameInput, selectedLayer: CollidableDestroyableDamageableLayer) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Selected Layer: ")
        if (not jIsNil(selectedLayer)):
            stringBuffer.append(selectedLayer.getName())
        this.logUtil.putF(stringBuffer.toString(), this, "setSelectedRTSLayer")
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance()
        this.selectRTSLayerVisitorInterface.visit(selectedLayer)
        this.deselectAll()
        if this.selectedRTSLayersList.size() > 0:
            this.getPreSelectedRTSLayersList().clear()
            let tempList: BasicArrayList = this.getPreSelectedRTSLayersList()
            this.preSelectedRTSLayersList = this.selectedRTSLayersList
            this.selectedRTSLayersList = tempList
            this.logUtil.putF(newStringMaker().append("Preselected: ").append(this.preSelectedRTSLayersList.toString()).toString(), this, "setSelectedRTSLayer")
        if (not jSame(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
            this.selectedRTSLayersList.add(selectedLayer)
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList

method getLastSelectedRtsLayer*(this: SelectedRTSLayersPlayerGameInput): CollidableDestroyableDamageableLayer {.base, discardable.} =
        if this.isAnyRTSLayerSelected():
            return CollidableDestroyableDamageableLayer(JObject(this.selectedRTSLayersList.get(this.selectedRTSLayersList.size() -% 1)))
        else:
            return CollidableDestroyableDamageableLayer.getNullInstance()

method selectAllPreselected*(this: SelectedRTSLayersPlayerGameInput) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Select all Preselected: ")
        stringBuffer.append(this.preSelectedRTSLayersList.toString())
        this.logUtil.putF(stringBuffer.toString(), this, "selectAllPreselected")
        block:
            var index: int32 = this.preSelectedRTSLayersList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var rtsLayer: RTSLayer = RTSLayer(JObject(this.preSelectedRTSLayersList.get(index)))
                rtsLayer.select()

method deselectAllPreselected*(this: SelectedRTSLayersPlayerGameInput) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Deselect all Preselected: ")
        stringBuffer.append(this.preSelectedRTSLayersList.toString())
        this.logUtil.putF(stringBuffer.toString(), this, "deselectAllPreselected")
        block:
            var index: int32 = this.preSelectedRTSLayersList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var rtsLayer: RTSLayer = RTSLayer(JObject(this.preSelectedRTSLayersList.get(index)))
                rtsLayer.deselect()
        this.preSelectedRTSLayersList.clear()

method deselectAll*(this: SelectedRTSLayersPlayerGameInput) {.base.} =
        block:
            var index: int32 = this.selectedRTSLayersList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var rtsLayer: RTSLayer = RTSLayer(JObject(this.selectedRTSLayersList.get(index)))
                rtsLayer.deselect()

method isAnyRTSLayerSelected*(this: SelectedRTSLayersPlayerGameInput): bool {.base, discardable.} =
        if this.selectedRTSLayersList.size() == 0:
            return false
        return true

method getPaintSelectedRTSLayersList*(this: SelectedRTSLayersPlayerGameInput): BasicArrayList {.base, discardable.} =
        return this.paintSelectedRTSLayersList

method getPreSelectedRTSLayersList*(this: SelectedRTSLayersPlayerGameInput): BasicArrayList {.base, discardable.} =
        return this.preSelectedRTSLayersList

when declared(newSelectedRTSLayersPlayerGameInputHook5):
    newSelectedRTSLayersPlayerGameInputHook5 = proc (towerInfoPaintable: RTSLayerInfoPaintable, rtsPlayerLayerInterface: RTSPlayerLayerInterface, list: BasicArrayList, playerInputId: int32, selectRTSLayerVisitorFactoryInterface: SelectRTSLayerVisitorFactoryInterface): PlayerGameInput = newSelectedRTSLayersPlayerGameInput(towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface)

