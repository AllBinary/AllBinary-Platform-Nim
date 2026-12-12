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
# package org.allbinary.media.image.cache

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/cache/PoolInterface as PoolInterfaceModule
export PoolInterfaceModule

type
    BufferedImagePoolSingleton* = ref object of JObject

proc newBufferedImagePoolSingleton*(): BufferedImagePoolSingleton
proc initBufferedImagePoolSingleton*(this: BufferedImagePoolSingleton)
proc getInstance*(t: typedesc[BufferedImagePoolSingleton]): PoolInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/cache/CachePolicyFactory as CachePolicyFactoryModule
export CachePolicyFactoryModule
import org/allbinary/logic/util/cache/PoolInterfaceFactory as PoolInterfaceFactoryModule
export PoolInterfaceFactoryModule
import org/allbinary/logic/util/cache/PoolTypeFactory as PoolTypeFactoryModule
export PoolTypeFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/cache/BufferedImageCacheableFactory as BufferedImageCacheableFactoryModule
export BufferedImageCacheableFactoryModule

var BufferedImagePoolSingleton_poolInterfaceValue: PoolInterface
var BufferedImagePoolSingleton_poolInterfaceSet = false
var BufferedImagePoolSingleton_poolInterfaceFailed = false
proc poolInterface*(t: typedesc[BufferedImagePoolSingleton]): PoolInterface =
    when defined(jClinits):
        if jStaticBlockFailed("BufferedImagePoolSingleton"):
            raise newJException("NoClassDefFoundError", "Could not initialize class BufferedImagePoolSingleton")
    if not BufferedImagePoolSingleton_poolInterfaceSet:
        BufferedImagePoolSingleton_poolInterfaceSet = true
        try:
            BufferedImagePoolSingleton_poolInterfaceValue = nil
        except JException:
            BufferedImagePoolSingleton_poolInterfaceFailed = true
            raise
    elif BufferedImagePoolSingleton_poolInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BufferedImagePoolSingleton")
    BufferedImagePoolSingleton_poolInterfaceValue
proc `poolInterface=`*(t: typedesc[BufferedImagePoolSingleton], value: PoolInterface) =
    BufferedImagePoolSingleton_poolInterfaceSet = true
    BufferedImagePoolSingleton_poolInterfaceValue = value


# Java initializer: call it from the static field getters or the init proc
proc staticInitializerBufferedImagePoolSingleton() =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let STATIC_BLOCK: string = "Static Block"
        let instance: string = "BufferedImagePoolSingleton"
        try:
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK)
            BufferedImagePoolSingleton.poolInterface = PoolInterfaceFactory.getInstance(newBufferedImageCacheableFactory(), PoolTypeFactory.getInstance().VECTOR_POOL, CachePolicyFactory.getInstance().MAX_TIME_THOUSAND_MAX)
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
jStaticBlock("BufferedImagePoolSingleton"):
    staticInitializerBufferedImagePoolSingleton()


proc initBufferedImagePoolSingleton*(this: BufferedImagePoolSingleton) =
        discard
        discard

proc newBufferedImagePoolSingleton*(): BufferedImagePoolSingleton =
    result = jnewNamed(BufferedImagePoolSingleton(), "org.allbinary.media.image.cache.BufferedImagePoolSingleton")
    initBufferedImagePoolSingleton(result)

proc getInstance*(t: typedesc[BufferedImagePoolSingleton]): PoolInterface {.discardable.} =
        return BufferedImagePoolSingleton.poolInterface

when defined(jStaticCheck):
    proc jStaticCheckBufferedImagePoolSingleton() {.used.} =
        discard BufferedImagePoolSingleton.getInstance()
        discard BufferedImagePoolSingleton.poolInterface


when defined(jClinits):
    proc jclinitBufferedImagePoolSingleton*() =
        discard BufferedImagePoolSingleton.poolInterface


