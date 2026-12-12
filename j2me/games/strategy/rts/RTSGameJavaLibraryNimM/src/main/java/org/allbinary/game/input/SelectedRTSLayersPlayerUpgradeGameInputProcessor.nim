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
    SelectedRTSLayersPlayerUpgradeGameInputProcessor* = ref object of SelectedRTSLayersPlayerGameInputProcessor

proc newSelectedRTSLayersPlayerUpgradeGameInputProcessor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerUpgradeGameInputProcessor
proc initSelectedRTSLayersPlayerUpgradeGameInputProcessor*(this: SelectedRTSLayersPlayerUpgradeGameInputProcessor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput)
method processEvent*(this: SelectedRTSLayersPlayerUpgradeGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initSelectedRTSLayersPlayerUpgradeGameInputProcessor*(this: SelectedRTSLayersPlayerUpgradeGameInputProcessor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput) =
        initSelectedRTSLayersPlayerGameInputProcessor(this, selectedRTSLayersPlayerGameInput)

proc newSelectedRTSLayersPlayerUpgradeGameInputProcessor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerUpgradeGameInputProcessor =
    result = jnewNamed(SelectedRTSLayersPlayerUpgradeGameInputProcessor(), "org.allbinary.game.input.SelectedRTSLayersPlayerUpgradeGameInputProcessor")
    initSelectedRTSLayersPlayerUpgradeGameInputProcessor(result, selectedRTSLayersPlayerGameInput)

method processEvent*(this: SelectedRTSLayersPlayerUpgradeGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.selectedRTSLayersPlayerGameInput.upgrade()

when declared(newSelectedRTSLayersPlayerUpgradeGameInputProcessorHook1):
    newSelectedRTSLayersPlayerUpgradeGameInputProcessorHook1 = proc (selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectedRTSLayersPlayerGameInputProcessor = newSelectedRTSLayersPlayerUpgradeGameInputProcessor(selectedRTSLayersPlayerGameInput)

