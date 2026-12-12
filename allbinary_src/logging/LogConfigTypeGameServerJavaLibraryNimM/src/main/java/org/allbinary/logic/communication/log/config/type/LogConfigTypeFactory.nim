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
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigType as LogConfigTypeModule
export LogConfigTypeModule

type
    LogConfigTypeFactory* = ref object of JObject
        NO_DESCRIPTION*: string
        INIT_SERVER*: LogConfigType
        LOBBY_SERVER*: LogConfigType
        GAME_SERVER*: LogConfigType
        GAME_SIMULATOR*: LogConfigType
        CUSTOM_TYPES*: LogConfigType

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
    this.INIT_SERVER = newLogConfigType("Init Server", this.NO_DESCRIPTION)
    this.LOBBY_SERVER = newLogConfigType("Lobby Server", this.NO_DESCRIPTION)
    this.GAME_SERVER = newLogConfigType("Game Server", this.NO_DESCRIPTION)
    this.GAME_SIMULATOR = newLogConfigType("Game Simulator", this.NO_DESCRIPTION)
    this.CUSTOM_TYPES = newLogConfigType("Custom Types", this.NO_DESCRIPTION)
    discard

proc getInstance*(t: typedesc[LogConfigTypeFactory]): LogConfigTypeFactory {.discardable.} =
        return LogConfigTypeFactory.instance

proc initLogConfigTypeFactory*(this: LogConfigTypeFactory) =
        this.initFieldsLogConfigTypeFactory()
        LogConfigTypes.LOGGING.add(this.INIT_SERVER)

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


