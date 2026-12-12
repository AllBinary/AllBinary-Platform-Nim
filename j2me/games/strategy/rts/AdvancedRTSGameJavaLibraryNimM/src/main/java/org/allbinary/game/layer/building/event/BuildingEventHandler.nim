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
    BuildingEventHandler* = ref object of BasicEventHandler

proc newBuildingEventHandler*(): BuildingEventHandler
proc initBuildingEventHandler*(this: BuildingEventHandler)
proc getInstance*(t: typedesc[BuildingEventHandler]): BuildingEventHandler {.discardable.}
method process*(this: BuildingEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface)

import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/building/event/BuildingEventListenerInterface as BuildingEventListenerInterfaceModule
export BuildingEventListenerInterfaceModule

var BuildingEventHandler_eventHandlerValue: BuildingEventHandler
var BuildingEventHandler_eventHandlerSet = false
var BuildingEventHandler_eventHandlerFailed = false
proc eventHandler*(t: typedesc[BuildingEventHandler]): BuildingEventHandler =
    if not BuildingEventHandler_eventHandlerSet:
        BuildingEventHandler_eventHandlerSet = true
        try:
            BuildingEventHandler_eventHandlerValue = newBuildingEventHandler()
        except JException:
            BuildingEventHandler_eventHandlerFailed = true
            raise
    elif BuildingEventHandler_eventHandlerFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BuildingEventHandler")
    BuildingEventHandler_eventHandlerValue
proc `eventHandler=`*(t: typedesc[BuildingEventHandler], value: BuildingEventHandler) =
    BuildingEventHandler_eventHandlerSet = true
    BuildingEventHandler_eventHandlerValue = value


proc initBuildingEventHandler*(this: BuildingEventHandler) =
        initBasicEventHandler(this)
        discard
        discard

proc newBuildingEventHandler*(): BuildingEventHandler =
    result = jnewNamed(BuildingEventHandler(), "org.allbinary.game.layer.building.event.BuildingEventHandler")
    initBuildingEventHandler(result)

proc getInstance*(t: typedesc[BuildingEventHandler]): BuildingEventHandler {.discardable.} =
        return BuildingEventHandler.eventHandler

method process*(this: BuildingEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface) =
        let buildingEventListenerInterface: BuildingEventListenerInterface = (BuildingEventListenerInterface(JObject(eventListenerInterface)))
        buildingEventListenerInterface.onBuildingEvent(RTSLayerEvent(JObject(eventObject)))

when defined(jStaticCheck):
    proc jStaticCheckBuildingEventHandler() {.used.} =
        discard BuildingEventHandler.getInstance()
        discard BuildingEventHandler.eventHandler


when defined(jClinits):
    proc jclinitBuildingEventHandler*() =
        discard BuildingEventHandler.eventHandler


when declared(newBuildingEventHandlerHook0):
    newBuildingEventHandlerHook0 = proc (): BasicEventHandler = newBuildingEventHandler()

