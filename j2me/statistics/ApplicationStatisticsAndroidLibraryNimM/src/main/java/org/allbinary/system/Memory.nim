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
# package org.allbinary.system

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runtime as RuntimeModule
export RuntimeModule

#ActualPlatform
type
    Memory* = ref object of JObject

proc newMemory*(): Memory
proc getInfo*(t: typedesc[Memory]): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


proc initMemory*(this: Memory) =
    discard

proc newMemory*(): Memory =
    result = jnewNamed(Memory(), "org.allbinary.system.Memory")
    initMemory(result)

proc getInfo*(t: typedesc[Memory]): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        var maxUtilizedMemoryAvailable: int64 = Runtime.getRuntime().maxMemory()
        var memoryUsed: int64 = Runtime.getRuntime().totalMemory()
        stringBuffer.append("APK Memory: Available: ")
        stringBuffer.appendlong(maxUtilizedMemoryAvailable)
        stringBuffer.append("/")
        stringBuffer.appendlong(Runtime.getRuntime().maxMemory())
        stringBuffer.append(" Used: ")
        stringBuffer.appendlong(memoryUsed)
        stringBuffer.append(" Free: ")
        stringBuffer.appendlong(maxUtilizedMemoryAvailable -% memoryUsed)
        stringBuffer.append("/")
        stringBuffer.appendlong(Runtime.getRuntime().maxMemory() -% memoryUsed)
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckMemory() {.used.} =
        discard Memory.getInfo()


