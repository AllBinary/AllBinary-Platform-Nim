#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule

type
    LazyProgressCanvas* = ref object of ProgressCanvas

proc newLazyProgressCanvas*(title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): LazyProgressCanvas
proc initLazyProgressCanvas*(this: LazyProgressCanvas, title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor)
method start*(this: LazyProgressCanvas)
method `end`*(this: LazyProgressCanvas)
method inGame*(this: LazyProgressCanvas)
method endFromInitialLazyLoadingComplete*(this: LazyProgressCanvas)
method endIfPaintedSinceStart*(this: LazyProgressCanvas)

import org/allbinary/canvas/Processor as ProcessorModule
export ProcessorModule
import org/allbinary/graphics/paint/NullPaintable as NullPaintableModule
export NullPaintableModule
import org/allbinary/image/ImageCacheFactory as ImageCacheFactoryModule
export ImageCacheFactoryModule


proc initLazyProgressCanvas*(this: LazyProgressCanvas, title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor) =
        initProgressCanvas(this, title, backgroundBasicColor, foregroundBasicColor)

proc newLazyProgressCanvas*(title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): LazyProgressCanvas =
    result = jnewNamed(LazyProgressCanvas(), "org.allbinary.graphics.canvas.transition.progress.LazyProgressCanvas")
    initLazyProgressCanvas(result, title, backgroundBasicColor, foregroundBasicColor)

method start*(this: LazyProgressCanvas) =
        jSuperStatement(procCall(ProgressCanvas(this).start()))
        this.hasPainted = false

method `end`*(this: LazyProgressCanvas) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME)
            this.endActual()
            this.paintable = this.GAUGE_PAINTABLE
            ImageCacheFactory.getInstance().runTask()
            ImageCacheFactory.getInstance().progressEnded()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME)

method inGame*(this: LazyProgressCanvas) =
        this.inGameProcessor = Processor.getInstance()

method endFromInitialLazyLoadingComplete*(this: LazyProgressCanvas) =
        jSuperStatement(procCall(ProgressCanvas(this).endFromInitialLazyLoadingComplete()))
        this.paintable = NullPaintable.getInstance()

method endIfPaintedSinceStart*(this: LazyProgressCanvas) =
        if this.paintable == this.GAUGE_PAINTABLE and this.hasPainted:
            this.endFromInitialLazyLoadingComplete()

when declared(newLazyProgressCanvasHook3):
    newLazyProgressCanvasHook3 = proc (title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): ProgressCanvas = newLazyProgressCanvas(title, backgroundBasicColor, foregroundBasicColor)

