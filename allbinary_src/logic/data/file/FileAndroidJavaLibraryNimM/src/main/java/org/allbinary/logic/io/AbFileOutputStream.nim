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
import java/io/FileNotFoundException as FileNotFoundExceptionModule
export FileNotFoundExceptionModule
import java/io/FileOutputStream as FileOutputStreamModule
export FileOutputStreamModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule
import java/nio/channels/FileChannel as FileChannelModule
export FileChannelModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

type
    AbFileOutputStream* = ref object of OutputStream
        fileOutputStream*: FileOutputStream

proc newAbFileOutputStream*(fileOutputStream: FileOutputStream): AbFileOutputStream
proc initAbFileOutputStream*(this: AbFileOutputStream, fileOutputStream: FileOutputStream)
proc createFromAbFile*(t: typedesc[AbFileOutputStream], file: AbFile): AbFileOutputStream {.discardable.}
proc createFromAbFileAppend*(t: typedesc[AbFileOutputStream], file: AbFile, append: bool): AbFileOutputStream {.discardable.}
proc createFromFilePath*(t: typedesc[AbFileOutputStream], name: string): AbFileOutputStream {.discardable.}
proc createFromFilePathAppend*(t: typedesc[AbFileOutputStream], name: string, append: bool): AbFileOutputStream {.discardable.}
method close*(this: AbFileOutputStream)
method getChannel*(this: AbFileOutputStream): FileChannel {.discardable.}
method write*(this: AbFileOutputStream, buffer: JArray[int8])
method write*(this: AbFileOutputStream, buffer: JArray[int8], offset: int32, count: int32)
method write*(this: AbFileOutputStream, b: int32)

import org/allbinary/logic/io/file/AbFileNativeUtil as AbFileNativeUtilModule
export AbFileNativeUtilModule


# Java field initializers run after the base initializer
proc initFieldsAbFileOutputStream(this: AbFileOutputStream) =
    
    discard

proc createFromAbFile*(t: typedesc[AbFileOutputStream], file: AbFile): AbFileOutputStream {.discardable.} =
        return newAbFileOutputStream(newFileOutputStream(AbFileNativeUtil.get(file)))

proc createFromAbFileAppend*(t: typedesc[AbFileOutputStream], file: AbFile, append: bool): AbFileOutputStream {.discardable.} =
        return newAbFileOutputStream(newFileOutputStream(file.getPath()))

proc createFromFilePath*(t: typedesc[AbFileOutputStream], name: string): AbFileOutputStream {.discardable.} =
        return newAbFileOutputStream(newFileOutputStream(name))

proc createFromFilePathAppend*(t: typedesc[AbFileOutputStream], name: string, append: bool): AbFileOutputStream {.discardable.} =
        return newAbFileOutputStream(newFileOutputStream(name))

proc initAbFileOutputStream*(this: AbFileOutputStream, fileOutputStream: FileOutputStream) =
        when declared(initOutputStream): initOutputStream(this)
        this.initFieldsAbFileOutputStream()
        this.fileOutputStream = fileOutputStream

proc newAbFileOutputStream*(fileOutputStream: FileOutputStream): AbFileOutputStream =
    result = jnewNamed(AbFileOutputStream(), "org.allbinary.logic.io.AbFileOutputStream")
    initAbFileOutputStream(result, fileOutputStream)

method close*(this: AbFileOutputStream) =
        this.fileOutputStream.close()

method getChannel*(this: AbFileOutputStream): FileChannel {.discardable.} =
        return this.fileOutputStream.getChannel()

method write*(this: AbFileOutputStream, buffer: JArray[int8]) =
        this.fileOutputStream.write(buffer)

method write*(this: AbFileOutputStream, buffer: JArray[int8], offset: int32, count: int32) =
        this.fileOutputStream.write(buffer, offset, count)

method write*(this: AbFileOutputStream, b: int32) =
        this.fileOutputStream.write(b)

when defined(jStaticCheck):
    proc jStaticCheckAbFileOutputStream() {.used.} =
        discard AbFileOutputStream.createFromAbFile(default(AbFile))
        discard AbFileOutputStream.createFromAbFileAppend(default(AbFile), default(bool))
        discard AbFileOutputStream.createFromFilePath(default(string))
        discard AbFileOutputStream.createFromFilePathAppend(default(string), default(bool))


when declared(newAbFileOutputStreamHook1):
    newAbFileOutputStreamHook1 = proc (fileOutputStream: FileOutputStream): OutputStream = newAbFileOutputStream(fileOutputStream)

