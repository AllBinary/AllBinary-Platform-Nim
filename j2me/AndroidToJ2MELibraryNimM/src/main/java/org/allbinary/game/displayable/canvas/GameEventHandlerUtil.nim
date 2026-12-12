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
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GameEventHandlerUtil* = ref object of JObject

proc newGameEventHandlerUtil*(): GameEventHandlerUtil
proc removeAllListeners*(t: typedesc[GameEventHandlerUtil])

import org/allbinary/android/input/motion/GameInputMotionEventProcessorFactory as GameInputMotionEventProcessorFactoryModule
export GameInputMotionEventProcessorFactoryModule
import org/allbinary/game/input/event/GameKeyEventHandler as GameKeyEventHandlerModule
export GameKeyEventHandlerModule
import org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler as BasicMotionGesturesHandlerModule
export BasicMotionGesturesHandlerModule


proc initGameEventHandlerUtil*(this: GameEventHandlerUtil) =
    discard

proc newGameEventHandlerUtil*(): GameEventHandlerUtil =
    result = jnewNamed(GameEventHandlerUtil(), "org.allbinary.game.displayable.canvas.GameEventHandlerUtil")
    initGameEventHandlerUtil(result)

proc removeAllListeners*(t: typedesc[GameEventHandlerUtil]) =
        BasicMotionGesturesHandler.getInstance().removeAllListeners()
        GameKeyEventHandler.getInstance().removeAllListeners()
        GameInputMotionEventProcessorFactory.getInstance().addListener()

when defined(jStaticCheck):
    proc jStaticCheckGameEventHandlerUtil() {.used.} =
        GameEventHandlerUtil.removeAllListeners()


