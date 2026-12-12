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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface as UserEmailEventsConfigurationInterfaceModule
export UserEmailEventsConfigurationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface as UserEmailConfigurationInterfaceModule
export UserEmailConfigurationInterfaceModule

type
    UserEmailConfiguration* = ref object of UserEmailConfigurationInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        userEmailEventsConfigurationInterface*: UserEmailEventsConfigurationInterface

proc newUserEmailConfiguration*(): UserEmailConfiguration
proc newUserEmailConfiguration*(hashMap: HashMap): UserEmailConfiguration
proc initUserEmailConfiguration*(this: UserEmailConfiguration)
proc initUserEmailConfiguration*(this: UserEmailConfiguration, hashMap: HashMap)
method getUserEmailEventsConfigurationInterface*(this: UserEmailConfiguration): UserEmailEventsConfigurationInterface {.discardable.}
method setUserEmailEventsConfigurationInterface*(this: UserEmailConfiguration, userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface)

import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfiguration as UserEmailEventsConfigurationModule
export UserEmailEventsConfigurationModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailConfiguration(this: UserEmailConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initUserEmailConfiguration*(this: UserEmailConfiguration) =
        this.initFieldsUserEmailConfiguration()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        this.setUserEmailEventsConfigurationInterface(newUserEmailEventsConfiguration())

proc newUserEmailConfiguration*(): UserEmailConfiguration =
    result = jnewNamed(UserEmailConfiguration(), "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration")
    initUserEmailConfiguration(result)

proc initUserEmailConfiguration*(this: UserEmailConfiguration, hashMap: HashMap) =
        this.initFieldsUserEmailConfiguration()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        this.setUserEmailEventsConfigurationInterface(newUserEmailEventsConfiguration(hashMap))

proc newUserEmailConfiguration*(hashMap: HashMap): UserEmailConfiguration =
    result = jnewNamed(UserEmailConfiguration(), "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration")
    initUserEmailConfiguration(result, hashMap)

method getUserEmailEventsConfigurationInterface*(this: UserEmailConfiguration): UserEmailEventsConfigurationInterface {.discardable.} =
        return this.userEmailEventsConfigurationInterface

method setUserEmailEventsConfigurationInterface*(this: UserEmailConfiguration, userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface) =
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface

