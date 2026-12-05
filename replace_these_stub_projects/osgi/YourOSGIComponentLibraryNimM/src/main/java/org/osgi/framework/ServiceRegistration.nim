# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule

type
    ServiceRegistration* = ref object of JObject

proc newServiceRegistration*(): ServiceRegistration = ServiceRegistration()



method getReference*(this: ServiceRegistration): ServiceReference {.base, discardable.} =
        raise newJException("AbstractMethodError", "getReference")

