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
    NotHTMLEndProcessor* = ref object of Processor
        jouter*: ImageCache

proc newNotHTMLEndProcessor*(jouter: ImageCache): NotHTMLEndProcessor
method process*(this: NotHTMLEndProcessor)

import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule


proc initNotHTMLEndProcessor*(this: NotHTMLEndProcessor, jouter: ImageCache) =
    this.jouter = jouter
    initProcessor(this)

proc newNotHTMLEndProcessor*(jouter: ImageCache): NotHTMLEndProcessor =
    result = jnewNamed(NotHTMLEndProcessor(), "org.allbinary.image.NotHTMLEndProcessor")
    initNotHTMLEndProcessor(result, jouter)

method process*(this: NotHTMLEndProcessor) =
        let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.endIfPaintedSinceStart()

