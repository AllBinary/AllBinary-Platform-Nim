#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.state

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/state/GameState as GameStateModule
export GameStateModule

type
    RaceGameStateFactory* = ref object of JObject
        START_GAME_STATE*: GameState
        YELLOW_LIGHT_GAME_STATE*: GameState
        RED_LIGHT_GAME_STATE*: GameState

proc newRaceGameStateFactory*(): RaceGameStateFactory
proc getInstance*(t: typedesc[RaceGameStateFactory]): RaceGameStateFactory {.discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/game/state/GameStateFactory as GameStateFactoryModule
export GameStateFactoryModule

var RaceGameStateFactory_instanceValue: JObject
var RaceGameStateFactory_instanceSet = false
var RaceGameStateFactory_instanceFailed = false
proc instance*(t: typedesc[RaceGameStateFactory]): JObject =
    if not RaceGameStateFactory_instanceSet:
        RaceGameStateFactory_instanceSet = true
        try:
            RaceGameStateFactory_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            RaceGameStateFactory_instanceFailed = true
            raise
    elif RaceGameStateFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RaceGameStateFactory")
    RaceGameStateFactory_instanceValue
proc `instance=`*(t: typedesc[RaceGameStateFactory], value: JObject) =
    RaceGameStateFactory_instanceSet = true
    RaceGameStateFactory_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsRaceGameStateFactory(this: RaceGameStateFactory) =
    this.START_GAME_STATE = GameStateFactory.getInstance().createGameState("START_GAME_STATE")
    this.YELLOW_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("YELLOW_LIGHT_GAME_STATE")
    this.RED_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("RED_LIGHT_GAME_STATE")
    discard

proc initRaceGameStateFactory*(this: RaceGameStateFactory) =
    this.initFieldsRaceGameStateFactory()

proc newRaceGameStateFactory*(): RaceGameStateFactory =
    result = jnewNamed(RaceGameStateFactory(), "org.allbinary.game.state.RaceGameStateFactory")
    initRaceGameStateFactory(result)

proc getInstance*(t: typedesc[RaceGameStateFactory]): RaceGameStateFactory {.discardable.} =
        if RaceGameStateFactory.instance == NullUtil.getInstance().NULL_OBJECT:
            RaceGameStateFactory.instance = newRaceGameStateFactory()
        return RaceGameStateFactory(JObject(RaceGameStateFactory.instance))

when defined(jStaticCheck):
    proc jStaticCheckRaceGameStateFactory() {.used.} =
        discard RaceGameStateFactory.getInstance()
        discard RaceGameStateFactory.instance


when defined(jClinits):
    proc jclinitRaceGameStateFactory*() =
        discard RaceGameStateFactory.instance


