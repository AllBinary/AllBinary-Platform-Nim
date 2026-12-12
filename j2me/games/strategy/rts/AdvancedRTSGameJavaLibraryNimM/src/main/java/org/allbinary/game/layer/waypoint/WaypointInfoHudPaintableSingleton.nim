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
# package org.allbinary.game.layer.waypoint

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable as WaypointInfoHudPaintableModule
export WaypointInfoHudPaintableModule

type
    WaypointInfoHudPaintableSingleton* = ref object of JObject

proc newWaypointInfoHudPaintableSingleton*(): WaypointInfoHudPaintableSingleton
proc getInstance*(t: typedesc[WaypointInfoHudPaintableSingleton]): WaypointInfoHudPaintable {.discardable.}


var WaypointInfoHudPaintableSingleton_instanceValue: WaypointInfoHudPaintable
var WaypointInfoHudPaintableSingleton_instanceSet = false
var WaypointInfoHudPaintableSingleton_instanceFailed = false
proc instance*(t: typedesc[WaypointInfoHudPaintableSingleton]): WaypointInfoHudPaintable =
    if not WaypointInfoHudPaintableSingleton_instanceSet:
        WaypointInfoHudPaintableSingleton_instanceSet = true
        try:
            WaypointInfoHudPaintableSingleton_instanceValue = newWaypointInfoHudPaintable()
        except JException:
            WaypointInfoHudPaintableSingleton_instanceFailed = true
            raise
    elif WaypointInfoHudPaintableSingleton_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointInfoHudPaintableSingleton")
    WaypointInfoHudPaintableSingleton_instanceValue


proc initWaypointInfoHudPaintableSingleton*(this: WaypointInfoHudPaintableSingleton) =
    discard

proc newWaypointInfoHudPaintableSingleton*(): WaypointInfoHudPaintableSingleton =
    result = jnewNamed(WaypointInfoHudPaintableSingleton(), "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintableSingleton")
    initWaypointInfoHudPaintableSingleton(result)

proc getInstance*(t: typedesc[WaypointInfoHudPaintableSingleton]): WaypointInfoHudPaintable {.discardable.} =
        return WaypointInfoHudPaintableSingleton.instance

when defined(jStaticCheck):
    proc jStaticCheckWaypointInfoHudPaintableSingleton() {.used.} =
        discard WaypointInfoHudPaintableSingleton.getInstance()
        discard WaypointInfoHudPaintableSingleton.instance


when defined(jClinits):
    proc jclinitWaypointInfoHudPaintableSingleton*() =
        discard WaypointInfoHudPaintableSingleton.instance


