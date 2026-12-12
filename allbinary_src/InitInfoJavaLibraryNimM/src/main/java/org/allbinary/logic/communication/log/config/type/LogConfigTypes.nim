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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/log/config/type/LogConfigType as LogConfigTypeModule
export LogConfigTypeModule

type
    LogConfigTypes* = ref object of JObject

proc newLogConfigTypes*(): LogConfigTypes
proc initLogConfigTypes*(this: LogConfigTypes)
proc init*(t: typedesc[LogConfigTypes])
proc getInstance*(t: typedesc[LogConfigTypes], node: Node): LogConfigType {.discardable.}

var LogConfigTypes_JSP_ERROR_NO_FUNCTIONValue: string
var LogConfigTypes_JSP_ERROR_NO_FUNCTIONSet = false
var LogConfigTypes_JSP_ERROR_NO_FUNCTIONFailed = false
proc JSP_ERROR_NO_FUNCTION*(t: typedesc[LogConfigTypes]): string =
    when defined(jClinits):
        if jStaticBlockFailed("LogConfigTypes"):
            raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypes")
    if not LogConfigTypes_JSP_ERROR_NO_FUNCTIONSet:
        LogConfigTypes_JSP_ERROR_NO_FUNCTIONSet = true
        try:
            LogConfigTypes_JSP_ERROR_NO_FUNCTIONValue = "in JSP Not In Function"
        except JException:
            LogConfigTypes_JSP_ERROR_NO_FUNCTIONFailed = true
            raise
    elif LogConfigTypes_JSP_ERROR_NO_FUNCTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypes")
    LogConfigTypes_JSP_ERROR_NO_FUNCTIONValue

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/communication/log/config/LoggingInitInfo as LoggingInitInfoModule
export LoggingInitInfoModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeData as LogConfigTypeDataModule
export LogConfigTypeDataModule

var LogConfigTypes_LOGGINGValue: BasicArrayList
var LogConfigTypes_LOGGINGSet = false
var LogConfigTypes_LOGGINGFailed = false
proc LOGGING*(t: typedesc[LogConfigTypes]): BasicArrayList =
    when defined(jClinits):
        if jStaticBlockFailed("LogConfigTypes"):
            raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypes")
    if not LogConfigTypes_LOGGINGSet:
        LogConfigTypes_LOGGINGSet = true
        try:
            LogConfigTypes_LOGGINGValue = newBasicArrayListD()
        except JException:
            LogConfigTypes_LOGGINGFailed = true
            raise
    elif LogConfigTypes_LOGGINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypes")
    LogConfigTypes_LOGGINGValue
proc `LOGGING=`*(t: typedesc[LogConfigTypes], value: BasicArrayList) =
    LogConfigTypes_LOGGINGSet = true
    LogConfigTypes_LOGGINGValue = value


# Java initializer: call it from the static field getters or the init proc
proc staticInitializerLogConfigTypes() =
        LogConfigTypes.init()
jStaticBlock("LogConfigTypes"):
    staticInitializerLogConfigTypes()


proc initLogConfigTypes*(this: LogConfigTypes) =
        discard
        discard

proc newLogConfigTypes*(): LogConfigTypes =
    result = jnewNamed(LogConfigTypes(), "org.allbinary.logic.communication.log.config.type.LogConfigTypes")
    initLogConfigTypes(result)

proc init*(t: typedesc[LogConfigTypes]) =
        try:
            PreLogUtil.put("Initialize LogconfigTypes", "LogConfigTypes", "init()")
            LogConfigTypeFactory.getInstance()
            let loggingInitInfo: LoggingInitInfo = newLoggingInitInfo()
            let logConfigTypeVector: BasicArrayList = loggingInitInfo.getTypeList()
            PreLogUtil.put(jstr("Number Of Log Configs: ") & jstr(loggingInitInfo.getNumberOfLogConfigs()), "LogConfigTypes", "init()")
            PreLogUtil.put(jstr("Number Of Log Config Type Names: ") & jstr(logConfigTypeVector.size()), "LogConfigTypes", "init()")
            LogConfigTypes.LOGGING.addAllList(logConfigTypeVector)
            LogConfigTypes.LOGGING.add(LogConfigTypeFactory.getInstance().NETBEANS_MODULE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putSE("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", e)

proc getInstance*(t: typedesc[LogConfigTypes], node: Node): LogConfigType {.discardable.} =
        let nameValueNode: Node = DomSearchHelper.getNode(LogConfigTypeData.getInstance().NAME, node.getChildNodes())
        let name: string = DomNodeHelper.getTextNodeValue(nameValueNode)
        let descriptionValueNode: Node = DomSearchHelper.getNodeNoThrow(LogConfigTypeData.getInstance().DESCRIPTION, node.getChildNodes())
        if (not jIsNil(descriptionValueNode)):
            let description: string = DomNodeHelper.getTextNodeValue(descriptionValueNode)
        let availableLogConfigTypes: BasicArrayList = LogConfigType.availableLogConfigTypes
        let size: int32 = availableLogConfigTypes.size()
        var logConfigType: LogConfigType = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                logConfigType = LogConfigType(JObject(availableLogConfigTypes.get(index)))
                if logConfigType.getName().compareTo(name) == 0:
                    return logConfigType
        raise newJException("Exception", jstr("No Such LogConfigType: ") & jstr(name))

when defined(jStaticCheck):
    proc jStaticCheckLogConfigTypes() {.used.} =
        LogConfigTypes.init()
        discard LogConfigTypes.getInstance(default(Node))
        discard LogConfigTypes.LOGGING


when defined(jClinits):
    proc jclinitLogConfigTypes*() =
        discard LogConfigTypes.LOGGING


