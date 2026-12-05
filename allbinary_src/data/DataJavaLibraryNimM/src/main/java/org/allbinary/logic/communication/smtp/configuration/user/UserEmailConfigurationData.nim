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
proc NAME*(t: typedesc[UserEmailConfigurationData]): string =
    if not UserEmailConfigurationData_NAMESet:
        UserEmailConfigurationData_NAMESet = true
        UserEmailConfigurationData_NAMEValue = "USER_EMAIL_CONFIGURATION_NAME"
    UserEmailConfigurationData_NAMEValue



proc initUserEmailConfigurationData*(this: UserEmailConfigurationData) =
        discard
        discard

proc newUserEmailConfigurationData*(): UserEmailConfigurationData =
    result = UserEmailConfigurationData()
    initUserEmailConfigurationData(result)

