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
var GenericProfileActionData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileActionData]): string =
    if not GenericProfileActionData_NAMESet:
        GenericProfileActionData_NAMESet = true
        try:
            GenericProfileActionData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"
        except JException:
            GenericProfileActionData_NAMEFailed = true
            raise
    elif GenericProfileActionData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionData")
    GenericProfileActionData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionData], value: string) =
    GenericProfileActionData_NAMESet = true
    GenericProfileActionData_NAMEValue = value

var GenericProfileActionData_SCRIPTValue: string
var GenericProfileActionData_SCRIPTSet = false
var GenericProfileActionData_SCRIPTFailed = false
proc SCRIPT*(t: typedesc[GenericProfileActionData]): string =
    if not GenericProfileActionData_SCRIPTSet:
        GenericProfileActionData_SCRIPTSet = true
        try:
            GenericProfileActionData_SCRIPTValue = "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"
        except JException:
            GenericProfileActionData_SCRIPTFailed = true
            raise
    elif GenericProfileActionData_SCRIPTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionData")
    GenericProfileActionData_SCRIPTValue
proc `SCRIPT=`*(t: typedesc[GenericProfileActionData], value: string) =
    GenericProfileActionData_SCRIPTSet = true
    GenericProfileActionData_SCRIPTValue = value



proc initGenericProfileActionData*(this: GenericProfileActionData) =
        discard
        discard

proc newGenericProfileActionData*(): GenericProfileActionData =
    result = jnewNamed(GenericProfileActionData(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData")
    initGenericProfileActionData(result)

