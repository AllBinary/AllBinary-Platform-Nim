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
# package org.allbinary.game.init

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/init/GameInitializationInterface as GameInitializationInterfaceModule
export GameInitializationInterfaceModule

type
    GameInitializationInterfaceFactoryInterface* = ref object of JObject

proc newGameInitializationInterfaceFactoryInterface*(): GameInitializationInterfaceFactoryInterface = GameInitializationInterfaceFactoryInterface()



method getInstance*(this: GameInitializationInterfaceFactoryInterface): GameInitializationInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

