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
# package org.allbinary.emulator

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InitEmulatorFactory* = ref object of JObject
        initEmulator*: bool

proc newInitEmulatorFactory*(): InitEmulatorFactory
proc getInstance*(t: typedesc[InitEmulatorFactory]): InitEmulatorFactory {.discardable.}
method setInitEmulator*(this: InitEmulatorFactory, initEmulator: bool) {.base.}
method isInitEmulator*(this: InitEmulatorFactory): bool {.base, discardable.}


var InitEmulatorFactory_instanceValue: InitEmulatorFactory
var InitEmulatorFactory_instanceSet = false
var InitEmulatorFactory_instanceFailed = false
proc instance*(t: typedesc[InitEmulatorFactory]): InitEmulatorFactory =
    if not InitEmulatorFactory_instanceSet:
        InitEmulatorFactory_instanceSet = true
        try:
            InitEmulatorFactory_instanceValue = newInitEmulatorFactory()
        except JException:
            InitEmulatorFactory_instanceFailed = true
            raise
    elif InitEmulatorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitEmulatorFactory")
    InitEmulatorFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInitEmulatorFactory(this: InitEmulatorFactory) =
    this.initEmulator = false
    discard

proc initInitEmulatorFactory*(this: InitEmulatorFactory) =
    this.initFieldsInitEmulatorFactory()

proc newInitEmulatorFactory*(): InitEmulatorFactory =
    result = jnewNamed(InitEmulatorFactory(), "org.allbinary.emulator.InitEmulatorFactory")
    initInitEmulatorFactory(result)

proc getInstance*(t: typedesc[InitEmulatorFactory]): InitEmulatorFactory {.discardable.} =
        return InitEmulatorFactory.instance

method setInitEmulator*(this: InitEmulatorFactory, initEmulator: bool) {.base.} =
        this.initEmulator = initEmulator

method isInitEmulator*(this: InitEmulatorFactory): bool {.base, discardable.} =
        return this.initEmulator

when defined(jStaticCheck):
    proc jStaticCheckInitEmulatorFactory() {.used.} =
        discard InitEmulatorFactory.getInstance()
        discard InitEmulatorFactory.instance


when defined(jClinits):
    proc jclinitInitEmulatorFactory*() =
        discard InitEmulatorFactory.instance


