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
    RTSPlayerLeftGameInputProcessor* = ref object of RTSPlayerGameInputProcessor

proc newRTSPlayerLeftGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerLeftGameInputProcessor
proc initRTSPlayerLeftGameInputProcessor*(this: RTSPlayerLeftGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput)
method processEvent*(this: RTSPlayerLeftGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initRTSPlayerLeftGameInputProcessor*(this: RTSPlayerLeftGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput) =
        initRTSPlayerGameInputProcessor(this, rtsPlayerGameInput)

proc newRTSPlayerLeftGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerLeftGameInputProcessor =
    result = jnewNamed(RTSPlayerLeftGameInputProcessor(), "org.allbinary.game.input.RTSPlayerLeftGameInputProcessor")
    initRTSPlayerLeftGameInputProcessor(result, rtsPlayerGameInput)

method processEvent*(this: RTSPlayerLeftGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.rtsPlayerGameInput.left()

when declared(newRTSPlayerLeftGameInputProcessorHook1):
    newRTSPlayerLeftGameInputProcessorHook1 = proc (rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerGameInputProcessor = newRTSPlayerLeftGameInputProcessor(rtsPlayerGameInput)

