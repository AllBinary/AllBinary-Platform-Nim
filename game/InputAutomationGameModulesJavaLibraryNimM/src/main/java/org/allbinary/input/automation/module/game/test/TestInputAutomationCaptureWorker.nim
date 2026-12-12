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
# package org.allbinary.input.automation.module.game.test

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/input/automation/module/AbstractInputAutomationWorker as AbstractInputAutomationWorkerModule
export AbstractInputAutomationWorkerModule
import org/allbinary/input/automation/module/InputAutomationActionInterface as InputAutomationActionInterfaceModule
export InputAutomationActionInterfaceModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActions as GenericProfileActionsModule
export GenericProfileActionsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface as ImageComparatorConstraintsInterfaceModule
export ImageComparatorConstraintsInterfaceModule
import org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface as MotionRectangleConstraintsInterfaceModule
export MotionRectangleConstraintsInterfaceModule

type
    TestInputAutomationCaptureWorker* = ref object of AbstractInputAutomationWorker
        logUtilOfTestInputAutomationCaptureWorker*: LogUtil
        genericProfileActions*: GenericProfileActions
        MESSAGE*: string
        PROCESS_DATA_WORKER_RESULTS*: string
        IMAGE_AVAILABLE_SO_PROCESSING*: string
        IMAGE_NOT_AVAILABLE*: string

proc newTestInputAutomationCaptureWorker*(inputAutomationActionInterface: InputAutomationActionInterface, genericProfileActions: GenericProfileActions, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): TestInputAutomationCaptureWorker
proc initTestInputAutomationCaptureWorker*(this: TestInputAutomationCaptureWorker, inputAutomationActionInterface: InputAutomationActionInterface, genericProfileActions: GenericProfileActions, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface)
method processDataWorkerResults*(this: TestInputAutomationCaptureWorker)
method process*(this: TestInputAutomationCaptureWorker)
method getGenericProfileActions*(this: TestInputAutomationCaptureWorker): GenericProfileActions {.discardable.}
method setGenericProfileActions*(this: TestInputAutomationCaptureWorker, genericProfileActions: GenericProfileActions)

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction as GenericProfileActionModule
export GenericProfileActionModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScript as GenericProfileActionScriptModule
export GenericProfileActionScriptModule
import org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton as CapturedBufferedImagesCacheSingletonModule
export CapturedBufferedImagesCacheSingletonModule
import org/allbinary/logic/util/cache/J2SECacheInterface as J2SECacheInterfaceModule
export J2SECacheInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsTestInputAutomationCaptureWorker(this: TestInputAutomationCaptureWorker) =
    this.logUtilOfTestInputAutomationCaptureWorker = LogUtil.getInstance()
    
    this.MESSAGE = "GenericInputAutomationCaptureWorker"
    this.PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults"
    this.IMAGE_AVAILABLE_SO_PROCESSING = "Image Available so processing"
    this.IMAGE_NOT_AVAILABLE = "Image Not Available"
    discard

proc initTestInputAutomationCaptureWorker*(this: TestInputAutomationCaptureWorker, inputAutomationActionInterface: InputAutomationActionInterface, genericProfileActions: GenericProfileActions, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface) =
        initAbstractInputAutomationWorker(this, inputAutomationActionInterface)
        this.initFieldsTestInputAutomationCaptureWorker()
        this.logUtilOfTestInputAutomationCaptureWorker.putF(this.MESSAGE, this, this.commonStrings.CONSTRUCTOR)
        this.setGenericProfileActions(genericProfileActions)

proc newTestInputAutomationCaptureWorker*(inputAutomationActionInterface: InputAutomationActionInterface, genericProfileActions: GenericProfileActions, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): TestInputAutomationCaptureWorker =
    result = jnewNamed(TestInputAutomationCaptureWorker(), "org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker")
    initTestInputAutomationCaptureWorker(result, inputAutomationActionInterface, genericProfileActions, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface)

method processDataWorkerResults*(this: TestInputAutomationCaptureWorker) =
        let cacheInterface: J2SECacheInterface = J2SECacheInterface(JObject(CapturedBufferedImagesCacheSingleton.getInstance()))
        if cacheInterface.keySet().size() > 0:
            this.logUtilOfTestInputAutomationCaptureWorker.putF(this.IMAGE_AVAILABLE_SO_PROCESSING, this, this.PROCESS_DATA_WORKER_RESULTS)
            var anyType: JObject = cacheInterface.keySet().toArray()[0]
            var hashMap: HashMap = this.getGenericProfileActions().getHashMap()
            var set: Set = hashMap.keySet()
            let actionNameArray: JArray[JObject] = set.toArray()
            let size: int32 = actionNameArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var actionNameString: string = jCastString(actionNameArray[index])
                    var genericProfileAction: GenericProfileAction = GenericProfileAction(JObject(hashMap.get(actionNameString)))
                    var genericProfileActionScript: GenericProfileActionScript = genericProfileAction.getGenericProfileActionScript()
                    var vector: BasicArrayList = genericProfileActionScript.getProfileActionConditionInterfaceVector()
            cacheInterface.get(anyType)
            discard
        else:
            this.logUtilOfTestInputAutomationCaptureWorker.putF(this.IMAGE_NOT_AVAILABLE, this, this.PROCESS_DATA_WORKER_RESULTS)

method process*(this: TestInputAutomationCaptureWorker) =
        this.logUtilOfTestInputAutomationCaptureWorker.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
        this.startDataWorkers()
        this.processDataWorkerResults()

method getGenericProfileActions*(this: TestInputAutomationCaptureWorker): GenericProfileActions {.discardable.} =
        return this.genericProfileActions

method setGenericProfileActions*(this: TestInputAutomationCaptureWorker, genericProfileActions: GenericProfileActions) =
        this.genericProfileActions = genericProfileActions

when declared(newTestInputAutomationCaptureWorkerHook4):
    newTestInputAutomationCaptureWorkerHook4 = proc (inputAutomationActionInterface: InputAutomationActionInterface, genericProfileActions: GenericProfileActions, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface): AbstractInputAutomationWorker = newTestInputAutomationCaptureWorker(inputAutomationActionInterface, genericProfileActions, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface)

