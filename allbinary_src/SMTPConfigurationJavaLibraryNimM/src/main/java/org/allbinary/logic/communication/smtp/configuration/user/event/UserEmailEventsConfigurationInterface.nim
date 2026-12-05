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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface as UserEmailEventListenerInterfaceModule
export UserEmailEventListenerInterfaceModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationInterface as UserEmailEventConfigurationInterfaceModule
export UserEmailEventConfigurationInterfaceModule

type
    UserEmailEventsConfigurationInterface* = ref object of JObject

proc newUserEmailEventsConfigurationInterface*(): UserEmailEventsConfigurationInterface = UserEmailEventsConfigurationInterface()



method getEventConfigurationHashMap*(this: UserEmailEventsConfigurationInterface): HashMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEventConfigurationHashMap")

method addUserEmailEventConfiguration*(this: UserEmailEventsConfigurationInterface, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "addUserEmailEventConfiguration")

method getEventListener*(this: UserEmailEventsConfigurationInterface, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userInterface: UserInterface): UserEmailEventListenerInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEventListener")

