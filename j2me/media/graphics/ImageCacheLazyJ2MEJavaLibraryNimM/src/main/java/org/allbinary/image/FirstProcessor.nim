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
# package org.allbinary.image

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/canvas/Processor as ProcessorModule
export ProcessorModule

type
    FirstProcessor* = ref object of Processor

proc newFirstProcessor*(): FirstProcessor
method process*(this: FirstProcessor)


proc initFirstProcessor*(this: FirstProcessor) =
    initProcessor(this)

proc newFirstProcessor*(): FirstProcessor =
    result = FirstProcessor()
    initFirstProcessor(result)

method process*(this: FirstProcessor) =
        this.firstProcess()

when declared(newFirstProcessorHook0):
    newFirstProcessorHook0 = proc (): Processor = newFirstProcessor()

