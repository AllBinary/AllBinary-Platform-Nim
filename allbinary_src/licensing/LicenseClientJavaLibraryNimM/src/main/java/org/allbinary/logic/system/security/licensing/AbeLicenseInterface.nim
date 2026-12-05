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
import org/allbinary/logic/system/security/licensing/LicenseType as LicenseTypeModule
export LicenseTypeModule

type
    AbeLicenseInterface* = ref object of JObject

proc newAbeLicenseInterface*(): AbeLicenseInterface = AbeLicenseInterface()



method hasKey*(this: AbeLicenseInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "hasKey")

method getKey*(this: AbeLicenseInterface, keyName: string): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getKey")

method getLicenseId*(this: AbeLicenseInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLicenseId")

method getServers*(this: AbeLicenseInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServers")

method getSpecial*(this: AbeLicenseInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial")

method getLicenseType*(this: AbeLicenseInterface): LicenseType {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLicenseType")

method isValid*(this: AbeLicenseInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isValid")

method toString*(this: AbeLicenseInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")

