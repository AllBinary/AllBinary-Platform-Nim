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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/visual/dhtml/html/input/HtmlValueInput as HtmlValueInputModule
export HtmlValueInputModule

type
    HtmlLengthInput* = ref object of HtmlValueInput
        MAXLENGTH*: string
        SIZE*: string
        length*: string
        size*: string

proc newHtmlLengthInput*(before: string, `type`: string, name: string, value: string, after: string): HtmlLengthInput
proc initHtmlLengthInput*(this: HtmlLengthInput, before: string, `type`: string, name: string, value: string, after: string)
method setMaxLength*(this: HtmlLengthInput, length: int32) {.base.}
method setSize*(this: HtmlLengthInput, size: int32) {.base.}



# Java field initializers run after the base initializer
proc initFieldsHtmlLengthInput(this: HtmlLengthInput) =
    this.MAXLENGTH = "MAXLENGTH"
    this.SIZE = "SIZE"
    this.length = ""
    this.size = ""
    discard

proc initHtmlLengthInput*(this: HtmlLengthInput, before: string, `type`: string, name: string, value: string, after: string) =
        initHtmlValueInput(this, before, `type`, name, value, after)
        this.initFieldsHtmlLengthInput()

proc newHtmlLengthInput*(before: string, `type`: string, name: string, value: string, after: string): HtmlLengthInput =
    result = jnewNamed(HtmlLengthInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlLengthInput")
    initHtmlLengthInput(result, before, `type`, name, value, after)

method setMaxLength*(this: HtmlLengthInput, length: int32) {.base.} =
        this.length = jNewString(length.toString())
        this.addAttribute(this.MAXLENGTH, this.length)

method setSize*(this: HtmlLengthInput, size: int32) {.base.} =
        this.size = jNewString(size.toString())
        this.addAttribute(this.MAXLENGTH, this.size)

when declared(newHtmlLengthInputHook5):
    newHtmlLengthInputHook5 = proc (before: string, `type`: string, name: string, value: string, after: string): HtmlValueInput = newHtmlLengthInput(before, `type`, name, value, after)

