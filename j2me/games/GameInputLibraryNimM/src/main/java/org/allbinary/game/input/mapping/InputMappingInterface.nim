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
# package org.allbinary.game.input.mapping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/GameKey as GameKeyModule
export GameKeyModule
import org/allbinary/game/input/Input as InputModule
export InputModule

type
    InputMappingInterface* = ref object of JObject

proc newInputMappingInterface*(): InputMappingInterface = InputMappingInterface()



method processInputMapping*(this: InputMappingInterface, gameKey: GameKey, input: Input) {.base.} =
        raise newJException("AbstractMethodError", "processInputMapping")

