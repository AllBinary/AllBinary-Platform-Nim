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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/SensorAction as SensorActionModule
export SensorActionModule

type
    SensorActionFactory* = ref object of JObject
        ATTACK*: SensorAction
        EVADE*: SensorAction

proc newSensorActionFactory*(): SensorActionFactory
proc initSensorActionFactory*(this: SensorActionFactory)
proc getInstance*(t: typedesc[SensorActionFactory]): SensorActionFactory {.discardable.}


var SensorActionFactory_instanceValue: SensorActionFactory
var SensorActionFactory_instanceSet = false
var SensorActionFactory_instanceFailed = false
proc instance*(t: typedesc[SensorActionFactory]): SensorActionFactory =
    if not SensorActionFactory_instanceSet:
        SensorActionFactory_instanceSet = true
        try:
            SensorActionFactory_instanceValue = newSensorActionFactory()
        except JException:
            SensorActionFactory_instanceFailed = true
            raise
    elif SensorActionFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SensorActionFactory")
    SensorActionFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSensorActionFactory(this: SensorActionFactory) =
    this.ATTACK = newSensorAction("Attack")
    this.EVADE = newSensorAction("Evade")
    discard

proc getInstance*(t: typedesc[SensorActionFactory]): SensorActionFactory {.discardable.} =
        return SensorActionFactory.instance

proc initSensorActionFactory*(this: SensorActionFactory) =
        this.initFieldsSensorActionFactory()
        discard

proc newSensorActionFactory*(): SensorActionFactory =
    result = jnewNamed(SensorActionFactory(), "org.allbinary.game.layer.SensorActionFactory")
    initSensorActionFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckSensorActionFactory() {.used.} =
        discard SensorActionFactory.getInstance()
        discard SensorActionFactory.instance


when defined(jClinits):
    proc jclinitSensorActionFactory*() =
        discard SensorActionFactory.instance


