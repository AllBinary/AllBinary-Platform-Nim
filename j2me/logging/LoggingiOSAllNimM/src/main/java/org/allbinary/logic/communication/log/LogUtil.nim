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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/communication/log/LogFormatUtil as LogFormatUtilModule
export LogFormatUtilModule
import org/allbinary/logic/communication/log/Log as LogModule
export LogModule

#ActualPlatform
type
    LogUtil* = ref object of JObject
        logFormatUtil*: LogFormatUtil

proc newLogUtil*(): LogUtil
proc initLogUtil*(this: LogUtil)
proc getInstance*(t: typedesc[LogUtil]): LogUtil {.discardable.}
method putL*(this: LogUtil, log: Log) {.base.}
method putF*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string) {.base.}
method putFS*(this: LogUtil, specialMessage: string, className: string, functionName: string) {.base.}
method put*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string, exception: JObject) {.base.}

var LogUtil_LOG_SUCCESSValue: string
var LogUtil_LOG_SUCCESSSet = false
var LogUtil_LOG_SUCCESSFailed = false
proc LOG_SUCCESSPrivate*(t: typedesc[LogUtil]): string =
    if not LogUtil_LOG_SUCCESSSet:
        LogUtil_LOG_SUCCESSSet = true
        try:
            LogUtil_LOG_SUCCESSValue = "org.allbinary: "
        except JException:
            LogUtil_LOG_SUCCESSFailed = true
            raise
    elif LogUtil_LOG_SUCCESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogUtil")
    LogUtil_LOG_SUCCESSValue

import org/allbinary/logic/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var LogUtil_instanceValue: LogUtil
var LogUtil_instanceSet = false
var LogUtil_instanceFailed = false
proc instance*(t: typedesc[LogUtil]): LogUtil =
    if not LogUtil_instanceSet:
        LogUtil_instanceSet = true
        try:
            LogUtil_instanceValue = newLogUtil()
        except JException:
            LogUtil_instanceFailed = true
            raise
    elif LogUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogUtil")
    LogUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogUtil(this: LogUtil) =
    this.logFormatUtil = LogFormatUtil.getInstance()
    discard

proc getInstance*(t: typedesc[LogUtil]): LogUtil {.discardable.} =
        return LogUtil.instance

proc initLogUtil*(this: LogUtil) =
        this.initFieldsLogUtil()
        discard

proc newLogUtil*(): LogUtil =
    result = jnewNamed(LogUtil(), "org.allbinary.logic.communication.log.LogUtil")
    initLogUtil(result)

method putL*(this: LogUtil, log: Log) {.base.} =
        let specialMessage: string = log.getSpecialMessage()
        let anyType: JObject = log.getObject()
        let functionName: string = log.getFunctionName()
        let exception: JObject = log.getThrowable()
        this.put(specialMessage, anyType, functionName, exception)

method putF*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string) {.base.} =
        var className: string = CommonStrings.getInstance().EMPTY
        if (not jIsNil(jClassName(anyType))):
            className = jNewString(newStringMaker().append(jClassName(anyType)).append(CommonSeps.getInstance().COLON).append(Integer.toHexString(TsUtil.getInstance().hashCode(anyType))).toString())
        let message: string = this.logFormatUtil.getS(className, functionName, specialMessage)
        echo jstr(LogUtil.LOG_SUCCESSPrivate)
        echo jstr(message)

method putFS*(this: LogUtil, specialMessage: string, className: string, functionName: string) {.base.} =
        var className = className
        className = jNewString(newStringMaker().append(className).append(CommonSeps.getInstance().COLON).append(Integer.toHexString(TsUtil.getInstance().hashCode(this.anyType))).toString())
        let message: string = this.logFormatUtil.getS(className, functionName, specialMessage)
        echo jstr(LogUtil.LOG_SUCCESSPrivate)
        echo jstr(message)

method put*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string, exception: JObject) {.base.} =
        var className: string = CommonStrings.getInstance().EMPTY
        if (not jIsNil(jClassName(anyType))):
            className = jNewString(newStringMaker().append(jClassName(anyType)).append(CommonSeps.getInstance().COLON).append(Integer.toHexString(TsUtil.getInstance().hashCode(anyType))).toString())
        let message: string = this.logFormatUtil.get(className, functionName, specialMessage, exception)
        echo jstr(LogUtil.LOG_SUCCESSPrivate)
        echo jstr(message)

when defined(jStaticCheck):
    proc jStaticCheckLogUtil() {.used.} =
        discard LogUtil.getInstance()
        discard LogUtil.instance


when defined(jClinits):
    proc jclinitLogUtil*() =
        discard LogUtil.instance


