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
# package org.allbinary.game.physics.velocity

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/physics/velocity/BasicVelocityProperties as BasicVelocityPropertiesModule
export BasicVelocityPropertiesModule

type
    VelocityInterfaceCompositeInterface* = ref object of JObject

proc newVelocityInterfaceCompositeInterface*(): VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface()



method getVelocityProperties*(this: VelocityInterfaceCompositeInterface): BasicVelocityProperties {.base, discardable.} =
        raise newJException("AbstractMethodError", "getVelocityProperties")

