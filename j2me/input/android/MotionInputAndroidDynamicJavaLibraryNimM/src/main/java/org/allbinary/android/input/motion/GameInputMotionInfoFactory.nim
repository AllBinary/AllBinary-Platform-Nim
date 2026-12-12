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
# package org.allbinary.android.input.motion

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/android/input/motion/GameInputMotionInfo as GameInputMotionInfoModule
export GameInputMotionInfoModule

type
    GameInputMotionInfoFactory* = ref object of JObject

proc newGameInputMotionInfoFactory*(): GameInputMotionInfoFactory
proc getInstance*(t: typedesc[GameInputMotionInfoFactory]): GameInputMotionInfo {.discardable.}

import org/allbinary/android/AndroidInfoFactory as AndroidInfoFactoryModule
export AndroidInfoFactoryModule
import org/allbinary/android/input/motion/api1/GameInputMotionInfoAPI1 as GameInputMotionInfoAPI1Module
export GameInputMotionInfoAPI1Module
import org/allbinary/android/input/motion/api5/GameInputMotionInfoAPI5 as GameInputMotionInfoAPI5Module
export GameInputMotionInfoAPI5Module


proc initGameInputMotionInfoFactory*(this: GameInputMotionInfoFactory) =
    discard

proc newGameInputMotionInfoFactory*(): GameInputMotionInfoFactory =
    result = jnewNamed(GameInputMotionInfoFactory(), "org.allbinary.android.input.motion.GameInputMotionInfoFactory")
    initGameInputMotionInfoFactory(result)

proc getInstance*(t: typedesc[GameInputMotionInfoFactory]): GameInputMotionInfo {.discardable.} =
        var SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        if SDK_VERSION <= 4:
            return GameInputMotionInfoAPI1.getInstance()
        else:
            return GameInputMotionInfoAPI5.getInstance()

when defined(jStaticCheck):
    proc jStaticCheckGameInputMotionInfoFactory() {.used.} =
        discard GameInputMotionInfoFactory.getInstance()


