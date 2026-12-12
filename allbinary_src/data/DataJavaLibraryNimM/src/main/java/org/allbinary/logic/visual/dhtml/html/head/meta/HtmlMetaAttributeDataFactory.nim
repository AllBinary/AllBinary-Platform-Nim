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
import org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaAttributeData as HtmlMetaAttributeDataModule
export HtmlMetaAttributeDataModule

type
    HtmlMetaAttributeDataFactory* = ref object of JObject
        NAME*: HtmlMetaAttributeData
        HTTP_EQUIV*: HtmlMetaAttributeData
        CONTENT*: HtmlMetaAttributeData

proc newHtmlMetaAttributeDataFactory*(): HtmlMetaAttributeDataFactory
proc initHtmlMetaAttributeDataFactory*(this: HtmlMetaAttributeDataFactory)
proc getInstance*(t: typedesc[HtmlMetaAttributeDataFactory]): HtmlMetaAttributeDataFactory {.discardable.}


var HtmlMetaAttributeDataFactory_instanceValue: HtmlMetaAttributeDataFactory
var HtmlMetaAttributeDataFactory_instanceSet = false
var HtmlMetaAttributeDataFactory_instanceFailed = false
proc instance*(t: typedesc[HtmlMetaAttributeDataFactory]): HtmlMetaAttributeDataFactory =
    if not HtmlMetaAttributeDataFactory_instanceSet:
        HtmlMetaAttributeDataFactory_instanceSet = true
        try:
            HtmlMetaAttributeDataFactory_instanceValue = newHtmlMetaAttributeDataFactory()
        except JException:
            HtmlMetaAttributeDataFactory_instanceFailed = true
            raise
    elif HtmlMetaAttributeDataFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlMetaAttributeDataFactory")
    HtmlMetaAttributeDataFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlMetaAttributeDataFactory(this: HtmlMetaAttributeDataFactory) =
    this.NAME = newHtmlMetaAttributeData(0, "HTMLMETA_ATTRIBUTE_NAME")
    this.HTTP_EQUIV = newHtmlMetaAttributeData(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV")
    this.CONTENT = newHtmlMetaAttributeData(2, "HTMLMETA_ATTRIBUTE_CONTENT")
    discard

proc getInstance*(t: typedesc[HtmlMetaAttributeDataFactory]): HtmlMetaAttributeDataFactory {.discardable.} =
        return HtmlMetaAttributeDataFactory.instance

proc initHtmlMetaAttributeDataFactory*(this: HtmlMetaAttributeDataFactory) =
        this.initFieldsHtmlMetaAttributeDataFactory()
        discard

proc newHtmlMetaAttributeDataFactory*(): HtmlMetaAttributeDataFactory =
    result = jnewNamed(HtmlMetaAttributeDataFactory(), "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory")
    initHtmlMetaAttributeDataFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckHtmlMetaAttributeDataFactory() {.used.} =
        discard HtmlMetaAttributeDataFactory.getInstance()
        discard HtmlMetaAttributeDataFactory.instance


when defined(jClinits):
    proc jclinitHtmlMetaAttributeDataFactory*() =
        discard HtmlMetaAttributeDataFactory.instance


