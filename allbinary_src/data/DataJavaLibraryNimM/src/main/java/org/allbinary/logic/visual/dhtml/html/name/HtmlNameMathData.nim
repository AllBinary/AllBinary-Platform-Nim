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
# package org.allbinary.logic.visual.dhtml.html.name

{.warning[UnusedImport]: off.}
import allbinary_java

type
    HtmlNameMathData* = ref object of JObject
        EQUALS*: string
        PLUS*: string
        MINUS*: string
        DIVIDE*: string
        MULTIPLY*: string

proc newHtmlNameMathData*(): HtmlNameMathData
proc initHtmlNameMathData*(this: HtmlNameMathData)
proc getInstance*(t: typedesc[HtmlNameMathData]): HtmlNameMathData {.discardable.}


var HtmlNameMathData_instanceValue: HtmlNameMathData
var HtmlNameMathData_instanceSet = false
var HtmlNameMathData_instanceFailed = false
proc instance*(t: typedesc[HtmlNameMathData]): HtmlNameMathData =
    if not HtmlNameMathData_instanceSet:
        HtmlNameMathData_instanceSet = true
        try:
            HtmlNameMathData_instanceValue = newHtmlNameMathData()
        except JException:
            HtmlNameMathData_instanceFailed = true
            raise
    elif HtmlNameMathData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlNameMathData")
    HtmlNameMathData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlNameMathData(this: HtmlNameMathData) =
    this.EQUALS = "_EQUALS_"
    this.PLUS = "_PLUS_"
    this.MINUS = "_MINUS_"
    this.DIVIDE = "_DIVIDE_"
    this.MULTIPLY = "_MULTIPLY_"
    discard

proc getInstance*(t: typedesc[HtmlNameMathData]): HtmlNameMathData {.discardable.} =
        return HtmlNameMathData.instance

proc initHtmlNameMathData*(this: HtmlNameMathData) =
        this.initFieldsHtmlNameMathData()
        discard

proc newHtmlNameMathData*(): HtmlNameMathData =
    result = jnewNamed(HtmlNameMathData(), "org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData")
    initHtmlNameMathData(result)

when defined(jStaticCheck):
    proc jStaticCheckHtmlNameMathData() {.used.} =
        discard HtmlNameMathData.getInstance()
        discard HtmlNameMathData.instance


when defined(jClinits):
    proc jclinitHtmlNameMathData*() =
        discard HtmlNameMathData.instance


