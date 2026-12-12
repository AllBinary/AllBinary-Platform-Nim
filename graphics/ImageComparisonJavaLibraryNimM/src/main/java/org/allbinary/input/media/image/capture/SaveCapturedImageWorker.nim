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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/input/media/image/capture/CapturedImageWorkerResultsListener as CapturedImageWorkerResultsListenerModule
export CapturedImageWorkerResultsListenerModule
import org/allbinary/input/media/image/capture/CapturedImageWorkerResultsEvent as CapturedImageWorkerResultsEventModule
export CapturedImageWorkerResultsEventModule

type
    SaveCapturedImageWorker* = ref object of BasicEventHandler
        logUtilOfSaveCapturedImageWorker*: LogUtil
        commonStringsOfSaveCapturedImageWorker*: CommonStrings
        running*: bool
        capturedImageWorkerResultsEventVector*: BasicArrayList

converter jAsCapturedImageWorkerResultsListener*(value: SaveCapturedImageWorker): CapturedImageWorkerResultsListener = cast[CapturedImageWorkerResultsListener](value)
converter jAsBasicEventListenerInterface*(value: SaveCapturedImageWorker): BasicEventListenerInterface = cast[BasicEventListenerInterface](value)
converter jAsEventListenerInterface*(value: SaveCapturedImageWorker): EventListenerInterface = cast[EventListenerInterface](value)
proc newSaveCapturedImageWorker*(): SaveCapturedImageWorker
proc initSaveCapturedImageWorker*(this: SaveCapturedImageWorker)
method isRunning*(this: SaveCapturedImageWorker): bool {.base, discardable.}
method setRunning*(this: SaveCapturedImageWorker, running: bool) {.base.}
method onCaptureEvent*(this: SaveCapturedImageWorker, capturedImageEvent: CapturedImageWorkerResultsEvent) {.base.}
method onEvent*(this: SaveCapturedImageWorker, allBinaryEventObject: AllBinaryEventObject) {.base.}
method run*(this: SaveCapturedImageWorker)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/input/media/image/capture/CapturedImageInputOutput as CapturedImageInputOutputModule
export CapturedImageInputOutputModule


# Java field initializers run after the base initializer
proc initFieldsSaveCapturedImageWorker(this: SaveCapturedImageWorker) =
    this.logUtilOfSaveCapturedImageWorker = LogUtil.getInstance()
    this.commonStringsOfSaveCapturedImageWorker = CommonStrings.getInstance()
    this.running = false
    this.capturedImageWorkerResultsEventVector = newBasicArrayListD()
    discard

proc initSaveCapturedImageWorker*(this: SaveCapturedImageWorker) =
        initBasicEventHandler(this)
        this.initFieldsSaveCapturedImageWorker()
        discard

proc newSaveCapturedImageWorker*(): SaveCapturedImageWorker =
    result = jnewNamed(SaveCapturedImageWorker(), "org.allbinary.input.media.image.capture.SaveCapturedImageWorker")
    initSaveCapturedImageWorker(result)

method isRunning*(this: SaveCapturedImageWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: SaveCapturedImageWorker, running: bool) {.base.} =
        this.running = running

method onCaptureEvent*(this: SaveCapturedImageWorker, capturedImageEvent: CapturedImageWorkerResultsEvent) {.base.} =
        this.capturedImageWorkerResultsEventVector.add(capturedImageEvent)
        this.run()

method onEvent*(this: SaveCapturedImageWorker, allBinaryEventObject: AllBinaryEventObject) {.base.} =
        this.onCaptureEvent(CapturedImageWorkerResultsEvent(JObject(allBinaryEventObject)))

method run*(this: SaveCapturedImageWorker) =
        try:
            this.logUtilOfSaveCapturedImageWorker.putF(this.commonStringsOfSaveCapturedImageWorker.START, this, this.commonStringsOfSaveCapturedImageWorker.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            var capturedImageWorkerResultsEvent: CapturedImageWorkerResultsEvent = (CapturedImageWorkerResultsEvent(JObject(this.capturedImageWorkerResultsEventVector.get(0))))
            var screenBufferedImage: BufferedImage = capturedImageWorkerResultsEvent.getBufferedImage()
            newCapturedImageInputOutput().save(screenBufferedImage, capturedImageWorkerResultsEvent.getFrame())
            this.capturedImageWorkerResultsEventVector.remove(capturedImageWorkerResultsEvent)
            this.logUtilOfSaveCapturedImageWorker.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStringsOfSaveCapturedImageWorker.RUN)
            this.setRunning(false)
            this.logUtilOfSaveCapturedImageWorker.putF(this.commonStringsOfSaveCapturedImageWorker.END, this, this.commonStringsOfSaveCapturedImageWorker.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfSaveCapturedImageWorker.put(this.commonStringsOfSaveCapturedImageWorker.EXCEPTION, this, this.commonStringsOfSaveCapturedImageWorker.RUN, e)

when declared(newSaveCapturedImageWorkerHook0):
    newSaveCapturedImageWorkerHook0 = proc (): BasicEventHandler = newSaveCapturedImageWorker()

