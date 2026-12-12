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
# package org.allbinary.logic.communication.log

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/log/Log as LogModule
export LogModule

type
    LogBuffer* = ref object of JObject
        logUtil*: LogUtil
        logEntryVector*: BasicArrayList

proc newLogBuffer*(): LogBuffer
proc initLogBuffer*(this: LogBuffer)
method add*(this: LogBuffer, log: Log) {.base.}
method logAll*(this: LogBuffer) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsLogBuffer(this: LogBuffer) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initLogBuffer*(this: LogBuffer) =
        this.initFieldsLogBuffer()
        this.logEntryVector = newBasicArrayListD()

proc newLogBuffer*(): LogBuffer =
    result = jnewNamed(LogBuffer(), "org.allbinary.logic.communication.log.LogBuffer")
    initLogBuffer(result)

method add*(this: LogBuffer, log: Log) {.base.} =
        this.logEntryVector.add(log)

method logAll*(this: LogBuffer) {.base.} =
        let size: int32 = this.logEntryVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var log: Log = Log(JObject(this.logEntryVector.get(index)))
                this.logUtil.putL(log)

