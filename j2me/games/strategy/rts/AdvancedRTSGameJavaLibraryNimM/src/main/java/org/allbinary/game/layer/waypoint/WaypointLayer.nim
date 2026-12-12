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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/multiplayer/layer/RemoteInfo as RemoteInfoModule
export RemoteInfoModule

type
    WaypointLayer* = ref object of AdvancedRTSGameLayer

proc newWaypointLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): WaypointLayer
proc initWaypointLayer*(this: WaypointLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32)
method construct*(this: WaypointLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface)
method paint*(this: WaypointLayer, graphics: Graphics)
method processTick*(this: WaypointLayer, allBinaryLayerManager: AllBinaryLayerManager)
method damage*(this: WaypointLayer, damage: int32, damageType: int32)
method getDamage*(this: WaypointLayer, damageType: int32): int32 {.discardable.}
method setDestroyed*(this: WaypointLayer, destroyed: bool)
method getType*(this: WaypointLayer): int32 {.discardable.}
proc getStaticType*(t: typedesc[WaypointLayer]): int32 {.discardable.}
method isSelfUpgradeable*(this: WaypointLayer): bool {.discardable.}

import org/allbinary/game/health/Health as HealthModule
export HealthModule
import org/allbinary/game/input/form/NullRTSFormInputFactory as NullRTSFormInputFactoryModule
export NullRTSFormInputFactoryModule
import org/allbinary/game/layer/AdvancedRTSProperties as AdvancedRTSPropertiesModule
export AdvancedRTSPropertiesModule
import org/allbinary/game/view/TileLayerPositionIntoViewPosition as TileLayerPositionIntoViewPositionModule
export TileLayerPositionIntoViewPositionModule
import org/allbinary/media/audio/AttackSound as AttackSoundModule
export AttackSoundModule
import org/allbinary/game/layer/waypoint/CollidableWaypointBehavior as CollidableWaypointBehaviorModule
export CollidableWaypointBehaviorModule
import org/allbinary/game/layer/waypoint/Waypoint as WaypointModule
export WaypointModule
import org/allbinary/game/layer/waypoint/WaypointCellPositionHistory as WaypointCellPositionHistoryModule
export WaypointCellPositionHistoryModule


proc initWaypointLayer*(this: WaypointLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32) =
        initAdvancedRTSGameLayer(this, remoteInfo, parentLayer, AdvancedRTSProperties.createProperties(), groupInterface, rootName, name, newHealth(1000), NullRTSFormInputFactory.getInstance(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, newTileLayerPositionIntoViewPosition())
        this.setCollidableInferface(newCollidableWaypointBehavior(true))
        this.getWaypointBehavior().setWaypoint(newWaypoint(this, AttackSound.getInstance()))
        this.setAnimationInterface(this.indexedButShouldBeRotationAnimationInterface)

proc newWaypointLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): WaypointLayer =
    result = jnewNamed(WaypointLayer(), "org.allbinary.game.layer.waypoint.WaypointLayer")
    initWaypointLayer(result, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

method construct*(this: WaypointLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) =
        this.percentCompleteP = 100
        this.initVisibility(rtsPlayerLayerInterface)

method paint*(this: WaypointLayer, graphics: Graphics) =
        if this.isVisible():
            jSuperStatement(procCall(AdvancedRTSGameLayer(this).paint(graphics)))

method processTick*(this: WaypointLayer, allBinaryLayerManager: AllBinaryLayerManager) =
        try:
            this.indexedButShouldBeRotationAnimationInterface.nextFrame()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e)

method damage*(this: WaypointLayer, damage: int32, damageType: int32) =
        discard

method getDamage*(this: WaypointLayer, damageType: int32): int32 {.discardable.} =
        return 0

method setDestroyed*(this: WaypointLayer, destroyed: bool) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).setDestroyed(destroyed)))
        if this.isDestroyed():
            WaypointCellPositionHistory.getInstance().removeLayer(this)

method getType*(this: WaypointLayer): int32 {.discardable.} =
        return WaypointLayer.getStaticType()

proc getStaticType*(t: typedesc[WaypointLayer]): int32 {.discardable.} =
        return 4

method isSelfUpgradeable*(this: WaypointLayer): bool {.discardable.} =
        return false

when defined(jStaticCheck):
    proc jStaticCheckWaypointLayer() {.used.} =
        discard WaypointLayer.getStaticType()


when declared(newWaypointLayerHook10):
    newWaypointLayerHook10 = proc (remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): AdvancedRTSGameLayer = newWaypointLayer(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

