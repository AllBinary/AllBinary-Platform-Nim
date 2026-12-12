#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
]#
# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule

type
    TechEventHandler* = ref object of BasicEventHandler

proc newTechEventHandler*(): TechEventHandler
proc initTechEventHandler*(this: TechEventHandler)
proc getInstance*(t: typedesc[TechEventHandler]): TechEventHandler {.discardable.}
method process*(this: TechEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface)

import org/allbinary/game/rts/technology/event/TechEventListenerInterface as TechEventListenerInterfaceModule
export TechEventListenerInterfaceModule

var TechEventHandler_eventHandlerValue: TechEventHandler
var TechEventHandler_eventHandlerSet = false
var TechEventHandler_eventHandlerFailed = false
proc eventHandler*(t: typedesc[TechEventHandler]): TechEventHandler =
    if not TechEventHandler_eventHandlerSet:
        TechEventHandler_eventHandlerSet = true
        try:
            TechEventHandler_eventHandlerValue = newTechEventHandler()
        except JException:
            TechEventHandler_eventHandlerFailed = true
            raise
    elif TechEventHandler_eventHandlerFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TechEventHandler")
    TechEventHandler_eventHandlerValue


proc initTechEventHandler*(this: TechEventHandler) =
        initBasicEventHandler(this)
        discard
        discard

proc newTechEventHandler*(): TechEventHandler =
    result = jnewNamed(TechEventHandler(), "org.allbinary.game.rts.technology.event.TechEventHandler")
    initTechEventHandler(result)

proc getInstance*(t: typedesc[TechEventHandler]): TechEventHandler {.discardable.} =
        return TechEventHandler.eventHandler

method process*(this: TechEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface) =
        let techEventListenerInterface: TechEventListenerInterface = (TechEventListenerInterface(JObject(eventListenerInterface)))
        techEventListenerInterface.onTechEvent(eventObject)

when defined(jStaticCheck):
    proc jStaticCheckTechEventHandler() {.used.} =
        discard TechEventHandler.getInstance()
        discard TechEventHandler.eventHandler


when defined(jClinits):
    proc jclinitTechEventHandler*() =
        discard TechEventHandler.eventHandler


when declared(newTechEventHandlerHook0):
    newTechEventHandlerHook0 = proc (): BasicEventHandler = newTechEventHandler()

