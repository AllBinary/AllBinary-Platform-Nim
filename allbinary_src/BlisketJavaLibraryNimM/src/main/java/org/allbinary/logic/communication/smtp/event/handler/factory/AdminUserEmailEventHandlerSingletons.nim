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
    AdminUserEmailEventHandlerSingletons* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        userEmailEventHandlerHashMap*: HashMap

proc newAdminUserEmailEventHandlerSingletons*(): AdminUserEmailEventHandlerSingletons
proc initAdminUserEmailEventHandlerSingletons*(this: AdminUserEmailEventHandlerSingletons)
proc getInstance*(t: typedesc[AdminUserEmailEventHandlerSingletons]): AdminUserEmailEventHandlerSingletons {.discardable.}
method getInstance*(this: AdminUserEmailEventHandlerSingletons, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData): UserEmailEventHandler {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/smtp/event/handler/EmailEventHandlerUtil as EmailEventHandlerUtilModule
export EmailEventHandlerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var AdminUserEmailEventHandlerSingletons_instanceValue: AdminUserEmailEventHandlerSingletons
var AdminUserEmailEventHandlerSingletons_instanceSet = false
var AdminUserEmailEventHandlerSingletons_instanceFailed = false
proc instance*(t: typedesc[AdminUserEmailEventHandlerSingletons]): AdminUserEmailEventHandlerSingletons =
    if not AdminUserEmailEventHandlerSingletons_instanceSet:
        AdminUserEmailEventHandlerSingletons_instanceSet = true
        try:
            AdminUserEmailEventHandlerSingletons_instanceValue = newAdminUserEmailEventHandlerSingletons()
        except JException:
            AdminUserEmailEventHandlerSingletons_instanceFailed = true
            raise
    elif AdminUserEmailEventHandlerSingletons_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdminUserEmailEventHandlerSingletons")
    AdminUserEmailEventHandlerSingletons_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAdminUserEmailEventHandlerSingletons(this: AdminUserEmailEventHandlerSingletons) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.userEmailEventHandlerHashMap = StdUtil.getInstance().createHashMap()
    discard

proc getInstance*(t: typedesc[AdminUserEmailEventHandlerSingletons]): AdminUserEmailEventHandlerSingletons {.discardable.} =
        return AdminUserEmailEventHandlerSingletons.instance

proc initAdminUserEmailEventHandlerSingletons*(this: AdminUserEmailEventHandlerSingletons) =
        this.initFieldsAdminUserEmailEventHandlerSingletons()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newAdminUserEmailEventHandlerSingletons*(): AdminUserEmailEventHandlerSingletons =
    result = jnewNamed(AdminUserEmailEventHandlerSingletons(), "org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons")
    initAdminUserEmailEventHandlerSingletons(result)

method getInstance*(this: AdminUserEmailEventHandlerSingletons, abeClientInformation: AbeClientInformationInterface, userEmailEventNameData: UserEmailEventNameData): UserEmailEventHandler {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_INSTANCE)
        var userEmailEventHandler: UserEmailEventHandler = UserEmailEventHandler(JObject(this.userEmailEventHandlerHashMap.get(userEmailEventNameData)))
        if (jIsNil(userEmailEventHandler)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("Creating New Named UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE)
            var userVector: BasicArrayList = UserEntityFactory.getInstance().getAdministrators()
            var newUserEmailEventHandler: UserEmailEventHandler = EmailEventHandlerUtil.getInstance().getEventHandler(abeClientInformation, userEmailEventNameData, userVector)
            this.userEmailEventHandlerHashMap.put(userEmailEventNameData, newUserEmailEventHandler)
            return newUserEmailEventHandler
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("Returning existing UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE)
            return userEmailEventHandler

when defined(jStaticCheck):
    proc jStaticCheckAdminUserEmailEventHandlerSingletons() {.used.} =
        discard AdminUserEmailEventHandlerSingletons.getInstance()
        discard AdminUserEmailEventHandlerSingletons.instance


when defined(jClinits):
    proc jclinitAdminUserEmailEventHandlerSingletons*() =
        discard AdminUserEmailEventHandlerSingletons.instance


