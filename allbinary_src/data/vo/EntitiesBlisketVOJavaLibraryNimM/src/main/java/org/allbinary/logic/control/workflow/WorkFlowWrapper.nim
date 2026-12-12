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
# package org.allbinary.logic.control.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule

type
    WorkFlowWrapper* = ref object of WorkFlowInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        anyType*: JObject

proc newWorkFlowWrapper*(anyType: JObject): WorkFlowWrapper
proc initWorkFlowWrapper*(this: WorkFlowWrapper, anyType: JObject)
method getWorkFlowObject*(this: WorkFlowWrapper): JObject {.base, discardable.}
method getName*(this: WorkFlowWrapper): string {.discardable.}
method getStoreName*(this: WorkFlowWrapper): string {.base, discardable.}
method process*(this: WorkFlowWrapper): int32 {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsWorkFlowWrapper(this: WorkFlowWrapper) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initWorkFlowWrapper*(this: WorkFlowWrapper, anyType: JObject) =
        this.initFieldsWorkFlowWrapper()
        this.anyType = anyType

proc newWorkFlowWrapper*(anyType: JObject): WorkFlowWrapper =
    result = jnewNamed(WorkFlowWrapper(), "org.allbinary.logic.control.workflow.WorkFlowWrapper")
    initWorkFlowWrapper(result, anyType)

method getWorkFlowObject*(this: WorkFlowWrapper): JObject {.base, discardable.} =
        return this.anyType

method getName*(this: WorkFlowWrapper): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.anyType)
            var `method`: Method = helperClass.getMethod("getName", nil)
            var jresult: string = jCastString(`method`.invoke(this.anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Reflection Exception"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getName()", e)
            raise newJException("Exception", error)

method getStoreName*(this: WorkFlowWrapper): string {.base, discardable.} =
        try:
            var helperClass: string = jClassName(this.anyType)
            var `method`: Method = helperClass.getMethod("getStoreName", nil)
            var jresult: string = jCastString(`method`.invoke(this.anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Reflection Exception"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getStoreName()", e)
            raise newJException("Exception", error)

method process*(this: WorkFlowWrapper): int32 {.discardable.} =
        try:
            var helperClass: string = jClassName(this.anyType)
            var `method`: Method = helperClass.getMethod(this.commonStrings.PROCESS, nil)
            var jresult: int32 = jUnboxInteger(`method`.invoke(this.anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Reflection Exception"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            raise newJException("Exception", error)

