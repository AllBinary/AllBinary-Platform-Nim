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
# package org.allbinary.logic.system.loader

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SecuredNativeLibraryInterface* = ref object of JObject

proc newSecuredNativeLibraryInterface*(): SecuredNativeLibraryInterface = SecuredNativeLibraryInterface()



method load*(this: SecuredNativeLibraryInterface) {.base.} =
        raise newJException("AbstractMethodError", "load")

method unload*(this: SecuredNativeLibraryInterface) {.base.} =
        raise newJException("AbstractMethodError", "unload")

method unlock*(this: SecuredNativeLibraryInterface, key: string): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "unlock")

method getLibraryName*(this: SecuredNativeLibraryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLibraryName")

method getName*(this: SecuredNativeLibraryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

