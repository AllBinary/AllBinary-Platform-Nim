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
# package org.allbinary.business.page

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PageData* = ref object of JObject
        NAME*: string

proc newPageData*(): PageData
proc initPageData*(this: PageData)
proc getInstance*(t: typedesc[PageData]): PageData {.discardable.}


var PageData_instanceValue: PageData
var PageData_instanceSet = false
var PageData_instanceFailed = false
proc instance*(t: typedesc[PageData]): PageData =
    if not PageData_instanceSet:
        PageData_instanceSet = true
        try:
            PageData_instanceValue = newPageData()
        except JException:
            PageData_instanceFailed = true
            raise
    elif PageData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PageData")
    PageData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPageData(this: PageData) =
    this.NAME = "PAGE_NAME"
    discard

proc getInstance*(t: typedesc[PageData]): PageData {.discardable.} =
        return PageData.instance

proc initPageData*(this: PageData) =
        this.initFieldsPageData()
        discard

proc newPageData*(): PageData =
    result = jnewNamed(PageData(), "org.allbinary.business.page.PageData")
    initPageData(result)

when defined(jStaticCheck):
    proc jStaticCheckPageData() {.used.} =
        discard PageData.getInstance()
        discard PageData.instance


when defined(jClinits):
    proc jclinitPageData*() =
        discard PageData.instance


