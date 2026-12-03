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
    NotHTMLProcessor* = ref object of Processor

proc newNotHTMLProcessor*(): NotHTMLProcessor
method process*(this: NotHTMLProcessor)


proc initNotHTMLProcessor*(this: NotHTMLProcessor) =
    initProcessor(this)

proc newNotHTMLProcessor*(): NotHTMLProcessor =
    result = NotHTMLProcessor()
    initNotHTMLProcessor(result)

method process*(this: NotHTMLProcessor) =
        this.concurrentImageLoadingProcessor.runTask()

when declared(newNotHTMLProcessorHook0):
    newNotHTMLProcessorHook0 = proc (): Processor = newNotHTMLProcessor()

