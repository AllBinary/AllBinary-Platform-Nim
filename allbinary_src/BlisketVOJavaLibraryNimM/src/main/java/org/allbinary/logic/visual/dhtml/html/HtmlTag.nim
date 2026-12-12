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
import java/util/HashMap as HashMapModule
export HashMapModule

type
    HtmlTag* = ref object of JObject
        otherAttributes*: HashMap

proc newHtmlTag*(): HtmlTag
proc initHtmlTag*(this: HtmlTag)
method addAttribute*(this: HtmlTag, key: string, value: string) {.base.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule


# Java field initializers run after the base initializer
proc initFieldsHtmlTag(this: HtmlTag) =
    
    discard

proc initHtmlTag*(this: HtmlTag) =
        this.initFieldsHtmlTag()
        this.otherAttributes = StdUtil.getInstance().createHashMap()

proc newHtmlTag*(): HtmlTag =
    result = jnewNamed(HtmlTag(), "org.allbinary.logic.visual.dhtml.html.HtmlTag")
    initHtmlTag(result)

method addAttribute*(this: HtmlTag, key: string, value: string) {.base.} =
        this.otherAttributes.put(key, value)

