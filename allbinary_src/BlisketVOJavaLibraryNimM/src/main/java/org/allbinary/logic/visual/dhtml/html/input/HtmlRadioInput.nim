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
import org/allbinary/logic/visual/dhtml/html/input/HtmlValueInput as HtmlValueInputModule
export HtmlValueInputModule

type
    HtmlRadioInput* = ref object of HtmlValueInput
        CHECKED*: string

proc newHtmlRadioInput*(before: string, name: string, value: string, after: string): HtmlRadioInput
proc initHtmlRadioInput*(this: HtmlRadioInput, before: string, name: string, value: string, after: string)
method setSelected*(this: HtmlRadioInput) {.base.}

import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/visual/dhtml/html/input/HtmlInputData as HtmlInputDataModule
export HtmlInputDataModule


# Java field initializers run after the base initializer
proc initFieldsHtmlRadioInput(this: HtmlRadioInput) =
    this.CHECKED = "checked"
    discard

proc initHtmlRadioInput*(this: HtmlRadioInput, before: string, name: string, value: string, after: string) =
        initHtmlValueInput(this, before, HtmlInputData.getInstance().RADIO, name, value, after)
        this.initFieldsHtmlRadioInput()

proc newHtmlRadioInput*(before: string, name: string, value: string, after: string): HtmlRadioInput =
    result = jnewNamed(HtmlRadioInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlRadioInput")
    initHtmlRadioInput(result, before, name, value, after)

method setSelected*(this: HtmlRadioInput) {.base.} =
        jSuperStatement(procCall(HtmlValueInput(this).addAttribute(this.CHECKED, BooleanFactory.getInstance().TRUE_STRING)))

when declared(newHtmlRadioInputHook4):
    newHtmlRadioInputHook4 = proc (before: string, name: string, value: string, after: string): HtmlValueInput = newHtmlRadioInput(before, name, value, after)

