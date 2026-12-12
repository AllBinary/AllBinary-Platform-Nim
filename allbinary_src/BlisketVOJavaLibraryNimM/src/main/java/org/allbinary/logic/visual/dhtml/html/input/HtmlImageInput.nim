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

type
    HtmlImageInput* = ref object of JObject

proc newHtmlImageInput*(): HtmlImageInput
proc initHtmlImageInput*(this: HtmlImageInput)



proc initHtmlImageInput*(this: HtmlImageInput) =
        discard
        discard

proc newHtmlImageInput*(): HtmlImageInput =
    result = jnewNamed(HtmlImageInput(), "org.allbinary.logic.visual.dhtml.html.input.HtmlImageInput")
    initHtmlImageInput(result)

