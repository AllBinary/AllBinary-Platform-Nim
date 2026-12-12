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
# package org.allbinary.logic.util.queue

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BasicQueue* = ref object of JObject
        queueVector*: BasicArrayList

proc newBasicQueue*(): BasicQueue
proc initBasicQueue*(this: BasicQueue)
method offer*(this: BasicQueue, anyType: JObject): bool {.base, discardable.}
method remove*(this: BasicQueue, anyType: JObject) {.base.}
method removeLast*(this: BasicQueue): JObject {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsBasicQueue(this: BasicQueue) =
    this.queueVector = newBasicArrayListD()
    discard

proc initBasicQueue*(this: BasicQueue) =
        this.initFieldsBasicQueue()
        discard

proc newBasicQueue*(): BasicQueue =
    result = jnewNamed(BasicQueue(), "org.allbinary.logic.util.queue.BasicQueue")
    initBasicQueue(result)

method offer*(this: BasicQueue, anyType: JObject): bool {.base, discardable.} =
        this.queueVector.add(anyType)
        return true

method remove*(this: BasicQueue, anyType: JObject) {.base.} =
        this.queueVector.remove(anyType)

method removeLast*(this: BasicQueue): JObject {.base, discardable.} =
        var anyType: JObject = this.queueVector.get(this.queueVector.size() -% 1)
        this.queueVector.remove(anyType)
        return anyType

