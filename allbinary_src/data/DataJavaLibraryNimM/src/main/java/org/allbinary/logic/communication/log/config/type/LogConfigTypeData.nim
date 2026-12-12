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
# package org.allbinary.logic.communication.log.config.type

{.warning[UnusedImport]: off.}
import allbinary_java

type
    LogConfigTypeData* = ref object of JObject
        NAME*: string
        DESCRIPTION*: string

proc newLogConfigTypeData*(): LogConfigTypeData
proc initLogConfigTypeData*(this: LogConfigTypeData)
proc getInstance*(t: typedesc[LogConfigTypeData]): LogConfigTypeData {.discardable.}


var LogConfigTypeData_instanceValue: LogConfigTypeData
var LogConfigTypeData_instanceSet = false
var LogConfigTypeData_instanceFailed = false
proc instance*(t: typedesc[LogConfigTypeData]): LogConfigTypeData =
    if not LogConfigTypeData_instanceSet:
        LogConfigTypeData_instanceSet = true
        try:
            LogConfigTypeData_instanceValue = newLogConfigTypeData()
        except JException:
            LogConfigTypeData_instanceFailed = true
            raise
    elif LogConfigTypeData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypeData")
    LogConfigTypeData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogConfigTypeData(this: LogConfigTypeData) =
    this.NAME = "LOG_CONFIG_TYPE_NAME"
    this.DESCRIPTION = "LOG_CONFIG_TYPE_DESCRIPTION"
    discard

proc getInstance*(t: typedesc[LogConfigTypeData]): LogConfigTypeData {.discardable.} =
        return LogConfigTypeData.instance

proc initLogConfigTypeData*(this: LogConfigTypeData) =
        this.initFieldsLogConfigTypeData()
        discard

proc newLogConfigTypeData*(): LogConfigTypeData =
    result = jnewNamed(LogConfigTypeData(), "org.allbinary.logic.communication.log.config.type.LogConfigTypeData")
    initLogConfigTypeData(result)

when defined(jStaticCheck):
    proc jStaticCheckLogConfigTypeData() {.used.} =
        discard LogConfigTypeData.getInstance()
        discard LogConfigTypeData.instance


when defined(jClinits):
    proc jclinitLogConfigTypeData*() =
        discard LogConfigTypeData.instance


