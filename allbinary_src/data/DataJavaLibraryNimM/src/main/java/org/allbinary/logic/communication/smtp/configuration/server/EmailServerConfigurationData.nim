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
# package org.allbinary.logic.communication.smtp.configuration.server

{.warning[UnusedImport]: off.}
import allbinary_java

type
    EmailServerConfigurationData* = ref object of JObject

proc newEmailServerConfigurationData*(): EmailServerConfigurationData
proc initEmailServerConfigurationData*(this: EmailServerConfigurationData)

var EmailServerConfigurationData_NAMEValue: string
var EmailServerConfigurationData_NAMESet = false
proc NAME*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_NAMESet:
        EmailServerConfigurationData_NAMESet = true
        EmailServerConfigurationData_NAMEValue = "EMAIL_SERVER_CONFIGURATION_NAME"
    EmailServerConfigurationData_NAMEValue

var EmailServerConfigurationData_SERVERValue: string
var EmailServerConfigurationData_SERVERSet = false
proc SERVER*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_SERVERSet:
        EmailServerConfigurationData_SERVERSet = true
        EmailServerConfigurationData_SERVERValue = "EMAIL_SERVER_CONFIGURATION_SERVER"
    EmailServerConfigurationData_SERVERValue

var EmailServerConfigurationData_ACCOUNTValue: string
var EmailServerConfigurationData_ACCOUNTSet = false
proc ACCOUNT*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_ACCOUNTSet:
        EmailServerConfigurationData_ACCOUNTSet = true
        EmailServerConfigurationData_ACCOUNTValue = "EMAIL_SERVER_CONFIGURATION_ACCOUNT"
    EmailServerConfigurationData_ACCOUNTValue

var EmailServerConfigurationData_PASSWORDValue: string
var EmailServerConfigurationData_PASSWORDSet = false
proc PASSWORD*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_PASSWORDSet:
        EmailServerConfigurationData_PASSWORDSet = true
        EmailServerConfigurationData_PASSWORDValue = "EMAIL_SERVER_CONFIGURATION_PASSWORD"
    EmailServerConfigurationData_PASSWORDValue



proc initEmailServerConfigurationData*(this: EmailServerConfigurationData) =
        discard
        discard

proc newEmailServerConfigurationData*(): EmailServerConfigurationData =
    result = EmailServerConfigurationData()
    initEmailServerConfigurationData(result)

