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
    ReloadTechnology* = ref object of RTSInterface
        level*: int32
        maxLevel*: int32

proc newReloadTechnology*(maxLevel: int32): ReloadTechnology
proc initReloadTechnology*(this: ReloadTechnology, maxLevel: int32)
method isCompleted*(this: ReloadTechnology): bool {.discardable.}
method getPercentComplete*(this: ReloadTechnology): int32 {.discardable.}
method getLevel*(this: ReloadTechnology): int32 {.discardable.}
method getMaxLevel*(this: ReloadTechnology): int32 {.discardable.}
method getCost*(this: ReloadTechnology): int32 {.discardable.}
method downgrade*(this: ReloadTechnology)
method getDowngradeCost*(this: ReloadTechnology): int32 {.discardable.}
method isDowngradeable*(this: ReloadTechnology): bool {.discardable.}
method getUpgradeCost*(this: ReloadTechnology): int32 {.discardable.}
method isUpgradeable*(this: ReloadTechnology): bool {.discardable.}
method upgrade*(this: ReloadTechnology)
method isSelfUpgradeable*(this: ReloadTechnology): bool {.discardable.}

import org/allbinary/game/rts/technology/UnitTechnologySingletonFactory as UnitTechnologySingletonFactoryModule
export UnitTechnologySingletonFactoryModule


# Java field initializers run after the base initializer
proc initFieldsReloadTechnology(this: ReloadTechnology) =
    this.level = 0
    
    discard

proc initReloadTechnology*(this: ReloadTechnology, maxLevel: int32) =
        this.initFieldsReloadTechnology()
        this.maxLevel = maxLevel

proc newReloadTechnology*(maxLevel: int32): ReloadTechnology =
    result = jnewNamed(ReloadTechnology(), "org.allbinary.game.rts.technology.ReloadTechnology")
    initReloadTechnology(result, maxLevel)

method isCompleted*(this: ReloadTechnology): bool {.discardable.} =
        return false

method getPercentComplete*(this: ReloadTechnology): int32 {.discardable.} =
        return 0

method getLevel*(this: ReloadTechnology): int32 {.discardable.} =
        return this.level

method getMaxLevel*(this: ReloadTechnology): int32 {.discardable.} =
        return this.maxLevel

method getCost*(this: ReloadTechnology): int32 {.discardable.} =
        return 0

method downgrade*(this: ReloadTechnology) =
        discard

method getDowngradeCost*(this: ReloadTechnology): int32 {.discardable.} =
        return 0

method isDowngradeable*(this: ReloadTechnology): bool {.discardable.} =
        return false

method getUpgradeCost*(this: ReloadTechnology): int32 {.discardable.} =
        return (this.getLevel() *% this.getLevel()) *% 1000

method isUpgradeable*(this: ReloadTechnology): bool {.discardable.} =
        if this.getLevel() < this.getMaxLevel():
            return true
        else:
            return false

method upgrade*(this: ReloadTechnology) =
        this.level = this.level +% 1
        var unitTechnologySingletonFactory: UnitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
        unitTechnologySingletonFactory.setReload(unitTechnologySingletonFactory.getReload() +% (this.getLevel() *% 10))

method isSelfUpgradeable*(this: ReloadTechnology): bool {.discardable.} =
        return false

