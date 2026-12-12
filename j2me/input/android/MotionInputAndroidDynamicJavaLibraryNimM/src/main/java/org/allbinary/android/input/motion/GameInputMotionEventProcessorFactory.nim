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
import org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor as BaseGameInputMotionEventProcessorModule
export BaseGameInputMotionEventProcessorModule

type
    GameInputMotionEventProcessorFactory* = ref object of JObject

proc newGameInputMotionEventProcessorFactory*(): GameInputMotionEventProcessorFactory
proc getInstance*(t: typedesc[GameInputMotionEventProcessorFactory]): BaseGameInputMotionEventProcessor {.discardable.}

import org/allbinary/android/AndroidInfoFactory as AndroidInfoFactoryModule
export AndroidInfoFactoryModule
import org/allbinary/android/input/motion/api1/GameInputMotionEventProcessorAPI1 as GameInputMotionEventProcessorAPI1Module
export GameInputMotionEventProcessorAPI1Module
import org/allbinary/android/input/motion/api5/GameInputMotionEventProcessorAPI5 as GameInputMotionEventProcessorAPI5Module
export GameInputMotionEventProcessorAPI5Module


proc initGameInputMotionEventProcessorFactory*(this: GameInputMotionEventProcessorFactory) =
    discard

proc newGameInputMotionEventProcessorFactory*(): GameInputMotionEventProcessorFactory =
    result = jnewNamed(GameInputMotionEventProcessorFactory(), "org.allbinary.android.input.motion.GameInputMotionEventProcessorFactory")
    initGameInputMotionEventProcessorFactory(result)

proc getInstance*(t: typedesc[GameInputMotionEventProcessorFactory]): BaseGameInputMotionEventProcessor {.discardable.} =
        var SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        if SDK_VERSION <= 4:
            return GameInputMotionEventProcessorAPI1.getInstance()
        else:
            return GameInputMotionEventProcessorAPI5.getInstance()

when defined(jStaticCheck):
    proc jStaticCheckGameInputMotionEventProcessorFactory() {.used.} =
        discard GameInputMotionEventProcessorFactory.getInstance()


