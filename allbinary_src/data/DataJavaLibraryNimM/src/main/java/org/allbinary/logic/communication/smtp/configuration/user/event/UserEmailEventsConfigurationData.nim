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
# package org.allbinary.logic.communication.smtp.configuration.user.event

{.warning[UnusedImport]: off.}
import allbinary_java

type
    UserEmailEventsConfigurationData* = ref object of JObject

proc newUserEmailEventsConfigurationData*(): UserEmailEventsConfigurationData
proc initUserEmailEventsConfigurationData*(this: UserEmailEventsConfigurationData)

var UserEmailEventsConfigurationData_NAMEValue: string
var UserEmailEventsConfigurationData_NAMESet = false
var UserEmailEventsConfigurationData_NAMEFailed = false
proc NAME*(t: typedesc[UserEmailEventsConfigurationData]): string =
    if not UserEmailEventsConfigurationData_NAMESet:
        UserEmailEventsConfigurationData_NAMESet = true
        try:
            UserEmailEventsConfigurationData_NAMEValue = "EMAIL_EVENTS_CONFIGURATION_NAME"
        except JException:
            UserEmailEventsConfigurationData_NAMEFailed = true
            raise
    elif UserEmailEventsConfigurationData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventsConfigurationData")
    UserEmailEventsConfigurationData_NAMEValue



proc initUserEmailEventsConfigurationData*(this: UserEmailEventsConfigurationData) =
        discard
        discard

proc newUserEmailEventsConfigurationData*(): UserEmailEventsConfigurationData =
    result = jnewNamed(UserEmailEventsConfigurationData(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData")
    initUserEmailEventsConfigurationData(result)

