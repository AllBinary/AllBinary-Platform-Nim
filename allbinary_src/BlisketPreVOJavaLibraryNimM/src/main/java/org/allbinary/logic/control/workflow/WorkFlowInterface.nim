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
# package org.allbinary.logic.control.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule

#extends ValidationComponentInterface, ValidationInterface, ComponentInterface, DomNodeInterface, DataMappingInterface
type
    WorkFlowInterface* = ref object of JObject

proc newWorkFlowInterface*(): WorkFlowInterface = WorkFlowInterface()



method getName*(this: WorkFlowInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method process*(this: WorkFlowInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "process")

