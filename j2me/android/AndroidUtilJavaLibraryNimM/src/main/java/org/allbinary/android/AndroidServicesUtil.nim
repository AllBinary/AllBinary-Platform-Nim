#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2019 AllBinary 
   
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
import java/util/List as ListModule
export ListModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    AndroidServicesUtil* = ref object of JObject
        logUtil*: LogUtil
        resourceUtil*: ResourceUtil
        SERVICE_LIMIT_MAX*: int32
        IS_SERVICE_RUNNING*: string
        SERVICE_NOT_FOUND_RUNNING*: string

proc newAndroidServicesUtil*(): AndroidServicesUtil
proc getInstance*(t: typedesc[AndroidServicesUtil]): AndroidServicesUtil {.discardable.}
method isServiceRunning*(this: AndroidServicesUtil, name: string): bool {.base, discardable.}

import android/app/ActivityManager as ActivityManagerModule
export ActivityManagerModule
import android/app/ActivityManager/RunningServiceInfo as RunningServiceInfoModule
export RunningServiceInfoModule
import android/content/ComponentName as ComponentNameModule
export ComponentNameModule
import android/content/Context as ContextModule
export ContextModule

var AndroidServicesUtil_instanceValue: AndroidServicesUtil
var AndroidServicesUtil_instanceSet = false
var AndroidServicesUtil_instanceFailed = false
proc instance*(t: typedesc[AndroidServicesUtil]): AndroidServicesUtil =
    if not AndroidServicesUtil_instanceSet:
        AndroidServicesUtil_instanceSet = true
        try:
            AndroidServicesUtil_instanceValue = newAndroidServicesUtil()
        except JException:
            AndroidServicesUtil_instanceFailed = true
            raise
    elif AndroidServicesUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidServicesUtil")
    AndroidServicesUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAndroidServicesUtil(this: AndroidServicesUtil) =
    this.logUtil = LogUtil.getInstance()
    this.resourceUtil = ResourceUtil.getInstance()
    this.SERVICE_LIMIT_MAX = 1000
    this.IS_SERVICE_RUNNING = "isServiceRunning"
    this.SERVICE_NOT_FOUND_RUNNING = "Service not found Running: "
    discard

proc initAndroidServicesUtil*(this: AndroidServicesUtil) =
    this.initFieldsAndroidServicesUtil()

proc newAndroidServicesUtil*(): AndroidServicesUtil =
    result = jnewNamed(AndroidServicesUtil(), "org.allbinary.android.AndroidServicesUtil")
    initAndroidServicesUtil(result)

proc getInstance*(t: typedesc[AndroidServicesUtil]): AndroidServicesUtil {.discardable.} =
        return AndroidServicesUtil.instance

method isServiceRunning*(this: AndroidServicesUtil, name: string): bool {.base, discardable.} =
        let activityManager: ActivityManager = ActivityManager(JObject(this.resourceUtil.getContext().getSystemService(Context.ACTIVITY_SERVICE)))
        let runningServicesList: List = activityManager.getRunningServices(this.SERVICE_LIMIT_MAX)
        var runningServiceInfo: RunningServiceInfo = nil
        var serviceComponent: ComponentName = nil
        var serviceName: string = ""
        let size: int32 = runningServicesList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                runningServiceInfo = RunningServiceInfo(JObject(runningServicesList.get(index)))
                serviceComponent = runningServiceInfo.service
                serviceName = serviceComponent.toString()
                if jIndexOf(serviceName, name) >= 0:
                    return true
        this.logUtil.putF(jstr(this.SERVICE_NOT_FOUND_RUNNING) & jstr(name), this, this.IS_SERVICE_RUNNING)
        return false

when defined(jStaticCheck):
    proc jStaticCheckAndroidServicesUtil() {.used.} =
        discard AndroidServicesUtil.getInstance()
        discard AndroidServicesUtil.instance


when defined(jClinits):
    proc jclinitAndroidServicesUtil*() =
        discard AndroidServicesUtil.instance


