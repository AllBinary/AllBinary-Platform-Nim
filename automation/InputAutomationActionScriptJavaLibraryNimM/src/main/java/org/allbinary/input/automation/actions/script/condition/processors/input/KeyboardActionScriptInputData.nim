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
# package org.allbinary.input.automation.actions.script.condition.processors.input

{.warning[UnusedImport]: off.}
import allbinary_java

type
    KeyboardActionScriptInputData* = ref object of JObject

proc newKeyboardActionScriptInputData*(): KeyboardActionScriptInputData
proc initKeyboardActionScriptInputData*(this: KeyboardActionScriptInputData)

var KeyboardActionScriptInputData_NAMEValue: string
var KeyboardActionScriptInputData_NAMESet = false
proc NAME*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_NAMESet:
        KeyboardActionScriptInputData_NAMESet = true
        KeyboardActionScriptInputData_NAMEValue = "KEY_ACTION_INPUT_NAME"
    KeyboardActionScriptInputData_NAMEValue
proc `NAME=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_NAMESet = true
    KeyboardActionScriptInputData_NAMEValue = value

var KeyboardActionScriptInputData_KEYValue: string
var KeyboardActionScriptInputData_KEYSet = false
proc KEY*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_KEYSet:
        KeyboardActionScriptInputData_KEYSet = true
        KeyboardActionScriptInputData_KEYValue = "KEY_ACTION_INPUT_KEY"
    KeyboardActionScriptInputData_KEYValue
proc `KEY=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_KEYSet = true
    KeyboardActionScriptInputData_KEYValue = value

var KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue: string
var KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet = false
proc DELAY_BETWEEN_KEYS*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet:
        KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet = true
        KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue = "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"
    KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue
proc `DELAY_BETWEEN_KEYS=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet = true
    KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue = value

var KeyboardActionScriptInputData_PRESSValue: string
var KeyboardActionScriptInputData_PRESSSet = false
proc PRESS*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_PRESSSet:
        KeyboardActionScriptInputData_PRESSSet = true
        KeyboardActionScriptInputData_PRESSValue = "KEY_ACTION_INPUT_PRESS"
    KeyboardActionScriptInputData_PRESSValue
proc `PRESS=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_PRESSSet = true
    KeyboardActionScriptInputData_PRESSValue = value

var KeyboardActionScriptInputData_RELEASEValue: string
var KeyboardActionScriptInputData_RELEASESet = false
proc RELEASE*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_RELEASESet:
        KeyboardActionScriptInputData_RELEASESet = true
        KeyboardActionScriptInputData_RELEASEValue = "KEY_ACTION_INPUT_RELEASE"
    KeyboardActionScriptInputData_RELEASEValue
proc `RELEASE=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_RELEASESet = true
    KeyboardActionScriptInputData_RELEASEValue = value



proc initKeyboardActionScriptInputData*(this: KeyboardActionScriptInputData) =
        discard
        discard

proc newKeyboardActionScriptInputData*(): KeyboardActionScriptInputData =
    result = KeyboardActionScriptInputData()
    initKeyboardActionScriptInputData(result)

