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
# package org.allbinary.logic.communication.smtp.event.handler.factory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler as UserEmailEventHandlerModule
export UserEmailEventHandlerModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    UserEmailEventHandlerSingletons* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        userEmailEventHandlerHashMap*: HashMap

proc newUserEmailEventHandlerSingletons*(): UserEmailEventHandlerSingletons
proc initUserEmailEventHandlerSingletons*(this: UserEmailEventHandlerSingletons)
proc getInstance*(t: typedesc[UserEmailEventHandlerSingletons]): UserEmailEventHandlerSingletons {.discardable.}
method getInstance*(this: UserEmailEventHandlerSingletons, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userInterface: UserInterface): UserEmailEventHandler {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/smtp/event/handler/EmailEventHandlerUtil as EmailEventHandlerUtilModule
export EmailEventHandlerUtilModule
import org/allbinary/logic/communication/smtp/event/modules/log/LogUserEmailEventListenerModule as LogUserEmailEventListenerModuleModule
export LogUserEmailEventListenerModuleModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var UserEmailEventHandlerSingletons_instanceValue: UserEmailEventHandlerSingletons
var UserEmailEventHandlerSingletons_instanceSet = false
var UserEmailEventHandlerSingletons_instanceFailed = false
proc instance*(t: typedesc[UserEmailEventHandlerSingletons]): UserEmailEventHandlerSingletons =
    if not UserEmailEventHandlerSingletons_instanceSet:
        UserEmailEventHandlerSingletons_instanceSet = true
        try:
            UserEmailEventHandlerSingletons_instanceValue = newUserEmailEventHandlerSingletons()
        except JException:
            UserEmailEventHandlerSingletons_instanceFailed = true
            raise
    elif UserEmailEventHandlerSingletons_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventHandlerSingletons")
    UserEmailEventHandlerSingletons_instanceValue


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventHandlerSingletons(this: UserEmailEventHandlerSingletons) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.userEmailEventHandlerHashMap = StdUtil.getInstance().createHashMap()
    discard

proc getInstance*(t: typedesc[UserEmailEventHandlerSingletons]): UserEmailEventHandlerSingletons {.discardable.} =
        return UserEmailEventHandlerSingletons.instance

proc initUserEmailEventHandlerSingletons*(this: UserEmailEventHandlerSingletons) =
        this.initFieldsUserEmailEventHandlerSingletons()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newUserEmailEventHandlerSingletons*(): UserEmailEventHandlerSingletons =
    result = jnewNamed(UserEmailEventHandlerSingletons(), "org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons")
    initUserEmailEventHandlerSingletons(result)

method getInstance*(this: UserEmailEventHandlerSingletons, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userInterface: UserInterface): UserEmailEventHandler {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_INSTANCE)
        var userEmailEventHandler: UserEmailEventHandler = UserEmailEventHandler(JObject(this.userEmailEventHandlerHashMap.get(userEmailEventNameData)))
        if (jIsNil(userEmailEventHandler)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("Creating New Named UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE)
            var newUserEmailEventHandler: UserEmailEventHandler = newUserEmailEventHandler()
            var vector: BasicArrayList = EmailEventHandlerUtil.getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData, userInterface)
            newUserEmailEventHandler.addListener(vector)
            newUserEmailEventHandler.addListener(newLogUserEmailEventListenerModule())
            this.userEmailEventHandlerHashMap.put(userEmailEventNameData, newUserEmailEventHandler)
            return newUserEmailEventHandler
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("Returning existing UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE)
            return userEmailEventHandler

when defined(jStaticCheck):
    proc jStaticCheckUserEmailEventHandlerSingletons() {.used.} =
        discard UserEmailEventHandlerSingletons.getInstance()
        discard UserEmailEventHandlerSingletons.instance


when defined(jClinits):
    proc jclinitUserEmailEventHandlerSingletons*() =
        discard UserEmailEventHandlerSingletons.instance


