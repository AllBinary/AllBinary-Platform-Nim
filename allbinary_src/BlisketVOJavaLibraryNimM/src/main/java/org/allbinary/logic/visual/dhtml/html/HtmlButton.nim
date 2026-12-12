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
# package org.allbinary.logic.visual.dhtml.html

{.warning[UnusedImport]: off.}
import allbinary_java

type
    HtmlButton* = ref object of JObject

proc newHtmlButton*(): HtmlButton
proc initHtmlButton*(this: HtmlButton)



proc initHtmlButton*(this: HtmlButton) =
        discard
        discard

proc newHtmlButton*(): HtmlButton =
    result = jnewNamed(HtmlButton(), "org.allbinary.logic.visual.dhtml.html.HtmlButton")
    initHtmlButton(result)

