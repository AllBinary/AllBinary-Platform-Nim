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
    HtmlMetaAttributesData* = ref object of JObject
        NAME_VALUE*: string
        HTTP_EQUIV_VALUE*: string

proc newHtmlMetaAttributesData*(): HtmlMetaAttributesData
proc initHtmlMetaAttributesData*(this: HtmlMetaAttributesData)
proc getInstance*(t: typedesc[HtmlMetaAttributesData]): HtmlMetaAttributesData {.discardable.}


var HtmlMetaAttributesData_instanceValue: HtmlMetaAttributesData
var HtmlMetaAttributesData_instanceSet = false
var HtmlMetaAttributesData_instanceFailed = false
proc instance*(t: typedesc[HtmlMetaAttributesData]): HtmlMetaAttributesData =
    if not HtmlMetaAttributesData_instanceSet:
        HtmlMetaAttributesData_instanceSet = true
        try:
            HtmlMetaAttributesData_instanceValue = newHtmlMetaAttributesData()
        except JException:
            HtmlMetaAttributesData_instanceFailed = true
            raise
    elif HtmlMetaAttributesData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlMetaAttributesData")
    HtmlMetaAttributesData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlMetaAttributesData(this: HtmlMetaAttributesData) =
    this.NAME_VALUE = "name"
    this.HTTP_EQUIV_VALUE = "http-equiv"
    discard

proc getInstance*(t: typedesc[HtmlMetaAttributesData]): HtmlMetaAttributesData {.discardable.} =
        return HtmlMetaAttributesData.instance

proc initHtmlMetaAttributesData*(this: HtmlMetaAttributesData) =
        this.initFieldsHtmlMetaAttributesData()
        discard

proc newHtmlMetaAttributesData*(): HtmlMetaAttributesData =
    result = jnewNamed(HtmlMetaAttributesData(), "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributesData")
    initHtmlMetaAttributesData(result)

when defined(jStaticCheck):
    proc jStaticCheckHtmlMetaAttributesData() {.used.} =
        discard HtmlMetaAttributesData.getInstance()
        discard HtmlMetaAttributesData.instance


when defined(jClinits):
    proc jclinitHtmlMetaAttributesData*() =
        discard HtmlMetaAttributesData.instance


