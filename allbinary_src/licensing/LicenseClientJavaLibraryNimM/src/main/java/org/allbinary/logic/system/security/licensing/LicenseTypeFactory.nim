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
# package org.allbinary.logic.system.security.licensing

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/security/licensing/LicenseType as LicenseTypeModule
export LicenseTypeModule

type
    LicenseTypeFactory* = ref object of JObject
        UNKNOWN*: LicenseType
        DEMO*: LicenseType
        NORMAL*: LicenseType

proc newLicenseTypeFactory*(): LicenseTypeFactory
proc getInstance*(t: typedesc[LicenseTypeFactory]): LicenseTypeFactory {.discardable.}
method getInstance*(this: LicenseTypeFactory, name: string): LicenseType {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var LicenseTypeFactory_instanceValue: LicenseTypeFactory
var LicenseTypeFactory_instanceSet = false
var LicenseTypeFactory_instanceFailed = false
proc instance*(t: typedesc[LicenseTypeFactory]): LicenseTypeFactory =
    if not LicenseTypeFactory_instanceSet:
        LicenseTypeFactory_instanceSet = true
        try:
            LicenseTypeFactory_instanceValue = newLicenseTypeFactory()
        except JException:
            LicenseTypeFactory_instanceFailed = true
            raise
    elif LicenseTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LicenseTypeFactory")
    LicenseTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLicenseTypeFactory(this: LicenseTypeFactory) =
    this.UNKNOWN = newLicenseType(CommonStrings.getInstance().UNKNOWN)
    this.DEMO = newLicenseType("Demo")
    this.NORMAL = newLicenseType("Normal")
    discard

proc initLicenseTypeFactory*(this: LicenseTypeFactory) =
    this.initFieldsLicenseTypeFactory()

proc newLicenseTypeFactory*(): LicenseTypeFactory =
    result = jnewNamed(LicenseTypeFactory(), "org.allbinary.logic.system.security.licensing.LicenseTypeFactory")
    initLicenseTypeFactory(result)

proc getInstance*(t: typedesc[LicenseTypeFactory]): LicenseTypeFactory {.discardable.} =
        return LicenseTypeFactory.instance

method getInstance*(this: LicenseTypeFactory, name: string): LicenseType {.base, discardable.} =
        if this.DEMO.getName().compareTo(name) == 0:
            return this.DEMO
        elif this.NORMAL.getName().compareTo(name) == 0:
            return this.NORMAL
        return this.UNKNOWN

when defined(jStaticCheck):
    proc jStaticCheckLicenseTypeFactory() {.used.} =
        discard LicenseTypeFactory.getInstance()
        discard LicenseTypeFactory.instance


when defined(jClinits):
    proc jclinitLicenseTypeFactory*() =
        discard LicenseTypeFactory.instance


