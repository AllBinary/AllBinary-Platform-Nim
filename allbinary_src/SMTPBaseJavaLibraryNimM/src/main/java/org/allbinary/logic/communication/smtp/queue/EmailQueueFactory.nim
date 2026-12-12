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
# package org.allbinary.logic.communication.smtp.queue

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/smtp/queue/EmailQueueInterface as EmailQueueInterfaceModule
export EmailQueueInterfaceModule

type
    EmailQueueFactory* = ref object of JObject

proc newEmailQueueFactory*(): EmailQueueFactory
proc initEmailQueueFactory*(this: EmailQueueFactory)
proc getInstance*(t: typedesc[EmailQueueFactory]): EmailQueueInterface {.discardable.}

import org/allbinary/logic/communication/smtp/queue/BasicEmailQueue as BasicEmailQueueModule
export BasicEmailQueueModule

var EmailQueueFactory_emailQueueInterfaceValue: EmailQueueInterface
var EmailQueueFactory_emailQueueInterfaceSet = false
var EmailQueueFactory_emailQueueInterfaceFailed = false
proc emailQueueInterface*(t: typedesc[EmailQueueFactory]): EmailQueueInterface =
    if not EmailQueueFactory_emailQueueInterfaceSet:
        EmailQueueFactory_emailQueueInterfaceSet = true
        try:
            EmailQueueFactory_emailQueueInterfaceValue = EmailQueueInterface(JObject(BasicEmailQueue.getInstance()))
        except JException:
            EmailQueueFactory_emailQueueInterfaceFailed = true
            raise
    elif EmailQueueFactory_emailQueueInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailQueueFactory")
    EmailQueueFactory_emailQueueInterfaceValue
proc `emailQueueInterface=`*(t: typedesc[EmailQueueFactory], value: EmailQueueInterface) =
    EmailQueueFactory_emailQueueInterfaceSet = true
    EmailQueueFactory_emailQueueInterfaceValue = value


proc initEmailQueueFactory*(this: EmailQueueFactory) =
        discard
        discard

proc newEmailQueueFactory*(): EmailQueueFactory =
    result = jnewNamed(EmailQueueFactory(), "org.allbinary.logic.communication.smtp.queue.EmailQueueFactory")
    initEmailQueueFactory(result)

proc getInstance*(t: typedesc[EmailQueueFactory]): EmailQueueInterface {.discardable.} =
        return EmailQueueFactory.emailQueueInterface

when defined(jStaticCheck):
    proc jStaticCheckEmailQueueFactory() {.used.} =
        discard EmailQueueFactory.getInstance()
        discard EmailQueueFactory.emailQueueInterface


when defined(jClinits):
    proc jclinitEmailQueueFactory*() =
        discard EmailQueueFactory.emailQueueInterface


