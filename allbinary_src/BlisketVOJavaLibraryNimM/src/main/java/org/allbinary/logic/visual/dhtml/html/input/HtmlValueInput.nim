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
import org/allbinary/logic/visual/dhtml/html/input/HtmlInput as HtmlInputModule
export HtmlInputModule

type
    HtmlValueInput* = ref object of HtmlInput
        value*: string
        VALUE*: string

proc newHtmlValueInput*(before: string, `type`: string, name: string, value: string, after: string): HtmlValueInput
proc initHtmlValueInput*(this: HtmlValueInput, before: string, `type`: string, name: string, value: string, after: string)

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsHtmlValueInput(this: HtmlValueInput) =
    
    this.VALUE = "VALUE"
    discard

proc initHtmlValueInput*(this: HtmlValueInput, before: string, `type`: string, name: string, value: string, after: string) =
        initHtmlInput(this, before, `type`, name, after)
        this.initFieldsHtmlValueInput()
        let stringUtil: StringUtil = StringUtil.getInstance()
        this.value = stringUtil.EMPTY_STRING
        this.addAttribute(this.VALUE, value)

proc newHtmlValueInput*(before: string, `type`: string, name: string, value: string, after: string): HtmlValueInput =
    result = jnewNamed(HtmlValueInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlValueInput")
    initHtmlValueInput(result, before, `type`, name, value, after)

when declared(newHtmlValueInputHook5):
    newHtmlValueInputHook5 = proc (before: string, `type`: string, name: string, value: string, after: string): HtmlInput = newHtmlValueInput(before, `type`, name, value, after)

