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
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule

type
    LicenseInterfaceSingleton* = ref object of JObject

proc newLicenseInterfaceSingleton*(): LicenseInterfaceSingleton
proc getInstance*(t: typedesc[LicenseInterfaceSingleton]): AbeLicenseInterface {.discardable.}
proc init*(t: typedesc[LicenseInterfaceSingleton], licenseInterface: AbeLicenseInterface)

import org/allbinary/logic/system/security/licensing/AbeNoLicense as AbeNoLicenseModule
export AbeNoLicenseModule

var LicenseInterfaceSingleton_licenseInterfaceValue: AbeLicenseInterface
var LicenseInterfaceSingleton_licenseInterfaceSet = false
var LicenseInterfaceSingleton_licenseInterfaceFailed = false
proc licenseInterface*(t: typedesc[LicenseInterfaceSingleton]): AbeLicenseInterface =
    if not LicenseInterfaceSingleton_licenseInterfaceSet:
        LicenseInterfaceSingleton_licenseInterfaceSet = true
        try:
            LicenseInterfaceSingleton_licenseInterfaceValue = AbeNoLicense.getInstance()
        except JException:
            LicenseInterfaceSingleton_licenseInterfaceFailed = true
            raise
    elif LicenseInterfaceSingleton_licenseInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LicenseInterfaceSingleton")
    LicenseInterfaceSingleton_licenseInterfaceValue
proc `licenseInterface=`*(t: typedesc[LicenseInterfaceSingleton], value: AbeLicenseInterface) =
    LicenseInterfaceSingleton_licenseInterfaceSet = true
    LicenseInterfaceSingleton_licenseInterfaceValue = value


proc initLicenseInterfaceSingleton*(this: LicenseInterfaceSingleton) =
    discard

proc newLicenseInterfaceSingleton*(): LicenseInterfaceSingleton =
    result = jnewNamed(LicenseInterfaceSingleton(), "org.allbinary.logic.system.security.licensing.LicenseInterfaceSingleton")
    initLicenseInterfaceSingleton(result)

proc getInstance*(t: typedesc[LicenseInterfaceSingleton]): AbeLicenseInterface {.discardable.} =
        return LicenseInterfaceSingleton.licenseInterface

proc init*(t: typedesc[LicenseInterfaceSingleton], licenseInterface: AbeLicenseInterface) =
        if (not jIsNil(licenseInterface)):
            LicenseInterfaceSingleton.licenseInterface = licenseInterface

when defined(jStaticCheck):
    proc jStaticCheckLicenseInterfaceSingleton() {.used.} =
        discard LicenseInterfaceSingleton.getInstance()
        LicenseInterfaceSingleton.init(default(AbeLicenseInterface))
        discard LicenseInterfaceSingleton.licenseInterface


when defined(jClinits):
    proc jclinitLicenseInterfaceSingleton*() =
        discard LicenseInterfaceSingleton.licenseInterface


