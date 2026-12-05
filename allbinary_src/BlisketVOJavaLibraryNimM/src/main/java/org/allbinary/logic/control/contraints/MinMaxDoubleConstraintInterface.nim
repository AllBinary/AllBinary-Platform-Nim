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
    MinMaxDoubleConstraintInterface* = ref object of JObject

proc newMinMaxDoubleConstraintInterface*(): MinMaxDoubleConstraintInterface = MinMaxDoubleConstraintInterface()



method getMax*(this: MinMaxDoubleConstraintInterface): float64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMax")

method getMin*(this: MinMaxDoubleConstraintInterface): float64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMin")

method setMax*(this: MinMaxDoubleConstraintInterface, max: float64) {.base.} =
        raise newJException("AbstractMethodError", "setMax")

method setMin*(this: MinMaxDoubleConstraintInterface, min: float64) {.base.} =
        raise newJException("AbstractMethodError", "setMin")

