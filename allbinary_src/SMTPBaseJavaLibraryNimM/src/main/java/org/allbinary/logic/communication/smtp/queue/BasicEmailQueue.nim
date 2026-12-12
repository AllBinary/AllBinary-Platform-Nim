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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/EmailInterface as EmailInterfaceModule
export EmailInterfaceModule
import org/allbinary/logic/util/queue/BasicQueue as BasicQueueModule
export BasicQueueModule
import org/allbinary/logic/communication/smtp/queue/EmailQueueInterface as EmailQueueInterfaceModule
export EmailQueueInterfaceModule

type
    BasicEmailQueue* = ref object of BasicQueue
        logUtil*: LogUtil

converter jAsEmailQueueInterface*(value: BasicEmailQueue): EmailQueueInterface = cast[EmailQueueInterface](value)
proc newBasicEmailQueue*(): BasicEmailQueue
proc initBasicEmailQueue*(this: BasicEmailQueue)
proc getInstance*(t: typedesc[BasicEmailQueue]): BasicEmailQueue {.discardable.}
method offer*(this: BasicEmailQueue, emailInterface: EmailInterface): bool {.discardable.}
method remove*(this: BasicEmailQueue, emailInterface: EmailInterface)
method remove*(this: BasicEmailQueue): EmailInterface {.base, discardable.}
method post*(this: BasicEmailQueue, emailInterface: EmailInterface) {.base.}
method processAllUnsent*(this: BasicEmailQueue) {.base.}
method send*(this: BasicEmailQueue, emailInterface: EmailInterface): bool {.base, discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var BasicEmailQueue_instanceValue: BasicEmailQueue
var BasicEmailQueue_instanceSet = false
var BasicEmailQueue_instanceFailed = false
proc instance*(t: typedesc[BasicEmailQueue]): BasicEmailQueue =
    if not BasicEmailQueue_instanceSet:
        BasicEmailQueue_instanceSet = true
        try:
            BasicEmailQueue_instanceValue = newBasicEmailQueue()
        except JException:
            BasicEmailQueue_instanceFailed = true
            raise
    elif BasicEmailQueue_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicEmailQueue")
    BasicEmailQueue_instanceValue

var BasicEmailQueue_basicEmailQueueValue: BasicEmailQueue
var BasicEmailQueue_basicEmailQueueSet = false
var BasicEmailQueue_basicEmailQueueFailed = false
proc basicEmailQueue*(t: typedesc[BasicEmailQueue]): BasicEmailQueue =
    if not BasicEmailQueue_basicEmailQueueSet:
        BasicEmailQueue_basicEmailQueueSet = true
        try:
            BasicEmailQueue_basicEmailQueueValue = nil
        except JException:
            BasicEmailQueue_basicEmailQueueFailed = true
            raise
    elif BasicEmailQueue_basicEmailQueueFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicEmailQueue")
    BasicEmailQueue_basicEmailQueueValue
proc `basicEmailQueue=`*(t: typedesc[BasicEmailQueue], value: BasicEmailQueue) =
    BasicEmailQueue_basicEmailQueueSet = true
    BasicEmailQueue_basicEmailQueueValue = value


# Java field initializers run after the base initializer
proc initFieldsBasicEmailQueue(this: BasicEmailQueue) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initBasicEmailQueue*(this: BasicEmailQueue) =
        initBasicQueue(this)
        this.initFieldsBasicEmailQueue()
        discard

proc newBasicEmailQueue*(): BasicEmailQueue =
    result = jnewNamed(BasicEmailQueue(), "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue")
    initBasicEmailQueue(result)

proc getInstance*(t: typedesc[BasicEmailQueue]): BasicEmailQueue {.discardable.} =
        if (jIsNil(BasicEmailQueue.basicEmailQueue)):
            BasicEmailQueue.basicEmailQueue = newBasicEmailQueue()
        return BasicEmailQueue.basicEmailQueue

method offer*(this: BasicEmailQueue, emailInterface: EmailInterface): bool {.discardable.} =
        this.offer(JObject(JObject(emailInterface)))
        this.post(emailInterface)
        return true

method remove*(this: BasicEmailQueue, emailInterface: EmailInterface) =
        this.remove(JObject(JObject(emailInterface)))

method remove*(this: BasicEmailQueue): EmailInterface {.base, discardable.} =
        return nil

method post*(this: BasicEmailQueue, emailInterface: EmailInterface) {.base.} =
        if this.send(emailInterface):
            this.remove(emailInterface)
            this.processAllUnsent()

method processAllUnsent*(this: BasicEmailQueue) {.base.} =
        let size: int32 = this.queueVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var emailInterface: EmailInterface = EmailInterface(JObject(this.queueVector.get(index)))
                if this.send(emailInterface):
                    this.remove(emailInterface)
                    this.processAllUnsent()

method send*(this: BasicEmailQueue, emailInterface: EmailInterface): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF(jstr("Sending: ") & jstr(emailInterface.log()), this, "send")
            Transport.send(emailInterface.getMimeMessage())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF(jstr("Email Send Debug: ") & jstr(emailInterface.getDebugInfo()), this, "send")
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.put(jstr("Failed Email Send Debug: ") & jstr(emailInterface.getDebugInfo()), this, "send", e)
            return false

when defined(jStaticCheck):
    proc jStaticCheckBasicEmailQueue() {.used.} =
        discard BasicEmailQueue.getInstance()
        discard BasicEmailQueue.instance
        discard BasicEmailQueue.basicEmailQueue


when defined(jClinits):
    proc jclinitBasicEmailQueue*() =
        discard BasicEmailQueue.instance
        discard BasicEmailQueue.basicEmailQueue


when declared(newBasicEmailQueueHook0):
    newBasicEmailQueueHook0 = proc (): BasicQueue = newBasicEmailQueue()

