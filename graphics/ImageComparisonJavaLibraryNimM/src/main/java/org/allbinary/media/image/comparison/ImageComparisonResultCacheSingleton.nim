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
# package org.allbinary.media.image.comparison

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/cache/CacheInterface as CacheInterfaceModule
export CacheInterfaceModule

type
    ImageComparisonResultCacheSingleton* = ref object of JObject
        logUtil*: LogUtil

proc newImageComparisonResultCacheSingleton*(): ImageComparisonResultCacheSingleton
proc initImageComparisonResultCacheSingleton*(this: ImageComparisonResultCacheSingleton)
proc getInstance*(t: typedesc[ImageComparisonResultCacheSingleton]): CacheInterface {.discardable.}

import org/allbinary/logic/util/cache/CacheInterfaceFactory as CacheInterfaceFactoryModule
export CacheInterfaceFactoryModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var ImageComparisonResultCacheSingleton_cacheInterfaceValue: CacheInterface
var ImageComparisonResultCacheSingleton_cacheInterfaceSet = false
var ImageComparisonResultCacheSingleton_cacheInterfaceFailed = false
proc cacheInterface*(t: typedesc[ImageComparisonResultCacheSingleton]): CacheInterface =
    when defined(jClinits):
        if jStaticBlockFailed("ImageComparisonResultCacheSingleton"):
            raise newJException("NoClassDefFoundError", "Could not initialize class ImageComparisonResultCacheSingleton")
    if not ImageComparisonResultCacheSingleton_cacheInterfaceSet:
        ImageComparisonResultCacheSingleton_cacheInterfaceSet = true
        try:
            ImageComparisonResultCacheSingleton_cacheInterfaceValue = nil
        except JException:
            ImageComparisonResultCacheSingleton_cacheInterfaceFailed = true
            raise
    elif ImageComparisonResultCacheSingleton_cacheInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageComparisonResultCacheSingleton")
    ImageComparisonResultCacheSingleton_cacheInterfaceValue
proc `cacheInterface=`*(t: typedesc[ImageComparisonResultCacheSingleton], value: CacheInterface) =
    ImageComparisonResultCacheSingleton_cacheInterfaceSet = true
    ImageComparisonResultCacheSingleton_cacheInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsImageComparisonResultCacheSingleton(this: ImageComparisonResultCacheSingleton) =
    this.logUtil = LogUtil.getInstance()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerImageComparisonResultCacheSingleton() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "ImageComparisonCacheSingleton"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            ImageComparisonResultCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance(CacheTypeFactory.getInstance().CACHE, CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX)
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("ImageComparisonResultCacheSingleton"):
    staticInitializerImageComparisonResultCacheSingleton()


proc initImageComparisonResultCacheSingleton*(this: ImageComparisonResultCacheSingleton) =
        this.initFieldsImageComparisonResultCacheSingleton()
        discard

proc newImageComparisonResultCacheSingleton*(): ImageComparisonResultCacheSingleton =
    result = jnewNamed(ImageComparisonResultCacheSingleton(), "org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton")
    initImageComparisonResultCacheSingleton(result)

proc getInstance*(t: typedesc[ImageComparisonResultCacheSingleton]): CacheInterface {.discardable.} =
        return ImageComparisonResultCacheSingleton.cacheInterface

when defined(jStaticCheck):
    proc jStaticCheckImageComparisonResultCacheSingleton() {.used.} =
        discard ImageComparisonResultCacheSingleton.getInstance()
        discard ImageComparisonResultCacheSingleton.cacheInterface


when defined(jClinits):
    proc jclinitImageComparisonResultCacheSingleton*() =
        discard ImageComparisonResultCacheSingleton.cacheInterface


