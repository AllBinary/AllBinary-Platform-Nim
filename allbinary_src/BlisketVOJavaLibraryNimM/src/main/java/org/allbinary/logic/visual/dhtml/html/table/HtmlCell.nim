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
import org/allbinary/logic/visual/dhtml/html/HtmlTag as HtmlTagModule
export HtmlTagModule

type
    HtmlCell* = ref object of HtmlTag
        END*: string
        START*: string
        ENDTAG*: string
        HEIGHT*: string
        WIDTH*: string
        height*: string
        width*: string
        before*: string
        body*: string
        after*: string

proc newHtmlCell*(before: string, width: string, height: string, after: string): HtmlCell
proc initHtmlCell*(this: HtmlCell, before: string, width: string, height: string, after: string)
method addText*(this: HtmlCell, body: string) {.base.}
method toString*(this: HtmlCell): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsHtmlCell(this: HtmlCell) =
    this.END = ">"
    this.START = "<td "
    this.ENDTAG = "</td>"
    this.HEIGHT = "height"
    this.WIDTH = "width"
    
    
    
    this.body = ""
    
    discard

proc initHtmlCell*(this: HtmlCell, before: string, width: string, height: string, after: string) =
        initHtmlTag(this)
        this.initFieldsHtmlCell()
        this.before = jNewString(before)
        this.after = jNewString(after)
        this.height = jNewString(height)
        this.width = jNewString(width)
        this.addAttribute(this.HEIGHT, this.height)
        this.addAttribute(this.WIDTH, this.width)

proc newHtmlCell*(before: string, width: string, height: string, after: string): HtmlCell =
    result = jnewNamed(HtmlCell(), "org.allbinary.logic.visual.dhtml.html.table.HtmlCell")
    initHtmlCell(result, before, width, height, after)

method addText*(this: HtmlCell, body: string) {.base.} =
        this.body = body

method toString*(this: HtmlCell): string {.discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var jresult: string = stringUtil.EMPTY_STRING
        var attributeKeys: JArray[JObject] = this.otherAttributes.keySet().toArray()
        var attributeSize: int32 = attributeKeys.length
        jresult = this.before
        jresult = jresult & jstr(this.START)
        jresult = jresult & jstr(" ")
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
        jresult = jresult & jstr(this.body)
        jresult = jresult & jstr(this.ENDTAG)
        jresult = jresult & jstr(this.after)
        return jresult

when declared(newHtmlCellHook4):
    newHtmlCellHook4 = proc (before: string, width: string, height: string, after: string): HtmlTag = newHtmlCell(before, width, height, after)

