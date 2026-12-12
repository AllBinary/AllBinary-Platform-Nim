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
# package org.allbinary.time

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/time/GameTickTimeDelayHelper as GameTickTimeDelayHelperModule
export GameTickTimeDelayHelperModule

type
    GameTickTimeDelayHelperFactory* = ref object of JObject

proc newGameTickTimeDelayHelperFactory*(): GameTickTimeDelayHelperFactory
proc initGameTickTimeDelayHelperFactory*(this: GameTickTimeDelayHelperFactory)
proc getInstance*(t: typedesc[GameTickTimeDelayHelperFactory]): GameTickTimeDelayHelper {.discardable.}


var GameTickTimeDelayHelperFactory_instanceValue: GameTickTimeDelayHelper
var GameTickTimeDelayHelperFactory_instanceSet = false
var GameTickTimeDelayHelperFactory_instanceFailed = false
proc instance*(t: typedesc[GameTickTimeDelayHelperFactory]): GameTickTimeDelayHelper =
    if not GameTickTimeDelayHelperFactory_instanceSet:
        GameTickTimeDelayHelperFactory_instanceSet = true
        try:
            GameTickTimeDelayHelperFactory_instanceValue = newGameTickTimeDelayHelper(-1)
        except JException:
            GameTickTimeDelayHelperFactory_instanceFailed = true
            raise
    elif GameTickTimeDelayHelperFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameTickTimeDelayHelperFactory")
    GameTickTimeDelayHelperFactory_instanceValue


proc getInstance*(t: typedesc[GameTickTimeDelayHelperFactory]): GameTickTimeDelayHelper {.discardable.} =
        return GameTickTimeDelayHelperFactory.instance

proc initGameTickTimeDelayHelperFactory*(this: GameTickTimeDelayHelperFactory) =
        discard
        discard

proc newGameTickTimeDelayHelperFactory*(): GameTickTimeDelayHelperFactory =
    result = jnewNamed(GameTickTimeDelayHelperFactory(), "org.allbinary.time.GameTickTimeDelayHelperFactory")
    initGameTickTimeDelayHelperFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckGameTickTimeDelayHelperFactory() {.used.} =
        discard GameTickTimeDelayHelperFactory.getInstance()
        discard GameTickTimeDelayHelperFactory.instance


when defined(jClinits):
    proc jclinitGameTickTimeDelayHelperFactory*() =
        discard GameTickTimeDelayHelperFactory.instance


