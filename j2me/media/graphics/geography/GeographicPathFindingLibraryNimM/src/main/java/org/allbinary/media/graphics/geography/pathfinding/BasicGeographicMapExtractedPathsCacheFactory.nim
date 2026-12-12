# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/util/cache/BaseBasicArrayListCache as BaseBasicArrayListCacheModule
export BaseBasicArrayListCacheModule

type
    BasicGeographicMapExtractedPathsCacheFactory* = ref object of BaseBasicArrayListCache
        maxConcurrentPaths*: int32
        maxPaths*: int32

proc newBasicGeographicMapExtractedPathsCacheFactory*(): BasicGeographicMapExtractedPathsCacheFactory
proc initBasicGeographicMapExtractedPathsCacheFactory*(this: BasicGeographicMapExtractedPathsCacheFactory)
proc getInstance*(t: typedesc[BasicGeographicMapExtractedPathsCacheFactory]): BasicGeographicMapExtractedPathsCacheFactory {.discardable.}
method init*(this: BasicGeographicMapExtractedPathsCacheFactory, maxConcurrentPaths: int32, maxPaths: int32) {.base.}
method getPaths*(this: BasicGeographicMapExtractedPathsCacheFactory): BasicArrayList {.base, discardable.}
method release*(this: BasicGeographicMapExtractedPathsCacheFactory, list: BasicArrayList) {.base.}

import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule
import org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathCacheFactory as BasicGeographicMapExtractedPathCacheFactoryModule
export BasicGeographicMapExtractedPathCacheFactoryModule

var BasicGeographicMapExtractedPathsCacheFactory_instanceValue: BasicGeographicMapExtractedPathsCacheFactory
var BasicGeographicMapExtractedPathsCacheFactory_instanceSet = false
var BasicGeographicMapExtractedPathsCacheFactory_instanceFailed = false
proc instance*(t: typedesc[BasicGeographicMapExtractedPathsCacheFactory]): BasicGeographicMapExtractedPathsCacheFactory =
    if not BasicGeographicMapExtractedPathsCacheFactory_instanceSet:
        BasicGeographicMapExtractedPathsCacheFactory_instanceSet = true
        try:
            BasicGeographicMapExtractedPathsCacheFactory_instanceValue = newBasicGeographicMapExtractedPathsCacheFactory()
        except JException:
            BasicGeographicMapExtractedPathsCacheFactory_instanceFailed = true
            raise
    elif BasicGeographicMapExtractedPathsCacheFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGeographicMapExtractedPathsCacheFactory")
    BasicGeographicMapExtractedPathsCacheFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicGeographicMapExtractedPathsCacheFactory(this: BasicGeographicMapExtractedPathsCacheFactory) =
    this.maxConcurrentPaths = 0
    this.maxPaths = 0
    discard

proc getInstance*(t: typedesc[BasicGeographicMapExtractedPathsCacheFactory]): BasicGeographicMapExtractedPathsCacheFactory {.discardable.} =
        return BasicGeographicMapExtractedPathsCacheFactory.instance

proc initBasicGeographicMapExtractedPathsCacheFactory*(this: BasicGeographicMapExtractedPathsCacheFactory) =
        initBaseBasicArrayListCache(this)
        this.initFieldsBasicGeographicMapExtractedPathsCacheFactory()
        discard

proc newBasicGeographicMapExtractedPathsCacheFactory*(): BasicGeographicMapExtractedPathsCacheFactory =
    result = jnewNamed(BasicGeographicMapExtractedPathsCacheFactory(), "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory")
    initBasicGeographicMapExtractedPathsCacheFactory(result)

method init*(this: BasicGeographicMapExtractedPathsCacheFactory, maxConcurrentPaths: int32, maxPaths: int32) {.base.} =
        if maxConcurrentPaths != this.maxConcurrentPaths:
            block:
                var index: int32 = maxConcurrentPaths
                while index >= this.maxConcurrentPaths:
                    defer: index = index -% 1
                    this.list.add(newBasicArrayListS(maxPaths))
            this.maxConcurrentPaths = maxConcurrentPaths
        this.maxPaths = maxPaths

method getPaths*(this: BasicGeographicMapExtractedPathsCacheFactory): BasicArrayList {.base, discardable.} =
        if this.list.size() > 0:
            return BasicArrayList(JObject(this.list.removeAt(0)))
        else:
            return newBasicArrayListS(this.maxPaths)

method release*(this: BasicGeographicMapExtractedPathsCacheFactory, list: BasicArrayList) {.base.} =
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                BasicGeographicMapExtractedPathCacheFactory.getInstance().release(BasicArrayList(JObject(list.get(index))))
        list.clear()
        this.list.add(list)

when defined(jStaticCheck):
    proc jStaticCheckBasicGeographicMapExtractedPathsCacheFactory() {.used.} =
        discard BasicGeographicMapExtractedPathsCacheFactory.getInstance()
        discard BasicGeographicMapExtractedPathsCacheFactory.instance


when defined(jClinits):
    proc jclinitBasicGeographicMapExtractedPathsCacheFactory*() =
        discard BasicGeographicMapExtractedPathsCacheFactory.instance


when declared(newBasicGeographicMapExtractedPathsCacheFactoryHook0):
    newBasicGeographicMapExtractedPathsCacheFactoryHook0 = proc (): BaseBasicArrayListCache = newBasicGeographicMapExtractedPathsCacheFactory()

