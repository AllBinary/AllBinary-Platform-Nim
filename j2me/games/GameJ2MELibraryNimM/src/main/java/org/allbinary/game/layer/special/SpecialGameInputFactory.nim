#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/special/SpecialGameInput as SpecialGameInputModule
export SpecialGameInputModule

type
    SpecialGameInputFactory* = ref object of JObject

proc newSpecialGameInputFactory*(): SpecialGameInputFactory


var SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTValue: SpecialGameInput
var SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTSet = false
var SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTFailed = false
proc NO_SPECIAL_GAME_INPUT*(t: typedesc[SpecialGameInputFactory]): SpecialGameInput =
    if not SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTSet:
        SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTSet = true
        try:
            SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTValue = newSpecialGameInput()
        except JException:
            SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTFailed = true
            raise
    elif SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpecialGameInputFactory")
    SpecialGameInputFactory_NO_SPECIAL_GAME_INPUTValue


proc initSpecialGameInputFactory*(this: SpecialGameInputFactory) =
    discard

proc newSpecialGameInputFactory*(): SpecialGameInputFactory =
    result = jnewNamed(SpecialGameInputFactory(), "org.allbinary.game.layer.special.SpecialGameInputFactory")
    initSpecialGameInputFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckSpecialGameInputFactory() {.used.} =
        discard SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT


when defined(jClinits):
    proc jclinitSpecialGameInputFactory*() =
        discard SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT


