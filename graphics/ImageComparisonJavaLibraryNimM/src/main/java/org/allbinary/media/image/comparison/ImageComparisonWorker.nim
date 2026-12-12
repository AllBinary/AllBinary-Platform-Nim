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
# package org.allbinary.media.image.comparison

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/media/image/capture/CapturedImageWorkerResultsEvent as CapturedImageWorkerResultsEventModule
export CapturedImageWorkerResultsEventModule
import org/allbinary/input/media/image/capture/CapturedImageWorkerResultsListener as CapturedImageWorkerResultsListenerModule
export CapturedImageWorkerResultsListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface as ImageComparatorConstraintsInterfaceModule
export ImageComparatorConstraintsInterfaceModule
import org/allbinary/media/image/comparison/ImageComparator as ImageComparatorModule
export ImageComparatorModule

type
    ImageComparisonWorker* = ref object of BasicEventHandler
        logUtilOfImageComparisonWorker*: LogUtil
        commonStringsOfImageComparisonWorker*: CommonStrings
        bufferedImageVector*: BasicArrayList
        imageComparatorConstraintsInterface*: ImageComparatorConstraintsInterface
        imageComparator*: ImageComparator
        running*: bool
        index2*: int32

converter jAsCapturedImageWorkerResultsListener*(value: ImageComparisonWorker): CapturedImageWorkerResultsListener = cast[CapturedImageWorkerResultsListener](value)
converter jAsBasicEventListenerInterface*(value: ImageComparisonWorker): BasicEventListenerInterface = cast[BasicEventListenerInterface](value)
converter jAsEventListenerInterface*(value: ImageComparisonWorker): EventListenerInterface = cast[EventListenerInterface](value)
proc newImageComparisonWorker*(imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): ImageComparisonWorker
proc initImageComparisonWorker*(this: ImageComparisonWorker, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface)
method isRunning*(this: ImageComparisonWorker): bool {.base, discardable.}
method setRunning*(this: ImageComparisonWorker, running: bool) {.base.}
method onCaptureEvent*(this: ImageComparisonWorker, capturedImageWorkerResultsEvent: CapturedImageWorkerResultsEvent) {.base.}
method onEvent*(this: ImageComparisonWorker, allBinaryEventObject: AllBinaryEventObject) {.base.}
method run*(this: ImageComparisonWorker)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule
import org/allbinary/media/image/comparison/ImageComparisonResultFrameCacheable as ImageComparisonResultFrameCacheableModule
export ImageComparisonResultFrameCacheableModule
import org/allbinary/media/image/comparison/ImageComparisonResultCacheSingleton as ImageComparisonResultCacheSingletonModule
export ImageComparisonResultCacheSingletonModule
import org/allbinary/media/image/comparison/ImageComparisonResultsEvent as ImageComparisonResultsEventModule
export ImageComparisonResultsEventModule


# Java field initializers run after the base initializer
proc initFieldsImageComparisonWorker(this: ImageComparisonWorker) =
    this.logUtilOfImageComparisonWorker = LogUtil.getInstance()
    this.commonStringsOfImageComparisonWorker = CommonStrings.getInstance()
    this.bufferedImageVector = newBasicArrayListD()
    
    
    this.running = false
    this.index2 = 0
    discard

proc initImageComparisonWorker*(this: ImageComparisonWorker, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface) =
        initBasicEventHandler(this)
        this.initFieldsImageComparisonWorker()
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface
        this.imageComparator = newImageComparator(imageComparatorConstraintsInterface)

proc newImageComparisonWorker*(imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): ImageComparisonWorker =
    result = jnewNamed(ImageComparisonWorker(), "org.allbinary.media.image.comparison.ImageComparisonWorker")
    initImageComparisonWorker(result, imageComparatorConstraintsInterface)

method isRunning*(this: ImageComparisonWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: ImageComparisonWorker, running: bool) {.base.} =
        this.running = running

