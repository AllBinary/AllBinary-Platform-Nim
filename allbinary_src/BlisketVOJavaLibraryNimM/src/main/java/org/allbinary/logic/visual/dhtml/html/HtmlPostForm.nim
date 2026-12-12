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
import org/allbinary/logic/visual/dhtml/html/HtmlForm as HtmlFormModule
export HtmlFormModule

type
    HtmlPostForm* = ref object of HtmlForm

proc newHtmlPostForm*(action: string): HtmlPostForm
proc initHtmlPostForm*(this: HtmlPostForm, action: string)



proc initHtmlPostForm*(this: HtmlPostForm, action: string) =
        initHtmlForm(this, action)
        this.setPost()

proc newHtmlPostForm*(action: string): HtmlPostForm =
    result = jnewNamed(HtmlPostForm(), "org.allbinary.logic.visual.dhtml.html.HtmlPostForm")
    initHtmlPostForm(result, action)

when declared(newHtmlPostFormHook1):
    newHtmlPostFormHook1 = proc (action: string): HtmlForm = newHtmlPostForm(action)

