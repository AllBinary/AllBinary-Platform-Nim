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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GenericProfileActionScriptOutputData* = ref object of JObject

proc newGenericProfileActionScriptOutputData*(): GenericProfileActionScriptOutputData
proc initGenericProfileActionScriptOutputData*(this: GenericProfileActionScriptOutputData)

var GenericProfileActionScriptOutputData_NAMEValue: string
var GenericProfileActionScriptOutputData_NAMESet = false
proc NAME*(t: typedesc[GenericProfileActionScriptOutputData]): string =
    if not GenericProfileActionScriptOutputData_NAMESet:
        GenericProfileActionScriptOutputData_NAMESet = true
        GenericProfileActionScriptOutputData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME"
    GenericProfileActionScriptOutputData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionScriptOutputData], value: string) =
    GenericProfileActionScriptOutputData_NAMESet = true
    GenericProfileActionScriptOutputData_NAMEValue = value

var GenericProfileActionScriptOutputData_TYPEValue: string
var GenericProfileActionScriptOutputData_TYPESet = false
proc TYPE*(t: typedesc[GenericProfileActionScriptOutputData]): string =
    if not GenericProfileActionScriptOutputData_TYPESet:
        GenericProfileActionScriptOutputData_TYPESet = true
        GenericProfileActionScriptOutputData_TYPEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE"
    GenericProfileActionScriptOutputData_TYPEValue
proc `TYPE=`*(t: typedesc[GenericProfileActionScriptOutputData], value: string) =
    GenericProfileActionScriptOutputData_TYPESet = true
    GenericProfileActionScriptOutputData_TYPEValue = value



proc initGenericProfileActionScriptOutputData*(this: GenericProfileActionScriptOutputData) =
        discard
        discard

proc newGenericProfileActionScriptOutputData*(): GenericProfileActionScriptOutputData =
    result = GenericProfileActionScriptOutputData()
    initGenericProfileActionScriptOutputData(result)

