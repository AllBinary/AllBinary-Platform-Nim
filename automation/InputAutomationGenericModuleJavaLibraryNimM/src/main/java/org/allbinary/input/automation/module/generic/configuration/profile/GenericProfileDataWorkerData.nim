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
    GenericProfileDataWorkerData* = ref object of JObject

proc newGenericProfileDataWorkerData*(): GenericProfileDataWorkerData
proc initGenericProfileDataWorkerData*(this: GenericProfileDataWorkerData)

var GenericProfileDataWorkerData_NAMEValue: string
var GenericProfileDataWorkerData_NAMESet = false
var GenericProfileDataWorkerData_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileDataWorkerData]): string =
    if not GenericProfileDataWorkerData_NAMESet:
        GenericProfileDataWorkerData_NAMESet = true
        try:
            GenericProfileDataWorkerData_NAMEValue = "GENERIC_PROFILE_DATA_WORKER_NAME"
        except JException:
            GenericProfileDataWorkerData_NAMEFailed = true
            raise
    elif GenericProfileDataWorkerData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileDataWorkerData")
    GenericProfileDataWorkerData_NAMEValue
proc `NAME=`*(t: typedesc[GenericProfileDataWorkerData], value: string) =
    GenericProfileDataWorkerData_NAMESet = true
    GenericProfileDataWorkerData_NAMEValue = value



proc initGenericProfileDataWorkerData*(this: GenericProfileDataWorkerData) =
        discard
        discard

proc newGenericProfileDataWorkerData*(): GenericProfileDataWorkerData =
    result = jnewNamed(GenericProfileDataWorkerData(), "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData")
    initGenericProfileDataWorkerData(result)

