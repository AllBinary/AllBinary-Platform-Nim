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
    CssPropertyData* = ref object of JObject
        NAME*: string
        VALUES*: string

proc newCssPropertyData*(): CssPropertyData
proc initCssPropertyData*(this: CssPropertyData)
proc getInstance*(t: typedesc[CssPropertyData]): CssPropertyData {.discardable.}


var CssPropertyData_instanceValue: CssPropertyData
var CssPropertyData_instanceSet = false
var CssPropertyData_instanceFailed = false
proc instance*(t: typedesc[CssPropertyData]): CssPropertyData =
    if not CssPropertyData_instanceSet:
        CssPropertyData_instanceSet = true
        try:
            CssPropertyData_instanceValue = newCssPropertyData()
        except JException:
            CssPropertyData_instanceFailed = true
            raise
    elif CssPropertyData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CssPropertyData")
    CssPropertyData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCssPropertyData(this: CssPropertyData) =
    this.NAME = "CSS_PROPERTY_NAME"
    this.VALUES = "CSS_PROPERTY_VALUES"
    discard

proc getInstance*(t: typedesc[CssPropertyData]): CssPropertyData {.discardable.} =
        return CssPropertyData.instance

proc initCssPropertyData*(this: CssPropertyData) =
        this.initFieldsCssPropertyData()
        discard

proc newCssPropertyData*(): CssPropertyData =
    result = jnewNamed(CssPropertyData(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData")
    initCssPropertyData(result)

when defined(jStaticCheck):
    proc jStaticCheckCssPropertyData() {.used.} =
        discard CssPropertyData.getInstance()
        discard CssPropertyData.instance


when defined(jClinits):
    proc jclinitCssPropertyData*() =
        discard CssPropertyData.instance


