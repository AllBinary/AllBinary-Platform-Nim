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
    StyleData* = ref object of JObject
        NAME*: string
        NAMEMAXLEN*: int32

proc newStyleData*(): StyleData
proc initStyleData*(this: StyleData)
proc getInstance*(t: typedesc[StyleData]): StyleData {.discardable.}


var StyleData_instanceValue: StyleData
var StyleData_instanceSet = false
var StyleData_instanceFailed = false
proc instance*(t: typedesc[StyleData]): StyleData =
    if not StyleData_instanceSet:
        StyleData_instanceSet = true
        try:
            StyleData_instanceValue = newStyleData()
        except JException:
            StyleData_instanceFailed = true
            raise
    elif StyleData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StyleData")
    StyleData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStyleData(this: StyleData) =
    this.NAME = "STYLE_NAME"
    this.NAMEMAXLEN = 255
    discard

proc getInstance*(t: typedesc[StyleData]): StyleData {.discardable.} =
        return StyleData.instance

proc initStyleData*(this: StyleData) =
        this.initFieldsStyleData()
        discard

proc newStyleData*(): StyleData =
    result = jnewNamed(StyleData(), "org.allbinary.logic.visual.dhtml.style.StyleData")
    initStyleData(result)

when defined(jStaticCheck):
    proc jStaticCheckStyleData() {.used.} =
        discard StyleData.getInstance()
        discard StyleData.instance


when defined(jClinits):
    proc jclinitStyleData*() =
        discard StyleData.instance


