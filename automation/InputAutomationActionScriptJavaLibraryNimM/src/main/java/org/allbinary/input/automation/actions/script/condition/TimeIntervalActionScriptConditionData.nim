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
    TimeIntervalActionScriptConditionData* = ref object of JObject

proc newTimeIntervalActionScriptConditionData*(): TimeIntervalActionScriptConditionData
proc initTimeIntervalActionScriptConditionData*(this: TimeIntervalActionScriptConditionData)

var TimeIntervalActionScriptConditionData_NAMEValue: string
var TimeIntervalActionScriptConditionData_NAMESet = false
var TimeIntervalActionScriptConditionData_NAMEFailed = false
proc NAME*(t: typedesc[TimeIntervalActionScriptConditionData]): string =
    if not TimeIntervalActionScriptConditionData_NAMESet:
        TimeIntervalActionScriptConditionData_NAMESet = true
        try:
            TimeIntervalActionScriptConditionData_NAMEValue = "TIME_INTERVAL_ACTION_CONDITION_NAME"
        except JException:
            TimeIntervalActionScriptConditionData_NAMEFailed = true
            raise
    elif TimeIntervalActionScriptConditionData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TimeIntervalActionScriptConditionData")
    TimeIntervalActionScriptConditionData_NAMEValue
proc `NAME=`*(t: typedesc[TimeIntervalActionScriptConditionData], value: string) =
    TimeIntervalActionScriptConditionData_NAMESet = true
    TimeIntervalActionScriptConditionData_NAMEValue = value

var TimeIntervalActionScriptConditionData_TIMEValue: string
var TimeIntervalActionScriptConditionData_TIMESet = false
var TimeIntervalActionScriptConditionData_TIMEFailed = false
proc TIME*(t: typedesc[TimeIntervalActionScriptConditionData]): string =
    if not TimeIntervalActionScriptConditionData_TIMESet:
        TimeIntervalActionScriptConditionData_TIMESet = true
        try:
            TimeIntervalActionScriptConditionData_TIMEValue = "TIME_INTERVAL_ACTION_CONDITION_TIME"
        except JException:
            TimeIntervalActionScriptConditionData_TIMEFailed = true
            raise
    elif TimeIntervalActionScriptConditionData_TIMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TimeIntervalActionScriptConditionData")
    TimeIntervalActionScriptConditionData_TIMEValue
proc `TIME=`*(t: typedesc[TimeIntervalActionScriptConditionData], value: string) =
    TimeIntervalActionScriptConditionData_TIMESet = true
    TimeIntervalActionScriptConditionData_TIMEValue = value



proc initTimeIntervalActionScriptConditionData*(this: TimeIntervalActionScriptConditionData) =
        discard
        discard

proc newTimeIntervalActionScriptConditionData*(): TimeIntervalActionScriptConditionData =
    result = jnewNamed(TimeIntervalActionScriptConditionData(), "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData")
    initTimeIntervalActionScriptConditionData(result)

