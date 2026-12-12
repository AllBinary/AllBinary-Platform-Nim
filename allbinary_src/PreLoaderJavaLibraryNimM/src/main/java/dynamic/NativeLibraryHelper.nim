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
# package dynamic

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule

type
    NativeLibraryHelper* = ref object of JObject
        library*: string

proc newNativeLibraryHelper*(library: string): NativeLibraryHelper
proc initNativeLibraryHelper*(this: NativeLibraryHelper, library: string)
method load*(this: NativeLibraryHelper) {.base.}



# Java field initializers run after the base initializer
proc initFieldsNativeLibraryHelper(this: NativeLibraryHelper) =
    
    discard

proc initNativeLibraryHelper*(this: NativeLibraryHelper, library: string) =
        this.initFieldsNativeLibraryHelper()
        this.library = library

proc newNativeLibraryHelper*(library: string): NativeLibraryHelper =
    result = jnewNamed(NativeLibraryHelper(), "dynamic.NativeLibraryHelper")
    initNativeLibraryHelper(result, library)

method load*(this: NativeLibraryHelper) {.base.} =
        System.loadLibrary(this.library)

