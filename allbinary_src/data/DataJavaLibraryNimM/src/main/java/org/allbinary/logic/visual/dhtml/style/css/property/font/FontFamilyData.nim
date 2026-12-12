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
# package org.allbinary.logic.visual.dhtml.style.css.property.font

{.warning[UnusedImport]: off.}
import allbinary_java

type
    FontFamilyData* = ref object of JObject
        NAME*: string
        VALUE*: string

proc newFontFamilyData*(): FontFamilyData
proc initFontFamilyData*(this: FontFamilyData)
proc getInstance*(t: typedesc[FontFamilyData]): FontFamilyData {.discardable.}


var FontFamilyData_instanceValue: FontFamilyData
var FontFamilyData_instanceSet = false
var FontFamilyData_instanceFailed = false
proc instance*(t: typedesc[FontFamilyData]): FontFamilyData =
    if not FontFamilyData_instanceSet:
        FontFamilyData_instanceSet = true
        try:
            FontFamilyData_instanceValue = newFontFamilyData()
        except JException:
            FontFamilyData_instanceFailed = true
            raise
    elif FontFamilyData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FontFamilyData")
    FontFamilyData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFontFamilyData(this: FontFamilyData) =
    this.NAME = "FONT_FAMILY_NAME"
    this.VALUE = "font-family"
    discard

proc getInstance*(t: typedesc[FontFamilyData]): FontFamilyData {.discardable.} =
        return FontFamilyData.instance

proc initFontFamilyData*(this: FontFamilyData) =
        this.initFieldsFontFamilyData()
        discard

proc newFontFamilyData*(): FontFamilyData =
    result = jnewNamed(FontFamilyData(), "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyData")
    initFontFamilyData(result)

when defined(jStaticCheck):
    proc jStaticCheckFontFamilyData() {.used.} =
        discard FontFamilyData.getInstance()
        discard FontFamilyData.instance


when defined(jClinits):
    proc jclinitFontFamilyData*() =
        discard FontFamilyData.instance


