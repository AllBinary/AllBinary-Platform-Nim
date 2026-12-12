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
# package org.allbinary.logic.visual.dhtml.style

{.warning[UnusedImport]: off.}
import allbinary_java

type
    StylesData* = ref object of JObject
        NAME*: string

proc newStylesData*(): StylesData
proc initStylesData*(this: StylesData)
proc getInstance*(t: typedesc[StylesData]): StylesData {.discardable.}


var StylesData_instanceValue: StylesData
var StylesData_instanceSet = false
var StylesData_instanceFailed = false
proc instance*(t: typedesc[StylesData]): StylesData =
    if not StylesData_instanceSet:
        StylesData_instanceSet = true
        try:
            StylesData_instanceValue = newStylesData()
        except JException:
            StylesData_instanceFailed = true
            raise
    elif StylesData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StylesData")
    StylesData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStylesData(this: StylesData) =
    this.NAME = "STYLES_NAME"
    discard

proc getInstance*(t: typedesc[StylesData]): StylesData {.discardable.} =
        return StylesData.instance

proc initStylesData*(this: StylesData) =
        this.initFieldsStylesData()
        discard

proc newStylesData*(): StylesData =
    result = jnewNamed(StylesData(), "org.allbinary.logic.visual.dhtml.style.StylesData")
    initStylesData(result)

when defined(jStaticCheck):
    proc jStaticCheckStylesData() {.used.} =
        discard StylesData.getInstance()
        discard StylesData.instance


when defined(jClinits):
    proc jclinitStylesData*() =
        discard StylesData.instance


