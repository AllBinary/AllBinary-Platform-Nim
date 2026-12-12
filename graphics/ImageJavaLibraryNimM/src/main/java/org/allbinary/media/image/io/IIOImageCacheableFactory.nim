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
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface as CacheableInterfaceFactoryInterfaceModule
export CacheableInterfaceFactoryInterfaceModule

type
    IIOImageCacheableFactory* = ref object of CacheableInterfaceFactoryInterface

proc newIIOImageCacheableFactory*(): IIOImageCacheableFactory
proc initIIOImageCacheableFactory*(this: IIOImageCacheableFactory)
method getInstance*(this: IIOImageCacheableFactory, key: JObject): CacheableInterface {.discardable.}

import org/allbinary/media/image/io/IIOImageCacheable as IIOImageCacheableModule
export IIOImageCacheableModule


proc initIIOImageCacheableFactory*(this: IIOImageCacheableFactory) =
        discard
        discard

proc newIIOImageCacheableFactory*(): IIOImageCacheableFactory =
    result = jnewNamed(IIOImageCacheableFactory(), "org.allbinary.media.image.io.IIOImageCacheableFactory")
    initIIOImageCacheableFactory(result)

method getInstance*(this: IIOImageCacheableFactory, key: JObject): CacheableInterface {.discardable.} =
        return newIIOImageCacheable(jCastString(key))

