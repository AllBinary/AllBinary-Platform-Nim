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
# package org.allbinary.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import org/allbinary/input/media/image/capture/CaptureWorkerInterface as CaptureWorkerInterfaceModule
export CaptureWorkerInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/ImageComparisonWorker as ImageComparisonWorkerModule
export ImageComparisonWorkerModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesWorker as MotionRectanglesWorkerModule
export MotionRectanglesWorkerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule
import org/allbinary/input/automation/module/InputAutomationActionInterface as InputAutomationActionInterfaceModule
export InputAutomationActionInterfaceModule

type
    AbstractInputAutomationWorker* = ref object of RunnableInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        index*: int64
        running*: bool
        inputAutomationActionInterface*: InputAutomationActionInterface
        captureWorkerInterface*: CaptureWorkerInterface
        imageComparisonWorker*: ImageComparisonWorker
        motionRectanglesWorker*: MotionRectanglesWorker
        captureThread*: JThread

proc newAbstractInputAutomationWorker*(inputAutomationActionInterface: InputAutomationActionInterface): AbstractInputAutomationWorker
proc initAbstractInputAutomationWorker*(this: AbstractInputAutomationWorker, inputAutomationActionInterface: InputAutomationActionInterface)
method setThread*(this: AbstractInputAutomationWorker, thread: JThread)
method isRunning*(this: AbstractInputAutomationWorker): bool {.discardable.}
method setRunning*(this: AbstractInputAutomationWorker, running: bool)
method isAnyDataWorkerRunning*(this: AbstractInputAutomationWorker): bool {.discardable.}
method startDataWorkers*(this: AbstractInputAutomationWorker)
method waitForDataWorkers*(this: AbstractInputAutomationWorker)
method stopDataWorkers*(this: AbstractInputAutomationWorker)
method process*(this: AbstractInputAutomationWorker)
method run*(this: AbstractInputAutomationWorker)
method getInputAutomationActionInterface*(this: AbstractInputAutomationWorker): InputAutomationActionInterface {.discardable.}
method setInputAutomationActionInterface*(this: AbstractInputAutomationWorker, inputAutomationActionInterface: InputAutomationActionInterface)
method getCaptureWorker*(this: AbstractInputAutomationWorker): CaptureWorkerInterface {.discardable.}
method setCaptureWorker*(this: AbstractInputAutomationWorker, captureWorkerInterface: CaptureWorkerInterface)
method getImageComparisonWorker*(this: AbstractInputAutomationWorker): ImageComparisonWorker {.discardable.}
method setImageComparisonWorker*(this: AbstractInputAutomationWorker, imageComparisonWorker: ImageComparisonWorker)
method getMotionRectanglesWorker*(this: AbstractInputAutomationWorker): MotionRectanglesWorker {.discardable.}
method setMotionRectanglesWorker*(this: AbstractInputAutomationWorker, motionRectanglesWorker: MotionRectanglesWorker)

import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule


# Java field initializers run after the base initializer
proc initFieldsAbstractInputAutomationWorker(this: AbstractInputAutomationWorker) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.index = 0
    this.running = false
    
    
    
    
    
    discard

proc initAbstractInputAutomationWorker*(this: AbstractInputAutomationWorker, inputAutomationActionInterface: InputAutomationActionInterface) =
        this.initFieldsAbstractInputAutomationWorker()
        discard

proc newAbstractInputAutomationWorker*(inputAutomationActionInterface: InputAutomationActionInterface): AbstractInputAutomationWorker =
    result = jnewNamed(AbstractInputAutomationWorker(), "org.allbinary.input.automation.module.AbstractInputAutomationWorker")
    initAbstractInputAutomationWorker(result, inputAutomationActionInterface)

method setThread*(this: AbstractInputAutomationWorker, thread: JThread) =
        discard

method isRunning*(this: AbstractInputAutomationWorker): bool {.discardable.} =
        return this.running

method setRunning*(this: AbstractInputAutomationWorker, running: bool) =
        this.running = running

method isAnyDataWorkerRunning*(this: AbstractInputAutomationWorker): bool {.discardable.} =
        if (not jIsNil(this.captureThread)) and (this.captureThread.isAlive() or this.getCaptureWorker().isRunning() or this.getMotionRectanglesWorker().isRunning() or this.getImageComparisonWorker().isRunning()):
            return true
        return false

method startDataWorkers*(this: AbstractInputAutomationWorker) =
        if (not this.isAnyDataWorkerRunning()):
            this.captureThread = newJThread(this.getCaptureWorker())
            this.logUtil.putF(jstr("Starting CaptureWorkers - Need more images - Thread State: ") & jstr(this.captureThread.getState().toString()), this, "startCaptureWorkers")
            this.captureThread.start()

method waitForDataWorkers*(this: AbstractInputAutomationWorker) =
        while this.isAnyDataWorkerRunning():
            this.logUtil.putF("Waiting", this, this.commonStrings.RUN)
            JThread.sleep(250)

method stopDataWorkers*(this: AbstractInputAutomationWorker) =
        this.getCaptureWorker().setRunning(false)

method process*(this: AbstractInputAutomationWorker) =
        raise newJException("RuntimeException", "")

method run*(this: AbstractInputAutomationWorker) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            while this.isRunning():
                timeHelper.setStartTimeTNT()
                this.process()
                this.index = this.index +% 1
                this.logUtil.putF(jstr(jstr(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT())) & jstr(" Index: ")) & jstr(this.index), this, this.commonStrings.RUN)
            this.stopDataWorkers()
            this.waitForDataWorkers()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)

method getInputAutomationActionInterface*(this: AbstractInputAutomationWorker): InputAutomationActionInterface {.discardable.} =
        return this.inputAutomationActionInterface

method setInputAutomationActionInterface*(this: AbstractInputAutomationWorker, inputAutomationActionInterface: InputAutomationActionInterface) =
        this.inputAutomationActionInterface = inputAutomationActionInterface

method getCaptureWorker*(this: AbstractInputAutomationWorker): CaptureWorkerInterface {.discardable.} =
        return this.captureWorkerInterface

method setCaptureWorker*(this: AbstractInputAutomationWorker, captureWorkerInterface: CaptureWorkerInterface) =
        this.captureWorkerInterface = captureWorkerInterface

method getImageComparisonWorker*(this: AbstractInputAutomationWorker): ImageComparisonWorker {.discardable.} =
        return this.imageComparisonWorker

method setImageComparisonWorker*(this: AbstractInputAutomationWorker, imageComparisonWorker: ImageComparisonWorker) =
        this.imageComparisonWorker = imageComparisonWorker

method getMotionRectanglesWorker*(this: AbstractInputAutomationWorker): MotionRectanglesWorker {.discardable.} =
        return this.motionRectanglesWorker

method setMotionRectanglesWorker*(this: AbstractInputAutomationWorker, motionRectanglesWorker: MotionRectanglesWorker) =
        this.motionRectanglesWorker = motionRectanglesWorker

