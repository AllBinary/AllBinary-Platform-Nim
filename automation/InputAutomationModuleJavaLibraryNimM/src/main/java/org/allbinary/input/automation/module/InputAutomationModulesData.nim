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
# package org.allbinary.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InputAutomationModulesData* = ref object of JObject

proc newInputAutomationModulesData*(): InputAutomationModulesData
proc initInputAutomationModulesData*(this: InputAutomationModulesData)

var InputAutomationModulesData_NAMEValue: string
var InputAutomationModulesData_NAMESet = false
var InputAutomationModulesData_NAMEFailed = false
proc NAME*(t: typedesc[InputAutomationModulesData]): string =
    if not InputAutomationModulesData_NAMESet:
        InputAutomationModulesData_NAMESet = true
        try:
            InputAutomationModulesData_NAMEValue = "INPUT_AUTOMATION_MODULES"
        except JException:
            InputAutomationModulesData_NAMEFailed = true
            raise
    elif InputAutomationModulesData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationModulesData")
    InputAutomationModulesData_NAMEValue
proc `NAME=`*(t: typedesc[InputAutomationModulesData], value: string) =
    InputAutomationModulesData_NAMESet = true
    InputAutomationModulesData_NAMEValue = value



proc initInputAutomationModulesData*(this: InputAutomationModulesData) =
        discard
        discard

proc newInputAutomationModulesData*(): InputAutomationModulesData =
    result = jnewNamed(InputAutomationModulesData(), "org.allbinary.input.automation.module.InputAutomationModulesData")
    initInputAutomationModulesData(result)

