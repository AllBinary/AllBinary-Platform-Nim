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
import java/util/Vector as VectorModule
export VectorModule

type
    ABVector* = ref object of Vector

proc newABVector*(): ABVector
method ensureCapacity*(this: ABVector, minCapacity: int32)
method capacity*(this: ABVector): int32 {.discardable.}
method size*(this: ABVector): int32 {.discardable.}
method isEmpty*(this: ABVector): bool {.discardable.}
method contains*(this: ABVector, obj: JObject): bool {.discardable.}
method indexOf*(this: ABVector, obj: JObject): int32 {.discardable.}
method lastIndexOf*(this: ABVector, obj: JObject): int32 {.discardable.}
method elementAt*(this: ABVector, index: int32): JObject {.discardable.}
method firstElement*(this: ABVector): JObject {.discardable.}
method lastElement*(this: ABVector): JObject {.discardable.}
method setElementAt*(this: ABVector, obj: JObject, index: int32)
method removeElementAt*(this: ABVector, index: int32)
method addElement*(this: ABVector, obj: JObject)
method insertElementAt*(this: ABVector, obj: JObject, index: int32)
method removeElement*(this: ABVector, obj: JObject): bool {.discardable.}
method removeAllElements*(this: ABVector)
method clone*(this: ABVector): JObject {.discardable.}
method toArray*(this: ABVector): JArray[JObject] {.discardable.}
method set*(this: ABVector, index: int32, element: JObject): JObject {.discardable.}
method add*(this: ABVector, element: JObject): bool {.discardable.}
method remove*(this: ABVector, obj: JObject): bool {.discardable.}
method add*(this: ABVector, index: int32, element: JObject)
method remove*(this: ABVector, index: int32): JObject {.discardable.}
method clear*(this: ABVector)
method equals*(this: ABVector, obj: JObject): bool {.discardable.}
method hashCode*(this: ABVector): int32 {.discardable.}
method toString*(this: ABVector): string {.discardable.}
method removeRange*(this: ABVector, fromIndex: int32, toIndex: int32)



proc initABVector*(this: ABVector) =
    when declared(initVector): initVector(this)

proc newABVector*(): ABVector =
    result = jnewNamed(ABVector(), "org.allbinary.util.ABVector")
    initABVector(result)

method ensureCapacity*(this: ABVector, minCapacity: int32) =
        jSuperStatement(procCall(Vector(this).ensureCapacity(minCapacity)))

method capacity*(this: ABVector): int32 {.discardable.} =
        return procCall(Vector(this).capacity())

method size*(this: ABVector): int32 {.discardable.} =
        return procCall(Vector(this).size())

method isEmpty*(this: ABVector): bool {.discardable.} =
        return procCall(Vector(this).isEmpty())

method contains*(this: ABVector, obj: JObject): bool {.discardable.} =
        return procCall(Vector(this).contains(obj))

method indexOf*(this: ABVector, obj: JObject): int32 {.discardable.} =
        return procCall(Vector(this).indexOf(obj))

method lastIndexOf*(this: ABVector, obj: JObject): int32 {.discardable.} =
        return procCall(Vector(this).lastIndexOf(obj))

method elementAt*(this: ABVector, index: int32): JObject {.discardable.} =
        return procCall(Vector(this).elementAt(index))

method firstElement*(this: ABVector): JObject {.discardable.} =
        return procCall(Vector(this).firstElement())

method lastElement*(this: ABVector): JObject {.discardable.} =
        return procCall(Vector(this).lastElement())

method setElementAt*(this: ABVector, obj: JObject, index: int32) =
        jSuperStatement(procCall(Vector(this).setElementAt(obj, index)))

method removeElementAt*(this: ABVector, index: int32) =
        jSuperStatement(procCall(Vector(this).removeElementAt(index)))

method addElement*(this: ABVector, obj: JObject) =
        jSuperStatement(procCall(Vector(this).addElement(obj)))

method insertElementAt*(this: ABVector, obj: JObject, index: int32) =
        jSuperStatement(procCall(Vector(this).insertElementAt(obj, index)))

method removeElement*(this: ABVector, obj: JObject): bool {.discardable.} =
        return procCall(Vector(this).removeElement(obj))

method removeAllElements*(this: ABVector) =
        jSuperStatement(procCall(Vector(this).removeAllElements()))

method clone*(this: ABVector): JObject {.discardable.} =
        return procCall(Vector(this).clone())

method toArray*(this: ABVector): JArray[JObject] {.discardable.} =
        return procCall(Vector(this).toArray())

method set*(this: ABVector, index: int32, element: JObject): JObject {.discardable.} =
        return procCall(Vector(this).set(index, element))

method add*(this: ABVector, element: JObject): bool {.discardable.} =
        return procCall(Vector(this).add(element))

method remove*(this: ABVector, obj: JObject): bool {.discardable.} =
        return procCall(Vector(this).remove(obj))

method add*(this: ABVector, index: int32, element: JObject) =
        jSuperStatement(procCall(Vector(this).add(index, element)))

method remove*(this: ABVector, index: int32): JObject {.discardable.} =
        return procCall(Vector(this).remove(index))

method clear*(this: ABVector) =
        jSuperStatement(procCall(Vector(this).clear()))

method equals*(this: ABVector, obj: JObject): bool {.discardable.} =
        return procCall(Vector(this).equals(obj))

method hashCode*(this: ABVector): int32 {.discardable.} =
        return procCall(Vector(this).hashCode())

method toString*(this: ABVector): string {.discardable.} =
        return procCall(Vector(this).toString())

method removeRange*(this: ABVector, fromIndex: int32, toIndex: int32) =
        jSuperStatement(procCall(Vector(this).removeRange(fromIndex, toIndex)))

when declared(newABVectorHook0):
    newABVectorHook0 = proc (): Vector = newABVector()

