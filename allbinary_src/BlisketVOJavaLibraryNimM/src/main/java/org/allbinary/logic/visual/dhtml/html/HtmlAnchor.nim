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
    HtmlAnchor* = ref object of JObject

proc newHtmlAnchor*(): HtmlAnchor
proc initHtmlAnchor*(this: HtmlAnchor)



proc initHtmlAnchor*(this: HtmlAnchor) =
        discard
        discard

proc newHtmlAnchor*(): HtmlAnchor =
    result = jnewNamed(HtmlAnchor(), "org.allbinary.logic.visual.dhtml.html.HtmlAnchor")
    initHtmlAnchor(result)

