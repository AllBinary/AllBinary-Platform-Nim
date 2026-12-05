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
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule

type
    TimeIntervalActionScriptConditionInterface* = ref object of JObject

proc newTimeIntervalActionScriptConditionInterface*(): TimeIntervalActionScriptConditionInterface = TimeIntervalActionScriptConditionInterface()



method getTimeDelayHelper*(this: TimeIntervalActionScriptConditionInterface): TimeDelayHelper {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeDelayHelper")

method log*(this: TimeIntervalActionScriptConditionInterface) {.base.} =
        raise newJException("AbstractMethodError", "log")

