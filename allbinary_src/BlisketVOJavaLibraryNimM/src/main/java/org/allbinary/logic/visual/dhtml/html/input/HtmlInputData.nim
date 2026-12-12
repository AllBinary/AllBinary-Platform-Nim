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
# package org.allbinary.logic.visual.dhtml.html.input

{.warning[UnusedImport]: off.}
import allbinary_java

type
    HtmlInputData* = ref object of JObject
        TEXT*: string
        RADIO*: string
        CHECKBOX*: string
        HIDDEN*: string
        IMAGE*: string
        PASSWORD*: string
        RESET*: string
        SUBMIT*: string
        TYPES*: JArray[string]

proc newHtmlInputData*(): HtmlInputData
proc getInstance*(t: typedesc[HtmlInputData]): HtmlInputData {.discardable.}


var HtmlInputData_instanceValue: HtmlInputData
var HtmlInputData_instanceSet = false
var HtmlInputData_instanceFailed = false
proc instance*(t: typedesc[HtmlInputData]): HtmlInputData =
    if not HtmlInputData_instanceSet:
        HtmlInputData_instanceSet = true
        try:
            HtmlInputData_instanceValue = newHtmlInputData()
        except JException:
            HtmlInputData_instanceFailed = true
            raise
    elif HtmlInputData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HtmlInputData")
    HtmlInputData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsHtmlInputData(this: HtmlInputData) =
    this.TEXT = "text"
    this.RADIO = "radio"
    this.CHECKBOX = "checkbox"
    this.HIDDEN = "hidden"
    this.IMAGE = "image"
    this.PASSWORD = "password"
    this.RESET = "reset"
    this.SUBMIT = "submit"
    this.TYPES = newJArrayFrom[string]([this.TEXT, this.RADIO, this.CHECKBOX, this.HIDDEN, this.IMAGE, this.PASSWORD, this.RADIO, this.RESET, this.SUBMIT])
    discard

proc initHtmlInputData*(this: HtmlInputData) =
    this.initFieldsHtmlInputData()

proc newHtmlInputData*(): HtmlInputData =
    result = jnewNamed(HtmlInputData(), "org.allbinary.logic.visual.dhtml.html.input.HtmlInputData")
    initHtmlInputData(result)

proc getInstance*(t: typedesc[HtmlInputData]): HtmlInputData {.discardable.} =
        return HtmlInputData.instance

when defined(jStaticCheck):
    proc jStaticCheckHtmlInputData() {.used.} =
        discard HtmlInputData.getInstance()
        discard HtmlInputData.instance


when defined(jClinits):
    proc jclinitHtmlInputData*() =
        discard HtmlInputData.instance


