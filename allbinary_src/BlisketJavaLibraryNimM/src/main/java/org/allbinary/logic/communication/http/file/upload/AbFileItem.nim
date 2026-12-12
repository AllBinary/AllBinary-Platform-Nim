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
# package org.allbinary.logic.communication.http.file.upload

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/File as FileModule
export FileModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule
import java/io/UnsupportedEncodingException as UnsupportedEncodingExceptionModule
export UnsupportedEncodingExceptionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/apache/commons/fileupload/FileItemHeaders as FileItemHeadersModule
export FileItemHeadersModule

type
    AbFileItem* = ref object of FileItem
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        name*: string
        fieldName*: string
        byteArray*: JArray[int8]

proc newAbFileItem*(name: string, fieldName: string, byteArray: JArray[int8]): AbFileItem
proc initAbFileItem*(this: AbFileItem, name: string, fieldName: string, byteArray: JArray[int8])
method getInputStream*(this: AbFileItem): InputStream {.discardable.}
method getContentType*(this: AbFileItem): string {.discardable.}
method getName*(this: AbFileItem): string {.discardable.}
method isInMemory*(this: AbFileItem): bool {.discardable.}
method getSize*(this: AbFileItem): int64 {.discardable.}
method get*(this: AbFileItem): JArray[int8] {.discardable.}
method getString*(this: AbFileItem, encoding: string): string {.discardable.}
method getString*(this: AbFileItem): string {.discardable.}
method write*(this: AbFileItem, file: JFile)
method write*(this: AbFileItem, file: AbFile)
method delete*(this: AbFileItem)
method getFieldName*(this: AbFileItem): string {.discardable.}
method setFieldName*(this: AbFileItem, name: string)
method isFormField*(this: AbFileItem): bool {.discardable.}
method setFormField*(this: AbFileItem, state: bool)
method getOutputStream*(this: AbFileItem): OutputStream {.discardable.}
method getHeaders*(this: AbFileItem): FileItemHeaders {.discardable.}
method setHeaders*(this: AbFileItem, fih: FileItemHeaders)

import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/apache/commons/fileupload/FileItemUtil as FileItemUtilModule
export FileItemUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbFileItem(this: AbFileItem) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    discard

proc initAbFileItem*(this: AbFileItem, name: string, fieldName: string, byteArray: JArray[int8]) =
        this.initFieldsAbFileItem()
        this.name = name
        this.fieldName = fieldName
        this.byteArray = byteArray

proc newAbFileItem*(name: string, fieldName: string, byteArray: JArray[int8]): AbFileItem =
    result = jnewNamed(AbFileItem(), "org.allbinary.logic.communication.http.file.upload.AbFileItem")
    initAbFileItem(result, name, fieldName, byteArray)

method getInputStream*(this: AbFileItem): InputStream {.discardable.} =
        raise newJException("IOException", this.commonStrings.NOT_IMPLEMENTED)

method getContentType*(this: AbFileItem): string {.discardable.} =
        return ""

method getName*(this: AbFileItem): string {.discardable.} =
        return this.name

method isInMemory*(this: AbFileItem): bool {.discardable.} =
        return true

method getSize*(this: AbFileItem): int64 {.discardable.} =
        return int64(this.byteArray.length)

method get*(this: AbFileItem): JArray[int8] {.discardable.} =
        return this.byteArray

method getString*(this: AbFileItem, encoding: string): string {.discardable.} =
        return jFromChars(this.byteArray, encoding)

method getString*(this: AbFileItem): string {.discardable.} =
        try:
            return FileItemUtil.getInstance().getString(this.byteArray)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getString", e)
            return StringUtil.getInstance().EMPTY_STRING

method write*(this: AbFileItem, file: JFile) =
        raise newJException("Exception", this.commonStrings.NOT_IMPLEMENTED)

method write*(this: AbFileItem, file: AbFile) =
        raise newJException("Exception", this.commonStrings.NOT_IMPLEMENTED)

method delete*(this: AbFileItem) =
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, "delete()")

method getFieldName*(this: AbFileItem): string {.discardable.} =
        return this.fieldName

method setFieldName*(this: AbFileItem, name: string) =
        this.fieldName = name

method isFormField*(this: AbFileItem): bool {.discardable.} =
        if StringValidationUtil.getInstance().isEmpty(this.fieldName):
            return false
        else:
            return true

method setFormField*(this: AbFileItem, state: bool) =
        discard

method getOutputStream*(this: AbFileItem): OutputStream {.discardable.} =
        raise newJException("IOException", this.commonStrings.NOT_IMPLEMENTED)

method getHeaders*(this: AbFileItem): FileItemHeaders {.discardable.} =
        raise newJException("RuntimeException", this.commonStrings.NOT_IMPLEMENTED)

method setHeaders*(this: AbFileItem, fih: FileItemHeaders) =
        raise newJException("RuntimeException", this.commonStrings.NOT_IMPLEMENTED)

