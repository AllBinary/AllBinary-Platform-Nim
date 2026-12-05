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
# package org.allbinary.logic.communication.smtp.event

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/EventListener as EventListenerModule
export EventListenerModule
import org/allbinary/logic/communication/smtp/event/EmailEvent as EmailEventModule
export EmailEventModule

type
    UserEmailEventListenerInterface* = ref object of EventListener

proc newUserEmailEventListenerInterface*(): UserEmailEventListenerInterface = UserEmailEventListenerInterface()



method onEmailSendRequest*(this: UserEmailEventListenerInterface, userEmailInfoEvent: EmailEvent) =
        raise newJException("AbstractMethodError", "onEmailSendRequest")

