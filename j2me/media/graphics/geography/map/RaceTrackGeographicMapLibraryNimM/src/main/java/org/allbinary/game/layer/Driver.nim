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
import org/allbinary/game/layer/Aggression as AggressionModule
export AggressionModule

type
    Driver* = ref object of JObject
        turnSpeed*: int32
        trackPathSelectionSkill*: int32
        aggression*: Aggression

proc newDriver*(turnSpeed: int32, trackPathSelectionSkill: int32, aggression: Aggression): Driver
proc initDriver*(this: Driver, turnSpeed: int32, trackPathSelectionSkill: int32, aggression: Aggression)
method getTurnSpeed*(this: Driver): int32 {.base, discardable.}
method setTurnSpeed*(this: Driver, turnSpeed: int32) {.base.}
method getTrackPathSelectionSkill*(this: Driver): int32 {.base, discardable.}
method setTrackPathSelectionSkill*(this: Driver, trackPathSelectionSkill: int32) {.base.}
method getAggression*(this: Driver): Aggression {.base, discardable.}
method setAggression*(this: Driver, aggression: Aggression) {.base.}

import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule

var Driver_NULL_DRIVERValue: Driver
var Driver_NULL_DRIVERSet = false
var Driver_NULL_DRIVERFailed = false
proc NULL_DRIVER*(t: typedesc[Driver]): Driver =
    if not Driver_NULL_DRIVERSet:
        Driver_NULL_DRIVERSet = true
        try:
            Driver_NULL_DRIVERValue = newDriver(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), newAggression(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0)))
        except JException:
            Driver_NULL_DRIVERFailed = true
            raise
    elif Driver_NULL_DRIVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Driver")
    Driver_NULL_DRIVERValue


# Java field initializers run after the base initializer
proc initFieldsDriver(this: Driver) =
    this.turnSpeed = SmallIntegerSingletonFactory.getInstance().getAt(0)
    this.trackPathSelectionSkill = SmallIntegerSingletonFactory.getInstance().getAt(0)
    
    discard

proc initDriver*(this: Driver, turnSpeed: int32, trackPathSelectionSkill: int32, aggression: Aggression) =
        this.initFieldsDriver()
        this.setTurnSpeed(turnSpeed)
        this.setTrackPathSelectionSkill(trackPathSelectionSkill)
        this.aggression = aggression

proc newDriver*(turnSpeed: int32, trackPathSelectionSkill: int32, aggression: Aggression): Driver =
    result = jnewNamed(Driver(), "org.allbinary.game.layer.Driver")
    initDriver(result, turnSpeed, trackPathSelectionSkill, aggression)

method getTurnSpeed*(this: Driver): int32 {.base, discardable.} =
        return this.turnSpeed

method setTurnSpeed*(this: Driver, turnSpeed: int32) {.base.} =
        this.turnSpeed = turnSpeed

method getTrackPathSelectionSkill*(this: Driver): int32 {.base, discardable.} =
        return this.trackPathSelectionSkill

method setTrackPathSelectionSkill*(this: Driver, trackPathSelectionSkill: int32) {.base.} =
        this.trackPathSelectionSkill = trackPathSelectionSkill

method getAggression*(this: Driver): Aggression {.base, discardable.} =
        return this.aggression

method setAggression*(this: Driver, aggression: Aggression) {.base.} =
        this.aggression = aggression

when defined(jStaticCheck):
    proc jStaticCheckDriver() {.used.} =
        discard Driver.NULL_DRIVER


when defined(jClinits):
    proc jclinitDriver*() =
        discard Driver.NULL_DRIVER


