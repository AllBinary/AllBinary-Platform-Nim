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
var UserConfigurationData_NAMEFailed = false
proc NAME*(t: typedesc[UserConfigurationData]): string =
    if not UserConfigurationData_NAMESet:
        UserConfigurationData_NAMESet = true
        try:
            UserConfigurationData_NAMEValue = "USER_CONFIGURATION_NAME"
        except JException:
            UserConfigurationData_NAMEFailed = true
            raise
    elif UserConfigurationData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserConfigurationData")
    UserConfigurationData_NAMEValue

import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule

var UserConfigurationData_UNCRYPTED_EXTENSIONValue: string
var UserConfigurationData_UNCRYPTED_EXTENSIONSet = false
var UserConfigurationData_UNCRYPTED_EXTENSIONFailed = false
proc UNCRYPTED_EXTENSION*(t: typedesc[UserConfigurationData]): string =
    if not UserConfigurationData_UNCRYPTED_EXTENSIONSet:
        UserConfigurationData_UNCRYPTED_EXTENSIONSet = true
        try:
            UserConfigurationData_UNCRYPTED_EXTENSIONValue = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION
        except JException:
            UserConfigurationData_UNCRYPTED_EXTENSIONFailed = true
            raise
    elif UserConfigurationData_UNCRYPTED_EXTENSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserConfigurationData")
    UserConfigurationData_UNCRYPTED_EXTENSIONValue

var UserConfigurationData_ENCRYPTED_EXTENSIONValue: string
var UserConfigurationData_ENCRYPTED_EXTENSIONSet = false
var UserConfigurationData_ENCRYPTED_EXTENSIONFailed = false
proc ENCRYPTED_EXTENSION*(t: typedesc[UserConfigurationData]): string =
    if not UserConfigurationData_ENCRYPTED_EXTENSIONSet:
        UserConfigurationData_ENCRYPTED_EXTENSIONSet = true
        try:
            UserConfigurationData_ENCRYPTED_EXTENSIONValue = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION
        except JException:
            UserConfigurationData_ENCRYPTED_EXTENSIONFailed = true
            raise
    elif UserConfigurationData_ENCRYPTED_EXTENSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserConfigurationData")
    UserConfigurationData_ENCRYPTED_EXTENSIONValue


proc initUserConfigurationData*(this: UserConfigurationData) =
        discard
        discard

proc newUserConfigurationData*(): UserConfigurationData =
    result = jnewNamed(UserConfigurationData(), "org.allbinary.business.user.modules.configuration.UserConfigurationData")
    initUserConfigurationData(result)

when defined(jStaticCheck):
    proc jStaticCheckUserConfigurationData() {.used.} =
        discard UserConfigurationData.UNCRYPTED_EXTENSION
        discard UserConfigurationData.ENCRYPTED_EXTENSION


when defined(jClinits):
    proc jclinitUserConfigurationData*() =
        discard UserConfigurationData.UNCRYPTED_EXTENSION
        discard UserConfigurationData.ENCRYPTED_EXTENSION


