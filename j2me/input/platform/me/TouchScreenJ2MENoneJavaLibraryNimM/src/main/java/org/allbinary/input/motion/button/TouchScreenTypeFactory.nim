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
# package org.allbinary.input.motion.button

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TouchScreenTypeFactory* = ref object of JObject

proc newTouchScreenTypeFactory*(): TouchScreenTypeFactory
proc initTouchScreenTypeFactory*(this: TouchScreenTypeFactory)
proc getInstance*(t: typedesc[TouchScreenTypeFactory]): TouchScreenTypeFactory {.discardable.}

import org/allbinary/input/motion/button/TouchScreenFactory as TouchScreenFactoryModule
export TouchScreenFactoryModule

var TouchScreenTypeFactory_instanceValue: TouchScreenTypeFactory
var TouchScreenTypeFactory_instanceSet = false
var TouchScreenTypeFactory_instanceFailed = false
proc instance*(t: typedesc[TouchScreenTypeFactory]): TouchScreenTypeFactory =
    if not TouchScreenTypeFactory_instanceSet:
        TouchScreenTypeFactory_instanceSet = true
        try:
            TouchScreenTypeFactory_instanceValue = newTouchScreenTypeFactory()
        except JException:
            TouchScreenTypeFactory_instanceFailed = true
            raise
    elif TouchScreenTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TouchScreenTypeFactory")
    TouchScreenTypeFactory_instanceValue


proc getInstance*(t: typedesc[TouchScreenTypeFactory]): TouchScreenTypeFactory {.discardable.} =
        return TouchScreenTypeFactory.instance

proc initTouchScreenTypeFactory*(this: TouchScreenTypeFactory) =
        let touchScreenFactory: TouchScreenFactory = TouchScreenFactory.getInstance()
        touchScreenFactory.setTouch(false)

proc newTouchScreenTypeFactory*(): TouchScreenTypeFactory =
    result = jnewNamed(TouchScreenTypeFactory(), "org.allbinary.input.motion.button.TouchScreenTypeFactory")
    initTouchScreenTypeFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckTouchScreenTypeFactory() {.used.} =
        discard TouchScreenTypeFactory.getInstance()
        discard TouchScreenTypeFactory.instance


when defined(jClinits):
    proc jclinitTouchScreenTypeFactory*() =
        discard TouchScreenTypeFactory.instance


