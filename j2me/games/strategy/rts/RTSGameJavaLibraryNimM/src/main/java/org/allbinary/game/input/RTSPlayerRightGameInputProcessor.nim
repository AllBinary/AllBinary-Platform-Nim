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
    RTSPlayerRightGameInputProcessor* = ref object of RTSPlayerGameInputProcessor

proc newRTSPlayerRightGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerRightGameInputProcessor
proc initRTSPlayerRightGameInputProcessor*(this: RTSPlayerRightGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput)
method processEvent*(this: RTSPlayerRightGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initRTSPlayerRightGameInputProcessor*(this: RTSPlayerRightGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput) =
        initRTSPlayerGameInputProcessor(this, rtsPlayerGameInput)

proc newRTSPlayerRightGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerRightGameInputProcessor =
    result = jnewNamed(RTSPlayerRightGameInputProcessor(), "org.allbinary.game.input.RTSPlayerRightGameInputProcessor")
    initRTSPlayerRightGameInputProcessor(result, rtsPlayerGameInput)

method processEvent*(this: RTSPlayerRightGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.rtsPlayerGameInput.right()

when declared(newRTSPlayerRightGameInputProcessorHook1):
    newRTSPlayerRightGameInputProcessorHook1 = proc (rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerGameInputProcessor = newRTSPlayerRightGameInputProcessor(rtsPlayerGameInput)

