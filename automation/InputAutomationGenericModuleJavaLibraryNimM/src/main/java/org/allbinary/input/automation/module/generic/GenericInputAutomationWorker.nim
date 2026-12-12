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
# package org.allbinary.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/input/automation/module/AbstractInputAutomationWorker as AbstractInputAutomationWorkerModule
export AbstractInputAutomationWorkerModule
import org/allbinary/input/automation/module/InputAutomationActionInterface as InputAutomationActionInterfaceModule
export InputAutomationActionInterfaceModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfile as GenericProfileModule
export GenericProfileModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface as ImageComparatorConstraintsInterfaceModule
export ImageComparatorConstraintsInterfaceModule
import org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface as MotionRectangleConstraintsInterfaceModule
export MotionRectangleConstraintsInterfaceModule

type
    GenericInputAutomationWorker* = ref object of AbstractInputAutomationWorker
        logUtilOfGenericInputAutomationWorker*: LogUtil
        PROCESS_DATA_WORKER_RESULTS*: string
        lastFrame*: int64
        frame*: int64
        genericProfile*: GenericProfile

proc newGenericInputAutomationWorker*(inputAutomationActionInterface: InputAutomationActionInterface, genericProfile: GenericProfile, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): GenericInputAutomationWorker
proc initGenericInputAutomationWorker*(this: GenericInputAutomationWorker, inputAutomationActionInterface: InputAutomationActionInterface, genericProfile: GenericProfile, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface)
method processDataWorkerResults*(this: GenericInputAutomationWorker)
method process*(this: GenericInputAutomationWorker)
method getGenericProfile*(this: GenericInputAutomationWorker): GenericProfile {.discardable.}
method setGenericProfile*(this: GenericInputAutomationWorker, genericProfile: GenericProfile)
method getFrame*(this: GenericInputAutomationWorker): int64 {.discardable.}
method setFrame*(this: GenericInputAutomationWorker, frame: int64)

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType as GenericProfileDataWorkerTypeModule
export GenericProfileDataWorkerTypeModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction as GenericProfileActionModule
export GenericProfileActionModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScript as GenericProfileActionScriptModule
export GenericProfileActionScriptModule
import org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton as CapturedBufferedImagesCacheSingletonModule
export CapturedBufferedImagesCacheSingletonModule
import org/allbinary/logic/util/cache/J2SECacheInterface as J2SECacheInterfaceModule
export J2SECacheInterfaceModule
import org/allbinary/media/image/comparison/ImageComparisonWorker as ImageComparisonWorkerModule
export ImageComparisonWorkerModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesWorker as MotionRectanglesWorkerModule
export MotionRectanglesWorkerModule
import org/allbinary/input/automation/module/generic/GenericProfileCaptureWorkerFactory as GenericProfileCaptureWorkerFactoryModule
export GenericProfileCaptureWorkerFactoryModule
import org/allbinary/input/automation/module/generic/CaptureWorkerUtil as CaptureWorkerUtilModule
export CaptureWorkerUtilModule


# Java field initializers run after the base initializer
proc initFieldsGenericInputAutomationWorker(this: GenericInputAutomationWorker) =
    this.logUtilOfGenericInputAutomationWorker = LogUtil.getInstance()
    this.PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults"
    this.lastFrame = -1
    this.frame = 0
    
    discard

proc initGenericInputAutomationWorker*(this: GenericInputAutomationWorker, inputAutomationActionInterface: InputAutomationActionInterface, genericProfile: GenericProfile, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface) =
        initAbstractInputAutomationWorker(this, inputAutomationActionInterface)
        this.initFieldsGenericInputAutomationWorker()
        this.logUtilOfGenericInputAutomationWorker.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.setCaptureWorker(GenericProfileCaptureWorkerFactory.getInstance(genericProfile))
        this.setInputAutomationActionInterface(inputAutomationActionInterface)
        this.setImageComparisonWorker(newImageComparisonWorker(imageComparatorConstraintsInterface))
        this.setMotionRectanglesWorker(newMotionRectanglesWorker(motionRectangleConstraintsInterface))
        this.setGenericProfile(genericProfile)
        let vector: BasicArrayList = this.getGenericProfile().getGenericProfileDataWorkerTypeVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let genericProfileDataWorkerType: GenericProfileDataWorkerType = GenericProfileDataWorkerType(JObject(vector.get(index)))
                this.logUtilOfGenericInputAutomationWorker.putF(jstr("Adding Listener: ") & jstr(genericProfileDataWorkerType), this, this.commonStrings.CONSTRUCTOR)
                if (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON)):
                    this.getCaptureWorker().addListenerInterface(this.getImageComparisonWorker())
                    discard
                elif (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION)):
                    this.getImageComparisonWorker().addListenerInterface(this.getMotionRectanglesWorker())

