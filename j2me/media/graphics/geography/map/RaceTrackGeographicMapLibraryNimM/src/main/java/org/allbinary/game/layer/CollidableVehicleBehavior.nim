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
import org/allbinary/game/collision/CollidableInterfaceCompositeInterface as CollidableInterfaceCompositeInterfaceModule
export CollidableInterfaceCompositeInterfaceModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior as CollidableDestroyableDamageableBehaviorModule
export CollidableDestroyableDamageableBehaviorModule
import org/allbinary/game/layer/VehiclePropertiesCompositeInterface as VehiclePropertiesCompositeInterfaceModule
export VehiclePropertiesCompositeInterfaceModule
import org/allbinary/game/layer/CollidableCompositeLayer as CollidableCompositeLayerModule
export CollidableCompositeLayerModule

type
    CollidableVehicleBehavior* = ref object of CollidableDestroyableDamageableBehavior
        totalImpactVelocity*: int64
        halfImpactVelocityX*: int64
        halfImpactVelocityY*: int64

proc newCollidableVehicleBehavior*(collidable: bool): CollidableVehicleBehavior
proc initCollidableVehicleBehavior*(this: CollidableVehicleBehavior, collidable: bool)
method collide*(this: CollidableVehicleBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer)
method collideInterface*(this: CollidableVehicleBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface)
method collideVehicle*(this: CollidableVehicleBehavior, ownerLayer: CollidableCompositeLayer, vehiclePropertiesCompositeInterface: VehiclePropertiesCompositeInterface) {.base.}
method collideFriction*(this: CollidableVehicleBehavior, vehiclePropertiesCompositeInterface: VehiclePropertiesCompositeInterface) {.base.}

import org/allbinary/game/layer/pickup/PickedUpLayerInterface as PickedUpLayerInterfaceModule
export PickedUpLayerInterfaceModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/game/collision/CollisionType as CollisionTypeModule
export CollisionTypeModule
import org/allbinary/game/collision/CollisionTypeFactory as CollisionTypeFactoryModule
export CollisionTypeFactoryModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/game/layer/VehicleProperties as VehiclePropertiesModule
export VehiclePropertiesModule
import org/allbinary/game/layer/VehicleFrictionProperties as VehicleFrictionPropertiesModule
export VehicleFrictionPropertiesModule


# Java field initializers run after the base initializer
proc initFieldsCollidableVehicleBehavior(this: CollidableVehicleBehavior) =
    this.totalImpactVelocity = 0'i64
    this.halfImpactVelocityX = 0
    this.halfImpactVelocityY = 0
    discard

proc initCollidableVehicleBehavior*(this: CollidableVehicleBehavior, collidable: bool) =
        initCollidableDestroyableDamageableBehavior(this, collidable)
        this.initFieldsCollidableVehicleBehavior()

proc newCollidableVehicleBehavior*(collidable: bool): CollidableVehicleBehavior =
    result = jnewNamed(CollidableVehicleBehavior(), "org.allbinary.game.layer.CollidableVehicleBehavior")
    initCollidableVehicleBehavior(result, collidable)

method collide*(this: CollidableVehicleBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer) =
        let collisionTypeFactory: CollisionTypeFactory = CollisionTypeFactory.getInstance()
        let collisionType: CollisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer)
        if (jSame(collisionType, collisionTypeFactory.PICKUP)):
            let collidableDestroyableDamageableLayer: CollidableDestroyableDamageableLayer = (CollidableDestroyableDamageableLayer(JObject(ownerLayer)))
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(PickedUpLayerInterface(JObject(collidableInterfaceCompositeInterface)))
            discard
        elif (jSame(collisionType, collisionTypeFactory.COLLISION)):
            jSuperStatement(procCall(CollidableDestroyableDamageableBehavior(this).collide(ownerLayer, collidableInterfaceCompositeInterface)))
            discard
        else:
            this.collideVehicle(ownerLayer, VehiclePropertiesCompositeInterface(JObject(collidableInterfaceCompositeInterface)))

method collideInterface*(this: CollidableVehicleBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) =
        ForcedLogUtil.log("Don't Use Interface Version It Is Slower", this)

method collideVehicle*(this: CollidableVehicleBehavior, ownerLayer: CollidableCompositeLayer, vehiclePropertiesCompositeInterface: VehiclePropertiesCompositeInterface) {.base.} =
        let ownerVehicleLayerInterface: VehiclePropertiesCompositeInterface = (VehiclePropertiesCompositeInterface(JObject(ownerLayer)))
        let ownerVehicleProperties: VehicleProperties = ownerVehicleLayerInterface.getVehicleProperties()
        let vehicleProperties: VehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties()
        let impactVelocityX: int64 = ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        let impactVelocityY: int64 = ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        if impactVelocityX != 0'i64:
            this.halfImpactVelocityX = (ashr(impactVelocityX, 1))
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX)
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX)
            discard
        else:
            discard
        if impactVelocityY != 0'i64:
            this.halfImpactVelocityY = (ashr(impactVelocityY, 1))
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(this.halfImpactVelocityY)
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityY)
            discard
        else:
            discard
        this.collideFriction(ownerVehicleLayerInterface)
        this.collideFriction(vehiclePropertiesCompositeInterface)
        this.totalImpactVelocity = impactVelocityX +% impactVelocityY

method collideFriction*(this: CollidableVehicleBehavior, vehiclePropertiesCompositeInterface: VehiclePropertiesCompositeInterface) {.base.} =
        let vehicleFrictionProperties: VehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties()
        vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties().friction(vehiclePropertiesCompositeInterface.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator())

when declared(newCollidableVehicleBehaviorHook1):
    newCollidableVehicleBehaviorHook1 = proc (collidable: bool): CollidableDestroyableDamageableBehavior = newCollidableVehicleBehavior(collidable)

