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
import java/lang/Double as DoubleModule
export DoubleModule

type
    MeteredGameObjectInterface* = ref object of JObject

proc newMeteredGameObjectInterface*(): MeteredGameObjectInterface = MeteredGameObjectInterface()



method getRatios*(this: MeteredGameObjectInterface): JArray[float64] {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRatios")

method isGood*(this: MeteredGameObjectInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isGood")

method isDropping*(this: MeteredGameObjectInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isDropping")

