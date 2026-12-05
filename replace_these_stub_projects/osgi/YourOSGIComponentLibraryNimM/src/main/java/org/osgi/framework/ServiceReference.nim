# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ServiceReference* = ref object of Comparable

proc newServiceReference*(): ServiceReference = ServiceReference()



method getProperty*(this: ServiceReference, key: string): JObject {.discardable.} =
        raise newJException("AbstractMethodError", "getProperty")

method getPropertyKeys*(this: ServiceReference): JArray[string] {.discardable.} =
        raise newJException("AbstractMethodError", "getPropertyKeys")

