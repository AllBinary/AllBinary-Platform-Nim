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
# package org.allbinary.logic.visual.dhtml.html.head.meta

{.warning[UnusedImport]: off.}
import allbinary_java

type
    HtmlMetaAttributeData* = ref object of JObject
        id*: int32
        name*: string

proc newHtmlMetaAttributeData*(id: int32, value: string): HtmlMetaAttributeData
proc initHtmlMetaAttributeData*(this: HtmlMetaAttributeData, id: int32, value: string)
method equals*(this: HtmlMetaAttributeData, htmlMetaAttributeData: HtmlMetaAttributeData): bool {.discardable.}
method toString*(this: HtmlMetaAttributeData): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsHtmlMetaAttributeData(this: HtmlMetaAttributeData) =
    
    
    discard

proc initHtmlMetaAttributeData*(this: HtmlMetaAttributeData, id: int32, value: string) =
        this.initFieldsHtmlMetaAttributeData()
        this.name = value
        this.id = id

proc newHtmlMetaAttributeData*(id: int32, value: string): HtmlMetaAttributeData =
    result = jnewNamed(HtmlMetaAttributeData(), "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData")
    initHtmlMetaAttributeData(result, id, value)

method equals*(this: HtmlMetaAttributeData, htmlMetaAttributeData: HtmlMetaAttributeData): bool {.discardable.} =
        if htmlMetaAttributeData.id == this.id:
            return true
        else:
            return false

method toString*(this: HtmlMetaAttributeData): string {.discardable.} =
        return this.name

