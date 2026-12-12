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
# package org.allbinary.logic.communication.http.request

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/List as ListModule
export ListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule

type
    MultipartRequestParams* = ref object of RequestParams
        logUtilOfMultipartRequestParams*: LogUtil
        special*: bool

proc newMultipartRequestParams*(request: HttpServletRequest): MultipartRequestParams
proc newMultipartRequestParams*(pageContext: PageContext): MultipartRequestParams
proc initMultipartRequestParams*(this: MultipartRequestParams, request: HttpServletRequest)
proc initMultipartRequestParams*(this: MultipartRequestParams, pageContext: PageContext)
method setSpecial*(this: MultipartRequestParams) {.base.}
method processMultipartRequest*(this: MultipartRequestParams, request: HttpServletRequest) {.base.}
method toHashMap*(this: MultipartRequestParams): HashMap {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/file/upload/AbFileUploadFactory as AbFileUploadFactoryModule
export AbFileUploadFactoryModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/apache/commons/fileupload/FileUploadBase/InvalidContentTypeException as InvalidContentTypeExceptionModule
export InvalidContentTypeExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsMultipartRequestParams(this: MultipartRequestParams) =
    this.logUtilOfMultipartRequestParams = LogUtil.getInstance()
    this.special = false
    discard

proc initMultipartRequestParams*(this: MultipartRequestParams, request: HttpServletRequest) =
        initRequestParams(this)
        this.initFieldsMultipartRequestParams()
        this.processMultipartRequest(request)

proc newMultipartRequestParams*(request: HttpServletRequest): MultipartRequestParams =
    result = jnewNamed(MultipartRequestParams(), "org.allbinary.logic.communication.http.request.MultipartRequestParams")
    initMultipartRequestParams(result, request)

proc initMultipartRequestParams*(this: MultipartRequestParams, pageContext: PageContext) =
        initRequestParams(this)
        this.initFieldsMultipartRequestParams()
        this.processMultipartRequest(HttpServletRequest(JObject(pageContext.getRequest())))

proc newMultipartRequestParams*(pageContext: PageContext): MultipartRequestParams =
    result = jnewNamed(MultipartRequestParams(), "org.allbinary.logic.communication.http.request.MultipartRequestParams")
    initMultipartRequestParams(result, pageContext)

method setSpecial*(this: MultipartRequestParams) {.base.} =
        this.special = true

method processMultipartRequest*(this: MultipartRequestParams, request: HttpServletRequest) {.base.} =
        try:
            var specialRequest: HashMap = StdUtil.getInstance().createHashMap()
            var multipartRequestList: List = AbFileUploadFactory.getInstance().getFileItemStreamList(request)
            if (not jIsNil(multipartRequestList)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    this.logUtilOfMultipartRequestParams.putF(jstr("FileItem List Size: ") & jstr(multipartRequestList.size()), this, "processMultipartRequest()")
                let fileItemArray: JArray[JObject] = multipartRequestList.toArray()
                let size: int32 = fileItemArray.length
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var fileItem: FileItem = FileItem(JObject(fileItemArray[index]))
                        var name: string = fileItem.getName()
                        if StringValidationUtil.getInstance().isEmpty(name):
                            specialRequest.put(fileItem.getFieldName(), fileItem.getString())
                            discard
                        else:
                            specialRequest.put(fileItem.getFieldName(), fileItem)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    this.logUtilOfMultipartRequestParams.putF(jstr("Special Request Data: ") & jstr(specialRequest.toString()), this, "processMultipartRequest()")
                this.setSpecial()
                this.setMap(specialRequest)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "InvalidContentTypeException"):
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    this.logUtilOfMultipartRequestParams.putF("Using Normal RequestParams", this, "processMultipartRequest()")
                jSuperStatement(procCall(RequestParams(this).setMap(request.getParameterMap())))
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUESTERROR):
                    this.logUtilOfMultipartRequestParams.putF("Should Not Occur", this, "processMultipartRequest()")
                jSuperStatement(procCall(RequestParams(this).setMap(request.getParameterMap())))

method toHashMap*(this: MultipartRequestParams): HashMap {.discardable.} =
        if this.special:
            return HashMap(JObject(this.getMap()))
        else:
            return procCall(RequestParams(this).toHashMap())

when declared(newMultipartRequestParamsHook1):
    newMultipartRequestParamsHook1 = proc (request: HttpServletRequest): RequestParams = newMultipartRequestParams(request)

when declared(newMultipartRequestParamsHook1):
    newMultipartRequestParamsHook1 = proc (pageContext: PageContext): RequestParams = newMultipartRequestParams(pageContext)

