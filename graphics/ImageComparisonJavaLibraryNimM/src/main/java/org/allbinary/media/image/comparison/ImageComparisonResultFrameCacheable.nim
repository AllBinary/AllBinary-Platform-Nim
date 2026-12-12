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
# package org.allbinary.media.image.comparison

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule

type
    ImageComparisonResultFrameCacheable* = ref object of CacheableInterface
        frame*: int64
        imageComparisonResult*: ImageComparisonResult

proc newImageComparisonResultFrameCacheable*(imageComparisonResult: ImageComparisonResult, frame: int64): ImageComparisonResultFrameCacheable
proc initImageComparisonResultFrameCacheable*(this: ImageComparisonResultFrameCacheable, imageComparisonResult: ImageComparisonResult, frame: int64)
method getKey*(this: ImageComparisonResultFrameCacheable): JObject {.discardable.}
method getFrame*(this: ImageComparisonResultFrameCacheable): int64 {.base, discardable.}
method setFrame*(this: ImageComparisonResultFrameCacheable, frame: int64) {.base.}
method getImageComparisonResult*(this: ImageComparisonResultFrameCacheable): ImageComparisonResult {.base, discardable.}
method setImageComparisonResult*(this: ImageComparisonResultFrameCacheable, imageComparisonResult: ImageComparisonResult) {.base.}
method toString*(this: ImageComparisonResultFrameCacheable): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsImageComparisonResultFrameCacheable(this: ImageComparisonResultFrameCacheable) =
    
    
    discard

proc initImageComparisonResultFrameCacheable*(this: ImageComparisonResultFrameCacheable, imageComparisonResult: ImageComparisonResult, frame: int64) =
        this.initFieldsImageComparisonResultFrameCacheable()
        this.setImageComparisonResult(imageComparisonResult)
        this.frame = frame

proc newImageComparisonResultFrameCacheable*(imageComparisonResult: ImageComparisonResult, frame: int64): ImageComparisonResultFrameCacheable =
    result = jnewNamed(ImageComparisonResultFrameCacheable(), "org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable")
    initImageComparisonResultFrameCacheable(result, imageComparisonResult, frame)

method getKey*(this: ImageComparisonResultFrameCacheable): JObject {.discardable.} =
        return this.frame

method getFrame*(this: ImageComparisonResultFrameCacheable): int64 {.base, discardable.} =
        return this.frame

method setFrame*(this: ImageComparisonResultFrameCacheable, frame: int64) {.base.} =
        this.frame = frame

method getImageComparisonResult*(this: ImageComparisonResultFrameCacheable): ImageComparisonResult {.base, discardable.} =
        return this.imageComparisonResult

method setImageComparisonResult*(this: ImageComparisonResultFrameCacheable, imageComparisonResult: ImageComparisonResult) {.base.} =
        this.imageComparisonResult = imageComparisonResult

method toString*(this: ImageComparisonResultFrameCacheable): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(" Frame: ")
        stringBuffer.appendlong(this.getFrame())
        return stringBuffer.toString()

