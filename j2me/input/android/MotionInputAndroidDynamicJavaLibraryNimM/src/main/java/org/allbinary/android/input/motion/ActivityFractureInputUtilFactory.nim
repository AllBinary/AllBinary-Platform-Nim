#[
 
  AllBinary Open License Version 1
  Copyright (c) 2009 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/android/ActivityFractureUtil as ActivityFractureUtilModule
export ActivityFractureUtilModule

type
    ActivityFractureInputUtilFactory* = ref object of JObject

proc newActivityFractureInputUtilFactory*(): ActivityFractureInputUtilFactory
proc getInstance*(t: typedesc[ActivityFractureInputUtilFactory]): ActivityFractureUtil {.discardable.}

import org/allbinary/android/AndroidInfoFactory as AndroidInfoFactoryModule
export AndroidInfoFactoryModule
import org/allbinary/android/api1/ActivityFractureUtilAPI1 as ActivityFractureUtilAPI1Module
export ActivityFractureUtilAPI1Module
import org/allbinary/android/api16/ActivityFractureUtilAPI16 as ActivityFractureUtilAPI16Module
export ActivityFractureUtilAPI16Module
import org/allbinary/android/api19/ActivityFractureUtilAPI19 as ActivityFractureUtilAPI19Module
export ActivityFractureUtilAPI19Module
import org/allbinary/android/api5/ActivityFractureUtilAPI5 as ActivityFractureUtilAPI5Module
export ActivityFractureUtilAPI5Module


proc initActivityFractureInputUtilFactory*(this: ActivityFractureInputUtilFactory) =
    discard

proc newActivityFractureInputUtilFactory*(): ActivityFractureInputUtilFactory =
    result = jnewNamed(ActivityFractureInputUtilFactory(), "org.allbinary.android.input.motion.ActivityFractureInputUtilFactory")
    initActivityFractureInputUtilFactory(result)

proc getInstance*(t: typedesc[ActivityFractureInputUtilFactory]): ActivityFractureUtil {.discardable.} =
        let SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        if SDK_VERSION <= 4:
            return ActivityFractureUtilAPI1.getInstance()
        elif SDK_VERSION <= 15:
            return ActivityFractureUtilAPI5.getInstance()
        elif SDK_VERSION <= 16:
            return ActivityFractureUtilAPI16.getInstance()
        else:
            return ActivityFractureUtilAPI19.getInstance()

when defined(jStaticCheck):
    proc jStaticCheckActivityFractureInputUtilFactory() {.used.} =
        discard ActivityFractureInputUtilFactory.getInstance()


