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
import java/util/logging/Level as LevelModule
export LevelModule
import java/util/logging/Logger as LoggerModule
export LoggerModule
import org/allbinary/logic/communication/log/LogFormatUtil as LogFormatUtilModule
export LogFormatUtilModule
import org/allbinary/logic/communication/log/Log as LogModule
export LogModule

#ActualPlatform
type
    LogUtil* = ref object of JObject
        logger*: Logger
        logFormatUtil*: LogFormatUtil

proc newLogUtil*(): LogUtil
proc initLogUtil*(this: LogUtil)
proc getInstance*(t: typedesc[LogUtil]): LogUtil {.discardable.}
method putL*(this: LogUtil, log: Log) {.base.}
method putF*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string) {.base.}
method putFS*(this: LogUtil, specialMessage: string, className: string, functionName: string) {.base.}
method put*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string, exception: JObject) {.base.}
method putS*(this: LogUtil, specialMessage: string, className: string, functionName: string, exception: JObject) {.base.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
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
    this.logger = Logger.getLogger("LogUtil".getName())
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
        this.put(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT)

method putFS*(this: LogUtil, specialMessage: string, className: string, functionName: string) {.base.} =
        this.putS(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT)

method put*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string, exception: JObject) {.base.} =
        try:
            var className: string = CommonStrings.getInstance().EMPTY
            let clazz: string = jClassName(anyType)
            if (not jIsNil(clazz)):
                className = clazz
            let message: string = this.logFormatUtil.getS(className, functionName, specialMessage)
            if (not jIsNil(exception)):
                this.logger.log(Level.SEVERE, message, exception)
                discard
            else:
                this.logger.log(Level.INFO, message)
        except CatchableError as jcaught:
            discard

method putS*(this: LogUtil, specialMessage: string, className: string, functionName: string, exception: JObject) {.base.} =
        try:
            let message: string = this.logFormatUtil.getS(className, functionName, specialMessage)
            if (not jIsNil(exception)):
                this.logger.log(Level.SEVERE, message, exception)
                discard
            else:
                this.logger.log(Level.INFO, message)
        except CatchableError as jcaught:
            discard

when defined(jStaticCheck):
    proc jStaticCheckLogUtil() {.used.} =
        discard LogUtil.getInstance()
        discard LogUtil.instance


when defined(jClinits):
    proc jclinitLogUtil*() =
        discard LogUtil.instance


