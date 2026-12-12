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
import org/allbinary/canvas/Processor as ProcessorModule
export ProcessorModule
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule
import org/allbinary/game/displayable/canvas/PreGameSelectorPaintable as PreGameSelectorPaintableModule
export PreGameSelectorPaintableModule
import org/allbinary/game/state/GameState as GameStateModule
export GameStateModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/thread/ABRunnable as ABRunnableModule
export ABRunnableModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/game/input/PreGameSelectionRunnable as PreGameSelectionRunnableModule
export PreGameSelectionRunnableModule
import org/allbinary/game/input/GameInputProcessorInterface as GameInputProcessorInterfaceModule
export GameInputProcessorInterfaceModule
import org/allbinary/game/input/PlayerGameInputCompositeInterface as PlayerGameInputCompositeInterfaceModule
export PlayerGameInputCompositeInterfaceModule
import org/allbinary/game/input/PlayerGameInput as PlayerGameInputModule
export PlayerGameInputModule

type
    PreGameSelectionGameInputProcessor* = ref object of Processor
        logUtil*: LogUtil
        gameCanvas*: AllBinaryGameCanvas
        preGameSelectorPaintable*: PreGameSelectorPaintable
        inputTimeHelper*: TimeDelayHelper
        nextGameState*: GameState
        playerGameInput*: PlayerGameInput
        lockedIndex*: int32
        abRunnable*: ABRunnable

