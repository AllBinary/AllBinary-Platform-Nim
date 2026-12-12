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
# package org.allbinary.input.automation.module.generic.configuration.profile

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GenericProfilesData* = ref object of JObject

proc newGenericProfilesData*(): GenericProfilesData
proc initGenericProfilesData*(this: GenericProfilesData)

var GenericProfilesData_NAMEValue: string
var GenericProfilesData_NAMESet = false
var GenericProfilesData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfilesData]): string =
    if not GenericProfilesData_NAMESet:
        GenericProfilesData_NAMESet = true
        try:
            GenericProfilesData_NAMEValue = "GENERIC_PROFILES_NAME"
        except JException:
            GenericProfilesData_NAMEFailed = true
            raise
    elif GenericProfilesData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfilesData")
    GenericProfilesData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfilesData], value: string) =
    GenericProfilesData_NAMESet = true
    GenericProfilesData_NAMEValue = value



proc initGenericProfilesData*(this: GenericProfilesData) =
        discard
        discard

proc newGenericProfilesData*(): GenericProfilesData =
    result = jnewNamed(GenericProfilesData(), "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfilesData")
    initGenericProfilesData(result)

