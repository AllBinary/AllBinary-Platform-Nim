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
# package org.allbinary.thread

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule
import org/allbinary/thread/ABRunnable as ABRunnableModule
export ABRunnableModule
import org/allbinary/thread/ConcurrentImageLoadingProcessor as ConcurrentImageLoadingProcessorModule

type
    ImageCacheRunnable* = ref object of ABRunnable
        jouter*: ConcurrentImageLoadingProcessor
        imageCache*: ImageCache

proc newImageCacheRunnable*(jouter: ConcurrentImageLoadingProcessor, imageCache: ImageCache): ImageCacheRunnable
proc initImageCacheRunnable*(this: ImageCacheRunnable, jouter: ConcurrentImageLoadingProcessor, imageCache: ImageCache)
method run*(this: ImageCacheRunnable)

import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsImageCacheRunnable(this: ImageCacheRunnable) =
    
    discard

proc initImageCacheRunnable*(this: ImageCacheRunnable, jouter: ConcurrentImageLoadingProcessor, imageCache: ImageCache) =
        this.jouter = jouter
        initABRunnable(this)
        this.initFieldsImageCacheRunnable()
        this.imageCache = imageCache

proc newImageCacheRunnable*(jouter: ConcurrentImageLoadingProcessor, imageCache: ImageCache): ImageCacheRunnable =
    result = jnewNamed(ImageCacheRunnable(), "org.allbinary.thread.ImageCacheRunnable")
    initImageCacheRunnable(result, jouter, imageCache)

method run*(this: ImageCacheRunnable) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            this.setRunning(true)
            this.imageCache.waitForLoadNow()
            this.imageCache.loadImages()
            this.imageCache.loadRemainingAnimations()
            this.setRunning(false)
            let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            if (not progressCanvas.inProgress):
                progressCanvas.endFromInitialLazyLoadingComplete()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.setRunning(false)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

