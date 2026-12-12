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
# package org.allbinary.data.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/data/generator/IdGeneratorInterface as IdGeneratorInterfaceModule
export IdGeneratorInterfaceModule

type
    UniqueIdGenerator* = ref object of IdGeneratorInterface
        logUtil*: LogUtil
        newFile*: AbFile
        id*: int64

proc newUniqueIdGenerator*(): UniqueIdGenerator
proc initUniqueIdGenerator*(this: UniqueIdGenerator)
method initialize*(this: UniqueIdGenerator, value: int32) {.base.}
method setFile*(this: UniqueIdGenerator, filePathName: string, name: string) {.base.}
method getNext*(this: UniqueIdGenerator): string {.discardable.}

var UniqueIdGenerator_EXTValue: string
var UniqueIdGenerator_EXTSet = false
var UniqueIdGenerator_EXTFailed = false
proc EXT*(t: typedesc[UniqueIdGenerator]): string =
    if not UniqueIdGenerator_EXTSet:
        UniqueIdGenerator_EXTSet = true
        try:
            UniqueIdGenerator_EXTValue = ".unq"
        except JException:
            UniqueIdGenerator_EXTFailed = true
            raise
    elif UniqueIdGenerator_EXTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UniqueIdGenerator")
    UniqueIdGenerator_EXTValue

import org/allbinary/logic/io/AbDataInputStream as AbDataInputStreamModule
export AbDataInputStreamModule
import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/AbFileOutputStream as AbFileOutputStreamModule
export AbFileOutputStreamModule
import org/allbinary/logic/io/DataOutputStreamFactory as DataOutputStreamFactoryModule
export DataOutputStreamFactoryModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUniqueIdGenerator(this: UniqueIdGenerator) =
    this.logUtil = LogUtil.getInstance()
    
    this.id = 0'i64
    discard

proc initUniqueIdGenerator*(this: UniqueIdGenerator) =
        this.initFieldsUniqueIdGenerator()
        discard

proc newUniqueIdGenerator*(): UniqueIdGenerator =
    result = jnewNamed(UniqueIdGenerator(), "org.allbinary.data.generator.UniqueIdGenerator")
    initUniqueIdGenerator(result)

method initialize*(this: UniqueIdGenerator, value: int32) {.base.} =
        try:
            this.newFile.createNewFile()
            let idData: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(this.newFile)
            idData.writeLong(value)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "initialize", e)

method setFile*(this: UniqueIdGenerator, filePathName: string, name: string) {.base.} =
        this.newFile = AbFile.createAbFile(filePathName)

method getNext*(this: UniqueIdGenerator): string {.discardable.} =
        var idData: AbDataInputStream = nil
        var idOutData: AbDataOutputStream = nil
        try:
            let idFile: AbFileInputStream = AbFileInputStream.createFromAbFile(this.newFile)
            idData = newAbDataInputStream(idFile)
            this.id = idData.readLong()
            let idOutFile: AbFileOutputStream = AbFileOutputStream.createFromAbFile(this.newFile)
            idOutData = newAbDataOutputStream(idOutFile)
            idOutData.writeLong(this.id +% 1'i64)
            let idLong: int64 = this.id
            return idLong.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "getNext", e)
            return "Error"
        finally:
            StreamUtil.getInstance().close(idData)
            StreamUtil.getInstance().close(idOutData)

