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
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/waypoint/WaypointLayer as WaypointLayerModule
export WaypointLayerModule

type
    PrimaryWaypointHelper* = ref object of JObject
        waypointLayer*: PathFindingLayerInterface

proc newPrimaryWaypointHelper*(): PrimaryWaypointHelper
proc initPrimaryWaypointHelper*(this: PrimaryWaypointHelper)
proc getInstance*(t: typedesc[PrimaryWaypointHelper]): PrimaryWaypointHelper {.discardable.}
method getWaypointLayer*(this: PrimaryWaypointHelper): PathFindingLayerInterface {.base, discardable.}
method setWaypointLayer*(this: PrimaryWaypointHelper, waypointLayer: WaypointLayer) {.base.}

import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule

var PrimaryWaypointHelper_instanceValue: PrimaryWaypointHelper
var PrimaryWaypointHelper_instanceSet = false
var PrimaryWaypointHelper_instanceFailed = false
proc instance*(t: typedesc[PrimaryWaypointHelper]): PrimaryWaypointHelper =
    if not PrimaryWaypointHelper_instanceSet:
        PrimaryWaypointHelper_instanceSet = true
        try:
            PrimaryWaypointHelper_instanceValue = newPrimaryWaypointHelper()
        except JException:
            PrimaryWaypointHelper_instanceFailed = true
            raise
    elif PrimaryWaypointHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PrimaryWaypointHelper")
    PrimaryWaypointHelper_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPrimaryWaypointHelper(this: PrimaryWaypointHelper) =
    this.waypointLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    discard

proc getInstance*(t: typedesc[PrimaryWaypointHelper]): PrimaryWaypointHelper {.discardable.} =
        return PrimaryWaypointHelper.instance

proc initPrimaryWaypointHelper*(this: PrimaryWaypointHelper) =
        this.initFieldsPrimaryWaypointHelper()
        discard

proc newPrimaryWaypointHelper*(): PrimaryWaypointHelper =
    result = jnewNamed(PrimaryWaypointHelper(), "org.allbinary.game.input.form.PrimaryWaypointHelper")
    initPrimaryWaypointHelper(result)

method getWaypointLayer*(this: PrimaryWaypointHelper): PathFindingLayerInterface {.base, discardable.} =
        return this.waypointLayer

method setWaypointLayer*(this: PrimaryWaypointHelper, waypointLayer: WaypointLayer) {.base.} =
        this.waypointLayer = waypointLayer

when defined(jStaticCheck):
    proc jStaticCheckPrimaryWaypointHelper() {.used.} =
        discard PrimaryWaypointHelper.getInstance()
        discard PrimaryWaypointHelper.instance


when defined(jClinits):
    proc jclinitPrimaryWaypointHelper*() =
        discard PrimaryWaypointHelper.instance


