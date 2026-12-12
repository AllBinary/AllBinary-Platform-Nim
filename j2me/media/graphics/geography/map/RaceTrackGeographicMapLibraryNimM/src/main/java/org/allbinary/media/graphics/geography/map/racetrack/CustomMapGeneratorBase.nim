#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java

type
    CustomMapGeneratorBase* = ref object of JObject

proc newCustomMapGeneratorBase*(): CustomMapGeneratorBase
method copyMapIntoCustomMap*(this: CustomMapGeneratorBase) {.base.}
method getCustomMapArray*(this: CustomMapGeneratorBase): JArray[JArray[int32]] {.base, discardable.}
method getCustomType*(this: CustomMapGeneratorBase, column: int32, row: int32, currentType: int32): int32 {.base, discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule


proc initCustomMapGeneratorBase*(this: CustomMapGeneratorBase) =
    discard

proc newCustomMapGeneratorBase*(): CustomMapGeneratorBase =
    result = jnewNamed(CustomMapGeneratorBase(), "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase")
    initCustomMapGeneratorBase(result)

method copyMapIntoCustomMap*(this: CustomMapGeneratorBase) {.base.} =
        discard

method getCustomMapArray*(this: CustomMapGeneratorBase): JArray[JArray[int32]] {.base, discardable.} =
        return NullUtil.getInstance().NULL_INT_ARRAY_ARRAY

method getCustomType*(this: CustomMapGeneratorBase, column: int32, row: int32, currentType: int32): int32 {.base, discardable.} =
        return -1

