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
proc NAME*(t: typedesc[GenericProfileActionScriptInputData]): string =
    if not GenericProfileActionScriptInputData_NAMESet:
        GenericProfileActionScriptInputData_NAMESet = true
        GenericProfileActionScriptInputData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"
    GenericProfileActionScriptInputData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionScriptInputData], value: string) =
    GenericProfileActionScriptInputData_NAMESet = true
    GenericProfileActionScriptInputData_NAMEValue = value

var GenericProfileActionScriptInputData_TYPEValue: string
var GenericProfileActionScriptInputData_TYPESet = false
proc TYPE*(t: typedesc[GenericProfileActionScriptInputData]): string =
    if not GenericProfileActionScriptInputData_TYPESet:
        GenericProfileActionScriptInputData_TYPESet = true
        GenericProfileActionScriptInputData_TYPEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"
    GenericProfileActionScriptInputData_TYPEValue
proc `TYPE=`*(t: typedesc[GenericProfileActionScriptInputData], value: string) =
    GenericProfileActionScriptInputData_TYPESet = true
    GenericProfileActionScriptInputData_TYPEValue = value

var GenericProfileActionScriptInputData_DELAYValue: string
var GenericProfileActionScriptInputData_DELAYSet = false
proc DELAY*(t: typedesc[GenericProfileActionScriptInputData]): string =
    if not GenericProfileActionScriptInputData_DELAYSet:
        GenericProfileActionScriptInputData_DELAYSet = true
        GenericProfileActionScriptInputData_DELAYValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"
    GenericProfileActionScriptInputData_DELAYValue
proc `DELAY=`*(t: typedesc[GenericProfileActionScriptInputData], value: string) =
    GenericProfileActionScriptInputData_DELAYSet = true
    GenericProfileActionScriptInputData_DELAYValue = value



proc initGenericProfileActionScriptInputData*(this: GenericProfileActionScriptInputData) =
        discard
        discard

proc newGenericProfileActionScriptInputData*(): GenericProfileActionScriptInputData =
    result = GenericProfileActionScriptInputData()
    initGenericProfileActionScriptInputData(result)

