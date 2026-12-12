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
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/logic/communication/log/Log as LogModule
export LogModule

#ActualPlatform
type
    LogUtil* = ref object of JObject
        MESSAGE*: string
        isFirstException*: bool
        timeDelayHelper*: TimeDelayHelper
        abeClientInformation*: AbeClientInformationInterface
        stringBuffer*: StringMaker

proc newLogUtil*(): LogUtil
proc initLogUtil*(this: LogUtil)
proc getInstance*(t: typedesc[LogUtil]): LogUtil {.discardable.}
method putL*(this: LogUtil, log: Log) {.base.}
method putF*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string) {.base.}
method putFS*(this: LogUtil, specialMessage: string, className: string, functionName: string) {.base.}
method put*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string, exception: JObject) {.base.}

import org/apache/xmlrpc/XmlRpcException as XmlRpcExceptionModule
export XmlRpcExceptionModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/canvas/SpecialMessageUtil as SpecialMessageUtilModule
export SpecialMessageUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/logic/communication/log/LogFormatUtil as LogFormatUtilModule
export LogFormatUtilModule
import org/allbinary/logic/communication/log/XmlRpcRemoteLogClient as XmlRpcRemoteLogClientModule
export XmlRpcRemoteLogClientModule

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
    this.MESSAGE = "message"
    this.isFirstException = true
    this.timeDelayHelper = newTimeDelayHelper(200000)
    
    this.stringBuffer = newStringMaker()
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
        if (jIsNil(log)):
            return
        let specialMessage: string = log.getSpecialMessage()
        let anyType: JObject = log.getObject()
        let functionName: string = log.getFunctionName()
        let exception: JObject = log.getThrowable()
        this.put(specialMessage, anyType, functionName, exception)

method putF*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string) {.base.} =
        discard

method putFS*(this: LogUtil, specialMessage: string, className: string, functionName: string) {.base.} =
        discard

method put*(this: LogUtil, specialMessage: string, anyType: JObject, functionName: string, exception: JObject) {.base.} =
        if (not jIsNil(exception)):
            if jClassName(exception).compareTo("XmlRpcException".getName()) == 0:
                return
            if jClassName(exception).compareTo("IOException".getName()) == 0:
                return
            if this.isFirstException or this.timeDelayHelper.isTimeTNT():
                var className: string = CommonStrings.getInstance().EMPTY
                this.isFirstException = false
                if (not jIsNil(anyType)) and (not jIsNil(jClassName(anyType))):
                    className = jNewString(jClassName(anyType))
                let message: string = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
                try:
                    echo jstr("Eeeek")
                    if (jIsNil(this.abeClientInformation)):
                        raise newJException("RuntimeException", "")
                    let hashtable: ABHashtable = this.abeClientInformation.toHashtable()
                    this.stringBuffer.delete(0, this.stringBuffer.length())
                    this.stringBuffer.append(message)
                    this.stringBuffer.append(CommonSeps.getInstance().SPACE)
                    this.stringBuffer.append(SpecialMessageUtil.getInstance().get())
                    hashtable.put(this.MESSAGE, this.stringBuffer.toString())
                    newXmlRpcRemoteLogClient(this.abeClientInformation).get(hashtable)
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    echo jstr("Exception")
                    e.printStackTrace()

when defined(jStaticCheck):
    proc jStaticCheckLogUtil() {.used.} =
        discard LogUtil.getInstance()
        discard LogUtil.instance


when defined(jClinits):
    proc jclinitLogUtil*() =
        discard LogUtil.instance


