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
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    AssignWaypointsUtil* = ref object of JObject
        logUtil*: LogUtil
        WAYPOINT_EVENT*: RTSLayerEvent

proc newAssignWaypointsUtil*(): AssignWaypointsUtil
proc getInstance*(t: typedesc[AssignWaypointsUtil]): AssignWaypointsUtil {.discardable.}
method set*(this: AssignWaypointsUtil, unitLayer: UnitLayer, ownerAdvancedRTSGameLayer: AdvancedRTSGameLayer) {.base.}

import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/unit/UnitWaypointBehavior as UnitWaypointBehaviorModule
export UnitWaypointBehaviorModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/game/input/form/PrimaryWaypointHelper as PrimaryWaypointHelperModule
export PrimaryWaypointHelperModule

var AssignWaypointsUtil_instanceValue: AssignWaypointsUtil
var AssignWaypointsUtil_instanceSet = false
var AssignWaypointsUtil_instanceFailed = false
proc instance*(t: typedesc[AssignWaypointsUtil]): AssignWaypointsUtil =
    if not AssignWaypointsUtil_instanceSet:
        AssignWaypointsUtil_instanceSet = true
        try:
            AssignWaypointsUtil_instanceValue = newAssignWaypointsUtil()
        except JException:
            AssignWaypointsUtil_instanceFailed = true
            raise
    elif AssignWaypointsUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AssignWaypointsUtil")
    AssignWaypointsUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAssignWaypointsUtil(this: AssignWaypointsUtil) =
    this.logUtil = LogUtil.getInstance()
    this.WAYPOINT_EVENT = newRTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic)
    discard

proc initAssignWaypointsUtil*(this: AssignWaypointsUtil) =
    this.initFieldsAssignWaypointsUtil()

proc newAssignWaypointsUtil*(): AssignWaypointsUtil =
    result = jnewNamed(AssignWaypointsUtil(), "org.allbinary.game.input.form.AssignWaypointsUtil")
    initAssignWaypointsUtil(result)

proc getInstance*(t: typedesc[AssignWaypointsUtil]): AssignWaypointsUtil {.discardable.} =
        return AssignWaypointsUtil.instance

method set*(this: AssignWaypointsUtil, unitLayer: UnitLayer, ownerAdvancedRTSGameLayer: AdvancedRTSGameLayer) {.base.} =
        try:
            var list: BasicArrayList = ownerAdvancedRTSGameLayer.getWaypointBehavior().getOwnedWaypointList()
            var unitWaypointBehavior: UnitWaypointBehavior = UnitWaypointBehavior(JObject(unitLayer.getWaypointBehavior()))
            block:
                var index: int32 = list.size() -% 1
                while index >= 0:
                    defer: index = index -% 1
                    var ownedWaypointLayer: RTSLayer = RTSLayer(JObject(list.get(index)))
                    this.WAYPOINT_EVENT.setRtsLayer(ownedWaypointLayer)
                    unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT)
            let waypointLayer: PathFindingLayerInterface = PrimaryWaypointHelper.getInstance().getWaypointLayer()
            if (not jSame(waypointLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic)):
                this.WAYPOINT_EVENT.setRtsLayer(waypointLayer)
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "set", e)

when defined(jStaticCheck):
    proc jStaticCheckAssignWaypointsUtil() {.used.} =
        discard AssignWaypointsUtil.getInstance()
        discard AssignWaypointsUtil.instance


when defined(jClinits):
    proc jclinitAssignWaypointsUtil*() =
        discard AssignWaypointsUtil.instance


