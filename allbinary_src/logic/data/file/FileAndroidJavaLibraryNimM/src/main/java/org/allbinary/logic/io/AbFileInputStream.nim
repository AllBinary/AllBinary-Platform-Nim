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
# package org.allbinary.logic.io

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/FileInputStream as FileInputStreamModule
export FileInputStreamModule
import java/io/FileNotFoundException as FileNotFoundExceptionModule
export FileNotFoundExceptionModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/nio/channels/FileChannel as FileChannelModule
export FileChannelModule

type
    AbFileInputStream* = ref object of InputStream
        fileInputStream*: FileInputStream

proc newAbFileInputStream*(fileInputStream: FileInputStream): AbFileInputStream
proc initAbFileInputStream*(this: AbFileInputStream, fileInputStream: FileInputStream)
method mark*(this: AbFileInputStream, readlimit: int32)
method markSupported*(this: AbFileInputStream): bool {.discardable.}
method reset*(this: AbFileInputStream)
method available*(this: AbFileInputStream): int32 {.discardable.}
method close*(this: AbFileInputStream)
method getChannel*(this: AbFileInputStream): FileChannel {.discardable.}
method read*(this: AbFileInputStream): int32 {.discardable.}
method read*(this: AbFileInputStream, b: JArray[int8]): int32 {.discardable.}
method read*(this: AbFileInputStream, buffer: JArray[int8], offset: int32, count: int32): int32 {.discardable.}
method skip*(this: AbFileInputStream, n: int64): int64 {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsAbFileInputStream(this: AbFileInputStream) =
    
    discard

proc initAbFileInputStream*(this: AbFileInputStream, fileInputStream: FileInputStream) =
        when declared(initInputStream): initInputStream(this)
        this.initFieldsAbFileInputStream()
        this.fileInputStream = fileInputStream

proc newAbFileInputStream*(fileInputStream: FileInputStream): AbFileInputStream =
    result = jnewNamed(AbFileInputStream(), "org.allbinary.logic.io.AbFileInputStream")
    initAbFileInputStream(result, fileInputStream)

method mark*(this: AbFileInputStream, readlimit: int32) =
        this.fileInputStream.mark(readlimit)

method markSupported*(this: AbFileInputStream): bool {.discardable.} =
        return this.fileInputStream.markSupported()

method reset*(this: AbFileInputStream) =
        this.fileInputStream.reset()

method available*(this: AbFileInputStream): int32 {.discardable.} =
        return this.fileInputStream.available()

method close*(this: AbFileInputStream) =
        this.fileInputStream.close()

method getChannel*(this: AbFileInputStream): FileChannel {.discardable.} =
        return this.fileInputStream.getChannel()

method read*(this: AbFileInputStream): int32 {.discardable.} =
        return this.fileInputStream.read()

method read*(this: AbFileInputStream, b: JArray[int8]): int32 {.discardable.} =
        return this.fileInputStream.read(b)

method read*(this: AbFileInputStream, buffer: JArray[int8], offset: int32, count: int32): int32 {.discardable.} =
        return this.fileInputStream.read(buffer, offset, count)

method skip*(this: AbFileInputStream, n: int64): int64 {.discardable.} =
        return this.fileInputStream.skip(n)

when declared(newAbFileInputStreamHook1):
    newAbFileInputStreamHook1 = proc (fileInputStream: FileInputStream): InputStream = newAbFileInputStream(fileInputStream)

