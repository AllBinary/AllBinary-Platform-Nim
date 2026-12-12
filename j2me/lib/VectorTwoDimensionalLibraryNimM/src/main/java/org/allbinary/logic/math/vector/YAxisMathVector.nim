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
import org/allbinary/logic/math/vector/MathVector as MathVectorModule
export MathVectorModule

type
    YAxisMathVector* = ref object of MathVector

proc newYAxisMathVector*(magnitudeBasicDecimal: BasicDecimal, direction: int32): YAxisMathVector
proc initYAxisMathVector*(this: YAxisMathVector, magnitudeBasicDecimal: BasicDecimal, direction: int32)
method getResult*(this: YAxisMathVector): BasicDecimal {.discardable.}
method calculate*(this: YAxisMathVector) {.base.}

import org/allbinary/logic/math/vector/YAxisMathVectorUtil as YAxisMathVectorUtilModule
export YAxisMathVectorUtilModule


proc initYAxisMathVector*(this: YAxisMathVector, magnitudeBasicDecimal: BasicDecimal, direction: int32) =
        initMathVector(this, magnitudeBasicDecimal, direction)
        this.calculate()

proc newYAxisMathVector*(magnitudeBasicDecimal: BasicDecimal, direction: int32): YAxisMathVector =
    result = jnewNamed(YAxisMathVector(), "org.allbinary.logic.math.vector.YAxisMathVector")
    initYAxisMathVector(result, magnitudeBasicDecimal, direction)

method getResult*(this: YAxisMathVector): BasicDecimal {.discardable.} =
        return this.resultBasicDecimal

method calculate*(this: YAxisMathVector) {.base.} =
        var jresult: int64 = YAxisMathVectorUtil.calculate(this.getMagnitude().getUnscaled(), this.getDirection())
        this.resultBasicDecimal = newBasicDecimal(jresult)

when declared(newYAxisMathVectorHook2):
    newYAxisMathVectorHook2 = proc (magnitudeBasicDecimal: BasicDecimal, direction: int32): MathVector = newYAxisMathVector(magnitudeBasicDecimal, direction)

