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
# package org.allbinary.input.media.image.capture

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ProcessingFrameIndexFactory* = ref object of JObject

proc newProcessingFrameIndexFactory*(): ProcessingFrameIndexFactory
proc initProcessingFrameIndexFactory*(this: ProcessingFrameIndexFactory)
proc next*(t: typedesc[ProcessingFrameIndexFactory]): int64 {.discardable.}

var ProcessingFrameIndexFactory_currentFrameValue: int64
var ProcessingFrameIndexFactory_currentFrameSet = false
var ProcessingFrameIndexFactory_currentFrameFailed = false
proc currentFrame*(t: typedesc[ProcessingFrameIndexFactory]): int64 =
    if not ProcessingFrameIndexFactory_currentFrameSet:
        ProcessingFrameIndexFactory_currentFrameSet = true
        try:
            ProcessingFrameIndexFactory_currentFrameValue = 0'i64
        except JException:
            ProcessingFrameIndexFactory_currentFrameFailed = true
            raise
    elif ProcessingFrameIndexFactory_currentFrameFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProcessingFrameIndexFactory")
    ProcessingFrameIndexFactory_currentFrameValue
proc `currentFrame=`*(t: typedesc[ProcessingFrameIndexFactory], value: int64) =
    ProcessingFrameIndexFactory_currentFrameSet = true
    ProcessingFrameIndexFactory_currentFrameValue = value



proc initProcessingFrameIndexFactory*(this: ProcessingFrameIndexFactory) =
        discard
        discard

proc newProcessingFrameIndexFactory*(): ProcessingFrameIndexFactory =
    result = jnewNamed(ProcessingFrameIndexFactory(), "org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory")
    initProcessingFrameIndexFactory(result)

proc next*(t: typedesc[ProcessingFrameIndexFactory]): int64 {.discardable.} =
        return jPostIncrement(ProcessingFrameIndexFactory.currentFrame)

when defined(jStaticCheck):
    proc jStaticCheckProcessingFrameIndexFactory() {.used.} =
        discard ProcessingFrameIndexFactory.next()


