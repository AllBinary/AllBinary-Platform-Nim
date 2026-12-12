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
# package org.allbinary.logic.system.os

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/os/GenericOperatingSystem as GenericOperatingSystemModule
export GenericOperatingSystemModule

type
    OperatingSystemFactory* = ref object of JObject
        logUtil*: LogUtil
        genericOperatingSystem*: GenericOperatingSystem
        hasDetected*: bool

proc newOperatingSystemFactory*(): OperatingSystemFactory
proc initOperatingSystemFactory*(this: OperatingSystemFactory)
proc getInstance*(t: typedesc[OperatingSystemFactory]): OperatingSystemFactory {.discardable.}
method getOperatingSystemInstance*(this: OperatingSystemFactory): GenericOperatingSystem {.base, discardable.}

import org/allbinary/logic/system/os/android/AndroidOperatingSystemFactory as AndroidOperatingSystemFactoryModule
export AndroidOperatingSystemFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/system/os/NoOperatingSystem as NoOperatingSystemModule
export NoOperatingSystemModule
import org/allbinary/logic/system/os/SystemProperties as SystemPropertiesModule
export SystemPropertiesModule
import org/allbinary/logic/system/os/OperatingSystems as OperatingSystemsModule
export OperatingSystemsModule

var OperatingSystemFactory_instanceValue: OperatingSystemFactory
var OperatingSystemFactory_instanceSet = false
var OperatingSystemFactory_instanceFailed = false
proc instance*(t: typedesc[OperatingSystemFactory]): OperatingSystemFactory =
    if not OperatingSystemFactory_instanceSet:
        OperatingSystemFactory_instanceSet = true
        try:
            OperatingSystemFactory_instanceValue = newOperatingSystemFactory()
        except JException:
            OperatingSystemFactory_instanceFailed = true
            raise
    elif OperatingSystemFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OperatingSystemFactory")
    OperatingSystemFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOperatingSystemFactory(this: OperatingSystemFactory) =
    this.logUtil = LogUtil.getInstance()
    this.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEMStatic
    this.hasDetected = false
    discard

proc getInstance*(t: typedesc[OperatingSystemFactory]): OperatingSystemFactory {.discardable.} =
        return OperatingSystemFactory.instance

proc initOperatingSystemFactory*(this: OperatingSystemFactory) =
        this.initFieldsOperatingSystemFactory()
        discard

proc newOperatingSystemFactory*(): OperatingSystemFactory =
    result = jnewNamed(OperatingSystemFactory(), "org.allbinary.logic.system.os.OperatingSystemFactory")
    initOperatingSystemFactory(result)

method getOperatingSystemInstance*(this: OperatingSystemFactory): GenericOperatingSystem {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            let systemProperties: SystemProperties = SystemProperties.getInstance()
            var osName: string = systemProperties.getName()
            if (not this.hasDetected):
                this.hasDetected = true
                if jIndexOf(osName, OperatingSystems.getInstance().ANDROID) >= 0:
                    this.logUtil.putF("Found a Android OS", this, commonStrings.GET_INSTANCE)
                    this.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance().getOperatingSystemInstance()
                    this.logUtil.putF(newStringMaker().append("Operating System Info: ").append(this.genericOperatingSystem.toString()).toString(), this, commonStrings.GET_INSTANCE)
                    discard
                elif jIndexOf(osName, OperatingSystems.getInstance().HARMONY) >= 0:
                    this.logUtil.putF("Found a Harmony OS", this, commonStrings.GET_INSTANCE)
                    this.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance().getOperatingSystemInstance()
                    this.logUtil.putF(newStringMaker().append("Operating System Info: ").append(this.genericOperatingSystem.toString()).toString(), this, commonStrings.GET_INSTANCE)
                    discard
                else:
                    raise newJException("Exception", newStringMaker().append("OS Not Supported: ").append(osName).toString())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEMStatic
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
        return this.genericOperatingSystem

when defined(jStaticCheck):
    proc jStaticCheckOperatingSystemFactory() {.used.} =
        discard OperatingSystemFactory.getInstance()
        discard OperatingSystemFactory.instance


when defined(jClinits):
    proc jclinitOperatingSystemFactory*() =
        discard OperatingSystemFactory.instance


