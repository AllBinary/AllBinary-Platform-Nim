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
# package org.allbinary.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InputAutomationData* = ref object of JObject

proc newInputAutomationData*(): InputAutomationData
proc initInputAutomationData*(this: InputAutomationData)

var InputAutomationData_NAMEValue: string
var InputAutomationData_NAMESet = false
var InputAutomationData_NAMEFailed = false
proc NAME*(t: typedesc[InputAutomationData]): string =
    if not InputAutomationData_NAMESet:
        InputAutomationData_NAMESet = true
        try:
            InputAutomationData_NAMEValue = "INPUT_AUTOMATION"
        except JException:
            InputAutomationData_NAMEFailed = true
            raise
    elif InputAutomationData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationData")
    InputAutomationData_NAMEValue
proc `NAME=`*(t: typedesc[InputAutomationData], value: string) =
    InputAutomationData_NAMESet = true
    InputAutomationData_NAMEValue = value

var InputAutomationData_INSTALLATIONValue: string
var InputAutomationData_INSTALLATIONSet = false
var InputAutomationData_INSTALLATIONFailed = false
proc INSTALLATION*(t: typedesc[InputAutomationData]): string =
    if not InputAutomationData_INSTALLATIONSet:
        InputAutomationData_INSTALLATIONSet = true
        try:
            InputAutomationData_INSTALLATIONValue = "INPUT_AUTOMATION_INSTALLATION"
        except JException:
            InputAutomationData_INSTALLATIONFailed = true
            raise
    elif InputAutomationData_INSTALLATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationData")
    InputAutomationData_INSTALLATIONValue
proc `INSTALLATION=`*(t: typedesc[InputAutomationData], value: string) =
    InputAutomationData_INSTALLATIONSet = true
    InputAutomationData_INSTALLATIONValue = value



proc initInputAutomationData*(this: InputAutomationData) =
        discard
        discard

proc newInputAutomationData*(): InputAutomationData =
    result = jnewNamed(InputAutomationData(), "org.allbinary.input.automation.InputAutomationData")
    initInputAutomationData(result)

