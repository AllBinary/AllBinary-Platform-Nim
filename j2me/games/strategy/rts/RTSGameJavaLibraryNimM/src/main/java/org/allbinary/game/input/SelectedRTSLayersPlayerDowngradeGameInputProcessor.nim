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
import org/allbinary/game/input/SelectedRTSLayersPlayerGameInputProcessor as SelectedRTSLayersPlayerGameInputProcessorModule
export SelectedRTSLayersPlayerGameInputProcessorModule
import org/allbinary/game/input/SelectedRTSLayersPlayerGameInput as SelectedRTSLayersPlayerGameInputModule
export SelectedRTSLayersPlayerGameInputModule

type
    SelectedRTSLayersPlayerDowngradeGameInputProcessor* = ref object of SelectedRTSLayersPlayerGameInputProcessor

proc newSelectedRTSLayersPlayerDowngradeGameInputProcessor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerDowngradeGameInputProcessor
proc initSelectedRTSLayersPlayerDowngradeGameInputProcessor*(this: SelectedRTSLayersPlayerDowngradeGameInputProcessor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput)
method processEvent*(this: SelectedRTSLayersPlayerDowngradeGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initSelectedRTSLayersPlayerDowngradeGameInputProcessor*(this: SelectedRTSLayersPlayerDowngradeGameInputProcessor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput) =
        initSelectedRTSLayersPlayerGameInputProcessor(this, selectedRTSLayersPlayerGameInput)

proc newSelectedRTSLayersPlayerDowngradeGameInputProcessor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerDowngradeGameInputProcessor =
    result = jnewNamed(SelectedRTSLayersPlayerDowngradeGameInputProcessor(), "org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor")
    initSelectedRTSLayersPlayerDowngradeGameInputProcessor(result, selectedRTSLayersPlayerGameInput)

method processEvent*(this: SelectedRTSLayersPlayerDowngradeGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.selectedRTSLayersPlayerGameInput.downgrade()

when declared(newSelectedRTSLayersPlayerDowngradeGameInputProcessorHook1):
    newSelectedRTSLayersPlayerDowngradeGameInputProcessorHook1 = proc (selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerGameInputProcessor = newSelectedRTSLayersPlayerDowngradeGameInputProcessor(selectedRTSLayersPlayerGameInput)

