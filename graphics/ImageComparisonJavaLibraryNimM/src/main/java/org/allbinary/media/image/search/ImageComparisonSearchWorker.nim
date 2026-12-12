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
# package org.allbinary.media.image.search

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
import org/allbinary/media/image/comparison/ImageComparisonResultsEvent as ImageComparisonResultsEventModule
export ImageComparisonResultsEventModule
import org/allbinary/media/image/comparison/ImageComparisonResultsListener as ImageComparisonResultsListenerModule
export ImageComparisonResultsListenerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/search/ImageComparisonSearchConstraintsInterface as ImageComparisonSearchConstraintsInterfaceModule
export ImageComparisonSearchConstraintsInterfaceModule

type
    ImageComparisonSearchWorker* = ref object of BasicEventHandler
        logUtilOfImageComparisonSearchWorker*: LogUtil
        commonStringsOfImageComparisonSearchWorker*: CommonStrings
        imageComparisonInfoVector*: BasicArrayList
        index*: int64
        running*: bool
        imageSearchConstraintsInterface*: ImageComparisonSearchConstraintsInterface

converter jAsImageComparisonResultsListener*(value: ImageComparisonSearchWorker): ImageComparisonResultsListener = cast[ImageComparisonResultsListener](value)
converter jAsBasicEventListenerInterface*(value: ImageComparisonSearchWorker): BasicEventListenerInterface = cast[BasicEventListenerInterface](value)
converter jAsEventListenerInterface*(value: ImageComparisonSearchWorker): EventListenerInterface = cast[EventListenerInterface](value)
proc newImageComparisonSearchWorker*(imageSearchConstraintsInterface: ImageComparisonSearchConstraintsInterface): ImageComparisonSearchWorker
proc initImageComparisonSearchWorker*(this: ImageComparisonSearchWorker, imageSearchConstraintsInterface: ImageComparisonSearchConstraintsInterface)
method onImageComparisonResultsEvent*(this: ImageComparisonSearchWorker, imageComparisonResultsEvent: ImageComparisonResultsEvent) {.base.}
method onEvent*(this: ImageComparisonSearchWorker, allBinaryEventObject: AllBinaryEventObject) {.base.}
method isRunning*(this: ImageComparisonSearchWorker): bool {.base, discardable.}
method setRunning*(this: ImageComparisonSearchWorker, running: bool) {.base.}
method run*(this: ImageComparisonSearchWorker)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule


# Java field initializers run after the base initializer
proc initFieldsImageComparisonSearchWorker(this: ImageComparisonSearchWorker) =
    this.logUtilOfImageComparisonSearchWorker = LogUtil.getInstance()
    this.commonStringsOfImageComparisonSearchWorker = CommonStrings.getInstance()
    
    this.index = 0
    this.running = false
    
    discard

proc initImageComparisonSearchWorker*(this: ImageComparisonSearchWorker, imageSearchConstraintsInterface: ImageComparisonSearchConstraintsInterface) =
        initBasicEventHandler(this)
        this.initFieldsImageComparisonSearchWorker()
        this.imageComparisonInfoVector = newBasicArrayListD()
        this.imageSearchConstraintsInterface = imageSearchConstraintsInterface

proc newImageComparisonSearchWorker*(imageSearchConstraintsInterface: ImageComparisonSearchConstraintsInterface): ImageComparisonSearchWorker =
    result = jnewNamed(ImageComparisonSearchWorker(), "org.allbinary.media.image.search.ImageComparisonSearchWorker")
    initImageComparisonSearchWorker(result, imageSearchConstraintsInterface)

method onImageComparisonResultsEvent*(this: ImageComparisonSearchWorker, imageComparisonResultsEvent: ImageComparisonResultsEvent) {.base.} =
        this.imageComparisonInfoVector.add(imageComparisonResultsEvent.getImageComparisonResult())
        this.run()

method onEvent*(this: ImageComparisonSearchWorker, allBinaryEventObject: AllBinaryEventObject) {.base.} =
        this.onImageComparisonResultsEvent(ImageComparisonResultsEvent(JObject(allBinaryEventObject)))

method isRunning*(this: ImageComparisonSearchWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: ImageComparisonSearchWorker, running: bool) {.base.} =
        this.running = running

method run*(this: ImageComparisonSearchWorker) =
        try:
            this.logUtilOfImageComparisonSearchWorker.putF(this.commonStringsOfImageComparisonSearchWorker.START, this, this.commonStringsOfImageComparisonSearchWorker.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            var imageComparisonInfo: ImageComparisonResult = ImageComparisonResult(JObject(this.imageComparisonInfoVector.get(0)))
            this.logUtilOfImageComparisonSearchWorker.putF(imageComparisonInfo.toString(), this, this.commonStringsOfImageComparisonSearchWorker.RUN)
            var latestBufferedImage: BufferedImage = imageComparisonInfo.getBufferedImages()[1]
            this.imageComparisonInfoVector.remove(imageComparisonInfo)
            this.index = this.index +% 1
            this.logUtilOfImageComparisonSearchWorker.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStringsOfImageComparisonSearchWorker.RUN)
            this.setRunning(false)
            this.logUtilOfImageComparisonSearchWorker.putF(this.commonStringsOfImageComparisonSearchWorker.END, this, this.commonStringsOfImageComparisonSearchWorker.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfImageComparisonSearchWorker.put(this.commonStringsOfImageComparisonSearchWorker.EXCEPTION, this, this.commonStringsOfImageComparisonSearchWorker.RUN, e)

when declared(newImageComparisonSearchWorkerHook1):
    newImageComparisonSearchWorkerHook1 = proc (imageSearchConstraintsInterface: ImageComparisonSearchConstraintsInterface): BasicEventHandler = newImageComparisonSearchWorker(imageSearchConstraintsInterface)

