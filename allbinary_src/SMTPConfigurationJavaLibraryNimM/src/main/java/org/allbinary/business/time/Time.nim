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
import java/lang/Long as LongModule
export LongModule

type
    Time* = ref object of JObject
        timeLong*: int64

proc newTime*(time: string): Time
proc newTime*(time: int64): Time
proc initTime*(this: Time, time: string)
proc initTime*(this: Time, time: int64)
method getLong*(this: Time): int64 {.base, discardable.}
method getlong*(this: Time): int64 {.base, discardable.}
method toString*(this: Time): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTime(this: Time) =
    
    discard

proc initTime*(this: Time, time: string) =
        this.initFieldsTime()
        this.timeLong = jParseLong(time)

proc newTime*(time: string): Time =
    result = jnewNamed(Time(), "org.allbinary.business.time.Time")
    initTime(result, time)

proc initTime*(this: Time, time: int64) =
        this.initFieldsTime()
        this.timeLong = time

proc newTime*(time: int64): Time =
    result = jnewNamed(Time(), "org.allbinary.business.time.Time")
    initTime(result, time)

method getLong*(this: Time): int64 {.base, discardable.} =
        return this.timeLong

method getlong*(this: Time): int64 {.base, discardable.} =
        return this.timeLong.longValue()

method toString*(this: Time): string {.discardable.} =
        return this.getLong().toString()

