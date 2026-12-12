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
# package org.allbinary.game.layer.waypoint.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/waypoint/event/WaypointEventHandler as WaypointEventHandlerModule
export WaypointEventHandlerModule

type
    WaypointEventHandlerFactory* = ref object of JObject

proc newWaypointEventHandlerFactory*(): WaypointEventHandlerFactory
proc getInstance*(t: typedesc[WaypointEventHandlerFactory], groupInterface: Group): WaypointEventHandler {.discardable.}
proc removeAll*(t: typedesc[WaypointEventHandlerFactory])


var WaypointEventHandlerFactory_eventHandlerArrayValue: JArray[WaypointEventHandler]
var WaypointEventHandlerFactory_eventHandlerArraySet = false
var WaypointEventHandlerFactory_eventHandlerArrayFailed = false
proc eventHandlerArray*(t: typedesc[WaypointEventHandlerFactory]): JArray[WaypointEventHandler] =
    if not WaypointEventHandlerFactory_eventHandlerArraySet:
        WaypointEventHandlerFactory_eventHandlerArraySet = true
        try:
            WaypointEventHandlerFactory_eventHandlerArrayValue = newJArrayFromRefs[WaypointEventHandler](newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler())
        except JException:
            WaypointEventHandlerFactory_eventHandlerArrayFailed = true
            raise
    elif WaypointEventHandlerFactory_eventHandlerArrayFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointEventHandlerFactory")
    WaypointEventHandlerFactory_eventHandlerArrayValue


proc initWaypointEventHandlerFactory*(this: WaypointEventHandlerFactory) =
    discard

proc newWaypointEventHandlerFactory*(): WaypointEventHandlerFactory =
    result = jnewNamed(WaypointEventHandlerFactory(), "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory")
    initWaypointEventHandlerFactory(result)

proc getInstance*(t: typedesc[WaypointEventHandlerFactory], groupInterface: Group): WaypointEventHandler {.discardable.} =
        let groupId: int32 = int32(groupInterface.getGroupId())
        return WaypointEventHandlerFactory.eventHandlerArray[groupId]

proc removeAll*(t: typedesc[WaypointEventHandlerFactory]) =
        block:
            var index: int32 = WaypointEventHandlerFactory.eventHandlerArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                WaypointEventHandlerFactory.eventHandlerArray[index].removeAllListeners()

when defined(jStaticCheck):
    proc jStaticCheckWaypointEventHandlerFactory() {.used.} =
        discard WaypointEventHandlerFactory.getInstance(default(Group))
        WaypointEventHandlerFactory.removeAll()
        discard WaypointEventHandlerFactory.eventHandlerArray


when defined(jClinits):
    proc jclinitWaypointEventHandlerFactory*() =
        discard WaypointEventHandlerFactory.eventHandlerArray


