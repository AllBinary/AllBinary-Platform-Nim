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
import org/allbinary/game/input/SelectedRTSLayersPlayerGameInput as SelectedRTSLayersPlayerGameInputModule
export SelectedRTSLayersPlayerGameInputModule

type
    SelectedRTSLayersPlayerGameInputProcessor* = ref object of GameInputProcessor
        selectedRTSLayersPlayerGameInput*: SelectedRTSLayersPlayerGameInput

proc newSelectedRTSLayersPlayerGameInputProcessor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerGameInputProcessor
proc initSelectedRTSLayersPlayerGameInputProcessor*(this: SelectedRTSLayersPlayerGameInputProcessor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput)



# Java field initializers run after the base initializer
proc initFieldsSelectedRTSLayersPlayerGameInputProcessor(this: SelectedRTSLayersPlayerGameInputProcessor) =
    
    discard

proc initSelectedRTSLayersPlayerGameInputProcessor*(this: SelectedRTSLayersPlayerGameInputProcessor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput) =
        initGameInputProcessor(this)
        this.initFieldsSelectedRTSLayersPlayerGameInputProcessor()
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput

proc newSelectedRTSLayersPlayerGameInputProcessor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerGameInputProcessor =
    result = jnewNamed(SelectedRTSLayersPlayerGameInputProcessor(), "org.allbinary.game.input.SelectedRTSLayersPlayerGameInputProcessor")
    initSelectedRTSLayersPlayerGameInputProcessor(result, selectedRTSLayersPlayerGameInput)

when declared(newSelectedRTSLayersPlayerGameInputProcessorHook1):
    newSelectedRTSLayersPlayerGameInputProcessorHook1 = proc (selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): GameInputProcessor = newSelectedRTSLayersPlayerGameInputProcessor(selectedRTSLayersPlayerGameInput)

