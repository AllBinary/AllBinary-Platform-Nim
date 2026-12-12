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
# package org.allbinary.logic.visual.theme

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ThemesData* = ref object of JObject
        NAME*: string

proc newThemesData*(): ThemesData
proc initThemesData*(this: ThemesData)
proc getInstance*(t: typedesc[ThemesData]): ThemesData {.discardable.}


var ThemesData_instanceValue: ThemesData
var ThemesData_instanceSet = false
var ThemesData_instanceFailed = false
proc instance*(t: typedesc[ThemesData]): ThemesData =
    if not ThemesData_instanceSet:
        ThemesData_instanceSet = true
        try:
            ThemesData_instanceValue = newThemesData()
        except JException:
            ThemesData_instanceFailed = true
            raise
    elif ThemesData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ThemesData")
    ThemesData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsThemesData(this: ThemesData) =
    this.NAME = "THEMES_NAME"
    discard

proc getInstance*(t: typedesc[ThemesData]): ThemesData {.discardable.} =
        return ThemesData.instance

proc initThemesData*(this: ThemesData) =
        this.initFieldsThemesData()
        discard

proc newThemesData*(): ThemesData =
    result = jnewNamed(ThemesData(), "org.allbinary.logic.visual.theme.ThemesData")
    initThemesData(result)

when defined(jStaticCheck):
    proc jStaticCheckThemesData() {.used.} =
        discard ThemesData.getInstance()
        discard ThemesData.instance


when defined(jClinits):
    proc jclinitThemesData*() =
        discard ThemesData.instance


