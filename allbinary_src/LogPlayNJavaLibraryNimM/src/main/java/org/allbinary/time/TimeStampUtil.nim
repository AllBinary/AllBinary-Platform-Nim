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
# package org.allbinary.time

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Date as DateModule
export DateModule

#ActualPlatform
type
    TimeStampUtil* = ref object of JObject

proc newTimeStampUtil*(): TimeStampUtil
proc initTimeStampUtil*(this: TimeStampUtil)
proc getInstance*(t: typedesc[TimeStampUtil]): TimeStampUtil {.discardable.}
method getAsString*(this: TimeStampUtil): string {.base, discardable.}

import com/google/gwt/i18n/client/DateTimeFormat as DateTimeFormatModule
export DateTimeFormatModule

var TimeStampUtil_instanceValue: TimeStampUtil
var TimeStampUtil_instanceSet = false
var TimeStampUtil_instanceFailed = false
proc instance*(t: typedesc[TimeStampUtil]): TimeStampUtil =
    if not TimeStampUtil_instanceSet:
        TimeStampUtil_instanceSet = true
        try:
            TimeStampUtil_instanceValue = newTimeStampUtil()
        except JException:
            TimeStampUtil_instanceFailed = true
            raise
    elif TimeStampUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TimeStampUtil")
    TimeStampUtil_instanceValue


proc getInstance*(t: typedesc[TimeStampUtil]): TimeStampUtil {.discardable.} =
        return TimeStampUtil.instance

proc initTimeStampUtil*(this: TimeStampUtil) =
        discard
        discard

proc newTimeStampUtil*(): TimeStampUtil =
    result = jnewNamed(TimeStampUtil(), "org.allbinary.time.TimeStampUtil")
    initTimeStampUtil(result)

method getAsString*(this: TimeStampUtil): string {.base, discardable.} =
        let simpleDataFormat: DateTimeFormat = DateTimeFormat.getFormat("yyyy-MM-dd HH:mm:ss.SSS")
        let date: Date = newDate()
        return simpleDataFormat.format(date)

when defined(jStaticCheck):
    proc jStaticCheckTimeStampUtil() {.used.} =
        discard TimeStampUtil.getInstance()
        discard TimeStampUtil.instance


when defined(jClinits):
    proc jclinitTimeStampUtil*() =
        discard TimeStampUtil.instance


