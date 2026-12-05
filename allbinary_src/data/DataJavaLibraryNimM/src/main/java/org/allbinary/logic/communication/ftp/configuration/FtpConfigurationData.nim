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
proc NAME*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_NAMESet:
        FtpConfigurationData_NAMESet = true
        FtpConfigurationData_NAMEValue = "FTP_NAME"
    FtpConfigurationData_NAMEValue

var FtpConfigurationData_SERVERValue: string
var FtpConfigurationData_SERVERSet = false
proc SERVER*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_SERVERSet:
        FtpConfigurationData_SERVERSet = true
        FtpConfigurationData_SERVERValue = "FTP_SERVER"
    FtpConfigurationData_SERVERValue

var FtpConfigurationData_PATHValue: string
var FtpConfigurationData_PATHSet = false
proc PATH*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_PATHSet:
        FtpConfigurationData_PATHSet = true
        FtpConfigurationData_PATHValue = "FTP_PATH"
    FtpConfigurationData_PATHValue

var FtpConfigurationData_USERNAMEValue: string
var FtpConfigurationData_USERNAMESet = false
proc USERNAME*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_USERNAMESet:
        FtpConfigurationData_USERNAMESet = true
        FtpConfigurationData_USERNAMEValue = "FTP_USERNAME"
    FtpConfigurationData_USERNAMEValue

var FtpConfigurationData_PASSWORDValue: string
var FtpConfigurationData_PASSWORDSet = false
proc PASSWORD*(t: typedesc[FtpConfigurationData]): string =
    if not FtpConfigurationData_PASSWORDSet:
        FtpConfigurationData_PASSWORDSet = true
        FtpConfigurationData_PASSWORDValue = "FTP_PASSWORD"
    FtpConfigurationData_PASSWORDValue



proc initFtpConfigurationData*(this: FtpConfigurationData) =
        discard
        discard

proc newFtpConfigurationData*(): FtpConfigurationData =
    result = FtpConfigurationData()
    initFtpConfigurationData(result)

