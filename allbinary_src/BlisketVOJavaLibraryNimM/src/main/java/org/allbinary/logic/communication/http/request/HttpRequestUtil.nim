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

type
    HttpRequestUtil* = ref object of JObject

proc newHttpRequestUtil*(): HttpRequestUtil
proc initHttpRequestUtil*(this: HttpRequestUtil)
proc getInstance*(t: typedesc[HttpRequestUtil]): HttpRequestUtil {.discardable.}
method getLastSeparatorIndex*(this: HttpRequestUtil, requestPath: string): int32 {.base, discardable.}
method generateFileName*(this: HttpRequestUtil, requestPath: string): string {.base, discardable.}

import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule

var HttpRequestUtil_instanceValue: HttpRequestUtil
var HttpRequestUtil_instanceSet = false
var HttpRequestUtil_instanceFailed = false
proc instance*(t: typedesc[HttpRequestUtil]): HttpRequestUtil =
    if not HttpRequestUtil_instanceSet:
        HttpRequestUtil_instanceSet = true
        try:
            HttpRequestUtil_instanceValue = newHttpRequestUtil()
        except JException:
            HttpRequestUtil_instanceFailed = true
            raise
    elif HttpRequestUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HttpRequestUtil")
    HttpRequestUtil_instanceValue


proc getInstance*(t: typedesc[HttpRequestUtil]): HttpRequestUtil {.discardable.} =
        return HttpRequestUtil.instance

proc initHttpRequestUtil*(this: HttpRequestUtil) =
        discard
        discard

proc newHttpRequestUtil*(): HttpRequestUtil =
    result = jnewNamed(HttpRequestUtil(), "org.allbinary.logic.communication.http.request.HttpRequestUtil")
    initHttpRequestUtil(result)

method getLastSeparatorIndex*(this: HttpRequestUtil, requestPath: string): int32 {.base, discardable.} =
        var beginIndex: int32 = jLastIndexOf(requestPath, AbPathData.getInstance().SEPARATOR)
        if beginIndex < 0:
            beginIndex = jLastIndexOf(requestPath, "\\")
        return beginIndex

method generateFileName*(this: HttpRequestUtil, requestPath: string): string {.base, discardable.} =
        var beginIndex: int32 = this.getLastSeparatorIndex(requestPath)
        if beginIndex < 0:
            return requestPath
        else:
            return jSubstring(requestPath, beginIndex +% 1)

when defined(jStaticCheck):
    proc jStaticCheckHttpRequestUtil() {.used.} =
        discard HttpRequestUtil.getInstance()
        discard HttpRequestUtil.instance


when defined(jClinits):
    proc jclinitHttpRequestUtil*() =
        discard HttpRequestUtil.instance


