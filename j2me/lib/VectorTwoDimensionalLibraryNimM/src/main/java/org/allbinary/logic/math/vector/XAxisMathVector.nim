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
    XAxisMathVector* = ref object of MathVector

proc newXAxisMathVector*(magnitudeBasicDecimal: BasicDecimal, direction: int32): XAxisMathVector
proc initXAxisMathVector*(this: XAxisMathVector, magnitudeBasicDecimal: BasicDecimal, direction: int32)
method calculate*(this: XAxisMathVector) {.base.}

import org/allbinary/logic/math/vector/YAxisMathVectorUtil as YAxisMathVectorUtilModule
export YAxisMathVectorUtilModule


proc initXAxisMathVector*(this: XAxisMathVector, magnitudeBasicDecimal: BasicDecimal, direction: int32) =
        initMathVector(this, magnitudeBasicDecimal, direction)
        this.calculate()

proc newXAxisMathVector*(magnitudeBasicDecimal: BasicDecimal, direction: int32): XAxisMathVector =
    result = jnewNamed(XAxisMathVector(), "org.allbinary.logic.math.vector.XAxisMathVector")
    initXAxisMathVector(result, magnitudeBasicDecimal, direction)

method calculate*(this: XAxisMathVector) {.base.} =
        var jresult: int64 = YAxisMathVectorUtil.calculate(this.getMagnitude().getUnscaled(), this.getDirection())
        this.resultBasicDecimal = newBasicDecimal(jresult)

when declared(newXAxisMathVectorHook2):
    newXAxisMathVectorHook2 = proc (magnitudeBasicDecimal: BasicDecimal, direction: int32): MathVector = newXAxisMathVector(magnitudeBasicDecimal, direction)

