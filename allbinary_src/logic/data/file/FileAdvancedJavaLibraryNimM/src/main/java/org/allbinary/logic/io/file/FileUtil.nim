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
# package org.allbinary.logic.io.file

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import java/io/File as FileModule
export FileModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

#data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
type
    FileUtil* = ref object of JObject
        logUtil*: LogUtil
        directory*: Directory
        logConfigTypeFactory*: LogConfigTypeFactory
        commonStrings*: CommonStrings
        streamUtil*: StreamUtil
        WRITE_LABEL*: string
        DATA_LABEL*: string
        WRITE_METHOD*: string

proc newFileUtil*(): FileUtil
proc initFileUtil*(this: FileUtil)
proc getInstance*(t: typedesc[FileUtil]): FileUtil {.discardable.}
method write*(this: FileUtil, inputStream: InputStream, file: AbFile) {.base.}
method write*(this: FileUtil, inputStream: InputStream, dataOutputStream: AbDataOutputStream) {.base.}
method write*(this: FileUtil, inputStream: InputStream, dataOutputStream: AbDataOutputStream, buffer: JArray[int8]) {.base.}
method copy*(this: FileUtil, dataInputStream: AbFileInputStream, dataOutputStream: AbDataOutputStream) {.base.}
method fixPath*(this: FileUtil, file: AbFile, path: AbPath, realPath: AbPath, cloud: string): AbPath {.base, discardable.}
method copyToCloud*(this: FileUtil, file: AbFile, path: AbPath, realPath: AbPath, cloud: string) {.base.}
method copyToCloud*(this: FileUtil, file: AbFile, path: AbPath, realPath: AbPath, cloud: string, overwriteNewer: bool, overwriteAll: bool) {.base.}
method copyToCloud*(this: FileUtil, file: AbFile, outFile: AbFile) {.base.}
method copyToCloud*(this: FileUtil, file: AbFile, outFile: AbFile, overwriteNewer: bool, overwriteAll: bool) {.base.}
method copyPrepare*(this: FileUtil, fromFile: AbFile, toFile: AbFile, overwriteNewer: bool, overwriteAll: bool): bool {.base, discardable.}
method copyFile*(this: FileUtil, fromFile: AbFile, toFile: AbFile) {.base.}
method copyFile*(this: FileUtil, fromFile: AbFile, toFile: AbFile, overwriteNewer: bool, overwriteAll: bool) {.base.}
proc getNewDirectory*(t: typedesc[FileUtil], fromFile: AbFile): string {.discardable.}
method copyDirectoryPortion*(this: FileUtil, fromDirectoryAbPath: AbPath, toDirectoryAbPath: AbPath, overwriteNewer: bool, overwriteAll: bool, current: int32, total: int32) {.base.}
method copyDirectory*(this: FileUtil, fromFile: AbFile, to: AbFile) {.base.}
method copy*(this: FileUtil, fromAbPath: AbPath, to: AbPath): bool {.base, discardable.}
method shouldSkip*(this: FileUtil, file: AbFile, skipFiles: JArray[string]): bool {.base, discardable.}
method write*(this: FileUtil, filePath: string, string: string) {.base.}
method loadFileAsList*(this: FileUtil, file: AbFile, max: int32, byteArray1: JArray[int8]): BasicArrayList {.base, discardable.}

import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/io/AbFileLocalInputStream as AbFileLocalInputStreamModule
export AbFileLocalInputStreamModule
import org/allbinary/logic/io/AbIOSystem as AbIOSystemModule
export AbIOSystemModule
import org/allbinary/logic/io/DataOutputStreamFactory as DataOutputStreamFactoryModule
export DataOutputStreamFactoryModule
import org/allbinary/logic/io/FileStreamFactory as FileStreamFactoryModule
export FileStreamFactoryModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/io/file/FilePathData as FilePathDataModule
export FilePathDataModule
import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule
import org/allbinary/logic/io/file/FileUtil2 as FileUtil2Module
export FileUtil2Module

var FileUtil_instanceValue: FileUtil
var FileUtil_instanceSet = false
var FileUtil_instanceFailed = false
proc instance*(t: typedesc[FileUtil]): FileUtil =
    if not FileUtil_instanceSet:
        FileUtil_instanceSet = true
        try:
            FileUtil_instanceValue = newFileUtil()
        except JException:
            FileUtil_instanceFailed = true
            raise
    elif FileUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileUtil")
    FileUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileUtil(this: FileUtil) =
    this.logUtil = LogUtil.getInstance()
    this.directory = Directory.getInstance()
    this.logConfigTypeFactory = LogConfigTypeFactory.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.streamUtil = StreamUtil.getInstance()
    this.WRITE_LABEL = "Write file: "
    this.DATA_LABEL = " data: "
    this.WRITE_METHOD = "write"
    discard

