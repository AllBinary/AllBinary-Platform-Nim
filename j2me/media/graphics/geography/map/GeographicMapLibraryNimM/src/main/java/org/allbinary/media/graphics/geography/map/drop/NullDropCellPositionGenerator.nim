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
# package org.allbinary.media.graphics.geography.map.drop

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator as BaseDropCellPositionGeneratorModule
export BaseDropCellPositionGeneratorModule

type
    NullDropCellPositionGenerator* = ref object of BaseDropCellPositionGenerator

proc newNullDropCellPositionGenerator*(): NullDropCellPositionGenerator
proc getInstance*(t: typedesc[NullDropCellPositionGenerator]): NullDropCellPositionGenerator {.discardable.}


var NullDropCellPositionGenerator_instanceValue: NullDropCellPositionGenerator
var NullDropCellPositionGenerator_instanceSet = false
proc instance*(t: typedesc[NullDropCellPositionGenerator]): NullDropCellPositionGenerator =
    if not NullDropCellPositionGenerator_instanceSet:
        NullDropCellPositionGenerator_instanceSet = true
        NullDropCellPositionGenerator_instanceValue = newNullDropCellPositionGenerator()
    NullDropCellPositionGenerator_instanceValue


proc initNullDropCellPositionGenerator*(this: NullDropCellPositionGenerator) =
    initBaseDropCellPositionGenerator(this)

proc newNullDropCellPositionGenerator*(): NullDropCellPositionGenerator =
    result = NullDropCellPositionGenerator()
    initNullDropCellPositionGenerator(result)

proc getInstance*(t: typedesc[NullDropCellPositionGenerator]): NullDropCellPositionGenerator {.discardable.} =
        return NullDropCellPositionGenerator.instance

when defined(jStaticCheck):
    proc jStaticCheckNullDropCellPositionGenerator() {.used.} =
        discard NullDropCellPositionGenerator.getInstance()
        discard NullDropCellPositionGenerator.instance


when declared(newNullDropCellPositionGeneratorHook0):
    newNullDropCellPositionGeneratorHook0 = proc (): BaseDropCellPositionGenerator = newNullDropCellPositionGenerator()

