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
# package org.allbinary.logic.visual.transform.template

{.warning[UnusedImport]: off.}
import allbinary_java

type
    XslData* = ref object of JObject
        NAME*: string
        ROOT_IMPORT_URI*: string

proc newXslData*(): XslData
proc initXslData*(this: XslData)
proc getInstance*(t: typedesc[XslData]): XslData {.discardable.}


var XslData_instanceValue: XslData
var XslData_instanceSet = false
var XslData_instanceFailed = false
proc instance*(t: typedesc[XslData]): XslData =
    if not XslData_instanceSet:
        XslData_instanceSet = true
        try:
            XslData_instanceValue = newXslData()
        except JException:
            XslData_instanceFailed = true
            raise
    elif XslData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XslData")
    XslData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsXslData(this: XslData) =
    this.NAME = "XSL_NAME"
    this.ROOT_IMPORT_URI = "ROOT_IMPORT_URI"
    discard

proc getInstance*(t: typedesc[XslData]): XslData {.discardable.} =
        return XslData.instance

proc initXslData*(this: XslData) =
        this.initFieldsXslData()
        discard

proc newXslData*(): XslData =
    result = jnewNamed(XslData(), "org.allbinary.logic.visual.transform.template.XslData")
    initXslData(result)

when defined(jStaticCheck):
    proc jStaticCheckXslData() {.used.} =
        discard XslData.getInstance()
        discard XslData.instance


when defined(jClinits):
    proc jclinitXslData*() =
        discard XslData.instance


