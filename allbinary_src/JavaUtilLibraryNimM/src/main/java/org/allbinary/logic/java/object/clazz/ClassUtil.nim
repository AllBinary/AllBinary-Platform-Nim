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
# package org.allbinary.logic.java.anyType.clazz

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ClassUtil* = ref object of JObject

proc newClassUtil*(): ClassUtil
proc initClassUtil*(this: ClassUtil)
proc viewAll*(t: typedesc[ClassUtil], anyType: JObject, lineBreak: string): string {.discardable.}

import org/allbinary/logic/java/anyType/ConstructorUtil as ConstructorUtilModule
export ConstructorUtilModule
import org/allbinary/logic/java/anyType/InterfaceUtil as InterfaceUtilModule
export InterfaceUtilModule
import org/allbinary/logic/java/anyType/MethodUtil as MethodUtilModule
export MethodUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


proc initClassUtil*(this: ClassUtil) =
        discard
        discard

proc newClassUtil*(): ClassUtil =
    result = jnewNamed(ClassUtil(), "org.allbinary.logic.java.anyType.clazz.ClassUtil")
    initClassUtil(result)

proc viewAll*(t: typedesc[ClassUtil], anyType: JObject, lineBreak: string): string {.discardable.} =
        if (not jIsNil(anyType)):
            return ClassUtil.viewAll(jClassName(anyType), lineBreak)
        else:
            return "Object Null"

#[ Nim: a Class is its name (string), so this is the String overload
proc viewAll*(t: typedesc[ClassUtil], myClass: string, lineBreak: string): string {.discardable.} =
        if (not jIsNil(myClass)):
            var stringBuffer: StringMaker = newStringMaker()
            var classes: JArray[string] = myClass.getClasses()
            stringBuffer.append(lineBreak)
            stringBuffer.append("Class: ")
            stringBuffer.append(myClass)
            stringBuffer.append(" uses ")
            stringBuffer.appendint(classes.length)
            stringBuffer.append(" other classes")
            stringBuffer.append(lineBreak)
            stringBuffer.append(lineBreak)
            stringBuffer.append("Classes: ")
            stringBuffer.append(lineBreak)
            block:
                var index: int32 = 0
                while index < classes.length:
                    defer: index = index +% 1
                    stringBuffer.append("Class: ")
                    stringBuffer.append(classes[index].getName())
                    stringBuffer.append(lineBreak)
            stringBuffer.append(InterfaceUtil.viewAll(myClass, lineBreak))
            stringBuffer.append(lineBreak)
            stringBuffer.append(ConstructorUtil.viewAll(myClass, lineBreak))
            stringBuffer.append(lineBreak)
            stringBuffer.append(MethodUtil.viewAll(myClass, lineBreak))
            return stringBuffer.toString()
        else:
            return "Class Null"
]#

when defined(jStaticCheck):
    proc jStaticCheckClassUtil() {.used.} =
        discard ClassUtil.viewAll(default(JObject), default(string))


