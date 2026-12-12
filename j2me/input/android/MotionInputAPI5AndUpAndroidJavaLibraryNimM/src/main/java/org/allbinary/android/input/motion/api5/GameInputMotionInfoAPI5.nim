#[
 
  AllBinary Open License Version 1
  Copyright (c) 2009 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api5

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/android/input/motion/GameInputMotionInfo as GameInputMotionInfoModule
export GameInputMotionInfoModule

type
    GameInputMotionInfoAPI5* = ref object of GameInputMotionInfo

proc newGameInputMotionInfoAPI5*(): GameInputMotionInfoAPI5
proc initGameInputMotionInfoAPI5*(this: GameInputMotionInfoAPI5)
proc getInstance*(t: typedesc[GameInputMotionInfoAPI5]): GameInputMotionInfoAPI5 {.discardable.}


var GameInputMotionInfoAPI5_instanceValue: GameInputMotionInfoAPI5
var GameInputMotionInfoAPI5_instanceSet = false
var GameInputMotionInfoAPI5_instanceFailed = false
proc instance*(t: typedesc[GameInputMotionInfoAPI5]): GameInputMotionInfoAPI5 =
    if not GameInputMotionInfoAPI5_instanceSet:
        GameInputMotionInfoAPI5_instanceSet = true
        try:
            GameInputMotionInfoAPI5_instanceValue = newGameInputMotionInfoAPI5()
        except JException:
            GameInputMotionInfoAPI5_instanceFailed = true
            raise
    elif GameInputMotionInfoAPI5_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameInputMotionInfoAPI5")
    GameInputMotionInfoAPI5_instanceValue


proc getInstance*(t: typedesc[GameInputMotionInfoAPI5]): GameInputMotionInfoAPI5 {.discardable.} =
        return GameInputMotionInfoAPI5.instance

proc initGameInputMotionInfoAPI5*(this: GameInputMotionInfoAPI5) =
        initGameInputMotionInfo(this, Integer.MAX_VALUE, 10)

proc newGameInputMotionInfoAPI5*(): GameInputMotionInfoAPI5 =
    result = jnewNamed(GameInputMotionInfoAPI5(), "org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5")
    initGameInputMotionInfoAPI5(result)

when defined(jStaticCheck):
    proc jStaticCheckGameInputMotionInfoAPI5() {.used.} =
        discard GameInputMotionInfoAPI5.getInstance()
        discard GameInputMotionInfoAPI5.instance


when defined(jClinits):
    proc jclinitGameInputMotionInfoAPI5*() =
        discard GameInputMotionInfoAPI5.instance


when declared(newGameInputMotionInfoAPI5Hook0):
    newGameInputMotionInfoAPI5Hook0 = proc (): GameInputMotionInfo = newGameInputMotionInfoAPI5()

