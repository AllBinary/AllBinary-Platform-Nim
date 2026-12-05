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
    ColorsData* = ref object of JObject
        NAME*: string

proc newColorsData*(): ColorsData
proc initColorsData*(this: ColorsData)
proc getInstance*(t: typedesc[ColorsData]): ColorsData {.discardable.}


var ColorsData_instanceValue: ColorsData
var ColorsData_instanceSet = false
proc instance*(t: typedesc[ColorsData]): ColorsData =
    if not ColorsData_instanceSet:
        ColorsData_instanceSet = true
        ColorsData_instanceValue = newColorsData()
    ColorsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsColorsData(this: ColorsData) =
    this.NAME = "COLORS_NAME"
    discard

proc getInstance*(t: typedesc[ColorsData]): ColorsData {.discardable.} =
        return ColorsData.instance

proc initColorsData*(this: ColorsData) =
        this.initFieldsColorsData()
        discard

proc newColorsData*(): ColorsData =
    result = ColorsData()
    initColorsData(result)

when defined(jStaticCheck):
    proc jStaticCheckColorsData() {.used.} =
        discard ColorsData.getInstance()
        discard ColorsData.instance


