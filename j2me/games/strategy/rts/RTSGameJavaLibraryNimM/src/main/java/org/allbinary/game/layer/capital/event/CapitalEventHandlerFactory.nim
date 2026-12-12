#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/capital/event/CapitalEventHandler as CapitalEventHandlerModule
export CapitalEventHandlerModule

type
    CapitalEventHandlerFactory* = ref object of JObject

proc newCapitalEventHandlerFactory*(): CapitalEventHandlerFactory
proc getInstance*(t: typedesc[CapitalEventHandlerFactory], groupInterface: Group): CapitalEventHandler {.discardable.}
proc removeAll*(t: typedesc[CapitalEventHandlerFactory])


var CapitalEventHandlerFactory_capitalEventHandlerArrayValue: JArray[CapitalEventHandler]
var CapitalEventHandlerFactory_capitalEventHandlerArraySet = false
var CapitalEventHandlerFactory_capitalEventHandlerArrayFailed = false
proc capitalEventHandlerArray*(t: typedesc[CapitalEventHandlerFactory]): JArray[CapitalEventHandler] =
    when defined(jClinits):
        if jStaticBlockFailed("CapitalEventHandlerFactory"):
            raise newJException("NoClassDefFoundError", "Could not initialize class CapitalEventHandlerFactory")
    if not CapitalEventHandlerFactory_capitalEventHandlerArraySet:
        CapitalEventHandlerFactory_capitalEventHandlerArraySet = true
        try:
            CapitalEventHandlerFactory_capitalEventHandlerArrayValue = newJArray[CapitalEventHandler](10, default(CapitalEventHandler))
        except JException:
            CapitalEventHandlerFactory_capitalEventHandlerArrayFailed = true
            raise
    elif CapitalEventHandlerFactory_capitalEventHandlerArrayFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CapitalEventHandlerFactory")
    CapitalEventHandlerFactory_capitalEventHandlerArrayValue


proc initCapitalEventHandlerFactory*(this: CapitalEventHandlerFactory) =
    discard

proc newCapitalEventHandlerFactory*(): CapitalEventHandlerFactory =
    result = jnewNamed(CapitalEventHandlerFactory(), "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory")
    initCapitalEventHandlerFactory(result)

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerCapitalEventHandlerFactory() =
        block:
            var index: int32 = CapitalEventHandlerFactory.capitalEventHandlerArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                CapitalEventHandlerFactory.capitalEventHandlerArray[index] = newCapitalEventHandler()
jStaticBlock("CapitalEventHandlerFactory"):
    staticInitializerCapitalEventHandlerFactory()


proc getInstance*(t: typedesc[CapitalEventHandlerFactory], groupInterface: Group): CapitalEventHandler {.discardable.} =
        let groupId: int32 = int32(groupInterface.getGroupId())
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId]

proc removeAll*(t: typedesc[CapitalEventHandlerFactory]) =
        block:
            var index: int32 = CapitalEventHandlerFactory.capitalEventHandlerArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                CapitalEventHandlerFactory.capitalEventHandlerArray[index].removeAllListeners()

when defined(jStaticCheck):
    proc jStaticCheckCapitalEventHandlerFactory() {.used.} =
        discard CapitalEventHandlerFactory.getInstance(default(Group))
        CapitalEventHandlerFactory.removeAll()
        discard CapitalEventHandlerFactory.capitalEventHandlerArray


when defined(jClinits):
    proc jclinitCapitalEventHandlerFactory*() =
        discard CapitalEventHandlerFactory.capitalEventHandlerArray


