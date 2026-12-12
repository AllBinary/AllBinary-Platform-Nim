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
    GenericProfileData* = ref object of JObject

proc newGenericProfileData*(): GenericProfileData
proc initGenericProfileData*(this: GenericProfileData)

var GenericProfileData_NAMEValue: string
var GenericProfileData_NAMESet = false
var GenericProfileData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileData]): string =
    if not GenericProfileData_NAMESet:
        GenericProfileData_NAMESet = true
        try:
            GenericProfileData_NAMEValue = "GENERIC_PROFILE_NAME"
        except JException:
            GenericProfileData_NAMEFailed = true
            raise
    elif GenericProfileData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileData")
    GenericProfileData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileData], value: string) =
    GenericProfileData_NAMESet = true
    GenericProfileData_NAMEValue = value



proc initGenericProfileData*(this: GenericProfileData) =
        discard
        discard

proc newGenericProfileData*(): GenericProfileData =
    result = jnewNamed(GenericProfileData(), "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData")
    initGenericProfileData(result)

