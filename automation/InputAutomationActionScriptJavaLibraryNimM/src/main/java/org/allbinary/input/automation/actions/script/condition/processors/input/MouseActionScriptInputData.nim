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
var MouseActionScriptInputData_NAMEFailed = false
proc NAME*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_NAMESet:
        MouseActionScriptInputData_NAMESet = true
        try:
            MouseActionScriptInputData_NAMEValue = "MOUSE_ACTION_INPUT_NAME"
        except JException:
            MouseActionScriptInputData_NAMEFailed = true
            raise
    elif MouseActionScriptInputData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MouseActionScriptInputData")
    MouseActionScriptInputData_NAMEValue
proc `NAME=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_NAMESet = true
    MouseActionScriptInputData_NAMEValue = value

var MouseActionScriptInputData_BUTTONSValue: string
var MouseActionScriptInputData_BUTTONSSet = false
var MouseActionScriptInputData_BUTTONSFailed = false
proc BUTTONS*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_BUTTONSSet:
        MouseActionScriptInputData_BUTTONSSet = true
        try:
            MouseActionScriptInputData_BUTTONSValue = "MOUSE_ACTION_INPUT_BUTTONS"
        except JException:
            MouseActionScriptInputData_BUTTONSFailed = true
            raise
    elif MouseActionScriptInputData_BUTTONSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MouseActionScriptInputData")
    MouseActionScriptInputData_BUTTONSValue
proc `BUTTONS=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_BUTTONSSet = true
    MouseActionScriptInputData_BUTTONSValue = value

var MouseActionScriptInputData_MOVEValue: string
var MouseActionScriptInputData_MOVESet = false
var MouseActionScriptInputData_MOVEFailed = false
proc MOVE*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_MOVESet:
        MouseActionScriptInputData_MOVESet = true
        try:
            MouseActionScriptInputData_MOVEValue = "MOUSE_ACTION_INPUT_MOVE"
        except JException:
            MouseActionScriptInputData_MOVEFailed = true
            raise
    elif MouseActionScriptInputData_MOVEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MouseActionScriptInputData")
    MouseActionScriptInputData_MOVEValue
proc `MOVE=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_MOVESet = true
    MouseActionScriptInputData_MOVEValue = value

var MouseActionScriptInputData_MOVE_XValue: string
var MouseActionScriptInputData_MOVE_XSet = false
var MouseActionScriptInputData_MOVE_XFailed = false
proc MOVE_X*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_MOVE_XSet:
        MouseActionScriptInputData_MOVE_XSet = true
        try:
            MouseActionScriptInputData_MOVE_XValue = "MOUSE_ACTION_INPUT_MOVE_X"
        except JException:
            MouseActionScriptInputData_MOVE_XFailed = true
            raise
    elif MouseActionScriptInputData_MOVE_XFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MouseActionScriptInputData")
    MouseActionScriptInputData_MOVE_XValue
proc `MOVE_X=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_MOVE_XSet = true
    MouseActionScriptInputData_MOVE_XValue = value

var MouseActionScriptInputData_MOVE_YValue: string
var MouseActionScriptInputData_MOVE_YSet = false
var MouseActionScriptInputData_MOVE_YFailed = false
proc MOVE_Y*(t: typedesc[MouseActionScriptInputData]): string =
    if not MouseActionScriptInputData_MOVE_YSet:
        MouseActionScriptInputData_MOVE_YSet = true
        try:
            MouseActionScriptInputData_MOVE_YValue = "MOUSE_ACTION_INPUT_MOVE_Y"
        except JException:
            MouseActionScriptInputData_MOVE_YFailed = true
            raise
    elif MouseActionScriptInputData_MOVE_YFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MouseActionScriptInputData")
    MouseActionScriptInputData_MOVE_YValue
proc `MOVE_Y=`*(t: typedesc[MouseActionScriptInputData], value: string) =
    MouseActionScriptInputData_MOVE_YSet = true
    MouseActionScriptInputData_MOVE_YValue = value



proc initMouseActionScriptInputData*(this: MouseActionScriptInputData) =
        discard
        discard

proc newMouseActionScriptInputData*(): MouseActionScriptInputData =
    result = jnewNamed(MouseActionScriptInputData(), "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData")
    initMouseActionScriptInputData(result)

