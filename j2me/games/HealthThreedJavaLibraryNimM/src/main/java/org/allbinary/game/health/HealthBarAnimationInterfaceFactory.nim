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
# package org.allbinary.game.health

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/ScaleProperties as ScalePropertiesModule
export ScalePropertiesModule
import org/allbinary/game/health/HealthBarAnimation as HealthBarAnimationModule
export HealthBarAnimationModule

type
    HealthBarAnimationInterfaceFactory* = ref object of AnimationInterfaceFactoryInterface

converter jAsProceduralAnimationInterfaceFactoryInterface*(value: HealthBarAnimationInterfaceFactory): ProceduralAnimationInterfaceFactoryInterface = cast[ProceduralAnimationInterfaceFactoryInterface](value)
proc newHealthBarAnimationInterfaceFactory*(): HealthBarAnimationInterfaceFactory
proc initHealthBarAnimationInterfaceFactory*(this: HealthBarAnimationInterfaceFactory)
method getInstanceByLocation*(this: HealthBarAnimationInterfaceFactory, layerInterface: AllBinaryLayer, location: int32): HealthBarAnimation {.base, discardable.}
method getInstance*(this: HealthBarAnimationInterfaceFactory, instanceId: int32): Animation {.discardable.}
method getInstanceAnimation*(this: HealthBarAnimationInterfaceFactory, animationInterface: Animation): Animation {.discardable.}
method setInitialScale*(this: HealthBarAnimationInterfaceFactory, scaleProperties: ScaleProperties)

import org/allbinary/game/health/HealthBarThreedAnimation as HealthBarThreedAnimationModule
export HealthBarThreedAnimationModule


proc initHealthBarAnimationInterfaceFactory*(this: HealthBarAnimationInterfaceFactory) =
        discard
        discard

proc newHealthBarAnimationInterfaceFactory*(): HealthBarAnimationInterfaceFactory =
    result = jnewNamed(HealthBarAnimationInterfaceFactory(), "org.allbinary.game.health.HealthBarAnimationInterfaceFactory")
    initHealthBarAnimationInterfaceFactory(result)

method getInstanceByLocation*(this: HealthBarAnimationInterfaceFactory, layerInterface: AllBinaryLayer, location: int32): HealthBarAnimation {.base, discardable.} =
        return newHealthBarThreedAnimation(layerInterface, location)

method getInstance*(this: HealthBarAnimationInterfaceFactory, instanceId: int32): Animation {.discardable.} =
        return nil

method getInstanceAnimation*(this: HealthBarAnimationInterfaceFactory, animationInterface: Animation): Animation {.discardable.} =
        return nil

method setInitialScale*(this: HealthBarAnimationInterfaceFactory, scaleProperties: ScaleProperties) =
        discard

