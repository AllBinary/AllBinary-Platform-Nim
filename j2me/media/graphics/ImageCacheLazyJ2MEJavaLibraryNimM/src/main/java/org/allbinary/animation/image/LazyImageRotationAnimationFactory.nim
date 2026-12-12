#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.animation.image

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/media/ScaleProperties as ScalePropertiesModule
export ScalePropertiesModule
import org/allbinary/animation/image/BaseImageAnimationFactory as BaseImageAnimationFactoryModule
export BaseImageAnimationFactoryModule

type
    LazyImageRotationAnimationFactory* = ref object of AnimationInterfaceFactoryInterface
        layoutIndex*: int32
        animationInterfaceFactoryInterface*: BaseImageAnimationFactory
        scaleProperties*: ScaleProperties

proc newLazyImageRotationAnimationFactory*(layoutIndex: int32, associatedLazyAnimationId: int32, animationInterfaceFactoryInterface: BaseImageAnimationFactory): LazyImageRotationAnimationFactory
proc initLazyImageRotationAnimationFactory*(this: LazyImageRotationAnimationFactory, layoutIndex: int32, associatedLazyAnimationId: int32, animationInterfaceFactoryInterface: BaseImageAnimationFactory)
method getInstance*(this: LazyImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.}
method setInitialScale*(this: LazyImageRotationAnimationFactory, scaleProperties: ScaleProperties)

import org/allbinary/animation/AnimationBehaviorFactory as AnimationBehaviorFactoryModule
export AnimationBehaviorFactoryModule
import org/allbinary/image/ImageCacheFactory as ImageCacheFactoryModule
export ImageCacheFactoryModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/animation/image/LazyImageRotationAnimation as LazyImageRotationAnimationModule
export LazyImageRotationAnimationModule


# Java field initializers run after the base initializer
proc initFieldsLazyImageRotationAnimationFactory(this: LazyImageRotationAnimationFactory) =
    
    
    this.scaleProperties = ScaleProperties.instance
    discard

proc initLazyImageRotationAnimationFactory*(this: LazyImageRotationAnimationFactory, layoutIndex: int32, associatedLazyAnimationId: int32, animationInterfaceFactoryInterface: BaseImageAnimationFactory) =
        this.initFieldsLazyImageRotationAnimationFactory()
        this.layoutIndex = layoutIndex
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
        ImageCacheFactory.getInstance().hasAnyLazyAnimationFactories = true
        if this.animationInterfaceFactoryInterface.animationBehaviorFactory == AnimationBehaviorFactory.getInstance():
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)

proc newLazyImageRotationAnimationFactory*(layoutIndex: int32, associatedLazyAnimationId: int32, animationInterfaceFactoryInterface: BaseImageAnimationFactory): LazyImageRotationAnimationFactory =
    result = jnewNamed(LazyImageRotationAnimationFactory(), "org.allbinary.animation.image.LazyImageRotationAnimationFactory")
    initLazyImageRotationAnimationFactory(result, layoutIndex, associatedLazyAnimationId, animationInterfaceFactoryInterface)

method getInstance*(this: LazyImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.} =
        if this.animationInterfaceFactoryInterface.getImage().isReady():
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties)
            return this.animationInterfaceFactoryInterface.getInstance(instanceId)
        else:
            return newLazyImageRotationAnimation(this.layoutIndex, instanceId, this.scaleProperties, this.animationInterfaceFactoryInterface, this.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance())

method setInitialScale*(this: LazyImageRotationAnimationFactory, scaleProperties: ScaleProperties) =
        this.scaleProperties = scaleProperties

