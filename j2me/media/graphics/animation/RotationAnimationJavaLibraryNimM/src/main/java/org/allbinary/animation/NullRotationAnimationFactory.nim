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
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/ScaleProperties as ScalePropertiesModule
export ScalePropertiesModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/RotationAnimation as RotationAnimationModule
export RotationAnimationModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule

type
    NullRotationAnimationFactory* = ref object of AnimationInterfaceFactoryInterface
        NULL_ROTATION_ANIMATION_ARRAY*: JArray[RotationAnimation]
        NULL_ANIMATION*: Animation

converter jAsProceduralAnimationInterfaceFactoryInterface*(value: NullRotationAnimationFactory): ProceduralAnimationInterfaceFactoryInterface = cast[ProceduralAnimationInterfaceFactoryInterface](value)
proc newNullRotationAnimationFactory*(): NullRotationAnimationFactory
proc initNullRotationAnimationFactory*(this: NullRotationAnimationFactory)
proc getFactoryInstance*(t: typedesc[NullRotationAnimationFactory]): NullRotationAnimationFactory {.discardable.}
method getInstance*(this: NullRotationAnimationFactory, instanceId: int32): Animation {.discardable.}
method getInstanceAnimation*(this: NullRotationAnimationFactory, animationInterface: Animation): Animation {.discardable.}
method setInitialScale*(this: NullRotationAnimationFactory, scaleProperties: ScaleProperties)

import org/allbinary/animation/NullRotationAnimation2 as NullRotationAnimation2Module
export NullRotationAnimation2Module

var NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticValue: NullRotationAnimationFactory
var NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticSet = false
var NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticFailed = false
proc NULL_ROTATION_ANIMATION_FACTORYStatic*(t: typedesc[NullRotationAnimationFactory]): NullRotationAnimationFactory =
    if not NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticSet:
        NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticSet = true
        try:
            NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticValue = newNullRotationAnimationFactory()
        except JException:
            NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticFailed = true
            raise
    elif NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullRotationAnimationFactory")
    NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticValue
proc `NULL_ROTATION_ANIMATION_FACTORYStatic=`*(t: typedesc[NullRotationAnimationFactory], value: NullRotationAnimationFactory) =
    NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticSet = true
    NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORYStaticValue = value


# Java field initializers run after the base initializer
proc initFieldsNullRotationAnimationFactory(this: NullRotationAnimationFactory) =
    this.NULL_ROTATION_ANIMATION_ARRAY = newJArray[RotationAnimation](0, default(RotationAnimation))
    this.NULL_ANIMATION = newNullRotationAnimation2()
    discard

proc initNullRotationAnimationFactory*(this: NullRotationAnimationFactory) =
        this.initFieldsNullRotationAnimationFactory()
        discard

proc newNullRotationAnimationFactory*(): NullRotationAnimationFactory =
    result = jnewNamed(NullRotationAnimationFactory(), "org.allbinary.animation.NullRotationAnimationFactory")
    initNullRotationAnimationFactory(result)

proc getFactoryInstance*(t: typedesc[NullRotationAnimationFactory]): NullRotationAnimationFactory {.discardable.} =
        return NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORYStatic

method getInstance*(this: NullRotationAnimationFactory, instanceId: int32): Animation {.discardable.} =
        return this.NULL_ANIMATION

method getInstanceAnimation*(this: NullRotationAnimationFactory, animationInterface: Animation): Animation {.discardable.} =
        return this.NULL_ANIMATION

method setInitialScale*(this: NullRotationAnimationFactory, scaleProperties: ScaleProperties) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullRotationAnimationFactory() {.used.} =
        discard NullRotationAnimationFactory.getFactoryInstance()
        discard NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORYStatic


when defined(jClinits):
    proc jclinitNullRotationAnimationFactory*() =
        discard NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORYStatic


