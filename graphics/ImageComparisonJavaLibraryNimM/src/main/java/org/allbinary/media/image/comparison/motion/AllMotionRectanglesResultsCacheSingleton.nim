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
    AllMotionRectanglesResultsCacheSingleton* = ref object of JObject
        logUtil*: LogUtil

proc newAllMotionRectanglesResultsCacheSingleton*(): AllMotionRectanglesResultsCacheSingleton
proc initAllMotionRectanglesResultsCacheSingleton*(this: AllMotionRectanglesResultsCacheSingleton)
proc getInstance*(t: typedesc[AllMotionRectanglesResultsCacheSingleton]): CacheInterface {.discardable.}

import org/allbinary/logic/util/cache/CacheInterfaceFactory as CacheInterfaceFactoryModule
export CacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var AllMotionRectanglesResultsCacheSingleton_cacheInterfaceValue: CacheInterface
var AllMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = false
var AllMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[AllMotionRectanglesResultsCacheSingleton]): CacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("AllMotionRectanglesResultsCacheSingleton"):
            raise newJException("NoClassDefFoundError", "Could not initialize class AllMotionRectanglesResultsCacheSingleton")
    if not AllMotionRectanglesResultsCacheSingleton_cacheInterfaceSet:
        AllMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = true
        try:
            AllMotionRectanglesResultsCacheSingleton_cacheInterfaceValue = nil
        except JException:
            AllMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed = true
            raise
    elif AllMotionRectanglesResultsCacheSingleton_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllMotionRectanglesResultsCacheSingleton")
    AllMotionRectanglesResultsCacheSingleton_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[AllMotionRectanglesResultsCacheSingleton], value: CacheInterface) =
    AllMotionRectanglesResultsCacheSingleton_cacheInterfaceSet = true
    AllMotionRectanglesResultsCacheSingleton_cacheInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsAllMotionRectanglesResultsCacheSingleton(this: AllMotionRectanglesResultsCacheSingleton) =
    this.logUtil = LogUtil.getInstance()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerAllMotionRectanglesResultsCacheSingleton() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "MotionRectanglesResultsCacheSingleton"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            AllMotionRectanglesResultsCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX)
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("AllMotionRectanglesResultsCacheSingleton"):
    staticInitializerAllMotionRectanglesResultsCacheSingleton()


proc initAllMotionRectanglesResultsCacheSingleton*(this: AllMotionRectanglesResultsCacheSingleton) =
        this.initFieldsAllMotionRectanglesResultsCacheSingleton()
        discard

proc newAllMotionRectanglesResultsCacheSingleton*(): AllMotionRectanglesResultsCacheSingleton =
    result = jnewNamed(AllMotionRectanglesResultsCacheSingleton(), "org.allbinary.media.image.comparison.motion.AllMotionRectanglesResultsCacheSingleton")
    initAllMotionRectanglesResultsCacheSingleton(result)

proc getInstance*(t: typedesc[AllMotionRectanglesResultsCacheSingleton]): CacheInterface {.discardable.} =
        return AllMotionRectanglesResultsCacheSingleton.cacheInterface

when defined(jStaticCheck):
    proc jStaticCheckAllMotionRectanglesResultsCacheSingleton() {.used.} =
        discard AllMotionRectanglesResultsCacheSingleton.getInstance()
        discard AllMotionRectanglesResultsCacheSingleton.cacheInterface


when defined(jClinits):
    proc jclinitAllMotionRectanglesResultsCacheSingleton*() =
        discard AllMotionRectanglesResultsCacheSingleton.cacheInterface


