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
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule

type
    PathCacheFactory* = ref object of JObject
        basicArrayListUtil*: BasicArrayListUtil
        hashtable*: ABHashtable

proc newPathCacheFactory*(): PathCacheFactory
proc initPathCacheFactory*(this: PathCacheFactory)
proc getInstance*(t: typedesc[PathCacheFactory]): PathCacheFactory {.discardable.}
method getSize*(this: PathCacheFactory): int32 {.base, discardable.}
method add*(this: PathCacheFactory, pathId: int32, list: BasicArrayList) {.base.}
method remove*(this: PathCacheFactory, pathId: int32) {.base.}
method removeAll*(this: PathCacheFactory) {.base.}
method getOrCreate*(this: PathCacheFactory, pathIdInteger: int32): BasicArrayList {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule

var PathCacheFactory_pathFactoryValue: PathCacheFactory
var PathCacheFactory_pathFactorySet = false
var PathCacheFactory_pathFactoryFailed = false
proc pathFactory*(t: typedesc[PathCacheFactory]): PathCacheFactory =
    if not PathCacheFactory_pathFactorySet:
        PathCacheFactory_pathFactorySet = true
        try:
            PathCacheFactory_pathFactoryValue = newPathCacheFactory()
        except JException:
            PathCacheFactory_pathFactoryFailed = true
            raise
    elif PathCacheFactory_pathFactoryFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathCacheFactory")
    PathCacheFactory_pathFactoryValue
proc `pathFactory=`*(t: typedesc[PathCacheFactory], value: PathCacheFactory) =
    PathCacheFactory_pathFactorySet = true
    PathCacheFactory_pathFactoryValue = value


# Java field initializers run after the base initializer
proc initFieldsPathCacheFactory(this: PathCacheFactory) =
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    this.hashtable = StdUtil.getInstance().createHashtable()
    discard

proc initPathCacheFactory*(this: PathCacheFactory) =
        this.initFieldsPathCacheFactory()
        discard

proc newPathCacheFactory*(): PathCacheFactory =
    result = jnewNamed(PathCacheFactory(), "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory")
    initPathCacheFactory(result)

proc getInstance*(t: typedesc[PathCacheFactory]): PathCacheFactory {.discardable.} =
        return PathCacheFactory.pathFactory

method getSize*(this: PathCacheFactory): int32 {.base, discardable.} =
        return this.hashtable.size()

method add*(this: PathCacheFactory, pathId: int32, list: BasicArrayList) {.base.} =
        this.hashtable.put(pathId, list)

method remove*(this: PathCacheFactory, pathId: int32) {.base.} =
        this.hashtable.remove(pathId)

method removeAll*(this: PathCacheFactory) {.base.} =
        this.hashtable.clear()
        if this.hashtable.size() > 0:
            raise newJException("Exception", "Did not clear")

method getOrCreate*(this: PathCacheFactory, pathIdInteger: int32): BasicArrayList {.base, discardable.} =
        var listCanBeNull: JObject = JObject(JObject(this.hashtable.get(pathIdInteger)))
        if (jIsNil(listCanBeNull)):
            listCanBeNull = this.basicArrayListUtil.getImmutableInstance()
        return BasicArrayList(JObject(listCanBeNull))

when defined(jStaticCheck):
    proc jStaticCheckPathCacheFactory() {.used.} =
        discard PathCacheFactory.getInstance()
        discard PathCacheFactory.pathFactory


when defined(jClinits):
    proc jclinitPathCacheFactory*() =
        discard PathCacheFactory.pathFactory


