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
# package org.allbinary.logic.visual.dhtml.style.css.property

{.warning[UnusedImport]: off.}
import allbinary_java

type
    CssPropertyValueData* = ref object of JObject
        NAME*: string

proc newCssPropertyValueData*(): CssPropertyValueData
proc initCssPropertyValueData*(this: CssPropertyValueData)
proc getInstance*(t: typedesc[CssPropertyValueData]): CssPropertyValueData {.discardable.}


var CssPropertyValueData_instanceValue: CssPropertyValueData
var CssPropertyValueData_instanceSet = false
var CssPropertyValueData_instanceFailed = false
proc instance*(t: typedesc[CssPropertyValueData]): CssPropertyValueData =
    if not CssPropertyValueData_instanceSet:
        CssPropertyValueData_instanceSet = true
        try:
            CssPropertyValueData_instanceValue = newCssPropertyValueData()
        except JException:
            CssPropertyValueData_instanceFailed = true
            raise
    elif CssPropertyValueData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CssPropertyValueData")
    CssPropertyValueData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCssPropertyValueData(this: CssPropertyValueData) =
    this.NAME = "CSS_PROPERTY_VALUE"
    discard

proc getInstance*(t: typedesc[CssPropertyValueData]): CssPropertyValueData {.discardable.} =
        return CssPropertyValueData.instance

proc initCssPropertyValueData*(this: CssPropertyValueData) =
        this.initFieldsCssPropertyValueData()
        discard

proc newCssPropertyValueData*(): CssPropertyValueData =
    result = jnewNamed(CssPropertyValueData(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValueData")
    initCssPropertyValueData(result)

when defined(jStaticCheck):
    proc jStaticCheckCssPropertyValueData() {.used.} =
        discard CssPropertyValueData.getInstance()
        discard CssPropertyValueData.instance


when defined(jClinits):
    proc jclinitCssPropertyValueData*() =
        discard CssPropertyValueData.instance


