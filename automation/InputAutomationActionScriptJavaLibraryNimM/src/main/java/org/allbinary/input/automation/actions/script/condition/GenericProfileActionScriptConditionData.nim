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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GenericProfileActionScriptConditionData* = ref object of JObject

proc newGenericProfileActionScriptConditionData*(): GenericProfileActionScriptConditionData
proc initGenericProfileActionScriptConditionData*(this: GenericProfileActionScriptConditionData)

var GenericProfileActionScriptConditionData_NAMEValue: string
var GenericProfileActionScriptConditionData_NAMESet = false
var GenericProfileActionScriptConditionData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileActionScriptConditionData]): string =
    if not GenericProfileActionScriptConditionData_NAMESet:
        GenericProfileActionScriptConditionData_NAMESet = true
        try:
            GenericProfileActionScriptConditionData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME"
        except JException:
            GenericProfileActionScriptConditionData_NAMEFailed = true
            raise
    elif GenericProfileActionScriptConditionData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionScriptConditionData")
    GenericProfileActionScriptConditionData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionScriptConditionData], value: string) =
    GenericProfileActionScriptConditionData_NAMESet = true
    GenericProfileActionScriptConditionData_NAMEValue = value



proc initGenericProfileActionScriptConditionData*(this: GenericProfileActionScriptConditionData) =
        discard
        discard

proc newGenericProfileActionScriptConditionData*(): GenericProfileActionScriptConditionData =
    result = jnewNamed(GenericProfileActionScriptConditionData(), "org.allbinary.input.automation.actions.script.condition.GenericProfileActionScriptConditionData")
    initGenericProfileActionScriptConditionData(result)

