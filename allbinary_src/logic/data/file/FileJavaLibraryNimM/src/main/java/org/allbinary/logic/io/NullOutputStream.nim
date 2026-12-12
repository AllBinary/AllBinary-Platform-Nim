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
# package org.allbinary.logic.io

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule

type
    NullOutputStream* = ref object of OutputStream

proc newNullOutputStream*(): NullOutputStream
method write*(this: NullOutputStream, b: int32)
method write*(this: NullOutputStream, b: JArray[int8], off: int32, len: int32)
method close*(this: NullOutputStream)


var NullOutputStream_NULL_OUTPUT_STREAMStaticValue: NullOutputStream
var NullOutputStream_NULL_OUTPUT_STREAMStaticSet = false
var NullOutputStream_NULL_OUTPUT_STREAMStaticFailed = false
proc NULL_OUTPUT_STREAMStatic*(t: typedesc[NullOutputStream]): NullOutputStream =
    if not NullOutputStream_NULL_OUTPUT_STREAMStaticSet:
        NullOutputStream_NULL_OUTPUT_STREAMStaticSet = true
        try:
            NullOutputStream_NULL_OUTPUT_STREAMStaticValue = newNullOutputStream()
        except JException:
            NullOutputStream_NULL_OUTPUT_STREAMStaticFailed = true
            raise
    elif NullOutputStream_NULL_OUTPUT_STREAMStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullOutputStream")
    NullOutputStream_NULL_OUTPUT_STREAMStaticValue


proc initNullOutputStream*(this: NullOutputStream) =
    when declared(initOutputStream): initOutputStream(this)

proc newNullOutputStream*(): NullOutputStream =
    result = jnewNamed(NullOutputStream(), "org.allbinary.logic.io.NullOutputStream")
    initNullOutputStream(result)

method write*(this: NullOutputStream, b: int32) =
        discard

method write*(this: NullOutputStream, b: JArray[int8], off: int32, len: int32) =
        discard

method close*(this: NullOutputStream) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullOutputStream() {.used.} =
        discard NullOutputStream.NULL_OUTPUT_STREAMStatic


when defined(jClinits):
    proc jclinitNullOutputStream*() =
        discard NullOutputStream.NULL_OUTPUT_STREAMStatic


when declared(newNullOutputStreamHook0):
    newNullOutputStreamHook0 = proc (): OutputStream = newNullOutputStream()

