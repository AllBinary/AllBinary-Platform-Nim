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
# package org.allbinary.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/canvas/BaseGameStatistics as BaseGameStatisticsModule
export BaseGameStatisticsModule

#NoPlatform
type
    GameStatisticsFactory* = ref object of BaseGameStatistics

proc newGameStatisticsFactory*(): GameStatisticsFactory
proc getInstance*(t: typedesc[GameStatisticsFactory]): GameStatisticsFactory {.discardable.}
method add*(this: GameStatisticsFactory, string: string)
method toString*(this: GameStatisticsFactory): string {.discardable.}


var GameStatisticsFactory_instanceValue: GameStatisticsFactory
var GameStatisticsFactory_instanceSet = false
var GameStatisticsFactory_instanceFailed = false
proc instance*(t: typedesc[GameStatisticsFactory]): GameStatisticsFactory =
    if not GameStatisticsFactory_instanceSet:
        GameStatisticsFactory_instanceSet = true
        try:
            GameStatisticsFactory_instanceValue = newGameStatisticsFactory()
        except JException:
            GameStatisticsFactory_instanceFailed = true
            raise
    elif GameStatisticsFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameStatisticsFactory")
    GameStatisticsFactory_instanceValue


proc initGameStatisticsFactory*(this: GameStatisticsFactory) =
    initBaseGameStatistics(this)

proc newGameStatisticsFactory*(): GameStatisticsFactory =
    result = jnewNamed(GameStatisticsFactory(), "org.allbinary.canvas.GameStatisticsFactory")
    initGameStatisticsFactory(result)

proc getInstance*(t: typedesc[GameStatisticsFactory]): GameStatisticsFactory {.discardable.} =
        return GameStatisticsFactory.instance

method add*(this: GameStatisticsFactory, string: string) =
        discard

method toString*(this: GameStatisticsFactory): string {.discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckGameStatisticsFactory() {.used.} =
        discard GameStatisticsFactory.getInstance()
        discard GameStatisticsFactory.instance


when defined(jClinits):
    proc jclinitGameStatisticsFactory*() =
        discard GameStatisticsFactory.instance


when declared(newGameStatisticsFactoryHook0):
    newGameStatisticsFactoryHook0 = proc (): BaseGameStatistics = newGameStatisticsFactory()

