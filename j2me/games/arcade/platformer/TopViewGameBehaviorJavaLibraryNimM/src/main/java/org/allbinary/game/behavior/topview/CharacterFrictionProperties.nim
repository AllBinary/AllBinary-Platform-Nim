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
# package org.allbinary.game.behavior.topview

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/physics/FrictionProperties as FrictionPropertiesModule
export FrictionPropertiesModule

type
    CharacterFrictionProperties* = ref object of FrictionProperties
        WATER_FRICTION_NOMINATOR*: int32
        AIR_FRICTION_NOMINATOR*: int32
        COLLISION_FRICTION_NOMINATOR*: int32

proc newCharacterFrictionProperties*(airFriction: int32, waterFriction: int32, collisionFriction: int32): CharacterFrictionProperties
proc initCharacterFrictionProperties*(this: CharacterFrictionProperties, airFriction: int32, waterFriction: int32, collisionFriction: int32)
method getWATER_FRICTION_NOMINATOR*(this: CharacterFrictionProperties): int32 {.base, discardable.}
method getAIR_FRICTION_NOMINATOR*(this: CharacterFrictionProperties): int32 {.base, discardable.}
method getCOLLISION_FRICTION_NOMINATOR*(this: CharacterFrictionProperties): int32 {.base, discardable.}

import org/allbinary/game/physics/friction/FrictionData as FrictionDataModule
export FrictionDataModule


# Java field initializers run after the base initializer
proc initFieldsCharacterFrictionProperties(this: CharacterFrictionProperties) =
    
    
    
    discard

proc initCharacterFrictionProperties*(this: CharacterFrictionProperties, airFriction: int32, waterFriction: int32, collisionFriction: int32) =
        initFrictionProperties(this)
        this.initFieldsCharacterFrictionProperties()
        this.AIR_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% airFriction
        this.COLLISION_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% collisionFriction
        this.WATER_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% waterFriction

proc newCharacterFrictionProperties*(airFriction: int32, waterFriction: int32, collisionFriction: int32): CharacterFrictionProperties =
    result = jnewNamed(CharacterFrictionProperties(), "org.allbinary.game.behavior.topview.CharacterFrictionProperties")
    initCharacterFrictionProperties(result, airFriction, waterFriction, collisionFriction)

method getWATER_FRICTION_NOMINATOR*(this: CharacterFrictionProperties): int32 {.base, discardable.} =
        return this.WATER_FRICTION_NOMINATOR

method getAIR_FRICTION_NOMINATOR*(this: CharacterFrictionProperties): int32 {.base, discardable.} =
        return this.AIR_FRICTION_NOMINATOR

method getCOLLISION_FRICTION_NOMINATOR*(this: CharacterFrictionProperties): int32 {.base, discardable.} =
        return this.COLLISION_FRICTION_NOMINATOR

when declared(newCharacterFrictionPropertiesHook3):
    newCharacterFrictionPropertiesHook3 = proc (airFriction: int32, waterFriction: int32, collisionFriction: int32): FrictionProperties = newCharacterFrictionProperties(airFriction, waterFriction, collisionFriction)

