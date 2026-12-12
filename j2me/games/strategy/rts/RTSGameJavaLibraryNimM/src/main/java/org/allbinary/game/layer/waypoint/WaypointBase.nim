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
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/MultipassState as MultipassStateModule
export MultipassStateModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    WaypointBase* = ref object of EventListenerInterface
        connectedWaypointList*: BasicArrayList
        sound*: Sound
        allBinaryGameLayerManagerP*: AllBinaryGameLayerManager

proc newWaypointBase*(sound: Sound): WaypointBase
proc initWaypointBase*(this: WaypointBase, sound: Sound)
method getSound*(this: WaypointBase): Sound {.base, discardable.}
method setAllBinaryGameLayerManager*(this: WaypointBase, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.}
method getConnectedWaypointList*(this: WaypointBase): BasicArrayList {.base, discardable.}
method onEvent*(this: WaypointBase, eventObject: AllBinaryEventObject)
method getPathFindingInfo*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition): PathFindingInfo {.base, discardable.}
method getPathsList*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition, pathFindingInfo: PathFindingInfo, multipassState: MultipassState): BasicArrayList {.base, discardable.}
method getPathsListRunnable*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.}
method getPathsListFromCacheOnly*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.}
method visit*(this: WaypointBase, unitLayer: PathFindingLayerInterface) {.base.}
method reset*(this: WaypointBase) {.base.}
method getType*(this: WaypointBase): int32 {.base, discardable.}

import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/media/audio/NoSound as NoSoundModule
export NoSoundModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var WaypointBase_NULL_WAYPOINT_BASEValue: WaypointBase
var WaypointBase_NULL_WAYPOINT_BASESet = false
var WaypointBase_NULL_WAYPOINT_BASEFailed = false
proc NULL_WAYPOINT_BASE*(t: typedesc[WaypointBase]): WaypointBase =
    if not WaypointBase_NULL_WAYPOINT_BASESet:
        WaypointBase_NULL_WAYPOINT_BASESet = true
        try:
            WaypointBase_NULL_WAYPOINT_BASEValue = newWaypointBase(NoSound.getInstance())
        except JException:
            WaypointBase_NULL_WAYPOINT_BASEFailed = true
            raise
    elif WaypointBase_NULL_WAYPOINT_BASEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointBase")
    WaypointBase_NULL_WAYPOINT_BASEValue
proc `NULL_WAYPOINT_BASE=`*(t: typedesc[WaypointBase], value: WaypointBase) =
    WaypointBase_NULL_WAYPOINT_BASESet = true
    WaypointBase_NULL_WAYPOINT_BASEValue = value


# Java field initializers run after the base initializer
proc initFieldsWaypointBase(this: WaypointBase) =
    this.connectedWaypointList = newBasicArrayListD()
    
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
    discard

proc initWaypointBase*(this: WaypointBase, sound: Sound) =
        this.initFieldsWaypointBase()
        this.sound = sound

proc newWaypointBase*(sound: Sound): WaypointBase =
    result = jnewNamed(WaypointBase(), "org.allbinary.game.layer.waypoint.WaypointBase")
    initWaypointBase(result, sound)

method getSound*(this: WaypointBase): Sound {.base, discardable.} =
        return this.sound

method setAllBinaryGameLayerManager*(this: WaypointBase, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.} =
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager

method getConnectedWaypointList*(this: WaypointBase): BasicArrayList {.base, discardable.} =
        return this.connectedWaypointList

method onEvent*(this: WaypointBase, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method getPathFindingInfo*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition): PathFindingInfo {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getPathsList*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition, pathFindingInfo: PathFindingInfo, multipassState: MultipassState): BasicArrayList {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getPathsListRunnable*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getPathsListFromCacheOnly*(this: WaypointBase, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.base, discardable.} =
        raise newJException("RuntimeException", "")

method visit*(this: WaypointBase, unitLayer: PathFindingLayerInterface) {.base.} =
        discard

method reset*(this: WaypointBase) {.base.} =
        discard

method getType*(this: WaypointBase): int32 {.base, discardable.} =
        return 0

when defined(jStaticCheck):
    proc jStaticCheckWaypointBase() {.used.} =
        discard WaypointBase.NULL_WAYPOINT_BASE


when defined(jClinits):
    proc jclinitWaypointBase*() =
        discard WaypointBase.NULL_WAYPOINT_BASE


