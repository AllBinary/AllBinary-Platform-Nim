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
# package org.allbinary.business.time.modified

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import org/allbinary/business/time/Time as TimeModule
export TimeModule

type
    TimeLastModified* = ref object of Time

proc newTimeLastModified*(time: string): TimeLastModified
proc newTimeLastModified*(time: int64): TimeLastModified
proc initTimeLastModified*(this: TimeLastModified, time: string)
proc initTimeLastModified*(this: TimeLastModified, time: int64)



proc initTimeLastModified*(this: TimeLastModified, time: string) =
        initTime(this, jParseLong(time))

proc newTimeLastModified*(time: string): TimeLastModified =
    result = jnewNamed(TimeLastModified(), "org.allbinary.business.time.modified.TimeLastModified")
    initTimeLastModified(result, time)

proc initTimeLastModified*(this: TimeLastModified, time: int64) =
        initTime(this, time)

proc newTimeLastModified*(time: int64): TimeLastModified =
    result = jnewNamed(TimeLastModified(), "org.allbinary.business.time.modified.TimeLastModified")
    initTimeLastModified(result, time)

when declared(newTimeLastModifiedHook1):
    newTimeLastModifiedHook1 = proc (time: string): Time = newTimeLastModified(time)

when declared(newTimeLastModifiedHook1long):
    newTimeLastModifiedHook1long = proc (time: int64): Time = newTimeLastModified(time)

