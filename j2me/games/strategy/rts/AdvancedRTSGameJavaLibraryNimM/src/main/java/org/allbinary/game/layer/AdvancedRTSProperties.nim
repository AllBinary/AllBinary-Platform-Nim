#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/animation/transition/shake/ShakeAnimationListener as ShakeAnimationListenerModule
export ShakeAnimationListenerModule
import org/allbinary/game/tick/TickableInterface as TickableInterfaceModule
export TickableInterfaceModule
import org/allbinary/media/AllBinaryVibrationME as AllBinaryVibrationMEModule
export AllBinaryVibrationMEModule

type
    AdvancedRTSProperties* = ref object of JObject
        shakeListener*: ShakeAnimationListener
        vibration*: AllBinaryVibrationME
        duration*: int32
        waypointBehaviorBase*: TickableInterface

proc newAdvancedRTSProperties*(shakeListener: ShakeAnimationListener, vibration: AllBinaryVibrationME, duration: int32, waypointBehaviorBase: TickableInterface): AdvancedRTSProperties
proc initAdvancedRTSProperties*(this: AdvancedRTSProperties, shakeListener: ShakeAnimationListener, vibration: AllBinaryVibrationME, duration: int32, waypointBehaviorBase: TickableInterface)
proc createPropertiesSimulated*(t: typedesc[AdvancedRTSProperties]): AdvancedRTSProperties {.discardable.}
proc createProperties*(t: typedesc[AdvancedRTSProperties]): AdvancedRTSProperties {.discardable.}

import org/allbinary/animation/transition/shake/NoShakeAnimationListener as NoShakeAnimationListenerModule
export NoShakeAnimationListenerModule
import org/allbinary/animation/transition/shake/ShakeAnimationListenerFactory as ShakeAnimationListenerFactoryModule
export ShakeAnimationListenerFactoryModule
import org/allbinary/game/configuration/GameConfigurationCentral as GameConfigurationCentralModule
export GameConfigurationCentralModule
import org/allbinary/media/AllBinaryNoVibration as AllBinaryNoVibrationModule
export AllBinaryNoVibrationModule
import org/allbinary/media/AllBinaryVibration as AllBinaryVibrationModule
export AllBinaryVibrationModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule


# Java field initializers run after the base initializer
proc initFieldsAdvancedRTSProperties(this: AdvancedRTSProperties) =
    
    
    
    
    discard

proc createPropertiesSimulated*(t: typedesc[AdvancedRTSProperties]): AdvancedRTSProperties {.discardable.} =
        return newAdvancedRTSProperties(NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENERStatic, AllBinaryNoVibration.NO_VIBRATION, 0, newWaypointBehaviorBase())

proc createProperties*(t: typedesc[AdvancedRTSProperties]): AdvancedRTSProperties {.discardable.} =
        return newAdvancedRTSProperties(ShakeAnimationListenerFactory.getInstance(), AllBinaryVibration.getInstance(), GameConfigurationCentral.getInstance().VIBRATION.getValue().intValue() *% 100, newWaypointBehaviorBase())

proc initAdvancedRTSProperties*(this: AdvancedRTSProperties, shakeListener: ShakeAnimationListener, vibration: AllBinaryVibrationME, duration: int32, waypointBehaviorBase: TickableInterface) =
        this.initFieldsAdvancedRTSProperties()
        this.shakeListener = shakeListener
        this.vibration = vibration
        this.duration = duration
        this.waypointBehaviorBase = waypointBehaviorBase

proc newAdvancedRTSProperties*(shakeListener: ShakeAnimationListener, vibration: AllBinaryVibrationME, duration: int32, waypointBehaviorBase: TickableInterface): AdvancedRTSProperties =
    result = jnewNamed(AdvancedRTSProperties(), "org.allbinary.game.layer.AdvancedRTSProperties")
    initAdvancedRTSProperties(result, shakeListener, vibration, duration, waypointBehaviorBase)

when defined(jStaticCheck):
    proc jStaticCheckAdvancedRTSProperties() {.used.} =
        discard AdvancedRTSProperties.createPropertiesSimulated()
        discard AdvancedRTSProperties.createProperties()


