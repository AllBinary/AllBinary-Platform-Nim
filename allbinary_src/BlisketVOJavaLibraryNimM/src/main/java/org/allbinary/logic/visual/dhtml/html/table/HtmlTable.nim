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
import org/allbinary/logic/visual/dhtml/html/table/HtmlRow as HtmlRowModule
export HtmlRowModule

type
    HtmlTable* = ref object of HtmlTag
        END*: string
        START*: string
        ENDTAG*: string
        CLASS*: string
        DIRECTION*: string
        ID*: string
        LANG*: string
        UNITS*: string
        BORDER*: string
        CELLPADDING*: string
        CELLSPACING*: string
        COLS*: string
        FLOAT*: string
        FRAME*: string
        RULES*: string
        STYLE*: string
        BORDERCOLLAPSE*: string
        numberOfColumns*: int32
        before*: string
        border*: string
        cellpadding*: string
        cellspacing*: string
        style*: string
        name*: string
        after*: string
        htmlRowsVector*: BasicArrayList

proc newHtmlTable*(before: string, cellpadding: string, cellspacing: string, after: string): HtmlTable
proc initHtmlTable*(this: HtmlTable, before: string, cellpadding: string, cellspacing: string, after: string)
method addRow*(this: HtmlTable, htmlRow: HtmlRow) {.base.}
method toString*(this: HtmlTable): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule


# Java field initializers run after the base initializer
proc initFieldsHtmlTable(this: HtmlTable) =
    this.END = ">"
    this.START = "<table "
    this.ENDTAG = "</table>"
    this.CLASS = "class"
    this.DIRECTION = "dir"
    this.ID = "id"
    this.LANG = "lang"
    this.UNITS = "units"
    this.BORDER = "border"
    this.CELLPADDING = "cellpadding"
    this.CELLSPACING = "cellspacing"
    this.COLS = "cols"
    this.FLOAT = "float"
    this.FRAME = "frame"
    this.RULES = "rules"
    this.STYLE = "style"
    this.BORDERCOLLAPSE = "border-collapse: collapse"
    this.numberOfColumns = 0
    
    this.border = ""
    
    
    this.style = ""
    this.name = ""
    
    
    discard

proc initHtmlTable*(this: HtmlTable, before: string, cellpadding: string, cellspacing: string, after: string) =
        initHtmlTag(this)
        this.initFieldsHtmlTable()
        this.before = before
        this.cellpadding = cellpadding
        this.cellspacing = cellspacing
        this.after = after
        this.htmlRowsVector = newBasicArrayListD()
        this.addAttribute(this.BORDER, CommonPhoneStrings.getInstance().ZERO)
        this.addAttribute(this.CELLPADDING, this.cellpadding)
        this.addAttribute(this.CELLSPACING, this.cellspacing)
        this.addAttribute(this.STYLE, this.BORDERCOLLAPSE)

proc newHtmlTable*(before: string, cellpadding: string, cellspacing: string, after: string): HtmlTable =
    result = jnewNamed(HtmlTable(), "org.allbinary.logic.visual.dhtml.html.table.HtmlTable")
    initHtmlTable(result, before, cellpadding, cellspacing, after)

method addRow*(this: HtmlTable, htmlRow: HtmlRow) {.base.} =
        if this.numberOfColumns < htmlRow.getNumberOfColumns():
            this.numberOfColumns = htmlRow.getNumberOfColumns()
        this.htmlRowsVector.add(htmlRow)

method toString*(this: HtmlTable): string {.discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var jresult: string = stringUtil.EMPTY_STRING
        var attributeKeys: JArray[JObject] = this.otherAttributes.keySet().toArray()
        jresult = this.before
        jresult = jresult & jstr(this.START)
        jresult = jresult & jstr(" ")
        block:
            var i: int32 = 0
            while i < attributeKeys.length:
                defer: i = i +% 1
                var key: string = jCastString(attributeKeys[i])
                var value: string = jCastString(this.otherAttributes.get(key))
                if (not jIsNil(value)) and jCompareTo(value, stringUtil.EMPTY_STRING) != 0:
                    jresult = jresult & jstr(key)
                    jresult = jresult & jstr("=\"")
                    jresult = jresult & jstr(value)
                    jresult = jresult & jstr("\" ")
        jresult = jresult & jstr(this.END)
        let size: int32 = this.htmlRowsVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                jresult = jresult & jstr(this.htmlRowsVector.get(i).toString())
                jresult = jresult & jstr(" ")
        jresult = jresult & jstr(this.ENDTAG)
        jresult = jresult & jstr(this.after)
        return jresult

when declared(newHtmlTableHook4):
    newHtmlTableHook4 = proc (before: string, cellpadding: string, cellspacing: string, after: string): HtmlTag = newHtmlTable(before, cellpadding, cellspacing, after)

