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
# package org.allbinary.logic.visual.dhtml.html.select

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/visual/dhtml/html/HtmlTag as HtmlTagModule
export HtmlTagModule

type
    HtmlSelect* = ref object of HtmlTag
        END*: string
        STARTSELECT*: string
        ENDSELECT*: string
        SIZE*: string
        NAME*: string
        STARTOPTION*: string
        SELETED*: string
        ENDOPTION*: string
        before*: string
        name*: string
        after*: string
        size*: string
        selected*: string
        options*: BasicArrayList
        multiple*: string
        isMultipleSelect*: bool

proc newHtmlSelect*(before: string, size: string, name: string, after: string): HtmlSelect
proc initHtmlSelect*(this: HtmlSelect, before: string, size: string, name: string, after: string)
method addOption*(this: HtmlSelect, key: string) {.base.}
method addOptions*(this: HtmlSelect, fileName: string) {.base.}
method setSelected*(this: HtmlSelect, selected: string) {.base.}
method isMultiple*(this: HtmlSelect): bool {.base, discardable.}
method setMultiple*(this: HtmlSelect, value: bool) {.base.}
method getOptions*(this: HtmlSelect): string {.base, discardable.}
method toString*(this: HtmlSelect): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/io/LineReader as LineReaderModule
export LineReaderModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsHtmlSelect(this: HtmlSelect) =
    this.END = ">"
    this.STARTSELECT = "<SELECT "
    this.ENDSELECT = "</SELECT>"
    this.SIZE = "SIZE=\""
    this.NAME = "NAME=\""
    this.STARTOPTION = "<OPTION"
    this.SELETED = "SELECTED"
    this.ENDOPTION = "</OPTION>"
    
    
    
    
    this.selected = ""
    
    this.multiple = "multiple"
    this.isMultipleSelect = false
    discard

proc initHtmlSelect*(this: HtmlSelect, before: string, size: string, name: string, after: string) =
        initHtmlTag(this)
        this.initFieldsHtmlSelect()
        this.before = before
        this.size = size
        this.name = name
        this.after = after
        this.options = newBasicArrayListD()

proc newHtmlSelect*(before: string, size: string, name: string, after: string): HtmlSelect =
    result = jnewNamed(HtmlSelect(), "org.allbinary.logic.visual.dhtml.html.select.HtmlSelect")
    initHtmlSelect(result, before, size, name, after)

method addOption*(this: HtmlSelect, key: string) {.base.} =
        this.options.add(key)

method addOptions*(this: HtmlSelect, fileName: string) {.base.} =
        try:
            var lineReader: LineReader = newLineReader(fileName)
            while lineReader.hasNext():
                var option: string = lineReader.next()
                this.addOption(option)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.addOption("Error")

method setSelected*(this: HtmlSelect, selected: string) {.base.} =
        this.selected = selected

method isMultiple*(this: HtmlSelect): bool {.base, discardable.} =
        return this.isMultipleSelect

method setMultiple*(this: HtmlSelect, value: bool) {.base.} =
        this.isMultipleSelect = value

method getOptions*(this: HtmlSelect): string {.base, discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var jresult: string = stringUtil.EMPTY_STRING
        var optionsArray: JArray[JObject] = this.options.toArray()
        var optionsSize: int32 = optionsArray.length
        block:
            var i: int32 = 0
            while i < optionsSize:
                defer: i = i +% 1
                var value: string = jCastString(optionsArray[i])
                if (not jIsNil(value)) and jCompareTo(value, stringUtil.EMPTY_STRING) != 0:
                    jresult = jresult & jstr(this.STARTOPTION)
                    jresult = jresult & jstr(this.END)
                    jresult = jresult & jstr(value)
                    jresult = jresult & jstr(this.ENDOPTION)
        return jresult

method toString*(this: HtmlSelect): string {.discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var jresult: string = stringUtil.EMPTY_STRING
        var attributeKeys: JArray[JObject] = this.otherAttributes.keySet().toArray()
        var attributeSize: int32 = attributeKeys.length
        jresult = this.before
        jresult = jresult & jstr(this.STARTSELECT)
        jresult = jresult & jstr(this.NAME)
        jresult = jresult & jstr(this.name)
        jresult = jresult & jstr("\" ")
        jresult = jresult & jstr(this.SIZE)
        jresult = jresult & jstr(this.size)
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
        if this.isMultiple():
            jresult = jresult & jstr(jstr(jstr(" ") & jstr(this.multiple)) & jstr(" "))
        jresult = jresult & jstr(this.END)
        jresult = jresult & jstr(this.getOptions())
        jresult = jresult & jstr(this.ENDSELECT)
        jresult = jresult & jstr(this.after)
        return jresult

when declared(newHtmlSelectHook4):
    newHtmlSelectHook4 = proc (before: string, size: string, name: string, after: string): HtmlTag = newHtmlSelect(before, size, name, after)

