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
    DamageTechnology* = ref object of RTSInterface
        level*: int32
        maxLevel*: int32

proc newDamageTechnology*(maxLevel: int32): DamageTechnology
proc initDamageTechnology*(this: DamageTechnology, maxLevel: int32)
method isCompleted*(this: DamageTechnology): bool {.discardable.}
method getPercentComplete*(this: DamageTechnology): int32 {.discardable.}
method getLevel*(this: DamageTechnology): int32 {.discardable.}
method getMaxLevel*(this: DamageTechnology): int32 {.discardable.}
method getCost*(this: DamageTechnology): int32 {.discardable.}
method downgrade*(this: DamageTechnology)
method getDowngradeCost*(this: DamageTechnology): int32 {.discardable.}
method isDowngradeable*(this: DamageTechnology): bool {.discardable.}
method getUpgradeCost*(this: DamageTechnology): int32 {.discardable.}
method isUpgradeable*(this: DamageTechnology): bool {.discardable.}
method upgrade*(this: DamageTechnology)
method isSelfUpgradeable*(this: DamageTechnology): bool {.discardable.}

import org/allbinary/game/rts/technology/UnitTechnologySingletonFactory as UnitTechnologySingletonFactoryModule
export UnitTechnologySingletonFactoryModule


# Java field initializers run after the base initializer
proc initFieldsDamageTechnology(this: DamageTechnology) =
    this.level = 0
    
    discard

proc initDamageTechnology*(this: DamageTechnology, maxLevel: int32) =
        this.initFieldsDamageTechnology()
        this.maxLevel = maxLevel

proc newDamageTechnology*(maxLevel: int32): DamageTechnology =
    result = jnewNamed(DamageTechnology(), "org.allbinary.game.rts.technology.DamageTechnology")
    initDamageTechnology(result, maxLevel)

method isCompleted*(this: DamageTechnology): bool {.discardable.} =
        return false

method getPercentComplete*(this: DamageTechnology): int32 {.discardable.} =
        return 0

method getLevel*(this: DamageTechnology): int32 {.discardable.} =
        return this.level

method getMaxLevel*(this: DamageTechnology): int32 {.discardable.} =
        return this.maxLevel

method getCost*(this: DamageTechnology): int32 {.discardable.} =
        return 0

method downgrade*(this: DamageTechnology) =
        discard

method getDowngradeCost*(this: DamageTechnology): int32 {.discardable.} =
        return 0

method isDowngradeable*(this: DamageTechnology): bool {.discardable.} =
        return false

method getUpgradeCost*(this: DamageTechnology): int32 {.discardable.} =
        return (this.getLevel() *% this.getLevel()) *% 1000

method isUpgradeable*(this: DamageTechnology): bool {.discardable.} =
        if this.getLevel() < this.getMaxLevel():
            return true
        else:
            return false

method upgrade*(this: DamageTechnology) =
        this.level = this.level +% 1
        var unitTechnologySingletonFactory: UnitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
        unitTechnologySingletonFactory.setDamage(unitTechnologySingletonFactory.getDamage() +% (this.getLevel() *% 100))

method isSelfUpgradeable*(this: DamageTechnology): bool {.discardable.} =
        return false

