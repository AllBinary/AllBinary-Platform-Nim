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
proc instance*(t: typedesc[ThemesData]): ThemesData =
    if not ThemesData_instanceSet:
        ThemesData_instanceSet = true
        ThemesData_instanceValue = newThemesData()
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
    result = ThemesData()
    initThemesData(result)

when defined(jStaticCheck):
    proc jStaticCheckThemesData() {.used.} =
        discard ThemesData.getInstance()
        discard ThemesData.instance


