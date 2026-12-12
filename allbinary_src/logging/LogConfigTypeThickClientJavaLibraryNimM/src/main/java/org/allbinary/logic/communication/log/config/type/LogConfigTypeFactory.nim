#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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
import org/allbinary/logic/communication/log/config/type/LogConfigType as LogConfigTypeModule
export LogConfigTypeModule

type
    LogConfigTypeFactory* = ref object of JObject
        NO_DESCRIPTION*: string
        OS*: LogConfigType
        FACTORYERROR*: LogConfigType
        FILE*: LogConfigType
        FILEERROR*: LogConfigType
        IDLOGGING*: LogConfigType
        REPLACE*: LogConfigType
        REPLACE_INFO*: LogConfigType
        REPLACEERROR*: LogConfigType

proc newLogConfigTypeFactory*(): LogConfigTypeFactory
proc initLogConfigTypeFactory*(this: LogConfigTypeFactory)
proc getInstance*(t: typedesc[LogConfigTypeFactory]): LogConfigTypeFactory {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var LogConfigTypeFactory_instanceValue: LogConfigTypeFactory
var LogConfigTypeFactory_instanceSet = false
var LogConfigTypeFactory_instanceFailed = false
proc instance*(t: typedesc[LogConfigTypeFactory]): LogConfigTypeFactory =
    if not LogConfigTypeFactory_instanceSet:
        LogConfigTypeFactory_instanceSet = true
        try:
            LogConfigTypeFactory_instanceValue = newLogConfigTypeFactory()
        except JException:
            LogConfigTypeFactory_instanceFailed = true
            raise
    elif LogConfigTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypeFactory")
    LogConfigTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogConfigTypeFactory(this: LogConfigTypeFactory) =
    this.NO_DESCRIPTION = "No Description"
    this.OS = newLogConfigType("Operating System", this.NO_DESCRIPTION)
    this.FACTORYERROR = newLogConfigType("Factory Error", this.NO_DESCRIPTION)
    this.FILE = newLogConfigType("File", this.NO_DESCRIPTION)
    this.FILEERROR = newLogConfigType("File Error", this.NO_DESCRIPTION)
    this.IDLOGGING = newLogConfigType("ID Logging", this.NO_DESCRIPTION)
    this.REPLACE = newLogConfigType("Replace", this.NO_DESCRIPTION)
    this.REPLACE_INFO = newLogConfigType("Replace Info", this.NO_DESCRIPTION)
    this.REPLACEERROR = newLogConfigType("Replace Error", this.NO_DESCRIPTION)
    discard

proc getInstance*(t: typedesc[LogConfigTypeFactory]): LogConfigTypeFactory {.discardable.} =
        return LogConfigTypeFactory.instance

proc initLogConfigTypeFactory*(this: LogConfigTypeFactory) =
        this.initFieldsLogConfigTypeFactory()
        LogConfigTypes.LOGGING.add(this.OS)
        LogConfigTypes.LOGGING.add(this.FACTORYERROR)

proc newLogConfigTypeFactory*(): LogConfigTypeFactory =
    result = jnewNamed(LogConfigTypeFactory(), "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory")
    initLogConfigTypeFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckLogConfigTypeFactory() {.used.} =
        discard LogConfigTypeFactory.getInstance()
        discard LogConfigTypeFactory.instance


when defined(jClinits):
    proc jclinitLogConfigTypeFactory*() =
        discard LogConfigTypeFactory.instance


