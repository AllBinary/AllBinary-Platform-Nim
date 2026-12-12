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
    AlwaysActionScriptConditionData* = ref object of JObject

proc newAlwaysActionScriptConditionData*(): AlwaysActionScriptConditionData
proc initAlwaysActionScriptConditionData*(this: AlwaysActionScriptConditionData)

var AlwaysActionScriptConditionData_NAMEValue: string
var AlwaysActionScriptConditionData_NAMESet = false
var AlwaysActionScriptConditionData_NAMEFailed = false
proc NAME*(t: typedesc[AlwaysActionScriptConditionData]): string =
    if not AlwaysActionScriptConditionData_NAMESet:
        AlwaysActionScriptConditionData_NAMESet = true
        try:
            AlwaysActionScriptConditionData_NAMEValue = "ALWAYS_ACTION_CONDITION_NAME"
        except JException:
            AlwaysActionScriptConditionData_NAMEFailed = true
            raise
    elif AlwaysActionScriptConditionData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AlwaysActionScriptConditionData")
    AlwaysActionScriptConditionData_NAMEValue
proc `NAME=`*(t: typedesc[AlwaysActionScriptConditionData], value: string) =
    AlwaysActionScriptConditionData_NAMESet = true
    AlwaysActionScriptConditionData_NAMEValue = value

var AlwaysActionScriptConditionData_IS_ONValue: string
var AlwaysActionScriptConditionData_IS_ONSet = false
var AlwaysActionScriptConditionData_IS_ONFailed = false
proc IS_ON*(t: typedesc[AlwaysActionScriptConditionData]): string =
    if not AlwaysActionScriptConditionData_IS_ONSet:
        AlwaysActionScriptConditionData_IS_ONSet = true
        try:
            AlwaysActionScriptConditionData_IS_ONValue = "ALWAYS_ACTION_CONDITION_IS_ON"
        except JException:
            AlwaysActionScriptConditionData_IS_ONFailed = true
            raise
    elif AlwaysActionScriptConditionData_IS_ONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AlwaysActionScriptConditionData")
    AlwaysActionScriptConditionData_IS_ONValue
proc `IS_ON=`*(t: typedesc[AlwaysActionScriptConditionData], value: string) =
    AlwaysActionScriptConditionData_IS_ONSet = true
    AlwaysActionScriptConditionData_IS_ONValue = value



proc initAlwaysActionScriptConditionData*(this: AlwaysActionScriptConditionData) =
        discard
        discard

proc newAlwaysActionScriptConditionData*(): AlwaysActionScriptConditionData =
    result = jnewNamed(AlwaysActionScriptConditionData(), "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData")
    initAlwaysActionScriptConditionData(result)

