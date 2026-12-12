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
import java/util/Enumeration as EnumerationModule
export EnumerationModule
import java/util/Hashtable as HashtableModule
export HashtableModule

type
    ABHashtable* = ref object of Hashtable

proc newABHashtable*(): ABHashtable
proc initABHashtable*(this: ABHashtable)
method size*(this: ABHashtable): int32 {.discardable.}
method isEmpty*(this: ABHashtable): bool {.discardable.}
method elements*(this: ABHashtable): Enumeration {.discardable.}
method contains*(this: ABHashtable, value: JObject): bool {.discardable.}
method containsValue*(this: ABHashtable, value: JObject): bool {.discardable.}
method containsKey*(this: ABHashtable, key: JObject): bool {.discardable.}
method get*(this: ABHashtable, key: JObject): JObject {.discardable.}
method clear*(this: ABHashtable)
method clone*(this: ABHashtable): JObject {.discardable.}
method toString*(this: ABHashtable): string {.discardable.}
method equals*(this: ABHashtable, obj: JObject): bool {.discardable.}
method hashCode*(this: ABHashtable): int32 {.discardable.}



proc initABHashtable*(this: ABHashtable) =
        when declared(initHashtable): initHashtable(this)

proc newABHashtable*(): ABHashtable =
    result = jnewNamed(ABHashtable(), "org.allbinary.util.ABHashtable")
    initABHashtable(result)

method size*(this: ABHashtable): int32 {.discardable.} =
        return procCall(Hashtable(this).size())

method isEmpty*(this: ABHashtable): bool {.discardable.} =
        return procCall(Hashtable(this).isEmpty())

method elements*(this: ABHashtable): Enumeration {.discardable.} =
        return procCall(Hashtable(this).elements())

method contains*(this: ABHashtable, value: JObject): bool {.discardable.} =
        return procCall(Hashtable(this).contains(value))

method containsValue*(this: ABHashtable, value: JObject): bool {.discardable.} =
        return procCall(Hashtable(this).containsValue(value))

method containsKey*(this: ABHashtable, key: JObject): bool {.discardable.} =
        return procCall(Hashtable(this).containsKey(key))

method get*(this: ABHashtable, key: JObject): JObject {.discardable.} =
        return procCall(Hashtable(this).get(key))

method clear*(this: ABHashtable) =
        jSuperStatement(procCall(Hashtable(this).clear()))

method clone*(this: ABHashtable): JObject {.discardable.} =
        return procCall(Hashtable(this).clone())

method toString*(this: ABHashtable): string {.discardable.} =
        return procCall(Hashtable(this).toString())

method equals*(this: ABHashtable, obj: JObject): bool {.discardable.} =
        return procCall(Hashtable(this).equals(obj))

method hashCode*(this: ABHashtable): int32 {.discardable.} =
        return procCall(Hashtable(this).hashCode())

when declared(newABHashtableHook0):
    newABHashtableHook0 = proc (): Hashtable = newABHashtable()

