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
var KeyboardActionScriptInputData_NAMEFailed = false
proc NAME*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_NAMESet:
        KeyboardActionScriptInputData_NAMESet = true
        try:
            KeyboardActionScriptInputData_NAMEValue = "KEY_ACTION_INPUT_NAME"
        except JException:
            KeyboardActionScriptInputData_NAMEFailed = true
            raise
    elif KeyboardActionScriptInputData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class KeyboardActionScriptInputData")
    KeyboardActionScriptInputData_NAMEValue
proc `NAME=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_NAMESet = true
    KeyboardActionScriptInputData_NAMEValue = value

var KeyboardActionScriptInputData_KEYValue: string
var KeyboardActionScriptInputData_KEYSet = false
var KeyboardActionScriptInputData_KEYFailed = false
proc KEY*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_KEYSet:
        KeyboardActionScriptInputData_KEYSet = true
        try:
            KeyboardActionScriptInputData_KEYValue = "KEY_ACTION_INPUT_KEY"
        except JException:
            KeyboardActionScriptInputData_KEYFailed = true
            raise
    elif KeyboardActionScriptInputData_KEYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class KeyboardActionScriptInputData")
    KeyboardActionScriptInputData_KEYValue
proc `KEY=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_KEYSet = true
    KeyboardActionScriptInputData_KEYValue = value

var KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue: string
var KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet = false
var KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSFailed = false
proc DELAY_BETWEEN_KEYS*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet:
        KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet = true
        try:
            KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue = "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"
        except JException:
            KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSFailed = true
            raise
    elif KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class KeyboardActionScriptInputData")
    KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue
proc `DELAY_BETWEEN_KEYS=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSSet = true
    KeyboardActionScriptInputData_DELAY_BETWEEN_KEYSValue = value

var KeyboardActionScriptInputData_PRESSValue: string
var KeyboardActionScriptInputData_PRESSSet = false
var KeyboardActionScriptInputData_PRESSFailed = false
proc PRESS*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_PRESSSet:
        KeyboardActionScriptInputData_PRESSSet = true
        try:
            KeyboardActionScriptInputData_PRESSValue = "KEY_ACTION_INPUT_PRESS"
        except JException:
            KeyboardActionScriptInputData_PRESSFailed = true
            raise
    elif KeyboardActionScriptInputData_PRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class KeyboardActionScriptInputData")
    KeyboardActionScriptInputData_PRESSValue
proc `PRESS=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_PRESSSet = true
    KeyboardActionScriptInputData_PRESSValue = value

var KeyboardActionScriptInputData_RELEASEValue: string
var KeyboardActionScriptInputData_RELEASESet = false
var KeyboardActionScriptInputData_RELEASEFailed = false
proc RELEASE*(t: typedesc[KeyboardActionScriptInputData]): string =
    if not KeyboardActionScriptInputData_RELEASESet:
        KeyboardActionScriptInputData_RELEASESet = true
        try:
            KeyboardActionScriptInputData_RELEASEValue = "KEY_ACTION_INPUT_RELEASE"
        except JException:
            KeyboardActionScriptInputData_RELEASEFailed = true
            raise
    elif KeyboardActionScriptInputData_RELEASEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class KeyboardActionScriptInputData")
    KeyboardActionScriptInputData_RELEASEValue
proc `RELEASE=`*(t: typedesc[KeyboardActionScriptInputData], value: string) =
    KeyboardActionScriptInputData_RELEASESet = true
    KeyboardActionScriptInputData_RELEASEValue = value



proc initKeyboardActionScriptInputData*(this: KeyboardActionScriptInputData) =
        discard
        discard

proc newKeyboardActionScriptInputData*(): KeyboardActionScriptInputData =
    result = jnewNamed(KeyboardActionScriptInputData(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData")
    initKeyboardActionScriptInputData(result)

