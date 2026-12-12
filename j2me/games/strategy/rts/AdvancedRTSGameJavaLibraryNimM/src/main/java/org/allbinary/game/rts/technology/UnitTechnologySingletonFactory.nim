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

type
    UnitTechnologySingletonFactory* = ref object of JObject
        damage*: int32
        health*: int32
        reload*: int32
        repair*: int32
        speed*: int32

proc newUnitTechnologySingletonFactory*(): UnitTechnologySingletonFactory
proc initUnitTechnologySingletonFactory*(this: UnitTechnologySingletonFactory)
proc getInstance*(t: typedesc[UnitTechnologySingletonFactory]): UnitTechnologySingletonFactory {.discardable.}
method init*(this: UnitTechnologySingletonFactory) {.base.}
method getDamage*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.}
method setDamage*(this: UnitTechnologySingletonFactory, damage: int32) {.base.}
method getHealth*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.}
method setHealth*(this: UnitTechnologySingletonFactory, health: int32) {.base.}
method getReload*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.}
method setReload*(this: UnitTechnologySingletonFactory, reload: int32) {.base.}
method getRepair*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.}
method setRepair*(this: UnitTechnologySingletonFactory, repair: int32) {.base.}
method getSpeed*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.}
method setSpeed*(this: UnitTechnologySingletonFactory, speed: int32) {.base.}


var UnitTechnologySingletonFactory_instanceValue: UnitTechnologySingletonFactory
var UnitTechnologySingletonFactory_instanceSet = false
var UnitTechnologySingletonFactory_instanceFailed = false
proc instance*(t: typedesc[UnitTechnologySingletonFactory]): UnitTechnologySingletonFactory =
    if not UnitTechnologySingletonFactory_instanceSet:
        UnitTechnologySingletonFactory_instanceSet = true
        try:
            UnitTechnologySingletonFactory_instanceValue = newUnitTechnologySingletonFactory()
        except JException:
            UnitTechnologySingletonFactory_instanceFailed = true
            raise
    elif UnitTechnologySingletonFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitTechnologySingletonFactory")
    UnitTechnologySingletonFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsUnitTechnologySingletonFactory(this: UnitTechnologySingletonFactory) =
    this.damage = 0
    this.health = 0
    this.reload = 0
    this.repair = 0
    this.speed = 0
    discard

proc getInstance*(t: typedesc[UnitTechnologySingletonFactory]): UnitTechnologySingletonFactory {.discardable.} =
        return UnitTechnologySingletonFactory.instance

proc initUnitTechnologySingletonFactory*(this: UnitTechnologySingletonFactory) =
        this.initFieldsUnitTechnologySingletonFactory()
        discard

proc newUnitTechnologySingletonFactory*(): UnitTechnologySingletonFactory =
    result = jnewNamed(UnitTechnologySingletonFactory(), "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory")
    initUnitTechnologySingletonFactory(result)

method init*(this: UnitTechnologySingletonFactory) {.base.} =
        this.setDamage(0)
        this.setHealth(0)
        this.setReload(0)
        this.setRepair(0)
        this.setSpeed(0)

method getDamage*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.} =
        return this.damage

method setDamage*(this: UnitTechnologySingletonFactory, damage: int32) {.base.} =
        this.damage = damage

method getHealth*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.} =
        return this.health

method setHealth*(this: UnitTechnologySingletonFactory, health: int32) {.base.} =
        this.health = health

method getReload*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.} =
        return this.reload

method setReload*(this: UnitTechnologySingletonFactory, reload: int32) {.base.} =
        this.reload = reload

method getRepair*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.} =
        return this.repair

method setRepair*(this: UnitTechnologySingletonFactory, repair: int32) {.base.} =
        this.repair = repair

method getSpeed*(this: UnitTechnologySingletonFactory): int32 {.base, discardable.} =
        return this.speed

method setSpeed*(this: UnitTechnologySingletonFactory, speed: int32) {.base.} =
        this.speed = speed

when defined(jStaticCheck):
    proc jStaticCheckUnitTechnologySingletonFactory() {.used.} =
        discard UnitTechnologySingletonFactory.getInstance()
        discard UnitTechnologySingletonFactory.instance


when defined(jClinits):
    proc jclinitUnitTechnologySingletonFactory*() =
        discard UnitTechnologySingletonFactory.instance


