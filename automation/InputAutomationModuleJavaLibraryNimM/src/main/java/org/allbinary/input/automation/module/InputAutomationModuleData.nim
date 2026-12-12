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
    InputAutomationModuleData* = ref object of JObject

proc newInputAutomationModuleData*(): InputAutomationModuleData
proc initInputAutomationModuleData*(this: InputAutomationModuleData)

var InputAutomationModuleData_NAMEValue: string
var InputAutomationModuleData_NAMESet = false
var InputAutomationModuleData_NAMEFailed = false
proc NAME*(t: typedesc[InputAutomationModuleData]): string =
    if not InputAutomationModuleData_NAMESet:
        InputAutomationModuleData_NAMESet = true
        try:
            InputAutomationModuleData_NAMEValue = "INPUT_AUTOMATION_MODULE"
        except JException:
            InputAutomationModuleData_NAMEFailed = true
            raise
    elif InputAutomationModuleData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationModuleData")
    InputAutomationModuleData_NAMEValue
proc `NAME=`*(t: typedesc[InputAutomationModuleData], value: string) =
    InputAutomationModuleData_NAMESet = true
    InputAutomationModuleData_NAMEValue = value

var InputAutomationModuleData_MODULE_NAME_ENDValue: string
var InputAutomationModuleData_MODULE_NAME_ENDSet = false
var InputAutomationModuleData_MODULE_NAME_ENDFailed = false
proc MODULE_NAME_END*(t: typedesc[InputAutomationModuleData]): string =
    if not InputAutomationModuleData_MODULE_NAME_ENDSet:
        InputAutomationModuleData_MODULE_NAME_ENDSet = true
        try:
            InputAutomationModuleData_MODULE_NAME_ENDValue = " Module"
        except JException:
            InputAutomationModuleData_MODULE_NAME_ENDFailed = true
            raise
    elif InputAutomationModuleData_MODULE_NAME_ENDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationModuleData")
    InputAutomationModuleData_MODULE_NAME_ENDValue
proc `MODULE_NAME_END=`*(t: typedesc[InputAutomationModuleData], value: string) =
    InputAutomationModuleData_MODULE_NAME_ENDSet = true
    InputAutomationModuleData_MODULE_NAME_ENDValue = value



proc initInputAutomationModuleData*(this: InputAutomationModuleData) =
        discard
        discard

proc newInputAutomationModuleData*(): InputAutomationModuleData =
    result = jnewNamed(InputAutomationModuleData(), "org.allbinary.input.automation.module.InputAutomationModuleData")
    initInputAutomationModuleData(result)

