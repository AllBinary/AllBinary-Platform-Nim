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
# package org.allbinary.input.media.image.capture

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/cache/AutomaticCacheInterface as AutomaticCacheInterfaceModule
export AutomaticCacheInterfaceModule
import org/allbinary/logic/util/cache/CacheInterface as CacheInterfaceModule
export CacheInterfaceModule

type
    CapturedBufferedImagesCacheSingleton* = ref object of JObject
        logUtil*: LogUtil

proc newCapturedBufferedImagesCacheSingleton*(): CapturedBufferedImagesCacheSingleton
proc initCapturedBufferedImagesCacheSingleton*(this: CapturedBufferedImagesCacheSingleton)
proc getInstance*(t: typedesc[CapturedBufferedImagesCacheSingleton]): CacheInterface {.discardable.}

import org/allbinary/logic/util/cache/CacheInterfaceFactory as CacheInterfaceFactoryModule
export CacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var CapturedBufferedImagesCacheSingleton_cacheInterfaceValue: AutomaticCacheInterface
var CapturedBufferedImagesCacheSingleton_cacheInterfaceSet = false
var CapturedBufferedImagesCacheSingleton_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[CapturedBufferedImagesCacheSingleton]): AutomaticCacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("CapturedBufferedImagesCacheSingleton"):
            raise newJException("NoClassDefFoundError", "Could not initialize class CapturedBufferedImagesCacheSingleton")
    if not CapturedBufferedImagesCacheSingleton_cacheInterfaceSet:
        CapturedBufferedImagesCacheSingleton_cacheInterfaceSet = true
        try:
            CapturedBufferedImagesCacheSingleton_cacheInterfaceValue = nil
        except JException:
            CapturedBufferedImagesCacheSingleton_cacheInterfaceFailed = true
            raise
    elif CapturedBufferedImagesCacheSingleton_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CapturedBufferedImagesCacheSingleton")
    CapturedBufferedImagesCacheSingleton_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[CapturedBufferedImagesCacheSingleton], value: AutomaticCacheInterface) =
    CapturedBufferedImagesCacheSingleton_cacheInterfaceSet = true
    CapturedBufferedImagesCacheSingleton_cacheInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsCapturedBufferedImagesCacheSingleton(this: CapturedBufferedImagesCacheSingleton) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initCapturedBufferedImagesCacheSingleton*(this: CapturedBufferedImagesCacheSingleton) =
        this.initFieldsCapturedBufferedImagesCacheSingleton()
        discard

proc newCapturedBufferedImagesCacheSingleton*(): CapturedBufferedImagesCacheSingleton =
    result = jnewNamed(CapturedBufferedImagesCacheSingleton(), "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton")
    initCapturedBufferedImagesCacheSingleton(result)

proc getInstance*(t: typedesc[CapturedBufferedImagesCacheSingleton]): CacheInterface {.discardable.} =
        return CapturedBufferedImagesCacheSingleton.cacheInterface

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerCapturedBufferedImagesCacheSingleton() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "CapturedBufferedImagesCacheSingleton"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            CapturedBufferedImagesCacheSingleton.cacheInterface = AutomaticCacheInterface(JObject(CacheInterfaceFactory.getInstance((CacheTypeFactory.getInstance().SET), (CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX))))
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("CapturedBufferedImagesCacheSingleton"):
    staticInitializerCapturedBufferedImagesCacheSingleton()


when defined(jStaticCheck):
    proc jStaticCheckCapturedBufferedImagesCacheSingleton() {.used.} =
        discard CapturedBufferedImagesCacheSingleton.getInstance()
        discard CapturedBufferedImagesCacheSingleton.cacheInterface


when defined(jClinits):
    proc jclinitCapturedBufferedImagesCacheSingleton*() =
        discard CapturedBufferedImagesCacheSingleton.cacheInterface


