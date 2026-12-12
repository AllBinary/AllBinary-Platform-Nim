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
# package org.allbinary.game.layer.building.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule

type
    LocalPlayerBuildingEventHandler* = ref object of BasicEventHandler

proc newLocalPlayerBuildingEventHandler*(): LocalPlayerBuildingEventHandler
proc initLocalPlayerBuildingEventHandler*(this: LocalPlayerBuildingEventHandler)
proc getInstance*(t: typedesc[LocalPlayerBuildingEventHandler]): LocalPlayerBuildingEventHandler {.discardable.}
method process*(this: LocalPlayerBuildingEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface)

import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/building/event/BuildingEventListenerInterface as BuildingEventListenerInterfaceModule
export BuildingEventListenerInterfaceModule

var LocalPlayerBuildingEventHandler_eventHandlerValue: LocalPlayerBuildingEventHandler
var LocalPlayerBuildingEventHandler_eventHandlerSet = false
var LocalPlayerBuildingEventHandler_eventHandlerFailed = false
proc eventHandler*(t: typedesc[LocalPlayerBuildingEventHandler]): LocalPlayerBuildingEventHandler =
    if not LocalPlayerBuildingEventHandler_eventHandlerSet:
        LocalPlayerBuildingEventHandler_eventHandlerSet = true
        try:
            LocalPlayerBuildingEventHandler_eventHandlerValue = newLocalPlayerBuildingEventHandler()
        except JException:
            LocalPlayerBuildingEventHandler_eventHandlerFailed = true
            raise
    elif LocalPlayerBuildingEventHandler_eventHandlerFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LocalPlayerBuildingEventHandler")
    LocalPlayerBuildingEventHandler_eventHandlerValue
proc `eventHandler=`*(t: typedesc[LocalPlayerBuildingEventHandler], value: LocalPlayerBuildingEventHandler) =
    LocalPlayerBuildingEventHandler_eventHandlerSet = true
    LocalPlayerBuildingEventHandler_eventHandlerValue = value


proc initLocalPlayerBuildingEventHandler*(this: LocalPlayerBuildingEventHandler) =
        initBasicEventHandler(this)
        discard
        discard

proc newLocalPlayerBuildingEventHandler*(): LocalPlayerBuildingEventHandler =
    result = jnewNamed(LocalPlayerBuildingEventHandler(), "org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler")
    initLocalPlayerBuildingEventHandler(result)

proc getInstance*(t: typedesc[LocalPlayerBuildingEventHandler]): LocalPlayerBuildingEventHandler {.discardable.} =
        return LocalPlayerBuildingEventHandler.eventHandler

method process*(this: LocalPlayerBuildingEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface) =
        let buildingEventListenerInterface: BuildingEventListenerInterface = (BuildingEventListenerInterface(JObject(eventListenerInterface)))
        buildingEventListenerInterface.onBuildingEvent(RTSLayerEvent(JObject(eventObject)))

when defined(jStaticCheck):
    proc jStaticCheckLocalPlayerBuildingEventHandler() {.used.} =
        discard LocalPlayerBuildingEventHandler.getInstance()
        discard LocalPlayerBuildingEventHandler.eventHandler


when defined(jClinits):
    proc jclinitLocalPlayerBuildingEventHandler*() =
        discard LocalPlayerBuildingEventHandler.eventHandler


when declared(newLocalPlayerBuildingEventHandlerHook0):
    newLocalPlayerBuildingEventHandlerHook0 = proc (): BasicEventHandler = newLocalPlayerBuildingEventHandler()

