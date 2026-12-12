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
# package org.allbinary.device

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module

type
    NullGL10* = ref object of GL10

proc newNullGL10*(): NullGL10


var NullGL10_NULL_GL10StaticValue: NullGL10
var NullGL10_NULL_GL10StaticSet = false
var NullGL10_NULL_GL10StaticFailed = false
proc NULL_GL10Static*(t: typedesc[NullGL10]): NullGL10 =
    if not NullGL10_NULL_GL10StaticSet:
        NullGL10_NULL_GL10StaticSet = true
        try:
            NullGL10_NULL_GL10StaticValue = newNullGL10()
        except JException:
            NullGL10_NULL_GL10StaticFailed = true
            raise
    elif NullGL10_NULL_GL10StaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullGL10")
    NullGL10_NULL_GL10StaticValue


proc initNullGL10*(this: NullGL10) =
    discard

proc newNullGL10*(): NullGL10 =
    result = jnewNamed(NullGL10(), "org.allbinary.device.NullGL10")
    initNullGL10(result)

when defined(jStaticCheck):
    proc jStaticCheckNullGL10() {.used.} =
        discard NullGL10.NULL_GL10Static


when defined(jClinits):
    proc jclinitNullGL10*() =
        discard NullGL10.NULL_GL10Static


