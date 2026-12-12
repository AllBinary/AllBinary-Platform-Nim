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
# package org.allbinary.logic.visual.dhtml.style.css.property.color.background

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BackgroundColorData* = ref object of JObject
        VALUE*: string

proc newBackgroundColorData*(): BackgroundColorData
proc initBackgroundColorData*(this: BackgroundColorData)
proc getInstance*(t: typedesc[BackgroundColorData]): BackgroundColorData {.discardable.}


var BackgroundColorData_instanceValue: BackgroundColorData
var BackgroundColorData_instanceSet = false
var BackgroundColorData_instanceFailed = false
proc instance*(t: typedesc[BackgroundColorData]): BackgroundColorData =
    if not BackgroundColorData_instanceSet:
        BackgroundColorData_instanceSet = true
        try:
            BackgroundColorData_instanceValue = newBackgroundColorData()
        except JException:
            BackgroundColorData_instanceFailed = true
            raise
    elif BackgroundColorData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BackgroundColorData")
    BackgroundColorData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBackgroundColorData(this: BackgroundColorData) =
    this.VALUE = "background-color"
    discard

proc getInstance*(t: typedesc[BackgroundColorData]): BackgroundColorData {.discardable.} =
        return BackgroundColorData.instance

proc initBackgroundColorData*(this: BackgroundColorData) =
        this.initFieldsBackgroundColorData()
        discard

proc newBackgroundColorData*(): BackgroundColorData =
    result = jnewNamed(BackgroundColorData(), "org.allbinary.logic.visual.dhtml.style.css.property.color.background.BackgroundColorData")
    initBackgroundColorData(result)

when defined(jStaticCheck):
    proc jStaticCheckBackgroundColorData() {.used.} =
        discard BackgroundColorData.getInstance()
        discard BackgroundColorData.instance


when defined(jClinits):
    proc jclinitBackgroundColorData*() =
        discard BackgroundColorData.instance


