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
# package org.allbinary.game.rts.technology

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/RTSInterface as RTSInterfaceModule
export RTSInterfaceModule

type
    HealthTechnology* = ref object of RTSInterface
        level*: int32
        maxLevel*: int32

proc newHealthTechnology*(maxLevel: int32): HealthTechnology
proc initHealthTechnology*(this: HealthTechnology, maxLevel: int32)
method isCompleted*(this: HealthTechnology): bool {.discardable.}
method getPercentComplete*(this: HealthTechnology): int32 {.discardable.}
method getLevel*(this: HealthTechnology): int32 {.discardable.}
method getMaxLevel*(this: HealthTechnology): int32 {.discardable.}
method getCost*(this: HealthTechnology): int32 {.discardable.}
method downgrade*(this: HealthTechnology)
method getDowngradeCost*(this: HealthTechnology): int32 {.discardable.}
method isDowngradeable*(this: HealthTechnology): bool {.discardable.}
method getUpgradeCost*(this: HealthTechnology): int32 {.discardable.}
method isUpgradeable*(this: HealthTechnology): bool {.discardable.}
method upgrade*(this: HealthTechnology)
method isSelfUpgradeable*(this: HealthTechnology): bool {.discardable.}

import org/allbinary/game/rts/technology/UnitTechnologySingletonFactory as UnitTechnologySingletonFactoryModule
export UnitTechnologySingletonFactoryModule


# Java field initializers run after the base initializer
proc initFieldsHealthTechnology(this: HealthTechnology) =
    this.level = 0
    
    discard

proc initHealthTechnology*(this: HealthTechnology, maxLevel: int32) =
        this.initFieldsHealthTechnology()
        this.maxLevel = maxLevel

proc newHealthTechnology*(maxLevel: int32): HealthTechnology =
    result = jnewNamed(HealthTechnology(), "org.allbinary.game.rts.technology.HealthTechnology")
    initHealthTechnology(result, maxLevel)

method isCompleted*(this: HealthTechnology): bool {.discardable.} =
        return false

method getPercentComplete*(this: HealthTechnology): int32 {.discardable.} =
        return 0

method getLevel*(this: HealthTechnology): int32 {.discardable.} =
        return this.level

method getMaxLevel*(this: HealthTechnology): int32 {.discardable.} =
        return this.maxLevel

method getCost*(this: HealthTechnology): int32 {.discardable.} =
        return 0

method downgrade*(this: HealthTechnology) =
        discard

method getDowngradeCost*(this: HealthTechnology): int32 {.discardable.} =
        return 0

method isDowngradeable*(this: HealthTechnology): bool {.discardable.} =
        return false

method getUpgradeCost*(this: HealthTechnology): int32 {.discardable.} =
        return (this.getLevel() *% this.getLevel()) *% 1000

method isUpgradeable*(this: HealthTechnology): bool {.discardable.} =
        if this.getLevel() < this.getMaxLevel():
            return true
        else:
            return false

method upgrade*(this: HealthTechnology) =
        this.level = this.level +% 1
        var unitTechnologySingletonFactory: UnitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
        unitTechnologySingletonFactory.setHealth(unitTechnologySingletonFactory.getHealth() +% (this.getLevel() *% 100))

method isSelfUpgradeable*(this: HealthTechnology): bool {.discardable.} =
        return false

