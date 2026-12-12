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
import java/lang/ClassLoader as ClassLoaderModule
export ClassLoaderModule

type
    NativeLibraryClassLoader* = ref object of ClassLoader
        message*: string

proc newNativeLibraryClassLoader*(parent: ClassLoader): NativeLibraryClassLoader
proc initNativeLibraryClassLoader*(this: NativeLibraryClassLoader, parent: ClassLoader)



# Java field initializers run after the base initializer
proc initFieldsNativeLibraryClassLoader(this: NativeLibraryClassLoader) =
    this.message = "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"
    discard

proc initNativeLibraryClassLoader*(this: NativeLibraryClassLoader, parent: ClassLoader) =
        initClassLoader(this, parent)
        this.initFieldsNativeLibraryClassLoader()

proc newNativeLibraryClassLoader*(parent: ClassLoader): NativeLibraryClassLoader =
    result = jnewNamed(NativeLibraryClassLoader(), "org.allbinary.logic.system.loader.NativeLibraryClassLoader")
    initNativeLibraryClassLoader(result, parent)

when declared(newNativeLibraryClassLoaderHook1):
    newNativeLibraryClassLoaderHook1 = proc (parent: ClassLoader): ClassLoader = newNativeLibraryClassLoader(parent)

