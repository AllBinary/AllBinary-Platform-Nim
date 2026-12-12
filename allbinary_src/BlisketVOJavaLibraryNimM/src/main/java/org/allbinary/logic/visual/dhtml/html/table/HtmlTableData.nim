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
# package org.allbinary.logic.visual.dhtml.html.table

{.warning[UnusedImport]: off.}
import allbinary_java

type
    HtmlTableData* = ref object of JObject
        LEFT*: string
        RIGHT*: string
        NONE*: string
        TOP*: string
        BOTTOM*: string
        TOPBOT*: string
        SIDES*: string
        ALL*: string
        BORDERED*: string
        BASIC*: string
        ROWS*: string
        FRAMES*: JArray[string]

proc newHtmlTableData*(): HtmlTableData
proc getInstance*(t: typedesc[HtmlTableData]): HtmlTableData {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var HtmlTableData_instanceValue: HtmlTableData
var HtmlTableData_instanceSet = false
var HtmlTableData_instanceFailed = false
proc instance*(t: typedesc[HtmlTableData]): HtmlTableData =
    if not HtmlTableData_instanceSet:
        HtmlTableData_instanceSet = true
        try:
            HtmlTableData_instanceValue = newHtmlTableData()
        except JException:
            HtmlTableData_instanceFailed = true
            raise
    elif HtmlTableData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlTableData")
    HtmlTableData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlTableData(this: HtmlTableData) =
    this.LEFT = CommonStrings.getInstance().LEFT
    this.RIGHT = CommonStrings.getInstance().RIGHT
    this.NONE = "none"
    this.TOP = "top"
    this.BOTTOM = "bottom"
    this.TOPBOT = "topbot"
    this.SIDES = "sides"
    this.ALL = "all"
    this.BORDERED = "border"
    this.BASIC = "basic"
    this.ROWS = "rows"
    this.FRAMES = newJArrayFrom[string]([this.NONE, this.TOP, this.BOTTOM, this.TOPBOT, this.SIDES, this.ALL, this.BORDERED])
    discard

proc initHtmlTableData*(this: HtmlTableData) =
    this.initFieldsHtmlTableData()

proc newHtmlTableData*(): HtmlTableData =
    result = jnewNamed(HtmlTableData(), "org.allbinary.logic.visual.dhtml.html.table.HtmlTableData")
    initHtmlTableData(result)

proc getInstance*(t: typedesc[HtmlTableData]): HtmlTableData {.discardable.} =
        return HtmlTableData.instance

when defined(jStaticCheck):
    proc jStaticCheckHtmlTableData() {.used.} =
        discard HtmlTableData.getInstance()
        discard HtmlTableData.instance


when defined(jClinits):
    proc jclinitHtmlTableData*() =
        discard HtmlTableData.instance


