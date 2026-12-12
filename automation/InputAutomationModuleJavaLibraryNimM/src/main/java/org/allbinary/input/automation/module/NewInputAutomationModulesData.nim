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
    NewInputAutomationModulesData* = ref object of JObject

proc newNewInputAutomationModulesData*(): NewInputAutomationModulesData
proc initNewInputAutomationModulesData*(this: NewInputAutomationModulesData)

var NewInputAutomationModulesData_NAMEValue: string
var NewInputAutomationModulesData_NAMESet = false
var NewInputAutomationModulesData_NAMEFailed = false
proc NAME*(t: typedesc[NewInputAutomationModulesData]): string =
    if not NewInputAutomationModulesData_NAMESet:
        NewInputAutomationModulesData_NAMESet = true
        try:
            NewInputAutomationModulesData_NAMEValue = "NEW_INPUT_AUTOMATION_MODULES"
        except JException:
            NewInputAutomationModulesData_NAMEFailed = true
            raise
    elif NewInputAutomationModulesData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NewInputAutomationModulesData")
    NewInputAutomationModulesData_NAMEValue
proc `NAME=`*(t: typedesc[NewInputAutomationModulesData], value: string) =
    NewInputAutomationModulesData_NAMESet = true
    NewInputAutomationModulesData_NAMEValue = value



proc initNewInputAutomationModulesData*(this: NewInputAutomationModulesData) =
        discard
        discard

proc newNewInputAutomationModulesData*(): NewInputAutomationModulesData =
    result = jnewNamed(NewInputAutomationModulesData(), "org.allbinary.input.automation.module.NewInputAutomationModulesData")
    initNewInputAutomationModulesData(result)

