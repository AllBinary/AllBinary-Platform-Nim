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
import org/allbinary/animation/NullAnimationFactory_Anon_NULL_ANIMATION_1 as NullAnimationFactory_Anon_NULL_ANIMATION_1Module
export NullAnimationFactory_Anon_NULL_ANIMATION_1Module
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule

type
    NullAnimationFactory* = ref object of AnimationInterfaceFactoryInterface
        NULL_ANIMATION*: Animation
        EMPTY_ARRAY*: JArray[Animation]

converter jAsProceduralAnimationInterfaceFactoryInterface*(value: NullAnimationFactory): ProceduralAnimationInterfaceFactoryInterface = cast[ProceduralAnimationInterfaceFactoryInterface](value)
proc newNullAnimationFactory*(): NullAnimationFactory
proc initNullAnimationFactory*(this: NullAnimationFactory)
proc getFactoryInstance*(t: typedesc[NullAnimationFactory]): NullAnimationFactory {.discardable.}
method getInstance*(this: NullAnimationFactory, instanceId: int32): Animation {.discardable.}
method getInstanceAnimation*(this: NullAnimationFactory, animationInterface: Animation): Animation {.discardable.}
method setInitialScale*(this: NullAnimationFactory, scaleProperties: ScaleProperties)

import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

var NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue: NullAnimationFactory
var NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet = false
var NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYFailed = false
proc NULL_NOT_FOR_USE_ANIMATION_FACTORY*(t: typedesc[NullAnimationFactory]): NullAnimationFactory =
    if not NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet:
        NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet = true
        try:
            NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue = newNullAnimationFactory()
        except JException:
            NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYFailed = true
            raise
    elif NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullAnimationFactory")
    NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue
proc `NULL_NOT_FOR_USE_ANIMATION_FACTORY=`*(t: typedesc[NullAnimationFactory], value: NullAnimationFactory) =
    NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet = true
    NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue = value

var NullAnimationFactory_NULL_ANIMATION_FACTORYStaticValue: NullAnimationFactory
var NullAnimationFactory_NULL_ANIMATION_FACTORYStaticSet = false
var NullAnimationFactory_NULL_ANIMATION_FACTORYStaticFailed = false
proc NULL_ANIMATION_FACTORYStatic*(t: typedesc[NullAnimationFactory]): NullAnimationFactory =
    if not NullAnimationFactory_NULL_ANIMATION_FACTORYStaticSet:
        NullAnimationFactory_NULL_ANIMATION_FACTORYStaticSet = true
        try:
            NullAnimationFactory_NULL_ANIMATION_FACTORYStaticValue = newNullAnimationFactory()
        except JException:
            NullAnimationFactory_NULL_ANIMATION_FACTORYStaticFailed = true
            raise
    elif NullAnimationFactory_NULL_ANIMATION_FACTORYStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullAnimationFactory")
    NullAnimationFactory_NULL_ANIMATION_FACTORYStaticValue
proc `NULL_ANIMATION_FACTORYStatic=`*(t: typedesc[NullAnimationFactory], value: NullAnimationFactory) =
    NullAnimationFactory_NULL_ANIMATION_FACTORYStaticSet = true
    NullAnimationFactory_NULL_ANIMATION_FACTORYStaticValue = value


# Java field initializers run after the base initializer
proc initFieldsNullAnimationFactory(this: NullAnimationFactory) =
    this.NULL_ANIMATION = newNullAnimationFactory_Anon_NULL_ANIMATION_1()
    this.EMPTY_ARRAY = newJArray[Animation](0, default(Animation))
    discard

proc initNullAnimationFactory*(this: NullAnimationFactory) =
        this.initFieldsNullAnimationFactory()
        discard

proc newNullAnimationFactory*(): NullAnimationFactory =
    result = jnewNamed(NullAnimationFactory(), "org.allbinary.animation.NullAnimationFactory")
    initNullAnimationFactory(result)

proc getFactoryInstance*(t: typedesc[NullAnimationFactory]): NullAnimationFactory {.discardable.} =
        return NullAnimationFactory.NULL_ANIMATION_FACTORYStatic

method getInstance*(this: NullAnimationFactory, instanceId: int32): Animation {.discardable.} =
        return this.NULL_ANIMATION

method getInstanceAnimation*(this: NullAnimationFactory, animationInterface: Animation): Animation {.discardable.} =
        return this.NULL_ANIMATION

method setInitialScale*(this: NullAnimationFactory, scaleProperties: ScaleProperties) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullAnimationFactory() {.used.} =
        discard NullAnimationFactory.getFactoryInstance()
        discard NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY
        discard NullAnimationFactory.NULL_ANIMATION_FACTORYStatic


when defined(jClinits):
    proc jclinitNullAnimationFactory*() =
        discard NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY
        discard NullAnimationFactory.NULL_ANIMATION_FACTORYStatic


