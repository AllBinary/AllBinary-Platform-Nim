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
# package org.allbinary.logic.java.array

{.warning[UnusedImport]: off.}
import allbinary_java

type
    IntArrayUtil* = ref object of JObject

proc newIntArrayUtil*(): IntArrayUtil
proc initIntArrayUtil*(this: IntArrayUtil)
proc toString*(t: typedesc[IntArrayUtil], array: JArray[int32]): string {.discardable.}
proc toString*(t: typedesc[IntArrayUtil], array: JArray[JArray[int32]]): string {.discardable.}
proc toString*(t: typedesc[IntArrayUtil], array: JArray[JArray[JArray[int32]]]): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


proc initIntArrayUtil*(this: IntArrayUtil) =
        discard
        discard

proc newIntArrayUtil*(): IntArrayUtil =
    result = jnewNamed(IntArrayUtil(), "org.allbinary.logic.java.array.IntArrayUtil")
    initIntArrayUtil(result)

proc toString*(t: typedesc[IntArrayUtil], array: JArray[int32]): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        block:
            var index: int32 = 0
            while index < array.length:
                defer: index = index +% 1
                stringBuffer.appendint(array[index])
                if index < array.length:
                    stringBuffer.append(", ")
        return stringBuffer.toString()

proc toString*(t: typedesc[IntArrayUtil], array: JArray[JArray[int32]]): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        block:
            var index: int32 = 0
            while index < array.length:
                defer: index = index +% 1
                stringBuffer.append("{")
                block:
                    var index2: int32 = 0
                    while index2 < array[index].length:
                        defer: index2 = index2 +% 1
                        stringBuffer.appendint(int32(array[index][index2]))
                        if index2 < array[index].length -% 1:
                            stringBuffer.append(", ")
                stringBuffer.append("}")
                if index < array.length -% 1:
                    stringBuffer.append(", \n")
        return stringBuffer.toString()

proc toString*(t: typedesc[IntArrayUtil], array: JArray[JArray[JArray[int32]]]): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        block:
            var index: int32 = 0
            while index < array.length:
                defer: index = index +% 1
                stringBuffer.append("{")
                block:
                    var index2: int32 = 0
                    while index2 < array[index].length:
                        defer: index2 = index2 +% 1
                        stringBuffer.append("{")
                        block:
                            var index3: int32 = 0
                            while index3 < array[index][index2].length:
                                defer: index3 = index3 +% 1
                                stringBuffer.appendint(int32(array[index][index2][index3]))
                                if index3 < array[index][index2].length -% 1:
                                    stringBuffer.append(", ")
                        stringBuffer.append("}")
                        if index2 < array[index].length -% 1:
                            stringBuffer.append(", ")
                stringBuffer.append("}")
                if index < array.length -% 1:
                    stringBuffer.append(", \n")
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckIntArrayUtil() {.used.} =
        discard IntArrayUtil.toString(default(JArray[int32]))
        discard IntArrayUtil.toString(default(JArray[JArray[int32]]))
        discard IntArrayUtil.toString(default(JArray[JArray[JArray[int32]]]))


