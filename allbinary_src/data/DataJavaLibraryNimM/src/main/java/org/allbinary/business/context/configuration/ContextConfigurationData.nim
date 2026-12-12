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
# package org.allbinary.business.context.configuration

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ContextConfigurationData* = ref object of JObject
        NAME*: string
        UNCRYPTED_EXTENSION*: string
        ENCRYPTED_EXTENSION*: string

proc newContextConfigurationData*(): ContextConfigurationData
proc initContextConfigurationData*(this: ContextConfigurationData)
proc getInstance*(t: typedesc[ContextConfigurationData]): ContextConfigurationData {.discardable.}

import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule

var ContextConfigurationData_instanceValue: ContextConfigurationData
var ContextConfigurationData_instanceSet = false
var ContextConfigurationData_instanceFailed = false
proc instance*(t: typedesc[ContextConfigurationData]): ContextConfigurationData =
    if not ContextConfigurationData_instanceSet:
        ContextConfigurationData_instanceSet = true
        try:
            ContextConfigurationData_instanceValue = newContextConfigurationData()
        except JException:
            ContextConfigurationData_instanceFailed = true
            raise
    elif ContextConfigurationData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ContextConfigurationData")
    ContextConfigurationData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsContextConfigurationData(this: ContextConfigurationData) =
    this.NAME = "CONTEXT_CONFIGURATION_NAME"
    this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION
    this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION
    discard

proc getInstance*(t: typedesc[ContextConfigurationData]): ContextConfigurationData {.discardable.} =
        return ContextConfigurationData.instance

proc initContextConfigurationData*(this: ContextConfigurationData) =
        this.initFieldsContextConfigurationData()
        discard

proc newContextConfigurationData*(): ContextConfigurationData =
    result = jnewNamed(ContextConfigurationData(), "org.allbinary.business.context.configuration.ContextConfigurationData")
    initContextConfigurationData(result)

when defined(jStaticCheck):
    proc jStaticCheckContextConfigurationData() {.used.} =
        discard ContextConfigurationData.getInstance()
        discard ContextConfigurationData.instance


when defined(jClinits):
    proc jclinitContextConfigurationData*() =
        discard ContextConfigurationData.instance


