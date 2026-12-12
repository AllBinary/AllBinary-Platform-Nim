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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/ftp/configuration/FtpConfigurationInterface as FtpConfigurationInterfaceModule
export FtpConfigurationInterfaceModule

type
    FtpConfiguration* = ref object of FtpConfigurationInterface
        ftpServer*: string
        ftpPath*: string
        ftpUserName*: string
        ftpPassword*: string

proc newFtpConfiguration*(): FtpConfiguration
proc newFtpConfiguration*(hashMap: HashMap): FtpConfiguration
proc initFtpConfiguration*(this: FtpConfiguration)
proc initFtpConfiguration*(this: FtpConfiguration, hashMap: HashMap)
method getServer*(this: FtpConfiguration): string {.discardable.}
method getPath*(this: FtpConfiguration): string {.discardable.}
method getUserName*(this: FtpConfiguration): string {.discardable.}
method getPassword*(this: FtpConfiguration): string {.discardable.}
method setServer*(this: FtpConfiguration, value: string)
method setPath*(this: FtpConfiguration, value: string)
method setUserName*(this: FtpConfiguration, value: string)
method setPassword*(this: FtpConfiguration, value: string)

import org/allbinary/logic/communication/ftp/configuration/FtpConfigurationData as FtpConfigurationDataModule
export FtpConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsFtpConfiguration(this: FtpConfiguration) =
    
    
    
    
    discard

proc initFtpConfiguration*(this: FtpConfiguration) =
        this.initFieldsFtpConfiguration()
        discard

proc newFtpConfiguration*(): FtpConfiguration =
    result = jnewNamed(FtpConfiguration(), "org.allbinary.logic.communication.ftp.configuration.FtpConfiguration")
    initFtpConfiguration(result)

proc initFtpConfiguration*(this: FtpConfiguration, hashMap: HashMap) =
        this.initFieldsFtpConfiguration()
        this.ftpServer = jCastString(hashMap.get(FtpConfigurationData.SERVER))
        this.ftpPath = jCastString(hashMap.get(FtpConfigurationData.PATH))
        this.ftpUserName = jCastString(hashMap.get(FtpConfigurationData.USERNAME))
        this.ftpPassword = jCastString(hashMap.get(FtpConfigurationData.PASSWORD))

proc newFtpConfiguration*(hashMap: HashMap): FtpConfiguration =
    result = jnewNamed(FtpConfiguration(), "org.allbinary.logic.communication.ftp.configuration.FtpConfiguration")
    initFtpConfiguration(result, hashMap)

method getServer*(this: FtpConfiguration): string {.discardable.} =
        return this.ftpServer

method getPath*(this: FtpConfiguration): string {.discardable.} =
        return this.ftpPath

method getUserName*(this: FtpConfiguration): string {.discardable.} =
        return this.ftpUserName

method getPassword*(this: FtpConfiguration): string {.discardable.} =
        return this.ftpPassword

method setServer*(this: FtpConfiguration, value: string) =
        this.ftpServer = value

method setPath*(this: FtpConfiguration, value: string) =
        this.ftpPath = value

method setUserName*(this: FtpConfiguration, value: string) =
        this.ftpUserName = value

method setPassword*(this: FtpConfiguration, value: string) =
        this.ftpPassword = value

