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
    HtmlMetaData* = ref object of JObject
        NAME*: string
        LABEL*: string
        VALUE*: string

proc newHtmlMetaData*(): HtmlMetaData
proc initHtmlMetaData*(this: HtmlMetaData)
proc getInstance*(t: typedesc[HtmlMetaData]): HtmlMetaData {.discardable.}


var HtmlMetaData_instanceValue: HtmlMetaData
var HtmlMetaData_instanceSet = false
var HtmlMetaData_instanceFailed = false
proc instance*(t: typedesc[HtmlMetaData]): HtmlMetaData =
    if not HtmlMetaData_instanceSet:
        HtmlMetaData_instanceSet = true
        try:
            HtmlMetaData_instanceValue = newHtmlMetaData()
        except JException:
            HtmlMetaData_instanceFailed = true
            raise
    elif HtmlMetaData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlMetaData")
    HtmlMetaData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlMetaData(this: HtmlMetaData) =
    this.NAME = "HTMLMETA_NAME"
    this.LABEL = "HTMLMETA_LABEL"
    this.VALUE = "meta"
    discard

proc initHtmlMetaData*(this: HtmlMetaData) =
        this.initFieldsHtmlMetaData()
        discard

proc newHtmlMetaData*(): HtmlMetaData =
    result = jnewNamed(HtmlMetaData(), "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData")
    initHtmlMetaData(result)

proc getInstance*(t: typedesc[HtmlMetaData]): HtmlMetaData {.discardable.} =
        return HtmlMetaData.instance

when defined(jStaticCheck):
    proc jStaticCheckHtmlMetaData() {.used.} =
        discard HtmlMetaData.getInstance()
        discard HtmlMetaData.instance


when defined(jClinits):
    proc jclinitHtmlMetaData*() =
        discard HtmlMetaData.instance


