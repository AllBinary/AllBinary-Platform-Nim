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
    HTMLEndProcessor* = ref object of Processor

proc newHTMLEndProcessor*(): HTMLEndProcessor
method process*(this: HTMLEndProcessor)
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/image/NotHTMLEndProcessor as NotHTMLEndProcessorModule
export NotHTMLEndProcessorModule


proc initHTMLEndProcessor*(this: HTMLEndProcessor) =
    initProcessor(this)

proc newHTMLEndProcessor*(): HTMLEndProcessor =
    result = HTMLEndProcessor()
    initHTMLEndProcessor(result)

method process*(this: HTMLEndProcessor) =
        let size: int32 = this.gdResources.currentLayoutRequiredTotal
        if size == 0:
            let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            progressCanvas.endIfPaintedSinceStart()
        elif this.totalLoaded > size div 12:
            let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            progressCanvas.endIfPaintedSinceStart()
            this.endProcessor = newNotHTMLEndProcessor()

when declared(newHTMLEndProcessorHook0):
    newHTMLEndProcessorHook0 = proc (): Processor = newHTMLEndProcessor()