method onCaptureEvent*(this: ImageComparisonWorker, capturedImageWorkerResultsEvent: CapturedImageWorkerResultsEvent) {.base.} =
        this.bufferedImageVector.add(capturedImageWorkerResultsEvent)
        if this.bufferedImageVector.size() > 1:
            this.run()

method onEvent*(this: ImageComparisonWorker, allBinaryEventObject: AllBinaryEventObject) {.base.} =
        this.onCaptureEvent(CapturedImageWorkerResultsEvent(JObject(allBinaryEventObject)))

method run*(this: ImageComparisonWorker) =
        try:
            this.logUtilOfImageComparisonWorker.putF(this.commonStringsOfImageComparisonWorker.START, this, this.commonStringsOfImageComparisonWorker.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            if this.imageComparatorConstraintsInterface.isFrameAllowed(this.index2):
                let capturedImageWorkerResultsEvent: JArray[CapturedImageWorkerResultsEvent] = newJArray[CapturedImageWorkerResultsEvent](2, default(CapturedImageWorkerResultsEvent))
                capturedImageWorkerResultsEvent[0] = CapturedImageWorkerResultsEvent(JObject(this.bufferedImageVector.get(0)))
                capturedImageWorkerResultsEvent[1] = CapturedImageWorkerResultsEvent(JObject(this.bufferedImageVector.get(1)))
                if this.imageComparatorConstraintsInterface.isImageValid(capturedImageWorkerResultsEvent[0].getBufferedImage()) and this.imageComparatorConstraintsInterface.isImageValid(capturedImageWorkerResultsEvent[1].getBufferedImage()):
                    let imageComparisonResult: ImageComparisonResult = this.imageComparator.compare(capturedImageWorkerResultsEvent[0].getBufferedImage(), capturedImageWorkerResultsEvent[1].getBufferedImage(), capturedImageWorkerResultsEvent[0].getFrame(), capturedImageWorkerResultsEvent[1].getFrame(), 0)
                    let frame: int64 = jUnboxLong(capturedImageWorkerResultsEvent[1].getFrame())
                    let imageComparisonResultFrameCacheable: ImageComparisonResultFrameCacheable = newImageComparisonResultFrameCacheable(imageComparisonResult, frame)
                    ImageComparisonResultCacheSingleton.getInstance().add(imageComparisonResultFrameCacheable)
                    this.fireEvent(newImageComparisonResultsEvent(this, imageComparisonResult))
                    this.logUtilOfImageComparisonWorker.putF(newStringMaker().append("Image Comparison Result: ").append(imageComparisonResult.toString()).append(" for frame: ").appendlong(frame).toString(), this, this.commonStringsOfImageComparisonWorker.RUN)
                    discard
                else:
                    this.logUtilOfImageComparisonWorker.putF("An Image Was Not Valid: Image Worker Event Processing terminated", this, this.commonStringsOfImageComparisonWorker.RUN)
            this.bufferedImageVector.remove(0)
            this.index2 = this.index2 +% 1
            let message: string = newStringMaker().append("Frame: ").appendint(this.index2).append(CommonLabels.getInstance().ELAPSED).appendlong(timeHelper.getElapsedTNT()).toString()
            this.logUtilOfImageComparisonWorker.putF(message, this, this.commonStringsOfImageComparisonWorker.RUN)
            this.setRunning(false)
            this.logUtilOfImageComparisonWorker.putF(this.commonStringsOfImageComparisonWorker.END, this, this.commonStringsOfImageComparisonWorker.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfImageComparisonWorker.put(this.commonStringsOfImageComparisonWorker.EXCEPTION, this, this.commonStringsOfImageComparisonWorker.RUN, e)

when declared(newImageComparisonWorkerHook1):
    newImageComparisonWorkerHook1 = proc (imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): BasicEventHandler = newImageComparisonWorker(imageComparatorConstraintsInterface)

