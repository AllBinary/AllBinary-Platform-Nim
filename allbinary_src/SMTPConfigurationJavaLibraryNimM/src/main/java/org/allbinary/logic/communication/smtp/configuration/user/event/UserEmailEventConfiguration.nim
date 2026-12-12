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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationInterface as UserEmailEventConfigurationInterfaceModule
export UserEmailEventConfigurationInterfaceModule

type
    UserEmailEventConfiguration* = ref object of UserEmailEventConfigurationInterface
        logUtil*: LogUtil
        name*: string
        eventListenerClassPath*: string

proc newUserEmailEventConfiguration*(): UserEmailEventConfiguration
proc newUserEmailEventConfiguration*(hashMap: HashMap): UserEmailEventConfiguration
proc initUserEmailEventConfiguration*(this: UserEmailEventConfiguration)
proc initUserEmailEventConfiguration*(this: UserEmailEventConfiguration, hashMap: HashMap)
method getName*(this: UserEmailEventConfiguration): string {.discardable.}
method setName*(this: UserEmailEventConfiguration, name: string)
method getEventListenerClassPath*(this: UserEmailEventConfiguration): string {.discardable.}
method setEventListenerClassPath*(this: UserEmailEventConfiguration, eventListenerClassPath: string)
method log*(this: UserEmailEventConfiguration): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationData as UserEmailEventConfigurationDataModule
export UserEmailEventConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventConfiguration(this: UserEmailEventConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.name = ""
    this.eventListenerClassPath = ""
    discard

proc initUserEmailEventConfiguration*(this: UserEmailEventConfiguration) =
        this.initFieldsUserEmailEventConfiguration()
        this.setName(StringUtil.getInstance().EMPTY_STRING)
        this.setEventListenerClassPath(StringUtil.getInstance().EMPTY_STRING)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF("New", this, " Constructor")

proc newUserEmailEventConfiguration*(): UserEmailEventConfiguration =
    result = jnewNamed(UserEmailEventConfiguration(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration")
    initUserEmailEventConfiguration(result)

proc initUserEmailEventConfiguration*(this: UserEmailEventConfiguration, hashMap: HashMap) =
        this.initFieldsUserEmailEventConfiguration()
        this.setName(jCastString(hashMap.get(UserEmailEventConfigurationData.NAME)))
        this.setEventListenerClassPath(jCastString(hashMap.get(UserEmailEventConfigurationData.LISTENER_CLASSPATH)))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(jstr("Log: ") & jstr(this.log()), this, " Constructor")

proc newUserEmailEventConfiguration*(hashMap: HashMap): UserEmailEventConfiguration =
    result = jnewNamed(UserEmailEventConfiguration(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration")
    initUserEmailEventConfiguration(result, hashMap)

method getName*(this: UserEmailEventConfiguration): string {.discardable.} =
        return this.name

method setName*(this: UserEmailEventConfiguration, name: string) =
        this.name = name

method getEventListenerClassPath*(this: UserEmailEventConfiguration): string {.discardable.} =
        return this.eventListenerClassPath

method setEventListenerClassPath*(this: UserEmailEventConfiguration, eventListenerClassPath: string) =
        this.eventListenerClassPath = eventListenerClassPath

method log*(this: UserEmailEventConfiguration): string {.discardable.} =
        return jstr(jstr(jstr(jstr("\nUser Email Event Log Info:") & jstr("\nName: ")) & jstr(this.getName())) & jstr("\nEventListenerClassPath: ")) & jstr(this.getEventListenerClassPath())

