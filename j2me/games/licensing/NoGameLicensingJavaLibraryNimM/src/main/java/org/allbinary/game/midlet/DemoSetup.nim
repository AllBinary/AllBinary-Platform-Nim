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
# package org.allbinary.game.midlet

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/midlet/GameMidlet as GameMidletModule
export GameMidletModule

type
    DemoSetup* = ref object of JObject

proc newDemoSetup*(): DemoSetup
method init*(this: DemoSetup, gameMidlet: GameMidlet) {.base.}



proc initDemoSetup*(this: DemoSetup) =
    discard

proc newDemoSetup*(): DemoSetup =
    result = jnewNamed(DemoSetup(), "org.allbinary.game.midlet.DemoSetup")
    initDemoSetup(result)

method init*(this: DemoSetup, gameMidlet: GameMidlet) {.base.} =
        discard

