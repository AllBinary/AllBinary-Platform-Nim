#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

type
    FileUtil2* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        streamUtil*: StreamUtil

proc newFileUtil2*(): FileUtil2
proc initFileUtil2*(this: FileUtil2)
proc getInstance*(t: typedesc[FileUtil2]): FileUtil2 {.discardable.}
method loadFileAsList*(this: FileUtil2, file: AbFile, max: int32, byteArray1: JArray[int8]): BasicArrayList {.base, discardable.}

import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/file/SimpleFileUtil as SimpleFileUtilModule
export SimpleFileUtilModule

var FileUtil2_instanceValue: FileUtil2
var FileUtil2_instanceSet = false
var FileUtil2_instanceFailed = false
proc instance*(t: typedesc[FileUtil2]): FileUtil2 =
    if not FileUtil2_instanceSet:
        FileUtil2_instanceSet = true
        try:
            FileUtil2_instanceValue = newFileUtil2()
        except JException:
            FileUtil2_instanceFailed = true
            raise
    elif FileUtil2_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileUtil2")
    FileUtil2_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileUtil2(this: FileUtil2) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.streamUtil = StreamUtil.getInstance()
    discard

proc getInstance*(t: typedesc[FileUtil2]): FileUtil2 {.discardable.} =
        return FileUtil2.instance

proc initFileUtil2*(this: FileUtil2) =
        this.initFieldsFileUtil2()
        discard

proc newFileUtil2*(): FileUtil2 =
    result = jnewNamed(FileUtil2(), "org.allbinary.logic.io.file.FileUtil2")
    initFileUtil2(result)

method loadFileAsList*(this: FileUtil2, file: AbFile, max: int32, byteArray1: JArray[int8]): BasicArrayList {.base, discardable.} =
        var inputStream: AbFileInputStream = nil
        try:
            inputStream = AbFileInputStream.createFromAbFile(file)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e)
        return SimpleFileUtil.getInstance().loadFileAsList(inputStream, max, byteArray1)

when defined(jStaticCheck):
    proc jStaticCheckFileUtil2() {.used.} =
        discard FileUtil2.getInstance()
        discard FileUtil2.instance


when defined(jClinits):
    proc jclinitFileUtil2*() =
        discard FileUtil2.instance


