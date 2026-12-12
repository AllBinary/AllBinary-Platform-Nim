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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/media/image/comparison/color/ColorDelta as ColorDeltaModule
export ColorDeltaModule

type
    ColorDeltaFactory* = ref object of JObject
        logUtil*: LogUtil

proc newColorDeltaFactory*(): ColorDeltaFactory
proc initColorDeltaFactory*(this: ColorDeltaFactory)
proc getInstance*(t: typedesc[ColorDeltaFactory], rgb1: int32, rgb2: int32): ColorDelta {.discardable.}

import org/allbinary/logic/util/cache/CacheInterfaceFactory as CacheInterfaceFactoryModule
export CacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var ColorDeltaFactory_cacheInterfaceValue: AutomaticCacheInterface
var ColorDeltaFactory_cacheInterfaceSet = false
var ColorDeltaFactory_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[ColorDeltaFactory]): AutomaticCacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("ColorDeltaFactory"):
            raise newJException("NoClassDefFoundError", "Could not initialize class ColorDeltaFactory")
    if not ColorDeltaFactory_cacheInterfaceSet:
        ColorDeltaFactory_cacheInterfaceSet = true
        try:
            ColorDeltaFactory_cacheInterfaceValue = nil
        except JException:
            ColorDeltaFactory_cacheInterfaceFailed = true
            raise
    elif ColorDeltaFactory_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorDeltaFactory")
    ColorDeltaFactory_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[ColorDeltaFactory], value: AutomaticCacheInterface) =
    ColorDeltaFactory_cacheInterfaceSet = true
    ColorDeltaFactory_cacheInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsColorDeltaFactory(this: ColorDeltaFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerColorDeltaFactory() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "ColorDeltaFactory"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            ColorDeltaFactory.cacheInterface = AutomaticCacheInterface(JObject(CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)))
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("ColorDeltaFactory"):
    staticInitializerColorDeltaFactory()


proc initColorDeltaFactory*(this: ColorDeltaFactory) =
        this.initFieldsColorDeltaFactory()
        discard

proc newColorDeltaFactory*(): ColorDeltaFactory =
    result = jnewNamed(ColorDeltaFactory(), "org.allbinary.media.image.comparison.color.ColorDeltaFactory")
    initColorDeltaFactory(result)

proc getInstance*(t: typedesc[ColorDeltaFactory], rgb1: int32, rgb2: int32): ColorDelta {.discardable.} =
        var colorDelta: ColorDelta = ColorDelta(JObject(ColorDeltaFactory.cacheInterface.get(ColorDelta.getKey(rgb1, rgb2))))
        if (jIsNil(colorDelta)):
            colorDelta = newColorDelta(rgb1, rgb2)
        return colorDelta

when defined(jStaticCheck):
    proc jStaticCheckColorDeltaFactory() {.used.} =
        discard ColorDeltaFactory.getInstance(default(int32), default(int32))
        discard ColorDeltaFactory.cacheInterface


when defined(jClinits):
    proc jclinitColorDeltaFactory*() =
        discard ColorDeltaFactory.cacheInterface


