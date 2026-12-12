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
# package org.allbinary.debug

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Long as LongModule
export LongModule
import org/allbinary/debug/DebugInterface as DebugInterfaceModule
export DebugInterfaceModule

type
    AndroidDebug* = ref object of DebugInterface
        startTime*: int64
        running*: bool
        bufferSize*: int32

proc newAndroidDebug*(): AndroidDebug
method start*(this: AndroidDebug)
method stop*(this: AndroidDebug)
method getMaxTime*(this: AndroidDebug): int64 {.discardable.}
method setStartTime*(this: AndroidDebug, startTime: int64) {.base.}
method getStartTime*(this: AndroidDebug): int64 {.discardable.}
method setRunning*(this: AndroidDebug, running: bool) {.base.}
method isRunning*(this: AndroidDebug): bool {.discardable.}

import android/os/Debug as DebugModule
export DebugModule


# Java field initializers run after the base initializer
proc initFieldsAndroidDebug(this: AndroidDebug) =
    this.startTime = Long.MAX_VALUE
    this.running = false
    this.bufferSize = 32 * 1024 *% 1024
    discard

proc initAndroidDebug*(this: AndroidDebug) =
    this.initFieldsAndroidDebug()

proc newAndroidDebug*(): AndroidDebug =
    result = jnewNamed(AndroidDebug(), "org.allbinary.debug.AndroidDebug")
    initAndroidDebug(result)

method start*(this: AndroidDebug) =
        this.setStartTime(jCurrentTimeMillis())
        Debug.startMethodTracing("trace", this.bufferSize)
        this.setRunning(true)

method stop*(this: AndroidDebug) =
        this.startTime = Long.MAX_VALUE
        Debug.stopMethodTracing()
        this.setRunning(false)

method getMaxTime*(this: AndroidDebug): int64 {.discardable.} =
        return 120000'i64

method setStartTime*(this: AndroidDebug, startTime: int64) {.base.} =
        this.startTime = startTime

method getStartTime*(this: AndroidDebug): int64 {.discardable.} =
        return this.startTime

method setRunning*(this: AndroidDebug, running: bool) {.base.} =
        this.running = running

method isRunning*(this: AndroidDebug): bool {.discardable.} =
        return this.running

