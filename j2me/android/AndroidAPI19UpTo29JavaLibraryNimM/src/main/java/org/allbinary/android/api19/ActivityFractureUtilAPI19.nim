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
# package org.allbinary.android.api19

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/android/api5/ActivityFractureUtilAPI5 as ActivityFractureUtilAPI5Module
export ActivityFractureUtilAPI5Module

type
    ActivityFractureUtilAPI19* = ref object of ActivityFractureUtilAPI5

proc newActivityFractureUtilAPI19*(): ActivityFractureUtilAPI19
proc getInstance*(t: typedesc[ActivityFractureUtilAPI19]): ActivityFractureUtilAPI19 {.discardable.}
method setFullScreen*(this: ActivityFractureUtilAPI19, activity: Activity)

import android/view/View as ViewModule
export ViewModule

var ActivityFractureUtilAPI19_instance19Value: ActivityFractureUtilAPI19
var ActivityFractureUtilAPI19_instance19Set = false
var ActivityFractureUtilAPI19_instance19Failed = false
proc instance19*(t: typedesc[ActivityFractureUtilAPI19]): ActivityFractureUtilAPI19 =
    if not ActivityFractureUtilAPI19_instance19Set:
        ActivityFractureUtilAPI19_instance19Set = true
        try:
            ActivityFractureUtilAPI19_instance19Value = newActivityFractureUtilAPI19()
        except JException:
            ActivityFractureUtilAPI19_instance19Failed = true
            raise
    elif ActivityFractureUtilAPI19_instance19Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ActivityFractureUtilAPI19")
    ActivityFractureUtilAPI19_instance19Value


proc initActivityFractureUtilAPI19*(this: ActivityFractureUtilAPI19) =
    initActivityFractureUtilAPI5(this)

proc newActivityFractureUtilAPI19*(): ActivityFractureUtilAPI19 =
    result = jnewNamed(ActivityFractureUtilAPI19(), "org.allbinary.android.api19.ActivityFractureUtilAPI19")
    initActivityFractureUtilAPI19(result)

proc getInstance*(t: typedesc[ActivityFractureUtilAPI19]): ActivityFractureUtilAPI19 {.discardable.} =
        return ActivityFractureUtilAPI19.instance19

method setFullScreen*(this: ActivityFractureUtilAPI19, activity: Activity) =
        let decorView: View = activity.getWindow().getDecorView()
        let visibility: int32 = View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY or View.SYSTEM_UI_FLAG_HIDE_NAVIGATION or View.SYSTEM_UI_FLAG_FULLSCREEN
        decorView.setSystemUiVisibility(visibility)

when defined(jStaticCheck):
    proc jStaticCheckActivityFractureUtilAPI19() {.used.} =
        discard ActivityFractureUtilAPI19.getInstance()
        discard ActivityFractureUtilAPI19.instance19


when defined(jClinits):
    proc jclinitActivityFractureUtilAPI19*() =
        discard ActivityFractureUtilAPI19.instance19


when declared(newActivityFractureUtilAPI19Hook0):
    newActivityFractureUtilAPI19Hook0 = proc (): ActivityFractureUtilAPI5 = newActivityFractureUtilAPI19()

