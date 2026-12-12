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
# package org.allbinary.logic.communication.ftp.configuration

{.warning[UnusedImport]: off.}
import allbinary_java

type
    FtpConfigurationData* = ref object of JObject

proc newFtpConfigurationData*(): FtpConfigurationData
proc initFtpConfigurationData*(this: FtpConfigurationData)

var FtpConfigurationData_NAMEValue: string
var FtpConfigurationData_NAMESet = false
var FtpConfigurationData_NAMEFailed = false
proc NAME*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_NAMESet:
        FtpConfigurationData_NAMESet = true
        try:
            FtpConfigurationData_NAMEValue = "FTP_NAME"
        except JException:
            FtpConfigurationData_NAMEFailed = true
            raise
    elif FtpConfigurationData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FtpConfigurationData")
    FtpConfigurationData_NAMEValue

var FtpConfigurationData_SERVERValue: string
var FtpConfigurationData_SERVERSet = false
var FtpConfigurationData_SERVERFailed = false
proc SERVER*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_SERVERSet:
        FtpConfigurationData_SERVERSet = true
        try:
            FtpConfigurationData_SERVERValue = "FTP_SERVER"
        except JException:
            FtpConfigurationData_SERVERFailed = true
            raise
    elif FtpConfigurationData_SERVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FtpConfigurationData")
    FtpConfigurationData_SERVERValue

var FtpConfigurationData_PATHValue: string
var FtpConfigurationData_PATHSet = false
var FtpConfigurationData_PATHFailed = false
proc PATH*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_PATHSet:
        FtpConfigurationData_PATHSet = true
        try:
            FtpConfigurationData_PATHValue = "FTP_PATH"
        except JException:
            FtpConfigurationData_PATHFailed = true
            raise
    elif FtpConfigurationData_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FtpConfigurationData")
    FtpConfigurationData_PATHValue

var FtpConfigurationData_USERNAMEValue: string
var FtpConfigurationData_USERNAMESet = false
var FtpConfigurationData_USERNAMEFailed = false
proc USERNAME*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_USERNAMESet:
        FtpConfigurationData_USERNAMESet = true
        try:
            FtpConfigurationData_USERNAMEValue = "FTP_USERNAME"
        except JException:
            FtpConfigurationData_USERNAMEFailed = true
            raise
    elif FtpConfigurationData_USERNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FtpConfigurationData")
    FtpConfigurationData_USERNAMEValue

var FtpConfigurationData_PASSWORDValue: string
var FtpConfigurationData_PASSWORDSet = false
var FtpConfigurationData_PASSWORDFailed = false
proc PASSWORD*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_PASSWORDSet:
        FtpConfigurationData_PASSWORDSet = true
        try:
            FtpConfigurationData_PASSWORDValue = "FTP_PASSWORD"
        except JException:
            FtpConfigurationData_PASSWORDFailed = true
            raise
    elif FtpConfigurationData_PASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FtpConfigurationData")
    FtpConfigurationData_PASSWORDValue



proc initFtpConfigurationData*(this: FtpConfigurationData) =
        discard
        discard

proc newFtpConfigurationData*(): FtpConfigurationData =
    result = jnewNamed(FtpConfigurationData(), "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData")
    initFtpConfigurationData(result)

