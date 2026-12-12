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
# package org.allbinary.logic.communication.http

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    AcceptableResponse* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newAcceptableResponse*(candidate: string, tagName: string, index: int32): AcceptableResponse
proc initAcceptableResponse*(this: AcceptableResponse, candidate: string, tagName: string, index: int32)

import org/allbinary/logic/communication/http/AcceptableResponseUtil as AcceptableResponseUtilModule
export AcceptableResponseUtilModule


# Java field initializers run after the base initializer
proc initFieldsAcceptableResponse(this: AcceptableResponse) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initAcceptableResponse*(this: AcceptableResponse, candidate: string, tagName: string, index: int32) =
        this.initFieldsAcceptableResponse()
        this.logUtil.putF(tagName, this, this.commonStrings.CONSTRUCTOR)
        var acceptableResponseUtil: AcceptableResponseUtil = AcceptableResponseUtil.getInstance()
        acceptableResponseUtil.candidateVector.addAt(index, candidate)
        acceptableResponseUtil.tagNameVector.addAt(index, tagName)

proc newAcceptableResponse*(candidate: string, tagName: string, index: int32): AcceptableResponse =
    result = jnewNamed(AcceptableResponse(), "org.allbinary.logic.communication.http.AcceptableResponse")
    initAcceptableResponse(result, candidate, tagName, index)

