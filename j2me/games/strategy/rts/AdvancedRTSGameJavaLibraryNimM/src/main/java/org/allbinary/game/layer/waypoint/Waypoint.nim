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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/game/layer/waypoint/WaypointBase as WaypointBaseModule
export WaypointBaseModule

type
    Waypoint* = ref object of WaypointBase
        logUtil*: LogUtil
        basicArrayListUtil*: BasicArrayListUtil
        ownerLayer*: PathFindingLayerInterface
        endList*: BasicArrayList
        paths*: JArray[JArray[BasicArrayList]]

converter jAsBuildingEventListenerInterface*(value: Waypoint): BuildingEventListenerInterface = cast[BuildingEventListenerInterface](value)
converter jAsEventListenerInterface*(value: Waypoint): EventListenerInterface = cast[EventListenerInterface](value)
proc newWaypoint*(ownerLayer: PathFindingLayerInterface, sound: Sound): Waypoint
proc initWaypoint*(this: Waypoint, ownerLayer: PathFindingLayerInterface, sound: Sound)
method setAllBinaryGameLayerManager*(this: Waypoint, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method releaseCachedPaths*(this: Waypoint) {.base.}
method getPathsListFromCacheOnly*(this: Waypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.}
method getPathsListRunnable*(this: Waypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.}
method getEndGeographicMapCellPosition*(this: Waypoint, startGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.}
method createPaths*(this: Waypoint, startGeographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.}
method onEvent*(this: Waypoint, eventObject: AllBinaryEventObject)
method onBuildingEvent*(this: Waypoint, event: RTSLayerEvent)
method clearPaths*(this: Waypoint) {.base.}
method reset*(this: Waypoint)
method visit*(this: Waypoint, unitLayer: PathFindingLayerInterface)

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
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
import org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathsCacheFactory as BasicGeographicMapExtractedPathsCacheFactoryModule
export BasicGeographicMapExtractedPathsCacheFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule
import org/allbinary/media/graphics/geography/pathfinding/PathGenerator as PathGeneratorModule
export PathGeneratorModule


# Java field initializers run after the base initializer
proc initFieldsWaypoint(this: Waypoint) =
    this.logUtil = LogUtil.getInstance()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    
    this.endList = this.basicArrayListUtil.getImmutableInstance()
    this.paths = this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY
    discard

proc initWaypoint*(this: Waypoint, ownerLayer: PathFindingLayerInterface, sound: Sound) =
        initWaypointBase(this, sound)
        this.initFieldsWaypoint()
        this.ownerLayer = ownerLayer

proc newWaypoint*(ownerLayer: PathFindingLayerInterface, sound: Sound): Waypoint =
    result = jnewNamed(Waypoint(), "org.allbinary.game.layer.waypoint.Waypoint")
    initWaypoint(result, ownerLayer, sound)

method setAllBinaryGameLayerManager*(this: Waypoint, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(WaypointBase(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        if this.paths != this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY:
            raise newJException("RuntimeException", "")
        this.endList = this.ownerLayer.getEndGeographicMapCellPositionList()
        this.paths = newJArrayOf[JArray[BasicArrayList]](tiledLayer.getColumns(), proc (): JArray[BasicArrayList] = newJArray[BasicArrayList](tiledLayer.getRows(), default(BasicArrayList)))
        this.clearPaths()

method releaseCachedPaths*(this: Waypoint) {.base.} =
        block:
            var columnIndex: int32 = this.paths.length
            while jPreDecrement(columnIndex) >= 0:
                block:
                    var rowIndex: int32 = this.paths.length
                    while jPreDecrement(rowIndex) >= 0:
                        let pathsList: BasicArrayList = this.paths[columnIndex][rowIndex]
                        if (not jSame(pathsList, this.basicArrayListUtil.getImmutableInstance())):
                            BasicGeographicMapExtractedPathsCacheFactory.getInstance().release(pathsList)

method getPathsListFromCacheOnly*(this: Waypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.} =
        return this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()]

method getPathsListRunnable*(this: Waypoint, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.} =
        var pathsList: BasicArrayList = this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()]
        if (jSame(pathsList, this.basicArrayListUtil.getImmutableInstance())):
            pathsList = this.createPaths(geographicMapCellPosition)
            this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()] = pathsList
        return pathsList

method getEndGeographicMapCellPosition*(this: Waypoint, startGeographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellPosition {.base, discardable.} =
        var endGeographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(this.basicArrayListUtil.getRandom(this.endList)))
        if startGeographicMapCellPosition == endGeographicMapCellPosition:
            block:
                var index: int32 = this.endList.size() -% 1
                while index >= 0:
                    defer: index = index -% 1
                    endGeographicMapCellPosition = GeographicMapCellPosition(JObject(this.endList.get(index)))
                    if startGeographicMapCellPosition != endGeographicMapCellPosition:
                        break
        return endGeographicMapCellPosition

method createPaths*(this: Waypoint, startGeographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.} =
        if this.endList.size() == 0:
            return this.basicArrayListUtil.getImmutableInstance()
        let endGeographicMapCellPosition: GeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        if (jIsNil(endGeographicMapCellPosition)):
            return this.basicArrayListUtil.getImmutableInstance()
        if startGeographicMapCellPosition == endGeographicMapCellPosition:
            if this.ownerLayer.shouldHandleStartSameAsEnd():
                return this.basicArrayListUtil.getImmutableInstance()
            else:
                raise newJException("Exception", jstr("Start should not be End: ") & jstr(this.endList.size()))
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

method onEvent*(this: Waypoint, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onBuildingEvent*(this: Waypoint, event: RTSLayerEvent) =
        this.clearPaths()

method clearPaths*(this: Waypoint) {.base.} =
        block:
            var columnIndex: int32 = this.paths.length
            while jPreDecrement(columnIndex) >= 0:
                block:
                    var rowIndex: int32 = this.paths.length
                    while jPreDecrement(rowIndex) >= 0:
                        this.paths[columnIndex][rowIndex] = this.basicArrayListUtil.getImmutableInstance()

method reset*(this: Waypoint) =
        this.getConnectedWaypointList().clear()
        this.releaseCachedPaths()

method visit*(this: Waypoint, unitLayer: PathFindingLayerInterface) =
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

when declared(newWaypointHook2):
    newWaypointHook2 = proc (ownerLayer: PathFindingLayerInterface, sound: Sound): WaypointBase = newWaypoint(ownerLayer, sound)

