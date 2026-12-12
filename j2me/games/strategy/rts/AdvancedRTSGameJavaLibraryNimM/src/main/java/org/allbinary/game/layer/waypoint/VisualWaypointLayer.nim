#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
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
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/game/multiplayer/layer/RemoteInfo as RemoteInfoModule
export RemoteInfoModule
import org/allbinary/game/layer/waypoint/WaypointLayer as WaypointLayerModule
export WaypointLayerModule

type
    VisualWaypointLayer* = ref object of WaypointLayer

proc newVisualWaypointLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): VisualWaypointLayer
proc initVisualWaypointLayer*(this: VisualWaypointLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32)
method createHudPaintable*(this: VisualWaypointLayer): SelectionHudPaintable {.discardable.}
method getHudPaintable*(this: VisualWaypointLayer): SelectionHudPaintable {.discardable.}

import org/allbinary/game/layer/waypoint/WaypointInfoHudPaintableSingleton as WaypointInfoHudPaintableSingletonModule
export WaypointInfoHudPaintableSingletonModule
import org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable as WaypointInfoHudPaintableModule
export WaypointInfoHudPaintableModule


proc initVisualWaypointLayer*(this: VisualWaypointLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32) =
        initWaypointLayer(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

proc newVisualWaypointLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): VisualWaypointLayer =
    result = jnewNamed(VisualWaypointLayer(), "org.allbinary.game.layer.waypoint.VisualWaypointLayer")
    initVisualWaypointLayer(result, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

method createHudPaintable*(this: VisualWaypointLayer): SelectionHudPaintable {.discardable.} =
        var rtsLayerHudPaintable: WaypointInfoHudPaintable = WaypointInfoHudPaintableSingleton.getInstance()
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable.setRtsLayer(this)
        return rtsLayerHudPaintable

method getHudPaintable*(this: VisualWaypointLayer): SelectionHudPaintable {.discardable.} =
        var rtsLayerHudPaintable: WaypointInfoHudPaintable = WaypointInfoHudPaintableSingleton.getInstance()
        return rtsLayerHudPaintable

when declared(newVisualWaypointLayerHook10):
    newVisualWaypointLayerHook10 = proc (remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): WaypointLayer = newVisualWaypointLayer(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

