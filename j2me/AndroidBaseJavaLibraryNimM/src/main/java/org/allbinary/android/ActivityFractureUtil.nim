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
# package org.allbinary.android

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule

type
    ActivityFractureUtil* = ref object of JObject

proc newActivityFractureUtil*(): ActivityFractureUtil
method process*(this: ActivityFractureUtil, activity: Activity) {.base.}
method setFullScreen*(this: ActivityFractureUtil, activity: Activity) {.base.}



proc initActivityFractureUtil*(this: ActivityFractureUtil) =
    discard

proc newActivityFractureUtil*(): ActivityFractureUtil =
    result = jnewNamed(ActivityFractureUtil(), "org.allbinary.android.ActivityFractureUtil")
    initActivityFractureUtil(result)

method process*(this: ActivityFractureUtil, activity: Activity) {.base.} =
        discard

method setFullScreen*(this: ActivityFractureUtil, activity: Activity) {.base.} =
        discard

