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
import org/allbinary/logic/math/vector/MathVectorInterface as MathVectorInterfaceModule
export MathVectorInterfaceModule

type
    MathVector* = ref object of MathVectorInterface
        magnitudeBasicDecimal*: BasicDecimal
        direction*: int32
        resultBasicDecimal*: BasicDecimal

proc newMathVector*(magnitudeBasicDecimal: BasicDecimal, direction: int32): MathVector
proc initMathVector*(this: MathVector, magnitudeBasicDecimal: BasicDecimal, direction: int32)
method getMagnitude*(this: MathVector): BasicDecimal {.discardable.}
method getDirection*(this: MathVector): int32 {.discardable.}
method getResult*(this: MathVector): BasicDecimal {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsMathVector(this: MathVector) =
    
    
    
    discard

proc initMathVector*(this: MathVector, magnitudeBasicDecimal: BasicDecimal, direction: int32) =
        this.initFieldsMathVector()
        this.magnitudeBasicDecimal = magnitudeBasicDecimal
        this.direction = direction

proc newMathVector*(magnitudeBasicDecimal: BasicDecimal, direction: int32): MathVector =
    result = jnewNamed(MathVector(), "org.allbinary.logic.math.vector.MathVector")
    initMathVector(result, magnitudeBasicDecimal, direction)

method getMagnitude*(this: MathVector): BasicDecimal {.discardable.} =
        return this.magnitudeBasicDecimal

method getDirection*(this: MathVector): int32 {.discardable.} =
        return this.direction

method getResult*(this: MathVector): BasicDecimal {.discardable.} =
        return this.resultBasicDecimal

