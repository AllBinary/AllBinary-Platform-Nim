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
# package org.allbinary.logic.system.security

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    AbKeys* = ref object of JObject
        logUtil*: LogUtil

proc newAbKeys*(): AbKeys
proc initAbKeys*(this: AbKeys)
proc getInstance*(t: typedesc[AbKeys]): AbKeys {.discardable.}
method getKey*(this: AbKeys, abeClientInformation: AbeClientInformationInterface, keyName: string): string {.base, discardable.}

import org/allbinary/logic/system/security/licensing/AbeLicenseInterfaceFactory as AbeLicenseInterfaceFactoryModule
export AbeLicenseInterfaceFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule

var AbKeys_instanceValue: AbKeys
var AbKeys_instanceSet = false
var AbKeys_instanceFailed = false
proc instance*(t: typedesc[AbKeys]): AbKeys =
    if not AbKeys_instanceSet:
        AbKeys_instanceSet = true
        try:
            AbKeys_instanceValue = newAbKeys()
        except JException:
            AbKeys_instanceFailed = true
            raise
    elif AbKeys_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbKeys")
    AbKeys_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbKeys(this: AbKeys) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[AbKeys]): AbKeys {.discardable.} =
        return AbKeys.instance

proc initAbKeys*(this: AbKeys) =
        this.initFieldsAbKeys()
        discard

proc newAbKeys*(): AbKeys =
    result = jnewNamed(AbKeys(), "org.allbinary.logic.system.security.AbKeys")
    initAbKeys(result)

method getKey*(this: AbKeys, abeClientInformation: AbeClientInformationInterface, keyName: string): string {.base, discardable.} =
        try:
            this.logUtil.putF(jstr("Getting Key: ") & jstr(keyName), this, "getKey")
            if jCompareTo(keyName, "DirectX 8") == 0 or jCompareTo(keyName, "DirectX") == 0 or jCompareTo(keyName, "Low Level") == 0 or jCompareTo(keyName, "System Drivers") == 0:
                return "Temp For Input Library"
            return AbeLicenseInterfaceFactory.getInstance().getLicenseInstance(abeClientInformation).getKey(keyName)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                this.logUtil.put("Licensing Failure", this, "getKey()", e)
                raise newLicensingException("Unknown License Failure")

when defined(jStaticCheck):
    proc jStaticCheckAbKeys() {.used.} =
        discard AbKeys.getInstance()
        discard AbKeys.instance


when defined(jClinits):
    proc jclinitAbKeys*() =
        discard AbKeys.instance


