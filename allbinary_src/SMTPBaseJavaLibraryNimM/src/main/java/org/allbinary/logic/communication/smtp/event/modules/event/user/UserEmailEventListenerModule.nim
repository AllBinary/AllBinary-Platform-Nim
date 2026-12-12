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
# package org.allbinary.logic.communication.smtp.event.modules.event.user

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/event/EmailEvent as EmailEventModule
export EmailEventModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface as UserEmailEventListenerInterfaceModule
export UserEmailEventListenerInterfaceModule

type
    UserEmailEventListenerModule* = ref object of UserEmailEventListenerInterface
        logUtil*: LogUtil
        userInterface*: UserInterface

proc newUserEmailEventListenerModule*(userInterface: UserInterface): UserEmailEventListenerModule
proc initUserEmailEventListenerModule*(this: UserEmailEventListenerModule, userInterface: UserInterface)
method onEmailSendFailure*(this: UserEmailEventListenerModule, emailEvent: EmailEvent)
method onEmailSendRequest*(this: UserEmailEventListenerModule, emailEvent: EmailEvent)

import org/allbinary/logic/communication/smtp/BasicEmail as BasicEmailModule
export BasicEmailModule
import org/allbinary/logic/communication/smtp/EmailInterface as EmailInterfaceModule
export EmailInterfaceModule
import org/allbinary/logic/communication/smtp/queue/EmailQueueFactory as EmailQueueFactoryModule
export EmailQueueFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventListenerModule(this: UserEmailEventListenerModule) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initUserEmailEventListenerModule*(this: UserEmailEventListenerModule, userInterface: UserInterface) =
        this.initFieldsUserEmailEventListenerModule()
        this.userInterface = userInterface

proc newUserEmailEventListenerModule*(userInterface: UserInterface): UserEmailEventListenerModule =
    result = jnewNamed(UserEmailEventListenerModule(), "org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule")
    initUserEmailEventListenerModule(result, userInterface)

method onEmailSendFailure*(this: UserEmailEventListenerModule, emailEvent: EmailEvent) =
        var to: string = this.userInterface.getSecondaryEmail()
        var email: BasicEmail = newBasicEmail(emailEvent.getEmailInfo(), to)
        EmailQueueFactory.getInstance().offer(EmailInterface(JObject(email.getEmail())))

method onEmailSendRequest*(this: UserEmailEventListenerModule, emailEvent: EmailEvent) =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(jstr("Add Email To Que For Sending: ") & jstr(emailEvent.toString()), this, "onEmailSendRequest")
        var to: string = this.userInterface.getMainEmail()
        var email: BasicEmail = newBasicEmail(emailEvent.getEmailInfo(), to)
        EmailQueueFactory.getInstance().offer(EmailInterface(JObject(email.getEmail())))

