# Generated Code Do Not Modify
# package org.apache.commons.fileupload

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/apache/commons/fileupload/FileItemStream as FileItemStreamModule
export FileItemStreamModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule

type
    FileItemUtil* = ref object of JObject
        logUtil*: LogUtil
        DEFAULT_CHARSET*: string

proc newFileItemUtil*(): FileItemUtil
proc getInstance*(t: typedesc[FileItemUtil]): FileItemUtil {.discardable.}
method getString*(this: FileItemUtil, byteArray: JArray[int8]): string {.base, discardable.}
method getString*(this: FileItemUtil, fileItem: FileItemStream): string {.base, discardable.}
method getBytes*(this: FileItemUtil, fileItem: FileItemStream): JArray[int8] {.base, discardable.}
method write*(this: FileItemUtil, fileItem: FileItem, file: AbFile) {.base.}

import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFileNativeUtil as AbFileNativeUtilModule
export AbFileNativeUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var FileItemUtil_instanceValue: FileItemUtil
var FileItemUtil_instanceSet = false
var FileItemUtil_instanceFailed = false
proc instance*(t: typedesc[FileItemUtil]): FileItemUtil =
    if not FileItemUtil_instanceSet:
        FileItemUtil_instanceSet = true
        try:
            FileItemUtil_instanceValue = newFileItemUtil()
        except JException:
            FileItemUtil_instanceFailed = true
            raise
    elif FileItemUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileItemUtil")
    FileItemUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileItemUtil(this: FileItemUtil) =
    this.logUtil = LogUtil.getInstance()
    this.DEFAULT_CHARSET = "ISO-8859-1"
    discard

proc initFileItemUtil*(this: FileItemUtil) =
    this.initFieldsFileItemUtil()

proc newFileItemUtil*(): FileItemUtil =
    result = jnewNamed(FileItemUtil(), "org.apache.commons.fileupload.FileItemUtil")
    initFileItemUtil(result)

proc getInstance*(t: typedesc[FileItemUtil]): FileItemUtil {.discardable.} =
        return FileItemUtil.instance

method getString*(this: FileItemUtil, byteArray: JArray[int8]): string {.base, discardable.} =
        return jFromChars(byteArray, this.DEFAULT_CHARSET)

method getString*(this: FileItemUtil, fileItem: FileItemStream): string {.base, discardable.} =
        return jFromChars(this.getBytes(fileItem), this.DEFAULT_CHARSET)

method getBytes*(this: FileItemUtil, fileItem: FileItemStream): JArray[int8] {.base, discardable.} =
        let streamUtil: StreamUtil = StreamUtil.getInstance()
        var inputStream: InputStream = nil
        var outputStream: ByteArrayOutputStream = nil
        try:
            inputStream = fileItem.openStream()
            outputStream = newByteArrayOutputStream()
            if fileItem.isFormField():
                this.logUtil.putF(jstr("FileItemStream FieldName: ") & jstr(fileItem.getFieldName()), this, "write()")
                discard
            else:
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Uploaded File FieldName: ")
                stringBuffer.append(fileItem.getFieldName())
                stringBuffer.append(" name = ")
                stringBuffer.append(fileItem.getName())
                this.logUtil.putF(stringBuffer.toString(), this, "write()")
            outputStream = ByteArrayOutputStream(JObject(streamUtil.get(inputStream, outputStream, newJArray[int8](16384, default(int8)))))
            return outputStream.toByteArray()
        finally:
            streamUtil.close(outputStream)
            streamUtil.close(inputStream)

method write*(this: FileItemUtil, fileItem: FileItem, file: AbFile) {.base.} =
        fileItem.write(AbFileNativeUtil.get(file))

when defined(jStaticCheck):
    proc jStaticCheckFileItemUtil() {.used.} =
        discard FileItemUtil.getInstance()
        discard FileItemUtil.instance


when defined(jClinits):
    proc jclinitFileItemUtil*() =
        discard FileItemUtil.instance


