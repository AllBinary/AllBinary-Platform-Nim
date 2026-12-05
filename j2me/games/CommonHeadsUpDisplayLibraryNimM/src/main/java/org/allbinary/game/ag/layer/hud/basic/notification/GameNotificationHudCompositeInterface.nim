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
# package org.allbinary.game.ag.layer.hud.basic.notification

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud as GameNotificationHudModule
export GameNotificationHudModule

type
    GameNotificationHudCompositeInterface* = ref object of JObject

proc newGameNotificationHudCompositeInterface*(): GameNotificationHudCompositeInterface = GameNotificationHudCompositeInterface()



method getGameNotificationHud*(this: GameNotificationHudCompositeInterface): GameNotificationHud {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGameNotificationHud")

