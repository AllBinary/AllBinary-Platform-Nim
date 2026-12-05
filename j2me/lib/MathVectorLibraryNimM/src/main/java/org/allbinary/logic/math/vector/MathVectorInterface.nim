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
# package org.allbinary.logic.math.vector

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/math/BasicDecimal as BasicDecimalModule
export BasicDecimalModule

type
    MathVectorInterface* = ref object of JObject

proc newMathVectorInterface*(): MathVectorInterface = MathVectorInterface()



method getDirection*(this: MathVectorInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDirection")

method getMagnitude*(this: MathVectorInterface): BasicDecimal {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMagnitude")

method getResult*(this: MathVectorInterface): BasicDecimal {.base, discardable.} =
        raise newJException("AbstractMethodError", "getResult")

