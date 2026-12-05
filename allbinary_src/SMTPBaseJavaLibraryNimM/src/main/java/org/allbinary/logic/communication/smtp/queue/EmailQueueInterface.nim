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
import org/allbinary/logic/communication/smtp/EmailInterface as EmailInterfaceModule
export EmailInterfaceModule

type
    EmailQueueInterface* = ref object of JObject

proc newEmailQueueInterface*(): EmailQueueInterface = EmailQueueInterface()



method offer*(this: EmailQueueInterface, emailInterface: EmailInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "offer")

method remove*(this: EmailQueueInterface): EmailInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "remove")

