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
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Map as MapModule
export MapModule
import java/util/Set as SetModule
export SetModule

type
    ABHashMap* = ref object of HashMap

proc newABHashMap*(): ABHashMap
method size*(this: ABHashMap): int32 {.discardable.}
method isEmpty*(this: ABHashMap): bool {.discardable.}
method get*(this: ABHashMap, key: JObject): JObject {.discardable.}
method containsKey*(this: ABHashMap, key: JObject): bool {.discardable.}
method put*(this: ABHashMap, key: JObject, value: JObject): JObject {.discardable.}
method putAll*(this: ABHashMap, map: Map)
method remove*(this: ABHashMap, key: JObject): JObject {.discardable.}
method clear*(this: ABHashMap)
method containsValue*(this: ABHashMap, value: JObject): bool {.discardable.}
method keySet*(this: ABHashMap): Set {.discardable.}
method entrySet*(this: ABHashMap): Set {.discardable.}
method getOrDefault*(this: ABHashMap, key: JObject, defaultValue: JObject): JObject {.discardable.}
method putIfAbsent*(this: ABHashMap, key: JObject, value: JObject): JObject {.discardable.}
method clone*(this: ABHashMap): JObject {.discardable.}



proc initABHashMap*(this: ABHashMap) =
    when declared(initHashMap): initHashMap(this)

proc newABHashMap*(): ABHashMap =
    result = jnewNamed(ABHashMap(), "org.allbinary.util.ABHashMap")
    initABHashMap(result)

method size*(this: ABHashMap): int32 {.discardable.} =
        return procCall(HashMap(this).size())

method isEmpty*(this: ABHashMap): bool {.discardable.} =
        return procCall(HashMap(this).isEmpty())

method get*(this: ABHashMap, key: JObject): JObject {.discardable.} =
        return procCall(HashMap(this).get(key))

method containsKey*(this: ABHashMap, key: JObject): bool {.discardable.} =
        return procCall(HashMap(this).containsKey(key))

method put*(this: ABHashMap, key: JObject, value: JObject): JObject {.discardable.} =
        return procCall(HashMap(this).put(key, value))

method putAll*(this: ABHashMap, map: Map) =
        jSuperStatement(procCall(HashMap(this).putAll(map)))

method remove*(this: ABHashMap, key: JObject): JObject {.discardable.} =
        return procCall(HashMap(this).remove(key))

method clear*(this: ABHashMap) =
        jSuperStatement(procCall(HashMap(this).clear()))

method containsValue*(this: ABHashMap, value: JObject): bool {.discardable.} =
        return procCall(HashMap(this).containsValue(value))

method keySet*(this: ABHashMap): Set {.discardable.} =
        return procCall(HashMap(this).keySet())

method entrySet*(this: ABHashMap): Set {.discardable.} =
        return procCall(HashMap(this).entrySet())

method getOrDefault*(this: ABHashMap, key: JObject, defaultValue: JObject): JObject {.discardable.} =
        return procCall(HashMap(this).getOrDefault(key, defaultValue))

method putIfAbsent*(this: ABHashMap, key: JObject, value: JObject): JObject {.discardable.} =
        return procCall(HashMap(this).putIfAbsent(key, value))

method clone*(this: ABHashMap): JObject {.discardable.} =
        return procCall(HashMap(this).clone())

when declared(newABHashMapHook0):
    newABHashMapHook0 = proc (): HashMap = newABHashMap()

