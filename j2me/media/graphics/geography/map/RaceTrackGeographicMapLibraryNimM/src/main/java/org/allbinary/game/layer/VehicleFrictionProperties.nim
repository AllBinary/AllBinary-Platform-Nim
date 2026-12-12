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
import org/allbinary/game/physics/FrictionProperties as FrictionPropertiesModule
export FrictionPropertiesModule

type
    VehicleFrictionProperties* = ref object of FrictionProperties
        TIRE_FRICTION_NOMINATOR*: int32
        BRAKE_FRICTION_NOMINATOR*: int32
        AIR_FRICTION_NOMINATOR*: int32
        CRASH_FRICTION_NOMINATOR*: int32

proc newVehicleFrictionProperties*(tireFriction: int32, brakeFriction: int32, airFriction: int32, crashFriction: int32): VehicleFrictionProperties
proc initVehicleFrictionProperties*(this: VehicleFrictionProperties, tireFriction: int32, brakeFriction: int32, airFriction: int32, crashFriction: int32)
method getTireFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.}
method getBrakeFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.}
method getAirFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.}
method getCrashFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.}

import org/allbinary/game/physics/friction/FrictionData as FrictionDataModule
export FrictionDataModule


# Java field initializers run after the base initializer
proc initFieldsVehicleFrictionProperties(this: VehicleFrictionProperties) =
    
    
    
    
    discard

proc initVehicleFrictionProperties*(this: VehicleFrictionProperties, tireFriction: int32, brakeFriction: int32, airFriction: int32, crashFriction: int32) =
        initFrictionProperties(this)
        this.initFieldsVehicleFrictionProperties()
        this.TIRE_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% tireFriction
        this.BRAKE_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% brakeFriction
        this.AIR_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% airFriction
        this.CRASH_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% crashFriction

proc newVehicleFrictionProperties*(tireFriction: int32, brakeFriction: int32, airFriction: int32, crashFriction: int32): VehicleFrictionProperties =
    result = jnewNamed(VehicleFrictionProperties(), "org.allbinary.game.layer.VehicleFrictionProperties")
    initVehicleFrictionProperties(result, tireFriction, brakeFriction, airFriction, crashFriction)

method getTireFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.} =
        return this.TIRE_FRICTION_NOMINATOR

method getBrakeFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.} =
        return this.BRAKE_FRICTION_NOMINATOR

method getAirFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.} =
        return this.AIR_FRICTION_NOMINATOR

method getCrashFrictionNominator*(this: VehicleFrictionProperties): int32 {.base, discardable.} =
        return this.CRASH_FRICTION_NOMINATOR

when declared(newVehicleFrictionPropertiesHook4):
    newVehicleFrictionPropertiesHook4 = proc (tireFriction: int32, brakeFriction: int32, airFriction: int32, crashFriction: int32): FrictionProperties = newVehicleFrictionProperties(tireFriction, brakeFriction, airFriction, crashFriction)

