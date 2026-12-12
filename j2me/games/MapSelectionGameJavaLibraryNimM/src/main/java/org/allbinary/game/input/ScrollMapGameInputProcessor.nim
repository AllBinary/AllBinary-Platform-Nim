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
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule
import org/allbinary/game/input/ScrollMapPlayerGameInput as ScrollMapPlayerGameInputModule
export ScrollMapPlayerGameInputModule

type
    ScrollMapGameInputProcessor* = ref object of GameInputProcessor
        scrollMapPlayerGameInput*: ScrollMapPlayerGameInput

proc newScrollMapGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapGameInputProcessor
proc initScrollMapGameInputProcessor*(this: ScrollMapGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput)



# Java field initializers run after the base initializer
proc initFieldsScrollMapGameInputProcessor(this: ScrollMapGameInputProcessor) =
    
    discard

proc initScrollMapGameInputProcessor*(this: ScrollMapGameInputProcessor, scrollMapPlayerGameInput: ScrollMapPlayerGameInput) =
        initGameInputProcessor(this)
        this.initFieldsScrollMapGameInputProcessor()
        this.scrollMapPlayerGameInput = scrollMapPlayerGameInput

proc newScrollMapGameInputProcessor*(scrollMapPlayerGameInput: ScrollMapPlayerGameInput): ScrollMapGameInputProcessor =
    result = jnewNamed(ScrollMapGameInputProcessor(), "org.allbinary.game.input.ScrollMapGameInputProcessor")
    initScrollMapGameInputProcessor(result, scrollMapPlayerGameInput)

when declared(newScrollMapGameInputProcessorHook1):
    newScrollMapGameInputProcessorHook1 = proc (scrollMapPlayerGameInput: ScrollMapPlayerGameInput): GameInputProcessor = newScrollMapGameInputProcessor(scrollMapPlayerGameInput)

