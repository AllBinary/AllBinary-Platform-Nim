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
# package org.allbinary.logic.visual.dhtml.style.css

{.warning[UnusedImport]: off.}
import allbinary_java

type
    CssElementData* = ref object of JObject
        NAME*: string

proc newCssElementData*(): CssElementData
proc initCssElementData*(this: CssElementData)
proc getInstance*(t: typedesc[CssElementData]): CssElementData {.discardable.}


var CssElementData_instanceValue: CssElementData
var CssElementData_instanceSet = false
var CssElementData_instanceFailed = false
proc instance*(t: typedesc[CssElementData]): CssElementData =
    if not CssElementData_instanceSet:
        CssElementData_instanceSet = true
        try:
            CssElementData_instanceValue = newCssElementData()
        except JException:
            CssElementData_instanceFailed = true
            raise
    elif CssElementData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CssElementData")
    CssElementData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCssElementData(this: CssElementData) =
    this.NAME = "CSS_ELEMENT_NAME"
    discard

proc getInstance*(t: typedesc[CssElementData]): CssElementData {.discardable.} =
        return CssElementData.instance

proc initCssElementData*(this: CssElementData) =
        this.initFieldsCssElementData()
        discard

proc newCssElementData*(): CssElementData =
    result = jnewNamed(CssElementData(), "org.allbinary.logic.visual.dhtml.style.css.CssElementData")
    initCssElementData(result)

when defined(jStaticCheck):
    proc jStaticCheckCssElementData() {.used.} =
        discard CssElementData.getInstance()
        discard CssElementData.instance


when defined(jClinits):
    proc jclinitCssElementData*() =
        discard CssElementData.instance


