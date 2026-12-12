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
import java/io/DataInputStream as DataInputStreamModule
export DataInputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule

type
    LineReader* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        fileName*: string
        string*: string
        index*: int32
        idFile*: AbFileInputStream
        idData*: DataInputStream

proc newLineReader*(fileName: string): LineReader
proc initLineReader*(this: LineReader, fileName: string)
method hasNext*(this: LineReader): bool {.base, discardable.}
method next*(this: LineReader): string {.base, discardable.}

import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsLineReader(this: LineReader) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.fileName = ""
    this.string = ""
    this.index = 0
    
    
    discard

proc initLineReader*(this: LineReader, fileName: string) =
        this.initFieldsLineReader()
        try:
            var bytes: JArray[int8] = newJArray[int8](100000, default(int8))
            this.fileName = fileName
            this.idFile = newAbFileInputStream(fileName)
            this.idFile.read(bytes)
            this.string = jNewString(bytes)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(jstr("File: ") & jstr(fileName), this, "LineReader", e)
            block:
                discard

proc newLineReader*(fileName: string): LineReader =
    result = jnewNamed(LineReader(), "org.allbinary.logic.io.LineReader")
    initLineReader(result, fileName)

method hasNext*(this: LineReader): bool {.base, discardable.} =
        try:
            let nextIndex: int32 = jIndexOf(this.string, CommonSeps.getInstance().NEW_LINE, this.index)
            if nextIndex == -1:
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "hasNext", e)
            block:
                discard
            return false

method next*(this: LineReader): string {.base, discardable.} =
        try:
            let nextIndex: int32 = jIndexOf(this.string, CommonSeps.getInstance().NEW_LINE, this.index)
            if nextIndex == -1:
                raise newJException("Exception", "next() should have been called first")
            let temp: string = jSubstring(this.string, this.index, nextIndex)
            this.index = nextIndex +% 1
            return temp
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "next", e)
            block:
                discard
            raise e

