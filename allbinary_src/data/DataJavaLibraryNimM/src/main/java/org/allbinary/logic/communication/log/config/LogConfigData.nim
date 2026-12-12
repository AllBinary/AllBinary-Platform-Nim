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

type
    LogConfigData* = ref object of JObject
        NAME*: string
        DESCRIPTION*: string
        FILE*: string

proc newLogConfigData*(): LogConfigData
proc initLogConfigData*(this: LogConfigData)
proc getInstance*(t: typedesc[LogConfigData]): LogConfigData {.discardable.}


var LogConfigData_instanceValue: LogConfigData
var LogConfigData_instanceSet = false
var LogConfigData_instanceFailed = false
proc instance*(t: typedesc[LogConfigData]): LogConfigData =
    if not LogConfigData_instanceSet:
        LogConfigData_instanceSet = true
        try:
            LogConfigData_instanceValue = newLogConfigData()
        except JException:
            LogConfigData_instanceFailed = true
            raise
    elif LogConfigData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigData")
    LogConfigData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogConfigData(this: LogConfigData) =
    this.NAME = "LOG_CONFIG_NAME"
    this.DESCRIPTION = "LOG_CONFIG_DESCRIPTION"
    this.FILE = "LOG_CONFIG_FILE"
    discard

proc getInstance*(t: typedesc[LogConfigData]): LogConfigData {.discardable.} =
        return LogConfigData.instance

proc initLogConfigData*(this: LogConfigData) =
        this.initFieldsLogConfigData()
        discard

proc newLogConfigData*(): LogConfigData =
    result = jnewNamed(LogConfigData(), "org.allbinary.logic.communication.log.config.LogConfigData")
    initLogConfigData(result)

when defined(jStaticCheck):
    proc jStaticCheckLogConfigData() {.used.} =
        discard LogConfigData.getInstance()
        discard LogConfigData.instance


when defined(jClinits):
    proc jclinitLogConfigData*() =
        discard LogConfigData.instance


