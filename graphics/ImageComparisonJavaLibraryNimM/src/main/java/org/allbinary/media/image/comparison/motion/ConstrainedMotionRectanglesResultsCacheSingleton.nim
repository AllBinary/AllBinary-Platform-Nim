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
# package org.allbinary.media.image.comparison.motion

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/cache/CacheInterface as CacheInterfaceModule
export CacheInterfaceModule

type
    ConstrainedMotionRectanglesResultsCacheSingleton* = ref object of JObject
        logUtil*: LogUtil

proc newConstrainedMotionRectanglesResultsCacheSingleton*(): ConstrainedMotionRectanglesResultsCacheSingleton
proc initConstrainedMotionRectanglesResultsCacheSingleton*(this: ConstrainedMotionRectanglesResultsCacheSingleton)
proc getInstance*(t: typedesc[ConstrainedMotionRectanglesResultsCacheSingleton]): CacheInterface {.discardable.}

import org/allbinary/logic/util/cache/CacheInterfaceFactory as CacheInterfaceFactoryModule
export CacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue: CacheInterface
var ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = false
var ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[ConstrainedMotionRectanglesResultsCacheSingleton]): CacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("ConstrainedMotionRectanglesResultsCacheSingleton"):
            raise newJException("NoClassDefFoundError", "Could not initialize class ConstrainedMotionRectanglesResultsCacheSingleton")
    if not ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet:
        ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = true
        try:
            ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue = nil
        except JException:
            ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed = true
            raise
    elif ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ConstrainedMotionRectanglesResultsCacheSingleton")
    ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[ConstrainedMotionRectanglesResultsCacheSingleton], value: CacheInterface) =
    ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = true
    ConstrainedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsConstrainedMotionRectanglesResultsCacheSingleton(this: ConstrainedMotionRectanglesResultsCacheSingleton) =
    this.logUtil = LogUtil.getInstance()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerConstrainedMotionRectanglesResultsCacheSingleton() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "MotionRectanglesResultsCacheSingleton"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            ConstrainedMotionRectanglesResultsCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX)
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("ConstrainedMotionRectanglesResultsCacheSingleton"):
    staticInitializerConstrainedMotionRectanglesResultsCacheSingleton()


proc initConstrainedMotionRectanglesResultsCacheSingleton*(this: ConstrainedMotionRectanglesResultsCacheSingleton) =
        this.initFieldsConstrainedMotionRectanglesResultsCacheSingleton()
        discard

proc newConstrainedMotionRectanglesResultsCacheSingleton*(): ConstrainedMotionRectanglesResultsCacheSingleton =
    result = jnewNamed(ConstrainedMotionRectanglesResultsCacheSingleton(), "org.allbinary.media.image.comparison.motion.ConstrainedMotionRectanglesResultsCacheSingleton")
    initConstrainedMotionRectanglesResultsCacheSingleton(result)

proc getInstance*(t: typedesc[ConstrainedMotionRectanglesResultsCacheSingleton]): CacheInterface {.discardable.} =
        return ConstrainedMotionRectanglesResultsCacheSingleton.cacheInterface

when defined(jStaticCheck):
    proc jStaticCheckConstrainedMotionRectanglesResultsCacheSingleton() {.used.} =
        discard ConstrainedMotionRectanglesResultsCacheSingleton.getInstance()
        discard ConstrainedMotionRectanglesResultsCacheSingleton.cacheInterface


when defined(jClinits):
    proc jclinitConstrainedMotionRectanglesResultsCacheSingleton*() =
        discard ConstrainedMotionRectanglesResultsCacheSingleton.cacheInterface


