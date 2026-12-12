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
# package org.allbinary.android

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule

type
    AndroidInfoFactory* = ref object of JObject
        version*: int32

proc newAndroidInfoFactory*(): AndroidInfoFactory
proc getInstance*(t: typedesc[AndroidInfoFactory]): AndroidInfoFactory {.discardable.}
method getVersion*(this: AndroidInfoFactory): int32 {.base, discardable.}

import android/os/Build as BuildModule
export BuildModule

var AndroidInfoFactory_instanceValue: AndroidInfoFactory
var AndroidInfoFactory_instanceSet = false
var AndroidInfoFactory_instanceFailed = false
proc instance*(t: typedesc[AndroidInfoFactory]): AndroidInfoFactory =
    if not AndroidInfoFactory_instanceSet:
        AndroidInfoFactory_instanceSet = true
        try:
            AndroidInfoFactory_instanceValue = newAndroidInfoFactory()
        except JException:
            AndroidInfoFactory_instanceFailed = true
            raise
    elif AndroidInfoFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidInfoFactory")
    AndroidInfoFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAndroidInfoFactory(this: AndroidInfoFactory) =
    this.version = jParseInt(Build.VERSION.SDK)
    discard

proc initAndroidInfoFactory*(this: AndroidInfoFactory) =
    this.initFieldsAndroidInfoFactory()

proc newAndroidInfoFactory*(): AndroidInfoFactory =
    result = jnewNamed(AndroidInfoFactory(), "org.allbinary.android.AndroidInfoFactory")
    initAndroidInfoFactory(result)

proc getInstance*(t: typedesc[AndroidInfoFactory]): AndroidInfoFactory {.discardable.} =
        return AndroidInfoFactory.instance

method getVersion*(this: AndroidInfoFactory): int32 {.base, discardable.} =
        return this.version

when defined(jStaticCheck):
    proc jStaticCheckAndroidInfoFactory() {.used.} =
        discard AndroidInfoFactory.getInstance()
        discard AndroidInfoFactory.instance


when defined(jClinits):
    proc jclinitAndroidInfoFactory*() =
        discard AndroidInfoFactory.instance


