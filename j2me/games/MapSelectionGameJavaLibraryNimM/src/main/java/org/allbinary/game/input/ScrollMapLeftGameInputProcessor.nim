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
import org/allbinary/game/input/event/GameKeyEvent as GameKeyEventModule
export GameKeyEventModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/game/input/ScrollMapGameInputProcessor as ScrollMapGameInputProcessorModule
export ScrollMapGameInputProcessorModule
import org/allbinary/game/input/ScrollMapPlayerGameInput as ScrollMapPlayerGameInputModule
export ScrollMapPlayerGameInputModule

type
    ScrollMapLeftGameInputProcessor* = ref object of ScrollMapGameInputProcessor

proc newScrollMapLeftGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapLeftGameInputProcessor
proc initScrollMapLeftGameInputProcessor*(this: ScrollMapLeftGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput)
method processEvent*(this: ScrollMapLeftGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initScrollMapLeftGameInputProcessor*(this: ScrollMapLeftGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput) =
        initScrollMapGameInputProcessor(this, scrollMapPlayerGameInput)

proc newScrollMapLeftGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapLeftGameInputProcessor =
    result = jnewNamed(ScrollMapLeftGameInputProcessor(), "org.allbinary.game.input.ScrollMapLeftGameInputProcessor")
    initScrollMapLeftGameInputProcessor(result, scrollMapPlayerGameInput)

method processEvent*(this: ScrollMapLeftGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.scrollMapPlayerGameInput.left()

when declared(newScrollMapLeftGameInputProcessorHook1):
    newScrollMapLeftGameInputProcessorHook1 = proc (scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapGameInputProcessor = newScrollMapLeftGameInputProcessor(scrollMapPlayerGameInput)

