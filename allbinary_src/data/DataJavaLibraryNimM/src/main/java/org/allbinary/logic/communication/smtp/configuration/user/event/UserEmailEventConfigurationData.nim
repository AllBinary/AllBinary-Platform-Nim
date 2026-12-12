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
    UserEmailEventConfigurationData* = ref object of JObject

proc newUserEmailEventConfigurationData*(): UserEmailEventConfigurationData
proc initUserEmailEventConfigurationData*(this: UserEmailEventConfigurationData)

var UserEmailEventConfigurationData_NAMEValue: string
var UserEmailEventConfigurationData_NAMESet = false
var UserEmailEventConfigurationData_NAMEFailed = false
proc NAME*(t: typedesc[UserEmailEventConfigurationData]): string =
    if not UserEmailEventConfigurationData_NAMESet:
        UserEmailEventConfigurationData_NAMESet = true
        try:
            UserEmailEventConfigurationData_NAMEValue = "EMAIL_EVENT_CONFIGURATION_NAME"
        except JException:
            UserEmailEventConfigurationData_NAMEFailed = true
            raise
    elif UserEmailEventConfigurationData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventConfigurationData")
    UserEmailEventConfigurationData_NAMEValue

var UserEmailEventConfigurationData_LISTENER_CLASSPATHValue: string
var UserEmailEventConfigurationData_LISTENER_CLASSPATHSet = false
var UserEmailEventConfigurationData_LISTENER_CLASSPATHFailed = false
proc LISTENER_CLASSPATH*(t: typedesc[UserEmailEventConfigurationData]): string =
    if not UserEmailEventConfigurationData_LISTENER_CLASSPATHSet:
        UserEmailEventConfigurationData_LISTENER_CLASSPATHSet = true
        try:
            UserEmailEventConfigurationData_LISTENER_CLASSPATHValue = "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"
        except JException:
            UserEmailEventConfigurationData_LISTENER_CLASSPATHFailed = true
            raise
    elif UserEmailEventConfigurationData_LISTENER_CLASSPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventConfigurationData")
    UserEmailEventConfigurationData_LISTENER_CLASSPATHValue



proc initUserEmailEventConfigurationData*(this: UserEmailEventConfigurationData) =
        discard
        discard

proc newUserEmailEventConfigurationData*(): UserEmailEventConfigurationData =
    result = jnewNamed(UserEmailEventConfigurationData(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData")
    initUserEmailEventConfigurationData(result)

