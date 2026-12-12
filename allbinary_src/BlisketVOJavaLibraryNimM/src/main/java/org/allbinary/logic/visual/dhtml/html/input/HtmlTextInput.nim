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
    HtmlTextInput* = ref object of HtmlLengthInput

proc newHtmlTextInput*(before: string, name: string, value: string, after: string): HtmlTextInput
proc initHtmlTextInput*(this: HtmlTextInput, before: string, name: string, value: string, after: string)

import org/allbinary/logic/visual/dhtml/html/input/HtmlInputData as HtmlInputDataModule
export HtmlInputDataModule


proc initHtmlTextInput*(this: HtmlTextInput, before: string, name: string, value: string, after: string) =
        initHtmlLengthInput(this, before, HtmlInputData.getInstance().TEXT, name, value, after)
        this.setSize(19)
        this.setMaxLength(60)

proc newHtmlTextInput*(before: string, name: string, value: string, after: string): HtmlTextInput =
    result = jnewNamed(HtmlTextInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlTextInput")
    initHtmlTextInput(result, before, name, value, after)

when declared(newHtmlTextInputHook4):
    newHtmlTextInputHook4 = proc (before: string, name: string, value: string, after: string): HtmlLengthInput = newHtmlTextInput(before, name, value, after)

