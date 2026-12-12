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
# package org.allbinary.graphics.color

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface as CacheableInterfaceFactoryInterfaceModule
export CacheableInterfaceFactoryInterfaceModule

type
    ColorCacheableFactory* = ref object of CacheableInterfaceFactoryInterface

proc newColorCacheableFactory*(): ColorCacheableFactory
proc initColorCacheableFactory*(this: ColorCacheableFactory)
method getInstance*(this: ColorCacheableFactory, key: JObject): CacheableInterface {.discardable.}

import org/allbinary/graphics/color/ColorCacheable as ColorCacheableModule
export ColorCacheableModule


proc initColorCacheableFactory*(this: ColorCacheableFactory) =
        discard
        discard

proc newColorCacheableFactory*(): ColorCacheableFactory =
    result = jnewNamed(ColorCacheableFactory(), "org.allbinary.graphics.color.ColorCacheableFactory")
    initColorCacheableFactory(result)

method getInstance*(this: ColorCacheableFactory, key: JObject): CacheableInterface {.discardable.} =
        return newColorCacheable(key)

