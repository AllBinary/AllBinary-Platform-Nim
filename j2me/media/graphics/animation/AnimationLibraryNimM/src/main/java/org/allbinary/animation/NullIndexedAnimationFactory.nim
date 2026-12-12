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
import org/allbinary/animation/IndexedAnimation as IndexedAnimationModule
export IndexedAnimationModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule

type
    NullIndexedAnimationFactory* = ref object of AnimationInterfaceFactoryInterface
        NULL_ANIMATION*: Animation

converter jAsProceduralAnimationInterfaceFactoryInterface*(value: NullIndexedAnimationFactory): ProceduralAnimationInterfaceFactoryInterface = cast[ProceduralAnimationInterfaceFactoryInterface](value)
proc newNullIndexedAnimationFactory*(): NullIndexedAnimationFactory
proc initNullIndexedAnimationFactory*(this: NullIndexedAnimationFactory)
proc getFactoryInstance*(t: typedesc[NullIndexedAnimationFactory]): NullIndexedAnimationFactory {.discardable.}
method getInstance*(this: NullIndexedAnimationFactory, instanceId: int32): Animation {.discardable.}
method getInstanceAnimation*(this: NullIndexedAnimationFactory, animationInterface: Animation): Animation {.discardable.}
method setInitialScale*(this: NullIndexedAnimationFactory, scaleProperties: ScaleProperties)

import org/allbinary/animation/NullIndexedAnimationInner as NullIndexedAnimationInnerModule
export NullIndexedAnimationInnerModule

var NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYValue: JArray[IndexedAnimation]
var NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYSet = false
var NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYFailed = false
proc NULL_INDEXED_ANIMATION_ARRAY*(t: typedesc[NullIndexedAnimationFactory]): JArray[IndexedAnimation] =
    if not NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYSet:
        NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYSet = true
        try:
            NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYValue = newJArray[IndexedAnimation](0, default(IndexedAnimation))
        except JException:
            NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYFailed = true
            raise
    elif NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullIndexedAnimationFactory")
    NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAYValue

var NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticValue: NullIndexedAnimationFactory
var NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticSet = false
var NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticFailed = false
proc NULL_INDEXED_ANIMATION_FACTORYStatic*(t: typedesc[NullIndexedAnimationFactory]): NullIndexedAnimationFactory =
    if not NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticSet:
        NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticSet = true
        try:
            NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticValue = newNullIndexedAnimationFactory()
        except JException:
            NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticFailed = true
            raise
    elif NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullIndexedAnimationFactory")
    NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticValue
proc `NULL_INDEXED_ANIMATION_FACTORYStatic=`*(t: typedesc[NullIndexedAnimationFactory], value: NullIndexedAnimationFactory) =
    NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticSet = true
    NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORYStaticValue = value


# Java field initializers run after the base initializer
proc initFieldsNullIndexedAnimationFactory(this: NullIndexedAnimationFactory) =
    this.NULL_ANIMATION = newNullIndexedAnimationInner()
    discard

proc initNullIndexedAnimationFactory*(this: NullIndexedAnimationFactory) =
        this.initFieldsNullIndexedAnimationFactory()
        discard

proc newNullIndexedAnimationFactory*(): NullIndexedAnimationFactory =
    result = jnewNamed(NullIndexedAnimationFactory(), "org.allbinary.animation.NullIndexedAnimationFactory")
    initNullIndexedAnimationFactory(result)

proc getFactoryInstance*(t: typedesc[NullIndexedAnimationFactory]): NullIndexedAnimationFactory {.discardable.} =
        return NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORYStatic

method getInstance*(this: NullIndexedAnimationFactory, instanceId: int32): Animation {.discardable.} =
        return this.NULL_ANIMATION

method getInstanceAnimation*(this: NullIndexedAnimationFactory, animationInterface: Animation): Animation {.discardable.} =
        return this.NULL_ANIMATION

method setInitialScale*(this: NullIndexedAnimationFactory, scaleProperties: ScaleProperties) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullIndexedAnimationFactory() {.used.} =
        discard NullIndexedAnimationFactory.getFactoryInstance()
        discard NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
        discard NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORYStatic


when defined(jClinits):
    proc jclinitNullIndexedAnimationFactory*() =
        discard NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
        discard NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORYStatic


