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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/Driver as DriverModule
export DriverModule

type
    DriverCompositeInterface* = ref object of JObject

proc newDriverCompositeInterface*(): DriverCompositeInterface = DriverCompositeInterface()



method getDriver*(this: DriverCompositeInterface): Driver {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDriver")

