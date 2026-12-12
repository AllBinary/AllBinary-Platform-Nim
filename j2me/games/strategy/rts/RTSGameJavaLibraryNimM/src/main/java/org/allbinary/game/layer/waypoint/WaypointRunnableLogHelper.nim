#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    WaypointRunnableLogHelper* = ref object of JObject

proc newWaypointRunnableLogHelper*(): WaypointRunnableLogHelper
proc getInstance*(t: typedesc[WaypointRunnableLogHelper]): WaypointRunnableLogHelper {.discardable.}
method start*(this: WaypointRunnableLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}
method `end`*(this: WaypointRunnableLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}


var WaypointRunnableLogHelper_instanceValue: WaypointRunnableLogHelper
var WaypointRunnableLogHelper_instanceSet = false
var WaypointRunnableLogHelper_instanceFailed = false
proc instance*(t: typedesc[WaypointRunnableLogHelper]): WaypointRunnableLogHelper =
    if not WaypointRunnableLogHelper_instanceSet:
        WaypointRunnableLogHelper_instanceSet = true
        try:
            WaypointRunnableLogHelper_instanceValue = newWaypointRunnableLogHelper()
        except JException:
            WaypointRunnableLogHelper_instanceFailed = true
            raise
    elif WaypointRunnableLogHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointRunnableLogHelper")
    WaypointRunnableLogHelper_instanceValue


proc initWaypointRunnableLogHelper*(this: WaypointRunnableLogHelper) =
    discard

proc newWaypointRunnableLogHelper*(): WaypointRunnableLogHelper =
    result = jnewNamed(WaypointRunnableLogHelper(), "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper")
    initWaypointRunnableLogHelper(result)

proc getInstance*(t: typedesc[WaypointRunnableLogHelper]): WaypointRunnableLogHelper {.discardable.} =
        return WaypointRunnableLogHelper.instance

method start*(this: WaypointRunnableLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        discard

method `end`*(this: WaypointRunnableLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckWaypointRunnableLogHelper() {.used.} =
        discard WaypointRunnableLogHelper.getInstance()
        discard WaypointRunnableLogHelper.instance


when defined(jClinits):
    proc jclinitWaypointRunnableLogHelper*() =
        discard WaypointRunnableLogHelper.instance


