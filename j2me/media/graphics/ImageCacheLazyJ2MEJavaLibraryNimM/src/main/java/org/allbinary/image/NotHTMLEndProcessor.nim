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
    NotHTMLEndProcessor* = ref object of Processor

proc newNotHTMLEndProcessor*(): NotHTMLEndProcessor
method process*(this: NotHTMLEndProcessor)
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule


proc initNotHTMLEndProcessor*(this: NotHTMLEndProcessor) =
    initProcessor(this)

proc newNotHTMLEndProcessor*(): NotHTMLEndProcessor =
    result = NotHTMLEndProcessor()
    initNotHTMLEndProcessor(result)

method process*(this: NotHTMLEndProcessor) =
        let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.endIfPaintedSinceStart()

when declared(newNotHTMLEndProcessorHook0):
    newNotHTMLEndProcessorHook0 = proc (): Processor = newNotHTMLEndProcessor()

