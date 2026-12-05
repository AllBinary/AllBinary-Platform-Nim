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
# package org.allbinary.logic.visual.dhtml.style.color

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ColorData* = ref object of JObject
        NAME*: string

proc newColorData*(): ColorData
proc initColorData*(this: ColorData)
proc getInstance*(t: typedesc[ColorData]): ColorData {.discardable.}


var ColorData_instanceValue: ColorData
var ColorData_instanceSet = false
proc instance*(t: typedesc[ColorData]): ColorData =
    if not ColorData_instanceSet:
        ColorData_instanceSet = true
        ColorData_instanceValue = newColorData()
    ColorData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsColorData(this: ColorData) =
    this.NAME = "COLOR_NAME"
    discard

proc getInstance*(t: typedesc[ColorData]): ColorData {.discardable.} =
        return ColorData.instance

proc initColorData*(this: ColorData) =
        this.initFieldsColorData()
        discard

proc newColorData*(): ColorData =
    result = ColorData()
    initColorData(result)

when defined(jStaticCheck):
    proc jStaticCheckColorData() {.used.} =
        discard ColorData.getInstance()
        discard ColorData.instance


