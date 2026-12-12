#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.thread

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/thread/ABRunnable as ABRunnableModule
export ABRunnableModule

type
    NullABRunnable* = ref object of ABRunnable

proc newNullABRunnable*(): NullABRunnable
proc getInstance*(t: typedesc[NullABRunnable]): NullABRunnable {.discardable.}
method isRunning*(this: NullABRunnable): bool {.discardable.}


var NullABRunnable_instanceValue: NullABRunnable
var NullABRunnable_instanceSet = false
var NullABRunnable_instanceFailed = false
proc instance*(t: typedesc[NullABRunnable]): NullABRunnable =
    if not NullABRunnable_instanceSet:
        NullABRunnable_instanceSet = true
        try:
            NullABRunnable_instanceValue = newNullABRunnable()
        except JException:
            NullABRunnable_instanceFailed = true
            raise
    elif NullABRunnable_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullABRunnable")
    NullABRunnable_instanceValue


proc initNullABRunnable*(this: NullABRunnable) =
    initABRunnable(this)

proc newNullABRunnable*(): NullABRunnable =
    result = jnewNamed(NullABRunnable(), "org.allbinary.thread.NullABRunnable")
    initNullABRunnable(result)

proc getInstance*(t: typedesc[NullABRunnable]): NullABRunnable {.discardable.} =
        return NullABRunnable.instance

method isRunning*(this: NullABRunnable): bool {.discardable.} =
        return false

when defined(jStaticCheck):
    proc jStaticCheckNullABRunnable() {.used.} =
        discard NullABRunnable.getInstance()
        discard NullABRunnable.instance


when defined(jClinits):
    proc jclinitNullABRunnable*() =
        discard NullABRunnable.instance


when declared(newNullABRunnableHook0):
    newNullABRunnableHook0 = proc (): ABRunnable = newNullABRunnable()

