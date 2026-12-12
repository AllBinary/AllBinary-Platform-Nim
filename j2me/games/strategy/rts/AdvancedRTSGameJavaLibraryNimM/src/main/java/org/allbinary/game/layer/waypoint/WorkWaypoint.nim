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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule
import org/allbinary/game/layer/waypoint/Waypoint as WaypointModule
export WaypointModule

type
    WorkWaypoint* = ref object of Waypoint

proc newWorkWaypoint*(ownerLayer: PathFindingLayerInterface): WorkWaypoint
proc initWorkWaypoint*(this: WorkWaypoint, ownerLayer: PathFindingLayerInterface)
method visit*(this: WorkWaypoint, unitLayer: UnitLayer)
method getType*(this: WorkWaypoint): int32 {.discardable.}

import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition as GeologicalGeographicMapCellPositionModule
export GeologicalGeographicMapCellPositionModule
import org/allbinary/game/layer/geological/resources/GeologicalResource as GeologicalResourceModule
export GeologicalResourceModule
import org/allbinary/game/layer/unit/UnitWaypointBehavior as UnitWaypointBehaviorModule
export UnitWaypointBehaviorModule
import org/allbinary/media/audio/WorkSound as WorkSoundModule
export WorkSoundModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable as WaypointInfoHudPaintableModule
export WaypointInfoHudPaintableModule

var WorkWaypoint_IDValue: int32
var WorkWaypoint_IDSet = false
var WorkWaypoint_IDFailed = false
proc ID*(t: typedesc[WorkWaypoint]): int32 =
    if not WorkWaypoint_IDSet:
        WorkWaypoint_IDSet = true
        try:
            WorkWaypoint_IDValue = SmallIntegerSingletonFactory.getInstance().getAt(25)
        except JException:
            WorkWaypoint_IDFailed = true
            raise
    elif WorkWaypoint_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkWaypoint")
    WorkWaypoint_IDValue


proc initWorkWaypoint*(this: WorkWaypoint, ownerLayer: PathFindingLayerInterface) =
        initWaypoint(this, ownerLayer, WorkSound.getInstance())

proc newWorkWaypoint*(ownerLayer: PathFindingLayerInterface): WorkWaypoint =
    result = jnewNamed(WorkWaypoint(), "org.allbinary.game.layer.waypoint.WorkWaypoint")
    initWorkWaypoint(result, ownerLayer)

method visit*(this: WorkWaypoint, unitLayer: UnitLayer) =
        if unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0]:
            return
        let size: int32 = this.getConnectedWaypointList().size()
        if size > 0:
            let occupyList: BasicArrayList = this.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList()
            var outOfResources: bool = true
            var geologicalGeographicMapCellPosition: GeologicalGeographicMapCellPosition = nil
            var geologicalResource: GeologicalResource = nil
            block:
                var index: int32 = occupyList.size()
                while jPreDecrement(index) >= 0:
                    geologicalGeographicMapCellPosition = GeologicalGeographicMapCellPosition(JObject(occupyList.get(index)))
                    geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource()
                    if geologicalResource.getTotal() >= 1:
                        outOfResources = false
                        let maxResourceLoad: int32 = int32(unitLayer.getMaxResourceLoad())
                        geologicalResource.remove(maxResourceLoad)
                        unitLayer.setLoad(maxResourceLoad)
            let waypointInfoHudPaintable: WaypointInfoHudPaintable = WaypointInfoHudPaintable(JObject(this.ownerLayer.getHudPaintable()))
            if (jSame(this.ownerLayer, waypointInfoHudPaintable.getRtsLayer())):
                waypointInfoHudPaintable.updateSelectionInfo()
            if (not outOfResources):
                let unitWaypointBehavior: UnitWaypointBehavior = UnitWaypointBehavior(JObject(unitLayer.getWaypointBehavior()))
                var rtsLayer: RTSLayer = nil
                while this.getConnectedWaypointList().size() > 0:
                    rtsLayer = RTSLayer(JObject(this.getConnectedWaypointList().get(0)))
                    if rtsLayer.isDestroyed():
                        this.getConnectedWaypointList().remove(rtsLayer)
                        discard
                    else:
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer)
                        break

method getType*(this: WorkWaypoint): int32 {.discardable.} =
        return 2

when defined(jStaticCheck):
    proc jStaticCheckWorkWaypoint() {.used.} =
        discard WorkWaypoint.ID


when defined(jClinits):
    proc jclinitWorkWaypoint*() =
        discard WorkWaypoint.ID


when declared(newWorkWaypointHook1):
    newWorkWaypointHook1 = proc (ownerLayer: PathFindingLayerInterface): Waypoint = newWorkWaypoint(ownerLayer)

