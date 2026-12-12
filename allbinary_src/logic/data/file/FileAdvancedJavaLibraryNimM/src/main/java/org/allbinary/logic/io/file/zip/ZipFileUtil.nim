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
# package org.allbinary.logic.io.file.zip

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/zip/ZipEntry as ZipEntryModule
export ZipEntryModule
import java/util/zip/ZipInputStream as ZipInputStreamModule
export ZipInputStreamModule
import java/util/zip/ZipOutputStream as ZipOutputStreamModule
export ZipOutputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    ZipFileUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newZipFileUtil*(): ZipFileUtil
proc getInstance*(t: typedesc[ZipFileUtil]): ZipFileUtil {.discardable.}
method create*(this: ZipFileUtil, outFilename: string, fileBasicArrayList: BasicArrayList) {.base.}
method unzip*(this: ZipFileUtil, path: string, zipFile: AbFile, fileName: string) {.base.}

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
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var ZipFileUtil_instanceValue: ZipFileUtil
var ZipFileUtil_instanceSet = false
var ZipFileUtil_instanceFailed = false
proc instance*(t: typedesc[ZipFileUtil]): ZipFileUtil =
    if not ZipFileUtil_instanceSet:
        ZipFileUtil_instanceSet = true
        try:
            ZipFileUtil_instanceValue = newZipFileUtil()
        except JException:
            ZipFileUtil_instanceFailed = true
            raise
    elif ZipFileUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ZipFileUtil")
    ZipFileUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsZipFileUtil(this: ZipFileUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initZipFileUtil*(this: ZipFileUtil) =
    this.initFieldsZipFileUtil()

proc newZipFileUtil*(): ZipFileUtil =
    result = jnewNamed(ZipFileUtil(), "org.allbinary.logic.io.file.zip.ZipFileUtil")
    initZipFileUtil(result)

proc getInstance*(t: typedesc[ZipFileUtil]): ZipFileUtil {.discardable.} =
        return ZipFileUtil.instance

method create*(this: ZipFileUtil, outFilename: string, fileBasicArrayList: BasicArrayList) {.base.} =
        try:
            let zipFile: AbFile = AbFile.createAbFile(outFilename)
            if zipFile.exists():
                zipFile.delete()
            zipFile.createNewFile()
            let outputStream: ZipOutputStream = newZipOutputStream(AbFileOutputStream.createFromAbFile(zipFile))
            let streamUtil: StreamUtil = StreamUtil.getInstance()
            let stringBuffer: StringMaker = newStringMaker()
            let byteArray: JArray[int8] = newJArray[int8](16384, default(int8))
            var fileInputStream: AbFileInputStream = nil
            let size: int32 = fileBasicArrayList.size()
            var current: int32 = 0
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    var file: AbFile = AbFile(JObject(fileBasicArrayList.get(i)))
                    if file.isDirectory():
                        discard
                    elif file.isFile():
                        stringBuffer.delete(0, stringBuffer.length())
                        stringBuffer.appendint(current)
                        stringBuffer.append(" Creating Zip File Entry: ")
                        stringBuffer.append(file.getPath())
                        this.logUtil.putF(stringBuffer.toString(), this, "create()")
                        try:
                            fileInputStream = AbFileInputStream.createFromAbFile(file)
                            outputStream.putNextEntry(newZipEntry(file.getPath()))
                            streamUtil.get(fileInputStream, outputStream, byteArray)
                            outputStream.closeEntry()
                            streamUtil.close(fileInputStream)
                        except CatchableError as jcaught:
                            let e = jToException(jcaught)
                            this.logUtil.putF(jstr("Skipping File (Probably Local): ") & jstr(file.getPath()), this, "create()")
                    current = current +% 1
            streamUtil.close(outputStream)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "create", e)

method unzip*(this: ZipFileUtil, path: string, zipFile: AbFile, fileName: string) {.base.} =
        var buffer: JArray[int8] = newJArray[int8](16384, default(int8))
        var inputStream: ZipInputStream = nil
        try:
            inputStream = newZipInputStream(AbFileInputStream.createFromAbFile(zipFile))
            var zipEntry: ZipEntry = nil
            let stringBuffer: StringMaker = newStringMaker()
            let fileUtil: FileUtil = FileUtil.getInstance()
            while (not jIsNil((jAssign(zipEntry, inputStream.getNextEntry())))):
                var entryName: string = zipEntry.getName()
                if zipEntry.isDirectory():
                    discard
                else:
                    var entryFile: AbFile = AbFile.createAbFile(jstr(path) & jstr(entryName))
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("ZipEntry Name: ")
                    stringBuffer.append(entryName)
                    stringBuffer.append(" isFile: ")
                    stringBuffer.appendboolean(entryFile.isFile())
                    stringBuffer.append(" isDirectory: ")
                    stringBuffer.appendboolean(entryFile.isDirectory())
                    stringBuffer.append(" getParent: ")
                    stringBuffer.append(entryFile.getParent())
                    this.logUtil.putF(stringBuffer.toString(), this, "unzip")
                    var dataOutputStream: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(entryFile)
                    fileUtil.write(inputStream, dataOutputStream, buffer)
                inputStream.closeEntry()
        finally:
            StreamUtil.getInstance().close(inputStream)

when defined(jStaticCheck):
    proc jStaticCheckZipFileUtil() {.used.} =
        discard ZipFileUtil.getInstance()
        discard ZipFileUtil.instance


when defined(jClinits):
    proc jclinitZipFileUtil*() =
        discard ZipFileUtil.instance


