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
    HtmlSubmitInput* = ref object of HtmlValueInput

proc newHtmlSubmitInput*(before: string, name: string, value: string, after: string): HtmlSubmitInput
proc initHtmlSubmitInput*(this: HtmlSubmitInput, before: string, name: string, value: string, after: string)

import org/allbinary/logic/visual/dhtml/html/input/HtmlInputData as HtmlInputDataModule
export HtmlInputDataModule


proc initHtmlSubmitInput*(this: HtmlSubmitInput, before: string, name: string, value: string, after: string) =
        initHtmlValueInput(this, before, HtmlInputData.getInstance().SUBMIT, name, value, after)

proc newHtmlSubmitInput*(before: string, name: string, value: string, after: string): HtmlSubmitInput =
    result = jnewNamed(HtmlSubmitInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlSubmitInput")
    initHtmlSubmitInput(result, before, name, value, after)

when declared(newHtmlSubmitInputHook4):
    newHtmlSubmitInputHook4 = proc (before: string, name: string, value: string, after: string): HtmlValueInput = newHtmlSubmitInput(before, name, value, after)

