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
# package org.allbinary.logic.communication.java.vm.stats

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/Runtime as RuntimeModule
export RuntimeModule

type
    JvmStatistics* = ref object of JObject
        runtime*: Runtime

proc newJvmStatistics*(): JvmStatistics
proc initJvmStatistics*(this: JvmStatistics)
method getFreeMemoryBytes*(this: JvmStatistics): int64 {.base, discardable.}
method getFreeMemoryKilobytes*(this: JvmStatistics): int64 {.base, discardable.}
method getFreeMemoryMegabytes*(this: JvmStatistics): int64 {.base, discardable.}
method getMaxMemoryBytes*(this: JvmStatistics): int64 {.base, discardable.}
method getMaxMemoryKilobytes*(this: JvmStatistics): int64 {.base, discardable.}
method getMaxMemoryMegabytes*(this: JvmStatistics): int64 {.base, discardable.}
method getTotalMemoryBytes*(this: JvmStatistics): int64 {.base, discardable.}
method getTotalMemoryKilobytes*(this: JvmStatistics): int64 {.base, discardable.}
method getTotalMemoryMegabytes*(this: JvmStatistics): int64 {.base, discardable.}
method getFreeMemoryBytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getFreeMemoryKilobytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getFreeMemoryMegabytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getMaxMemoryBytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getMaxMemoryKilobytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getMaxMemoryMegabytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getTotalMemoryBytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getTotalMemoryKilobytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getTotalMemoryMegabytesLong*(this: JvmStatistics): int64 {.base, discardable.}
method getFreeMemoryBytesString*(this: JvmStatistics): string {.base, discardable.}
method getFreeMemoryKilobytesString*(this: JvmStatistics): string {.base, discardable.}
method getFreeMemoryMegabytesString*(this: JvmStatistics): string {.base, discardable.}
method getMaxMemoryBytesString*(this: JvmStatistics): string {.base, discardable.}
method getMaxMemoryKilobytesString*(this: JvmStatistics): string {.base, discardable.}
method getMaxMemoryMegabytesString*(this: JvmStatistics): string {.base, discardable.}
method getTotalMemoryBytesString*(this: JvmStatistics): string {.base, discardable.}
method getTotalMemoryKilobytesString*(this: JvmStatistics): string {.base, discardable.}
method getTotalMemoryMegabytesString*(this: JvmStatistics): string {.base, discardable.}
method getNumberOfThreads*(this: JvmStatistics): int64 {.base, discardable.}
method getNumberOfThreadsLong*(this: JvmStatistics): int64 {.base, discardable.}
method getNumberOfThreadsString*(this: JvmStatistics): string {.base, discardable.}
method collectGarbage*(this: JvmStatistics) {.base.}



# Java field initializers run after the base initializer
proc initFieldsJvmStatistics(this: JvmStatistics) =
    
    discard

proc initJvmStatistics*(this: JvmStatistics) =
        this.initFieldsJvmStatistics()
        this.runtime = Runtime.getRuntime()

proc newJvmStatistics*(): JvmStatistics =
    result = jnewNamed(JvmStatistics(), "org.allbinary.logic.communication.java.vm.stats.JvmStatistics")
    initJvmStatistics(result)

method getFreeMemoryBytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.runtime.freeMemory()

method getFreeMemoryKilobytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getFreeMemoryBytes() div 1024'i64

method getFreeMemoryMegabytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getFreeMemoryKilobytes() div 1024'i64

method getMaxMemoryBytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.runtime.maxMemory()

method getMaxMemoryKilobytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getMaxMemoryBytes() div 1024'i64

method getMaxMemoryMegabytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getMaxMemoryKilobytes() div 1024'i64

method getTotalMemoryBytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.runtime.totalMemory()

method getTotalMemoryKilobytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getTotalMemoryBytes() div 1024'i64

method getTotalMemoryMegabytes*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getTotalMemoryKilobytes() div 1024'i64

method getFreeMemoryBytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getFreeMemoryBytes()

method getFreeMemoryKilobytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getFreeMemoryKilobytes()

method getFreeMemoryMegabytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getFreeMemoryMegabytes()

method getMaxMemoryBytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getMaxMemoryBytes()

method getMaxMemoryKilobytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getMaxMemoryKilobytes()

method getMaxMemoryMegabytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getMaxMemoryMegabytes()

method getTotalMemoryBytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getTotalMemoryBytes()

method getTotalMemoryKilobytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getTotalMemoryKilobytes()

method getTotalMemoryMegabytesLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getTotalMemoryMegabytes()

method getFreeMemoryBytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getFreeMemoryBytesLong().toString()

method getFreeMemoryKilobytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getFreeMemoryKilobytesLong().toString()

method getFreeMemoryMegabytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getFreeMemoryMegabytesLong().toString()

method getMaxMemoryBytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getMaxMemoryBytesLong().toString()

method getMaxMemoryKilobytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getMaxMemoryKilobytesLong().toString()

method getMaxMemoryMegabytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getMaxMemoryMegabytesLong().toString()

method getTotalMemoryBytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getTotalMemoryBytesLong().toString()

method getTotalMemoryKilobytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getTotalMemoryKilobytesLong().toString()

method getTotalMemoryMegabytesString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getTotalMemoryMegabytesLong().toString()

method getNumberOfThreads*(this: JvmStatistics): int64 {.base, discardable.} =
        return JThread.activeCount()

method getNumberOfThreadsLong*(this: JvmStatistics): int64 {.base, discardable.} =
        return this.getNumberOfThreads()

method getNumberOfThreadsString*(this: JvmStatistics): string {.base, discardable.} =
        return this.getNumberOfThreadsLong().toString()

method collectGarbage*(this: JvmStatistics) {.base.} =
        this.runtime.gc()

