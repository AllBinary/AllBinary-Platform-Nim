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
    RepairTechnology* = ref object of RTSInterface
        level*: int32
        maxLevel*: int32

proc newRepairTechnology*(maxLevel: int32): RepairTechnology
proc initRepairTechnology*(this: RepairTechnology, maxLevel: int32)
method isCompleted*(this: RepairTechnology): bool {.discardable.}
method getPercentComplete*(this: RepairTechnology): int32 {.discardable.}
method getLevel*(this: RepairTechnology): int32 {.discardable.}
method getMaxLevel*(this: RepairTechnology): int32 {.discardable.}
method getCost*(this: RepairTechnology): int32 {.discardable.}
method downgrade*(this: RepairTechnology)
method getDowngradeCost*(this: RepairTechnology): int32 {.discardable.}
method isDowngradeable*(this: RepairTechnology): bool {.discardable.}
method getUpgradeCost*(this: RepairTechnology): int32 {.discardable.}
method isUpgradeable*(this: RepairTechnology): bool {.discardable.}
method upgrade*(this: RepairTechnology)
method isSelfUpgradeable*(this: RepairTechnology): bool {.discardable.}

import org/allbinary/game/rts/technology/UnitTechnologySingletonFactory as UnitTechnologySingletonFactoryModule
export UnitTechnologySingletonFactoryModule


# Java field initializers run after the base initializer
proc initFieldsRepairTechnology(this: RepairTechnology) =
    this.level = 0
    
    discard

proc initRepairTechnology*(this: RepairTechnology, maxLevel: int32) =
        this.initFieldsRepairTechnology()
        this.maxLevel = maxLevel

proc newRepairTechnology*(maxLevel: int32): RepairTechnology =
    result = jnewNamed(RepairTechnology(), "org.allbinary.game.rts.technology.RepairTechnology")
    initRepairTechnology(result, maxLevel)

method isCompleted*(this: RepairTechnology): bool {.discardable.} =
        return false

method getPercentComplete*(this: RepairTechnology): int32 {.discardable.} =
        return 0

method getLevel*(this: RepairTechnology): int32 {.discardable.} =
        return this.level

method getMaxLevel*(this: RepairTechnology): int32 {.discardable.} =
        return this.maxLevel

method getCost*(this: RepairTechnology): int32 {.discardable.} =
        return 0

method downgrade*(this: RepairTechnology) =
        discard

method getDowngradeCost*(this: RepairTechnology): int32 {.discardable.} =
        return 0

method isDowngradeable*(this: RepairTechnology): bool {.discardable.} =
        return false

method getUpgradeCost*(this: RepairTechnology): int32 {.discardable.} =
        return (this.getLevel() *% this.getLevel()) *% 1000

method isUpgradeable*(this: RepairTechnology): bool {.discardable.} =
        if this.getLevel() < this.getMaxLevel():
            return true
        else:
            return false

method upgrade*(this: RepairTechnology) =
        this.level = this.level +% 1
        var unitTechnologySingletonFactory: UnitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance()
        unitTechnologySingletonFactory.setRepair(unitTechnologySingletonFactory.getRepair() +% (this.getLevel() *% 10))

method isSelfUpgradeable*(this: RepairTechnology): bool {.discardable.} =
        return false

