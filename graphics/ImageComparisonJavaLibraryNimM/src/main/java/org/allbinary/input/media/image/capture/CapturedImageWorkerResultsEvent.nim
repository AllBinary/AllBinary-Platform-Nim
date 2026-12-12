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
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    CapturedImageWorkerResultsEvent* = ref object of AllBinaryEventObject
        frame*: int64
        bufferedImage*: BufferedImage

proc newCapturedImageWorkerResultsEvent*(anyType: JObject, frame: int64, bufferedImage: BufferedImage): CapturedImageWorkerResultsEvent
proc initCapturedImageWorkerResultsEvent*(this: CapturedImageWorkerResultsEvent, anyType: JObject, frame: int64, bufferedImage: BufferedImage)
method getBufferedImage*(this: CapturedImageWorkerResultsEvent): BufferedImage {.base, discardable.}
method setBufferedImage*(this: CapturedImageWorkerResultsEvent, bufferedImage: BufferedImage) {.base.}
method getFrame*(this: CapturedImageWorkerResultsEvent): int64 {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsCapturedImageWorkerResultsEvent(this: CapturedImageWorkerResultsEvent) =
    
    
    discard

proc initCapturedImageWorkerResultsEvent*(this: CapturedImageWorkerResultsEvent, anyType: JObject, frame: int64, bufferedImage: BufferedImage) =
        initAllBinaryEventObject(this, anyType)
        this.initFieldsCapturedImageWorkerResultsEvent()
        this.frame = frame
        this.setBufferedImage(bufferedImage)

proc newCapturedImageWorkerResultsEvent*(anyType: JObject, frame: int64, bufferedImage: BufferedImage): CapturedImageWorkerResultsEvent =
    result = jnewNamed(CapturedImageWorkerResultsEvent(), "org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent")
    initCapturedImageWorkerResultsEvent(result, anyType, frame, bufferedImage)

method getBufferedImage*(this: CapturedImageWorkerResultsEvent): BufferedImage {.base, discardable.} =
        return this.bufferedImage

method setBufferedImage*(this: CapturedImageWorkerResultsEvent, bufferedImage: BufferedImage) {.base.} =
        this.bufferedImage = bufferedImage

method getFrame*(this: CapturedImageWorkerResultsEvent): int64 {.base, discardable.} =
        return this.frame

when declared(newCapturedImageWorkerResultsEventHook3):
    newCapturedImageWorkerResultsEventHook3 = proc (anyType: JObject, frame: int64, bufferedImage: BufferedImage): AllBinaryEventObject = newCapturedImageWorkerResultsEvent(anyType, frame, bufferedImage)

