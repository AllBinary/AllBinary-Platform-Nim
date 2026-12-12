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
# package org.allbinary.media.image.comparison.pixel

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/media/image/comparison/color/ColorDelta as ColorDeltaModule
export ColorDeltaModule

type
    PixelDelta* = ref object of CacheableInterface
        point*: GPoint
        colorDelta*: ColorDelta
        key*: JObject

proc newPixelDelta*(point: GPoint, colorDelta: ColorDelta): PixelDelta
proc initPixelDelta*(this: PixelDelta, point: GPoint, colorDelta: ColorDelta)
method getKey*(this: PixelDelta): JObject {.discardable.}
proc getKey*(t: typedesc[PixelDelta], point: GPoint, colorDelta: ColorDelta): JObject {.discardable.}
method getPoint*(this: PixelDelta): GPoint {.base, discardable.}
method setPoint*(this: PixelDelta, point: GPoint) {.base.}
method getColorDelta*(this: PixelDelta): ColorDelta {.base, discardable.}
method setColorDelta*(this: PixelDelta, colorDelta: ColorDelta) {.base.}
method toString*(this: PixelDelta): string {.discardable.}

import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsPixelDelta(this: PixelDelta) =
    
    
    
    discard

proc initPixelDelta*(this: PixelDelta, point: GPoint, colorDelta: ColorDelta) =
        this.initFieldsPixelDelta()
        this.setPoint(point)
        this.setColorDelta(colorDelta)
        this.key = PixelDelta.getKey(this.getPoint(), this.getColorDelta())

proc newPixelDelta*(point: GPoint, colorDelta: ColorDelta): PixelDelta =
    result = jnewNamed(PixelDelta(), "org.allbinary.media.image.comparison.pixel.PixelDelta")
    initPixelDelta(result, point, colorDelta)

method getKey*(this: PixelDelta): JObject {.discardable.} =
        return this.key

proc getKey*(t: typedesc[PixelDelta], point: GPoint, colorDelta: ColorDelta): JObject {.discardable.} =
        return newStringMaker().appendint(TsUtil.getInstance().hashCode(point)).append(CommonSeps.getInstance().UNDERSCORE).append(colorDelta.getKey().toString()).toString()

method getPoint*(this: PixelDelta): GPoint {.base, discardable.} =
        return this.point

method setPoint*(this: PixelDelta, point: GPoint) {.base.} =
        this.point = point

method getColorDelta*(this: PixelDelta): ColorDelta {.base, discardable.} =
        return this.colorDelta

method setColorDelta*(this: PixelDelta, colorDelta: ColorDelta) {.base.} =
        this.colorDelta = colorDelta

method toString*(this: PixelDelta): string {.discardable.} =
        return newStringMaker().append("PixelDelta: Point: ").append(this.point.toString()).append(CommonSeps.getInstance().SPACE).append(this.colorDelta.toString()).toString()

when defined(jStaticCheck):
    proc jStaticCheckPixelDelta() {.used.} =
        discard PixelDelta.getKey(default(GPoint), default(ColorDelta))


