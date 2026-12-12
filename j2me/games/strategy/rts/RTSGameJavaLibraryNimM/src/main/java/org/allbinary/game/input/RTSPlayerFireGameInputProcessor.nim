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
import org/allbinary/game/input/event/GameKeyEvent as GameKeyEventModule
export GameKeyEventModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/game/input/RTSPlayerGameInputProcessor as RTSPlayerGameInputProcessorModule
export RTSPlayerGameInputProcessorModule
import org/allbinary/game/input/RTSPlayerGameInput as RTSPlayerGameInputModule
export RTSPlayerGameInputModule

type
    RTSPlayerFireGameInputProcessor* = ref object of RTSPlayerGameInputProcessor

proc newRTSPlayerFireGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerFireGameInputProcessor
proc initRTSPlayerFireGameInputProcessor*(this: RTSPlayerFireGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput)
method processEvent*(this: RTSPlayerFireGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initRTSPlayerFireGameInputProcessor*(this: RTSPlayerFireGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput) =
        initRTSPlayerGameInputProcessor(this, rtsPlayerGameInput)

proc newRTSPlayerFireGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerFireGameInputProcessor =
    result = jnewNamed(RTSPlayerFireGameInputProcessor(), "org.allbinary.game.input.RTSPlayerFireGameInputProcessor")
    initRTSPlayerFireGameInputProcessor(result, rtsPlayerGameInput)

method processEvent*(this: RTSPlayerFireGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.rtsPlayerGameInput.addForRemoval(gameKeyEvent)

when declared(newRTSPlayerFireGameInputProcessorHook1):
    newRTSPlayerFireGameInputProcessorHook1 = proc (rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerGameInputProcessor = newRTSPlayerFireGameInputProcessor(rtsPlayerGameInput)

