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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Thread as ThreadModule
export ThreadModule
import org/allbinary/math/LayerDistanceUtil as LayerDistanceUtilModule
export LayerDistanceUtilModule
import org/allbinary/thread/PriorityRunnable as PriorityRunnableModule
export PriorityRunnableModule
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    WaypointPathRunnableBase* = ref object of RunnableInterface
        layerDistanceUtil*: LayerDistanceUtil
        pathFindingLayer*: PathFindingLayerInterface
        targetPathFindingLayer*: PathFindingLayerInterface
        priorityP*: int32
        runningP*: bool

converter jAsPriorityRunnable*(value: WaypointPathRunnableBase): PriorityRunnable = cast[PriorityRunnable](value)
proc newWaypointPathRunnableBase*(): WaypointPathRunnableBase
method isRunning*(this: WaypointPathRunnableBase): bool {.discardable.}
method setRunning*(this: WaypointPathRunnableBase, isRunning: bool)
method setThread*(this: WaypointPathRunnableBase, thread: JThread)
method setTargetLayer*(this: WaypointPathRunnableBase, waypointLayer: PathFindingLayerInterface) {.base.}
method setPriority*(this: WaypointPathRunnableBase) {.base.}
method getTargetLayer*(this: WaypointPathRunnableBase): PathFindingLayerInterface {.base, discardable.}
method setUnitLayer*(this: WaypointPathRunnableBase, unitLayer: PathFindingLayerInterface) {.base.}
method getPriority*(this: WaypointPathRunnableBase): int32 {.discardable.}
method isDone*(this: WaypointPathRunnableBase): bool {.discardable.}
method run*(this: WaypointPathRunnableBase)
method reset*(this: WaypointPathRunnableBase)

import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule


# Java field initializers run after the base initializer
proc initFieldsWaypointPathRunnableBase(this: WaypointPathRunnableBase) =
    this.layerDistanceUtil = LayerDistanceUtil.getInstance()
    this.pathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    this.targetPathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    this.priorityP = Integer.MAX_VALUE
    this.runningP = false
    discard

proc initWaypointPathRunnableBase*(this: WaypointPathRunnableBase) =
    this.initFieldsWaypointPathRunnableBase()

proc newWaypointPathRunnableBase*(): WaypointPathRunnableBase =
    result = WaypointPathRunnableBase()
    initWaypointPathRunnableBase(result)

method isRunning*(this: WaypointPathRunnableBase): bool {.discardable.} =
        return this.runningP

method setRunning*(this: WaypointPathRunnableBase, isRunning: bool) =
        this.runningP = isRunning

method setThread*(this: WaypointPathRunnableBase, thread: JThread) =
        discard

method setTargetLayer*(this: WaypointPathRunnableBase, waypointLayer: PathFindingLayerInterface) {.base.} =
        this.targetPathFindingLayer = waypointLayer
        this.setPriority()

method setPriority*(this: WaypointPathRunnableBase) {.base.} =
        let pathFindingLayer: AllBinaryLayer = AllBinaryLayer(JObject(this.pathFindingLayer))
        let targetLayer: AllBinaryLayer = AllBinaryLayer(JObject(this.targetPathFindingLayer))
        if (not jIsNil(targetLayer)):
            let distance: int32 = this.layerDistanceUtil.getDistance(targetLayer, pathFindingLayer)
            let distanceCategory: int32 = distance div 70
            this.priorityP = distanceCategory

method getTargetLayer*(this: WaypointPathRunnableBase): PathFindingLayerInterface {.base, discardable.} =
        return this.targetPathFindingLayer

method setUnitLayer*(this: WaypointPathRunnableBase, unitLayer: PathFindingLayerInterface) {.base.} =
        this.pathFindingLayer = unitLayer

method getPriority*(this: WaypointPathRunnableBase): int32 {.discardable.} =
        return this.priorityP

method isDone*(this: WaypointPathRunnableBase): bool {.discardable.} =
        return true

method run*(this: WaypointPathRunnableBase) =
        discard

method reset*(this: WaypointPathRunnableBase) =
        discard

