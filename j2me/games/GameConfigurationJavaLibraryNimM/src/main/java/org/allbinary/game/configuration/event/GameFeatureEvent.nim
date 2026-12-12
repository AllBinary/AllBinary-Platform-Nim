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
# package org.allbinary.game.configuration.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    GameFeatureEvent* = ref object of AllBinaryEventObject
        whatChanged*: string

proc newGameFeatureEvent*(anyType: JObject, whatChanged: string): GameFeatureEvent
proc initGameFeatureEvent*(this: GameFeatureEvent, anyType: JObject, whatChanged: string)
method getWhatChanged*(this: GameFeatureEvent): string {.base, discardable.}
method getGameOption*(this: GameFeatureEvent): JObject {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsGameFeatureEvent(this: GameFeatureEvent) =
    
    discard

proc initGameFeatureEvent*(this: GameFeatureEvent, anyType: JObject, whatChanged: string) =
        initAllBinaryEventObject(this, anyType)
        this.initFieldsGameFeatureEvent()
        this.whatChanged = whatChanged

proc newGameFeatureEvent*(anyType: JObject, whatChanged: string): GameFeatureEvent =
    result = jnewNamed(GameFeatureEvent(), "org.allbinary.game.configuration.event.GameFeatureEvent")
    initGameFeatureEvent(result, anyType, whatChanged)

method getWhatChanged*(this: GameFeatureEvent): string {.base, discardable.} =
        return this.whatChanged

method getGameOption*(this: GameFeatureEvent): JObject {.base, discardable.} =
        return this.getSource()

when declared(newGameFeatureEventHook2):
    newGameFeatureEventHook2 = proc (anyType: JObject, whatChanged: string): AllBinaryEventObject = newGameFeatureEvent(anyType, whatChanged)

