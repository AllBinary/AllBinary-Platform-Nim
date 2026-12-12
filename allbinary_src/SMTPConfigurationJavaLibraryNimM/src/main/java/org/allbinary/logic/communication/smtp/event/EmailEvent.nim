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
import java/util/EventObject as EventObjectModule
export EventObjectModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule

type
    EmailEvent* = ref object of EventObject
        emailInfo*: EmailInfo
        userEmailEventNameData*: UserEmailEventNameData
        attempts*: int32

proc newEmailEvent*(emailEventHandler: JObject, userEmailEventNameData: UserEmailEventNameData, emailInfo: EmailInfo, attempts: int32): EmailEvent
proc initEmailEvent*(this: EmailEvent, emailEventHandler: JObject, userEmailEventNameData: UserEmailEventNameData, emailInfo: EmailInfo, attempts: int32)
method getEmailInfo*(this: EmailEvent): EmailInfo {.discardable.}
method getAttempts*(this: EmailEvent): int32 {.discardable.}
method setAttempts*(this: EmailEvent, attempts: int32)
method toString*(this: EmailEvent): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsEmailEvent(this: EmailEvent) =
    
    
    this.attempts = 0
    discard

proc initEmailEvent*(this: EmailEvent, emailEventHandler: JObject, userEmailEventNameData: UserEmailEventNameData, emailInfo: EmailInfo, attempts: int32) =
        initEventObject(this, emailEventHandler)
        this.initFieldsEmailEvent()
        this.userEmailEventNameData = userEmailEventNameData
        this.emailInfo = emailInfo

proc newEmailEvent*(emailEventHandler: JObject, userEmailEventNameData: UserEmailEventNameData, emailInfo: EmailInfo, attempts: int32): EmailEvent =
    result = jnewNamed(EmailEvent(), "org.allbinary.logic.communication.smtp.event.EmailEvent")
    initEmailEvent(result, emailEventHandler, userEmailEventNameData, emailInfo, attempts)

method getEmailInfo*(this: EmailEvent): EmailInfo {.discardable.} =
        return this.emailInfo

method getAttempts*(this: EmailEvent): int32 {.discardable.} =
        return this.attempts

method setAttempts*(this: EmailEvent, attempts: int32) =
        this.attempts = attempts

method toString*(this: EmailEvent): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("EmailEvent Log: \n")
        stringBuffer.append("Event Name: ")
        stringBuffer.append(this.userEmailEventNameData.toString())
        stringBuffer.append(this.getEmailInfo().toString())
        stringBuffer.append("\nNumber of Attempts: ")
        stringBuffer.appendint(this.getAttempts())
        return stringBuffer.toString()

when declared(newEmailEventHook4):
    newEmailEventHook4 = proc (emailEventHandler: JObject, userEmailEventNameData: UserEmailEventNameData, emailInfo: EmailInfo, attempts: int32): EventObject = newEmailEvent(emailEventHandler, userEmailEventNameData, emailInfo, attempts)

