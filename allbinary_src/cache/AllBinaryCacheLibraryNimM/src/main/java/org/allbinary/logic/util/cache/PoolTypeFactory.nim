# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/cache/PoolType as PoolTypeModule
export PoolTypeModule

type
    PoolTypeFactory* = ref object of JObject
        VECTOR_POOL*: PoolType

proc newPoolTypeFactory*(): PoolTypeFactory
proc getInstance*(t: typedesc[PoolTypeFactory]): PoolTypeFactory {.discardable.}

import org/allbinary/logic/util/cache/CacheTypeFactory as CacheTypeFactoryModule
export CacheTypeFactoryModule

var PoolTypeFactory_instanceValue: PoolTypeFactory
var PoolTypeFactory_instanceSet = false
var PoolTypeFactory_instanceFailed = false
proc instance*(t: typedesc[PoolTypeFactory]): PoolTypeFactory =
    if not PoolTypeFactory_instanceSet:
        PoolTypeFactory_instanceSet = true
        try:
            PoolTypeFactory_instanceValue = newPoolTypeFactory()
        except JException:
            PoolTypeFactory_instanceFailed = true
            raise
    elif PoolTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PoolTypeFactory")
    PoolTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPoolTypeFactory(this: PoolTypeFactory) =
    this.VECTOR_POOL = newPoolType(CacheTypeFactory.getInstance().NO_CACHE)
    discard

proc initPoolTypeFactory*(this: PoolTypeFactory) =
    this.initFieldsPoolTypeFactory()

proc newPoolTypeFactory*(): PoolTypeFactory =
    result = jnewNamed(PoolTypeFactory(), "org.allbinary.logic.util.cache.PoolTypeFactory")
    initPoolTypeFactory(result)

proc getInstance*(t: typedesc[PoolTypeFactory]): PoolTypeFactory {.discardable.} =
        return PoolTypeFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckPoolTypeFactory() {.used.} =
        discard PoolTypeFactory.getInstance()
        discard PoolTypeFactory.instance


when defined(jClinits):
    proc jclinitPoolTypeFactory*() =
        discard PoolTypeFactory.instance


