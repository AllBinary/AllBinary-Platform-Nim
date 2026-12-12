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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule
import org/allbinary/logic/system/security/licensing/LicenseType as LicenseTypeModule
export LicenseTypeModule

type
    AbeNoLicense* = ref object of AbeLicenseInterface
        serverVector*: BasicArrayList

proc newAbeNoLicense*(): AbeNoLicense
proc initAbeNoLicense*(this: AbeNoLicense)
proc getInstance*(t: typedesc[AbeNoLicense]): AbeNoLicense {.discardable.}
method hasKey*(this: AbeNoLicense): bool {.discardable.}
method getKey*(this: AbeNoLicense, keyName: string): string {.discardable.}
method getLicenseId*(this: AbeNoLicense): string {.discardable.}
method getSpecial*(this: AbeNoLicense): string {.discardable.}
method getServers*(this: AbeNoLicense): BasicArrayList {.discardable.}
method isValid*(this: AbeNoLicense): bool {.discardable.}
method getLicenseType*(this: AbeNoLicense): LicenseType {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/system/security/licensing/LicenseTypeFactory as LicenseTypeFactoryModule
export LicenseTypeFactoryModule

var AbeNoLicense_abeNoLicenseValue: AbeNoLicense
var AbeNoLicense_abeNoLicenseSet = false
var AbeNoLicense_abeNoLicenseFailed = false
proc abeNoLicense*(t: typedesc[AbeNoLicense]): AbeNoLicense =
    if not AbeNoLicense_abeNoLicenseSet:
        AbeNoLicense_abeNoLicenseSet = true
        try:
            AbeNoLicense_abeNoLicenseValue = newAbeNoLicense()
        except JException:
            AbeNoLicense_abeNoLicenseFailed = true
            raise
    elif AbeNoLicense_abeNoLicenseFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbeNoLicense")
    AbeNoLicense_abeNoLicenseValue
proc `abeNoLicense=`*(t: typedesc[AbeNoLicense], value: AbeNoLicense) =
    AbeNoLicense_abeNoLicenseSet = true
    AbeNoLicense_abeNoLicenseValue = value


# Java field initializers run after the base initializer
proc initFieldsAbeNoLicense(this: AbeNoLicense) =
    this.serverVector = newBasicArrayListD()
    discard

proc initAbeNoLicense*(this: AbeNoLicense) =
        this.initFieldsAbeNoLicense()
        discard

proc newAbeNoLicense*(): AbeNoLicense =
    result = jnewNamed(AbeNoLicense(), "org.allbinary.logic.system.security.licensing.AbeNoLicense")
    initAbeNoLicense(result)

proc getInstance*(t: typedesc[AbeNoLicense]): AbeNoLicense {.discardable.} =
        return AbeNoLicense.abeNoLicense

method hasKey*(this: AbeNoLicense): bool {.discardable.} =
        return false

method getKey*(this: AbeNoLicense, keyName: string): string {.discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

method getLicenseId*(this: AbeNoLicense): string {.discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

method getSpecial*(this: AbeNoLicense): string {.discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

method getServers*(this: AbeNoLicense): BasicArrayList {.discardable.} =
        return this.serverVector

method isValid*(this: AbeNoLicense): bool {.discardable.} =
        return false

method getLicenseType*(this: AbeNoLicense): LicenseType {.discardable.} =
        return LicenseTypeFactory.getInstance().UNKNOWN

when defined(jStaticCheck):
    proc jStaticCheckAbeNoLicense() {.used.} =
        discard AbeNoLicense.getInstance()
        discard AbeNoLicense.abeNoLicense


when defined(jClinits):
    proc jclinitAbeNoLicense*() =
        discard AbeNoLicense.abeNoLicense


