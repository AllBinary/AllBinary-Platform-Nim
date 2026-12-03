#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/layer/LayerInterfaceFactoryInterface as LayerInterfaceFactoryInterfaceModule
export LayerInterfaceFactoryInterfaceModule

type
    CostLayerInterfaceFactoryInterface* = ref object of LayerInterfaceFactoryInterface

proc newCostLayerInterfaceFactoryInterface*(): CostLayerInterfaceFactoryInterface = CostLayerInterfaceFactoryInterface()



method getCost*(this: CostLayerInterfaceFactoryInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCost")

