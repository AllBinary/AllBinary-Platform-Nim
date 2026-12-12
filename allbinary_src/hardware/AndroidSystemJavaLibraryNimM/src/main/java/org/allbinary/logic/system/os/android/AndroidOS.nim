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
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/os/GenericOperatingSystem as GenericOperatingSystemModule
export GenericOperatingSystemModule

type
    AndroidOS* = ref object of GenericOperatingSystem
        stringBuffer*: StringMaker
        DEVICE_ID*: string
        DEVICE_SOFTWARE_VERSION*: string
        LINE_1_NUMBER*: string
        OUYA*: string

proc newAndroidOS*(): AndroidOS
proc initAndroidOS*(this: AndroidOS)
method isOverScan*(this: AndroidOS): bool {.discardable.}
method getOverScanXPercent*(this: AndroidOS): int32 {.discardable.}
method getOverScanYPercent*(this: AndroidOS): int32 {.discardable.}
method toString*(this: AndroidOS): string {.discardable.}

import org/allbinary/android/AndroidInfoFactory as AndroidInfoFactoryModule
export AndroidInfoFactoryModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/system/os/android/AndroidSystemProperties as AndroidSystemPropertiesModule
export AndroidSystemPropertiesModule


# Java field initializers run after the base initializer
proc initFieldsAndroidOS(this: AndroidOS) =
    this.stringBuffer = newStringMaker()
    this.DEVICE_ID = "DeviceId"
    this.DEVICE_SOFTWARE_VERSION = "DeviceSoftwareVersion"
    this.LINE_1_NUMBER = "Line1Number"
    this.OUYA = "ouya"
    discard

proc initAndroidOS*(this: AndroidOS) =
        initGenericOperatingSystem(this)
        this.initFieldsAndroidOS()
        let SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        if SDK_VERSION > 10:
            this.scalable = true
        let properties: AndroidSystemProperties = AndroidSystemProperties.getInstance()
        let commonStrings: CommonSeps = CommonSeps.getInstance()
        this.stringBuffer.append(this.DEVICE_ID)
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getDeviceId())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append(this.DEVICE_SOFTWARE_VERSION)
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getDeviceSoftwareVersion())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append(this.LINE_1_NUMBER)
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getLine1Number())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("NetworkCountryIso")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getNetworkCountryIso())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("NetworkOperator")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getNetworkOperator())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("NetworkOperatorName")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getNetworkOperatorName())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("NetworkType")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.appendint(properties.getNetworkType())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("PhoneType")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.appendint(properties.getPhoneType())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("SimCountryIso")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getSimCountryIso())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("SimOperator")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getSimOperator())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("SimOperatorName")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getSimOperatorName())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("SimSerialNumber")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getSimSerialNumber())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("SubscriberId")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getSubscriberId())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("VoiceMailAlphaTag")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getVoiceMailAlphaTag())
        this.stringBuffer.append(commonStrings.SPACE)
        this.stringBuffer.append("VoiceMailNumber")
        this.stringBuffer.append(commonStrings.EQUALS)
        this.stringBuffer.append(properties.getVoiceMailNumber())
        this.stringBuffer.append(commonStrings.SPACE)

proc newAndroidOS*(): AndroidOS =
    result = jnewNamed(AndroidOS(), "org.allbinary.logic.system.os.android.AndroidOS")
    initAndroidOS(result)

method isOverScan*(this: AndroidOS): bool {.discardable.} =
        var properties: AndroidSystemProperties = AndroidSystemProperties.getInstance()
        if jIndexOf(properties.getDevice().toLowerCase(), this.OUYA) >= 0:
            return true
        return false

method getOverScanXPercent*(this: AndroidOS): int32 {.discardable.} =
        return 90

method getOverScanYPercent*(this: AndroidOS): int32 {.discardable.} =
        return 90

method toString*(this: AndroidOS): string {.discardable.} =
        var osBuffer: StringMaker = newStringMaker()
        osBuffer.append(procCall(GenericOperatingSystem(this).toString()))
        osBuffer.append(CommonSeps.getInstance().SPACE)
        osBuffer.append("Other System Info: \n")
        osBuffer.append(this.stringBuffer.toString())
        return osBuffer.toString()

when declared(newAndroidOSHook0):
    newAndroidOSHook0 = proc (): GenericOperatingSystem = newAndroidOS()

