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
# package org.allbinary.game.layer.waypoint.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule

type
    WaypointEventHandler* = ref object of BasicEventHandler

proc newWaypointEventHandler*(): WaypointEventHandler
proc initWaypointEventHandler*(this: WaypointEventHandler)
method process*(this: WaypointEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface)

import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface as WaypointEventListenerInterfaceModule
export WaypointEventListenerInterfaceModule


proc initWaypointEventHandler*(this: WaypointEventHandler) =
        initBasicEventHandler(this)
        discard
        discard

proc newWaypointEventHandler*(): WaypointEventHandler =
    result = jnewNamed(WaypointEventHandler(), "org.allbinary.game.layer.waypoint.event.WaypointEventHandler")
    initWaypointEventHandler(result)

method process*(this: WaypointEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface) =
        let waypointEventListenerInterface: WaypointEventListenerInterface = (WaypointEventListenerInterface(JObject(eventListenerInterface)))
        waypointEventListenerInterface.onWaypointEvent(RTSLayerEvent(JObject(eventObject)))

when declared(newWaypointEventHandlerHook0):
    newWaypointEventHandlerHook0 = proc (): BasicEventHandler = newWaypointEventHandler()

