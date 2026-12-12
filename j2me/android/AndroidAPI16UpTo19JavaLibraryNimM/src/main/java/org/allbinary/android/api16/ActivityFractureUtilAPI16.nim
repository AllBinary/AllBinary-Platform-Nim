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
# package org.allbinary.android.api16

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/android/api5/ActivityFractureUtilAPI5 as ActivityFractureUtilAPI5Module
export ActivityFractureUtilAPI5Module

type
    ActivityFractureUtilAPI16* = ref object of ActivityFractureUtilAPI5

proc newActivityFractureUtilAPI16*(): ActivityFractureUtilAPI16
proc getInstance*(t: typedesc[ActivityFractureUtilAPI16]): ActivityFractureUtilAPI16 {.discardable.}
method setFullScreen*(this: ActivityFractureUtilAPI16, activity: Activity)

import android/view/View as ViewModule
export ViewModule

var ActivityFractureUtilAPI16_instance16Value: ActivityFractureUtilAPI16
var ActivityFractureUtilAPI16_instance16Set = false
var ActivityFractureUtilAPI16_instance16Failed = false
proc instance16*(t: typedesc[ActivityFractureUtilAPI16]): ActivityFractureUtilAPI16 =
    if not ActivityFractureUtilAPI16_instance16Set:
        ActivityFractureUtilAPI16_instance16Set = true
        try:
            ActivityFractureUtilAPI16_instance16Value = newActivityFractureUtilAPI16()
        except JException:
            ActivityFractureUtilAPI16_instance16Failed = true
            raise
    elif ActivityFractureUtilAPI16_instance16Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ActivityFractureUtilAPI16")
    ActivityFractureUtilAPI16_instance16Value


proc initActivityFractureUtilAPI16*(this: ActivityFractureUtilAPI16) =
    initActivityFractureUtilAPI5(this)

proc newActivityFractureUtilAPI16*(): ActivityFractureUtilAPI16 =
    result = jnewNamed(ActivityFractureUtilAPI16(), "org.allbinary.android.api16.ActivityFractureUtilAPI16")
    initActivityFractureUtilAPI16(result)

proc getInstance*(t: typedesc[ActivityFractureUtilAPI16]): ActivityFractureUtilAPI16 {.discardable.} =
        return ActivityFractureUtilAPI16.instance16

method setFullScreen*(this: ActivityFractureUtilAPI16, activity: Activity) =
        let decorView: View = activity.getWindow().getDecorView()
        let visibility: int32 = View.SYSTEM_UI_FLAG_HIDE_NAVIGATION or View.SYSTEM_UI_FLAG_FULLSCREEN
        decorView.setSystemUiVisibility(visibility)

when defined(jStaticCheck):
    proc jStaticCheckActivityFractureUtilAPI16() {.used.} =
        discard ActivityFractureUtilAPI16.getInstance()
        discard ActivityFractureUtilAPI16.instance16


when defined(jClinits):
    proc jclinitActivityFractureUtilAPI16*() =
        discard ActivityFractureUtilAPI16.instance16


when declared(newActivityFractureUtilAPI16Hook0):
    newActivityFractureUtilAPI16Hook0 = proc (): ActivityFractureUtilAPI5 = newActivityFractureUtilAPI16()

