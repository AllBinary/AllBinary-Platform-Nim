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
import java/lang/Integer as IntegerModule
export IntegerModule

type
    Aggression* = ref object of JObject
        ram*: int32
        projectile*: int32
        drops*: int32

proc newAggression*(ram: int32, projectile: int32, drops: int32): Aggression
proc initAggression*(this: Aggression, ram: int32, projectile: int32, drops: int32)
method getRam*(this: Aggression): int32 {.base, discardable.}
method setRam*(this: Aggression, ram: int32) {.base.}
method getProjectile*(this: Aggression): int32 {.base, discardable.}
method setProjectile*(this: Aggression, projectile: int32) {.base.}
method getDrops*(this: Aggression): int32 {.base, discardable.}
method setDrops*(this: Aggression, drops: int32) {.base.}

import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule


# Java field initializers run after the base initializer
proc initFieldsAggression(this: Aggression) =
    this.ram = SmallIntegerSingletonFactory.getInstance().getAt(0)
    this.projectile = SmallIntegerSingletonFactory.getInstance().getAt(0)
    this.drops = SmallIntegerSingletonFactory.getInstance().getAt(0)
    discard

proc initAggression*(this: Aggression, ram: int32, projectile: int32, drops: int32) =
        this.initFieldsAggression()
        this.setRam(ram)
        this.setProjectile(projectile)
        this.setDrops(drops)

proc newAggression*(ram: int32, projectile: int32, drops: int32): Aggression =
    result = jnewNamed(Aggression(), "org.allbinary.game.layer.Aggression")
    initAggression(result, ram, projectile, drops)

method getRam*(this: Aggression): int32 {.base, discardable.} =
        return this.ram

method setRam*(this: Aggression, ram: int32) {.base.} =
        this.ram = ram

method getProjectile*(this: Aggression): int32 {.base, discardable.} =
        return this.projectile

method setProjectile*(this: Aggression, projectile: int32) {.base.} =
        this.projectile = projectile

method getDrops*(this: Aggression): int32 {.base, discardable.} =
        return this.drops

method setDrops*(this: Aggression, drops: int32) {.base.} =
        this.drops = drops

