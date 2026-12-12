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
import org/allbinary/game/input/MapSelectionGameInputProcessor as MapSelectionGameInputProcessorModule
export MapSelectionGameInputProcessorModule
import org/allbinary/game/input/MapSelectionGameInputProcessor as MapSelectionGameInputProcessorModule

type
    MapSelectionRunnable* = ref object of ABRunnable
        jouter*: MapSelectionGameInputProcessor
        inputProcessor*: MapSelectionGameInputProcessor

proc newMapSelectionRunnable*(jouter: MapSelectionGameInputProcessor, inputProcessor: MapSelectionGameInputProcessor): MapSelectionRunnable
proc initMapSelectionRunnable*(this: MapSelectionRunnable, jouter: MapSelectionGameInputProcessor, inputProcessor: MapSelectionGameInputProcessor)
method run*(this: MapSelectionRunnable)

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
import org/allbinary/game/input/MapSelectionGameInputProcessor as MapSelectionGameInputProcessorOuterModule


# Java field initializers run after the base initializer
proc initFieldsMapSelectionRunnable(this: MapSelectionRunnable) =
    
    discard

proc initMapSelectionRunnable*(this: MapSelectionRunnable, jouter: MapSelectionGameInputProcessor, inputProcessor: MapSelectionGameInputProcessor) =
        this.jouter = jouter
        initABRunnable(this)
        this.initFieldsMapSelectionRunnable()
        this.inputProcessor = inputProcessor

proc newMapSelectionRunnable*(jouter: MapSelectionGameInputProcessor, inputProcessor: MapSelectionGameInputProcessor): MapSelectionRunnable =
    result = jnewNamed(MapSelectionRunnable(), "org.allbinary.game.input.MapSelectionRunnable")
    initMapSelectionRunnable(result, jouter, inputProcessor)

method run*(this: MapSelectionRunnable) =
        try:
            this.setRunning(true)
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance())
            let track: int32 = this.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex() +% 1
            let wave: int32 = this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack(track)
            this.inputProcessor.gameCanvas.getLayerManager().getGameInfo().setCurrentLevel(wave)
            this.inputProcessor.gameCanvas.buildGameInit(false)
            GameKeyEventHandler.getInstance().removeListener(this.inputProcessor.getPlayerGameInput())
            this.setRunning(false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.setRunning(false)
            let logUtil: LogUtil = LogUtil.getInstance()
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

