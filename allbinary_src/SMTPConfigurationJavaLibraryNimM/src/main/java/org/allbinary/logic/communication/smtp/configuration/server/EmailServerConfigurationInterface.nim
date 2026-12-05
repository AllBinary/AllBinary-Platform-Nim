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
    EmailServerConfigurationInterface* = ref object of JObject

proc newEmailServerConfigurationInterface*(): EmailServerConfigurationInterface = EmailServerConfigurationInterface()



method setSmtpServer*(this: EmailServerConfigurationInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSmtpServer")

method getSmtpServer*(this: EmailServerConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSmtpServer")

method getAccountName*(this: EmailServerConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAccountName")

method setAccountName*(this: EmailServerConfigurationInterface, accountName: string) {.base.} =
        raise newJException("AbstractMethodError", "setAccountName")

method getPassword*(this: EmailServerConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPassword")

method setPassword*(this: EmailServerConfigurationInterface, password: string) {.base.} =
        raise newJException("AbstractMethodError", "setPassword")

method log*(this: EmailServerConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "log")

method toString*(this: EmailServerConfigurationInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")

