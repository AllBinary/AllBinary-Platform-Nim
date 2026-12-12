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
# package org.allbinary.logic.visual.transform.template.customizer.bodies

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BodyData* = ref object of JObject
        NAME*: string
        VIEWNAMEKEY*: string
        MIN*: int32

proc newBodyData*(): BodyData
proc initBodyData*(this: BodyData)
proc getInstance*(t: typedesc[BodyData]): BodyData {.discardable.}


var BodyData_instanceValue: BodyData
var BodyData_instanceSet = false
var BodyData_instanceFailed = false
proc instance*(t: typedesc[BodyData]): BodyData =
    if not BodyData_instanceSet:
        BodyData_instanceSet = true
        try:
            BodyData_instanceValue = newBodyData()
        except JException:
            BodyData_instanceFailed = true
            raise
    elif BodyData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BodyData")
    BodyData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBodyData(this: BodyData) =
    this.NAME = "BODY_NAME"
    this.VIEWNAMEKEY = "Body"
    this.MIN = 0
    discard

proc initBodyData*(this: BodyData) =
        this.initFieldsBodyData()
        discard

proc newBodyData*(): BodyData =
    result = jnewNamed(BodyData(), "org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData")
    initBodyData(result)

proc getInstance*(t: typedesc[BodyData]): BodyData {.discardable.} =
        return BodyData.instance

when defined(jStaticCheck):
    proc jStaticCheckBodyData() {.used.} =
        discard BodyData.getInstance()
        discard BodyData.instance


when defined(jClinits):
    proc jclinitBodyData*() =
        discard BodyData.instance


