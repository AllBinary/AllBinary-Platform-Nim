#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule

type
    UnitGameInputProcessor* = ref object of GameInputProcessor
        unitLayer*: UnitLayer

proc newUnitGameInputProcessor*(unitLayer: UnitLayer): UnitGameInputProcessor
proc initUnitGameInputProcessor*(this: UnitGameInputProcessor, unitLayer: UnitLayer)



# Java field initializers run after the base initializer
proc initFieldsUnitGameInputProcessor(this: UnitGameInputProcessor) =
    
    discard

proc initUnitGameInputProcessor*(this: UnitGameInputProcessor, unitLayer: UnitLayer) =
        initGameInputProcessor(this)
        this.initFieldsUnitGameInputProcessor()
        this.unitLayer = unitLayer

proc newUnitGameInputProcessor*(unitLayer: UnitLayer): UnitGameInputProcessor =
    result = jnewNamed(UnitGameInputProcessor(), "org.allbinary.game.layer.unit.UnitGameInputProcessor")
    initUnitGameInputProcessor(result, unitLayer)

when declared(newUnitGameInputProcessorHook1):
    newUnitGameInputProcessorHook1 = proc (unitLayer: UnitLayer): GameInputProcessor = newUnitGameInputProcessor(unitLayer)

