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
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/input/media/image/capture/CaptureWorkerInterface as CaptureWorkerInterfaceModule
export CaptureWorkerInterfaceModule
import org/allbinary/input/media/image/capture/ScreenScavangerRobot as ScreenScavangerRobotModule
export ScreenScavangerRobotModule

type
    ScreenCaptureImagesWorker* = ref object of BasicEventHandler
        logUtilOfScreenCaptureImagesWorker*: LogUtil
        commonStringsOfScreenCaptureImagesWorker*: CommonStrings
        running*: bool
        screenScavangerRobot*: ScreenScavangerRobot

converter jAsCaptureWorkerInterface*(value: ScreenCaptureImagesWorker): CaptureWorkerInterface = cast[CaptureWorkerInterface](value)
converter jAsRunnableInterface*(value: ScreenCaptureImagesWorker): RunnableInterface = cast[RunnableInterface](value)
converter jAsBasicEventHandlerInterface*(value: ScreenCaptureImagesWorker): BasicEventHandlerInterface = cast[BasicEventHandlerInterface](value)
proc newScreenCaptureImagesWorker*(): ScreenCaptureImagesWorker
proc initScreenCaptureImagesWorker*(this: ScreenCaptureImagesWorker)
method isRunning*(this: ScreenCaptureImagesWorker): bool {.base, discardable.}
method setRunning*(this: ScreenCaptureImagesWorker, running: bool) {.base.}
method setThread*(this: ScreenCaptureImagesWorker, thread: JThread) {.base.}
method run*(this: ScreenCaptureImagesWorker)

import org/allbinary/media/image/cache/BufferedImageFrameCacheable as BufferedImageFrameCacheableModule
export BufferedImageFrameCacheableModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/input/media/image/capture/ProcessingFrameIndexFactory as ProcessingFrameIndexFactoryModule
export ProcessingFrameIndexFactoryModule
import org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton as CapturedBufferedImagesCacheSingletonModule
export CapturedBufferedImagesCacheSingletonModule
import org/allbinary/input/media/image/capture/CapturedImageWorkerResultsEvent as CapturedImageWorkerResultsEventModule
export CapturedImageWorkerResultsEventModule

var ScreenCaptureImagesWorker_indexValue: int64
var ScreenCaptureImagesWorker_indexSet = false
proc index*(t: typedesc[ScreenCaptureImagesWorker]): int64 =
    if not ScreenCaptureImagesWorker_indexSet:
        ScreenCaptureImagesWorker_indexSet = true
    ScreenCaptureImagesWorker_indexValue
proc `index=`*(t: typedesc[ScreenCaptureImagesWorker], value: int64) =
    ScreenCaptureImagesWorker_indexSet = true
    ScreenCaptureImagesWorker_indexValue = value


# Java field initializers run after the base initializer
proc initFieldsScreenCaptureImagesWorker(this: ScreenCaptureImagesWorker) =
    this.logUtilOfScreenCaptureImagesWorker = LogUtil.getInstance()
    this.commonStringsOfScreenCaptureImagesWorker = CommonStrings.getInstance()
    this.running = false
    
    discard

proc initScreenCaptureImagesWorker*(this: ScreenCaptureImagesWorker) =
        initBasicEventHandler(this)
        this.initFieldsScreenCaptureImagesWorker()
        this.screenScavangerRobot = newScreenScavangerRobot()
        ScreenCaptureImagesWorker.index = ProcessingFrameIndexFactory.next()

proc newScreenCaptureImagesWorker*(): ScreenCaptureImagesWorker =
    result = jnewNamed(ScreenCaptureImagesWorker(), "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker")
    initScreenCaptureImagesWorker(result)

method isRunning*(this: ScreenCaptureImagesWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: ScreenCaptureImagesWorker, running: bool) {.base.} =
        this.running = running

method setThread*(this: ScreenCaptureImagesWorker, thread: JThread) {.base.} =
        discard

method run*(this: ScreenCaptureImagesWorker) =
        try:
            this.logUtilOfScreenCaptureImagesWorker.putF(this.commonStringsOfScreenCaptureImagesWorker.START, this, this.commonStringsOfScreenCaptureImagesWorker.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            while this.isRunning():
                timeHelper.setStartTimeTNT()
                var bufferedImage: BufferedImage = this.screenScavangerRobot.getScreenAsBufferedImages()[0]
                var frame: int64 = ScreenCaptureImagesWorker.index
                ScreenCaptureImagesWorker.index = ScreenCaptureImagesWorker.index +% 1
                CapturedBufferedImagesCacheSingleton.getInstance().add(newBufferedImageFrameCacheable(bufferedImage, frame))
                var capturedImageEvent: CapturedImageWorkerResultsEvent = newCapturedImageWorkerResultsEvent(this, frame, bufferedImage)
                this.fireEvent(capturedImageEvent)
                this.logUtilOfScreenCaptureImagesWorker.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStringsOfScreenCaptureImagesWorker.RUN)
                this.setRunning(false)
            this.logUtilOfScreenCaptureImagesWorker.putF(this.commonStringsOfScreenCaptureImagesWorker.END, this, this.commonStringsOfScreenCaptureImagesWorker.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfScreenCaptureImagesWorker.put(this.commonStringsOfScreenCaptureImagesWorker.EXCEPTION, this, this.commonStringsOfScreenCaptureImagesWorker.RUN, e)

when defined(jStaticCheck):
    proc jStaticCheckScreenCaptureImagesWorker() {.used.} =
        discard ScreenCaptureImagesWorker.index


when defined(jClinits):
    proc jclinitScreenCaptureImagesWorker*() =
        discard ScreenCaptureImagesWorker.index


when declared(newScreenCaptureImagesWorkerHook0):
    newScreenCaptureImagesWorkerHook0 = proc (): BasicEventHandler = newScreenCaptureImagesWorker()

