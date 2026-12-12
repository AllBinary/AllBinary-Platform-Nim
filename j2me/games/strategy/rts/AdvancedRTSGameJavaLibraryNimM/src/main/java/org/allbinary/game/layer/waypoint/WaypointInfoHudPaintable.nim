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
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/graphics/draw/KeyValueDrawString as KeyValueDrawStringModule
export KeyValueDrawStringModule

type
    WaypointInfoHudPaintable* = ref object of SelectionHudPaintable
        keyvalueDrawString*: KeyValueDrawString
        rtsLayerP*: PathFindingLayerInterface
        textLine2Y*: int32

proc newWaypointInfoHudPaintable*(): WaypointInfoHudPaintable
proc initWaypointInfoHudPaintable*(this: WaypointInfoHudPaintable)
method updateMeasurement*(this: WaypointInfoHudPaintable, graphics: Graphics)
method updateSelectionInfo*(this: WaypointInfoHudPaintable)
method setRtsLayer*(this: WaypointInfoHudPaintable, rtsLayer: RTSLayer) {.base.}
method getRtsLayer*(this: WaypointInfoHudPaintable): PathFindingLayerInterface {.base, discardable.}
method paint*(this: WaypointInfoHudPaintable, graphics: Graphics)

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule


# Java field initializers run after the base initializer
proc initFieldsWaypointInfoHudPaintable(this: WaypointInfoHudPaintable) =
    
    this.rtsLayerP = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    this.textLine2Y = 0
    discard

proc initWaypointInfoHudPaintable*(this: WaypointInfoHudPaintable) =
        initSelectionHudPaintable(this)
        this.initFieldsWaypointInfoHudPaintable()
        this.keyvalueDrawString = newKeyValueDrawString("Owner: ", this.textX)

proc newWaypointInfoHudPaintable*(): WaypointInfoHudPaintable =
    result = jnewNamed(WaypointInfoHudPaintable(), "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable")
    initWaypointInfoHudPaintable(result)

method updateMeasurement*(this: WaypointInfoHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).updateMeasurement(graphics)))
        let font: Font = graphics.getFont()
        this.textLine2Y = (this.y +% font.getHeight())

method updateSelectionInfo*(this: WaypointInfoHudPaintable) =
        let rtsLayer: RTSLayer = RTSLayer(JObject(this.rtsLayerP))
        this.setName(rtsLayer.getName())
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface())
        this.keyvalueDrawString.update(rtsLayer.getParentLayer().getName())

method setRtsLayer*(this: WaypointInfoHudPaintable, rtsLayer: RTSLayer) {.base.} =
        this.rtsLayerP = rtsLayer

method getRtsLayer*(this: WaypointInfoHudPaintable): PathFindingLayerInterface {.base, discardable.} =
        return this.rtsLayerP

method paint*(this: WaypointInfoHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).paint(graphics)))
        this.keyvalueDrawString.paint(graphics, this.textLine2Y)
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y)

when declared(newWaypointInfoHudPaintableHook0):
    newWaypointInfoHudPaintableHook0 = proc (): SelectionHudPaintable = newWaypointInfoHudPaintable()

