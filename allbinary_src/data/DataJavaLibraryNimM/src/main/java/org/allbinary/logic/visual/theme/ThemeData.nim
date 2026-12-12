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
    ThemeData* = ref object of JObject
        NAME*: string
        PATH*: string
        PREVIEW_IMAGE_NAME*: string
        PREVIEW_IMAGE_PATH*: string

proc newThemeData*(): ThemeData
proc initThemeData*(this: ThemeData)
proc getInstance*(t: typedesc[ThemeData]): ThemeData {.discardable.}


var ThemeData_instanceValue: ThemeData
var ThemeData_instanceSet = false
var ThemeData_instanceFailed = false
proc instance*(t: typedesc[ThemeData]): ThemeData =
    if not ThemeData_instanceSet:
        ThemeData_instanceSet = true
        try:
            ThemeData_instanceValue = newThemeData()
        except JException:
            ThemeData_instanceFailed = true
            raise
    elif ThemeData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ThemeData")
    ThemeData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsThemeData(this: ThemeData) =
    this.NAME = "THEME_NAME"
    this.PATH = "THEME_PATH"
    this.PREVIEW_IMAGE_NAME = "THEME_PREVIEW_IMAGE_NAME"
    this.PREVIEW_IMAGE_PATH = "THEME_PREVIEW_IMAGE_PATH"
    discard

proc getInstance*(t: typedesc[ThemeData]): ThemeData {.discardable.} =
        return ThemeData.instance

proc initThemeData*(this: ThemeData) =
        this.initFieldsThemeData()
        discard

proc newThemeData*(): ThemeData =
    result = jnewNamed(ThemeData(), "org.allbinary.logic.visual.theme.ThemeData")
    initThemeData(result)

when defined(jStaticCheck):
    proc jStaticCheckThemeData() {.used.} =
        discard ThemeData.getInstance()
        discard ThemeData.instance


when defined(jClinits):
    proc jclinitThemeData*() =
        discard ThemeData.instance


