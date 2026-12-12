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
# package org.allbinary.input.automation.actions.script.condition.processors

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GenericProfileActionScriptProcessorData* = ref object of JObject

proc newGenericProfileActionScriptProcessorData*(): GenericProfileActionScriptProcessorData
proc initGenericProfileActionScriptProcessorData*(this: GenericProfileActionScriptProcessorData)

var GenericProfileActionScriptProcessorData_NAMEValue: string
var GenericProfileActionScriptProcessorData_NAMESet = false
var GenericProfileActionScriptProcessorData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileActionScriptProcessorData]): string =
    if not GenericProfileActionScriptProcessorData_NAMESet:
        GenericProfileActionScriptProcessorData_NAMESet = true
        try:
            GenericProfileActionScriptProcessorData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME"
        except JException:
            GenericProfileActionScriptProcessorData_NAMEFailed = true
            raise
    elif GenericProfileActionScriptProcessorData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionScriptProcessorData")
    GenericProfileActionScriptProcessorData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionScriptProcessorData], value: string) =
    GenericProfileActionScriptProcessorData_NAMESet = true
    GenericProfileActionScriptProcessorData_NAMEValue = value



proc initGenericProfileActionScriptProcessorData*(this: GenericProfileActionScriptProcessorData) =
        discard
        discard

proc newGenericProfileActionScriptProcessorData*(): GenericProfileActionScriptProcessorData =
    result = jnewNamed(GenericProfileActionScriptProcessorData(), "org.allbinary.input.automation.actions.script.condition.processors.GenericProfileActionScriptProcessorData")
    initGenericProfileActionScriptProcessorData(result)

