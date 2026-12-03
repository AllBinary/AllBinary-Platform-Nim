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
import org/allbinary/game/layer/CostLayerInterfaceFactoryInterface as CostLayerInterfaceFactoryInterfaceModule
export CostLayerInterfaceFactoryInterfaceModule

type
    DemoLockedWithCostLayerInterfaceFactoryInterface* = ref object of CostLayerInterfaceFactoryInterface

proc newDemoLockedWithCostLayerInterfaceFactoryInterface*(): DemoLockedWithCostLayerInterfaceFactoryInterface = DemoLockedWithCostLayerInterfaceFactoryInterface()



method isDemoLocked*(this: DemoLockedWithCostLayerInterfaceFactoryInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isDemoLocked")

