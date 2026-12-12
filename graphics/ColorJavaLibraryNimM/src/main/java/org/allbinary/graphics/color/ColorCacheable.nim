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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/graphics/color/Color as ColorModule
export ColorModule

type
    ColorCacheable* = ref object of CacheableInterface
        key*: JObject
        color*: Color

proc newColorCacheable*(key: JObject): ColorCacheable
proc initColorCacheable*(this: ColorCacheable, key: JObject)
method getKey*(this: ColorCacheable): JObject {.discardable.}
method getColor*(this: ColorCacheable): Color {.base, discardable.}
method setColor*(this: ColorCacheable, color: Color) {.base.}



# Java field initializers run after the base initializer
proc initFieldsColorCacheable(this: ColorCacheable) =
    
    
    discard

proc initColorCacheable*(this: ColorCacheable, key: JObject) =
        this.initFieldsColorCacheable()
        this.key = key
        this.color = newColor((jUnboxInteger(key)).intValue())

proc newColorCacheable*(key: JObject): ColorCacheable =
    result = jnewNamed(ColorCacheable(), "org.allbinary.graphics.color.ColorCacheable")
    initColorCacheable(result, key)

method getKey*(this: ColorCacheable): JObject {.discardable.} =
        return this.key

method getColor*(this: ColorCacheable): Color {.base, discardable.} =
        return this.color

method setColor*(this: ColorCacheable, color: Color) {.base.} =
        this.color = color

