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
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule

type
    ColorCacheFactory* = ref object of JObject

proc newColorCacheFactory*(): ColorCacheFactory
proc initColorCacheFactory*(this: ColorCacheFactory)
proc getInstance*(t: typedesc[ColorCacheFactory]): AutomaticCacheInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/cache/AutomaticCacheInterfaceFactory as AutomaticCacheInterfaceFactoryModule
export AutomaticCacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/graphics/color/ColorCacheableFactory as ColorCacheableFactoryModule
export ColorCacheableFactoryModule

var ColorCacheFactory_cacheInterfaceValue: AutomaticCacheInterface
var ColorCacheFactory_cacheInterfaceSet = false
var ColorCacheFactory_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[ColorCacheFactory]): AutomaticCacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("ColorCacheFactory"):
            raise newJException("NoClassDefFoundError", "Could not initialize class ColorCacheFactory")
    if not ColorCacheFactory_cacheInterfaceSet:
        ColorCacheFactory_cacheInterfaceSet = true
        try:
            ColorCacheFactory_cacheInterfaceValue = nil
        except JException:
            ColorCacheFactory_cacheInterfaceFailed = true
            raise
    elif ColorCacheFactory_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorCacheFactory")
    ColorCacheFactory_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[ColorCacheFactory], value: AutomaticCacheInterface) =
    ColorCacheFactory_cacheInterfaceSet = true
    ColorCacheFactory_cacheInterfaceValue = value


# Java initializer: call it from the static field getters or the init proc
proc staticInitializerColorCacheFactory() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        try:
            logUtil.putF(commonStrings.START, "ColorCacheFactory", STATIC_BLOCK)
            ColorCacheFactory.cacheInterface = AutomaticCacheInterfaceFactory.getInstance(newColorCacheableFactory(), CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)
            logUtil.putF(commonStrings.END, "ColorCacheFactory", STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, "ColorCacheFactory", STATIC_BLOCK, e)
jStaticBlock("ColorCacheFactory"):
    staticInitializerColorCacheFactory()


proc initColorCacheFactory*(this: ColorCacheFactory) =
        discard
        discard

proc newColorCacheFactory*(): ColorCacheFactory =
    result = jnewNamed(ColorCacheFactory(), "org.allbinary.graphics.color.ColorCacheFactory")
    initColorCacheFactory(result)

proc getInstance*(t: typedesc[ColorCacheFactory]): AutomaticCacheInterface {.discardable.} =
        return ColorCacheFactory.cacheInterface

when defined(jStaticCheck):
    proc jStaticCheckColorCacheFactory() {.used.} =
        discard ColorCacheFactory.getInstance()
        discard ColorCacheFactory.cacheInterface


when defined(jClinits):
    proc jclinitColorCacheFactory*() =
        discard ColorCacheFactory.cacheInterface


