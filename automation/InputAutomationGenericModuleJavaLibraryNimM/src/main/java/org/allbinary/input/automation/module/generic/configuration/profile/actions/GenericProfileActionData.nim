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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GenericProfileActionData* = ref object of JObject

proc newGenericProfileActionData*(): GenericProfileActionData
proc initGenericProfileActionData*(this: GenericProfileActionData)

var GenericProfileActionData_NAMEValue: string
var GenericProfileActionData_NAMESet = false
proc NAME*(t: typedesc[GenericProfileActionData]): string =
    if not GenericProfileActionData_NAMESet:
        GenericProfileActionData_NAMESet = true
        GenericProfileActionData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"
    GenericProfileActionData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionData], value: string) =
    GenericProfileActionData_NAMESet = true
    GenericProfileActionData_NAMEValue = value

var GenericProfileActionData_SCRIPTValue: string
var GenericProfileActionData_SCRIPTSet = false
proc SCRIPT*(t: typedesc[GenericProfileActionData]): string =
    if not GenericProfileActionData_SCRIPTSet:
        GenericProfileActionData_SCRIPTSet = true
        GenericProfileActionData_SCRIPTValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"
    GenericProfileActionData_SCRIPTValue
proc `SCRIPT=`*(t: typedesc[GenericProfileActionData], value: string) =
    GenericProfileActionData_SCRIPTSet = true
    GenericProfileActionData_SCRIPTValue = value



proc initGenericProfileActionData*(this: GenericProfileActionData) =
        discard
        discard

proc newGenericProfileActionData*(): GenericProfileActionData =
    result = GenericProfileActionData()
    initGenericProfileActionData(result)

