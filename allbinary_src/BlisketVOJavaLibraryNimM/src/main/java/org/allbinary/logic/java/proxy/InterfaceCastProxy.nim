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
# package org.allbinary.logic.java.proxy

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import java/lang/reflect/Proxy as ProxyModule
export ProxyModule
import java/lang/reflect/InvocationHandler as InvocationHandlerModule
export InvocationHandlerModule

type
    InterfaceCastProxy* = ref object of InvocationHandler
        anyType*: JObject

proc newInterfaceCastProxy*(anyType: JObject): InterfaceCastProxy
proc initInterfaceCastProxy*(this: InterfaceCastProxy, anyType: JObject)
proc newInstance*(t: typedesc[InterfaceCastProxy], anyType: JObject): JObject {.discardable.}
method invoke*(this: InterfaceCastProxy, proxyObject: JObject, proxyMethod: Method, proxyArgs: JArray[JObject]): JObject {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsInterfaceCastProxy(this: InterfaceCastProxy) =
    
    discard

proc initInterfaceCastProxy*(this: InterfaceCastProxy, anyType: JObject) =
        this.initFieldsInterfaceCastProxy()
        this.anyType = anyType

proc newInterfaceCastProxy*(anyType: JObject): InterfaceCastProxy =
    result = jnewNamed(InterfaceCastProxy(), "org.allbinary.logic.java.proxy.InterfaceCastProxy")
    initInterfaceCastProxy(result, anyType)

proc newInstance*(t: typedesc[InterfaceCastProxy], anyType: JObject): JObject {.discardable.} =
        return Proxy.newProxyInstance(jClassName(anyType).getClassLoader(), jClassName(anyType).getInterfaces(), newInterfaceCastProxy(anyType))

method invoke*(this: InterfaceCastProxy, proxyObject: JObject, proxyMethod: Method, proxyArgs: JArray[JObject]): JObject {.discardable.} =
        var methodName: string = proxyMethod.getName()
        var realMethod: Method = jClassName(this.anyType).getMethod(methodName, proxyMethod.getParameterTypes())
        if (not realMethod.isAccessible()):
            realMethod.setAccessible(true)
        return proxyMethod.invoke(this.anyType, proxyArgs)

when defined(jStaticCheck):
    proc jStaticCheckInterfaceCastProxy() {.used.} =
        discard InterfaceCastProxy.newInstance(default(JObject))


