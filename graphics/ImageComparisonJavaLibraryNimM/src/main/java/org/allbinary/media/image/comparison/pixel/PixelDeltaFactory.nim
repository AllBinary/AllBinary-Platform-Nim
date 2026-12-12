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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/media/image/comparison/pixel/PixelDelta as PixelDeltaModule
export PixelDeltaModule

type
    PixelDeltaFactory* = ref object of JObject
        logUtil*: LogUtil

proc newPixelDeltaFactory*(): PixelDeltaFactory
proc initPixelDeltaFactory*(this: PixelDeltaFactory)
proc getInstance*(t: typedesc[PixelDeltaFactory], x: int32, y: int32, rgb1: int32, rgb2: int32): PixelDelta {.discardable.}

import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/logic/util/cache/CacheInterfaceFactory as CacheInterfaceFactoryModule
export CacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/media/image/comparison/color/ColorDelta as ColorDeltaModule
export ColorDeltaModule
import org/allbinary/media/image/comparison/color/ColorDeltaFactory as ColorDeltaFactoryModule
export ColorDeltaFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var PixelDeltaFactory_cacheInterfaceValue: AutomaticCacheInterface
var PixelDeltaFactory_cacheInterfaceSet = false
var PixelDeltaFactory_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[PixelDeltaFactory]): AutomaticCacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("PixelDeltaFactory"):
            raise newJException("NoClassDefFoundError", "Could not initialize class PixelDeltaFactory")
    if not PixelDeltaFactory_cacheInterfaceSet:
        PixelDeltaFactory_cacheInterfaceSet = true
        try:
            PixelDeltaFactory_cacheInterfaceValue = nil
        except JException:
            PixelDeltaFactory_cacheInterfaceFailed = true
            raise
    elif PixelDeltaFactory_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PixelDeltaFactory")
    PixelDeltaFactory_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[PixelDeltaFactory], value: AutomaticCacheInterface) =
    PixelDeltaFactory_cacheInterfaceSet = true
    PixelDeltaFactory_cacheInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsPixelDeltaFactory(this: PixelDeltaFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerPixelDeltaFactory() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "PixelDeltaFactory"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            PixelDeltaFactory.cacheInterface = AutomaticCacheInterface(JObject(CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)))
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("PixelDeltaFactory"):
    staticInitializerPixelDeltaFactory()


proc initPixelDeltaFactory*(this: PixelDeltaFactory) =
        this.initFieldsPixelDeltaFactory()
        discard

proc newPixelDeltaFactory*(): PixelDeltaFactory =
    result = jnewNamed(PixelDeltaFactory(), "org.allbinary.media.image.comparison.pixel.PixelDeltaFactory")
    initPixelDeltaFactory(result)

proc getInstance*(t: typedesc[PixelDeltaFactory], x: int32, y: int32, rgb1: int32, rgb2: int32): PixelDelta {.discardable.} =
        var point: GPoint = PointFactory.getInstance().createXY(x, y)
        var colorDelta: ColorDelta = ColorDeltaFactory.getInstance(rgb1, rgb2)
        var pixelDelta: PixelDelta = PixelDelta(JObject(PixelDeltaFactory.cacheInterface.get(PixelDelta.getKey(point, colorDelta))))
        if (jIsNil(pixelDelta)):
            pixelDelta = newPixelDelta(point, colorDelta)
        return pixelDelta

when defined(jStaticCheck):
    proc jStaticCheckPixelDeltaFactory() {.used.} =
        discard PixelDeltaFactory.getInstance(default(int32), default(int32), default(int32), default(int32))
        discard PixelDeltaFactory.cacheInterface


when defined(jClinits):
    proc jclinitPixelDeltaFactory*() =
        discard PixelDeltaFactory.cacheInterface


