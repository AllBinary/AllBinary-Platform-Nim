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
# package org.allbinary

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import android/app/Activity as ActivityModule
export ActivityModule

type
    AndroidUtil* = ref object of JObject

proc newAndroidUtil*(): AndroidUtil
proc isMemoryRestrictive*(t: typedesc[AndroidUtil]): bool {.discardable.}
proc isAndroid*(t: typedesc[AndroidUtil]): bool {.discardable.}

import android/os/Build as BuildModule
export BuildModule

var AndroidUtil_NULL_ACTIVITYValue: Activity
var AndroidUtil_NULL_ACTIVITYSet = false
var AndroidUtil_NULL_ACTIVITYFailed = false
proc NULL_ACTIVITY*(t: typedesc[AndroidUtil]): Activity =
    if not AndroidUtil_NULL_ACTIVITYSet:
        AndroidUtil_NULL_ACTIVITYSet = true
        try:
            AndroidUtil_NULL_ACTIVITYValue = newActivity()
        except JException:
            AndroidUtil_NULL_ACTIVITYFailed = true
            raise
    elif AndroidUtil_NULL_ACTIVITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidUtil")
    AndroidUtil_NULL_ACTIVITYValue

var AndroidUtil_versionValue: int32
var AndroidUtil_versionSet = false
var AndroidUtil_versionFailed = false
proc version*(t: typedesc[AndroidUtil]): int32 =
    if not AndroidUtil_versionSet:
        AndroidUtil_versionSet = true
        try:
            AndroidUtil_versionValue = jParseInt(Build.VERSION.SDK)
        except JException:
            AndroidUtil_versionFailed = true
            raise
    elif AndroidUtil_versionFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidUtil")
    AndroidUtil_versionValue


proc initAndroidUtil*(this: AndroidUtil) =
    discard

proc newAndroidUtil*(): AndroidUtil =
    result = jnewNamed(AndroidUtil(), "org.allbinary.AndroidUtil")
    initAndroidUtil(result)

proc isMemoryRestrictive*(t: typedesc[AndroidUtil]): bool {.discardable.} =
        if AndroidUtil.version < 30:
            return true
        return false

proc isAndroid*(t: typedesc[AndroidUtil]): bool {.discardable.} =
        return true

when defined(jStaticCheck):
    proc jStaticCheckAndroidUtil() {.used.} =
        discard AndroidUtil.isMemoryRestrictive()
        discard AndroidUtil.isAndroid()
        discard AndroidUtil.NULL_ACTIVITY
        discard AndroidUtil.version


when defined(jClinits):
    proc jclinitAndroidUtil*() =
        discard AndroidUtil.NULL_ACTIVITY
        discard AndroidUtil.version


