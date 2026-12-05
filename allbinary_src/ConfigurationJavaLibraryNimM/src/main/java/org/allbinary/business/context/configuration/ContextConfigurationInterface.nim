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
# package org.allbinary.business.context.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule

type
    ContextConfigurationInterface* = ref object of JObject

proc newContextConfigurationInterface*(): ContextConfigurationInterface = ContextConfigurationInterface()



method getEmailServerConfigurationInterface*(this: ContextConfigurationInterface): EmailServerConfigurationInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEmailServerConfigurationInterface")

method setEmailServerConfigurationInterface*(this: ContextConfigurationInterface, emailServerConfigurationInterface: EmailServerConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "setEmailServerConfigurationInterface")

