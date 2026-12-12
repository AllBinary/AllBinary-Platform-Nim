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
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface as UserEmailEventListenerInterfaceModule
export UserEmailEventListenerInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationInterface as UserEmailEventConfigurationInterfaceModule
export UserEmailEventConfigurationInterfaceModule

type
    UserEmailEventListenerFactory* = ref object of JObject

proc newUserEmailEventListenerFactory*(): UserEmailEventListenerFactory
proc initUserEmailEventListenerFactory*(this: UserEmailEventListenerFactory)
proc getInstance*(t: typedesc[UserEmailEventListenerFactory], abeClientInformation: AbeClientInformationInterface, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface, userInterface: UserInterface): UserEmailEventListenerInterface {.discardable.}

import org/allbinary/logic/system/loader/AbeFactory as AbeFactoryModule
export AbeFactoryModule


proc initUserEmailEventListenerFactory*(this: UserEmailEventListenerFactory) =
        discard
        discard

proc newUserEmailEventListenerFactory*(): UserEmailEventListenerFactory =
    result = jnewNamed(UserEmailEventListenerFactory(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory")
    initUserEmailEventListenerFactory(result)

proc getInstance*(t: typedesc[UserEmailEventListenerFactory], abeClientInformation: AbeClientInformationInterface, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface, userInterface: UserInterface): UserEmailEventListenerInterface {.discardable.} =
        var params: JArray[JObject] = newJArray[JObject](1, default(JObject))
        var classes: JArray[string] = newJArray[system.string](1, "")
        classes[0] = "UserInterface"
        params[0] = JObject(JObject(userInterface))
        return UserEmailEventListenerInterface(JObject(AbeFactory.getInstance().getInstance(abeClientInformation, userEmailEventConfigurationInterface.getEventListenerClassPath(), classes, params)))

when defined(jStaticCheck):
    proc jStaticCheckUserEmailEventListenerFactory() {.used.} =
        discard UserEmailEventListenerFactory.getInstance(default(AbeClientInformationInterface), default(UserEmailEventConfigurationInterface), default(UserInterface))


