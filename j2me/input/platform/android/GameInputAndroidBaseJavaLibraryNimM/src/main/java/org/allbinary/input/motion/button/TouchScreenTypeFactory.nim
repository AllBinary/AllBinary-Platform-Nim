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
import android/app/Activity as ActivityModule
export ActivityModule

type
    TouchScreenTypeFactory* = ref object of JObject

proc newTouchScreenTypeFactory*(): TouchScreenTypeFactory
proc getInstance*(t: typedesc[TouchScreenTypeFactory]): TouchScreenTypeFactory {.discardable.}
method update*(this: TouchScreenTypeFactory, activity: Activity) {.base.}

import android/content/res/Configuration as ConfigurationModule
export ConfigurationModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/input/motion/button/TouchScreenFactory as TouchScreenFactoryModule
export TouchScreenFactoryModule
import org/allbinary/input/motion/button/TouchScreenTypesFactory as TouchScreenTypesFactoryModule
export TouchScreenTypesFactoryModule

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


proc initTouchScreenTypeFactory*(this: TouchScreenTypeFactory) =
    discard

proc newTouchScreenTypeFactory*(): TouchScreenTypeFactory =
    result = jnewNamed(TouchScreenTypeFactory(), "org.allbinary.input.motion.button.TouchScreenTypeFactory")
    initTouchScreenTypeFactory(result)

proc getInstance*(t: typedesc[TouchScreenTypeFactory]): TouchScreenTypeFactory {.discardable.} =
        return TouchScreenTypeFactory.instance

method update*(this: TouchScreenTypeFactory, activity: Activity) {.base.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let touchScreenFactory: TouchScreenFactory = TouchScreenFactory.getInstance()
        let touchScreenTypesFactory: TouchScreenTypesFactory = TouchScreenTypesFactory.getInstance()
        var configuration: Configuration = activity.getResources().getConfiguration()
        var touchScreen: int32 = configuration.touchscreen
        if touchScreen == Configuration.TOUCHSCREEN_FINGER:
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.FINGER)
            if (not touchScreenFactory.isTouch()):
                PreLogUtil.put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, commonStrings.PROCESS)
                touchScreenFactory.setTouch(true)
        elif touchScreen == Configuration.TOUCHSCREEN_STYLUS:
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.STYLUS)
            if (not touchScreenFactory.isTouch()):
                PreLogUtil.put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, commonStrings.PROCESS)
                touchScreenFactory.setTouch(true)
        elif touchScreen == Configuration.TOUCHSCREEN_NOTOUCH:
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.NOTOUCH)
            discard
        elif touchScreen == Configuration.TOUCHSCREEN_UNDEFINED:
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.UNDEFINED)

when defined(jStaticCheck):
    proc jStaticCheckTouchScreenTypeFactory() {.used.} =
        discard TouchScreenTypeFactory.getInstance()
        discard TouchScreenTypeFactory.instance


when defined(jClinits):
    proc jclinitTouchScreenTypeFactory*() =
        discard TouchScreenTypeFactory.instance


