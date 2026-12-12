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

#NoPlatform
type
    Memory* = ref object of JObject

proc newMemory*(): Memory
proc getInfo*(t: typedesc[Memory]): string {.discardable.}



proc initMemory*(this: Memory) =
    discard

proc newMemory*(): Memory =
    result = jnewNamed(Memory(), "org.allbinary.system.Memory")
    initMemory(result)

proc getInfo*(t: typedesc[Memory]): string {.discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckMemory() {.used.} =
        discard Memory.getInfo()


