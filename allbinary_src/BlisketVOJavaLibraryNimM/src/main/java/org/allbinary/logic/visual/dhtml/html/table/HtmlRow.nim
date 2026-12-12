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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/visual/dhtml/html/HtmlTag as HtmlTagModule
export HtmlTagModule
import org/allbinary/logic/visual/dhtml/html/table/HtmlCell as HtmlCellModule
export HtmlCellModule

type
    HtmlRow* = ref object of HtmlTag
        END*: string
        START*: string
        ENDTAG*: string
        numberOfColumns*: int32
        before*: string
        after*: string
        htmlCellsVector*: BasicArrayList

proc newHtmlRow*(before: string, after: string): HtmlRow
proc initHtmlRow*(this: HtmlRow, before: string, after: string)
method addCell*(this: HtmlRow, htmlCell: HtmlCell) {.base.}
method getNumberOfColumns*(this: HtmlRow): int32 {.base, discardable.}
method toString*(this: HtmlRow): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsHtmlRow(this: HtmlRow) =
    this.END = ">"
    this.START = "<tr "
    this.ENDTAG = "</tr>"
    this.numberOfColumns = 0
    
    
    
    discard

proc initHtmlRow*(this: HtmlRow, before: string, after: string) =
        initHtmlTag(this)
        this.initFieldsHtmlRow()
        this.before = jNewString(before)
        this.after = jNewString(after)
        this.htmlCellsVector = newBasicArrayListD()

proc newHtmlRow*(before: string, after: string): HtmlRow =
    result = jnewNamed(HtmlRow(), "org.allbinary.logic.visual.dhtml.html.table.HtmlRow")
    initHtmlRow(result, before, after)

method addCell*(this: HtmlRow, htmlCell: HtmlCell) {.base.} =
        this.htmlCellsVector.add(htmlCell)
        this.numberOfColumns = this.numberOfColumns +% 1

method getNumberOfColumns*(this: HtmlRow): int32 {.base, discardable.} =
        return this.numberOfColumns

method toString*(this: HtmlRow): string {.discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var jresult: string = stringUtil.EMPTY_STRING
        var attributeKeys: JArray[JObject] = this.otherAttributes.keySet().toArray()
        var attributeSize: int32 = attributeKeys.length
        var cellSize: int32 = this.htmlCellsVector.size()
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
        block:
            var i: int32 = 0
            while i < cellSize:
                defer: i = i +% 1
                jresult = jresult & jstr(this.htmlCellsVector.get(i).toString())
                jresult = jresult & jstr(" ")
        jresult = jresult & jstr(this.ENDTAG)
        jresult = jresult & jstr(this.after)
        return jresult

when declared(newHtmlRowHook2):
    newHtmlRowHook2 = proc (before: string, after: string): HtmlTag = newHtmlRow(before, after)

