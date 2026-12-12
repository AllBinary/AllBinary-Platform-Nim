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
# package org.allbinary.business.time.created

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import org/allbinary/business/time/Time as TimeModule
export TimeModule

type
    TimeCreated* = ref object of Time

proc newTimeCreated*(time: string): TimeCreated
proc newTimeCreated*(time: int64): TimeCreated
proc initTimeCreated*(this: TimeCreated, time: string)
proc initTimeCreated*(this: TimeCreated, time: int64)



proc initTimeCreated*(this: TimeCreated, time: string) =
        initTime(this, jParseLong(time))

proc newTimeCreated*(time: string): TimeCreated =
    result = jnewNamed(TimeCreated(), "org.allbinary.business.time.created.TimeCreated")
    initTimeCreated(result, time)

proc initTimeCreated*(this: TimeCreated, time: int64) =
        initTime(this, time)

proc newTimeCreated*(time: int64): TimeCreated =
    result = jnewNamed(TimeCreated(), "org.allbinary.business.time.created.TimeCreated")
    initTimeCreated(result, time)

when declared(newTimeCreatedHook1):
    newTimeCreatedHook1 = proc (time: string): Time = newTimeCreated(time)

when declared(newTimeCreatedHook1long):
    newTimeCreatedHook1long = proc (time: int64): Time = newTimeCreated(time)

