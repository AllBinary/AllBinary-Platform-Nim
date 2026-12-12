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
# package org.allbinary.logic.communication.smtp.configuration.user

{.warning[UnusedImport]: off.}
import allbinary_java

type
    UserEmailConfigurationData* = ref object of JObject

proc newUserEmailConfigurationData*(): UserEmailConfigurationData
proc initUserEmailConfigurationData*(this: UserEmailConfigurationData)

var UserEmailConfigurationData_NAMEValue: string
var UserEmailConfigurationData_NAMESet = false
var UserEmailConfigurationData_NAMEFailed = false
proc NAME*(t: typedesc[UserEmailConfigurationData]): string =
    if not UserEmailConfigurationData_NAMESet:
        UserEmailConfigurationData_NAMESet = true
        try:
            UserEmailConfigurationData_NAMEValue = "USER_EMAIL_CONFIGURATION_NAME"
        except JException:
            UserEmailConfigurationData_NAMEFailed = true
            raise
    elif UserEmailConfigurationData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailConfigurationData")
    UserEmailConfigurationData_NAMEValue



proc initUserEmailConfigurationData*(this: UserEmailConfigurationData) =
        discard
        discard

proc newUserEmailConfigurationData*(): UserEmailConfigurationData =
    result = jnewNamed(UserEmailConfigurationData(), "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData")
    initUserEmailConfigurationData(result)

