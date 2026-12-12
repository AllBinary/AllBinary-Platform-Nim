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
var EmailServerConfigurationData_NAMEFailed = false
proc NAME*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_NAMESet:
        EmailServerConfigurationData_NAMESet = true
        try:
            EmailServerConfigurationData_NAMEValue = "EMAIL_SERVER_CONFIGURATION_NAME"
        except JException:
            EmailServerConfigurationData_NAMEFailed = true
            raise
    elif EmailServerConfigurationData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailServerConfigurationData")
    EmailServerConfigurationData_NAMEValue

var EmailServerConfigurationData_SERVERValue: string
var EmailServerConfigurationData_SERVERSet = false
var EmailServerConfigurationData_SERVERFailed = false
proc SERVER*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_SERVERSet:
        EmailServerConfigurationData_SERVERSet = true
        try:
            EmailServerConfigurationData_SERVERValue = "EMAIL_SERVER_CONFIGURATION_SERVER"
        except JException:
            EmailServerConfigurationData_SERVERFailed = true
            raise
    elif EmailServerConfigurationData_SERVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailServerConfigurationData")
    EmailServerConfigurationData_SERVERValue

var EmailServerConfigurationData_ACCOUNTValue: string
var EmailServerConfigurationData_ACCOUNTSet = false
var EmailServerConfigurationData_ACCOUNTFailed = false
proc ACCOUNT*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_ACCOUNTSet:
        EmailServerConfigurationData_ACCOUNTSet = true
        try:
            EmailServerConfigurationData_ACCOUNTValue = "EMAIL_SERVER_CONFIGURATION_ACCOUNT"
        except JException:
            EmailServerConfigurationData_ACCOUNTFailed = true
            raise
    elif EmailServerConfigurationData_ACCOUNTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailServerConfigurationData")
    EmailServerConfigurationData_ACCOUNTValue

var EmailServerConfigurationData_PASSWORDValue: string
var EmailServerConfigurationData_PASSWORDSet = false
var EmailServerConfigurationData_PASSWORDFailed = false
proc PASSWORD*(t: typedesc[EmailServerConfigurationData]): string =
    if not EmailServerConfigurationData_PASSWORDSet:
        EmailServerConfigurationData_PASSWORDSet = true
        try:
            EmailServerConfigurationData_PASSWORDValue = "EMAIL_SERVER_CONFIGURATION_PASSWORD"
        except JException:
            EmailServerConfigurationData_PASSWORDFailed = true
            raise
    elif EmailServerConfigurationData_PASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailServerConfigurationData")
    EmailServerConfigurationData_PASSWORDValue



proc initEmailServerConfigurationData*(this: EmailServerConfigurationData) =
        discard
        discard

proc newEmailServerConfigurationData*(): EmailServerConfigurationData =
    result = jnewNamed(EmailServerConfigurationData(), "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData")
    initEmailServerConfigurationData(result)

