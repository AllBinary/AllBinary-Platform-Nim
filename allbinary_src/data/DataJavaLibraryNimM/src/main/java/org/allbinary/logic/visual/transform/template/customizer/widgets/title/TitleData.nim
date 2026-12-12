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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TitleData* = ref object of JObject
        NAME*: string
        TEXT*: string
        VIEWNAMEKEY*: string
        MAXLEN*: int32

proc newTitleData*(): TitleData
proc initTitleData*(this: TitleData)
proc getInstance*(t: typedesc[TitleData]): TitleData {.discardable.}


var TitleData_instanceValue: TitleData
var TitleData_instanceSet = false
var TitleData_instanceFailed = false
proc instance*(t: typedesc[TitleData]): TitleData =
    if not TitleData_instanceSet:
        TitleData_instanceSet = true
        try:
            TitleData_instanceValue = newTitleData()
        except JException:
            TitleData_instanceFailed = true
            raise
    elif TitleData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TitleData")
    TitleData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTitleData(this: TitleData) =
    this.NAME = "TITLE_NAME"
    this.TEXT = "TITLE_TEXT"
    this.VIEWNAMEKEY = "Title"
    this.MAXLEN = 255
    discard

proc getInstance*(t: typedesc[TitleData]): TitleData {.discardable.} =
        return TitleData.instance

proc initTitleData*(this: TitleData) =
        this.initFieldsTitleData()
        discard

proc newTitleData*(): TitleData =
    result = jnewNamed(TitleData(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData")
    initTitleData(result)

when defined(jStaticCheck):
    proc jStaticCheckTitleData() {.used.} =
        discard TitleData.getInstance()
        discard TitleData.instance


when defined(jClinits):
    proc jclinitTitleData*() =
        discard TitleData.instance


