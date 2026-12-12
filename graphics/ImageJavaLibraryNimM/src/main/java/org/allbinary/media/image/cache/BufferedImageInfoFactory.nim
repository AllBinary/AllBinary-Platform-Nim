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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/media/image/cache/BufferedImageInfo as BufferedImageInfoModule
export BufferedImageInfoModule

type
    BufferedImageInfoFactory* = ref object of JObject

proc newBufferedImageInfoFactory*(): BufferedImageInfoFactory
proc initBufferedImageInfoFactory*(this: BufferedImageInfoFactory)
proc getInstance*(t: typedesc[BufferedImageInfoFactory], width: int32, height: int32, `type`: int32): BufferedImageInfo {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var BufferedImageInfoFactory_hashMapValue: HashMap
var BufferedImageInfoFactory_hashMapSet = false
var BufferedImageInfoFactory_hashMapFailed = false
proc hashMap*(t: typedesc[BufferedImageInfoFactory]): HashMap =
    if not BufferedImageInfoFactory_hashMapSet:
        BufferedImageInfoFactory_hashMapSet = true
        try:
            BufferedImageInfoFactory_hashMapValue = StdUtil.getInstance().createHashMap()
        except JException:
            BufferedImageInfoFactory_hashMapFailed = true
            raise
    elif BufferedImageInfoFactory_hashMapFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BufferedImageInfoFactory")
    BufferedImageInfoFactory_hashMapValue
proc `hashMap=`*(t: typedesc[BufferedImageInfoFactory], value: HashMap) =
    BufferedImageInfoFactory_hashMapSet = true
    BufferedImageInfoFactory_hashMapValue = value


proc initBufferedImageInfoFactory*(this: BufferedImageInfoFactory) =
        discard
        discard

proc newBufferedImageInfoFactory*(): BufferedImageInfoFactory =
    result = jnewNamed(BufferedImageInfoFactory(), "org.allbinary.media.image.cache.BufferedImageInfoFactory")
    initBufferedImageInfoFactory(result)

proc getInstance*(t: typedesc[BufferedImageInfoFactory], width: int32, height: int32, `type`: int32): BufferedImageInfo {.discardable.} =
        var stringbuffer: StringMaker = newStringMaker()
        stringbuffer.appendint(width)
        stringbuffer.appendint(height)
        stringbuffer.appendint(`type`)
        var key: string = stringbuffer.toString()
        var bufferedImageInfo: BufferedImageInfo = BufferedImageInfo(JObject(BufferedImageInfoFactory.hashMap.get(key)))
        if (jIsNil(bufferedImageInfo)):
            bufferedImageInfo = newBufferedImageInfo(width, height, `type`)
            BufferedImageInfoFactory.hashMap.put(key, bufferedImageInfo)
        return bufferedImageInfo

when defined(jStaticCheck):
    proc jStaticCheckBufferedImageInfoFactory() {.used.} =
        discard BufferedImageInfoFactory.getInstance(default(int32), default(int32), default(int32))
        discard BufferedImageInfoFactory.hashMap


when defined(jClinits):
    proc jclinitBufferedImageInfoFactory*() =
        discard BufferedImageInfoFactory.hashMap


