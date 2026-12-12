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
import java/lang/System as SystemModule
export SystemModule
import java/lang/ClassLoader as ClassLoaderModule
export ClassLoaderModule
import java/lang/reflect/Constructor as ConstructorModule
export ConstructorModule
import java/lang/reflect/Method as MethodModule
export MethodModule

type
    NativeLibraryHelperWrapper* = ref object of JObject
        libraryName*: string
        loader*: ClassLoader
        anyType*: JObject

proc newNativeLibraryHelperWrapper*(libraryName: string): NativeLibraryHelperWrapper
proc initNativeLibraryHelperWrapper*(this: NativeLibraryHelperWrapper, libraryName: string)
method load*(this: NativeLibraryHelperWrapper) {.base.}
method unload*(this: NativeLibraryHelperWrapper) {.base.}
method toString*(this: NativeLibraryHelperWrapper): string {.discardable.}
method getLibraryName*(this: NativeLibraryHelperWrapper): string {.base, discardable.}
method setLibraryName*(this: NativeLibraryHelperWrapper, libraryName: string) {.base.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/system/loader/NativeLibraryClassLoader as NativeLibraryClassLoaderModule
export NativeLibraryClassLoaderModule


# Java field initializers run after the base initializer
proc initFieldsNativeLibraryHelperWrapper(this: NativeLibraryHelperWrapper) =
    this.libraryName = ""
    
    
    discard

proc initNativeLibraryHelperWrapper*(this: NativeLibraryHelperWrapper, libraryName: string) =
        this.initFieldsNativeLibraryHelperWrapper()
        this.setLibraryName(libraryName)

proc newNativeLibraryHelperWrapper*(libraryName: string): NativeLibraryHelperWrapper =
    result = jnewNamed(NativeLibraryHelperWrapper(), "org.allbinary.logic.system.loader.NativeLibraryHelperWrapper")
    initNativeLibraryHelperWrapper(result, libraryName)

method load*(this: NativeLibraryHelperWrapper) {.base.} =
        var params: JArray[JObject] = newJArray[JObject](1, default(JObject))
        params[0] = this.getLibraryName()
        var classes: JArray[string] = newJArray[system.string](1, "")
        classes[0] = jClassName(this.getLibraryName())
        this.loader = newNativeLibraryClassLoader(jClassName(this).getClassLoader())
        var myClass: string = this.loader.loadClass("dynamic.NativeLibraryHelper")
        var constructor: Constructor = myClass.getConstructor(classes)
        this.anyType = constructor.newInstance(params)
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        var `method`: Method = jClassName(this.anyType).getMethod(commonStrings.LOAD, nil)
        `method`.invoke(this.anyType, nil)

method unload*(this: NativeLibraryHelperWrapper) {.base.} =
        this.anyType = nil
        this.loader = nil
        System.gc()
        System.gc()

method toString*(this: NativeLibraryHelperWrapper): string {.discardable.} =
        return jstr("Library: ") & jstr(this.getLibraryName())

method getLibraryName*(this: NativeLibraryHelperWrapper): string {.base, discardable.} =
        return this.libraryName

method setLibraryName*(this: NativeLibraryHelperWrapper, libraryName: string) {.base.} =
        this.libraryName = libraryName

