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
    FtpConfigurationInterface* = ref object of JObject

proc newFtpConfigurationInterface*(): FtpConfigurationInterface = FtpConfigurationInterface()



method getServer*(this: FtpConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServer")

method getPath*(this: FtpConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPath")

method getUserName*(this: FtpConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserName")

method getPassword*(this: FtpConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPassword")

method setServer*(this: FtpConfigurationInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setServer")

method setPath*(this: FtpConfigurationInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPath")

method setUserName*(this: FtpConfigurationInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserName")

method setPassword*(this: FtpConfigurationInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPassword")

