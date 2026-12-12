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
# package org.allbinary.logic.system.hardware

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/os/GenericOperatingSystem as GenericOperatingSystemModule
export GenericOperatingSystemModule
import org/allbinary/logic/system/hardware/HardwareInterface as HardwareInterfaceModule
export HardwareInterfaceModule

type
    HardwareFactory* = ref object of JObject
        logUtil*: LogUtil
        tsUtil*: TsUtil

proc newHardwareFactory*(): HardwareFactory
proc initHardwareFactory*(this: HardwareFactory)
proc getInstance*(t: typedesc[HardwareFactory]): HardwareFactory {.discardable.}
method getInstance*(this: HardwareFactory, os: GenericOperatingSystem): HardwareInterface {.base, discardable.}

import org/allbinary/logic/system/hardware/android/AndroidHardware as AndroidHardwareModule
export AndroidHardwareModule
import org/allbinary/logic/system/os/OperatingSystems as OperatingSystemsModule
export OperatingSystemsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/system/hardware/NoHardware as NoHardwareModule
export NoHardwareModule

var HardwareFactory_instanceValue: HardwareFactory
var HardwareFactory_instanceSet = false
var HardwareFactory_instanceFailed = false
proc instance*(t: typedesc[HardwareFactory]): HardwareFactory =
    if not HardwareFactory_instanceSet:
        HardwareFactory_instanceSet = true
        try:
            HardwareFactory_instanceValue = newHardwareFactory()
        except JException:
            HardwareFactory_instanceFailed = true
            raise
    elif HardwareFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HardwareFactory")
    HardwareFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHardwareFactory(this: HardwareFactory) =
    this.logUtil = LogUtil.getInstance()
    this.tsUtil = TsUtil.getInstance()
    discard

proc getInstance*(t: typedesc[HardwareFactory]): HardwareFactory {.discardable.} =
        return HardwareFactory.instance

proc initHardwareFactory*(this: HardwareFactory) =
        this.initFieldsHardwareFactory()
        discard

proc newHardwareFactory*(): HardwareFactory =
    result = jnewNamed(HardwareFactory(), "org.allbinary.logic.system.hardware.HardwareFactory")
    initHardwareFactory(result)

method getInstance*(this: HardwareFactory, os: GenericOperatingSystem): HardwareInterface {.base, discardable.} =
        try:
            let operatingSystems: OperatingSystems = OperatingSystems.getInstance()
            if this.tsUtil.compareTo(os.getName(), operatingSystems.ANDROID) == 0:
                return newAndroidHardware()
            elif this.tsUtil.compareTo(os.getName(), operatingSystems.HARMONY) == 0:
                return newAndroidHardware()
            raise newJException("Exception", jstr("No Hardware Imp for: ") & jstr(os.getName()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put("Ignoring Exception Returning NoHardware", this, commonStrings.GET_INSTANCE, e)
            return newNoHardware()

when defined(jStaticCheck):
    proc jStaticCheckHardwareFactory() {.used.} =
        discard HardwareFactory.getInstance()
        discard HardwareFactory.instance


when defined(jClinits):
    proc jclinitHardwareFactory*() =
        discard HardwareFactory.instance


