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
# package org.allbinary.logic.visual.dhtml.html.head.meta

{.warning[UnusedImport]: off.}
import allbinary_java

type
    HtmlMetasData* = ref object of JObject
        NAME*: string

proc newHtmlMetasData*(): HtmlMetasData
proc initHtmlMetasData*(this: HtmlMetasData)
proc getInstance*(t: typedesc[HtmlMetasData]): HtmlMetasData {.discardable.}


var HtmlMetasData_instanceValue: HtmlMetasData
var HtmlMetasData_instanceSet = false
var HtmlMetasData_instanceFailed = false
proc instance*(t: typedesc[HtmlMetasData]): HtmlMetasData =
    if not HtmlMetasData_instanceSet:
        HtmlMetasData_instanceSet = true
        try:
            HtmlMetasData_instanceValue = newHtmlMetasData()
        except JException:
            HtmlMetasData_instanceFailed = true
            raise
    elif HtmlMetasData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlMetasData")
    HtmlMetasData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlMetasData(this: HtmlMetasData) =
    this.NAME = "HTMLMETAS_NAME"
    discard

proc initHtmlMetasData*(this: HtmlMetasData) =
        this.initFieldsHtmlMetasData()
        discard

proc newHtmlMetasData*(): HtmlMetasData =
    result = jnewNamed(HtmlMetasData(), "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetasData")
    initHtmlMetasData(result)

proc getInstance*(t: typedesc[HtmlMetasData]): HtmlMetasData {.discardable.} =
        return HtmlMetasData.instance

when defined(jStaticCheck):
    proc jStaticCheckHtmlMetasData() {.used.} =
        discard HtmlMetasData.getInstance()
        discard HtmlMetasData.instance


when defined(jClinits):
    proc jclinitHtmlMetasData*() =
        discard HtmlMetasData.instance


