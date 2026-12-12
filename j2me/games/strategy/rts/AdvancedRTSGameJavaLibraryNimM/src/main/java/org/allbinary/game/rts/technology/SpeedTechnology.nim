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
    SpeedTechnology* = ref object of RTSInterface
        level*: int32
        maxLevel*: int32

proc newSpeedTechnology*(maxLevel: int32): SpeedTechnology
proc initSpeedTechnology*(this: SpeedTechnology, maxLevel: int32)
method isCompleted*(this: SpeedTechnology): bool {.discardable.}
method getPercentComplete*(this: SpeedTechnology): int32 {.discardable.}
method getLevel*(this: SpeedTechnology): int32 {.discardable.}
method getMaxLevel*(this: SpeedTechnology): int32 {.discardable.}
method getCost*(this: SpeedTechnology): int32 {.discardable.}
method downgrade*(this: SpeedTechnology)
method getDowngradeCost*(this: SpeedTechnology): int32 {.discardable.}
method isDowngradeable*(this: SpeedTechnology): bool {.discardable.}
method getUpgradeCost*(this: SpeedTechnology): int32 {.discardable.}
method isUpgradeable*(this: SpeedTechnology): bool {.discardable.}
method upgrade*(this: SpeedTechnology)
method isSelfUpgradeable*(this: SpeedTechnology): bool {.discardable.}

import org/allbinary/game/rts/technology/UnitTechnologySingletonFactory as UnitTechnologySingletonFactoryModule
export UnitTechnologySingletonFactoryModule


# Java field initializers run after the base initializer
proc initFieldsSpeedTechnology(this: SpeedTechnology) =
    this.level = 0
    
    discard

proc initSpeedTechnology*(this: SpeedTechnology, maxLevel: int32) =
        this.initFieldsSpeedTechnology()
        this.maxLevel = maxLevel

proc newSpeedTechnology*(maxLevel: int32): SpeedTechnology =
    result = jnewNamed(SpeedTechnology(), "org.allbinary.game.rts.technology.SpeedTechnology")
    initSpeedTechnology(result, maxLevel)

method isCompleted*(this: SpeedTechnology): bool {.discardable.} =
        return false

method getPercentComplete*(this: SpeedTechnology): int32 {.discardable.} =
        return 0

method getLevel*(this: SpeedTechnology): int32 {.discardable.} =
        return this.level

method getMaxLevel*(this: SpeedTechnology): int32 {.discardable.} =
        return this.maxLevel

method getCost*(this: SpeedTechnology): int32 {.discardable.} =
        return 0

method downgrade*(this: SpeedTechnology) =
        discard

method getDowngradeCost*(this: SpeedTechnology): int32 {.discardable.} =
        return 0

method isDowngradeable*(this: SpeedTechnology): bool {.discardable.} =
        return false

method getUpgradeCost*(this: SpeedTechnology): int32 {.discardable.} =
        return (this.getLevel() *% this.getLevel()) *% 1000

method isUpgradeable*(this: SpeedTechnology): bool {.discardable.} =
        if this.getLevel() < this.getMaxLevel():
            return true
        else:
            return false

method upgrade*(this: SpeedTechnology) =
        this.level = this.level +% 1
        var unitTechnologySingletonFactory: UnitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
        unitTechnologySingletonFactory.setSpeed(unitTechnologySingletonFactory.getSpeed() +% (this.getLevel() *% 100))

method isSelfUpgradeable*(this: SpeedTechnology): bool {.discardable.} =
        return false

