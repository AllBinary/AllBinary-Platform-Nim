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
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule
import org/allbinary/game/input/RTSPlayerGameInput as RTSPlayerGameInputModule
export RTSPlayerGameInputModule

type
    RTSPlayerGameInputProcessor* = ref object of GameInputProcessor
        rtsPlayerGameInput*: RTSPlayerGameInput

proc newRTSPlayerGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerGameInputProcessor
proc initRTSPlayerGameInputProcessor*(this: RTSPlayerGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput)



# Java field initializers run after the base initializer
proc initFieldsRTSPlayerGameInputProcessor(this: RTSPlayerGameInputProcessor) =
    
    discard

proc initRTSPlayerGameInputProcessor*(this: RTSPlayerGameInputProcessor, rtsPlayerGameInput: RTSPlayerGameInput) =
        initGameInputProcessor(this)
        this.initFieldsRTSPlayerGameInputProcessor()
        this.rtsPlayerGameInput = rtsPlayerGameInput

proc newRTSPlayerGameInputProcessor*(rtsPlayerGameInput: RTSPlayerGameInput): RTSPlayerGameInputProcessor =
    result = jnewNamed(RTSPlayerGameInputProcessor(), "org.allbinary.game.input.RTSPlayerGameInputProcessor")
    initRTSPlayerGameInputProcessor(result, rtsPlayerGameInput)

when declared(newRTSPlayerGameInputProcessorHook1):
    newRTSPlayerGameInputProcessorHook1 = proc (rtsPlayerGameInput: RTSPlayerGameInput): GameInputProcessor = newRTSPlayerGameInputProcessor(rtsPlayerGameInput)

