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
    RequestData* = ref object of JObject

proc newRequestData*(): RequestData
proc initRequestData*(this: RequestData)

var RequestData_REQUESTValue: string
var RequestData_REQUESTSet = false
var RequestData_REQUESTFailed = false
proc REQUEST*(t: typedesc[RequestData]): string =
    if not RequestData_REQUESTSet:
        RequestData_REQUESTSet = true
        try:
            RequestData_REQUESTValue = "REQUESTDATA_REQUEST"
        except JException:
            RequestData_REQUESTFailed = true
            raise
    elif RequestData_REQUESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RequestData")
    RequestData_REQUESTValue

var RequestData_PARAMETERValue: string
var RequestData_PARAMETERSet = false
var RequestData_PARAMETERFailed = false
proc PARAMETER*(t: typedesc[RequestData]): string =
    if not RequestData_PARAMETERSet:
        RequestData_PARAMETERSet = true
        try:
            RequestData_PARAMETERValue = "REQUESTDATA_PARAMETER"
        except JException:
            RequestData_PARAMETERFailed = true
            raise
    elif RequestData_PARAMETERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RequestData")
    RequestData_PARAMETERValue

var RequestData_VIEWSValue: string
var RequestData_VIEWSSet = false
var RequestData_VIEWSFailed = false
proc VIEWS*(t: typedesc[RequestData]): string =
    if not RequestData_VIEWSSet:
        RequestData_VIEWSSet = true
        try:
            RequestData_VIEWSValue = "REQUESTDATA_VIEWS"
        except JException:
            RequestData_VIEWSFailed = true
            raise
    elif RequestData_VIEWSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RequestData")
    RequestData_VIEWSValue

var RequestData_VISITORSValue: string
var RequestData_VISITORSSet = false
var RequestData_VISITORSFailed = false
proc VISITORS*(t: typedesc[RequestData]): string =
    if not RequestData_VISITORSSet:
        RequestData_VISITORSSet = true
        try:
            RequestData_VISITORSValue = "REQUESTDATA_VISITORS"
        except JException:
            RequestData_VISITORSFailed = true
            raise
    elif RequestData_VISITORSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RequestData")
    RequestData_VISITORSValue



proc initRequestData*(this: RequestData) =
        discard
        discard

proc newRequestData*(): RequestData =
    result = jnewNamed(RequestData(), "org.allbinary.logic.communication.http.request.RequestData")
    initRequestData(result)

