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
# package org.allbinary.logic.visual.dhtml.html

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/visual/dhtml/html/input/HtmlInput as HtmlInputModule
export HtmlInputModule
import org/allbinary/logic/visual/dhtml/html/table/HtmlTable as HtmlTableModule
export HtmlTableModule

type
    HtmlForm* = ref object of JObject
        FORMBEGIN*: string
        END*: string
        FORMEND*: string
        ACTION*: string
        GET*: string
        POST*: string
        METHODS*: JArray[string]
        METHOD*: string
        `method`*: string
        action*: string
        inputs*: BasicArrayList

proc newHtmlForm*(action: string): HtmlForm
proc initHtmlForm*(this: HtmlForm, action: string)
method setPost*(this: HtmlForm) {.base.}
method setGet*(this: HtmlForm) {.base.}
method addInput*(this: HtmlForm, htmlInput: HtmlInput) {.base.}
method addTable*(this: HtmlForm, htmlTable: HtmlTable) {.base.}
method toString*(this: HtmlForm): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsHtmlForm(this: HtmlForm) =
    this.FORMBEGIN = "<form "
    this.END = ">"
    this.FORMEND = "</form>"
    this.ACTION = "ACTION=\""
    this.GET = "GET\""
    this.POST = "POST\""
    this.METHODS = newJArrayFrom[string]([this.GET, this.POST])
    this.METHOD = "METHOD=\""
    this.`method` = ""
    
    
    discard

proc initHtmlForm*(this: HtmlForm, action: string) =
        this.initFieldsHtmlForm()
        this.action = action
        this.inputs = newBasicArrayListD()

proc newHtmlForm*(action: string): HtmlForm =
    result = jnewNamed(HtmlForm(), "org.allbinary.logic.visual.dhtml.html.HtmlForm")
    initHtmlForm(result, action)

method setPost*(this: HtmlForm) {.base.} =
        this.`method` = this.POST

method setGet*(this: HtmlForm) {.base.} =
        this.`method` = this.GET

method addInput*(this: HtmlForm, htmlInput: HtmlInput) {.base.} =
        this.inputs.add(htmlInput)

method addTable*(this: HtmlForm, htmlTable: HtmlTable) {.base.} =
        this.inputs.add(htmlTable)

method toString*(this: HtmlForm): string {.discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var jresult: string = stringUtil.EMPTY_STRING
        var inputArray: JArray[JObject] = this.inputs.toArray()
        var inputSize: int32 = inputArray.length
        jresult = this.FORMBEGIN
        jresult = jresult & jstr(this.METHOD)
        jresult = jresult & jstr(this.`method`)
        jresult = jresult & jstr("\" ")
        jresult = jresult & jstr(this.ACTION)
        jresult = jresult & jstr(this.action)
        jresult = jresult & jstr("\" ")
        jresult = jresult & jstr(this.END)
        block:
            var i: int32 = 0
            while i < inputSize:
                defer: i = i +% 1
                jresult = jresult & jstr(inputArray[i].toString())
                jresult = jresult & jstr(" ")
        jresult = jresult & jstr(this.FORMEND)
        return jresult

