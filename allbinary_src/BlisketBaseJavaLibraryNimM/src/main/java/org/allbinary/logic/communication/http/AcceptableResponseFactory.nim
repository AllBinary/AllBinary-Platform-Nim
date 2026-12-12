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
var AcceptableResponseFactory_instanceFailed = false
proc instance*(t: typedesc[AcceptableResponseFactory]): AcceptableResponseFactory =
    if not AcceptableResponseFactory_instanceSet:
        AcceptableResponseFactory_instanceSet = true
        try:
            AcceptableResponseFactory_instanceValue = newAcceptableResponseFactory()
        except JException:
            AcceptableResponseFactory_instanceFailed = true
            raise
    elif AcceptableResponseFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AcceptableResponseFactory")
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
    result = jnewNamed(AcceptableResponseFactory(), "org.allbinary.logic.communication.http.AcceptableResponseFactory")
    initAcceptableResponseFactory(result)

proc getInstance*(t: typedesc[AcceptableResponseFactory]): AcceptableResponseFactory {.discardable.} =
        return AcceptableResponseFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckAcceptableResponseFactory() {.used.} =
        discard AcceptableResponseFactory.getInstance()
        discard AcceptableResponseFactory.instance


when defined(jClinits):
    proc jclinitAcceptableResponseFactory*() =
        discard AcceptableResponseFactory.instance


