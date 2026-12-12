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
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface as CacheableInterfaceFactoryInterfaceModule
export CacheableInterfaceFactoryInterfaceModule

type
    BufferedImageCacheableFactory* = ref object of CacheableInterfaceFactoryInterface

proc newBufferedImageCacheableFactory*(): BufferedImageCacheableFactory
proc initBufferedImageCacheableFactory*(this: BufferedImageCacheableFactory)
method getInstance*(this: BufferedImageCacheableFactory, key: JObject): CacheableInterface {.discardable.}

import org/allbinary/media/image/cache/BufferedImageCacheable as BufferedImageCacheableModule
export BufferedImageCacheableModule
import org/allbinary/media/image/cache/BufferedImageInfo as BufferedImageInfoModule
export BufferedImageInfoModule


proc initBufferedImageCacheableFactory*(this: BufferedImageCacheableFactory) =
        discard
        discard

proc newBufferedImageCacheableFactory*(): BufferedImageCacheableFactory =
    result = jnewNamed(BufferedImageCacheableFactory(), "org.allbinary.media.image.cache.BufferedImageCacheableFactory")
    initBufferedImageCacheableFactory(result)

method getInstance*(this: BufferedImageCacheableFactory, key: JObject): CacheableInterface {.discardable.} =
        return newBufferedImageCacheable(BufferedImageInfo(JObject(key)))

