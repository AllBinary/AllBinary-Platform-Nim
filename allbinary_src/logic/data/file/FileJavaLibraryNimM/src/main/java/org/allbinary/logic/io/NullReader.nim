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
import java/io/Reader as ReaderModule
export ReaderModule

type
    NullReader* = ref object of Reader

proc newNullReader*(): NullReader
method read*(this: NullReader): int32 {.discardable.}
method read*(this: NullReader, cbuf: JArray[uint16], off: int32, len: int32): int32 {.discardable.}
method ready*(this: NullReader): bool {.discardable.}
method skip*(this: NullReader, n: int64): int64 {.discardable.}
method close*(this: NullReader)


var NullReader_NULL_READERStaticValue: NullReader
var NullReader_NULL_READERStaticSet = false
var NullReader_NULL_READERStaticFailed = false
proc NULL_READERStatic*(t: typedesc[NullReader]): NullReader =
    if not NullReader_NULL_READERStaticSet:
        NullReader_NULL_READERStaticSet = true
        try:
            NullReader_NULL_READERStaticValue = newNullReader()
        except JException:
            NullReader_NULL_READERStaticFailed = true
            raise
    elif NullReader_NULL_READERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullReader")
    NullReader_NULL_READERStaticValue


proc initNullReader*(this: NullReader) =
    when declared(initReader): initReader(this)

proc newNullReader*(): NullReader =
    result = jnewNamed(NullReader(), "org.allbinary.logic.io.NullReader")
    initNullReader(result)

method read*(this: NullReader): int32 {.discardable.} =
        return -1

method read*(this: NullReader, cbuf: JArray[uint16], off: int32, len: int32): int32 {.discardable.} =
        return -1

method ready*(this: NullReader): bool {.discardable.} =
        return false

method skip*(this: NullReader, n: int64): int64 {.discardable.} =
        return 0'i64

method close*(this: NullReader) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullReader() {.used.} =
        discard NullReader.NULL_READERStatic


when defined(jClinits):
    proc jclinitNullReader*() =
        discard NullReader.NULL_READERStatic


when declared(newNullReaderHook0):
    newNullReaderHook0 = proc (): Reader = newNullReader()

