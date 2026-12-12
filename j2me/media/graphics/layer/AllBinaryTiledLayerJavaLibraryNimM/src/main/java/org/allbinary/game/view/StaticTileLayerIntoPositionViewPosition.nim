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
# package org.allbinary.game.view

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/view/ViewPosition as ViewPositionModule
export ViewPositionModule

type
    StaticTileLayerIntoPositionViewPosition* = ref object of ViewPosition

proc newStaticTileLayerIntoPositionViewPosition*(): StaticTileLayerIntoPositionViewPosition
proc initStaticTileLayerIntoPositionViewPosition*(this: StaticTileLayerIntoPositionViewPosition)
method getX*(this: StaticTileLayerIntoPositionViewPosition): int32 {.discardable.}
method getY*(this: StaticTileLayerIntoPositionViewPosition): int32 {.discardable.}
method getZ*(this: StaticTileLayerIntoPositionViewPosition): int32 {.discardable.}
proc setTiledLayer*(t: typedesc[StaticTileLayerIntoPositionViewPosition], tiledLayer: AllBinaryTiledLayer)

import org/allbinary/layer/NullLayer as NullLayerModule
export NullLayerModule

var StaticTileLayerIntoPositionViewPosition_tiledLayerValue: Layer
var StaticTileLayerIntoPositionViewPosition_tiledLayerSet = false
var StaticTileLayerIntoPositionViewPosition_tiledLayerFailed = false
proc tiledLayer*(t: typedesc[StaticTileLayerIntoPositionViewPosition]): Layer =
    if not StaticTileLayerIntoPositionViewPosition_tiledLayerSet:
        StaticTileLayerIntoPositionViewPosition_tiledLayerSet = true
        try:
            StaticTileLayerIntoPositionViewPosition_tiledLayerValue = NullLayer.getInstance()
        except JException:
            StaticTileLayerIntoPositionViewPosition_tiledLayerFailed = true
            raise
    elif StaticTileLayerIntoPositionViewPosition_tiledLayerFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticTileLayerIntoPositionViewPosition")
    StaticTileLayerIntoPositionViewPosition_tiledLayerValue
proc `tiledLayer=`*(t: typedesc[StaticTileLayerIntoPositionViewPosition], value: Layer) =
    StaticTileLayerIntoPositionViewPosition_tiledLayerSet = true
    StaticTileLayerIntoPositionViewPosition_tiledLayerValue = value

var StaticTileLayerIntoPositionViewPosition_layerValue: AllBinaryLayer
var StaticTileLayerIntoPositionViewPosition_layerSet = false
var StaticTileLayerIntoPositionViewPosition_layerFailed = false
proc layer*(t: typedesc[StaticTileLayerIntoPositionViewPosition]): AllBinaryLayer =
    if not StaticTileLayerIntoPositionViewPosition_layerSet:
        StaticTileLayerIntoPositionViewPosition_layerSet = true
        try:
            StaticTileLayerIntoPositionViewPosition_layerValue = AllBinaryLayer.NULL_ALLBINARY_LAYER
        except JException:
            StaticTileLayerIntoPositionViewPosition_layerFailed = true
            raise
    elif StaticTileLayerIntoPositionViewPosition_layerFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticTileLayerIntoPositionViewPosition")
    StaticTileLayerIntoPositionViewPosition_layerValue
proc `layer=`*(t: typedesc[StaticTileLayerIntoPositionViewPosition], value: AllBinaryLayer) =
    StaticTileLayerIntoPositionViewPosition_layerSet = true
    StaticTileLayerIntoPositionViewPosition_layerValue = value


proc initStaticTileLayerIntoPositionViewPosition*(this: StaticTileLayerIntoPositionViewPosition) =
        initViewPosition(this, 0, 0, 0)

proc newStaticTileLayerIntoPositionViewPosition*(): StaticTileLayerIntoPositionViewPosition =
    result = jnewNamed(StaticTileLayerIntoPositionViewPosition(), "org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition")
    initStaticTileLayerIntoPositionViewPosition(result)

method getX*(this: StaticTileLayerIntoPositionViewPosition): int32 {.discardable.} =
        return procCall(ViewPosition(this).getX()) -% StaticTileLayerIntoPositionViewPosition.tiledLayer.getXP()

method getY*(this: StaticTileLayerIntoPositionViewPosition): int32 {.discardable.} =
        return procCall(ViewPosition(this).getY()) -% StaticTileLayerIntoPositionViewPosition.tiledLayer.getYP()

method getZ*(this: StaticTileLayerIntoPositionViewPosition): int32 {.discardable.} =
        return procCall(ViewPosition(this).getZ()) -% StaticTileLayerIntoPositionViewPosition.tiledLayer.getZP()

proc setTiledLayer*(t: typedesc[StaticTileLayerIntoPositionViewPosition], tiledLayer: AllBinaryTiledLayer) =
        StaticTileLayerIntoPositionViewPosition.tiledLayer = tiledLayer

when defined(jStaticCheck):
    proc jStaticCheckStaticTileLayerIntoPositionViewPosition() {.used.} =
        StaticTileLayerIntoPositionViewPosition.setTiledLayer(default(AllBinaryTiledLayer))
        discard StaticTileLayerIntoPositionViewPosition.tiledLayer
        discard StaticTileLayerIntoPositionViewPosition.layer


when defined(jClinits):
    proc jclinitStaticTileLayerIntoPositionViewPosition*() =
        discard StaticTileLayerIntoPositionViewPosition.tiledLayer
        discard StaticTileLayerIntoPositionViewPosition.layer


when declared(newStaticTileLayerIntoPositionViewPositionHook0):
    newStaticTileLayerIntoPositionViewPositionHook0 = proc (): ViewPosition = newStaticTileLayerIntoPositionViewPosition()

