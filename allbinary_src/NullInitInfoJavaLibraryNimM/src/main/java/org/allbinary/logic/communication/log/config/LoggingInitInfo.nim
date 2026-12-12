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
# package org.allbinary.logic.communication.log.config

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    LoggingInitInfo* = ref object of JObject

proc newLoggingInitInfo*(): LoggingInitInfo
proc initLoggingInitInfo*(this: LoggingInitInfo)
proc write*(t: typedesc[LoggingInitInfo])
proc read*(t: typedesc[LoggingInitInfo])
proc setHasRead*(t: typedesc[LoggingInitInfo], value: bool)
proc updateIfNeeded*(t: typedesc[LoggingInitInfo])
method isValid*(this: LoggingInitInfo): bool {.base, discardable.}
proc set*(t: typedesc[LoggingInitInfo], logConfigInfoList: BasicArrayList)
proc get*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.}
proc getTypeList*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.}
method getNumberOfLogConfigs*(this: LoggingInitInfo): int32 {.base, discardable.}
method toString*(this: LoggingInitInfo): string {.discardable.}

var LoggingInitInfo_hasReadValue: bool
var LoggingInitInfo_hasReadSet = false
var LoggingInitInfo_hasReadFailed = false
proc hasRead*(t: typedesc[LoggingInitInfo]): bool =
    if not LoggingInitInfo_hasReadSet:
        LoggingInitInfo_hasReadSet = true
        try:
            LoggingInitInfo_hasReadValue = false
        except JException:
            LoggingInitInfo_hasReadFailed = true
            raise
    elif LoggingInitInfo_hasReadFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LoggingInitInfo")
    LoggingInitInfo_hasReadValue
proc `hasRead=`*(t: typedesc[LoggingInitInfo], value: bool) =
    LoggingInitInfo_hasReadSet = true
    LoggingInitInfo_hasReadValue = value

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/communication/log/config/LogConfig as LogConfigModule
export LogConfigModule

var LoggingInitInfo_logConfigInfoListValue: BasicArrayList
var LoggingInitInfo_logConfigInfoListSet = false
var LoggingInitInfo_logConfigInfoListFailed = false
proc logConfigInfoList*(t: typedesc[LoggingInitInfo]): BasicArrayList =
    if not LoggingInitInfo_logConfigInfoListSet:
        LoggingInitInfo_logConfigInfoListSet = true
        try:
            LoggingInitInfo_logConfigInfoListValue = nil
        except JException:
            LoggingInitInfo_logConfigInfoListFailed = true
            raise
    elif LoggingInitInfo_logConfigInfoListFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LoggingInitInfo")
    LoggingInitInfo_logConfigInfoListValue
proc `logConfigInfoList=`*(t: typedesc[LoggingInitInfo], value: BasicArrayList) =
    LoggingInitInfo_logConfigInfoListSet = true
    LoggingInitInfo_logConfigInfoListValue = value


proc initLoggingInitInfo*(this: LoggingInitInfo) =
        discard
        discard

proc newLoggingInitInfo*(): LoggingInitInfo =
    result = jnewNamed(LoggingInitInfo(), "org.allbinary.logic.communication.log.config.LoggingInitInfo")
    initLoggingInitInfo(result)

proc write*(t: typedesc[LoggingInitInfo]) =
        try:
            LoggingInitInfo.hasRead = false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc read*(t: typedesc[LoggingInitInfo]) =
        try:
            discard
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc setHasRead*(t: typedesc[LoggingInitInfo], value: bool) =
        LoggingInitInfo.hasRead = value

proc updateIfNeeded*(t: typedesc[LoggingInitInfo]) =
        if (not LoggingInitInfo.hasRead):
            LoggingInitInfo.read()
            LoggingInitInfo.hasRead = true
            if (jIsNil(LoggingInitInfo.logConfigInfoList)):
                raise newJException("Exception", "Read Failed")

method isValid*(this: LoggingInitInfo): bool {.base, discardable.} =
        try:
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

proc set*(t: typedesc[LoggingInitInfo], logConfigInfoList: BasicArrayList) =
        LoggingInitInfo.logConfigInfoList = logConfigInfoList

proc get*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.} =
        LoggingInitInfo.updateIfNeeded()
        return LoggingInitInfo.logConfigInfoList

proc getTypeList*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.} =
        LoggingInitInfo.updateIfNeeded()
        let allLogTypeVector: BasicArrayList = newBasicArrayListD()
        let size: int32 = LoggingInitInfo.logConfigInfoList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let logConfigInfo: LogConfig = LogConfig(JObject(LoggingInitInfo.logConfigInfoList.objectArray[index]))
                let logTypeVector: BasicArrayList = logConfigInfo.getTypeVector()
                if logConfigInfo.isEnabled():
                    allLogTypeVector.addAllList(logTypeVector)
        return allLogTypeVector

method getNumberOfLogConfigs*(this: LoggingInitInfo): int32 {.base, discardable.} =
        return LoggingInitInfo.logConfigInfoList.size()

method toString*(this: LoggingInitInfo): string {.discardable.} =
        try:
            return ""
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return "Error"

when defined(jStaticCheck):
    proc jStaticCheckLoggingInitInfo() {.used.} =
        LoggingInitInfo.write()
        LoggingInitInfo.read()
        LoggingInitInfo.setHasRead(default(bool))
        LoggingInitInfo.updateIfNeeded()
        LoggingInitInfo.set(default(BasicArrayList))
        discard LoggingInitInfo.get()
        discard LoggingInitInfo.getTypeList()
        discard LoggingInitInfo.logConfigInfoList


when defined(jClinits):
    proc jclinitLoggingInitInfo*() =
        discard LoggingInitInfo.logConfigInfoList


