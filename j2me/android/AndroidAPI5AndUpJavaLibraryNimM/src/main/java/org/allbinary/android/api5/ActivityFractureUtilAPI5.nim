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
# package org.allbinary.android.api5

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/android/api1/ActivityFractureUtilAPI1 as ActivityFractureUtilAPI1Module
export ActivityFractureUtilAPI1Module

type
    ActivityFractureUtilAPI5* = ref object of ActivityFractureUtilAPI1
        FEATURE_TOUCHSCREEN_MULTITOUCH*: string
        FEATURE_TOUCHSCREEN*: string
        FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT*: string

proc newActivityFractureUtilAPI5*(): ActivityFractureUtilAPI5
proc getInstance*(t: typedesc[ActivityFractureUtilAPI5]): ActivityFractureUtilAPI5 {.discardable.}
method process*(this: ActivityFractureUtilAPI5, activity: Activity)
method isTouch*(this: ActivityFractureUtilAPI5, activity: Activity): bool {.base, discardable.}
method isMultiTouch*(this: ActivityFractureUtilAPI5, activity: Activity): bool {.base, discardable.}
method isMultiTouchDistinct*(this: ActivityFractureUtilAPI5, activity: Activity): bool {.base, discardable.}
method isFeature*(this: ActivityFractureUtilAPI5, activity: Activity, property: string): bool {.base, discardable.}

import org/allbinary/input/motion/button/TouchScreenTypeFactory as TouchScreenTypeFactoryModule
export TouchScreenTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/input/motion/button/TouchScreenFactory as TouchScreenFactoryModule
export TouchScreenFactoryModule

var ActivityFractureUtilAPI5_instance5Value: ActivityFractureUtilAPI5
var ActivityFractureUtilAPI5_instance5Set = false
var ActivityFractureUtilAPI5_instance5Failed = false
proc instance5*(t: typedesc[ActivityFractureUtilAPI5]): ActivityFractureUtilAPI5 =
    if not ActivityFractureUtilAPI5_instance5Set:
        ActivityFractureUtilAPI5_instance5Set = true
        try:
            ActivityFractureUtilAPI5_instance5Value = newActivityFractureUtilAPI5()
        except JException:
            ActivityFractureUtilAPI5_instance5Failed = true
            raise
    elif ActivityFractureUtilAPI5_instance5Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ActivityFractureUtilAPI5")
    ActivityFractureUtilAPI5_instance5Value


# Java field initializers run after the base initializer
proc initFieldsActivityFractureUtilAPI5(this: ActivityFractureUtilAPI5) =
    this.FEATURE_TOUCHSCREEN_MULTITOUCH = "android.hardware.touchscreen.multitouch"
    this.FEATURE_TOUCHSCREEN = "android.hardware.touchscreen"
    this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = "android.hardware.touchscreen.multitouch.distinct"
    discard

proc initActivityFractureUtilAPI5*(this: ActivityFractureUtilAPI5) =
    initActivityFractureUtilAPI1(this)
    this.initFieldsActivityFractureUtilAPI5()

proc newActivityFractureUtilAPI5*(): ActivityFractureUtilAPI5 =
    result = jnewNamed(ActivityFractureUtilAPI5(), "org.allbinary.android.api5.ActivityFractureUtilAPI5")
    initActivityFractureUtilAPI5(result)

proc getInstance*(t: typedesc[ActivityFractureUtilAPI5]): ActivityFractureUtilAPI5 {.discardable.} =
        return ActivityFractureUtilAPI5.instance5

method process*(this: ActivityFractureUtilAPI5, activity: Activity) =
        let touchScreenFactory: TouchScreenFactory = TouchScreenFactory.getInstance()
        let touchScreenTypeFactory: TouchScreenTypeFactory = TouchScreenTypeFactory.getInstance()
        touchScreenFactory.setTouch(this.isTouch(activity))
        touchScreenFactory.setMultiTouch(this.isMultiTouch(activity))
        touchScreenFactory.setMultiTouchDistinct(this.isMultiTouchDistinct(activity))
        touchScreenTypeFactory.update(activity)
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        PreLogUtil.put(touchScreenFactory.toString(), this, commonStrings.PROCESS)

method isTouch*(this: ActivityFractureUtilAPI5, activity: Activity): bool {.base, discardable.} =
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN)

method isMultiTouch*(this: ActivityFractureUtilAPI5, activity: Activity): bool {.base, discardable.} =
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH)

method isMultiTouchDistinct*(this: ActivityFractureUtilAPI5, activity: Activity): bool {.base, discardable.} =
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT)

method isFeature*(this: ActivityFractureUtilAPI5, activity: Activity, property: string): bool {.base, discardable.} =
        return activity.getPackageManager().hasSystemFeature(property)

when defined(jStaticCheck):
    proc jStaticCheckActivityFractureUtilAPI5() {.used.} =
        discard ActivityFractureUtilAPI5.getInstance()
        discard ActivityFractureUtilAPI5.instance5


when defined(jClinits):
    proc jclinitActivityFractureUtilAPI5*() =
        discard ActivityFractureUtilAPI5.instance5


when declared(newActivityFractureUtilAPI5Hook0):
    newActivityFractureUtilAPI5Hook0 = proc (): ActivityFractureUtilAPI1 = newActivityFractureUtilAPI5()

