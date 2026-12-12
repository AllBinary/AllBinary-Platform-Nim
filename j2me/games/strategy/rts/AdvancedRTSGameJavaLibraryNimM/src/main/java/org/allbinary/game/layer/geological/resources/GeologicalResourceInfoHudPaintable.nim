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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable as WaypointInfoHudPaintableModule
export WaypointInfoHudPaintableModule
import org/allbinary/graphics/draw/KeyValueDrawCharArray as KeyValueDrawCharArrayModule
export KeyValueDrawCharArrayModule

type
    GeologicalResourceInfoHudPaintable* = ref object of WaypointInfoHudPaintable
        keyvalueDrawStringOfGeologicalResourceInfoHudPaintable*: KeyValueDrawCharArray
        fontHeight*: int32

proc newGeologicalResourceInfoHudPaintable*(): GeologicalResourceInfoHudPaintable
proc initGeologicalResourceInfoHudPaintable*(this: GeologicalResourceInfoHudPaintable)
method updateMeasurement*(this: GeologicalResourceInfoHudPaintable, graphics: Graphics)
method updateSelectionInfo*(this: GeologicalResourceInfoHudPaintable)
method paint*(this: GeologicalResourceInfoHudPaintable, graphics: Graphics)

var GeologicalResourceInfoHudPaintable_RESOURCESValue: string
var GeologicalResourceInfoHudPaintable_RESOURCESSet = false
var GeologicalResourceInfoHudPaintable_RESOURCESFailed = false
proc RESOURCES*(t: typedesc[GeologicalResourceInfoHudPaintable]): string =
    if not GeologicalResourceInfoHudPaintable_RESOURCESSet:
        GeologicalResourceInfoHudPaintable_RESOURCESSet = true
        try:
            GeologicalResourceInfoHudPaintable_RESOURCESValue = "Resources: "
        except JException:
            GeologicalResourceInfoHudPaintable_RESOURCESFailed = true
            raise
    elif GeologicalResourceInfoHudPaintable_RESOURCESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeologicalResourceInfoHudPaintable")
    GeologicalResourceInfoHudPaintable_RESOURCESValue

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/geological/resources/GeologicalGeographicMapCellPosition as GeologicalGeographicMapCellPositionModule
export GeologicalGeographicMapCellPositionModule


# Java field initializers run after the base initializer
proc initFieldsGeologicalResourceInfoHudPaintable(this: GeologicalResourceInfoHudPaintable) =
    
    this.fontHeight = 0
    discard

proc initGeologicalResourceInfoHudPaintable*(this: GeologicalResourceInfoHudPaintable) =
        initWaypointInfoHudPaintable(this)
        this.initFieldsGeologicalResourceInfoHudPaintable()
        this.keyvalueDrawStringOfGeologicalResourceInfoHudPaintable = newKeyValueDrawCharArray(GeologicalResourceInfoHudPaintable.RESOURCES, this.textX)

proc newGeologicalResourceInfoHudPaintable*(): GeologicalResourceInfoHudPaintable =
    result = jnewNamed(GeologicalResourceInfoHudPaintable(), "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintable")
    initGeologicalResourceInfoHudPaintable(result)

method updateMeasurement*(this: GeologicalResourceInfoHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(WaypointInfoHudPaintable(this).updateMeasurement(graphics)))
        let font: Font = graphics.getFont()
        this.fontHeight = (2 *% font.getHeight())

method updateSelectionInfo*(this: GeologicalResourceInfoHudPaintable) =
        jSuperStatement(procCall(WaypointInfoHudPaintable(this).updateSelectionInfo()))
        let rtsLayer: RTSLayer = RTSLayer(JObject(this.rtsLayerP))
        let list: BasicArrayList = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        var total: int32 = 0
        block:
            var index: int32 = list.size()
            while jPreDecrement(index) >= 0:
                var geographicMapCellPosition: GeologicalGeographicMapCellPosition = GeologicalGeographicMapCellPosition(JObject(list.get(index)))
                total = total +% geographicMapCellPosition.getGeologicalResource().getTotal()
        this.keyvalueDrawStringOfGeologicalResourceInfoHudPaintable.update(this.getPrimitiveLongUtil().getCharArray(total), this.getPrimitiveLongUtil().getCurrentTotalDigits())

method paint*(this: GeologicalResourceInfoHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(WaypointInfoHudPaintable(this).paint(graphics)))
        this.keyvalueDrawStringOfGeologicalResourceInfoHudPaintable.paint(graphics, (this.y +% this.fontHeight))

when declared(newGeologicalResourceInfoHudPaintableHook0):
    newGeologicalResourceInfoHudPaintableHook0 = proc (): WaypointInfoHudPaintable = newGeologicalResourceInfoHudPaintable()

