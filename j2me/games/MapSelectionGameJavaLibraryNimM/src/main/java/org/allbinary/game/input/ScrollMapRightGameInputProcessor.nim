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
    ScrollMapRightGameInputProcessor* = ref object of ScrollMapGameInputProcessor

proc newScrollMapRightGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapRightGameInputProcessor
proc initScrollMapRightGameInputProcessor*(this: ScrollMapRightGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput)
method processEvent*(this: ScrollMapRightGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



proc initScrollMapRightGameInputProcessor*(this: ScrollMapRightGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput) =
        initScrollMapGameInputProcessor(this, scrollMapPlayerGameInput)

proc newScrollMapRightGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapRightGameInputProcessor =
    result = jnewNamed(ScrollMapRightGameInputProcessor(), "org.allbinary.game.input.ScrollMapRightGameInputProcessor")
    initScrollMapRightGameInputProcessor(result, scrollMapPlayerGameInput)

method processEvent*(this: ScrollMapRightGameInputProcessor, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.scrollMapPlayerGameInput.right()

when declared(newScrollMapRightGameInputProcessorHook1):
    newScrollMapRightGameInputProcessorHook1 = proc (scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapGameInputProcessor = newScrollMapRightGameInputProcessor(scrollMapPlayerGameInput)