proc getInstance*(t: typedesc[FileUtil]): FileUtil {.discardable.} =
        return FileUtil.instance

proc initFileUtil*(this: FileUtil) =
        this.initFieldsFileUtil()
        discard

proc newFileUtil*(): FileUtil =
    result = jnewNamed(FileUtil(), "org.allbinary.logic.io.file.FileUtil")
    initFileUtil(result)

method write*(this: FileUtil, inputStream: InputStream, file: AbFile) {.base.} =
        var dataOutputStream: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(file)
        this.write(inputStream, dataOutputStream)

method write*(this: FileUtil, inputStream: InputStream, dataOutputStream: AbDataOutputStream) {.base.} =
        var dataOutputStream = dataOutputStream
        try:
            dataOutputStream = AbDataOutputStream(JObject(StreamUtil.getInstance().get(inputStream, dataOutputStream, newJArray[int8](16384, default(int8)))))
            dataOutputStream.flush()
        finally:
            StreamUtil.getInstance().close(dataOutputStream)

method write*(this: FileUtil, inputStream: InputStream, dataOutputStream: AbDataOutputStream, buffer: JArray[int8]) {.base.} =
        var dataOutputStream = dataOutputStream
        try:
            dataOutputStream = AbDataOutputStream(JObject(StreamUtil.getInstance().get(inputStream, dataOutputStream, buffer)))
            dataOutputStream.flush()
        finally:
            StreamUtil.getInstance().close(dataOutputStream)

method copy*(this: FileUtil, dataInputStream: AbFileInputStream, dataOutputStream: AbDataOutputStream) {.base.} =
        var dataOutputStream = dataOutputStream
        try:
            dataOutputStream = AbDataOutputStream(JObject(StreamUtil.getInstance().get(dataInputStream, dataOutputStream, newJArray[int8](16384, default(int8)))))
            dataOutputStream.flush()
        finally:
            StreamUtil.getInstance().close(dataOutputStream)
            StreamUtil.getInstance().close(dataInputStream)

method fixPath*(this: FileUtil, file: AbFile, path: AbPath, realPath: AbPath, cloud: string): AbPath {.base, discardable.} =
        var beginIndex: int32 = file.getPath().indexOf(cloud) +% jLength(cloud)
        var endIndex: int32 = file.getPath().indexOf(file.getName())
        var fixedPathString: string = jstr(realPath.toFileSystemString()) & jstr(jSubstring(file.getPath(), beginIndex, endIndex))
        var fixedPath: AbPath = newAbPath(fixedPathString, StringUtil.getInstance().EMPTY_STRING)
        this.directory.create(fixedPath)
        let string: string = fixedPath.toFileSystemString()
        if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
            this.logUtil.putF(string, this, "fixPath")
        var outPath: AbPath = newAbPath(string, file.getName())
        return outPath

method copyToCloud*(this: FileUtil, file: AbFile, path: AbPath, realPath: AbPath, cloud: string) {.base.} =
        this.copyToCloud(file, path, realPath, cloud, false, false)

method copyToCloud*(this: FileUtil, file: AbFile, path: AbPath, realPath: AbPath, cloud: string, overwriteNewer: bool, overwriteAll: bool) {.base.} =
        try:
            var outPath: AbPath = this.fixPath(file, path, realPath, cloud)
            var outFile: AbFile = AbFile.createAbFileFromAbPath(outPath)
            if (not this.copyPrepare(file, outFile, overwriteNewer, overwriteAll)):
                return
            else:
                if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Out File: ")
                    stringBuffer.append(outFile.getPath())
                    stringBuffer.append(" In File: ")
                    stringBuffer.append(file.getPath())
                    stringBuffer.append(" to cloud.")
                    this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyToCloud")
            var dataOutputStream: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(outFile)
            var fileInputStream: AbFileInputStream = newAbFileLocalInputStream(file)
            this.copy(fileInputStream, dataOutputStream)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Error Copying File File: ")
                stringBuffer.append(file.toString())
                stringBuffer.append(" to cloud.")
                this.logUtil.put(stringBuffer.toString(), FileUtil.getInstance(), "copyToCloud", e)
            raise e

