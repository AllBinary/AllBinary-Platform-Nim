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

#ActualPlatform
type
    PreLogUtil* = ref object of JObject

proc newPreLogUtil*(): PreLogUtil
proc initPreLogUtil*(this: PreLogUtil)
proc put*(t: typedesc[PreLogUtil], specialMessage: string, anyType: JObject, functionName: string)
proc putOE*(t: typedesc[PreLogUtil], specialMessage: string, anyType: JObject, functionName: string, exception: JObject)
proc putS*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string)
proc putSE*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string, exception: JObject)

var PreLogUtil_LABELValue: string
var PreLogUtil_LABELSet = false
var PreLogUtil_LABELFailed = false
proc LABEL*(t: typedesc[PreLogUtil]): string =
    if not PreLogUtil_LABELSet:
        PreLogUtil_LABELSet = true
        try:
            PreLogUtil_LABELValue = "org.allbinary"
        except JException:
            PreLogUtil_LABELFailed = true
            raise
    elif PreLogUtil_LABELFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PreLogUtil")
    PreLogUtil_LABELValue

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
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
        var className: string = PreLogUtil.LABEL
        var actualClassName: string = jClassName(anyType)
        if (not jIsNil(actualClassName)):
            className = actualClassName
        let message: string = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
        android.util.Log.i(PreLogUtil.LABEL, message)

proc putS*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string) =
        PreLogUtil.putSE(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT)

proc putSE*(t: typedesc[PreLogUtil], specialMessage: string, className: string, functionName: string, exception: JObject) =
        let message: string = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
        android.util.Log.i(className, message)

when defined(jStaticCheck):
    proc jStaticCheckPreLogUtil() {.used.} =
        PreLogUtil.put(default(string), default(JObject), default(string))
        PreLogUtil.putOE(default(string), default(JObject), default(string), default(JObject))
        PreLogUtil.putS(default(string), default(string), default(string))
        PreLogUtil.putSE(default(string), default(string), default(string), default(JObject))


