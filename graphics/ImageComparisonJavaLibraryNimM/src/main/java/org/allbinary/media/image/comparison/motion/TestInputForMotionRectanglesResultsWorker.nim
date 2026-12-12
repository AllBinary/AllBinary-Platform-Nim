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
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/Rectangle as RectangleModule
export RectangleModule
import java/awt/event/InputEvent as InputEventModule
export InputEventModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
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
    TestInputForMotionRectanglesResultsWorker* = ref object of MotionRectanglesResultsListener
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        index*: int64
        running*: bool
        motionRectanglesVector*: BasicArrayList

proc newTestInputForMotionRectanglesResultsWorker*(): TestInputForMotionRectanglesResultsWorker
proc initTestInputForMotionRectanglesResultsWorker*(this: TestInputForMotionRectanglesResultsWorker)
method getMotionRectanglesVector*(this: TestInputForMotionRectanglesResultsWorker): BasicArrayList {.base, discardable.}
method onMotionRectanglesImageComparisonResultsEvent*(this: TestInputForMotionRectanglesResultsWorker, motionRectanglesImageComparisonResultsEvent: MotionRectanglesResultsEvent)
method onEvent*(this: TestInputForMotionRectanglesResultsWorker, allBinaryEventObject: AllBinaryEventObject)
method isRunning*(this: TestInputForMotionRectanglesResultsWorker): bool {.base, discardable.}
method setRunning*(this: TestInputForMotionRectanglesResultsWorker, running: bool) {.base.}
method run*(this: TestInputForMotionRectanglesResultsWorker)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/input/automation/robot/TempInputRobotNames as TempInputRobotNamesModule
export TempInputRobotNamesModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule


# Java field initializers run after the base initializer
proc initFieldsTestInputForMotionRectanglesResultsWorker(this: TestInputForMotionRectanglesResultsWorker) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.index = 0
    this.running = false
    
    discard

proc initTestInputForMotionRectanglesResultsWorker*(this: TestInputForMotionRectanglesResultsWorker) =
        this.initFieldsTestInputForMotionRectanglesResultsWorker()
        this.motionRectanglesVector = newBasicArrayListD()

proc newTestInputForMotionRectanglesResultsWorker*(): TestInputForMotionRectanglesResultsWorker =
    result = jnewNamed(TestInputForMotionRectanglesResultsWorker(), "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker")
    initTestInputForMotionRectanglesResultsWorker(result)

method getMotionRectanglesVector*(this: TestInputForMotionRectanglesResultsWorker): BasicArrayList {.base, discardable.} =
        return this.motionRectanglesVector

method onMotionRectanglesImageComparisonResultsEvent*(this: TestInputForMotionRectanglesResultsWorker, motionRectanglesImageComparisonResultsEvent: MotionRectanglesResultsEvent) =
        this.getMotionRectanglesVector().add(motionRectanglesImageComparisonResultsEvent.getMotionRectangles())
        this.run()

method onEvent*(this: TestInputForMotionRectanglesResultsWorker, allBinaryEventObject: AllBinaryEventObject) =
        this.onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent(JObject(allBinaryEventObject)))

method isRunning*(this: TestInputForMotionRectanglesResultsWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: TestInputForMotionRectanglesResultsWorker, running: bool) {.base.} =
        this.running = running

method run*(this: TestInputForMotionRectanglesResultsWorker) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            var motionRectangles: MotionRectangles = MotionRectangles(JObject(this.getMotionRectanglesVector().get(0)))
            var motionRectangleVector: BasicArrayList = motionRectangles.getVector()
            if motionRectangleVector.size() > 0:
                let rectangle: Rectangle = Rectangle(JObject(motionRectangleVector.get(0)))
                let robotHashtable: ABHashtable = InputRobotFactory.getInstance().get()
                let inputTypeNameArray: JArray[JObject] = robotHashtable.keySet().toArray()
                let size: int32 = inputTypeNameArray.length
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var inputTypeNameString: string = jCastString(inputTypeNameArray[index])
                        var inputRobotInterface: InputRobotInterface = InputRobotInterface(JObject(robotHashtable.get(inputTypeNameString)))
                        inputRobotInterface.mouseMoveToTarget(rectangle)
                        if inputRobotInterface.getName().compareTo(TempInputRobotNames.DX_NAME) == 0:
                            inputRobotInterface.mousePress(InputEvent.BUTTON1_MASK)
                            JThread.sleep(300)
                            inputRobotInterface.mouseRelease(InputEvent.BUTTON1_MASK)
                            inputRobotInterface.mousePress(InputEvent.BUTTON2_MASK)
                            JThread.sleep(300)
                            inputRobotInterface.mouseRelease(InputEvent.BUTTON2_MASK)
                            inputRobotInterface.mousePress(InputEvent.BUTTON3_MASK)
                            JThread.sleep(300)
                            inputRobotInterface.mouseRelease(InputEvent.BUTTON3_MASK)
                            inputRobotInterface.keyPress(KeyEvent.VK_1)
                            JThread.sleep(300)
                            inputRobotInterface.keyRelease(KeyEvent.VK_1)
                            inputRobotInterface.keyPress(KeyEvent.VK_2)
                            JThread.sleep(300)
                            inputRobotInterface.keyRelease(KeyEvent.VK_2)
                            inputRobotInterface.keyPress(KeyEvent.VK_3)
                            JThread.sleep(300)
                            inputRobotInterface.keyRelease(KeyEvent.VK_3)
                            inputRobotInterface.keyPress(KeyEvent.VK_4)
                            JThread.sleep(300)
                            inputRobotInterface.keyRelease(KeyEvent.VK_4)
                            inputRobotInterface.keyPress(KeyEvent.VK_F1)
                            JThread.sleep(300)
                            inputRobotInterface.keyRelease(KeyEvent.VK_F1)
            this.index = this.index +% 1
            this.getMotionRectanglesVector().remove(motionRectangles)
            this.logUtil.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStrings.RUN)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)

