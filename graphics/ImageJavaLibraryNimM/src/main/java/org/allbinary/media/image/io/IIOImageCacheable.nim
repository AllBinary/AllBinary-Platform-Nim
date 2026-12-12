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
# package org.allbinary.media.image.io

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule

type
    IIOImageCacheable* = ref object of CacheableInterface
        key*: string
        iioImage*: IIOImage

proc newIIOImageCacheable*(key: string): IIOImageCacheable
proc initIIOImageCacheable*(this: IIOImageCacheable, key: string)
method getKey*(this: IIOImageCacheable): JObject {.discardable.}
method setBufferedImage*(this: IIOImageCacheable, bufferedImage: BufferedImage) {.base.}
method getIioImage*(this: IIOImageCacheable): IIOImage {.base, discardable.}
method setIioImage*(this: IIOImageCacheable, iioImage: IIOImage) {.base.}
method toString*(this: IIOImageCacheable): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsIIOImageCacheable(this: IIOImageCacheable) =
    
    
    discard

proc initIIOImageCacheable*(this: IIOImageCacheable, key: string) =
        this.initFieldsIIOImageCacheable()
        this.key = key

proc newIIOImageCacheable*(key: string): IIOImageCacheable =
    result = jnewNamed(IIOImageCacheable(), "org.allbinary.media.image.io.IIOImageCacheable")
    initIIOImageCacheable(result, key)

method getKey*(this: IIOImageCacheable): JObject {.discardable.} =
        return this.key

method setBufferedImage*(this: IIOImageCacheable, bufferedImage: BufferedImage) {.base.} =
        this.setIioImage(newIIOImage(bufferedImage, nil, nil))

method getIioImage*(this: IIOImageCacheable): IIOImage {.base, discardable.} =
        return this.iioImage

method setIioImage*(this: IIOImageCacheable, iioImage: IIOImage) {.base.} =
        this.iioImage = iioImage

method toString*(this: IIOImageCacheable): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(" Reusable IIOImage")
        return stringBuffer.toString()