converter jAsGameInputProcessorInterface*(value: PreGameSelectionGameInputProcessor): GameInputProcessorInterface = cast[GameInputProcessorInterface](value)
converter jAsPlayerGameInputCompositeInterface*(value: PreGameSelectionGameInputProcessor): PlayerGameInputCompositeInterface = cast[PlayerGameInputCompositeInterface](value)
converter jAsGameInputInterface*(value: PreGameSelectionGameInputProcessor): GameInputInterface = cast[GameInputInterface](value)
converter jAsNamedInterface*(value: PreGameSelectionGameInputProcessor): NamedInterface = cast[NamedInterface](value)
proc newPreGameSelectionGameInputProcessor*(gameCanvas: AllBinaryGameCanvas, preGameSelectorPaintable: PreGameSelectorPaintable, nextGameState: GameState, lockedIndex: int32): PreGameSelectionGameInputProcessor
proc initPreGameSelectionGameInputProcessor*(this: PreGameSelectionGameInputProcessor, gameCanvas: AllBinaryGameCanvas, preGameSelectorPaintable: PreGameSelectorPaintable, nextGameState: GameState, lockedIndex: int32)
method process*(this: PreGameSelectionGameInputProcessor)
method onInput*(this: PreGameSelectionGameInputProcessor, list: BasicArrayList)
method getPreGameSelectorPaintable*(this: PreGameSelectionGameInputProcessor): PreGameSelectorPaintable {.base, discardable.}
method processInput*(this: PreGameSelectionGameInputProcessor, layerManager: AllBinaryLayerManager)
method initInputProcessors*(this: PreGameSelectionGameInputProcessor)
method getName*(this: PreGameSelectionGameInputProcessor): string {.discardable.}
method getPlayerGameInput*(this: PreGameSelectionGameInputProcessor): PlayerGameInput {.discardable.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil as LockedFeatureNotificationUtilModule
export LockedFeatureNotificationUtilModule
import org/allbinary/logic/system/security/licensing/LockedUtil as LockedUtilModule
export LockedUtilModule
import org/allbinary/game/input/event/GameKeyEventHandler as GameKeyEventHandlerModule
export GameKeyEventHandlerModule
import org/allbinary/game/input/event/GameKeyEventUtil as GameKeyEventUtilModule
export GameKeyEventUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/SecondaryPlayerQueueFactory as SecondaryPlayerQueueFactoryModule
export SecondaryPlayerQueueFactoryModule
import org/allbinary/media/audio/SelectSound as SelectSoundModule
export SelectSoundModule
import org/allbinary/thread/ThreadObjectUtil as ThreadObjectUtilModule
export ThreadObjectUtilModule
import org/allbinary/game/input/GameInputProcessorComposite as GameInputProcessorCompositeModule
export GameInputProcessorCompositeModule


# Java field initializers run after the base initializer
proc initFieldsPreGameSelectionGameInputProcessor(this: PreGameSelectionGameInputProcessor) =
    this.logUtil = LogUtil.getInstance()
    
    
    this.inputTimeHelper = newTimeDelayHelper(650)
    
    
    
    this.abRunnable = newPreGameSelectionRunnable(this, this)
    discard

proc initPreGameSelectionGameInputProcessor*(this: PreGameSelectionGameInputProcessor, gameCanvas: AllBinaryGameCanvas, preGameSelectorPaintable: PreGameSelectorPaintable, nextGameState: GameState, lockedIndex: int32) =
        initProcessor(this)
        this.initFieldsPreGameSelectionGameInputProcessor()
        this.gameCanvas = gameCanvas
        this.preGameSelectorPaintable = preGameSelectorPaintable
        this.nextGameState = nextGameState
        this.playerGameInput = newGameInputProcessorComposite("Pre Game Selection", this)
        this.lockedIndex = lockedIndex

proc newPreGameSelectionGameInputProcessor*(gameCanvas: AllBinaryGameCanvas, preGameSelectorPaintable: PreGameSelectorPaintable, nextGameState: GameState, lockedIndex: int32): PreGameSelectionGameInputProcessor =
    result = jnewNamed(PreGameSelectionGameInputProcessor(), "org.allbinary.game.input.PreGameSelectionGameInputProcessor")
    initPreGameSelectionGameInputProcessor(result, gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex)

method process*(this: PreGameSelectionGameInputProcessor) =
        this.getPlayerGameInput().update()

method onInput*(this: PreGameSelectionGameInputProcessor, list: BasicArrayList) =
        var size: int32 = list.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var anyType: JObject = list.get(index)
                var key: int32 = GameKeyEventUtil.getKey(anyType)
                if key == Canvas.LEFT or key == Canvas.RIGHT or key == Canvas.UP or key == Canvas.DOWN:
                    if this.inputTimeHelper.isTimeTNT():
                        SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance())
                        this.getPreGameSelectorPaintable().getPreGameSelectionForm().processInputKey(key)
                        break
                elif key == Canvas.KEY_NUM0:
                    var selectedIndex: int32 = this.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex()
                    if selectedIndex < this.lockedIndex or (not LockedUtil.getInstance().isLocked()):
                        if (not this.abRunnable.isRunning()):
                            this.abRunnable.setRunning(true)
                            ThreadObjectUtil.getInstance().processThread(this.abRunnable)
                        break
                    else:
                        LockedFeatureNotificationUtil.getInstance().fire()
        list.clear()

method getPreGameSelectorPaintable*(this: PreGameSelectionGameInputProcessor): PreGameSelectorPaintable {.base, discardable.} =
        return this.preGameSelectorPaintable

method processInput*(this: PreGameSelectionGameInputProcessor, layerManager: AllBinaryLayerManager) =
        discard

method initInputProcessors*(this: PreGameSelectionGameInputProcessor) =
        discard

method getName*(this: PreGameSelectionGameInputProcessor): string {.discardable.} =
        return this.toString()

method getPlayerGameInput*(this: PreGameSelectionGameInputProcessor): PlayerGameInput {.discardable.} =
        return this.playerGameInput

when declared(newPreGameSelectionGameInputProcessorHook4):
    newPreGameSelectionGameInputProcessorHook4 = proc (gameCanvas: AllBinaryGameCanvas, preGameSelectorPaintable: PreGameSelectorPaintable, nextGameState: GameState, lockedIndex: int32): Processor = newPreGameSelectionGameInputProcessor(gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex)

