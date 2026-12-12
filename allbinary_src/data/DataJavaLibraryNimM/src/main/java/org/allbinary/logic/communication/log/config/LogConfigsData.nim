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
    LogConfigsData* = ref object of JObject
        NAME*: string

proc newLogConfigsData*(): LogConfigsData
proc getInstance*(t: typedesc[LogConfigsData]): LogConfigsData {.discardable.}


var LogConfigsData_instanceValue: LogConfigsData
var LogConfigsData_instanceSet = false
var LogConfigsData_instanceFailed = false
proc instance*(t: typedesc[LogConfigsData]): LogConfigsData =
    if not LogConfigsData_instanceSet:
        LogConfigsData_instanceSet = true
        try:
            LogConfigsData_instanceValue = newLogConfigsData()
        except JException:
            LogConfigsData_instanceFailed = true
            raise
    elif LogConfigsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigsData")
    LogConfigsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogConfigsData(this: LogConfigsData) =
    this.NAME = "LOG_CONFIGS_NAME"
    discard

proc initLogConfigsData*(this: LogConfigsData) =
    this.initFieldsLogConfigsData()

proc newLogConfigsData*(): LogConfigsData =
    result = jnewNamed(LogConfigsData(), "org.allbinary.logic.communication.log.config.LogConfigsData")
    initLogConfigsData(result)

proc getInstance*(t: typedesc[LogConfigsData]): LogConfigsData {.discardable.} =
        return LogConfigsData.instance

when defined(jStaticCheck):
    proc jStaticCheckLogConfigsData() {.used.} =
        discard LogConfigsData.getInstance()
        discard LogConfigsData.instance


when defined(jClinits):
    proc jclinitLogConfigsData*() =
        discard LogConfigsData.instance


