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
# package org.allbinary.logic.system.os

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/os/GenericOperatingSystem as GenericOperatingSystemModule
export GenericOperatingSystemModule

type
    NoOperatingSystem* = ref object of GenericOperatingSystem

proc newNoOperatingSystem*(): NoOperatingSystem
proc initNoOperatingSystem*(this: NoOperatingSystem)


var NoOperatingSystem_NO_OPERATING_SYSTEMStaticValue: GenericOperatingSystem
var NoOperatingSystem_NO_OPERATING_SYSTEMStaticSet = false
var NoOperatingSystem_NO_OPERATING_SYSTEMStaticFailed = false
proc NO_OPERATING_SYSTEMStatic*(t: typedesc[NoOperatingSystem]): GenericOperatingSystem =
    if not NoOperatingSystem_NO_OPERATING_SYSTEMStaticSet:
        NoOperatingSystem_NO_OPERATING_SYSTEMStaticSet = true
        try:
            NoOperatingSystem_NO_OPERATING_SYSTEMStaticValue = newGenericOperatingSystem()
        except JException:
            NoOperatingSystem_NO_OPERATING_SYSTEMStaticFailed = true
            raise
    elif NoOperatingSystem_NO_OPERATING_SYSTEMStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NoOperatingSystem")
    NoOperatingSystem_NO_OPERATING_SYSTEMStaticValue


proc initNoOperatingSystem*(this: NoOperatingSystem) =
        initGenericOperatingSystem(this)
        discard
        discard

proc newNoOperatingSystem*(): NoOperatingSystem =
    result = jnewNamed(NoOperatingSystem(), "org.allbinary.logic.system.os.NoOperatingSystem")
    initNoOperatingSystem(result)

when defined(jStaticCheck):
    proc jStaticCheckNoOperatingSystem() {.used.} =
        discard NoOperatingSystem.NO_OPERATING_SYSTEMStatic


when defined(jClinits):
    proc jclinitNoOperatingSystem*() =
        discard NoOperatingSystem.NO_OPERATING_SYSTEMStatic


when declared(newNoOperatingSystemHook0):
    newNoOperatingSystemHook0 = proc (): GenericOperatingSystem = newNoOperatingSystem()

