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
# package org.allbinary.android.api1

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/android/ActivityFractureUtil as ActivityFractureUtilModule
export ActivityFractureUtilModule
import android/app/Activity as ActivityModule
export ActivityModule

type
    ActivityFractureUtilAPI1* = ref object of ActivityFractureUtil

proc newActivityFractureUtilAPI1*(): ActivityFractureUtilAPI1
proc getInstance*(t: typedesc[ActivityFractureUtilAPI1]): ActivityFractureUtilAPI1 {.discardable.}
method process*(this: ActivityFractureUtilAPI1, activity: Activity)
method setFullScreen*(this: ActivityFractureUtilAPI1, activity: Activity)

import android/view/WindowManager as WindowManagerModule
export WindowManagerModule

var ActivityFractureUtilAPI1_instanceValue: ActivityFractureUtilAPI1
var ActivityFractureUtilAPI1_instanceSet = false
var ActivityFractureUtilAPI1_instanceFailed = false
proc instance*(t: typedesc[ActivityFractureUtilAPI1]): ActivityFractureUtilAPI1 =
    if not ActivityFractureUtilAPI1_instanceSet:
        ActivityFractureUtilAPI1_instanceSet = true
        try:
            ActivityFractureUtilAPI1_instanceValue = newActivityFractureUtilAPI1()
        except JException:
            ActivityFractureUtilAPI1_instanceFailed = true
            raise
    elif ActivityFractureUtilAPI1_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ActivityFractureUtilAPI1")
    ActivityFractureUtilAPI1_instanceValue


proc initActivityFractureUtilAPI1*(this: ActivityFractureUtilAPI1) =
    initActivityFractureUtil(this)

proc newActivityFractureUtilAPI1*(): ActivityFractureUtilAPI1 =
    result = jnewNamed(ActivityFractureUtilAPI1(), "org.allbinary.android.api1.ActivityFractureUtilAPI1")
    initActivityFractureUtilAPI1(result)

proc getInstance*(t: typedesc[ActivityFractureUtilAPI1]): ActivityFractureUtilAPI1 {.discardable.} =
        return ActivityFractureUtilAPI1.instance

method process*(this: ActivityFractureUtilAPI1, activity: Activity) =
        discard

method setFullScreen*(this: ActivityFractureUtilAPI1, activity: Activity) =
        activity.getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN)

when defined(jStaticCheck):
    proc jStaticCheckActivityFractureUtilAPI1() {.used.} =
        discard ActivityFractureUtilAPI1.getInstance()
        discard ActivityFractureUtilAPI1.instance


when defined(jClinits):
    proc jclinitActivityFractureUtilAPI1*() =
        discard ActivityFractureUtilAPI1.instance


when declared(newActivityFractureUtilAPI1Hook0):
    newActivityFractureUtilAPI1Hook0 = proc (): ActivityFractureUtil = newActivityFractureUtilAPI1()

