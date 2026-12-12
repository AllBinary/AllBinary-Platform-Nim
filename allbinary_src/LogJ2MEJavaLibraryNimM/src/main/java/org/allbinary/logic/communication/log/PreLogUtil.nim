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
# package org.allbinary.logic.communication.log

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule

#ActualPlatform
type
    PreLogUtil* = ref object of JObject

proc newPreLogUtil*(): PreLogUtil
proc initPreLogUtil*(this: PreLogUtil)
proc put*(t: typedesc[PreLogUtil], specialMessage: string, anyType: JObject, functionName: string)
proc putOE*(t: typedesc[PreLogUtil], specialMessage: string, anyType: JObject, functionName: string, exception: JObject)
proc putS*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string)
proc putSE*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string, exception: JObject)
proc getClassName*(t: typedesc[PreLogUtil], anyType: JObject): string {.discardable.}

var PreLogUtil_LOG_SUCCESSValue: string
var PreLogUtil_LOG_SUCCESSSet = false
var PreLogUtil_LOG_SUCCESSFailed = false
proc LOG_SUCCESSPrivate*(t: typedesc[PreLogUtil]): string =
    if not PreLogUtil_LOG_SUCCESSSet:
        PreLogUtil_LOG_SUCCESSSet = true
        try:
            PreLogUtil_LOG_SUCCESSValue = "org.allbinary: "
        except JException:
            PreLogUtil_LOG_SUCCESSFailed = true
            raise
    elif PreLogUtil_LOG_SUCCESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PreLogUtil")
    PreLogUtil_LOG_SUCCESSValue

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogFormatUtil as LogFormatUtilModule
export LogFormatUtilModule


proc initPreLogUtil*(this: PreLogUtil) =
        discard
        discard

proc newPreLogUtil*(): PreLogUtil =
    result = jnewNamed(PreLogUtil(), "org.allbinary.logic.communication.log.PreLogUtil")
    initPreLogUtil(result)

proc put*(t: typedesc[PreLogUtil], specialMessage: string, anyType: JObject, functionName: string) =
        PreLogUtil.putOE(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT)

proc putOE*(t: typedesc[PreLogUtil], specialMessage: string, anyType: JObject, functionName: string, exception: JObject) =
        var className: string = CommonStrings.getInstance().EMPTY
        if (not jIsNil(jClassName(anyType))):
            className = jNewString(jClassName(anyType))
        let message: string = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
        echo jstr(PreLogUtil.LOG_SUCCESSPrivate)
        echo jstr(message)

proc putS*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string) =
        PreLogUtil.putSE(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT)

proc putSE*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string, exception: JObject) =
        let message: string = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
        echo jstr(PreLogUtil.LOG_SUCCESSPrivate)
        echo jstr(message)

proc getClassName*(t: typedesc[PreLogUtil], anyType: JObject): string {.discardable.} =
        return jClassName(anyType)

when defined(jStaticCheck):
    proc jStaticCheckPreLogUtil() {.used.} =
        PreLogUtil.put(default(string), default(JObject), default(string))
        PreLogUtil.putOE(default(string), default(JObject), default(string), default(JObject))
        PreLogUtil.putS(default(string), default(string), default(string))
        PreLogUtil.putSE(default(string), default(string), default(string), default(JObject))
        discard PreLogUtil.getClassName(default(JObject))


