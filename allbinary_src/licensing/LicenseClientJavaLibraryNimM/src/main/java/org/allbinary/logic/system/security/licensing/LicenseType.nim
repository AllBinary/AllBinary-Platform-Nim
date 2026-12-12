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

type
    LicenseType* = ref object of JObject
        name*: string

proc newLicenseType*(name: string): LicenseType
proc initLicenseType*(this: LicenseType, name: string)
method setName*(this: LicenseType, name: string) {.base.}
method getName*(this: LicenseType): string {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsLicenseType(this: LicenseType) =
    this.name = ""
    discard

proc initLicenseType*(this: LicenseType, name: string) =
        this.initFieldsLicenseType()
        this.setName(name)

proc newLicenseType*(name: string): LicenseType =
    result = jnewNamed(LicenseType(), "org.allbinary.logic.system.security.licensing.LicenseType")
    initLicenseType(result, name)

method setName*(this: LicenseType, name: string) {.base.} =
        this.name = name

method getName*(this: LicenseType): string {.base, discardable.} =
        return this.name

