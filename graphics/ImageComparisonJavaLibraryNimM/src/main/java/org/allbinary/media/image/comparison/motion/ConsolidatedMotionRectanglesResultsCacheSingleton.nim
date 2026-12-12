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
    ConsolidatedMotionRectanglesResultsCacheSingleton* = ref object of JObject
        logUtil*: LogUtil

proc newConsolidatedMotionRectanglesResultsCacheSingleton*(): ConsolidatedMotionRectanglesResultsCacheSingleton
proc initConsolidatedMotionRectanglesResultsCacheSingleton*(this: ConsolidatedMotionRectanglesResultsCacheSingleton)
proc getInstance*(t: typedesc[ConsolidatedMotionRectanglesResultsCacheSingleton]): CacheInterface {.discardable.}

import org/allbinary/logic/util/cache/CacheInterfaceFactory as CacheInterfaceFactoryModule
export CacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue: CacheInterface
var ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = false
var ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[ConsolidatedMotionRectanglesResultsCacheSingleton]): CacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("ConsolidatedMotionRectanglesResultsCacheSingleton"):
            raise newJException("NoClassDefFoundError", "Could not initialize class ConsolidatedMotionRectanglesResultsCacheSingleton")
    if not ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet:
        ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = true
        try:
            ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue = nil
        except JException:
            ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed = true
            raise
    elif ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ConsolidatedMotionRectanglesResultsCacheSingleton")
    ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[ConsolidatedMotionRectanglesResultsCacheSingleton], value: CacheInterface) =
    ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = true
    ConsolidatedMotionRectanglesResultsCacheSingleton_cacheInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsConsolidatedMotionRectanglesResultsCacheSingleton(this: ConsolidatedMotionRectanglesResultsCacheSingleton) =
    this.logUtil = LogUtil.getInstance()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerConsolidatedMotionRectanglesResultsCacheSingleton() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "MotionRectanglesResultsCacheSingleton"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX)
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("ConsolidatedMotionRectanglesResultsCacheSingleton"):
    staticInitializerConsolidatedMotionRectanglesResultsCacheSingleton()


proc initConsolidatedMotionRectanglesResultsCacheSingleton*(this: ConsolidatedMotionRectanglesResultsCacheSingleton) =
        this.initFieldsConsolidatedMotionRectanglesResultsCacheSingleton()
        discard

proc newConsolidatedMotionRectanglesResultsCacheSingleton*(): ConsolidatedMotionRectanglesResultsCacheSingleton =
    result = jnewNamed(ConsolidatedMotionRectanglesResultsCacheSingleton(), "org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton")
    initConsolidatedMotionRectanglesResultsCacheSingleton(result)

proc getInstance*(t: typedesc[ConsolidatedMotionRectanglesResultsCacheSingleton]): CacheInterface {.discardable.} =
        return ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface

when defined(jStaticCheck):
    proc jStaticCheckConsolidatedMotionRectanglesResultsCacheSingleton() {.used.} =
        discard ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance()
        discard ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface


when defined(jClinits):
    proc jclinitConsolidatedMotionRectanglesResultsCacheSingleton*() =
        discard ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface


