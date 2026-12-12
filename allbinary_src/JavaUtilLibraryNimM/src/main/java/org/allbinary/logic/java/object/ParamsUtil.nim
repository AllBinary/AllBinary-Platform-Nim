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

type
    ParamsUtil* = ref object of JObject

proc newParamsUtil*(): ParamsUtil
proc initParamsUtil*(this: ParamsUtil)
proc viewParams*(t: typedesc[ParamsUtil], params: JArray[string]): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


proc initParamsUtil*(this: ParamsUtil) =
        discard
        discard

proc newParamsUtil*(): ParamsUtil =
    result = jnewNamed(ParamsUtil(), "org.allbinary.logic.java.anyType.ParamsUtil")
    initParamsUtil(result)

proc viewParams*(t: typedesc[ParamsUtil], params: JArray[string]): string {.discardable.} =
        if (not jIsNil(params)):
            var stringBuffer: StringMaker = newStringMaker()
            block:
                var index: int32 = 0
                while index < params.length:
                    defer: index = index +% 1
                    stringBuffer.append(" ")
                    stringBuffer.append(params[index].getName())
            return stringBuffer.toString()
        else:
            return "Params Null"

when defined(jStaticCheck):
    proc jStaticCheckParamsUtil() {.used.} =
        discard ParamsUtil.viewParams(default(JArray[string]))


