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
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/os/GenericOperatingSystem as GenericOperatingSystemModule
export GenericOperatingSystemModule

type
    AndroidOperatingSystemFactory* = ref object of JObject
        logUtil*: LogUtil
        tsUtil*: TsUtil

proc newAndroidOperatingSystemFactory*(): AndroidOperatingSystemFactory
proc initAndroidOperatingSystemFactory*(this: AndroidOperatingSystemFactory)
proc getInstance*(t: typedesc[AndroidOperatingSystemFactory]): AndroidOperatingSystemFactory {.discardable.}
method getOperatingSystemInstance*(this: AndroidOperatingSystemFactory): GenericOperatingSystem {.base, discardable.}

import org/allbinary/logic/system/os/NoOperatingSystem as NoOperatingSystemModule
export NoOperatingSystemModule
import org/allbinary/logic/system/os/OperatingSystems as OperatingSystemsModule
export OperatingSystemsModule
import org/allbinary/logic/system/os/SystemProperties as SystemPropertiesModule
export SystemPropertiesModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/system/os/android/AndroidOS as AndroidOSModule
export AndroidOSModule

var AndroidOperatingSystemFactory_instanceValue: AndroidOperatingSystemFactory
var AndroidOperatingSystemFactory_instanceSet = false
var AndroidOperatingSystemFactory_instanceFailed = false
proc instance*(t: typedesc[AndroidOperatingSystemFactory]): AndroidOperatingSystemFactory =
    if not AndroidOperatingSystemFactory_instanceSet:
        AndroidOperatingSystemFactory_instanceSet = true
        try:
            AndroidOperatingSystemFactory_instanceValue = newAndroidOperatingSystemFactory()
        except JException:
            AndroidOperatingSystemFactory_instanceFailed = true
            raise
    elif AndroidOperatingSystemFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidOperatingSystemFactory")
    AndroidOperatingSystemFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAndroidOperatingSystemFactory(this: AndroidOperatingSystemFactory) =
    this.logUtil = LogUtil.getInstance()
    this.tsUtil = TsUtil.getInstance()
    discard

proc getInstance*(t: typedesc[AndroidOperatingSystemFactory]): AndroidOperatingSystemFactory {.discardable.} =
        return AndroidOperatingSystemFactory.instance

proc initAndroidOperatingSystemFactory*(this: AndroidOperatingSystemFactory) =
        this.initFieldsAndroidOperatingSystemFactory()
        discard

proc newAndroidOperatingSystemFactory*(): AndroidOperatingSystemFactory =
    result = jnewNamed(AndroidOperatingSystemFactory(), "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory")
    initAndroidOperatingSystemFactory(result)

method getOperatingSystemInstance*(this: AndroidOperatingSystemFactory): GenericOperatingSystem {.base, discardable.} =
        try:
            var GenericOperatingSystem: GenericOperatingSystem = nil
            let systemProperties: SystemProperties = SystemProperties.getInstance()
            var osName: string = systemProperties.getName()
            if this.tsUtil.compareTo(osName, OperatingSystems.getInstance().ANDROID) == 0:
                GenericOperatingSystem = newAndroidOS()
                discard
            else:
                if OperatingSystems.getInstance().isUnknownSpecificOSAllowed():
                    GenericOperatingSystem = newAndroidOS()
                    discard
                else:
                    raise newJException("Exception", jstr("Specific Android OS Not Supported: ") & jstr(osName))
            return GenericOperatingSystem
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put("Failed to get OperatingSystem returning NoOperatingSystem", this, commonStrings.GET_INSTANCE, e)
            return NoOperatingSystem.NO_OPERATING_SYSTEMStatic

when defined(jStaticCheck):
    proc jStaticCheckAndroidOperatingSystemFactory() {.used.} =
        discard AndroidOperatingSystemFactory.getInstance()
        discard AndroidOperatingSystemFactory.instance


when defined(jClinits):
    proc jclinitAndroidOperatingSystemFactory*() =
        discard AndroidOperatingSystemFactory.instance


