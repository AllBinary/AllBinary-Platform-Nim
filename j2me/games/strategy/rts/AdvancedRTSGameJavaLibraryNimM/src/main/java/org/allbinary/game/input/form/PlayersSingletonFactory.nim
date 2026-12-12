#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PlayersSingletonFactory* = ref object of JObject

proc newPlayersSingletonFactory*(): PlayersSingletonFactory


var PlayersSingletonFactory_totalValue: int32
var PlayersSingletonFactory_totalSet = false
var PlayersSingletonFactory_totalFailed = false
proc total*(t: typedesc[PlayersSingletonFactory]): int32 =
    if not PlayersSingletonFactory_totalSet:
        PlayersSingletonFactory_totalSet = true
        try:
            PlayersSingletonFactory_totalValue = 0
        except JException:
            PlayersSingletonFactory_totalFailed = true
            raise
    elif PlayersSingletonFactory_totalFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PlayersSingletonFactory")
    PlayersSingletonFactory_totalValue
proc `total=`*(t: typedesc[PlayersSingletonFactory], value: int32) =
    PlayersSingletonFactory_totalSet = true
    PlayersSingletonFactory_totalValue = value


proc initPlayersSingletonFactory*(this: PlayersSingletonFactory) =
    discard

proc newPlayersSingletonFactory*(): PlayersSingletonFactory =
    result = jnewNamed(PlayersSingletonFactory(), "org.allbinary.game.input.form.PlayersSingletonFactory")
    initPlayersSingletonFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckPlayersSingletonFactory() {.used.} =
        discard PlayersSingletonFactory.total


when defined(jClinits):
    proc jclinitPlayersSingletonFactory*() =
        discard PlayersSingletonFactory.total


