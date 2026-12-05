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
# package org.allbinary.input.automation.module.game

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/game/MeteredGameObjectInterface as MeteredGameObjectInterfaceModule
export MeteredGameObjectInterfaceModule

type
    HitPointGameObjectInterface* = ref object of MeteredGameObjectInterface

proc newHitPointGameObjectInterface*(): HitPointGameObjectInterface = HitPointGameObjectInterface()



method isMoreThan*(this: HitPointGameObjectInterface, aFloat: float32): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isMoreThan")

method isCloseDeath*(this: HitPointGameObjectInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isCloseDeath")

method isDamaged*(this: HitPointGameObjectInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isDamaged")

