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
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/system/loader/NativeLibraryHelperWrapper as NativeLibraryHelperWrapperModule
export NativeLibraryHelperWrapperModule
import org/allbinary/logic/system/loader/SecuredNativeLibraryInterface as SecuredNativeLibraryInterfaceModule
export SecuredNativeLibraryInterfaceModule

type
    SecuredNativeLibraryHelperWrapper* = ref object of NativeLibraryHelperWrapper
        securedNativeLibraryInterface*: SecuredNativeLibraryInterface

proc newSecuredNativeLibraryHelperWrapper*(securedNativeLibraryInterface: SecuredNativeLibraryInterface): SecuredNativeLibraryHelperWrapper
proc initSecuredNativeLibraryHelperWrapper*(this: SecuredNativeLibraryHelperWrapper, securedNativeLibraryInterface: SecuredNativeLibraryInterface)
method unlock*(this: SecuredNativeLibraryHelperWrapper, abeClientInformation: AbeClientInformationInterface): bool {.base, discardable.}

import org/allbinary/logic/system/security/AbKeys as AbKeysModule
export AbKeysModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


# Java field initializers run after the base initializer
proc initFieldsSecuredNativeLibraryHelperWrapper(this: SecuredNativeLibraryHelperWrapper) =
    
    discard

proc initSecuredNativeLibraryHelperWrapper*(this: SecuredNativeLibraryHelperWrapper, securedNativeLibraryInterface: SecuredNativeLibraryInterface) =
        initNativeLibraryHelperWrapper(this, securedNativeLibraryInterface.getLibraryName())
        this.initFieldsSecuredNativeLibraryHelperWrapper()
        this.securedNativeLibraryInterface = securedNativeLibraryInterface

proc newSecuredNativeLibraryHelperWrapper*(securedNativeLibraryInterface: SecuredNativeLibraryInterface): SecuredNativeLibraryHelperWrapper =
    result = jnewNamed(SecuredNativeLibraryHelperWrapper(), "org.allbinary.logic.system.loader.SecuredNativeLibraryHelperWrapper")
    initSecuredNativeLibraryHelperWrapper(result, securedNativeLibraryInterface)

method unlock*(this: SecuredNativeLibraryHelperWrapper, abeClientInformation: AbeClientInformationInterface): bool {.base, discardable.} =
        return this.securedNativeLibraryInterface.unlock(AbKeys.getInstance().getKey(abeClientInformation, this.securedNativeLibraryInterface.getName()))

when declared(newSecuredNativeLibraryHelperWrapperHook1):
    newSecuredNativeLibraryHelperWrapperHook1 = proc (securedNativeLibraryInterface: SecuredNativeLibraryInterface): NativeLibraryHelperWrapper = newSecuredNativeLibraryHelperWrapper(securedNativeLibraryInterface)

