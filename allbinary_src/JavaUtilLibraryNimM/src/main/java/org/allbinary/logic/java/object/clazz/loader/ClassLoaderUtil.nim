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
# package org.allbinary.logic.java.anyType.clazz.loader

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
export ClassLoaderModule

type
    ClassLoaderUtil* = ref object of JObject

proc newClassLoaderUtil*(): ClassLoaderUtil
proc initClassLoaderUtil*(this: ClassLoaderUtil)
proc getName*(t: typedesc[ClassLoaderUtil], anyType: JObject): string {.discardable.}



proc initClassLoaderUtil*(this: ClassLoaderUtil) =
        discard
        discard

proc newClassLoaderUtil*(): ClassLoaderUtil =
    result = jnewNamed(ClassLoaderUtil(), "org.allbinary.logic.java.anyType.clazz.loader.ClassLoaderUtil")
    initClassLoaderUtil(result)

proc getName*(t: typedesc[ClassLoaderUtil], anyType: JObject): string {.discardable.} =
        var classLoader: ClassLoader = jClassName(anyType).getClassLoader()
        if (not jIsNil(classLoader)):
            return jstr("ClassLoader: ") & jstr(jClassName(classLoader))
        raise newJException("Exception", "Unable to get ClassLoader")

when defined(jStaticCheck):
    proc jStaticCheckClassLoaderUtil() {.used.} =
        discard ClassLoaderUtil.getName(default(JObject))


