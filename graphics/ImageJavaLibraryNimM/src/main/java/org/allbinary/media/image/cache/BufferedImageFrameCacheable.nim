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
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule

type
    BufferedImageFrameCacheable* = ref object of CacheableInterface
        frame*: int64
        bufferedImage*: BufferedImage

proc newBufferedImageFrameCacheable*(bufferedImage: BufferedImage, frame: int64): BufferedImageFrameCacheable
proc initBufferedImageFrameCacheable*(this: BufferedImageFrameCacheable, bufferedImage: BufferedImage, frame: int64)
method getKey*(this: BufferedImageFrameCacheable): JObject {.discardable.}
method getBufferedImage*(this: BufferedImageFrameCacheable): BufferedImage {.base, discardable.}
method setBufferedImage*(this: BufferedImageFrameCacheable, bufferedImage: BufferedImage) {.base.}
method getFrame*(this: BufferedImageFrameCacheable): int64 {.base, discardable.}
method setFrame*(this: BufferedImageFrameCacheable, frame: int64) {.base.}
method toString*(this: BufferedImageFrameCacheable): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsBufferedImageFrameCacheable(this: BufferedImageFrameCacheable) =
    
    
    discard

proc initBufferedImageFrameCacheable*(this: BufferedImageFrameCacheable, bufferedImage: BufferedImage, frame: int64) =
        this.initFieldsBufferedImageFrameCacheable()
        this.frame = frame
        this.setBufferedImage(bufferedImage)

proc newBufferedImageFrameCacheable*(bufferedImage: BufferedImage, frame: int64): BufferedImageFrameCacheable =
    result = jnewNamed(BufferedImageFrameCacheable(), "org.allbinary.media.image.cache.BufferedImageFrameCacheable")
    initBufferedImageFrameCacheable(result, bufferedImage, frame)

method getKey*(this: BufferedImageFrameCacheable): JObject {.discardable.} =
        return this.frame

method getBufferedImage*(this: BufferedImageFrameCacheable): BufferedImage {.base, discardable.} =
        return this.bufferedImage

method setBufferedImage*(this: BufferedImageFrameCacheable, bufferedImage: BufferedImage) {.base.} =
        this.bufferedImage = bufferedImage

method getFrame*(this: BufferedImageFrameCacheable): int64 {.base, discardable.} =
        return this.frame

method setFrame*(this: BufferedImageFrameCacheable, frame: int64) {.base.} =
        this.frame = frame

method toString*(this: BufferedImageFrameCacheable): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(" Frame: ")
        stringBuffer.appendlong(this.getFrame())
        return stringBuffer.toString()

