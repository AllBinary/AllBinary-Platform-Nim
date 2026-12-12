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
# package org.allbinary.android.api30

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/android/api5/ActivityFractureUtilAPI5 as ActivityFractureUtilAPI5Module
export ActivityFractureUtilAPI5Module

type
    ActivityFractureUtilAPI30* = ref object of ActivityFractureUtilAPI5

proc newActivityFractureUtilAPI30*(): ActivityFractureUtilAPI30
proc getInstance*(t: typedesc[ActivityFractureUtilAPI30]): ActivityFractureUtilAPI30 {.discardable.}
method setFullScreen*(this: ActivityFractureUtilAPI30, activity: Activity)

import android/view/Window as WindowModule
export WindowModule
import androidx/core/view/WindowCompat as WindowCompatModule
export WindowCompatModule
import androidx/core/view/WindowInsetsCompat as WindowInsetsCompatModule
export WindowInsetsCompatModule
import androidx/core/view/WindowInsetsControllerCompat as WindowInsetsControllerCompatModule
export WindowInsetsControllerCompatModule

var ActivityFractureUtilAPI30_instance30Value: ActivityFractureUtilAPI30
var ActivityFractureUtilAPI30_instance30Set = false
var ActivityFractureUtilAPI30_instance30Failed = false
proc instance30*(t: typedesc[ActivityFractureUtilAPI30]): ActivityFractureUtilAPI30 =
    if not ActivityFractureUtilAPI30_instance30Set:
        ActivityFractureUtilAPI30_instance30Set = true
        try:
            ActivityFractureUtilAPI30_instance30Value = newActivityFractureUtilAPI30()
        except JException:
            ActivityFractureUtilAPI30_instance30Failed = true
            raise
    elif ActivityFractureUtilAPI30_instance30Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ActivityFractureUtilAPI30")
    ActivityFractureUtilAPI30_instance30Value


proc initActivityFractureUtilAPI30*(this: ActivityFractureUtilAPI30) =
    initActivityFractureUtilAPI5(this)

proc newActivityFractureUtilAPI30*(): ActivityFractureUtilAPI30 =
    result = jnewNamed(ActivityFractureUtilAPI30(), "org.allbinary.android.api30.ActivityFractureUtilAPI30")
    initActivityFractureUtilAPI30(result)

proc getInstance*(t: typedesc[ActivityFractureUtilAPI30]): ActivityFractureUtilAPI30 {.discardable.} =
        return ActivityFractureUtilAPI30.instance30

method setFullScreen*(this: ActivityFractureUtilAPI30, activity: Activity) =
        let window: Window = activity.getWindow()
        let windowInsetsController: WindowInsetsControllerCompat = WindowCompat.getInsetsController(window, window.getDecorView())
        windowInsetsController.hide(WindowInsetsCompat.Type.systemBars())
        windowInsetsController.setSystemBarsBehavior(WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)

when defined(jStaticCheck):
    proc jStaticCheckActivityFractureUtilAPI30() {.used.} =
        discard ActivityFractureUtilAPI30.getInstance()
        discard ActivityFractureUtilAPI30.instance30


when defined(jClinits):
    proc jclinitActivityFractureUtilAPI30*() =
        discard ActivityFractureUtilAPI30.instance30


when declared(newActivityFractureUtilAPI30Hook0):
    newActivityFractureUtilAPI30Hook0 = proc (): ActivityFractureUtilAPI5 = newActivityFractureUtilAPI30()

