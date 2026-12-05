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
# package org.allbinary.logic.communication.smtp.configuration.user

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface as UserEmailEventsConfigurationInterfaceModule
export UserEmailEventsConfigurationInterfaceModule

type
    UserEmailConfigurationInterface* = ref object of JObject

proc newUserEmailConfigurationInterface*(): UserEmailConfigurationInterface = UserEmailConfigurationInterface()



method getUserEmailEventsConfigurationInterface*(this: UserEmailConfigurationInterface): UserEmailEventsConfigurationInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserEmailEventsConfigurationInterface")

method setUserEmailEventsConfigurationInterface*(this: UserEmailConfigurationInterface, emailEventsConfigurationInterface: UserEmailEventsConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "setUserEmailEventsConfigurationInterface")

