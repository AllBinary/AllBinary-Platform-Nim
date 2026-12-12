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
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/workflow/WorkFlowWrapper as WorkFlowWrapperModule
export WorkFlowWrapperModule

type
    StoreWorkFlowWrapper* = ref object of WorkFlowWrapper
        logUtilOfStoreWorkFlowWrapper*: LogUtil

proc newStoreWorkFlowWrapper*(anyType: JObject): StoreWorkFlowWrapper
proc initStoreWorkFlowWrapper*(this: StoreWorkFlowWrapper, anyType: JObject)
method getStoreName*(this: StoreWorkFlowWrapper): string {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreWorkFlowWrapper(this: StoreWorkFlowWrapper) =
    this.logUtilOfStoreWorkFlowWrapper = LogUtil.getInstance()
    discard

proc initStoreWorkFlowWrapper*(this: StoreWorkFlowWrapper, anyType: JObject) =
        initWorkFlowWrapper(this, anyType)
        this.initFieldsStoreWorkFlowWrapper()

proc newStoreWorkFlowWrapper*(anyType: JObject): StoreWorkFlowWrapper =
    result = jnewNamed(StoreWorkFlowWrapper(), "org.allbinary.logic.control.workflow.StoreWorkFlowWrapper")
    initStoreWorkFlowWrapper(result, anyType)

method getStoreName*(this: StoreWorkFlowWrapper): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.getWorkFlowObject())
            var `method`: Method = helperClass.getMethod("getStoreName", nil)
            var jresult: string = jCastString(`method`.invoke(this.getWorkFlowObject(), nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Reflection Exception"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtilOfStoreWorkFlowWrapper.put(commonStrings.EXCEPTION, this, "getStoreName()", e)
            raise newJException("Exception", error)

when declared(newStoreWorkFlowWrapperHook1):
    newStoreWorkFlowWrapperHook1 = proc (anyType: JObject): WorkFlowWrapper = newStoreWorkFlowWrapper(anyType)

