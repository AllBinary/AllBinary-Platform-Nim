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
import org/allbinary/image/ImageCache as ImageCacheModule

type
    HTMLEndProcessor* = ref object of Processor
        jouter*: ImageCache

proc newHTMLEndProcessor*(jouter: ImageCache): HTMLEndProcessor
method process*(this: HTMLEndProcessor)

import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/image/NotHTMLEndProcessor as NotHTMLEndProcessorModule
export NotHTMLEndProcessorModule


proc initHTMLEndProcessor*(this: HTMLEndProcessor, jouter: ImageCache) =
    this.jouter = jouter
    initProcessor(this)

proc newHTMLEndProcessor*(jouter: ImageCache): HTMLEndProcessor =
    result = jnewNamed(HTMLEndProcessor(), "org.allbinary.image.HTMLEndProcessor")
    initHTMLEndProcessor(result, jouter)

method process*(this: HTMLEndProcessor) =
        let size: int32 = this.jouter.gdResources.currentLayoutRequiredTotal
        if size == 0:
            let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            progressCanvas.endIfPaintedSinceStart()
            discard
        elif this.jouter.totalLoaded > size div 12:
            let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            progressCanvas.endIfPaintedSinceStart()
            this.jouter.endProcessor = newNotHTMLEndProcessor(this.jouter)

