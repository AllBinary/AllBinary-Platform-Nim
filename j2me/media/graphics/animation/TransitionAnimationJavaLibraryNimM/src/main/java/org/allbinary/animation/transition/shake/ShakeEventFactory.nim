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
# package org.allbinary.animation.transition.shake

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/animation/transition/shake/ShakeEvent as ShakeEventModule
export ShakeEventModule

type
    ShakeEventFactory* = ref object of JObject
        MICRO*: ShakeEvent
        SMALL*: ShakeEvent
        MEDIUM*: ShakeEvent
        LARGE*: ShakeEvent

proc newShakeEventFactory*(): ShakeEventFactory
proc getInstance*(t: typedesc[ShakeEventFactory]): ShakeEventFactory {.discardable.}
method init*(this: ShakeEventFactory) {.base.}


var ShakeEventFactory_instanceValue: ShakeEventFactory
var ShakeEventFactory_instanceSet = false
var ShakeEventFactory_instanceFailed = false
proc instance*(t: typedesc[ShakeEventFactory]): ShakeEventFactory =
    if not ShakeEventFactory_instanceSet:
        ShakeEventFactory_instanceSet = true
        try:
            ShakeEventFactory_instanceValue = newShakeEventFactory()
        except JException:
            ShakeEventFactory_instanceFailed = true
            raise
    elif ShakeEventFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShakeEventFactory")
    ShakeEventFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsShakeEventFactory(this: ShakeEventFactory) =
    this.MICRO = newShakeEvent()
    this.SMALL = newShakeEvent()
    this.MEDIUM = newShakeEvent()
    this.LARGE = newShakeEvent()
    discard

proc initShakeEventFactory*(this: ShakeEventFactory) =
    this.initFieldsShakeEventFactory()

proc newShakeEventFactory*(): ShakeEventFactory =
    result = jnewNamed(ShakeEventFactory(), "org.allbinary.animation.transition.shake.ShakeEventFactory")
    initShakeEventFactory(result)

proc getInstance*(t: typedesc[ShakeEventFactory]): ShakeEventFactory {.discardable.} =
        return ShakeEventFactory.instance

method init*(this: ShakeEventFactory) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckShakeEventFactory() {.used.} =
        discard ShakeEventFactory.getInstance()
        discard ShakeEventFactory.instance


when defined(jClinits):
    proc jclinitShakeEventFactory*() =
        discard ShakeEventFactory.instance


