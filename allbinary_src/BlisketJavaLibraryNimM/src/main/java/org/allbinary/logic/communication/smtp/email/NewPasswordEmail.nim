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
# package org.allbinary.logic.communication.smtp.email

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    NewPasswordEmail* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abeClientInformation*: AbeClientInformationInterface
        userInterface*: UserInterface
        newPassword*: string

proc newNewPasswordEmail*(abeClientInformation: AbeClientInformationInterface, userInterface: UserInterface, newPassword: string): NewPasswordEmail
proc initNewPasswordEmail*(this: NewPasswordEmail, abeClientInformation: AbeClientInformationInterface, userInterface: UserInterface, newPassword: string)
method process*(this: NewPasswordEmail) {.base.}
method notifyStoreAdmin*(this: NewPasswordEmail) {.base.}
method notifyUser*(this: NewPasswordEmail) {.base.}

import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler as UserEmailEventHandlerModule
export UserEmailEventHandlerModule
import org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons as AdminUserEmailEventHandlerSingletonsModule
export AdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/event/handler/factory/UserEmailEventHandlerSingletons as UserEmailEventHandlerSingletonsModule
export UserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/info/AdminEmailInfo as AdminEmailInfoModule
export AdminEmailInfoModule
import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsNewPasswordEmail(this: NewPasswordEmail) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    discard

proc initNewPasswordEmail*(this: NewPasswordEmail, abeClientInformation: AbeClientInformationInterface, userInterface: UserInterface, newPassword: string) =
        this.initFieldsNewPasswordEmail()
        this.abeClientInformation = abeClientInformation
        this.userInterface = userInterface
        this.newPassword = newPassword

proc newNewPasswordEmail*(abeClientInformation: AbeClientInformationInterface, userInterface: UserInterface, newPassword: string): NewPasswordEmail =
    result = jnewNamed(NewPasswordEmail(), "org.allbinary.logic.communication.smtp.email.NewPasswordEmail")
    initNewPasswordEmail(result, abeClientInformation, userInterface, newPassword)

method process*(this: NewPasswordEmail) {.base.} =
        this.notifyStoreAdmin()
        this.notifyUser()

method notifyStoreAdmin*(this: NewPasswordEmail) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("notifyStoreAdmin", this, "notifyStoreAdmin")
            var emailSubject: string = jstr("New Password For User: ") & jstr(this.userInterface.getUserName())
            var emailBody: string = jstr("New Password: ") & jstr(this.newPassword)
            var basicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newAdminEmailInfo(emailSubject, emailBody)))
            var emailInfo: EmailInfo = newEmailInfo(basicEmailInfo)
            var adminUserEmailEventHandler: UserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.NEWPASSWORD)
            adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "emailAdmin", e)

method notifyUser*(this: NewPasswordEmail) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("Email User", this, "notifyUser()")
            var subject: string = "New Password"
            var body: string = jstr("New Password: ") & jstr(this.newPassword)
            var basicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newAdminEmailInfo(subject, body)))
            var emailInfo: EmailInfo = newEmailInfo(basicEmailInfo)
            var userEmailEventHandler: UserEmailEventHandler = UserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.NEWPASSWORD, this.userInterface)
            userEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "notifyUser", e)
            raise e

