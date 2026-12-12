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
import java/io/DataOutputStream as DataOutputStreamModule
export DataOutputStreamModule
import java/io/FileOutputStream as FileOutputStreamModule
export FileOutputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    SmallDelete* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        fileName*: string
        string*: string

proc newSmallDelete*(fileName: string): SmallDelete
proc initSmallDelete*(this: SmallDelete, fileName: string)
method deleteAtStart*(this: SmallDelete, start: string, `end`: string): bool {.base, discardable.}
method deleteBetween*(this: SmallDelete, start: string, `end`: string, newText: string): bool {.base, discardable.}

import org/allbinary/logic/io/file/AbFileSystem as AbFileSystemModule
export AbFileSystemModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsSmallDelete(this: SmallDelete) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initSmallDelete*(this: SmallDelete, fileName: string) =
        this.initFieldsSmallDelete()
        this.fileName = fileName
        this.string = AbFileSystem.getInstance().readAsString(fileName)

proc newSmallDelete*(fileName: string): SmallDelete =
    result = jnewNamed(SmallDelete(), "org.allbinary.logic.io.SmallDelete")
    initSmallDelete(result, fileName)

method deleteAtStart*(this: SmallDelete, start: string, `end`: string): bool {.base, discardable.} =
        try:
            var beginIndex: int32 = 0
            var endIndex: int32 = 0
            beginIndex = jIndexOf(this.string, start)
            endIndex = jIndexOf(this.string, `end`)
            if endIndex > beginIndex and beginIndex >= 0 and endIndex >= 0 and beginIndex < 10 and endIndex < 525:
                let text: string = jSubstring(this.string, endIndex, jLength(this.string))
                var idFile: FileOutputStream = newFileOutputStream(this.fileName)
                var idOutData: DataOutputStream = newDataOutputStream(idFile)
                idOutData.writeBytes(text)
                return true
            return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteAtStart", e)
            return false

method deleteBetween*(this: SmallDelete, start: string, `end`: string, newText: string): bool {.base, discardable.} =
        try:
            var beginIndex: int32 = 0
            var endIndex: int32 = 0
            beginIndex = jIndexOf(this.string, start)
            endIndex = jIndexOf(this.string, `end`)
            if endIndex > beginIndex and beginIndex >= 0 and endIndex >= 0 and beginIndex < 50 and endIndex < 425:
                let newStart: string = jSubstring(this.string, 0, beginIndex)
                let text: string = jSubstring(this.string, endIndex +% jLength(`end`), jLength(this.string))
                var idFile: FileOutputStream = newFileOutputStream(this.fileName)
                var idOutData: DataOutputStream = newDataOutputStream(idFile)
                idOutData.writeBytes(jstr(jstr(newStart) & jstr(newText)) & jstr(text))
                return true
            return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteAtStart", e)
            return false

