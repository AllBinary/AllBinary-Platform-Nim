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
import java/lang/reflect/Constructor as ConstructorModule
export ConstructorModule

type
    ConstructorUtil* = ref object of JObject

proc newConstructorUtil*(): ConstructorUtil
proc initConstructorUtil*(this: ConstructorUtil)
proc viewAll*(t: typedesc[ConstructorUtil], myClass: string, lineBreak: string): string {.discardable.}
proc view*(t: typedesc[ConstructorUtil], constructor: Constructor, lineBreak: string): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


proc initConstructorUtil*(this: ConstructorUtil) =
        discard
        discard

proc newConstructorUtil*(): ConstructorUtil =
    result = jnewNamed(ConstructorUtil(), "org.allbinary.logic.java.anyType.ConstructorUtil")
    initConstructorUtil(result)

proc viewAll*(t: typedesc[ConstructorUtil], myClass: string, lineBreak: string): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        let constructor: JArray[Constructor] = myClass.getConstructors()
        stringBuffer.append("Constructors: ")
        stringBuffer.append(lineBreak)
        block:
            var index: int32 = 0
            while index < constructor.length:
                defer: index = index +% 1
                stringBuffer.append(ConstructorUtil.view(constructor[index], lineBreak))
        return stringBuffer.toString()

proc view*(t: typedesc[ConstructorUtil], constructor: Constructor, lineBreak: string): string {.discardable.} =
        if (not jIsNil(constructor)):
            let commonSeps: CommonSeps = CommonSeps.getInstance()
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(constructor.getName())
            let classes: JArray[string] = constructor.getParameterTypes()
            block:
                var index: int32 = 0
                while index < classes.length:
                    defer: index = index +% 1
                    stringBuffer.append(commonSeps.SPACE)
                    stringBuffer.append(classes[index].getName())
                    stringBuffer.append(commonSeps.COLON)
                    stringBuffer.appendint(index)
            stringBuffer.append(lineBreak)
            return stringBuffer.toString()
        else:
            return "Constructor Null"

when defined(jStaticCheck):
    proc jStaticCheckConstructorUtil() {.used.} =
        discard ConstructorUtil.viewAll(default(string), default(string))
        discard ConstructorUtil.view(default(Constructor), default(string))


