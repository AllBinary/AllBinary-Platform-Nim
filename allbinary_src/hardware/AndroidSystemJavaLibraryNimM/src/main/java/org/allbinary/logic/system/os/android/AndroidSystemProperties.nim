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
# package org.allbinary.logic.system.os.android

{.warning[UnusedImport]: off.}
import allbinary_java
import android/content/Context as ContextModule
export ContextModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    AndroidSystemProperties* = ref object of JObject
        commonStrings*: CommonStrings

proc newAndroidSystemProperties*(context: Context): AndroidSystemProperties
proc initAndroidSystemProperties*(this: AndroidSystemProperties, context: Context)
proc getInstance*(t: typedesc[AndroidSystemProperties]): AndroidSystemProperties {.discardable.}
method getDeviceId*(this: AndroidSystemProperties): string {.base, discardable.}
method getDeviceSoftwareVersion*(this: AndroidSystemProperties): string {.base, discardable.}
method getLine1Number*(this: AndroidSystemProperties): string {.base, discardable.}
method getNetworkCountryIso*(this: AndroidSystemProperties): string {.base, discardable.}
method getNetworkOperator*(this: AndroidSystemProperties): string {.base, discardable.}
method getNetworkOperatorName*(this: AndroidSystemProperties): string {.base, discardable.}
method getSimCountryIso*(this: AndroidSystemProperties): string {.base, discardable.}
method getSimOperator*(this: AndroidSystemProperties): string {.base, discardable.}
method getSimOperatorName*(this: AndroidSystemProperties): string {.base, discardable.}
method getSimSerialNumber*(this: AndroidSystemProperties): string {.base, discardable.}
method getSubscriberId*(this: AndroidSystemProperties): string {.base, discardable.}
method getVoiceMailAlphaTag*(this: AndroidSystemProperties): string {.base, discardable.}
method getVoiceMailNumber*(this: AndroidSystemProperties): string {.base, discardable.}
method getNetworkType*(this: AndroidSystemProperties): int32 {.base, discardable.}
method getPhoneType*(this: AndroidSystemProperties): int32 {.base, discardable.}
method getBoard*(this: AndroidSystemProperties): string {.base, discardable.}
method getBrand*(this: AndroidSystemProperties): string {.base, discardable.}
method getDevice*(this: AndroidSystemProperties): string {.base, discardable.}
method getFingerprint*(this: AndroidSystemProperties): string {.base, discardable.}
method getHost*(this: AndroidSystemProperties): string {.base, discardable.}
method getId*(this: AndroidSystemProperties): string {.base, discardable.}
method getModel*(this: AndroidSystemProperties): string {.base, discardable.}
method getProduct*(this: AndroidSystemProperties): string {.base, discardable.}
method getTags*(this: AndroidSystemProperties): string {.base, discardable.}
method getTime*(this: AndroidSystemProperties): int64 {.base, discardable.}
method getType*(this: AndroidSystemProperties): string {.base, discardable.}
method getUser*(this: AndroidSystemProperties): string {.base, discardable.}

import android/os/Build as BuildModule
export BuildModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var AndroidSystemProperties_SINGLETONValue: AndroidSystemProperties
var AndroidSystemProperties_SINGLETONSet = false
var AndroidSystemProperties_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[AndroidSystemProperties]): AndroidSystemProperties =
    if not AndroidSystemProperties_SINGLETONSet:
        AndroidSystemProperties_SINGLETONSet = true
        try:
            AndroidSystemProperties_SINGLETONValue = newAndroidSystemProperties(ResourceUtil.getInstance().getContext())
        except JException:
            AndroidSystemProperties_SINGLETONFailed = true
            raise
    elif AndroidSystemProperties_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidSystemProperties")
    AndroidSystemProperties_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsAndroidSystemProperties(this: AndroidSystemProperties) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc getInstance*(t: typedesc[AndroidSystemProperties]): AndroidSystemProperties {.discardable.} =
        return AndroidSystemProperties.SINGLETON

proc initAndroidSystemProperties*(this: AndroidSystemProperties, context: Context) =
        this.initFieldsAndroidSystemProperties()
        discard

proc newAndroidSystemProperties*(context: Context): AndroidSystemProperties =
    result = jnewNamed(AndroidSystemProperties(), "org.allbinary.logic.system.os.android.AndroidSystemProperties")
    initAndroidSystemProperties(result, context)

method getDeviceId*(this: AndroidSystemProperties): string {.base, discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

method getDeviceSoftwareVersion*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getLine1Number*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getNetworkCountryIso*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getNetworkOperator*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getNetworkOperatorName*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getSimCountryIso*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getSimOperator*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getSimOperatorName*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getSimSerialNumber*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getSubscriberId*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getVoiceMailAlphaTag*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getVoiceMailNumber*(this: AndroidSystemProperties): string {.base, discardable.} =
        return this.commonStrings.DISABLE

method getNetworkType*(this: AndroidSystemProperties): int32 {.base, discardable.} =
        return -1

method getPhoneType*(this: AndroidSystemProperties): int32 {.base, discardable.} =
        return -1

method getBoard*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.BOARD

method getBrand*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.BRAND

method getDevice*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.DEVICE

method getFingerprint*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.FINGERPRINT

method getHost*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.HOST

method getId*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.ID

method getModel*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.MODEL

method getProduct*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.PRODUCT

method getTags*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.TAGS

method getTime*(this: AndroidSystemProperties): int64 {.base, discardable.} =
        return Build.TIME

method getType*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.TYPE

method getUser*(this: AndroidSystemProperties): string {.base, discardable.} =
        return Build.USER

when defined(jStaticCheck):
    proc jStaticCheckAndroidSystemProperties() {.used.} =
        discard AndroidSystemProperties.getInstance()
        discard AndroidSystemProperties.SINGLETON


when defined(jClinits):
    proc jclinitAndroidSystemProperties*() =
        discard AndroidSystemProperties.SINGLETON


