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
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule
import org/allbinary/media/image/comparison/ImageComparisonResultsEvent as ImageComparisonResultsEventModule
export ImageComparisonResultsEventModule
import org/allbinary/media/image/comparison/ImageComparisonResultsListener as ImageComparisonResultsListenerModule
export ImageComparisonResultsListenerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface as MotionRectangleConstraintsInterfaceModule
export MotionRectangleConstraintsInterfaceModule

type
    MotionRectanglesWorker* = ref object of BasicEventHandler
        logUtilOfMotionRectanglesWorker*: LogUtil
        commonStringsOfMotionRectanglesWorker*: CommonStrings
        imageComparisonInfoVector*: BasicArrayList
        motionRectangleConstraintsInterface*: MotionRectangleConstraintsInterface
        index*: int64
        running*: bool

converter jAsImageComparisonResultsListener*(value: MotionRectanglesWorker): ImageComparisonResultsListener = cast[ImageComparisonResultsListener](value)
converter jAsBasicEventListenerInterface*(value: MotionRectanglesWorker): BasicEventListenerInterface = cast[BasicEventListenerInterface](value)
converter jAsEventListenerInterface*(value: MotionRectanglesWorker): EventListenerInterface = cast[EventListenerInterface](value)
proc newMotionRectanglesWorker*(motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): MotionRectanglesWorker
proc initMotionRectanglesWorker*(this: MotionRectanglesWorker, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface)
method onImageComparisonResultsEvent*(this: MotionRectanglesWorker, imageComparisonResultsEvent: ImageComparisonResultsEvent) {.base.}
method onEvent*(this: MotionRectanglesWorker, allBinaryEventObject: AllBinaryEventObject) {.base.}
method isRunning*(this: MotionRectanglesWorker): bool {.base, discardable.}
method setRunning*(this: MotionRectanglesWorker, running: bool) {.base.}
method run*(this: MotionRectanglesWorker)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/media/image/comparison/motion/AllMotionRectangles as AllMotionRectanglesModule
export AllMotionRectanglesModule
import org/allbinary/media/image/comparison/motion/AllMotionRectanglesResultsCacheSingleton as AllMotionRectanglesResultsCacheSingletonModule
export AllMotionRectanglesResultsCacheSingletonModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesResultsFrameCacheable as MotionRectanglesResultsFrameCacheableModule
export MotionRectanglesResultsFrameCacheableModule
import org/allbinary/media/image/comparison/motion/ConsolidateMotionRectangles as ConsolidateMotionRectanglesModule
export ConsolidateMotionRectanglesModule
import org/allbinary/media/image/comparison/motion/ConsolidatedMotionRectanglesResultsCacheSingleton as ConsolidatedMotionRectanglesResultsCacheSingletonModule
export ConsolidatedMotionRectanglesResultsCacheSingletonModule
import org/allbinary/media/image/comparison/motion/ConstrainedMotionRectangles as ConstrainedMotionRectanglesModule
export ConstrainedMotionRectanglesModule
import org/allbinary/media/image/comparison/motion/ConstrainedMotionRectanglesResultsCacheSingleton as ConstrainedMotionRectanglesResultsCacheSingletonModule
export ConstrainedMotionRectanglesResultsCacheSingletonModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesResultsEvent as MotionRectanglesResultsEventModule
export MotionRectanglesResultsEventModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule


# Java field initializers run after the base initializer
proc initFieldsMotionRectanglesWorker(this: MotionRectanglesWorker) =
    this.logUtilOfMotionRectanglesWorker = LogUtil.getInstance()
    this.commonStringsOfMotionRectanglesWorker = CommonStrings.getInstance()
    this.imageComparisonInfoVector = newBasicArrayListD()
    
    this.index = 0
    this.running = false
    discard

proc initMotionRectanglesWorker*(this: MotionRectanglesWorker, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface) =
        initBasicEventHandler(this)
        this.initFieldsMotionRectanglesWorker()
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface

proc newMotionRectanglesWorker*(motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): MotionRectanglesWorker =
    result = jnewNamed(MotionRectanglesWorker(), "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker")
    initMotionRectanglesWorker(result, motionRectangleConstraintsInterface)

method onImageComparisonResultsEvent*(this: MotionRectanglesWorker, imageComparisonResultsEvent: ImageComparisonResultsEvent) {.base.} =
        this.imageComparisonInfoVector.add(imageComparisonResultsEvent)
        this.run()

method onEvent*(this: MotionRectanglesWorker, allBinaryEventObject: AllBinaryEventObject) {.base.} =
        this.onImageComparisonResultsEvent(ImageComparisonResultsEvent(JObject(allBinaryEventObject)))

method isRunning*(this: MotionRectanglesWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: MotionRectanglesWorker, running: bool) {.base.} =
        this.running = running

method run*(this: MotionRectanglesWorker) =
        try:
            this.logUtilOfMotionRectanglesWorker.putF(this.commonStringsOfMotionRectanglesWorker.START, this, this.commonStringsOfMotionRectanglesWorker.RUN)
            this.setRunning(true)
            let timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            let imageComparisonResultsEvent: ImageComparisonResultsEvent = ImageComparisonResultsEvent(JObject(this.imageComparisonInfoVector.get(0)))
            let imageComparisonInfo: ImageComparisonResult = ImageComparisonResult(JObject(imageComparisonResultsEvent.getImageComparisonResult()))
            this.logUtilOfMotionRectanglesWorker.putF(imageComparisonInfo.toString(), this, this.commonStringsOfMotionRectanglesWorker.RUN)
            let allMotionRectangles: AllMotionRectangles = newAllMotionRectangles(imageComparisonInfo)
            AllMotionRectanglesResultsCacheSingleton.getInstance().add(newMotionRectanglesResultsFrameCacheable(allMotionRectangles, imageComparisonInfo.getFrameTwo()))
            let consolidatedMotionRectangles: ConsolidateMotionRectangles = newConsolidateMotionRectangles(allMotionRectangles)
            ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance().add(newMotionRectanglesResultsFrameCacheable(consolidatedMotionRectangles, imageComparisonInfo.getFrameTwo()))
            let constrainedMotionRectangles: ConstrainedMotionRectangles = newConstrainedMotionRectangles(this.motionRectangleConstraintsInterface, consolidatedMotionRectangles)
            constrainedMotionRectangles.applyMotionRectangleConstraints(consolidatedMotionRectangles)
            ConstrainedMotionRectanglesResultsCacheSingleton.getInstance().add(newMotionRectanglesResultsFrameCacheable(constrainedMotionRectangles, imageComparisonInfo.getFrameTwo()))
            this.fireEvent(newMotionRectanglesResultsEvent(this, imageComparisonInfo.getFrameTwo(), MotionRectangles(JObject(constrainedMotionRectangles))))
            this.imageComparisonInfoVector.remove(imageComparisonResultsEvent)
            this.index = this.index +% 1
            this.logUtilOfMotionRectanglesWorker.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStringsOfMotionRectanglesWorker.RUN)
            this.setRunning(false)
            this.logUtilOfMotionRectanglesWorker.putF(this.commonStringsOfMotionRectanglesWorker.END, this, this.commonStringsOfMotionRectanglesWorker.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfMotionRectanglesWorker.put(this.commonStringsOfMotionRectanglesWorker.EXCEPTION, this, this.commonStringsOfMotionRectanglesWorker.RUN, e)

when declared(newMotionRectanglesWorkerHook1):
    newMotionRectanglesWorkerHook1 = proc (motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): BasicEventHandler = newMotionRectanglesWorker(motionRectangleConstraintsInterface)

