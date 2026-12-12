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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/thread/ImageCacheRunnable as ImageCacheRunnableModule
export ImageCacheRunnableModule
import org/allbinary/thread/BaseImageLoadingProcessor as BaseImageLoadingProcessorModule
export BaseImageLoadingProcessorModule
import org/allbinary/thread/ABRunnable as ABRunnableModule
export ABRunnableModule

type
    ConcurrentImageLoadingProcessor* = ref object of BaseImageLoadingProcessor
        logUtil*: LogUtil
        runnable*: ABRunnable

proc newConcurrentImageLoadingProcessor*(imageCache: ImageCache): ConcurrentImageLoadingProcessor
proc initConcurrentImageLoadingProcessor*(this: ConcurrentImageLoadingProcessor, imageCache: ImageCache)
method runTask*(this: ConcurrentImageLoadingProcessor)

import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/thread/ImageThreadPool as ImageThreadPoolModule
export ImageThreadPoolModule


# Java field initializers run after the base initializer
proc initFieldsConcurrentImageLoadingProcessor(this: ConcurrentImageLoadingProcessor) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initConcurrentImageLoadingProcessor*(this: ConcurrentImageLoadingProcessor, imageCache: ImageCache) =
        initBaseImageLoadingProcessor(this)
        this.initFieldsConcurrentImageLoadingProcessor()
        this.runnable = newImageCacheRunnable(this, imageCache)

proc newConcurrentImageLoadingProcessor*(imageCache: ImageCache): ConcurrentImageLoadingProcessor =
    result = jnewNamed(ConcurrentImageLoadingProcessor(), "org.allbinary.thread.ConcurrentImageLoadingProcessor")
    initConcurrentImageLoadingProcessor(result, imageCache)

method runTask*(this: ConcurrentImageLoadingProcessor) =
        if (not this.runnable.isRunning()):
            ImageThreadPool.getInstance().runTask(this.runnable)

when declared(newConcurrentImageLoadingProcessorHook1):
    newConcurrentImageLoadingProcessorHook1 = proc (imageCache: ImageCache): BaseImageLoadingProcessor = newConcurrentImageLoadingProcessor(imageCache)

