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
# package org.allbinary.graphics.j2me

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    StatusFactory* = ref object of JObject
        logUtil*: LogUtil
        SETSTATUS*: string
        STATUS_LABEL*: string

proc newStatusFactory*(): StatusFactory
proc getInstance*(t: typedesc[StatusFactory]): StatusFactory {.discardable.}
method setStatusNoLog*(this: StatusFactory, status: string) {.base.}
method setStatus*(this: StatusFactory, status: string) {.base.}

import org/allbinary/graphics/j2me/MyFrame as MyFrameModule
export MyFrameModule

var StatusFactory_instanceValue: StatusFactory
var StatusFactory_instanceSet = false
var StatusFactory_instanceFailed = false
proc instance*(t: typedesc[StatusFactory]): StatusFactory =
    if not StatusFactory_instanceSet:
        StatusFactory_instanceSet = true
        try:
            StatusFactory_instanceValue = newStatusFactory()
        except JException:
            StatusFactory_instanceFailed = true
            raise
    elif StatusFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StatusFactory")
    StatusFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStatusFactory(this: StatusFactory) =
    this.logUtil = LogUtil.getInstance()
    this.SETSTATUS = "setStatus"
    this.STATUS_LABEL = "Status: "
    discard

proc initStatusFactory*(this: StatusFactory) =
    this.initFieldsStatusFactory()

proc newStatusFactory*(): StatusFactory =
    result = jnewNamed(StatusFactory(), "org.allbinary.graphics.j2me.StatusFactory")
    initStatusFactory(result)

proc getInstance*(t: typedesc[StatusFactory]): StatusFactory {.discardable.} =
        return StatusFactory.instance

method setStatusNoLog*(this: StatusFactory, status: string) {.base.} =
        MyFrame.statusJLabel.setText(status)

method setStatus*(this: StatusFactory, status: string) {.base.} =
        this.setStatusNoLog(status)
        this.logUtil.putF(jstr(this.STATUS_LABEL) & jstr(status), this, this.SETSTATUS)

when defined(jStaticCheck):
    proc jStaticCheckStatusFactory() {.used.} =
        discard StatusFactory.getInstance()
        discard StatusFactory.instance


when defined(jClinits):
    proc jclinitStatusFactory*() =
        discard StatusFactory.instance


