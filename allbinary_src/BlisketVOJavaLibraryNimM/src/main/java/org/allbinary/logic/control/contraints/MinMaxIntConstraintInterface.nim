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
# package org.allbinary.logic.control.contraints

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MinMaxIntConstraintInterface* = ref object of JObject

proc newMinMaxIntConstraintInterface*(): MinMaxIntConstraintInterface = MinMaxIntConstraintInterface()



method getMax*(this: MinMaxIntConstraintInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMax")

method getMin*(this: MinMaxIntConstraintInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMin")

method setMax*(this: MinMaxIntConstraintInterface, max: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMax")

method setMin*(this: MinMaxIntConstraintInterface, min: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMin")

