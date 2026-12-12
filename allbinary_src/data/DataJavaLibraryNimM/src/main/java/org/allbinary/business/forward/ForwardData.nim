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
# package org.allbinary.business.forward

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ForwardData* = ref object of JObject
        PAGE*: string
        NAME*: string
        VALUE*: string

proc newForwardData*(): ForwardData
proc initForwardData*(this: ForwardData)
proc getInstance*(t: typedesc[ForwardData]): ForwardData {.discardable.}


var ForwardData_instanceValue: ForwardData
var ForwardData_instanceSet = false
var ForwardData_instanceFailed = false
proc instance*(t: typedesc[ForwardData]): ForwardData =
    if not ForwardData_instanceSet:
        ForwardData_instanceSet = true
        try:
            ForwardData_instanceValue = newForwardData()
        except JException:
            ForwardData_instanceFailed = true
            raise
    elif ForwardData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ForwardData")
    ForwardData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsForwardData(this: ForwardData) =
    this.PAGE = "FORWARD_PAGE"
    this.NAME = "FORWARD_NAME"
    this.VALUE = "FORWARD_VALUE"
    discard

proc initForwardData*(this: ForwardData) =
        this.initFieldsForwardData()
        discard

proc newForwardData*(): ForwardData =
    result = jnewNamed(ForwardData(), "org.allbinary.business.forward.ForwardData")
    initForwardData(result)

proc getInstance*(t: typedesc[ForwardData]): ForwardData {.discardable.} =
        return ForwardData.instance

when defined(jStaticCheck):
    proc jStaticCheckForwardData() {.used.} =
        discard ForwardData.getInstance()
        discard ForwardData.instance


when defined(jClinits):
    proc jclinitForwardData*() =
        discard ForwardData.instance


