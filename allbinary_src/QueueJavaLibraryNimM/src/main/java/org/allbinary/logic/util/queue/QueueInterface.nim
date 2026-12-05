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

type
    QueueInterface* = ref object of JObject

proc newQueueInterface*(): QueueInterface = QueueInterface()



method offer*(this: QueueInterface, anyType: JObject): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "offer")

method remove*(this: QueueInterface, anyType: JObject) {.base.} =
        raise newJException("AbstractMethodError", "remove")

method remove*(this: QueueInterface): JObject {.base, discardable.} =
        raise newJException("AbstractMethodError", "remove")

