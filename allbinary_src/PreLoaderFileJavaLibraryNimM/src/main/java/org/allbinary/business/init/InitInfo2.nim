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
# package org.allbinary.business.init

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    InitInfo2* = ref object of JObject
        directory*: Directory

proc newInitInfo2*(): InitInfo2
proc getInstance*(t: typedesc[InitInfo2]): InitInfo2 {.discardable.}
method isTestHtmlPathValid*(this: InitInfo2, value: AbPath): bool {.base, discardable.}
method isMainPathValid*(this: InitInfo2, value: AbPath): bool {.base, discardable.}


var InitInfo2_instanceValue: InitInfo2
var InitInfo2_instanceSet = false
var InitInfo2_instanceFailed = false
proc instance*(t: typedesc[InitInfo2]): InitInfo2 =
    if not InitInfo2_instanceSet:
        InitInfo2_instanceSet = true
        try:
            InitInfo2_instanceValue = newInitInfo2()
        except JException:
            InitInfo2_instanceFailed = true
            raise
    elif InitInfo2_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitInfo2")
    InitInfo2_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInitInfo2(this: InitInfo2) =
    this.directory = Directory.getInstance()
    discard

proc initInitInfo2*(this: InitInfo2) =
    this.initFieldsInitInfo2()

proc newInitInfo2*(): InitInfo2 =
    result = jnewNamed(InitInfo2(), "org.allbinary.business.init.InitInfo2")
    initInitInfo2(result)

proc getInstance*(t: typedesc[InitInfo2]): InitInfo2 {.discardable.} =
        return InitInfo2.instance

method isTestHtmlPathValid*(this: InitInfo2, value: AbPath): bool {.base, discardable.} =
        return this.directory.create(value)

method isMainPathValid*(this: InitInfo2, value: AbPath): bool {.base, discardable.} =
        return this.directory.create(value)

when defined(jStaticCheck):
    proc jStaticCheckInitInfo2() {.used.} =
        discard InitInfo2.getInstance()
        discard InitInfo2.instance


when defined(jClinits):
    proc jclinitInitInfo2*() =
        discard InitInfo2.instance


