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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/comparison/ImageComparisonResultsListener as ImageComparisonResultsListenerModule
export ImageComparisonResultsListenerModule
import org/allbinary/media/image/comparison/ImageComparisonResultsEvent as ImageComparisonResultsEventModule
export ImageComparisonResultsEventModule

type
    SaveImageComparisonWorker* = ref object of ImageComparisonResultsListener
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        running*: bool
        imageComparisonInfoVector*: BasicArrayList

proc newSaveImageComparisonWorker*(): SaveImageComparisonWorker
proc initSaveImageComparisonWorker*(this: SaveImageComparisonWorker)
method onImageComparisonResultsEvent*(this: SaveImageComparisonWorker, imageComparisonResultsEvent: ImageComparisonResultsEvent)
method onEvent*(this: SaveImageComparisonWorker, allBinaryEventObject: AllBinaryEventObject)
method isRunning*(this: SaveImageComparisonWorker): bool {.base, discardable.}
method setRunning*(this: SaveImageComparisonWorker, running: bool) {.base.}
method run*(this: SaveImageComparisonWorker)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule
import org/allbinary/media/image/comparison/ComparisonImageInputOutput as ComparisonImageInputOutputModule
export ComparisonImageInputOutputModule


# Java field initializers run after the base initializer
proc initFieldsSaveImageComparisonWorker(this: SaveImageComparisonWorker) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.running = false
    this.imageComparisonInfoVector = newBasicArrayListD()
    discard

proc initSaveImageComparisonWorker*(this: SaveImageComparisonWorker) =
        this.initFieldsSaveImageComparisonWorker()
        discard

proc newSaveImageComparisonWorker*(): SaveImageComparisonWorker =
    result = jnewNamed(SaveImageComparisonWorker(), "org.allbinary.media.image.comparison.SaveImageComparisonWorker")
    initSaveImageComparisonWorker(result)

method onImageComparisonResultsEvent*(this: SaveImageComparisonWorker, imageComparisonResultsEvent: ImageComparisonResultsEvent) =
        this.imageComparisonInfoVector.add(imageComparisonResultsEvent)
        this.run()

method onEvent*(this: SaveImageComparisonWorker, allBinaryEventObject: AllBinaryEventObject) =
        this.onImageComparisonResultsEvent(ImageComparisonResultsEvent(JObject(allBinaryEventObject)))

method isRunning*(this: SaveImageComparisonWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: SaveImageComparisonWorker, running: bool) {.base.} =
        this.running = running

method run*(this: SaveImageComparisonWorker) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN)
            this.setRunning(true)
            let timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            let imageComparisonResultsEvent: ImageComparisonResultsEvent = ImageComparisonResultsEvent(JObject(this.imageComparisonInfoVector.get(0)))
            let imageComparisonInfo: ImageComparisonResult = imageComparisonResultsEvent.getImageComparisonResult()
            this.logUtil.putF(imageComparisonInfo.toString(), this, this.commonStrings.RUN)
            newComparisonImageInputOutput().save(imageComparisonInfo, imageComparisonInfo.getFrameTwo())
            this.imageComparisonInfoVector.remove(imageComparisonInfo)
            this.logUtil.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStrings.RUN)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)

