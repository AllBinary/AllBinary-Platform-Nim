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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/animation/RotationAnimation as RotationAnimationModule
export RotationAnimationModule
import org/allbinary/layer/LayerInterface as LayerInterfaceModule
export LayerInterfaceModule
import org/allbinary/logic/math/BasicDecimal as BasicDecimalModule
export BasicDecimalModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking as GeographicMapCellPositionTrackingModule
export GeographicMapCellPositionTrackingModule
import org/allbinary/game/layer/VehiclePropertiesCompositeInterface as VehiclePropertiesCompositeInterfaceModule
export VehiclePropertiesCompositeInterfaceModule

type
    VehicleLayerInterface* = ref object of LayerInterface

converter jAsVehiclePropertiesCompositeInterface*(value: VehicleLayerInterface): VehiclePropertiesCompositeInterface = cast[VehiclePropertiesCompositeInterface](value)
proc newVehicleLayerInterface*(): VehicleLayerInterface = VehicleLayerInterface()



method getGameKeyEventList*(this: VehicleLayerInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGameKeyEventList")

method getSpeedBasicDecimal*(this: VehicleLayerInterface): BasicDecimal {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpeedBasicDecimal")

method isReadyForExplosion*(this: VehicleLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isReadyForExplosion")

method getRotationAnimationInterface*(this: VehicleLayerInterface): RotationAnimation {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRotationAnimationInterface")

method setRotationAnimationInterface*(this: VehicleLayerInterface, animationInterface: RotationAnimation) {.base.} =
        raise newJException("AbstractMethodError", "setRotationAnimationInterface")

method isDestroyed*(this: VehicleLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isDestroyed")

method isFinish*(this: VehicleLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isFinish")

method getFinalPosition*(this: VehicleLayerInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFinalPosition")

method handleFinish*(this: VehicleLayerInterface) {.base.} =
        raise newJException("AbstractMethodError", "handleFinish")

method getGeographicMapCellPositionTracking*(this: VehicleLayerInterface): GeographicMapCellPositionTracking {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGeographicMapCellPositionTracking")

method getGeographicMapCellHistoryArray*(this: VehicleLayerInterface): JArray[GeographicMapCellHistory] {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGeographicMapCellHistoryArray")

method setGeographicMapCellHistoryArray*(this: VehicleLayerInterface, geographicMapCellHistory: JArray[GeographicMapCellHistory]) {.base.} =
        raise newJException("AbstractMethodError", "setGeographicMapCellHistoryArray")

