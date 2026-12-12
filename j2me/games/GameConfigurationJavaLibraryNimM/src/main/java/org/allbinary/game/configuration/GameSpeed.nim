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
# package org.allbinary.game.configuration

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GameSpeed* = ref object of JObject

proc newGameSpeed*(): GameSpeed
method getSpeed*(this: GameSpeed): int32 {.base, discardable.}
method getDelay*(this: GameSpeed): int32 {.base, discardable.}
proc getInstance*(t: typedesc[GameSpeed]): GameSpeed {.discardable.}

import org/allbinary/game/configuration/GameConfigurationCentral as GameConfigurationCentralModule
export GameConfigurationCentralModule
import org/allbinary/game/configuration/GameConfiguration as GameConfigurationModule
export GameConfigurationModule

var GameSpeed_instanceValue: GameSpeed
var GameSpeed_instanceSet = false
var GameSpeed_instanceFailed = false
proc instance*(t: typedesc[GameSpeed]): GameSpeed =
    if not GameSpeed_instanceSet:
        GameSpeed_instanceSet = true
        try:
            GameSpeed_instanceValue = newGameSpeed()
        except JException:
            GameSpeed_instanceFailed = true
            raise
    elif GameSpeed_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameSpeed")
    GameSpeed_instanceValue


proc initGameSpeed*(this: GameSpeed) =
    discard

proc newGameSpeed*(): GameSpeed =
    result = jnewNamed(GameSpeed(), "org.allbinary.game.configuration.GameSpeed")
    initGameSpeed(result)

method getSpeed*(this: GameSpeed): int32 {.base, discardable.} =
        var speedGameConfiguration: GameConfiguration = GameConfigurationCentral.getInstance().SPEED
        return (speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue() +% 1)

method getDelay*(this: GameSpeed): int32 {.base, discardable.} =
        var speedGameConfiguration: GameConfiguration = GameConfigurationCentral.getInstance().SPEED
        return 19 *% (speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue())

proc getInstance*(t: typedesc[GameSpeed]): GameSpeed {.discardable.} =
        return GameSpeed.instance

when defined(jStaticCheck):
    proc jStaticCheckGameSpeed() {.used.} =
        discard GameSpeed.getInstance()
        discard GameSpeed.instance


when defined(jClinits):
    proc jclinitGameSpeed*() =
        discard GameSpeed.instance