proc newGenericInputAutomationWorker*(inputAutomationActionInterface: InputAutomationActionInterface, genericProfile: GenericProfile, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): GenericInputAutomationWorker =
    result = jnewNamed(GenericInputAutomationWorker(), "org.allbinary.input.automation.module.generic.GenericInputAutomationWorker")
    initGenericInputAutomationWorker(result, inputAutomationActionInterface, genericProfile, motionRectangleConstraintsInterface, imageComparatorConstraintsInterface)

method processDataWorkerResults*(this: GenericInputAutomationWorker) =
        this.logUtilOfGenericInputAutomationWorker.putF(this.commonStrings.START, this, this.PROCESS_DATA_WORKER_RESULTS)
        this.waitForDataWorkers()
        let cacheInterface: J2SECacheInterface = J2SECacheInterface(JObject(CapturedBufferedImagesCacheSingleton.getInstance()))
        let keyArray: JArray[JObject] = cacheInterface.keySet().toArray()
        if keyArray.length > 0:
            this.logUtilOfGenericInputAutomationWorker.putF("Image Available", this, this.PROCESS_DATA_WORKER_RESULTS)
            this.setFrame(jUnboxLong(keyArray[keyArray.length -% 1]))
            if this.getFrame() > this.lastFrame:
                this.logUtilOfGenericInputAutomationWorker.putF(jstr("Processing new frame: ") & jstr(this.getFrame()), this, this.PROCESS_DATA_WORKER_RESULTS)
                let hashMap: HashMap = this.getGenericProfile().getGenericProfileActions().getHashMap()
                let set: Set = hashMap.keySet()
                this.logUtilOfGenericInputAutomationWorker.putF(jstr(jstr("Processing ") & jstr(set.size())) & jstr("Actions"), this, this.PROCESS_DATA_WORKER_RESULTS)
                let actionNameArray: JArray[JObject] = set.toArray()
                let size: int32 = actionNameArray.length
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var actionNameString: string = jCastString(actionNameArray[index])
                        this.logUtilOfGenericInputAutomationWorker.putF(jstr("Processing Action: ") & jstr(actionNameString), this, this.PROCESS_DATA_WORKER_RESULTS)
                        let genericProfileAction: GenericProfileAction = GenericProfileAction(JObject(hashMap.get(actionNameString)))
                        let genericProfileActionScript: GenericProfileActionScript = genericProfileAction.getGenericProfileActionScript()
                        let vector: BasicArrayList = genericProfileActionScript.getProfileActionConditionInterfaceVector()
                        CaptureWorkerUtil.processProfileActionConditions(vector, this.getFrame())
                this.lastFrame = this.getFrame()
        else:
            this.logUtilOfGenericInputAutomationWorker.putF("Image Not Available", this, this.PROCESS_DATA_WORKER_RESULTS)

method process*(this: GenericInputAutomationWorker) =
        this.logUtilOfGenericInputAutomationWorker.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
        this.startDataWorkers()
        this.processDataWorkerResults()

method getGenericProfile*(this: GenericInputAutomationWorker): GenericProfile {.discardable.} =
        return this.genericProfile

method setGenericProfile*(this: GenericInputAutomationWorker, genericProfile: GenericProfile) =
        this.genericProfile = genericProfile

method getFrame*(this: GenericInputAutomationWorker): int64 {.discardable.} =
        return this.frame

method setFrame*(this: GenericInputAutomationWorker, frame: int64) =
        this.frame = frame

when declared(newGenericInputAutomationWorkerHook4):
    newGenericInputAutomationWorkerHook4 = proc (inputAutomationActionInterface: InputAutomationActionInterface, genericProfile: GenericProfile, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, imageComparatorConstraintsInterface: ImageComparatorConstraintsInterface): AbstractInputAutomationWorker = newGenericInputAutomationWorker(inputAutomationActionInterface, genericProfile, motionRectangleConstraintsInterface, imageComparatorConstraintsInterface)

