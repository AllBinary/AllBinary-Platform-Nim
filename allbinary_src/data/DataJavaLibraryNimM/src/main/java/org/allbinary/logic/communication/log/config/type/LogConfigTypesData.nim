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
    LogConfigTypesData* = ref object of JObject
        NAME*: string
        DESCRIPTION*: string

proc newLogConfigTypesData*(): LogConfigTypesData
proc getInstance*(t: typedesc[LogConfigTypesData]): LogConfigTypesData {.discardable.}


var LogConfigTypesData_instanceValue: LogConfigTypesData
var LogConfigTypesData_instanceSet = false
var LogConfigTypesData_instanceFailed = false
proc instance*(t: typedesc[LogConfigTypesData]): LogConfigTypesData =
    if not LogConfigTypesData_instanceSet:
        LogConfigTypesData_instanceSet = true
        try:
            LogConfigTypesData_instanceValue = newLogConfigTypesData()
        except JException:
            LogConfigTypesData_instanceFailed = true
            raise
    elif LogConfigTypesData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypesData")
    LogConfigTypesData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogConfigTypesData(this: LogConfigTypesData) =
    this.NAME = "LOG_CONFIG_TYPES_NAME"
    this.DESCRIPTION = "LOG_CONFIG_TYPES_DESCRIPTION"
    discard

proc initLogConfigTypesData*(this: LogConfigTypesData) =
    this.initFieldsLogConfigTypesData()

proc newLogConfigTypesData*(): LogConfigTypesData =
    result = jnewNamed(LogConfigTypesData(), "org.allbinary.logic.communication.log.config.type.LogConfigTypesData")
    initLogConfigTypesData(result)

proc getInstance*(t: typedesc[LogConfigTypesData]): LogConfigTypesData {.discardable.} =
        return LogConfigTypesData.instance

when defined(jStaticCheck):
    proc jStaticCheckLogConfigTypesData() {.used.} =
        discard LogConfigTypesData.getInstance()
        discard LogConfigTypesData.instance


when defined(jClinits):
    proc jclinitLogConfigTypesData*() =
        discard LogConfigTypesData.instance


