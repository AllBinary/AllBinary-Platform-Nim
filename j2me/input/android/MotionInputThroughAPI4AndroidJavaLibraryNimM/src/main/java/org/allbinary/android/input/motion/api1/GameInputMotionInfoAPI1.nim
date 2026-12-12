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
# package org.allbinary.android.input.motion.api1

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/android/input/motion/GameInputMotionInfo as GameInputMotionInfoModule
export GameInputMotionInfoModule

type
    GameInputMotionInfoAPI1* = ref object of GameInputMotionInfo

proc newGameInputMotionInfoAPI1*(): GameInputMotionInfoAPI1
proc initGameInputMotionInfoAPI1*(this: GameInputMotionInfoAPI1)
proc getInstance*(t: typedesc[GameInputMotionInfoAPI1]): GameInputMotionInfoAPI1 {.discardable.}


var GameInputMotionInfoAPI1_instanceValue: GameInputMotionInfoAPI1
var GameInputMotionInfoAPI1_instanceSet = false
var GameInputMotionInfoAPI1_instanceFailed = false
proc instance*(t: typedesc[GameInputMotionInfoAPI1]): GameInputMotionInfoAPI1 =
    if not GameInputMotionInfoAPI1_instanceSet:
        GameInputMotionInfoAPI1_instanceSet = true
        try:
            GameInputMotionInfoAPI1_instanceValue = newGameInputMotionInfoAPI1()
        except JException:
            GameInputMotionInfoAPI1_instanceFailed = true
            raise
    elif GameInputMotionInfoAPI1_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameInputMotionInfoAPI1")
    GameInputMotionInfoAPI1_instanceValue


proc getInstance*(t: typedesc[GameInputMotionInfoAPI1]): GameInputMotionInfoAPI1 {.discardable.} =
        return GameInputMotionInfoAPI1.instance

proc initGameInputMotionInfoAPI1*(this: GameInputMotionInfoAPI1) =
        initGameInputMotionInfo(this, 4, 1)

proc newGameInputMotionInfoAPI1*(): GameInputMotionInfoAPI1 =
    result = jnewNamed(GameInputMotionInfoAPI1(), "org.allbinary.android.input.motion.api1.GameInputMotionInfoAPI1")
    initGameInputMotionInfoAPI1(result)

when defined(jStaticCheck):
    proc jStaticCheckGameInputMotionInfoAPI1() {.used.} =
        discard GameInputMotionInfoAPI1.getInstance()
        discard GameInputMotionInfoAPI1.instance


when defined(jClinits):
    proc jclinitGameInputMotionInfoAPI1*() =
        discard GameInputMotionInfoAPI1.instance


when declared(newGameInputMotionInfoAPI1Hook0):
    newGameInputMotionInfoAPI1Hook0 = proc (): GameInputMotionInfo = newGameInputMotionInfoAPI1()

