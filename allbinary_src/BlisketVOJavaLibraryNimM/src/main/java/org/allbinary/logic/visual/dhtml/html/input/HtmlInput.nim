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
import org/allbinary/logic/visual/dhtml/html/HtmlTag as HtmlTagModule
export HtmlTagModule

type
    HtmlInput* = ref object of HtmlTag
        END*: string
        STARTINPUT*: string
        ENDINPUT*: string
        TYPE*: string
        NAME*: string
        before*: string
        `type`*: string
        name*: string
        after*: string

proc newHtmlInput*(before: string, `type`: string, name: string, after: string): HtmlInput
proc initHtmlInput*(this: HtmlInput, before: string, `type`: string, name: string, after: string)
method toString*(this: HtmlInput): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsHtmlInput(this: HtmlInput) =
    this.END = ">"
    this.STARTINPUT = "<INPUT "
    this.ENDINPUT = "</INPUT>"
    this.TYPE = "TYPE=\""
    this.NAME = "NAME=\""
    
    
    
    
    discard

proc initHtmlInput*(this: HtmlInput, before: string, `type`: string, name: string, after: string) =
        initHtmlTag(this)
        this.initFieldsHtmlInput()
        this.before = before
        this.`type` = `type`
        this.name = name
        this.after = after

proc newHtmlInput*(before: string, `type`: string, name: string, after: string): HtmlInput =
    result = jnewNamed(HtmlInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlInput")
    initHtmlInput(result, before, `type`, name, after)

method toString*(this: HtmlInput): string {.discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var jresult: string = stringUtil.EMPTY_STRING
        var attributeKeys: JArray[JObject] = this.otherAttributes.keySet().toArray()
        var attributeSize: int32 = attributeKeys.length
        jresult = this.before
        jresult = jresult & jstr(this.STARTINPUT)
        jresult = jresult & jstr(this.TYPE)
        jresult = jresult & jstr(this.`type`)
        jresult = jresult & jstr("\" ")
        jresult = jresult & jstr(this.NAME)
        jresult = jresult & jstr(this.name)
        jresult = jresult & jstr("\" ")
        block:
            var i: int32 = 0
            while i < attributeSize:
                defer: i = i +% 1
                var key: string = jCastString(attributeKeys[i])
                var value: string = jCastString(this.otherAttributes.get(key))
                if (not jIsNil(value)) and jCompareTo(value, stringUtil.EMPTY_STRING) != 0:
                    jresult = jresult & jstr(key)
                    jresult = jresult & jstr("=\"")
                    jresult = jresult & jstr(value)
                    jresult = jresult & jstr("\" ")
        jresult = jresult & jstr(this.END)
        jresult = jresult & jstr(this.ENDINPUT)
        jresult = jresult & jstr(this.after)
        return jresult

when declared(newHtmlInputHook4):
    newHtmlInputHook4 = proc (before: string, `type`: string, name: string, after: string): HtmlTag = newHtmlInput(before, `type`, name, after)

