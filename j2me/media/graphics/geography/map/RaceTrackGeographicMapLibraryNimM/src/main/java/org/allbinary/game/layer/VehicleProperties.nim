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
import org/allbinary/game/physics/velocity/VelocityProperties as VelocityPropertiesModule
export VelocityPropertiesModule
import org/allbinary/game/layer/VehicleFrictionProperties as VehicleFrictionPropertiesModule
export VehicleFrictionPropertiesModule

type
    VehicleProperties* = ref object of JObject
        velocityProperties*: VelocityProperties
        vehicleFrictionProperties*: VehicleFrictionProperties

proc newVehicleProperties*(velocityProperties: VelocityProperties, vehicleFrictionProperties: VehicleFrictionProperties): VehicleProperties
proc initVehicleProperties*(this: VehicleProperties, velocityProperties: VelocityProperties, vehicleFrictionProperties: VehicleFrictionProperties)
method getVehicleFrictionProperties*(this: VehicleProperties): VehicleFrictionProperties {.base, discardable.}
method setVehicleFrictionProperties*(this: VehicleProperties, vehicleFrictionProperties: VehicleFrictionProperties) {.base.}
method getVelocityProperties*(this: VehicleProperties): VelocityProperties {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsVehicleProperties(this: VehicleProperties) =
    
    
    discard

proc initVehicleProperties*(this: VehicleProperties, velocityProperties: VelocityProperties, vehicleFrictionProperties: VehicleFrictionProperties) =
        this.initFieldsVehicleProperties()
        this.velocityProperties = velocityProperties
        this.vehicleFrictionProperties = vehicleFrictionProperties

proc newVehicleProperties*(velocityProperties: VelocityProperties, vehicleFrictionProperties: VehicleFrictionProperties): VehicleProperties =
    result = jnewNamed(VehicleProperties(), "org.allbinary.game.layer.VehicleProperties")
    initVehicleProperties(result, velocityProperties, vehicleFrictionProperties)

method getVehicleFrictionProperties*(this: VehicleProperties): VehicleFrictionProperties {.base, discardable.} =
        return this.vehicleFrictionProperties

method setVehicleFrictionProperties*(this: VehicleProperties, vehicleFrictionProperties: VehicleFrictionProperties) {.base.} =
        this.vehicleFrictionProperties = vehicleFrictionProperties

method getVelocityProperties*(this: VehicleProperties): VelocityProperties {.base, discardable.} =
        return this.velocityProperties

