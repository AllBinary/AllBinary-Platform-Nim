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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface as UserEmailEventListenerInterfaceModule
export UserEmailEventListenerInterfaceModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface as UserEmailEventsConfigurationInterfaceModule
export UserEmailEventsConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationInterface as UserEmailEventConfigurationInterfaceModule
export UserEmailEventConfigurationInterfaceModule

type
    UserEmailEventsConfiguration* = ref object of UserEmailEventsConfigurationInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        emailEventHashMap*: HashMap

proc newUserEmailEventsConfiguration*(): UserEmailEventsConfiguration
proc newUserEmailEventsConfiguration*(hashMap: HashMap): UserEmailEventsConfiguration
proc initUserEmailEventsConfiguration*(this: UserEmailEventsConfiguration)
proc initUserEmailEventsConfiguration*(this: UserEmailEventsConfiguration, hashMap: HashMap)
method init*(this: UserEmailEventsConfiguration) {.base.}
method getEventConfigurationHashMap*(this: UserEmailEventsConfiguration): HashMap {.discardable.}
method addUserEmailEventConfiguration*(this: UserEmailEventsConfiguration, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface)
method getEventListener*(this: UserEmailEventsConfiguration, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userInterface: UserInterface): UserEmailEventListenerInterface {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventListenerFactory as UserEmailEventListenerFactoryModule
export UserEmailEventListenerFactoryModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventsConfiguration(this: UserEmailEventsConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initUserEmailEventsConfiguration*(this: UserEmailEventsConfiguration) =
        this.initFieldsUserEmailEventsConfiguration()
        this.init()

proc newUserEmailEventsConfiguration*(): UserEmailEventsConfiguration =
    result = jnewNamed(UserEmailEventsConfiguration(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration")
    initUserEmailEventsConfiguration(result)

proc initUserEmailEventsConfiguration*(this: UserEmailEventsConfiguration, hashMap: HashMap) =
        this.initFieldsUserEmailEventsConfiguration()
        this.init()

proc newUserEmailEventsConfiguration*(hashMap: HashMap): UserEmailEventsConfiguration =
    result = jnewNamed(UserEmailEventsConfiguration(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration")
    initUserEmailEventsConfiguration(result, hashMap)

method init*(this: UserEmailEventsConfiguration) {.base.} =
        this.emailEventHashMap = StdUtil.getInstance().createHashMap()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, " Constructor")

method getEventConfigurationHashMap*(this: UserEmailEventsConfiguration): HashMap {.discardable.} =
        return this.emailEventHashMap

method addUserEmailEventConfiguration*(this: UserEmailEventsConfiguration, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface) =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(jstr("Adding: ") & jstr(userEmailEventConfigurationInterface.log()), this, "addUserEmailEventConfiguration")
        this.emailEventHashMap.put(userEmailEventConfigurationInterface.getName(), userEmailEventConfigurationInterface)

method getEventListener*(this: UserEmailEventsConfiguration, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userInterface: UserInterface): UserEmailEventListenerInterface {.discardable.} =
        let userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface = UserEmailEventConfigurationInterface(JObject(this.emailEventHashMap.get(userEmailEventNameData.toString())))
        return UserEmailEventListenerFactory.getInstance(abeClientInformation, userEmailEventConfigurationInterface, userInterface)

