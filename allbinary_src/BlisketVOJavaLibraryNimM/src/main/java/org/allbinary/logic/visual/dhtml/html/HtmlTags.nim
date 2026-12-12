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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/visual/dhtml/html/HtmlTag as HtmlTagModule
export HtmlTagModule

type
    HtmlTags* = ref object of JObject
        htmlTagVector*: BasicArrayList

proc newHtmlTags*(): HtmlTags
proc initHtmlTags*(this: HtmlTags)
method get*(this: HtmlTags, index: int32): HtmlTag {.base, discardable.}
method add*(this: HtmlTags, htmlTag: HtmlTag) {.base.}
method size*(this: HtmlTags): int32 {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsHtmlTags(this: HtmlTags) =
    
    discard

proc initHtmlTags*(this: HtmlTags) =
        this.initFieldsHtmlTags()
        this.htmlTagVector = newBasicArrayListD()

proc newHtmlTags*(): HtmlTags =
    result = jnewNamed(HtmlTags(), "org.allbinary.logic.visual.dhtml.html.HtmlTags")
    initHtmlTags(result)

method get*(this: HtmlTags, index: int32): HtmlTag {.base, discardable.} =
        return HtmlTag(JObject(this.htmlTagVector.get(index)))

method add*(this: HtmlTags, htmlTag: HtmlTag) {.base.} =
        this.htmlTagVector.add(htmlTag)

method size*(this: HtmlTags): int32 {.base, discardable.} =
        return this.htmlTagVector.size()

