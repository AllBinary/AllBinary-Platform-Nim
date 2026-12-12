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
# package org.allbinary.logic.communication.smtp.event.modules.log

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/event/EmailEvent as EmailEventModule
export EmailEventModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface as UserEmailEventListenerInterfaceModule
export UserEmailEventListenerInterfaceModule

type
    LogUserEmailEventListenerModule* = ref object of UserEmailEventListenerInterface
        logUtil*: LogUtil

proc newLogUserEmailEventListenerModule*(): LogUserEmailEventListenerModule
proc initLogUserEmailEventListenerModule*(this: LogUserEmailEventListenerModule)
method onEmailSendRequest*(this: LogUserEmailEventListenerModule, userEmailInfoEvent: EmailEvent)

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsLogUserEmailEventListenerModule(this: LogUserEmailEventListenerModule) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initLogUserEmailEventListenerModule*(this: LogUserEmailEventListenerModule) =
        this.initFieldsLogUserEmailEventListenerModule()
        discard

proc newLogUserEmailEventListenerModule*(): LogUserEmailEventListenerModule =
    result = jnewNamed(LogUserEmailEventListenerModule(), "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule")
    initLogUserEmailEventListenerModule(result)

method onEmailSendRequest*(this: LogUserEmailEventListenerModule, userEmailInfoEvent: EmailEvent) =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            var message: string = jstr("Logging EmailEvent - Temporary Listener for debugging.\n\n") & jstr(userEmailInfoEvent.toString())
            this.logUtil.putF(message, this, "onEmailSendRequest")

