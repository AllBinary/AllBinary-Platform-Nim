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
# package org.allbinary.init

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
export ClassLoaderModule

type
    NoLicense* = ref object of JObject

proc newNoLicense*(): NoLicense
proc initNoLicense*(this: NoLicense)
proc init*(t: typedesc[NoLicense], classLoader: ClassLoader, pathString: string)

import org/allbinary/globals/Globals as GlobalsModule
export GlobalsModule


proc initNoLicense*(this: NoLicense) =
        discard
        discard

proc newNoLicense*(): NoLicense =
    result = jnewNamed(NoLicense(), "org.allbinary.init.NoLicense")
    initNoLicense(result)

proc init*(t: typedesc[NoLicense], classLoader: ClassLoader, pathString: string) =
        Globals.init(classLoader, pathString)

when defined(jStaticCheck):
    proc jStaticCheckNoLicense() {.used.} =
        NoLicense.init(default(ClassLoader), default(string))


