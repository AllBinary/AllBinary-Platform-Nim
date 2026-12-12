#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/animation/RotationAnimation as RotationAnimationModule
export RotationAnimationModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/logic/math/BasicDecimal as BasicDecimalModule
export BasicDecimalModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking as GeographicMapCellPositionTrackingModule
export GeographicMapCellPositionTrackingModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/VehicleLayerInterface as VehicleLayerInterfaceModule
export VehicleLayerInterfaceModule
import org/allbinary/game/layer/VehicleProperties as VehiclePropertiesModule
export VehiclePropertiesModule

type
    NullVehicleLayer* = ref object of VehicleLayerInterface

proc newNullVehicleLayer*(): NullVehicleLayer
method getName*(this: NullVehicleLayer): string {.discardable.}
method getGroupInterface*(this: NullVehicleLayer): JArray[Group] {.discardable.}
method setPosition*(this: NullVehicleLayer, x: int32, y: int32, z: int32)
method getHeight*(this: NullVehicleLayer): int32 {.discardable.}
method getWidth*(this: NullVehicleLayer): int32 {.discardable.}
method getHalfHeight*(this: NullVehicleLayer): int32 {.discardable.}
method getHalfWidth*(this: NullVehicleLayer): int32 {.discardable.}
method getXP*(this: NullVehicleLayer): int32 {.discardable.}
method getYP*(this: NullVehicleLayer): int32 {.discardable.}
method getZP*(this: NullVehicleLayer): int32 {.discardable.}
method getX2*(this: NullVehicleLayer): int32 {.discardable.}
method getY2*(this: NullVehicleLayer): int32 {.discardable.}
method getZ2*(this: NullVehicleLayer): int32 {.discardable.}
method isVisible*(this: NullVehicleLayer): bool {.discardable.}
method moveDXYZ*(this: NullVehicleLayer, dx: int32, dy: int32, dz: int32)
method setVisible*(this: NullVehicleLayer, visible: bool)
method implmentsTickableInterface*(this: NullVehicleLayer): bool {.discardable.}
method implmentsCollidableInterface*(this: NullVehicleLayer): bool {.discardable.}
method implmentsGameInputInterface*(this: NullVehicleLayer): bool {.discardable.}
method implmentsArtificialIntelligenceCompositeInterface*(this: NullVehicleLayer): bool {.discardable.}
method getType*(this: NullVehicleLayer): int32 {.discardable.}
method getVehicleProperties*(this: NullVehicleLayer): VehicleProperties {.discardable.}
method getGameKeyEventList*(this: NullVehicleLayer): BasicArrayList {.discardable.}
method getSpeedBasicDecimal*(this: NullVehicleLayer): BasicDecimal {.discardable.}
method isReadyForExplosion*(this: NullVehicleLayer): bool {.discardable.}
method getRotationAnimationInterface*(this: NullVehicleLayer): RotationAnimation {.discardable.}
method setRotationAnimationInterface*(this: NullVehicleLayer, animationInterface: RotationAnimation)
method isDestroyed*(this: NullVehicleLayer): bool {.discardable.}
method isFinish*(this: NullVehicleLayer): bool {.discardable.}
method getFinalPosition*(this: NullVehicleLayer): int32 {.discardable.}
method handleFinish*(this: NullVehicleLayer)
method getGeographicMapCellPositionTracking*(this: NullVehicleLayer): GeographicMapCellPositionTracking {.discardable.}
method getGeographicMapCellHistoryArray*(this: NullVehicleLayer): JArray[GeographicMapCellHistory] {.discardable.}
method setGeographicMapCellHistoryArray*(this: NullVehicleLayer, geographicMapCellHistory: JArray[GeographicMapCellHistory])
method paint*(this: NullVehicleLayer, graphics: Graphics)
method paintThreed*(this: NullVehicleLayer, graphics: Graphics)


