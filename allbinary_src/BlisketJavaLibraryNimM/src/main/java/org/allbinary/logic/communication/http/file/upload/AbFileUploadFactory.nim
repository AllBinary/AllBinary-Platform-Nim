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
import java/util/ArrayList as ArrayListModule
export ArrayListModule
import java/util/List as ListModule
export ListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    AbFileUploadFactory* = ref object of JObject
        logUtil*: LogUtil

proc newAbFileUploadFactory*(): AbFileUploadFactory
proc initAbFileUploadFactory*(this: AbFileUploadFactory)
proc getInstance*(t: typedesc[AbFileUploadFactory]): AbFileUploadFactory {.discardable.}
method getFileItemStreamList*(this: AbFileUploadFactory, httpServletRequest: HttpServletRequest): List {.base, discardable.}
method getFileItemList*(this: AbFileUploadFactory, httpServletRequest: HttpServletRequest): List {.base, discardable.}

import org/allbinary/logic/communication/http/AbFileItemFactory as AbFileItemFactoryModule
export AbFileItemFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/apache/commons/fileupload/FileItemIterator as FileItemIteratorModule
export FileItemIteratorModule
import org/apache/commons/fileupload/FileItemStream as FileItemStreamModule
export FileItemStreamModule
import org/apache/commons/fileupload/FileItemUtil as FileItemUtilModule
export FileItemUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/http/file/upload/AbFileUpload as AbFileUploadModule
export AbFileUploadModule
import org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil as HttpFileUploadUtilModule
export HttpFileUploadUtilModule
import org/allbinary/logic/communication/http/file/upload/AbFileItem as AbFileItemModule
export AbFileItemModule

var AbFileUploadFactory_instanceValue: AbFileUploadFactory
var AbFileUploadFactory_instanceSet = false
var AbFileUploadFactory_instanceFailed = false
proc instance*(t: typedesc[AbFileUploadFactory]): AbFileUploadFactory =
    if not AbFileUploadFactory_instanceSet:
        AbFileUploadFactory_instanceSet = true
        try:
            AbFileUploadFactory_instanceValue = newAbFileUploadFactory()
        except JException:
            AbFileUploadFactory_instanceFailed = true
            raise
    elif AbFileUploadFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbFileUploadFactory")
    AbFileUploadFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbFileUploadFactory(this: AbFileUploadFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[AbFileUploadFactory]): AbFileUploadFactory {.discardable.} =
        return AbFileUploadFactory.instance

proc initAbFileUploadFactory*(this: AbFileUploadFactory) =
        this.initFieldsAbFileUploadFactory()
        discard

proc newAbFileUploadFactory*(): AbFileUploadFactory =
    result = jnewNamed(AbFileUploadFactory(), "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory")
    initAbFileUploadFactory(result)

method getFileItemStreamList*(this: AbFileUploadFactory, httpServletRequest: HttpServletRequest): List {.base, discardable.} =
        try:
            var fileUpload: AbFileUpload = newAbFileUpload(newAbFileItemFactory())
            var `iterator`: FileItemIterator = fileUpload.getItemIterator(httpServletRequest)
            var items: List = newArrayList()
            while `iterator`.hasNext():
                var fileItemStream: FileItemStream = `iterator`.next()
                HttpFileUploadUtil.log(fileItemStream)
                var fileItem: AbFileItem = newAbFileItem(fileItemStream.getName(), fileItemStream.getFieldName(), FileItemUtil.getInstance().getBytes(fileItemStream))
                items.add(fileItem)
            return items
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "get()", e)
            raise e

method getFileItemList*(this: AbFileUploadFactory, httpServletRequest: HttpServletRequest): List {.base, discardable.} =
        try:
            var abFileUpload: AbFileUpload = newAbFileUpload(newAbFileItemFactory())
            return abFileUpload.parseRequest(httpServletRequest)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, "get()", e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckAbFileUploadFactory() {.used.} =
        discard AbFileUploadFactory.getInstance()
        discard AbFileUploadFactory.instance


when defined(jClinits):
    proc jclinitAbFileUploadFactory*() =
        discard AbFileUploadFactory.instance


