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
# package org.allbinary.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule

type
    BasicLayerProcessorInterface* = ref object of JObject

proc newBasicLayerProcessorInterface*(): BasicLayerProcessorInterface = BasicLayerProcessorInterface()



method process*(this: BasicLayerProcessorInterface, allBinaryLayerManager: AllBinaryLayerManager) {.base.} =
        raise newJException("AbstractMethodError", "process")

