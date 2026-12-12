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
import org/allbinary/logic/communication/smtp/event/UserEmailEventListenerInterface as UserEmailEventListenerInterfaceModule
export UserEmailEventListenerInterfaceModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule

type
    UserEmailEventHandler* = ref object of JObject
        emailVector*: BasicArrayList
        emailInfo*: EmailInfo
        userEmailEventNameData*: UserEmailEventNameData

proc newUserEmailEventHandler*(): UserEmailEventHandler
proc initUserEmailEventHandler*(this: UserEmailEventHandler)
method receiveEmailInfo*(this: UserEmailEventHandler, userEmailEventNameData: UserEmailEventNameData, emailInfo: EmailInfo) {.base.}
method addListener*(this: UserEmailEventHandler, vector: BasicArrayList) {.base.}
method addListener*(this: UserEmailEventHandler, emailEventListenerInterface: UserEmailEventListenerInterface) {.base.}
method removeListener*(this: UserEmailEventHandler, emailEventListenerInterface: UserEmailEventListenerInterface) {.base.}
method fireEmailEvent*(this: UserEmailEventHandler) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/communication/smtp/event/EmailEvent as EmailEventModule
export EmailEventModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventHandler(this: UserEmailEventHandler) =
    
    
    
    discard

proc initUserEmailEventHandler*(this: UserEmailEventHandler) =
        this.initFieldsUserEmailEventHandler()
        this.emailVector = newBasicArrayListD()

proc newUserEmailEventHandler*(): UserEmailEventHandler =
    result = jnewNamed(UserEmailEventHandler(), "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler")
    initUserEmailEventHandler(result)

method receiveEmailInfo*(this: UserEmailEventHandler, userEmailEventNameData: UserEmailEventNameData, emailInfo: EmailInfo) {.base.} =
        this.userEmailEventNameData = userEmailEventNameData
        this.emailInfo = emailInfo
        this.fireEmailEvent()

method addListener*(this: UserEmailEventHandler, vector: BasicArrayList) {.base.} =
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var userEmailEventListenerInterface: UserEmailEventListenerInterface = UserEmailEventListenerInterface(JObject(vector.get(index)))
                this.addListener(userEmailEventListenerInterface)

method addListener*(this: UserEmailEventHandler, emailEventListenerInterface: UserEmailEventListenerInterface) {.base.} =
        this.emailVector.add(emailEventListenerInterface)

method removeListener*(this: UserEmailEventHandler, emailEventListenerInterface: UserEmailEventListenerInterface) {.base.} =
        this.emailVector.remove(emailEventListenerInterface)

method fireEmailEvent*(this: UserEmailEventHandler) {.base.} =
        var emailEvent: EmailEvent = newEmailEvent(this, this.userEmailEventNameData, this.emailInfo, 0)
        let size: int32 = this.emailVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var emailEventListenerInterface: UserEmailEventListenerInterface = UserEmailEventListenerInterface(JObject(this.emailVector.get(index)))
                emailEventListenerInterface.onEmailSendRequest(emailEvent)

