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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/media/image/cache/BufferedImageInfo as BufferedImageInfoModule
export BufferedImageInfoModule

type
    BufferedImageCacheable* = ref object of CacheableInterface
        key*: BufferedImageInfo
        bufferedImage*: BufferedImage

proc newBufferedImageCacheable*(key: BufferedImageInfo): BufferedImageCacheable
proc initBufferedImageCacheable*(this: BufferedImageCacheable, key: BufferedImageInfo)
method getKey*(this: BufferedImageCacheable): JObject {.discardable.}
method getBufferedImage*(this: BufferedImageCacheable): BufferedImage {.base, discardable.}
method setBufferedImage*(this: BufferedImageCacheable, bufferedImage: BufferedImage) {.base.}
method toString*(this: BufferedImageCacheable): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsBufferedImageCacheable(this: BufferedImageCacheable) =
    
    
    discard

proc initBufferedImageCacheable*(this: BufferedImageCacheable, key: BufferedImageInfo) =
        this.initFieldsBufferedImageCacheable()
        this.key = key
        this.setBufferedImage(newBufferedImage(key.getWidth(), key.getHeight(), key.getType()))

proc newBufferedImageCacheable*(key: BufferedImageInfo): BufferedImageCacheable =
    result = jnewNamed(BufferedImageCacheable(), "org.allbinary.media.image.cache.BufferedImageCacheable")
    initBufferedImageCacheable(result, key)

method getKey*(this: BufferedImageCacheable): JObject {.discardable.} =
        return this.key

method getBufferedImage*(this: BufferedImageCacheable): BufferedImage {.base, discardable.} =
        return this.bufferedImage

method setBufferedImage*(this: BufferedImageCacheable, bufferedImage: BufferedImage) {.base.} =
        this.bufferedImage = bufferedImage

method toString*(this: BufferedImageCacheable): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(" ")
        stringBuffer.append(this.getKey().toString())
        return stringBuffer.toString()

