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
    InterfaceUtil* = ref object of JObject

proc newInterfaceUtil*(): InterfaceUtil
proc initInterfaceUtil*(this: InterfaceUtil)
proc viewAll*(t: typedesc[InterfaceUtil], myClass: string, lineBreak: string): string {.discardable.}
proc getClass*(t: typedesc[InterfaceUtil], interfaceName: string, interfaces: JArray[string]): string {.discardable.}
proc isImplemented*(t: typedesc[InterfaceUtil], className: string, anyType: JObject): bool {.discardable.}
proc isImplementedView*(t: typedesc[InterfaceUtil], clazz: string, anyType: JObject): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


proc initInterfaceUtil*(this: InterfaceUtil) =
        discard
        discard

proc newInterfaceUtil*(): InterfaceUtil =
    result = jnewNamed(InterfaceUtil(), "org.allbinary.logic.java.anyType.InterfaceUtil")
    initInterfaceUtil(result)

proc viewAll*(t: typedesc[InterfaceUtil], myClass: string, lineBreak: string): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        let interfaces: JArray[string] = myClass.getInterfaces()
        stringBuffer.append(lineBreak)
        stringBuffer.append("Interfaces: ")
        stringBuffer.append(lineBreak)
        block:
            var index: int32 = 0
            while index < interfaces.length:
                defer: index = index +% 1
                stringBuffer.append("Interface: ")
                stringBuffer.append(interfaces[index].getName())
                stringBuffer.append(lineBreak)
        return stringBuffer.toString()

proc getClass*(t: typedesc[InterfaceUtil], interfaceName: string, interfaces: JArray[string]): string {.discardable.} =
        if (not jIsNil(interfaceName)) and (not jIsNil(interfaces)) and interfaces.length > 0:
            block:
                var index: int32 = 0
                while index < interfaces.length:
                    defer: index = index +% 1
                    if interfaces[index].getName().indexOf(interfaceName) >= 0:
                        return interfaces[index]
        return nil

#[ Nim: a Class is its name (string), so this is the String overload
proc isImplemented*(t: typedesc[InterfaceUtil], clazz: string, anyType: JObject): bool {.discardable.} =
        var classes: JArray[string] = jClassName(anyType).getInterfaces()
        block:
            var index: int32 = 0
            while index < classes.length:
                defer: index = index +% 1
                if clazz.compareTo(classes[index].getName()) == 0:
                    return true
        return false
]#

proc isImplemented*(t: typedesc[InterfaceUtil], className: string, anyType: JObject): bool {.discardable.} =
        var classes: JArray[string] = jClassName(anyType).getInterfaces()
        block:
            var index: int32 = 0
            while index < classes.length:
                defer: index = index +% 1
                if classes[index].getName().indexOf(className) == 0:
                    return true
        return false

proc isImplementedView*(t: typedesc[InterfaceUtil], clazz: string, anyType: JObject): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        var classes: JArray[string] = jClassName(anyType).getInterfaces()
        stringBuffer.append("isImplementedView: \n")
        block:
            var index: int32 = 0
            while index < classes.length:
                defer: index = index +% 1
                stringBuffer.append(clazz)
                stringBuffer.append(" should be = ")
                stringBuffer.append(classes[index].getName())
                stringBuffer.append(classes[index].getName())
                stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckInterfaceUtil() {.used.} =
        discard InterfaceUtil.viewAll(default(string), default(string))
        discard InterfaceUtil.getClass(default(string), default(JArray[string]))
        discard InterfaceUtil.isImplemented(default(string), default(JObject))
        discard InterfaceUtil.isImplementedView(default(string), default(JObject))


