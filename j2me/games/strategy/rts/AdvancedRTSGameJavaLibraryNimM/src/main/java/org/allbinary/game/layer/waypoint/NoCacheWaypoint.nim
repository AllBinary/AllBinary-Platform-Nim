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
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/building/event/BuildingEventListenerInterface as BuildingEventListenerInterfaceModule
export BuildingEventListenerInterfaceModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/waypoint/WaypointBase as WaypointBaseModule
export WaypointBaseModule

type
    NoCacheWaypoint* = ref object of WaypointBase
        ownerLayer*: PathFindingLayerInterface

converter jAsBuildingEventListenerInterface*(value: NoCacheWaypoint): BuildingEventListenerInterface = cast[BuildingEventListenerInterface](value)
converter jAsEventListenerInterface*(value: NoCacheWaypoint): EventListenerInterface = cast[EventListenerInterface](value)
proc newNoCacheWaypoint*(ownerLayer: PathFindingLayerInterface, sound: Sound): NoCacheWaypoint
proc initNoCacheWaypoint*(this: NoCacheWaypoint, ownerLayer: PathFindingLayerInterface, sound: Sound)
method setAllBinaryGameLayerManager*(this: NoCacheWaypoint, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method releaseCachedPaths*(this: NoCacheWaypoint) {.base.}
method getPathsListFromCacheOnly*(this: NoCacheWaypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.}
method getPathsListRunnable*(this: NoCacheWaypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.}
method getEndGeographicMapCellPosition*(this: NoCacheWaypoint, startGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.}
method createPaths*(this: NoCacheWaypoint, startGeographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.}
method onEvent*(this: NoCacheWaypoint, eventObject: AllBinaryEventObject)
method onBuildingEvent*(this: NoCacheWaypoint, event: RTSLayerEvent)
method reset*(this: NoCacheWaypoint)
method visit*(this: NoCacheWaypoint, unitLayer: PathFindingLayerInterface)

import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/game/layer/unit/UnitWaypointBehavior as UnitWaypointBehaviorModule
export UnitWaypointBehaviorModule
import org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory as PathFindingInfoFactoryModule
export PathFindingInfoFactoryModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGenerator as CustomMapGeneratorModule
export CustomMapGeneratorModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap as RaceTrackGeographicMapModule
export RaceTrackGeographicMapModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule
import org/allbinary/media/graphics/geography/pathfinding/PathGenerator as PathGeneratorModule
export PathGeneratorModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule


# Java field initializers run after the base initializer
proc initFieldsNoCacheWaypoint(this: NoCacheWaypoint) =
    
    discard

proc initNoCacheWaypoint*(this: NoCacheWaypoint, ownerLayer: PathFindingLayerInterface, sound: Sound) =
        initWaypointBase(this, sound)
        this.initFieldsNoCacheWaypoint()
        this.ownerLayer = ownerLayer

proc newNoCacheWaypoint*(ownerLayer: PathFindingLayerInterface, sound: Sound): NoCacheWaypoint =
    result = jnewNamed(NoCacheWaypoint(), "org.allbinary.game.layer.waypoint.NoCacheWaypoint")
    initNoCacheWaypoint(result, ownerLayer, sound)

method setAllBinaryGameLayerManager*(this: NoCacheWaypoint, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(WaypointBase(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))

method releaseCachedPaths*(this: NoCacheWaypoint) {.base.} =
        discard

method getPathsListFromCacheOnly*(this: NoCacheWaypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.} =
        return BasicArrayListUtil.getInstance().getImmutableInstance()

method getPathsListRunnable*(this: NoCacheWaypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.} =
        return this.createPaths(geographicMapCellPosition)

method getEndGeographicMapCellPosition*(this: NoCacheWaypoint, startGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.} =
        let endList: BasicArrayList = this.ownerLayer.getEndGeographicMapCellPositionList()
        var endGeographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(BasicArrayListUtil.getInstance().getRandom(endList)))
        if startGeographicMapCellPosition == endGeographicMapCellPosition:
            block:
                var index: int32 = endList.size() -% 1
                while index >= 0:
                    defer: index = index -% 1
                    endGeographicMapCellPosition = GeographicMapCellPosition(JObject(endList.get(index)))
                    if startGeographicMapCellPosition != endGeographicMapCellPosition:
                        break
        return endGeographicMapCellPosition

method createPaths*(this: NoCacheWaypoint, startGeographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.} =
        let endGeographicMapCellPosition: GeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        if (jIsNil(endGeographicMapCellPosition)):
            return BasicArrayListUtil.getInstance().getImmutableInstance()
        if startGeographicMapCellPosition == endGeographicMapCellPosition:
            if this.ownerLayer.shouldHandleStartSameAsEnd():
                return BasicArrayListUtil.getInstance().getImmutableInstance()
            else:
                raise newJException("Exception", jstr("Start should not be End: ") & jstr(endGeographicMapCellPosition))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.allBinaryGameLayerManagerP))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let raceTrackGeographicMap: RaceTrackGeographicMap = RaceTrackGeographicMap(JObject(geographicMapInterface))
        let raceTrackGeographicMapCellTypeFactory: GeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory()
        let customMapGenerator: CustomMapGenerator = CustomMapGenerator(JObject(raceTrackGeographicMap.getCustomMapGenerator()))
        customMapGenerator.copyMapIntoCustomMap()
        let customMapArray: JArray[JArray[int32]] = customMapGenerator.getCustomMapArray()
        customMapArray[startGeographicMapCellPosition.getRow()][startGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getStartType()
        customMapArray[endGeographicMapCellPosition.getRow()][endGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getEndType()
        let pathFindingInfo: PathFindingInfo = PathFindingInfoFactory.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray)
        let list: BasicArrayList = PathGenerator.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2)
        if list.size() < 1:
            raise newJException("Exception", "Path may have been cleared by clearing caching")
        return list

method onEvent*(this: NoCacheWaypoint, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onBuildingEvent*(this: NoCacheWaypoint, event: RTSLayerEvent) =
        discard

method reset*(this: NoCacheWaypoint) =
        this.getConnectedWaypointList().clear()

method visit*(this: NoCacheWaypoint, unitLayer: PathFindingLayerInterface) =
        if unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0]:
            return
        let size: int32 = this.getConnectedWaypointList().size()
        if size > 0:
            let unitWaypointBehavior: UnitWaypointBehavior = UnitWaypointBehavior(JObject(unitLayer.getWaypointBehavior()))
            while this.getConnectedWaypointList().size() > 0:
                let rtsLayer: CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(JObject(this.getConnectedWaypointList().get(0)))
                if rtsLayer.isDestroyed():
                    this.getConnectedWaypointList().remove(rtsLayer)
                    discard
                else:
                    unitLayer.handleCost(this.ownerLayer)
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer)
                    break

when declared(newNoCacheWaypointHook2):
    newNoCacheWaypointHook2 = proc (ownerLayer: PathFindingLayerInterface, sound: Sound): WaypointBase = newNoCacheWaypoint(ownerLayer, sound)

