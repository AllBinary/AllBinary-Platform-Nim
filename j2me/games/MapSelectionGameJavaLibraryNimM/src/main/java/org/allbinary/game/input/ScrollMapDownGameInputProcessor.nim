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
    ScrollMapDownGameInputProcessor* = ref object of ScrollMapGameInputProcessor

proc newScrollMapDownGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapDownGameInputProcessor
proc initScrollMapDownGameInputProcessor*(this: ScrollMapDownGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput)
method processEvent*(this: ScrollMapDownGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initScrollMapDownGameInputProcessor*(this: ScrollMapDownGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput) =
        initScrollMapGameInputProcessor(this, scrollMapPlayerGameInput)

proc newScrollMapDownGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapDownGameInputProcessor =
    result = jnewNamed(ScrollMapDownGameInputProcessor(), "org.allbinary.game.input.ScrollMapDownGameInputProcessor")
    initScrollMapDownGameInputProcessor(result, scrollMapPlayerGameInput)

method processEvent*(this: ScrollMapDownGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.scrollMapPlayerGameInput.down()

when declared(newScrollMapDownGameInputProcessorHook1):
    newScrollMapDownGameInputProcessorHook1 = proc (scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapGameInputProcessor = newScrollMapDownGameInputProcessor(scrollMapPlayerGameInput)

