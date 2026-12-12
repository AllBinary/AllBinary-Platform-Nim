# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/cache/BaseBasicArrayListCache as BaseBasicArrayListCacheModule
export BaseBasicArrayListCacheModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BasicGeographicMapExtractedPathCacheFactory* = ref object of BaseBasicArrayListCache
        maxConcurrentPaths*: int32
        maxPaths*: int32

proc newBasicGeographicMapExtractedPathCacheFactory*(): BasicGeographicMapExtractedPathCacheFactory
proc initBasicGeographicMapExtractedPathCacheFactory*(this: BasicGeographicMapExtractedPathCacheFactory)
proc getInstance*(t: typedesc[BasicGeographicMapExtractedPathCacheFactory]): BasicGeographicMapExtractedPathCacheFactory {.discardable.}
method init*(this: BasicGeographicMapExtractedPathCacheFactory, maxConcurrentPaths: int32, maxPaths: int32) {.base.}
method getPath*(this: BasicGeographicMapExtractedPathCacheFactory): BasicArrayList {.base, discardable.}
method release*(this: BasicGeographicMapExtractedPathCacheFactory, list: BasicArrayList) {.base.}

import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule

var BasicGeographicMapExtractedPathCacheFactory_instanceValue: BasicGeographicMapExtractedPathCacheFactory
var BasicGeographicMapExtractedPathCacheFactory_instanceSet = false
var BasicGeographicMapExtractedPathCacheFactory_instanceFailed = false
proc instance*(t: typedesc[BasicGeographicMapExtractedPathCacheFactory]): BasicGeographicMapExtractedPathCacheFactory =
    if not BasicGeographicMapExtractedPathCacheFactory_instanceSet:
        BasicGeographicMapExtractedPathCacheFactory_instanceSet = true
        try:
            BasicGeographicMapExtractedPathCacheFactory_instanceValue = newBasicGeographicMapExtractedPathCacheFactory()
        except JException:
            BasicGeographicMapExtractedPathCacheFactory_instanceFailed = true
            raise
    elif BasicGeographicMapExtractedPathCacheFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGeographicMapExtractedPathCacheFactory")
    BasicGeographicMapExtractedPathCacheFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicGeographicMapExtractedPathCacheFactory(this: BasicGeographicMapExtractedPathCacheFactory) =
    this.maxConcurrentPaths = 0
    this.maxPaths = 0
    discard

proc getInstance*(t: typedesc[BasicGeographicMapExtractedPathCacheFactory]): BasicGeographicMapExtractedPathCacheFactory {.discardable.} =
        return BasicGeographicMapExtractedPathCacheFactory.instance

proc initBasicGeographicMapExtractedPathCacheFactory*(this: BasicGeographicMapExtractedPathCacheFactory) =
        initBaseBasicArrayListCache(this)
        this.initFieldsBasicGeographicMapExtractedPathCacheFactory()
        discard

proc newBasicGeographicMapExtractedPathCacheFactory*(): BasicGeographicMapExtractedPathCacheFactory =
    result = jnewNamed(BasicGeographicMapExtractedPathCacheFactory(), "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathCacheFactory")
    initBasicGeographicMapExtractedPathCacheFactory(result)

method init*(this: BasicGeographicMapExtractedPathCacheFactory, maxConcurrentPaths: int32, maxPaths: int32) {.base.} =
        if maxConcurrentPaths != this.maxConcurrentPaths:
            block:
                var index: int32 = maxConcurrentPaths
                while index >= this.maxConcurrentPaths:
                    defer: index = index -% 1
                    this.list.add(newBasicArrayListS(maxPaths))
            this.maxConcurrentPaths = maxConcurrentPaths
        this.maxPaths = maxPaths

method getPath*(this: BasicGeographicMapExtractedPathCacheFactory): BasicArrayList {.base, discardable.} =
        if this.list.size() > 0:
            return BasicArrayList(JObject(this.list.removeAt(0)))
        else:
            return newBasicArrayListS(this.maxPaths)

method release*(this: BasicGeographicMapExtractedPathCacheFactory, list: BasicArrayList) {.base.} =
        list.clear()
        this.list.add(list)

when defined(jStaticCheck):
    proc jStaticCheckBasicGeographicMapExtractedPathCacheFactory() {.used.} =
        discard BasicGeographicMapExtractedPathCacheFactory.getInstance()
        discard BasicGeographicMapExtractedPathCacheFactory.instance


when defined(jClinits):
    proc jclinitBasicGeographicMapExtractedPathCacheFactory*() =
        discard BasicGeographicMapExtractedPathCacheFactory.instance


when declared(newBasicGeographicMapExtractedPathCacheFactoryHook0):
    newBasicGeographicMapExtractedPathCacheFactoryHook0 = proc (): BaseBasicArrayListCache = newBasicGeographicMapExtractedPathCacheFactory()

