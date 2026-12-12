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
import java/util/Set as SetModule
export SetModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface as ImageComparatorConstraintsInterfaceModule
export ImageComparatorConstraintsInterfaceModule
import org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface as MotionRectangleConstraintsInterfaceModule
export MotionRectangleConstraintsInterfaceModule
import org/allbinary/input/automation/module/AbstractInputAutomationWorker as AbstractInputAutomationWorkerModule
export AbstractInputAutomationWorkerModule
import org/allbinary/input/automation/module/InputAutomationActionInterface as InputAutomationActionInterfaceModule
export InputAutomationActionInterfaceModule

type
    TestInputAutomationActionWorker* = ref object of AbstractInputAutomationWorker
        logUtilOfTestInputAutomationActionWorker*: LogUtil
        sleep*: int32

proc newTestInputAutomationActionWorker*(sleep: int32, inputAutomationActionInterface: InputAutomationActionInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): TestInputAutomationActionWorker
proc initTestInputAutomationActionWorker*(this: TestInputAutomationActionWorker, sleep: int32, inputAutomationActionInterface: InputAutomationActionInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface)
method processBetweenWorkers*(this: TestInputAutomationActionWorker)
method process*(this: TestInputAutomationActionWorker)

import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule


# Java field initializers run after the base initializer
proc initFieldsTestInputAutomationActionWorker(this: TestInputAutomationActionWorker) =
    this.logUtilOfTestInputAutomationActionWorker = LogUtil.getInstance()
    
    discard

proc initTestInputAutomationActionWorker*(this: TestInputAutomationActionWorker, sleep: int32, inputAutomationActionInterface: InputAutomationActionInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface) =
        initAbstractInputAutomationWorker(this, inputAutomationActionInterface)
        this.initFieldsTestInputAutomationActionWorker()
        this.logUtilOfTestInputAutomationActionWorker.putF("BasicTestAttackWorder", this, this.commonStrings.CONSTRUCTOR)
        this.sleep = sleep

proc newTestInputAutomationActionWorker*(sleep: int32, inputAutomationActionInterface: InputAutomationActionInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): TestInputAutomationActionWorker =
    result = jnewNamed(TestInputAutomationActionWorker(), "org.allbinary.input.automation.module.TestInputAutomationActionWorker")
    initTestInputAutomationActionWorker(result, sleep, inputAutomationActionInterface, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface)

method processBetweenWorkers*(this: TestInputAutomationActionWorker) =
        JThread.sleep(2000)

method process*(this: TestInputAutomationActionWorker) =
        this.logUtilOfTestInputAutomationActionWorker.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
        let hashtable: ABHashtable = InputRobotFactory.getInstance().get()
        let set: Set = hashtable.keySet()
        let inputTypeNameArray: JArray[JObject] = set.toArray()
        let size: int32 = inputTypeNameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var inputTypeNameString: string = jCastString(inputTypeNameArray[index])
                var robot: InputRobotInterface = InputRobotInterface(JObject(hashtable.get(inputTypeNameString)))
                if this.sleep > 0:
                    JThread.sleep(this.sleep)

when declared(newTestInputAutomationActionWorkerHook4):
    newTestInputAutomationActionWorkerHook4 = proc (sleep: int32, inputAutomationActionInterface: InputAutomationActionInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): AbstractInputAutomationWorker = newTestInputAutomationActionWorker(sleep, inputAutomationActionInterface, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface)

