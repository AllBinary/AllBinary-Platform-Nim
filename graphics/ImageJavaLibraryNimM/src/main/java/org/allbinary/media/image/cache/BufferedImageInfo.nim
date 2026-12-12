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
# package org.allbinary.media.image.cache

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BufferedImageInfo* = ref object of JObject
        width*: int32
        height*: int32
        `type`*: int32

proc newBufferedImageInfo*(width: int32, height: int32, `type`: int32): BufferedImageInfo
proc initBufferedImageInfo*(this: BufferedImageInfo, width: int32, height: int32, `type`: int32)
method getWidth*(this: BufferedImageInfo): int32 {.base, discardable.}
method setWidth*(this: BufferedImageInfo, width: int32) {.base.}
method getHeight*(this: BufferedImageInfo): int32 {.base, discardable.}
method setHeight*(this: BufferedImageInfo, height: int32) {.base.}
method getType*(this: BufferedImageInfo): int32 {.base, discardable.}
method setType*(this: BufferedImageInfo, `type`: int32) {.base.}
method toString*(this: BufferedImageInfo): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule


# Java field initializers run after the base initializer
proc initFieldsBufferedImageInfo(this: BufferedImageInfo) =
    
    
    
    discard

proc initBufferedImageInfo*(this: BufferedImageInfo, width: int32, height: int32, `type`: int32) =
        this.initFieldsBufferedImageInfo()
        this.width = width
        this.height = height
        this.`type` = `type`

proc newBufferedImageInfo*(width: int32, height: int32, `type`: int32): BufferedImageInfo =
    result = jnewNamed(BufferedImageInfo(), "org.allbinary.media.image.cache.BufferedImageInfo")
    initBufferedImageInfo(result, width, height, `type`)

method getWidth*(this: BufferedImageInfo): int32 {.base, discardable.} =
        return this.width

method setWidth*(this: BufferedImageInfo, width: int32) {.base.} =
        this.width = width

method getHeight*(this: BufferedImageInfo): int32 {.base, discardable.} =
        return this.height

method setHeight*(this: BufferedImageInfo, height: int32) {.base.} =
        this.height = height

method getType*(this: BufferedImageInfo): int32 {.base, discardable.} =
        return this.`type`

method setType*(this: BufferedImageInfo, `type`: int32) {.base.} =
        this.`type` = `type`

method toString*(this: BufferedImageInfo): string {.discardable.} =
        let commonLabels: CommonLabels = CommonLabels.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("BufferedImageInfo -")
        stringBuffer.append(commonLabels.WIDTH_LABEL)
        stringBuffer.appendint(this.getWidth())
        stringBuffer.append(commonLabels.HEIGHT_LABEL)
        stringBuffer.appendint(this.getHeight())
        stringBuffer.append(" Type: ")
        stringBuffer.appendint(this.getType())
        return stringBuffer.toString()

