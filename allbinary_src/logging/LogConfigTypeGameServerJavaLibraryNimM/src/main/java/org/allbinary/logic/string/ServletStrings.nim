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
# package org.allbinary.logic.string

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ServletStrings* = ref object of JObject
        DOPOST*: string
        DOGET*: string
        REQUEST_EXCEPTION*: string

proc newServletStrings*(): ServletStrings
proc getInstance*(t: typedesc[ServletStrings]): ServletStrings {.discardable.}


var ServletStrings_instanceValue: ServletStrings
var ServletStrings_instanceSet = false
var ServletStrings_instanceFailed = false
proc instance*(t: typedesc[ServletStrings]): ServletStrings =
    if not ServletStrings_instanceSet:
        ServletStrings_instanceSet = true
        try:
            ServletStrings_instanceValue = newServletStrings()
        except JException:
            ServletStrings_instanceFailed = true
            raise
    elif ServletStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ServletStrings")
    ServletStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsServletStrings(this: ServletStrings) =
    this.DOPOST = "doPost"
    this.DOGET = "doGet"
    this.REQUEST_EXCEPTION = "Request Failed"
    discard

proc initServletStrings*(this: ServletStrings) =
    this.initFieldsServletStrings()

proc newServletStrings*(): ServletStrings =
    result = jnewNamed(ServletStrings(), "org.allbinary.logic.string.ServletStrings")
    initServletStrings(result)

proc getInstance*(t: typedesc[ServletStrings]): ServletStrings {.discardable.} =
        return ServletStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckServletStrings() {.used.} =
        discard ServletStrings.getInstance()
        discard ServletStrings.instance


when defined(jClinits):
    proc jclinitServletStrings*() =
        discard ServletStrings.instance


