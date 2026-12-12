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
# package org.allbinary.game.layer.unit

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/resources/BasicGameResources as BasicGameResourcesModule
export BasicGameResourcesModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

type
    DecalAnimationInterfaceFactory* = ref object of JObject

proc newDecalAnimationInterfaceFactory*(): DecalAnimationInterfaceFactory
proc getInstance*(t: typedesc[DecalAnimationInterfaceFactory]): DecalAnimationInterfaceFactory {.discardable.}
method getAnimationFactory*(this: DecalAnimationInterfaceFactory, basicGameResources: BasicGameResources, basicColor: BasicColor): AnimationInterfaceFactoryInterface {.base, discardable.}

import org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory as FeaturedAnimationInterfaceFactoryInterfaceFactoryModule
export FeaturedAnimationInterfaceFactoryInterfaceFactoryModule
import org/allbinary/animation/NullRotationAnimationFactory as NullRotationAnimationFactoryModule
export NullRotationAnimationFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule

var DecalAnimationInterfaceFactory_instanceValue: DecalAnimationInterfaceFactory
var DecalAnimationInterfaceFactory_instanceSet = false
var DecalAnimationInterfaceFactory_instanceFailed = false
proc instance*(t: typedesc[DecalAnimationInterfaceFactory]): DecalAnimationInterfaceFactory =
    if not DecalAnimationInterfaceFactory_instanceSet:
        DecalAnimationInterfaceFactory_instanceSet = true
        try:
            DecalAnimationInterfaceFactory_instanceValue = newDecalAnimationInterfaceFactory()
        except JException:
            DecalAnimationInterfaceFactory_instanceFailed = true
            raise
    elif DecalAnimationInterfaceFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DecalAnimationInterfaceFactory")
    DecalAnimationInterfaceFactory_instanceValue


proc initDecalAnimationInterfaceFactory*(this: DecalAnimationInterfaceFactory) =
    discard

proc newDecalAnimationInterfaceFactory*(): DecalAnimationInterfaceFactory =
    result = jnewNamed(DecalAnimationInterfaceFactory(), "org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory")
    initDecalAnimationInterfaceFactory(result)

proc getInstance*(t: typedesc[DecalAnimationInterfaceFactory]): DecalAnimationInterfaceFactory {.discardable.} =
        return DecalAnimationInterfaceFactory.instance

method getAnimationFactory*(this: DecalAnimationInterfaceFactory, basicGameResources: BasicGameResources, basicColor: BasicColor): AnimationInterfaceFactoryInterface {.base, discardable.} =
        var animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface = nil
        if (jSame(basicColor, BasicColorFactory.getInstance().RED)):
            animationInterfaceFactoryInterface = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(basicGameResources.RESOURCE)
            discard
        else:
            animationInterfaceFactoryInterface = NullRotationAnimationFactory.getFactoryInstance()
        return animationInterfaceFactoryInterface

when defined(jStaticCheck):
    proc jStaticCheckDecalAnimationInterfaceFactory() {.used.} =
        discard DecalAnimationInterfaceFactory.getInstance()
        discard DecalAnimationInterfaceFactory.instance


when defined(jClinits):
    proc jclinitDecalAnimationInterfaceFactory*() =
        discard DecalAnimationInterfaceFactory.instance


