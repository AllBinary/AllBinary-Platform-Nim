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
# package org.allbinary.input.motion.gesture.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/motion/gesture/configuration/MotionGestureConfiguration as MotionGestureConfigurationModule
export MotionGestureConfigurationModule

type
    MotionGestureConfigurationFactory* = ref object of JObject

proc newMotionGestureConfigurationFactory*(): MotionGestureConfigurationFactory
proc initMotionGestureConfigurationFactory*(this: MotionGestureConfigurationFactory)
proc getInstance*(t: typedesc[MotionGestureConfigurationFactory]): MotionGestureConfiguration {.discardable.}


var MotionGestureConfigurationFactory_configValue: MotionGestureConfiguration
var MotionGestureConfigurationFactory_configSet = false
var MotionGestureConfigurationFactory_configFailed = false
proc config*(t: typedesc[MotionGestureConfigurationFactory]): MotionGestureConfiguration =
    if not MotionGestureConfigurationFactory_configSet:
        MotionGestureConfigurationFactory_configSet = true
        try:
            MotionGestureConfigurationFactory_configValue = newMotionGestureConfiguration()
        except JException:
            MotionGestureConfigurationFactory_configFailed = true
            raise
    elif MotionGestureConfigurationFactory_configFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MotionGestureConfigurationFactory")
    MotionGestureConfigurationFactory_configValue
proc `config=`*(t: typedesc[MotionGestureConfigurationFactory], value: MotionGestureConfiguration) =
    MotionGestureConfigurationFactory_configSet = true
    MotionGestureConfigurationFactory_configValue = value


proc initMotionGestureConfigurationFactory*(this: MotionGestureConfigurationFactory) =
        discard
        discard

proc newMotionGestureConfigurationFactory*(): MotionGestureConfigurationFactory =
    result = jnewNamed(MotionGestureConfigurationFactory(), "org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory")
    initMotionGestureConfigurationFactory(result)

proc getInstance*(t: typedesc[MotionGestureConfigurationFactory]): MotionGestureConfiguration {.discardable.} =
        return MotionGestureConfigurationFactory.config

when defined(jStaticCheck):
    proc jStaticCheckMotionGestureConfigurationFactory() {.used.} =
        discard MotionGestureConfigurationFactory.getInstance()
        discard MotionGestureConfigurationFactory.config


when defined(jClinits):
    proc jclinitMotionGestureConfigurationFactory*() =
        discard MotionGestureConfigurationFactory.config


