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
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/racetrack/MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface as MultiLevelRaceTrackGeographicMapInterfaceFactoryInterfaceModule
export MultiLevelRaceTrackGeographicMapInterfaceFactoryInterfaceModule
import org/allbinary/thread/ABRunnable as ABRunnableModule
export ABRunnableModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/game/input/MapSelectionRunnable as MapSelectionRunnableModule
export MapSelectionRunnableModule
import org/allbinary/game/input/GameInputProcessorInterface as GameInputProcessorInterfaceModule
export GameInputProcessorInterfaceModule
import org/allbinary/game/input/PlayerGameInputCompositeInterface as PlayerGameInputCompositeInterfaceModule
export PlayerGameInputCompositeInterfaceModule
import org/allbinary/game/input/PlayerGameInput as PlayerGameInputModule
export PlayerGameInputModule

type
    MapSelectionGameInputProcessor* = ref object of Processor
        logUtil*: LogUtil
        gameCanvas*: AllBinaryGameCanvas
        raceTrackGeographicMapInterfaceFactoryInterface*: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
        preGameSelectorPaintable*: PreGameSelectorPaintable
        inputTimeHelper*: TimeDelayHelper
        playerGameInput*: PlayerGameInput
        lockedIndex*: int32
        abRunnable*: ABRunnable

converter jAsGameInputProcessorInterface*(value: MapSelectionGameInputProcessor): GameInputProcessorInterface = cast[GameInputProcessorInterface](value)
converter jAsPlayerGameInputCompositeInterface*(value: MapSelectionGameInputProcessor): PlayerGameInputCompositeInterface = cast[PlayerGameInputCompositeInterface](value)
converter jAsGameInputInterface*(value: MapSelectionGameInputProcessor): GameInputInterface = cast[GameInputInterface](value)
converter jAsNamedInterface*(value: MapSelectionGameInputProcessor): NamedInterface = cast[NamedInterface](value)
proc newMapSelectionGameInputProcessor*(gameCanvas: AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable: PreGameSelectorPaintable, lockedIndex: int32): MapSelectionGameInputProcessor
proc initMapSelectionGameInputProcessor*(this: MapSelectionGameInputProcessor, gameCanvas: AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable: PreGameSelectorPaintable, lockedIndex: int32)
method process*(this: MapSelectionGameInputProcessor)
method onInput*(this: MapSelectionGameInputProcessor, list: BasicArrayList)
method processInput*(this: MapSelectionGameInputProcessor, layerManager: AllBinaryLayerManager)
method initInputProcessors*(this: MapSelectionGameInputProcessor)
method getName*(this: MapSelectionGameInputProcessor): string {.discardable.}
method getPlayerGameInput*(this: MapSelectionGameInputProcessor): PlayerGameInput {.discardable.}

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
proc initFieldsMapSelectionGameInputProcessor(this: MapSelectionGameInputProcessor) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    this.inputTimeHelper = newTimeDelayHelper(650)
    
    
    this.abRunnable = newMapSelectionRunnable(this, this)
    discard

proc initMapSelectionGameInputProcessor*(this: MapSelectionGameInputProcessor, gameCanvas: AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable: PreGameSelectorPaintable, lockedIndex: int32) =
        initProcessor(this)
        this.initFieldsMapSelectionGameInputProcessor()
        this.gameCanvas = gameCanvas
        this.raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface
        this.preGameSelectorPaintable = mapSelectorPaintable
        this.playerGameInput = newGameInputProcessorComposite("Map Selection", this)
        this.lockedIndex = lockedIndex

proc newMapSelectionGameInputProcessor*(gameCanvas: AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable: PreGameSelectorPaintable, lockedIndex: int32): MapSelectionGameInputProcessor =
    result = jnewNamed(MapSelectionGameInputProcessor(), "org.allbinary.game.input.MapSelectionGameInputProcessor")
    initMapSelectionGameInputProcessor(result, gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex)

method process*(this: MapSelectionGameInputProcessor) =
        this.getPlayerGameInput().update()

method onInput*(this: MapSelectionGameInputProcessor, list: BasicArrayList) =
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
                        this.preGameSelectorPaintable.getPreGameSelectionForm().processInputKey(key)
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

method processInput*(this: MapSelectionGameInputProcessor, layerManager: AllBinaryLayerManager) =
        discard

method initInputProcessors*(this: MapSelectionGameInputProcessor) =
        discard

method getName*(this: MapSelectionGameInputProcessor): string {.discardable.} =
        return this.toString()

method getPlayerGameInput*(this: MapSelectionGameInputProcessor): PlayerGameInput {.discardable.} =
        return this.playerGameInput

when declared(newMapSelectionGameInputProcessorHook4):
    newMapSelectionGameInputProcessorHook4 = proc (gameCanvas: AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface: MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable: PreGameSelectorPaintable, lockedIndex: int32): Processor = newMapSelectionGameInputProcessor(gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex)

