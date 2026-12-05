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
proc NAME*(t: typedesc[UserEmailEventConfigurationData]): string =
    if not UserEmailEventConfigurationData_NAMESet:
        UserEmailEventConfigurationData_NAMESet = true
        UserEmailEventConfigurationData_NAMEValue = "EMAIL_EVENT_CONFIGURATION_NAME"
    UserEmailEventConfigurationData_NAMEValue

var UserEmailEventConfigurationData_LISTENER_CLASSPATHValue: string
var UserEmailEventConfigurationData_LISTENER_CLASSPATHSet = false
proc LISTENER_CLASSPATH*(t: typedesc[UserEmailEventConfigurationData]): string =
    if not UserEmailEventConfigurationData_LISTENER_CLASSPATHSet:
        UserEmailEventConfigurationData_LISTENER_CLASSPATHSet = true
        UserEmailEventConfigurationData_LISTENER_CLASSPATHValue = "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"
    UserEmailEventConfigurationData_LISTENER_CLASSPATHValue



proc initUserEmailEventConfigurationData*(this: UserEmailEventConfigurationData) =
        discard
        discard

proc newUserEmailEventConfigurationData*(): UserEmailEventConfigurationData =
    result = UserEmailEventConfigurationData()
    initUserEmailEventConfigurationData(result)

