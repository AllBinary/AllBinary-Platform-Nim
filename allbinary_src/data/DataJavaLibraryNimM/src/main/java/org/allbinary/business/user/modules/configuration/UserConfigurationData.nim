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
# package org.allbinary.business.user.modules.configuration

{.warning[UnusedImport]: off.}
import allbinary_java

type
    UserConfigurationData* = ref object of JObject

proc newUserConfigurationData*(): UserConfigurationData
proc initUserConfigurationData*(this: UserConfigurationData)

var UserConfigurationData_NAMEValue: string
var UserConfigurationData_NAMESet = false
proc NAME*(t: typedesc[UserConfigurationData]): string =
    if not UserConfigurationData_NAMESet:
        UserConfigurationData_NAMESet = true
        UserConfigurationData_NAMEValue = "USER_CONFIGURATION_NAME"
    UserConfigurationData_NAMEValue

import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule

var UserConfigurationData_UNCRYPTED_EXTENSIONValue: string
var UserConfigurationData_UNCRYPTED_EXTENSIONSet = false
proc UNCRYPTED_EXTENSION*(t: typedesc[UserConfigurationData]): string =
    if not UserConfigurationData_UNCRYPTED_EXTENSIONSet:
        UserConfigurationData_UNCRYPTED_EXTENSIONSet = true
        UserConfigurationData_UNCRYPTED_EXTENSIONValue = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION
    UserConfigurationData_UNCRYPTED_EXTENSIONValue

var UserConfigurationData_ENCRYPTED_EXTENSIONValue: string
var UserConfigurationData_ENCRYPTED_EXTENSIONSet = false
proc ENCRYPTED_EXTENSION*(t: typedesc[UserConfigurationData]): string =
    if not UserConfigurationData_ENCRYPTED_EXTENSIONSet:
        UserConfigurationData_ENCRYPTED_EXTENSIONSet = true
        UserConfigurationData_ENCRYPTED_EXTENSIONValue = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION
    UserConfigurationData_ENCRYPTED_EXTENSIONValue


proc initUserConfigurationData*(this: UserConfigurationData) =
        discard
        discard

proc newUserConfigurationData*(): UserConfigurationData =
    result = UserConfigurationData()
    initUserConfigurationData(result)

when defined(jStaticCheck):
    proc jStaticCheckUserConfigurationData() {.used.} =
        discard UserConfigurationData.UNCRYPTED_EXTENSION
        discard UserConfigurationData.ENCRYPTED_EXTENSION


