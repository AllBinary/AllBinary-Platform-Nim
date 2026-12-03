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
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule

type
    WaypointEventListenerInterface* = ref object of EventListenerInterface

proc newWaypointEventListenerInterface*(): WaypointEventListenerInterface = WaypointEventListenerInterface()



method onWaypointEvent*(this: WaypointEventListenerInterface, event: RTSLayerEvent) {.base.} =
        raise newJException("AbstractMethodError", "onWaypointEvent")

