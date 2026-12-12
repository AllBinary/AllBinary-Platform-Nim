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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    LogConfigType* = ref object of JObject
        logUtil*: LogUtil
        name*: string
        description*: string

proc newLogConfigType*(name: string, description: string): LogConfigType
proc initLogConfigType*(this: LogConfigType, name: string, description: string)
method getName*(this: LogConfigType): string {.base, discardable.}
method getDescription*(this: LogConfigType): string {.base, discardable.}
method setName*(this: LogConfigType, value: string) {.base.}
method setDescription*(this: LogConfigType, value: string) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var LogConfigType_availableLogConfigTypesValue: BasicArrayList
var LogConfigType_availableLogConfigTypesSet = false
var LogConfigType_availableLogConfigTypesFailed = false
proc availableLogConfigTypes*(t: typedesc[LogConfigType]): BasicArrayList =
    if not LogConfigType_availableLogConfigTypesSet:
        LogConfigType_availableLogConfigTypesSet = true
        try:
            LogConfigType_availableLogConfigTypesValue = newBasicArrayListD()
        except JException:
            LogConfigType_availableLogConfigTypesFailed = true
            raise
    elif LogConfigType_availableLogConfigTypesFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigType")
    LogConfigType_availableLogConfigTypesValue
proc `availableLogConfigTypes=`*(t: typedesc[LogConfigType], value: BasicArrayList) =
    LogConfigType_availableLogConfigTypesSet = true
    LogConfigType_availableLogConfigTypesValue = value


# Java field initializers run after the base initializer
proc initFieldsLogConfigType(this: LogConfigType) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initLogConfigType*(this: LogConfigType, name: string, description: string) =
        this.initFieldsLogConfigType()
        this.name = name
        this.description = description
        LogConfigType.availableLogConfigTypes.add(this)

proc newLogConfigType*(name: string, description: string): LogConfigType =
    result = jnewNamed(LogConfigType(), "org.allbinary.logic.communication.log.config.type.LogConfigType")
    initLogConfigType(result, name, description)

method getName*(this: LogConfigType): string {.base, discardable.} =
        return this.name

method getDescription*(this: LogConfigType): string {.base, discardable.} =
        return this.description

method setName*(this: LogConfigType, value: string) {.base.} =
        this.name = value

method setDescription*(this: LogConfigType, value: string) {.base.} =
        this.description = value

when defined(jStaticCheck):
    proc jStaticCheckLogConfigType() {.used.} =
        discard LogConfigType.availableLogConfigTypes


when defined(jClinits):
    proc jclinitLogConfigType*() =
        discard LogConfigType.availableLogConfigTypes


