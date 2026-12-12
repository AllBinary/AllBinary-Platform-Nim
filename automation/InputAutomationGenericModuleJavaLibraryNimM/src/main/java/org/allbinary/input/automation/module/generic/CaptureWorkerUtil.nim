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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    CaptureWorkerUtil* = ref object of JObject
        logUtil*: LogUtil

proc newCaptureWorkerUtil*(): CaptureWorkerUtil
proc initCaptureWorkerUtil*(this: CaptureWorkerUtil)
proc processProfileActionConditions*(t: typedesc[CaptureWorkerUtil], vector: BasicArrayList, frame: int64)

import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface as ProfileActionScriptConditionInterfaceModule
export ProfileActionScriptConditionInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsCaptureWorkerUtil(this: CaptureWorkerUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initCaptureWorkerUtil*(this: CaptureWorkerUtil) =
        this.initFieldsCaptureWorkerUtil()
        discard

proc newCaptureWorkerUtil*(): CaptureWorkerUtil =
    result = jnewNamed(CaptureWorkerUtil(), "org.allbinary.input.automation.module.generic.CaptureWorkerUtil")
    initCaptureWorkerUtil(result)

proc processProfileActionConditions*(t: typedesc[CaptureWorkerUtil], vector: BasicArrayList, frame: int64) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(commonStrings.START, "CaptureWorkerUtil", "processProfileActionConditions")
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var profileActionConditionInterface: ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(JObject(vector.get(index)))
                if profileActionConditionInterface.shouldProcess(frame):
                    profileActionConditionInterface.process(frame)
                    discard
                else:
                    discard

when defined(jStaticCheck):
    proc jStaticCheckCaptureWorkerUtil() {.used.} =
        CaptureWorkerUtil.processProfileActionConditions(default(BasicArrayList), default(int64))


