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
    MultipartRequestParamsData* = ref object of JObject

proc newMultipartRequestParamsData*(): MultipartRequestParamsData
proc initMultipartRequestParamsData*(this: MultipartRequestParamsData)

var MultipartRequestParamsData_HASHMAPValue: string
var MultipartRequestParamsData_HASHMAPSet = false
var MultipartRequestParamsData_HASHMAPFailed = false
proc HASHMAP*(t: typedesc[MultipartRequestParamsData]): string =
    if not MultipartRequestParamsData_HASHMAPSet:
        MultipartRequestParamsData_HASHMAPSet = true
        try:
            MultipartRequestParamsData_HASHMAPValue = "MULTIPART_REQUEST_HASHMAP"
        except JException:
            MultipartRequestParamsData_HASHMAPFailed = true
            raise
    elif MultipartRequestParamsData_HASHMAPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MultipartRequestParamsData")
    MultipartRequestParamsData_HASHMAPValue



proc initMultipartRequestParamsData*(this: MultipartRequestParamsData) =
        discard
        discard

proc newMultipartRequestParamsData*(): MultipartRequestParamsData =
    result = jnewNamed(MultipartRequestParamsData(), "org.allbinary.logic.communication.http.request.MultipartRequestParamsData")
    initMultipartRequestParamsData(result)

