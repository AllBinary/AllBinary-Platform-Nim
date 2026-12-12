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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/apache/commons/fileupload/FileItemStream as FileItemStreamModule
export FileItemStreamModule

type
    HttpFileUploadUtil* = ref object of JObject
        logUtil*: LogUtil

proc newHttpFileUploadUtil*(): HttpFileUploadUtil
proc initHttpFileUploadUtil*(this: HttpFileUploadUtil)
proc getInstance*(t: typedesc[HttpFileUploadUtil]): HttpFileUploadUtil {.discardable.}
method isValid*(this: HttpFileUploadUtil, anyType: JObject): bool {.base, discardable.}
proc log*(t: typedesc[HttpFileUploadUtil], fileItem: FileItemStream)
proc log*(t: typedesc[HttpFileUploadUtil], fileItem: FileItem)

import org/allbinary/logic/java/anyType/clazz/ClassUtil as ClassUtilModule
export ClassUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var HttpFileUploadUtil_instanceValue: HttpFileUploadUtil
var HttpFileUploadUtil_instanceSet = false
var HttpFileUploadUtil_instanceFailed = false
proc instance*(t: typedesc[HttpFileUploadUtil]): HttpFileUploadUtil =
    if not HttpFileUploadUtil_instanceSet:
        HttpFileUploadUtil_instanceSet = true
        try:
            HttpFileUploadUtil_instanceValue = newHttpFileUploadUtil()
        except JException:
            HttpFileUploadUtil_instanceFailed = true
            raise
    elif HttpFileUploadUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HttpFileUploadUtil")
    HttpFileUploadUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHttpFileUploadUtil(this: HttpFileUploadUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[HttpFileUploadUtil]): HttpFileUploadUtil {.discardable.} =
        return HttpFileUploadUtil.instance

proc initHttpFileUploadUtil*(this: HttpFileUploadUtil) =
        this.initFieldsHttpFileUploadUtil()
        discard

proc newHttpFileUploadUtil*(): HttpFileUploadUtil =
    result = jnewNamed(HttpFileUploadUtil(), "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil")
    initHttpFileUploadUtil(result)

method isValid*(this: HttpFileUploadUtil, anyType: JObject): bool {.base, discardable.} =
        if (not jIsNil(anyType)) and (not ((anyType of JBoxedString))):
            if (anyType of FileItem):
                return true
            else:
                raise newJException("Exception", jstr("Object Not Instance Of FileItem but is: ") & jstr(ClassUtil.viewAll(anyType, CommonSeps.getInstance().NEW_LINE)))
        return false

proc log*(t: typedesc[HttpFileUploadUtil], fileItem: FileItemStream) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        stringBuffer.append("FileItem Log:")
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Content Type:")
        stringBuffer.append(fileItem.getContentType())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Field Name:")
        stringBuffer.append(fileItem.getFieldName())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Name:")
        stringBuffer.append(fileItem.getName())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Size:")
        stringBuffer.append(" Not Calculated Yet")
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTP):
            logUtil.putF(stringBuffer.toString(), HttpFileUploadUtil.getInstance(), "log()")

proc log*(t: typedesc[HttpFileUploadUtil], fileItem: FileItem) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        stringBuffer.append("FileItem Log:")
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Content Type:")
        stringBuffer.append(fileItem.getContentType())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Field Name:")
        stringBuffer.append(fileItem.getFieldName())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Name:")
        stringBuffer.append(fileItem.getName())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append("Size:")
        stringBuffer.appendlong(int64(fileItem.getSize()))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            logUtil.putF(stringBuffer.toString(), HttpFileUploadUtil.getInstance(), "log()")

when defined(jStaticCheck):
    proc jStaticCheckHttpFileUploadUtil() {.used.} =
        discard HttpFileUploadUtil.getInstance()
        HttpFileUploadUtil.log(default(FileItemStream))
        HttpFileUploadUtil.log(default(FileItem))
        discard HttpFileUploadUtil.instance


when defined(jClinits):
    proc jclinitHttpFileUploadUtil*() =
        discard HttpFileUploadUtil.instance


