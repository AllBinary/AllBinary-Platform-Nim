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
    GenericProfileActionScriptInputData* = ref object of JObject

proc newGenericProfileActionScriptInputData*(): GenericProfileActionScriptInputData
proc initGenericProfileActionScriptInputData*(this: GenericProfileActionScriptInputData)

var GenericProfileActionScriptInputData_NAMEValue: string
var GenericProfileActionScriptInputData_NAMESet = false
var GenericProfileActionScriptInputData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileActionScriptInputData]): string =
    if not GenericProfileActionScriptInputData_NAMESet:
        GenericProfileActionScriptInputData_NAMESet = true
        try:
            GenericProfileActionScriptInputData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"
        except JException:
            GenericProfileActionScriptInputData_NAMEFailed = true
            raise
    elif GenericProfileActionScriptInputData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionScriptInputData")
    GenericProfileActionScriptInputData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionScriptInputData], value: string) =
    GenericProfileActionScriptInputData_NAMESet = true
    GenericProfileActionScriptInputData_NAMEValue = value

var GenericProfileActionScriptInputData_TYPEValue: string
var GenericProfileActionScriptInputData_TYPESet = false
var GenericProfileActionScriptInputData_TYPEFailed = false
proc TYPE*(t: typedesc[GenericProfileActionScriptInputData]): string =
    if not GenericProfileActionScriptInputData_TYPESet:
        GenericProfileActionScriptInputData_TYPESet = true
        try:
            GenericProfileActionScriptInputData_TYPEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"
        except JException:
            GenericProfileActionScriptInputData_TYPEFailed = true
            raise
    elif GenericProfileActionScriptInputData_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionScriptInputData")
    GenericProfileActionScriptInputData_TYPEValue
proc `TYPE=`*(t: typedesc[GenericProfileActionScriptInputData], value: string) =
    GenericProfileActionScriptInputData_TYPESet = true
    GenericProfileActionScriptInputData_TYPEValue = value

var GenericProfileActionScriptInputData_DELAYValue: string
var GenericProfileActionScriptInputData_DELAYSet = false
var GenericProfileActionScriptInputData_DELAYFailed = false
proc DELAY*(t: typedesc[GenericProfileActionScriptInputData]): string =
    if not GenericProfileActionScriptInputData_DELAYSet:
        GenericProfileActionScriptInputData_DELAYSet = true
        try:
            GenericProfileActionScriptInputData_DELAYValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"
        except JException:
            GenericProfileActionScriptInputData_DELAYFailed = true
            raise
    elif GenericProfileActionScriptInputData_DELAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionScriptInputData")
    GenericProfileActionScriptInputData_DELAYValue
proc `DELAY=`*(t: typedesc[GenericProfileActionScriptInputData], value: string) =
    GenericProfileActionScriptInputData_DELAYSet = true
    GenericProfileActionScriptInputData_DELAYValue = value



proc initGenericProfileActionScriptInputData*(this: GenericProfileActionScriptInputData) =
        discard
        discard

proc newGenericProfileActionScriptInputData*(): GenericProfileActionScriptInputData =
    result = jnewNamed(GenericProfileActionScriptInputData(), "org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData")
    initGenericProfileActionScriptInputData(result)

