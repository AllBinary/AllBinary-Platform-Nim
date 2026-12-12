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
# package org.allbinary.media.image.comparison.motion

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
import org/allbinary/media/image/comparison/motion/MotionRectanglesResultsListener as MotionRectanglesResultsListenerModule
export MotionRectanglesResultsListenerModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesResultsEvent as MotionRectanglesResultsEventModule
export MotionRectanglesResultsEventModule

type
    SaveMotionRectanglesResultsWorker* = ref object of MotionRectanglesResultsListener
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        running*: bool
        motionRectanglesVector*: BasicArrayList

proc newSaveMotionRectanglesResultsWorker*(): SaveMotionRectanglesResultsWorker
proc initSaveMotionRectanglesResultsWorker*(this: SaveMotionRectanglesResultsWorker)
method getMotionRectanglesVector*(this: SaveMotionRectanglesResultsWorker): BasicArrayList {.base, discardable.}
method onMotionRectanglesImageComparisonResultsEvent*(this: SaveMotionRectanglesResultsWorker, motionRectanglesResultsEvent: MotionRectanglesResultsEvent)
method onEvent*(this: SaveMotionRectanglesResultsWorker, allBinaryEventObject: AllBinaryEventObject)
method isRunning*(this: SaveMotionRectanglesResultsWorker): bool {.base, discardable.}
method setRunning*(this: SaveMotionRectanglesResultsWorker, running: bool) {.base.}
method run*(this: SaveMotionRectanglesResultsWorker)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesImageInputOutput as MotionRectanglesImageInputOutputModule
export MotionRectanglesImageInputOutputModule


# Java field initializers run after the base initializer
proc initFieldsSaveMotionRectanglesResultsWorker(this: SaveMotionRectanglesResultsWorker) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.running = false
    
    discard

proc initSaveMotionRectanglesResultsWorker*(this: SaveMotionRectanglesResultsWorker) =
        this.initFieldsSaveMotionRectanglesResultsWorker()
        this.motionRectanglesVector = newBasicArrayListD()

proc newSaveMotionRectanglesResultsWorker*(): SaveMotionRectanglesResultsWorker =
    result = jnewNamed(SaveMotionRectanglesResultsWorker(), "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker")
    initSaveMotionRectanglesResultsWorker(result)

method getMotionRectanglesVector*(this: SaveMotionRectanglesResultsWorker): BasicArrayList {.base, discardable.} =
        return this.motionRectanglesVector

method onMotionRectanglesImageComparisonResultsEvent*(this: SaveMotionRectanglesResultsWorker, motionRectanglesResultsEvent: MotionRectanglesResultsEvent) =
        this.getMotionRectanglesVector().add(motionRectanglesResultsEvent)
        this.run()

method onEvent*(this: SaveMotionRectanglesResultsWorker, allBinaryEventObject: AllBinaryEventObject) =
        this.onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent(JObject(allBinaryEventObject)))

method isRunning*(this: SaveMotionRectanglesResultsWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: SaveMotionRectanglesResultsWorker, running: bool) {.base.} =
        this.running = running

method run*(this: SaveMotionRectanglesResultsWorker) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            var motionRectanglesResultsEvent: MotionRectanglesResultsEvent = MotionRectanglesResultsEvent(JObject(this.getMotionRectanglesVector().get(0)))
            var motionRectangles: MotionRectangles = motionRectanglesResultsEvent.getMotionRectangles()
            newMotionRectanglesImageInputOutput().save(motionRectangles, motionRectanglesResultsEvent.getFrame())
            this.getMotionRectanglesVector().remove(motionRectangles)
            this.logUtil.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStrings.RUN)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)

