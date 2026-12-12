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
# package org.allbinary.logic.java.anyType

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/reflect/Method as MethodModule
export MethodModule

type
    MethodUtil* = ref object of JObject

proc newMethodUtil*(): MethodUtil
proc initMethodUtil*(this: MethodUtil)
proc viewAll*(t: typedesc[MethodUtil], myClass: string, lineBreak: string): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/java/object/ParamsUtil as ParamsUtilModule
export ParamsUtilModule


proc initMethodUtil*(this: MethodUtil) =
        discard
        discard

proc newMethodUtil*(): MethodUtil =
    result = jnewNamed(MethodUtil(), "org.allbinary.logic.java.anyType.MethodUtil")
    initMethodUtil(result)

proc viewAll*(t: typedesc[MethodUtil], myClass: string, lineBreak: string): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        var `method`: JArray[Method] = myClass.getMethods()
        stringBuffer.append("Methods: ")
        stringBuffer.append(lineBreak)
        block:
            var index: int32 = 0
            while index < `method`.length:
                defer: index = index +% 1
                stringBuffer.append(`method`[index].getReturnType().getName())
                stringBuffer.append(" ")
                stringBuffer.append(`method`[index].getName())
                stringBuffer.append("(")
                ParamsUtil.viewParams(`method`[index].getParameterTypes())
                stringBuffer.append(")")
                stringBuffer.append(lineBreak)
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckMethodUtil() {.used.} =
        discard MethodUtil.viewAll(default(string), default(string))


