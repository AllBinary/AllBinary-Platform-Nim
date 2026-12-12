#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.util

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Stack as StackModule
export StackModule

type
    ABStack* = ref object of Stack

proc newABStack*(): ABStack
method push*(this: ABStack, item: JObject): JObject {.discardable.}
method pop*(this: ABStack): JObject {.discardable.}
method peek*(this: ABStack): JObject {.discardable.}
method empty*(this: ABStack): bool {.discardable.}
method search*(this: ABStack, obj: JObject): int32 {.discardable.}
method removeElement*(this: ABStack, obj: JObject): bool {.discardable.}



proc initABStack*(this: ABStack) =
    when declared(initStack): initStack(this)

proc newABStack*(): ABStack =
    result = jnewNamed(ABStack(), "org.allbinary.util.ABStack")
    initABStack(result)

method push*(this: ABStack, item: JObject): JObject {.discardable.} =
        return procCall(Stack(this).push(item))

method pop*(this: ABStack): JObject {.discardable.} =
        return procCall(Stack(this).pop())

method peek*(this: ABStack): JObject {.discardable.} =
        return procCall(Stack(this).peek())

method empty*(this: ABStack): bool {.discardable.} =
        return procCall(Stack(this).empty())

method search*(this: ABStack, obj: JObject): int32 {.discardable.} =
        return procCall(Stack(this).search(obj))

method removeElement*(this: ABStack, obj: JObject): bool {.discardable.} =
        return procCall(Stack(this).removeElement(obj))

when declared(newABStackHook0):
    newABStackHook0 = proc (): Stack = newABStack()

