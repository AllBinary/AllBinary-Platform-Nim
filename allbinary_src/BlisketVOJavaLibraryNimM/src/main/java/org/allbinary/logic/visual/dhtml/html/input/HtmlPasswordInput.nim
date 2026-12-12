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
import org/allbinary/logic/visual/dhtml/html/input/HtmlLengthInput as HtmlLengthInputModule
export HtmlLengthInputModule

type
    HtmlPasswordInput* = ref object of HtmlLengthInput

proc newHtmlPasswordInput*(before: string, name: string, value: string, after: string): HtmlPasswordInput
proc initHtmlPasswordInput*(this: HtmlPasswordInput, before: string, name: string, value: string, after: string)

import org/allbinary/logic/visual/dhtml/html/input/HtmlInputData as HtmlInputDataModule
export HtmlInputDataModule


proc initHtmlPasswordInput*(this: HtmlPasswordInput, before: string, name: string, value: string, after: string) =
        initHtmlLengthInput(this, before, HtmlInputData.getInstance().PASSWORD, name, value, after)
        this.setSize(32)
        this.setMaxLength(128)

proc newHtmlPasswordInput*(before: string, name: string, value: string, after: string): HtmlPasswordInput =
    result = jnewNamed(HtmlPasswordInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlPasswordInput")
    initHtmlPasswordInput(result, before, name, value, after)

when declared(newHtmlPasswordInputHook4):
    newHtmlPasswordInputHook4 = proc (before: string, name: string, value: string, after: string): HtmlLengthInput = newHtmlPasswordInput(before, name, value, after)