var NullVehicleLayer_NULL_VEHICLE_LAYERStaticValue: NullVehicleLayer
var NullVehicleLayer_NULL_VEHICLE_LAYERStaticSet = false
var NullVehicleLayer_NULL_VEHICLE_LAYERStaticFailed = false
proc NULL_VEHICLE_LAYERStatic*(t: typedesc[NullVehicleLayer]): NullVehicleLayer =
    if not NullVehicleLayer_NULL_VEHICLE_LAYERStaticSet:
        NullVehicleLayer_NULL_VEHICLE_LAYERStaticSet = true
        try:
            NullVehicleLayer_NULL_VEHICLE_LAYERStaticValue = newNullVehicleLayer()
        except JException:
            NullVehicleLayer_NULL_VEHICLE_LAYERStaticFailed = true
            raise
    elif NullVehicleLayer_NULL_VEHICLE_LAYERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullVehicleLayer")
    NullVehicleLayer_NULL_VEHICLE_LAYERStaticValue


proc initNullVehicleLayer*(this: NullVehicleLayer) =
    discard

proc newNullVehicleLayer*(): NullVehicleLayer =
    result = jnewNamed(NullVehicleLayer(), "org.allbinary.game.layer.NullVehicleLayer")
    initNullVehicleLayer(result)

method getName*(this: NullVehicleLayer): string {.discardable.} =
        raise newJException("RuntimeException", "")

method getGroupInterface*(this: NullVehicleLayer): JArray[Group] {.discardable.} =
        raise newJException("RuntimeException", "")

method setPosition*(this: NullVehicleLayer, x: int32, y: int32, z: int32) =
        raise newJException("RuntimeException", "")

method getHeight*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getWidth*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getHalfHeight*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getHalfWidth*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getXP*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getYP*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getZP*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getX2*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getY2*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getZ2*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method isVisible*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method moveDXYZ*(this: NullVehicleLayer, dx: int32, dy: int32, dz: int32) =
        raise newJException("RuntimeException", "")

method setVisible*(this: NullVehicleLayer, visible: bool) =
        raise newJException("RuntimeException", "")

method implmentsTickableInterface*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method implmentsCollidableInterface*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method implmentsGameInputInterface*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method implmentsArtificialIntelligenceCompositeInterface*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getType*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getVehicleProperties*(this: NullVehicleLayer): VehicleProperties {.discardable.} =
        raise newJException("RuntimeException", "")

method getGameKeyEventList*(this: NullVehicleLayer): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method getSpeedBasicDecimal*(this: NullVehicleLayer): BasicDecimal {.discardable.} =
        raise newJException("RuntimeException", "")

method isReadyForExplosion*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getRotationAnimationInterface*(this: NullVehicleLayer): RotationAnimation {.discardable.} =
        raise newJException("RuntimeException", "")

method setRotationAnimationInterface*(this: NullVehicleLayer, animationInterface: RotationAnimation) =
        raise newJException("RuntimeException", "")

method isDestroyed*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method isFinish*(this: NullVehicleLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getFinalPosition*(this: NullVehicleLayer): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method handleFinish*(this: NullVehicleLayer) =
        raise newJException("RuntimeException", "")

method getGeographicMapCellPositionTracking*(this: NullVehicleLayer): GeographicMapCellPositionTracking {.discardable.} =
        raise newJException("RuntimeException", "")

method getGeographicMapCellHistoryArray*(this: NullVehicleLayer): JArray[GeographicMapCellHistory] {.discardable.} =
        raise newJException("RuntimeException", "")

method setGeographicMapCellHistoryArray*(this: NullVehicleLayer, geographicMapCellHistory: JArray[GeographicMapCellHistory]) =
        raise newJException("RuntimeException", "")

method paint*(this: NullVehicleLayer, graphics: Graphics) =
        discard

method paintThreed*(this: NullVehicleLayer, graphics: Graphics) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullVehicleLayer() {.used.} =
        discard NullVehicleLayer.NULL_VEHICLE_LAYERStatic


when defined(jClinits):
    proc jclinitNullVehicleLayer*() =
        discard NullVehicleLayer.NULL_VEHICLE_LAYERStatic


