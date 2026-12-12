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
    GenericProfileActionsData* = ref object of JObject

proc newGenericProfileActionsData*(): GenericProfileActionsData
proc initGenericProfileActionsData*(this: GenericProfileActionsData)

var GenericProfileActionsData_NAMEValue: string
var GenericProfileActionsData_NAMESet = false
var GenericProfileActionsData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileActionsData]): string =
    if not GenericProfileActionsData_NAMESet:
        GenericProfileActionsData_NAMESet = true
        try:
            GenericProfileActionsData_NAMEValue = "GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME"
        except JException:
            GenericProfileActionsData_NAMEFailed = true
            raise
    elif GenericProfileActionsData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionsData")
    GenericProfileActionsData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileActionsData], value: string) =
    GenericProfileActionsData_NAMESet = true
    GenericProfileActionsData_NAMEValue = value



proc initGenericProfileActionsData*(this: GenericProfileActionsData) =
        discard
        discard

proc newGenericProfileActionsData*(): GenericProfileActionsData =
    result = jnewNamed(GenericProfileActionsData(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsData")
    initGenericProfileActionsData(result)

