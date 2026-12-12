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
# package org.allbinary.media.image.comparison.color

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule

type
    ColorDelta* = ref object of CacheableInterface
        rgb1*: int32
        rgb2*: int32
        key*: JObject

proc newColorDelta*(rgb1: int32, rgb2: int32): ColorDelta
proc initColorDelta*(this: ColorDelta, rgb1: int32, rgb2: int32)
method getKey*(this: ColorDelta): JObject {.discardable.}
proc getKey*(t: typedesc[ColorDelta], rgb1: int32, rgb2: int32): JObject {.discardable.}
method getRgb1*(this: ColorDelta): int32 {.base, discardable.}
method setRgb1*(this: ColorDelta, rgb1: int32) {.base.}
method getRgb2*(this: ColorDelta): int32 {.base, discardable.}
method setRgb2*(this: ColorDelta, rgb2: int32) {.base.}
method toString*(this: ColorDelta): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsColorDelta(this: ColorDelta) =
    this.rgb1 = 0
    this.rgb2 = 0
    
    discard

proc initColorDelta*(this: ColorDelta, rgb1: int32, rgb2: int32) =
        this.initFieldsColorDelta()
        this.setRgb1(rgb1)
        this.setRgb2(rgb2)
        this.key = ColorDelta.getKey(rgb1, rgb2)

proc newColorDelta*(rgb1: int32, rgb2: int32): ColorDelta =
    result = jnewNamed(ColorDelta(), "org.allbinary.media.image.comparison.color.ColorDelta")
    initColorDelta(result, rgb1, rgb2)

method getKey*(this: ColorDelta): JObject {.discardable.} =
        return this.key

proc getKey*(t: typedesc[ColorDelta], rgb1: int32, rgb2: int32): JObject {.discardable.} =
        return newStringMaker().append(jstr(rgb1)).append(CommonSeps.getInstance().UNDERSCORE).append(jstr(rgb2)).toString()

method getRgb1*(this: ColorDelta): int32 {.base, discardable.} =
        return this.rgb1

method setRgb1*(this: ColorDelta, rgb1: int32) {.base.} =
        this.rgb1 = rgb1

method getRgb2*(this: ColorDelta): int32 {.base, discardable.} =
        return this.rgb2

method setRgb2*(this: ColorDelta, rgb2: int32) {.base.} =
        this.rgb2 = rgb2

method toString*(this: ColorDelta): string {.discardable.} =
        return newStringMaker().append("ColorDelta: ").append(StringUtil.getInstance().toString(this.getKey())).append(" RGB1: ").appendint(this.getRgb1()).append(" RGB2: ").appendint(this.getRgb2()).toString()

when defined(jStaticCheck):
    proc jStaticCheckColorDelta() {.used.} =
        discard ColorDelta.getKey(default(int32), default(int32))


