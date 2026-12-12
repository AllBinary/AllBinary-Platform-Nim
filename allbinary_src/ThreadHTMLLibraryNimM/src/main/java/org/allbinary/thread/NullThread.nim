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
import java/lang/Thread as ThreadModule
export ThreadModule

type
    NullThread* = ref object of JObject

proc newNullThread*(): NullThread

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/thread/NullRunnable as NullRunnableModule
export NullRunnableModule

var NullThread_NULL_THREADStaticValue: JThread
var NullThread_NULL_THREADStaticSet = false
var NullThread_NULL_THREADStaticFailed = false
proc NULL_THREADStatic*(t: typedesc[NullThread]): JThread =
    if not NullThread_NULL_THREADStaticSet:
        NullThread_NULL_THREADStaticSet = true
        try:
            NullThread_NULL_THREADStaticValue = newJThread(NullRunnable.getInstance(), StringUtil.getInstance().EMPTY_STRING)
        except JException:
            NullThread_NULL_THREADStaticFailed = true
            raise
    elif NullThread_NULL_THREADStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullThread")
    NullThread_NULL_THREADStaticValue


proc initNullThread*(this: NullThread) =
    discard

proc newNullThread*(): NullThread =
    result = jnewNamed(NullThread(), "org.allbinary.thread.NullThread")
    initNullThread(result)

when defined(jStaticCheck):
    proc jStaticCheckNullThread() {.used.} =
        discard NullThread.NULL_THREADStatic


when defined(jClinits):
    proc jclinitNullThread*() =
        discard NullThread.NULL_THREADStatic


