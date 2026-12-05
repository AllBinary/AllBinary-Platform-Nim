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
    MouseActionScriptInputData* = ref object of JObject

proc newMouseActionScriptInputData*(): MouseActionScriptInputData
proc initMouseActionScriptInputData*(this: MouseActionScriptInputData)

var MouseActionScriptInputData_NAMEValue: string
var MouseActionScriptInputData_NAMESet = false
proc NAME*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_NAMESet:
        MouseActionScriptInputData_NAMESet = true
        MouseActionScriptInputData_NAMEValue = "MOUSE_ACTION_INPUT_NAME"
    MouseActionScriptInputData_NAMEValue
proc `NAME=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_NAMESet = true
    MouseActionScriptInputData_NAMEValue = value

var MouseActionScriptInputData_BUTTONSValue: string
var MouseActionScriptInputData_BUTTONSSet = false
proc BUTTONS*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_BUTTONSSet:
        MouseActionScriptInputData_BUTTONSSet = true
        MouseActionScriptInputData_BUTTONSValue = "MOUSE_ACTION_INPUT_BUTTONS"
    MouseActionScriptInputData_BUTTONSValue
proc `BUTTONS=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_BUTTONSSet = true
    MouseActionScriptInputData_BUTTONSValue = value

var MouseActionScriptInputData_MOVEValue: string
var MouseActionScriptInputData_MOVESet = false
proc MOVE*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_MOVESet:
        MouseActionScriptInputData_MOVESet = true
        MouseActionScriptInputData_MOVEValue = "MOUSE_ACTION_INPUT_MOVE"
    MouseActionScriptInputData_MOVEValue
proc `MOVE=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_MOVESet = true
    MouseActionScriptInputData_MOVEValue = value

var MouseActionScriptInputData_MOVE_XValue: string
var MouseActionScriptInputData_MOVE_XSet = false
proc MOVE_X*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_MOVE_XSet:
        MouseActionScriptInputData_MOVE_XSet = true
        MouseActionScriptInputData_MOVE_XValue = "MOUSE_ACTION_INPUT_MOVE_X"
    MouseActionScriptInputData_MOVE_XValue
proc `MOVE_X=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_MOVE_XSet = true
    MouseActionScriptInputData_MOVE_XValue = value

var MouseActionScriptInputData_MOVE_YValue: string
var MouseActionScriptInputData_MOVE_YSet = false
proc MOVE_Y*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_MOVE_YSet:
        MouseActionScriptInputData_MOVE_YSet = true
        MouseActionScriptInputData_MOVE_YValue = "MOUSE_ACTION_INPUT_MOVE_Y"
    MouseActionScriptInputData_MOVE_YValue
proc `MOVE_Y=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_MOVE_YSet = true
    MouseActionScriptInputData_MOVE_YValue = value



proc initMouseActionScriptInputData*(this: MouseActionScriptInputData) =
        discard
        discard

proc newMouseActionScriptInputData*(): MouseActionScriptInputData =
    result = MouseActionScriptInputData()
    initMouseActionScriptInputData(result)

