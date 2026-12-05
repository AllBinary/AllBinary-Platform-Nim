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
import org/allbinary/logic/communication/http/AcceptableResponse as AcceptableResponseModule
export AcceptableResponseModule

type
    AcceptableResponseFactory* = ref object of JObject
        HTML*: AcceptableResponse
        WML*: AcceptableResponse
        VXML*: AcceptableResponse

proc newAcceptableResponseFactory*(): AcceptableResponseFactory
proc getInstance*(t: typedesc[AcceptableResponseFactory]): AcceptableResponseFactory {.discardable.}


var AcceptableResponseFactory_instanceValue: AcceptableResponseFactory
var AcceptableResponseFactory_instanceSet = false
proc instance*(t: typedesc[AcceptableResponseFactory]): AcceptableResponseFactory =
    if not AcceptableResponseFactory_instanceSet:
        AcceptableResponseFactory_instanceSet = true
        AcceptableResponseFactory_instanceValue = newAcceptableResponseFactory()
    AcceptableResponseFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAcceptableResponseFactory(this: AcceptableResponseFactory) =
    this.HTML = newAcceptableResponse("text/html", "html", 0)
    this.WML = newAcceptableResponse("text/wml", "wml", 1)
    this.VXML = newAcceptableResponse("text/vxml", "vxml", 2)
    discard

proc initAcceptableResponseFactory*(this: AcceptableResponseFactory) =
    this.initFieldsAcceptableResponseFactory()

proc newAcceptableResponseFactory*(): AcceptableResponseFactory =
    result = AcceptableResponseFactory()
    initAcceptableResponseFactory(result)

proc getInstance*(t: typedesc[AcceptableResponseFactory]): AcceptableResponseFactory {.discardable.} =
        return AcceptableResponseFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckAcceptableResponseFactory() {.used.} =
        discard AcceptableResponseFactory.getInstance()
        discard AcceptableResponseFactory.instance