method copyToCloud*(this: FileUtil, file: AbFile, outFile: AbFile) {.base.} =
        this.copyToCloud(file, outFile, false, false)

method copyToCloud*(this: FileUtil, file: AbFile, outFile: AbFile, overwriteNewer: bool, overwriteAll: bool) {.base.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (not this.copyPrepare(file, outFile, overwriteNewer, overwriteAll)):
                return
            else:
                if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("Out File: ")
                    stringBuffer.append(outFile.getPath())
                    stringBuffer.append(" In File: ")
                    stringBuffer.append(file.getPath())
                    stringBuffer.append(" to cloud.")
                    this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyToCloud")
            var dataOutputStream: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(outFile)
            var fileInputStream: AbFileInputStream = newAbFileLocalInputStream(file)
            this.copy(fileInputStream, dataOutputStream)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Error Copying File File: ")
                stringBuffer.append(file.toString())
                stringBuffer.append(" to cloud.")
                this.logUtil.put(stringBuffer.toString(), FileUtil.getInstance(), "copyToCloud", e)
            raise e

method copyPrepare*(this: FileUtil, fromFile: AbFile, toFile: AbFile, overwriteNewer: bool, overwriteAll: bool): bool {.base, discardable.} =
        if toFile.exists():
            var stringBuffer: StringMaker = newStringMaker()
            if overwriteAll:
                if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("Overwriting File: ")
                    stringBuffer.append(toFile.getPath())
                    this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyFile")
                toFile.delete()
                toFile.createNewFile()
                discard
            elif toFile.lastModified() < fromFile.lastModified() and overwriteNewer:
                if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("Newer by: ")
                    stringBuffer.appendlong(fromFile.lastModified() -% toFile.lastModified())
                    stringBuffer.append("ms ")
                    stringBuffer.append("Copying File: ")
                    stringBuffer.append(toFile.getPath())
                    this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyFile")
                toFile.delete()
                toFile.createNewFile()
                discard
            else:
                if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("File Already Exists")
                    if overwriteNewer:
                        stringBuffer.append(" And Is Not Older")
                        discard
                    else:
                        stringBuffer.append(" And Not A In Overwrite Mode")
                    stringBuffer.append(CommonLabels.getInstance().COLON_SEP)
                    stringBuffer.append(toFile.getPath())
                    this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyFile")
                return false
        else:
            toFile.createNewFile()
        return true

method copyFile*(this: FileUtil, fromFile: AbFile, toFile: AbFile) {.base.} =
        this.copyFile(fromFile, toFile, false, false)

method copyFile*(this: FileUtil, fromFile: AbFile, toFile: AbFile, overwriteNewer: bool, overwriteAll: bool) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Copying ")
                stringBuffer.appendlong(int64(fromFile.length()))
                stringBuffer.append(" bytes from File: ")
                stringBuffer.append(fromFile.getPath())
                stringBuffer.append(" to: ")
                stringBuffer.append(toFile.getPath())
                this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyFile")
            if (not this.copyPrepare(fromFile, toFile, overwriteNewer, overwriteAll)):
                return
            var dataOutputStream: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(toFile)
            var fileInputStream: AbFileInputStream = AbFileInputStream.createFromAbFile(fromFile)
            this.copy(fileInputStream, dataOutputStream)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Error Copying File fromFile: ")
                stringBuffer.append(fromFile.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(toFile.toString())
                this.logUtil.put(stringBuffer.toString(), FileUtil.getInstance(), "copyFile", e)
            raise e

proc getNewDirectory*(t: typedesc[FileUtil], fromFile: AbFile): string {.discardable.} =
        var newDirectory: string = fromFile.getPath()
        var separatorChar: string = FilePathData.getInstance().PATH_START
        if AbIOSystem.getInstance().isType("com.vobject.appengine.java.io"):
            separatorChar = AbPathData.getInstance().SEPARATOR
        var lastIndex: int32 = jLastIndexOf(newDirectory, separatorChar)
        if lastIndex >= jLength(newDirectory):
            newDirectory = jSubstring(newDirectory, 0, jLength(newDirectory) -% 1)
            lastIndex = jLastIndexOf(newDirectory, separatorChar)
        return jSubstring(newDirectory, lastIndex, jLength(newDirectory))

method copyDirectoryPortion*(this: FileUtil, fromDirectoryAbPath: AbPath, toDirectoryAbPath: AbPath, overwriteNewer: bool, overwriteAll: bool, current: int32, total: int32) {.base.} =
        let file: AbFile = AbFile.createAbFileFromAbPath(fromDirectoryAbPath)
        if (not file.isDirectory()):
            raise newJException("Exception", jstr("Not a directory: ") & jstr(file.getPath()))
        let fileList: BasicArrayList = this.directory.search(file, true)
        let size: int32 = fileList.size()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Searched: ")
        stringBuffer.append(file.getPath())
        stringBuffer.append(" Total: ")
        stringBuffer.appendint(size)
        let portion: int32 = size div total +% 1
        let start: int32 = portion *% current
        var `end`: int32 = start +% portion
        if `end` > size:
            `end` = size
        stringBuffer.append(" Section: ")
        stringBuffer.appendint(start)
        stringBuffer.append(" - ")
        stringBuffer.appendint(`end`)
        if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
            this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copySomeFilesToDirectory()")
        var nextFile: AbFile = nil
        block:
            var index: int32 = start
            while index < `end`:
                defer: index = index +% 1
                nextFile = AbFile(JObject(fileList.get(index)))
                if nextFile.isDirectory():
                    discard
                else:
                    var path: string = newAbPath(nextFile.getPath(), StringUtil.getInstance().EMPTY_STRING).getPath()
                    var beginIndex: int32 = fromDirectoryAbPath.getPath().length()
                    if jIndexOf(path, URLGLOBALS.getWebappPath()) < 0:
                        beginIndex = beginIndex -% newAbPath(URLGLOBALS.getWebappPath(), StringUtil.getInstance().EMPTY_STRING).getPath().length()
                    var newPath: string = jstr(toDirectoryAbPath.toFileSystemString()) & jstr(jSubstring(path, beginIndex))
                    var toFile: AbFile = AbFile.createAbFileFromAbPath(newAbPath(newPath, StringUtil.getInstance().EMPTY_STRING))
                    this.copyFile(nextFile, toFile, overwriteNewer, overwriteAll)

method copyDirectory*(this: FileUtil, fromFile: AbFile, to: AbFile) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Copying Directory from: ")
                stringBuffer.append(fromFile.getPath())
                stringBuffer.append(" to: ")
                stringBuffer.append(to.getPath())
                this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyDirectory")
            let newDirectory: string = FileUtil.getNewDirectory(fromFile)
            let newDirectoryAbPath: AbPath = newAbPath(jstr(jstr(to.getPath()) & jstr(AbPathData.getInstance().SEPARATOR)) & jstr(newDirectory), StringUtil.getInstance().EMPTY_STRING)
            if (not this.directory.create(newDirectoryAbPath)):
                raise newJException("Exception", jstr("Failed to create directory: ") & jstr(newDirectoryAbPath))
            let fileArray: JArray[AbFile] = FileWrapperUtil.wrapFiles(fromFile.listFiles())
            let size: int32 = fileArray.length
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Copying ")
                stringBuffer.appendint(size)
                stringBuffer.append(" files from: ")
                stringBuffer.append(fromFile.getPath())
                stringBuffer.append(" to: ")
                stringBuffer.append(to.getPath())
                this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), "copyDirectory")
            var file: AbFile = nil
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    file = fileArray[index]
                    if file.isFile():
                        this.copyFile(file, AbFile.createAbFilePathAndName(newDirectoryAbPath.toString(), file.getName()))
                        discard
                    elif file.isDirectory():
                        this.copyDirectory(file, AbFile.createAbFileFromAbPath(newDirectoryAbPath))
                        discard
                    else:
                        raise newJException("Exception", "File Copy Error")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Error Copying Directory fromFile: ")
                stringBuffer.append(fromFile.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(to.toString())
                this.logUtil.put(stringBuffer.toString(), FileUtil.getInstance(), "copyDirectory", e)
            raise e

method copy*(this: FileUtil, fromAbPath: AbPath, to: AbPath): bool {.base, discardable.} =
        let COPY: string = "copy"
        try:
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Copying AbPaths from: ")
                stringBuffer.append(fromAbPath.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(to.toString())
                this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), COPY)
            if (jIsNil(fromAbPath)):
                raise newJException("Exception", "Cannot Copy From A Null Location")
            if (jIsNil(to)):
                raise newJException("Exception", "Cannot Copy To A Null Location")
            let fromLocationFile: AbFile = AbFile.createAbFileFromAbPath(fromAbPath)
            let toLocationFile: AbFile = AbFile.createAbFileFromAbPath(to)
            if fromLocationFile.isFile():
                if toLocationFile.isDirectory():
                    var file: AbFile = AbFile.createAbFileWithChild(toLocationFile, fromLocationFile.getName())
                    this.copyFile(fromLocationFile, file)
                    if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                        var stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append("Copied file=")
                        stringBuffer.append(fromLocationFile.getName())
                        stringBuffer.append(" from: ")
                        stringBuffer.append(fromLocationFile.getPath())
                        stringBuffer.append(" to: ")
                        stringBuffer.append(toLocationFile.getPath())
                        this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), COPY)
                else:
                    this.copyFile(fromLocationFile, toLocationFile)
                    if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                        var stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append("Copied file with new name ")
                        stringBuffer.append(" from: ")
                        stringBuffer.append(fromLocationFile.getPath())
                        stringBuffer.append(" to: ")
                        stringBuffer.append(toLocationFile.getPath())
                        this.logUtil.putF(stringBuffer.toString(), FileUtil.getInstance(), COPY)
            elif fromLocationFile.isDirectory() and toLocationFile.isDirectory():
                if fromAbPath.toFileSystemString().charAt(fromAbPath.toFileSystemString().length() -% 1) == JFile.separatorChar:
                    if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                        this.logUtil.putF("Copying subdirectories", FileUtil.getInstance(), COPY)
                    var fileArray: JArray[AbFile] = FileWrapperUtil.wrapFiles(fromLocationFile.listFiles())
                    block:
                        var index: int32 = 0
                        while index < fileArray.length:
                            defer: index = index +% 1
                            var file: AbFile = fileArray[index]
                            if file.isFile():
                                var aFile: AbFile = AbFile.createAbFileWithChild(toLocationFile, file.getName())
                                this.copyFile(file, aFile)
                                discard
                            elif file.isDirectory():
                                this.copyDirectory(file, toLocationFile)
                                discard
                            else:
                                raise newJException("Exception", "File Copy Error")
                    if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                        this.logUtil.putF("Copied subdirectories", FileUtil.getInstance(), COPY)
                else:
                    if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                        this.logUtil.putF("Copyinhg directory", FileUtil.getInstance(), COPY)
                    this.copyDirectory(fromLocationFile, toLocationFile)
                    if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE):
                        this.logUtil.putF("Copied directory", FileUtil.getInstance(), COPY)
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Error Copying fromAbPath: ")
                stringBuffer.append(fromAbPath.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(to.toString())
                this.logUtil.put(stringBuffer.toString(), FileUtil.getInstance(), COPY, e)
            raise e

method shouldSkip*(this: FileUtil, file: AbFile, skipFiles: JArray[string]): bool {.base, discardable.} =
        let size: int32 = skipFiles.length
        var skipFile: string = ""
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                skipFile = skipFiles[index]
                if file.getPath().compareTo(skipFile) == 0:
                    return true
        return false

method write*(this: FileUtil, filePath: string, string: string) {.base.} =
        var dataOutputStream: AbDataOutputStream = nil
        try:
            PreLogUtil.put(newStringMaker().append(this.WRITE_LABEL).append(filePath).append(this.DATA_LABEL).append(string).toString(), this, this.WRITE_METHOD)
            let fileInputStreamFactory: FileStreamFactory = FileStreamFactory.getInstance()
            let fileOutputStream: OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, filePath)
            dataOutputStream = newAbDataOutputStream(fileOutputStream)
            dataOutputStream.write(jGetBytes(string), 0, jLength(string))
            dataOutputStream.flush()
        finally:
            StreamUtil.getInstance().close(dataOutputStream)

method loadFileAsList*(this: FileUtil, file: AbFile, max: int32, byteArray1: JArray[int8]): BasicArrayList {.base, discardable.} =
        return FileUtil2.getInstance().loadFileAsList(file, max, byteArray1)

when defined(jStaticCheck):
    proc jStaticCheckFileUtil() {.used.} =
        discard FileUtil.getInstance()
        discard FileUtil.getNewDirectory(default(AbFile))
        discard FileUtil.instance


when defined(jClinits):
    proc jclinitFileUtil*() =
        discard FileUtil.instance


