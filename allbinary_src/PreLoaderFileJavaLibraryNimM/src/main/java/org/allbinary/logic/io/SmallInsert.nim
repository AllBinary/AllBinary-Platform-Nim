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
import java/lang/System as SystemModule
export SystemModule
import java/io/DataOutputStream as DataOutputStreamModule
export DataOutputStreamModule
import java/io/FileOutputStream as FileOutputStreamModule
export FileOutputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    SmallInsert* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        fileName*: string
        string*: string

proc newSmallInsert*(fileName: string): SmallInsert
proc initSmallInsert*(this: SmallInsert, fileName: string)
method atBeginning*(this: SmallInsert, text: string): bool {.base, discardable.}
method after*(this: SmallInsert, text: string, after: string): bool {.base, discardable.}
method atEnd*(this: SmallInsert, text: string): bool {.base, discardable.}

import org/allbinary/logic/io/file/AbFileSystem as AbFileSystemModule
export AbFileSystemModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsSmallInsert(this: SmallInsert) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initSmallInsert*(this: SmallInsert, fileName: string) =
        this.initFieldsSmallInsert()
        this.fileName = fileName
        this.string = AbFileSystem.getInstance().readAsString(fileName)

proc newSmallInsert*(fileName: string): SmallInsert =
    result = jnewNamed(SmallInsert(), "org.allbinary.logic.io.SmallInsert")
    initSmallInsert(result, fileName)

method atBeginning*(this: SmallInsert, text: string): bool {.base, discardable.} =
        try:
            var idFile: FileOutputStream = newFileOutputStream(this.fileName)
            var idOutData: DataOutputStream = newDataOutputStream(idFile)
            idOutData.writeBytes(jstr(text) & jstr(this.string))
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insertAtBeginning", e)
            return false

method after*(this: SmallInsert, text: string, after: string): bool {.base, discardable.} =
        try:
            var index: int32 = jIndexOf(this.string, after)
            if index < 0:
                echo jstr(jstr(jstr(jstr("No such start: ") & jstr(after)) & jstr(" in: ")) & jstr(this.string))
                return false
            index = index +% jLength(after)
            var start: string = jSubstring(this.string, 0, index)
            var `end`: string = jSubstring(this.string, index +% 1, jLength(this.string))
            var idFile: FileOutputStream = newFileOutputStream(this.fileName)
            var idOutData: DataOutputStream = newDataOutputStream(idFile)
            idOutData.writeBytes(jstr(jstr(start) & jstr(text)) & jstr(`end`))
            idOutData.close()
            idFile.close()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "after", e)
            return false

method atEnd*(this: SmallInsert, text: string): bool {.base, discardable.} =
        try:
            var idFile: FileOutputStream = newFileOutputStream(this.fileName)
            var idOutData: DataOutputStream = newDataOutputStream(idFile)
            idOutData.writeBytes(jstr(this.string) & jstr(text))
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insertAtEnd", e)
            return false

