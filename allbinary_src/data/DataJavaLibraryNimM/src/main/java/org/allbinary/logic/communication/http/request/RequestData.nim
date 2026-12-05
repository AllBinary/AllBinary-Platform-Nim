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
proc REQUEST*(t: typedesc[RequestData]): string =
    if not RequestData_REQUESTSet:
        RequestData_REQUESTSet = true
        RequestData_REQUESTValue = "REQUESTDATA_REQUEST"
    RequestData_REQUESTValue

var RequestData_PARAMETERValue: string
var RequestData_PARAMETERSet = false
proc PARAMETER*(t: typedesc[RequestData]): string =
    if not RequestData_PARAMETERSet:
        RequestData_PARAMETERSet = true
        RequestData_PARAMETERValue = "REQUESTDATA_PARAMETER"
    RequestData_PARAMETERValue

var RequestData_VIEWSValue: string
var RequestData_VIEWSSet = false
proc VIEWS*(t: typedesc[RequestData]): string =
    if not RequestData_VIEWSSet:
        RequestData_VIEWSSet = true
        RequestData_VIEWSValue = "REQUESTDATA_VIEWS"
    RequestData_VIEWSValue

var RequestData_VISITORSValue: string
var RequestData_VISITORSSet = false
proc VISITORS*(t: typedesc[RequestData]): string =
    if not RequestData_VISITORSSet:
        RequestData_VISITORSSet = true
        RequestData_VISITORSValue = "REQUESTDATA_VISITORS"
    RequestData_VISITORSValue



proc initRequestData*(this: RequestData) =
        discard
        discard

proc newRequestData*(): RequestData =
    result = RequestData()
    initRequestData(result)

