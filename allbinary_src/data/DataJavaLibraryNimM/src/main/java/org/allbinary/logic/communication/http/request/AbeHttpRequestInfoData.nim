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
    AbeHttpRequestInfoData* = ref object of JObject
        HTTP_USER_AGENT*: string
        REMOTE_ADDRESS*: string
        REMOTE_HOST*: string
        REMOTE_HOST_BY_ADDRESS*: string
        REMOTE_PORT*: string
        REQUEST_FILE_PATH*: string

proc newAbeHttpRequestInfoData*(): AbeHttpRequestInfoData
proc initAbeHttpRequestInfoData*(this: AbeHttpRequestInfoData)
proc getInstance*(t: typedesc[AbeHttpRequestInfoData]): AbeHttpRequestInfoData {.discardable.}


var AbeHttpRequestInfoData_instanceValue: AbeHttpRequestInfoData
var AbeHttpRequestInfoData_instanceSet = false
var AbeHttpRequestInfoData_instanceFailed = false
proc instance*(t: typedesc[AbeHttpRequestInfoData]): AbeHttpRequestInfoData =
    if not AbeHttpRequestInfoData_instanceSet:
        AbeHttpRequestInfoData_instanceSet = true
        try:
            AbeHttpRequestInfoData_instanceValue = newAbeHttpRequestInfoData()
        except JException:
            AbeHttpRequestInfoData_instanceFailed = true
            raise
    elif AbeHttpRequestInfoData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbeHttpRequestInfoData")
    AbeHttpRequestInfoData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbeHttpRequestInfoData(this: AbeHttpRequestInfoData) =
    this.HTTP_USER_AGENT = "HTTP_USER_AGENT"
    this.REMOTE_ADDRESS = "REMOTE_ADDRESS"
    this.REMOTE_HOST = "REMOTE_HOST"
    this.REMOTE_HOST_BY_ADDRESS = "REMOTE_HOST_BY_ADDRESS"
    this.REMOTE_PORT = "REMOTE_PORT"
    this.REQUEST_FILE_PATH = "REQUEST_FILE_PATH"
    discard

proc getInstance*(t: typedesc[AbeHttpRequestInfoData]): AbeHttpRequestInfoData {.discardable.} =
        return AbeHttpRequestInfoData.instance

proc initAbeHttpRequestInfoData*(this: AbeHttpRequestInfoData) =
        this.initFieldsAbeHttpRequestInfoData()
        discard

proc newAbeHttpRequestInfoData*(): AbeHttpRequestInfoData =
    result = jnewNamed(AbeHttpRequestInfoData(), "org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData")
    initAbeHttpRequestInfoData(result)

when defined(jStaticCheck):
    proc jStaticCheckAbeHttpRequestInfoData() {.used.} =
        discard AbeHttpRequestInfoData.getInstance()
        discard AbeHttpRequestInfoData.instance


when defined(jClinits):
    proc jclinitAbeHttpRequestInfoData*() =
        discard AbeHttpRequestInfoData.instance


