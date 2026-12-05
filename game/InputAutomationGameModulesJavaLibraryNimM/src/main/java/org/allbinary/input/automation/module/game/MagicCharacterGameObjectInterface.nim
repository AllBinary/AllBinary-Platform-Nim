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
import org/allbinary/input/automation/module/game/HitPointGameObjectInterface as HitPointGameObjectInterfaceModule
export HitPointGameObjectInterfaceModule
import org/allbinary/input/automation/module/game/MagicGameObjectInterface as MagicGameObjectInterfaceModule
export MagicGameObjectInterfaceModule

type
    MagicCharacterGameObjectInterface* = ref object of JObject

proc newMagicCharacterGameObjectInterface*(): MagicCharacterGameObjectInterface = MagicCharacterGameObjectInterface()



method getHitPointGameObjectInterface*(this: MagicCharacterGameObjectInterface): HitPointGameObjectInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHitPointGameObjectInterface")

method getMagicGameObjectInterface*(this: MagicCharacterGameObjectInterface): MagicGameObjectInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMagicGameObjectInterface")

