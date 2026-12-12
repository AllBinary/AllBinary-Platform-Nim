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
import org/allbinary/thread/ABRunnable as ABRunnableModule
export ABRunnableModule
import org/allbinary/game/input/PreGameSelectionGameInputProcessor as PreGameSelectionGameInputProcessorModule
export PreGameSelectionGameInputProcessorModule
import org/allbinary/game/input/PreGameSelectionGameInputProcessor as PreGameSelectionGameInputProcessorModule

type
    PreGameSelectionRunnable* = ref object of ABRunnable
        jouter*: PreGameSelectionGameInputProcessor
        inputProcessor*: PreGameSelectionGameInputProcessor

proc newPreGameSelectionRunnable*(jouter: PreGameSelectionGameInputProcessor, inputProcessor: PreGameSelectionGameInputProcessor): PreGameSelectionRunnable
proc initPreGameSelectionRunnable*(this: PreGameSelectionRunnable, jouter: PreGameSelectionGameInputProcessor, inputProcessor: PreGameSelectionGameInputProcessor)
method run*(this: PreGameSelectionRunnable)

import org/allbinary/game/input/event/GameKeyEventHandler as GameKeyEventHandlerModule
export GameKeyEventHandlerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/SecondaryPlayerQueueFactory as SecondaryPlayerQueueFactoryModule
export SecondaryPlayerQueueFactoryModule
import org/allbinary/media/audio/SelectSound as SelectSoundModule
export SelectSoundModule
import org/allbinary/game/input/PreGameSelectionGameInputProcessor as PreGameSelectionGameInputProcessorOuterModule


# Java field initializers run after the base initializer
proc initFieldsPreGameSelectionRunnable(this: PreGameSelectionRunnable) =
    
    discard

proc initPreGameSelectionRunnable*(this: PreGameSelectionRunnable, jouter: PreGameSelectionGameInputProcessor, inputProcessor: PreGameSelectionGameInputProcessor) =
        this.jouter = jouter
        initABRunnable(this)
        this.initFieldsPreGameSelectionRunnable()
        this.inputProcessor = inputProcessor

proc newPreGameSelectionRunnable*(jouter: PreGameSelectionGameInputProcessor, inputProcessor: PreGameSelectionGameInputProcessor): PreGameSelectionRunnable =
    result = jnewNamed(PreGameSelectionRunnable(), "org.allbinary.game.input.PreGameSelectionRunnable")
    initPreGameSelectionRunnable(result, jouter, inputProcessor)

method run*(this: PreGameSelectionRunnable) =
        try:
            this.setRunning(true)
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance())
            this.inputProcessor.gameCanvas.setGameState(this.inputProcessor.nextGameState)
            GameKeyEventHandler.getInstance().removeListener(this.inputProcessor.getPlayerGameInput())
            this.setRunning(false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.setRunning(false)
            let logUtil: LogUtil = LogUtil.getInstance()
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

