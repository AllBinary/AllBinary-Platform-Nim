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
    HtmlMetaAttributeValuesData* = ref object of JObject
        ABSTRACT*: string
        DESCRIPTION*: string
        KEYWORDS*: string

proc newHtmlMetaAttributeValuesData*(): HtmlMetaAttributeValuesData
proc initHtmlMetaAttributeValuesData*(this: HtmlMetaAttributeValuesData)
proc getInstance*(t: typedesc[HtmlMetaAttributeValuesData]): HtmlMetaAttributeValuesData {.discardable.}


var HtmlMetaAttributeValuesData_instanceValue: HtmlMetaAttributeValuesData
var HtmlMetaAttributeValuesData_instanceSet = false
var HtmlMetaAttributeValuesData_instanceFailed = false
proc instance*(t: typedesc[HtmlMetaAttributeValuesData]): HtmlMetaAttributeValuesData =
    if not HtmlMetaAttributeValuesData_instanceSet:
        HtmlMetaAttributeValuesData_instanceSet = true
        try:
            HtmlMetaAttributeValuesData_instanceValue = newHtmlMetaAttributeValuesData()
        except JException:
            HtmlMetaAttributeValuesData_instanceFailed = true
            raise
    elif HtmlMetaAttributeValuesData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlMetaAttributeValuesData")
    HtmlMetaAttributeValuesData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlMetaAttributeValuesData(this: HtmlMetaAttributeValuesData) =
    this.ABSTRACT = "abstract"
    this.DESCRIPTION = "description"
    this.KEYWORDS = "keywords"
    discard

proc getInstance*(t: typedesc[HtmlMetaAttributeValuesData]): HtmlMetaAttributeValuesData {.discardable.} =
        return HtmlMetaAttributeValuesData.instance

proc initHtmlMetaAttributeValuesData*(this: HtmlMetaAttributeValuesData) =
        this.initFieldsHtmlMetaAttributeValuesData()
        discard

proc newHtmlMetaAttributeValuesData*(): HtmlMetaAttributeValuesData =
    result = jnewNamed(HtmlMetaAttributeValuesData(), "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData")
    initHtmlMetaAttributeValuesData(result)

when defined(jStaticCheck):
    proc jStaticCheckHtmlMetaAttributeValuesData() {.used.} =
        discard HtmlMetaAttributeValuesData.getInstance()
        discard HtmlMetaAttributeValuesData.instance


when defined(jClinits):
    proc jclinitHtmlMetaAttributeValuesData*() =
        discard HtmlMetaAttributeValuesData.instance


