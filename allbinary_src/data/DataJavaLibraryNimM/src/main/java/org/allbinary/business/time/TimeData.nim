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
# package org.allbinary.business.time

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TimeData* = ref object of JObject
        NAME*: string
        START*: string
        END*: string

proc newTimeData*(): TimeData
proc initTimeData*(this: TimeData)
proc getInstance*(t: typedesc[TimeData]): TimeData {.discardable.}


var TimeData_instanceValue: TimeData
var TimeData_instanceSet = false
var TimeData_instanceFailed = false
proc instance*(t: typedesc[TimeData]): TimeData =
    if not TimeData_instanceSet:
        TimeData_instanceSet = true
        try:
            TimeData_instanceValue = newTimeData()
        except JException:
            TimeData_instanceFailed = true
            raise
    elif TimeData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TimeData")
    TimeData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTimeData(this: TimeData) =
    this.NAME = "TIME_NAME"
    this.START = "TIME_START"
    this.END = "TIME_END"
    discard

proc getInstance*(t: typedesc[TimeData]): TimeData {.discardable.} =
        return TimeData.instance

proc initTimeData*(this: TimeData) =
        this.initFieldsTimeData()
        discard

proc newTimeData*(): TimeData =
    result = jnewNamed(TimeData(), "org.allbinary.business.time.TimeData")
    initTimeData(result)

when defined(jStaticCheck):
    proc jStaticCheckTimeData() {.used.} =
        discard TimeData.getInstance()
        discard TimeData.instance


when defined(jClinits):
    proc jclinitTimeData*() =
        discard TimeData.instance


