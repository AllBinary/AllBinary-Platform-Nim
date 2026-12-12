#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/view/event/ViewPositionEventHandler as ViewPositionEventHandlerModule
export ViewPositionEventHandlerModule
import org/allbinary/game/layer/pickup/PickupLayer as PickupLayerModule
export PickupLayerModule

type
    RaceTrackPickupLayer* = ref object of PickupLayer
        viewPositionEventHandler*: ViewPositionEventHandler

proc newRaceTrackPickupLayer*(): RaceTrackPickupLayer
proc initRaceTrackPickupLayer*(this: RaceTrackPickupLayer)
method setTiledLayer*(this: RaceTrackPickupLayer, tiledLayer: AllBinaryTiledLayer) {.base.}
method setDestroyed*(this: RaceTrackPickupLayer, destroyed: bool)

var RaceTrackPickupLayer_NAMEValue: string
var RaceTrackPickupLayer_NAMESet = false
var RaceTrackPickupLayer_NAMEFailed = false
proc NAME*(t: typedesc[RaceTrackPickupLayer]): string =
    if not RaceTrackPickupLayer_NAMESet:
        RaceTrackPickupLayer_NAMESet = true
        try:
            RaceTrackPickupLayer_NAMEValue = "RaceTrackPickupLayer"
        except JException:
            RaceTrackPickupLayer_NAMEFailed = true
            raise
    elif RaceTrackPickupLayer_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RaceTrackPickupLayer")
    RaceTrackPickupLayer_NAMEValue

import org/allbinary/animation/NullAnimationFactory as NullAnimationFactoryModule
export NullAnimationFactoryModule
import org/allbinary/game/multiplayer/layer/RemoteInfo as RemoteInfoModule
export RemoteInfoModule
import org/allbinary/game/view/TileLayerPositionIntoViewPosition as TileLayerPositionIntoViewPositionModule
export TileLayerPositionIntoViewPositionModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory as CountedPickedUpLayerInterfaceFactoryModule
export CountedPickedUpLayerInterfaceFactoryModule


# Java field initializers run after the base initializer
proc initFieldsRaceTrackPickupLayer(this: RaceTrackPickupLayer) =
    this.viewPositionEventHandler = ViewPositionEventHandler.getInstance()
    discard

proc initRaceTrackPickupLayer*(this: RaceTrackPickupLayer) =
        initPickupLayer(this, RaceTrackPickupLayer.NAME, RemoteInfo.REMOTE_INFOStatic, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance().getInstance(0), newRectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), newTileLayerPositionIntoViewPosition())
        this.initFieldsRaceTrackPickupLayer()

proc newRaceTrackPickupLayer*(): RaceTrackPickupLayer =
    result = jnewNamed(RaceTrackPickupLayer(), "org.allbinary.game.layer.pickup.RaceTrackPickupLayer")
    initRaceTrackPickupLayer(result)

method setTiledLayer*(this: RaceTrackPickupLayer, tiledLayer: AllBinaryTiledLayer) {.base.} =
        let viewPosition: TileLayerPositionIntoViewPosition = TileLayerPositionIntoViewPosition(JObject(this.getViewPosition()))
        viewPosition.setTiledLayer(tiledLayer)
        this.viewPositionEventHandler.addListener(AllBinaryLayer(JObject(this)))

method setDestroyed*(this: RaceTrackPickupLayer, destroyed: bool) =
        jSuperStatement(procCall(PickupLayer(this).setDestroyed(destroyed)))
        if this.isDestroyed():
            this.viewPositionEventHandler.removeListener(this)

when declared(newRaceTrackPickupLayerHook0):
    newRaceTrackPickupLayerHook0 = proc (): PickupLayer = newRaceTrackPickupLayer()

