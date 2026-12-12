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
# package org.allbinary.logic.communication.smtp.event.handler

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler as UserEmailEventHandlerModule
export UserEmailEventHandlerModule

type
    EmailEventHandlerUtil* = ref object of JObject
        logUtil*: LogUtil

proc newEmailEventHandlerUtil*(): EmailEventHandlerUtil
proc initEmailEventHandlerUtil*(this: EmailEventHandlerUtil)
proc getInstance*(t: typedesc[EmailEventHandlerUtil]): EmailEventHandlerUtil {.discardable.}
method getEventHandler*(this: EmailEventHandlerUtil, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userVector: BasicArrayList): UserEmailEventHandler {.base, discardable.}
proc getUserEmailEventListenerVector*(t: typedesc[EmailEventHandlerUtil], abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userInterface: UserInterface): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterface as UserConfigurationInterfaceModule
export UserConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface as UserEmailConfigurationInterfaceModule
export UserEmailConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface as UserEmailEventsConfigurationInterfaceModule
export UserEmailEventsConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface as UserEmailEventListenerInterfaceModule
export UserEmailEventListenerInterfaceModule
import org/allbinary/logic/communication/smtp/event/modules/log/LogUserEmailEventListenerModule as LogUserEmailEventListenerModuleModule
export LogUserEmailEventListenerModuleModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var EmailEventHandlerUtil_instanceValue: EmailEventHandlerUtil
var EmailEventHandlerUtil_instanceSet = false
var EmailEventHandlerUtil_instanceFailed = false
proc instance*(t: typedesc[EmailEventHandlerUtil]): EmailEventHandlerUtil =
    if not EmailEventHandlerUtil_instanceSet:
        EmailEventHandlerUtil_instanceSet = true
        try:
            EmailEventHandlerUtil_instanceValue = newEmailEventHandlerUtil()
        except JException:
            EmailEventHandlerUtil_instanceFailed = true
            raise
    elif EmailEventHandlerUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailEventHandlerUtil")
    EmailEventHandlerUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsEmailEventHandlerUtil(this: EmailEventHandlerUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[EmailEventHandlerUtil]): EmailEventHandlerUtil {.discardable.} =
        return EmailEventHandlerUtil.instance

proc initEmailEventHandlerUtil*(this: EmailEventHandlerUtil) =
        this.initFieldsEmailEventHandlerUtil()
        discard

proc newEmailEventHandlerUtil*(): EmailEventHandlerUtil =
    result = jnewNamed(EmailEventHandlerUtil(), "org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil")
    initEmailEventHandlerUtil(result)

method getEventHandler*(this: EmailEventHandlerUtil, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userVector: BasicArrayList): UserEmailEventHandler {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Returning UserEmailEventHandler for ")
            stringBuffer.appendint(userVector.size())
            stringBuffer.append(" users.")
            this.logUtil.putF(stringBuffer.toString(), this, "getEventHandler")
        let userEmailEventHandler: UserEmailEventHandler = newUserEmailEventHandler()
        userEmailEventHandler.addListener(newLogUserEmailEventListenerModule())
        var size: int32 = userVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let userInterface: UserInterface = UserInterface(JObject(userVector.get(index)))
                let vector: BasicArrayList = EmailEventHandlerUtil.getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData, userInterface)
                userEmailEventHandler.addListener(vector)
        return userEmailEventHandler

proc getUserEmailEventListenerVector*(t: typedesc[EmailEventHandlerUtil], abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData, userInterface: UserInterface): BasicArrayList {.discardable.} =
        let userConfigurationInterface: UserConfigurationInterface = userInterface.getUserConfigurationInterface()
        let userEmailConfigurationInterface: UserEmailConfigurationInterface = userConfigurationInterface.getUserEmailConfigurationInterface()
        let userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface()
        let userEmailEventListenerInterface: UserEmailEventListenerInterface = userEmailEventsConfigurationInterface.getEventListener(abeClientInformation, userEmailEventNameData, userInterface)
        let vector: BasicArrayList = newBasicArrayListD()
        vector.add(userEmailEventListenerInterface)
        return vector

when defined(jStaticCheck):
    proc jStaticCheckEmailEventHandlerUtil() {.used.} =
        discard EmailEventHandlerUtil.getInstance()
        discard EmailEventHandlerUtil.getUserEmailEventListenerVector(default(AbeClientInformationInterface), default(UserEmailEventNameData), default(UserInterface))
        discard EmailEventHandlerUtil.instance


when defined(jClinits):
    proc jclinitEmailEventHandlerUtil*() =
        discard EmailEventHandlerUtil.instance


