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
# package org.allbinary.game.layer.geological.resources

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/game/layer/waypoint/WaypointLayer as WaypointLayerModule
export WaypointLayerModule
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

type
    ResourceWaypointLayer* = ref object of WaypointLayer

proc newResourceWaypointLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): ResourceWaypointLayer
proc initResourceWaypointLayer*(this: ResourceWaypointLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32)
method createHudPaintable*(this: ResourceWaypointLayer): SelectionHudPaintable {.discardable.}
method getHudPaintable*(this: ResourceWaypointLayer): SelectionHudPaintable {.discardable.}

import org/allbinary/game/layer/geological/resources/GeologicalResourceInfoHudPaintableSingleton as GeologicalResourceInfoHudPaintableSingletonModule
export GeologicalResourceInfoHudPaintableSingletonModule
import org/allbinary/game/layer/geological/resources/GeologicalResourceInfoHudPaintable as GeologicalResourceInfoHudPaintableModule
export GeologicalResourceInfoHudPaintableModule


proc initResourceWaypointLayer*(this: ResourceWaypointLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32) =
        initWaypointLayer(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

proc newResourceWaypointLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): ResourceWaypointLayer =
    result = jnewNamed(ResourceWaypointLayer(), "org.allbinary.game.layer.geological.resources.ResourceWaypointLayer")
    initResourceWaypointLayer(result, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

method createHudPaintable*(this: ResourceWaypointLayer): SelectionHudPaintable {.discardable.} =
        var rtsLayerHudPaintable: GeologicalResourceInfoHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance()
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable.setRtsLayer(this)
        return rtsLayerHudPaintable

method getHudPaintable*(this: ResourceWaypointLayer): SelectionHudPaintable {.discardable.} =
        var rtsLayerHudPaintable: GeologicalResourceInfoHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance()
        return rtsLayerHudPaintable

when declared(newResourceWaypointLayerHook10):
    newResourceWaypointLayerHook10 = proc (remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, groupInterface: JArray[Group], rootName: string, name: string, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): WaypointLayer = newResourceWaypointLayer(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

