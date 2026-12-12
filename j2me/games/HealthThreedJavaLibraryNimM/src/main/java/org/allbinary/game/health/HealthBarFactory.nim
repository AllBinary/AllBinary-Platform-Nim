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
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/game/health/HealthBar as HealthBarModule
export HealthBarModule
import org/allbinary/game/health/Health as HealthModule
export HealthModule

type
    HealthBarFactory* = ref object of JObject

proc newHealthBarFactory*(): HealthBarFactory
method getInstance*(this: HealthBarFactory, layerInterface: AllBinaryLayer, healthInterface: Health, location: int32, direction: int32): HealthBar {.base, discardable.}

import org/allbinary/graphics/opengles/OpenGLFeatureUtil as OpenGLFeatureUtilModule
export OpenGLFeatureUtilModule
import org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory as FeaturedAnimationInterfaceFactoryInterfaceFactoryModule
export FeaturedAnimationInterfaceFactoryInterfaceFactoryModule
import org/allbinary/game/health/HealthBarTwodAnimation as HealthBarTwodAnimationModule
export HealthBarTwodAnimationModule
import org/allbinary/game/health/HealthBarAnimationInterfaceFactory as HealthBarAnimationInterfaceFactoryModule
export HealthBarAnimationInterfaceFactoryModule


proc initHealthBarFactory*(this: HealthBarFactory) =
    discard

proc newHealthBarFactory*(): HealthBarFactory =
    result = jnewNamed(HealthBarFactory(), "org.allbinary.game.health.HealthBarFactory")
    initHealthBarFactory(result)

method getInstance*(this: HealthBarFactory, layerInterface: AllBinaryLayer, healthInterface: Health, location: int32, direction: int32): HealthBar {.base, discardable.} =
        if OpenGLFeatureUtil.getInstance().isAnyThreed():
            var featuredAnimationInterfaceFactoryInterfaceFactory: FeaturedAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
            var healthBarAnimationInterfaceFactory: HealthBarAnimationInterfaceFactory = HealthBarAnimationInterfaceFactory(JObject(featuredAnimationInterfaceFactoryInterfaceFactory.get(Health.NAME)))
            return newHealthBar(layerInterface, healthInterface, healthBarAnimationInterfaceFactory.getInstanceByLocation(layerInterface, location), direction)
        else:
            return newHealthBar(layerInterface, healthInterface, newHealthBarTwodAnimation(layerInterface, location), direction)

