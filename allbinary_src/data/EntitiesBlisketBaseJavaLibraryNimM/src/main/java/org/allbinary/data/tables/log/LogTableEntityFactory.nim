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
# package org.allbinary.data.tables.log

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/log/LogTableEntity as LogTableEntityModule
export LogTableEntityModule

type
    LogTableEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newLogTableEntityFactory*(): LogTableEntityFactory
proc initLogTableEntityFactory*(this: LogTableEntityFactory)
proc getInstance*(t: typedesc[LogTableEntityFactory]): LogTableEntityFactory {.discardable.}
method getLogTableEntityInstance*(this: LogTableEntityFactory): LogTableEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var LogTableEntityFactory_instanceValue: LogTableEntityFactory
var LogTableEntityFactory_instanceSet = false
var LogTableEntityFactory_instanceFailed = false
proc instance*(t: typedesc[LogTableEntityFactory]): LogTableEntityFactory =
    if not LogTableEntityFactory_instanceSet:
        LogTableEntityFactory_instanceSet = true
        try:
            LogTableEntityFactory_instanceValue = newLogTableEntityFactory()
        except JException:
            LogTableEntityFactory_instanceFailed = true
            raise
    elif LogTableEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogTableEntityFactory")
    LogTableEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogTableEntityFactory(this: LogTableEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[LogTableEntityFactory]): LogTableEntityFactory {.discardable.} =
        return LogTableEntityFactory.instance

proc initLogTableEntityFactory*(this: LogTableEntityFactory) =
        this.initFieldsLogTableEntityFactory()
        discard

proc newLogTableEntityFactory*(): LogTableEntityFactory =
    result = jnewNamed(LogTableEntityFactory(), "org.allbinary.data.tables.log.LogTableEntityFactory")
    initLogTableEntityFactory(result)

method getLogTableEntityInstance*(this: LogTableEntityFactory): LogTableEntity {.base, discardable.} =
        try:
            return newLogTableEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckLogTableEntityFactory() {.used.} =
        discard LogTableEntityFactory.getInstance()
        discard LogTableEntityFactory.instance


when defined(jClinits):
    proc jclinitLogTableEntityFactory*() =
        discard LogTableEntityFactory.instance


