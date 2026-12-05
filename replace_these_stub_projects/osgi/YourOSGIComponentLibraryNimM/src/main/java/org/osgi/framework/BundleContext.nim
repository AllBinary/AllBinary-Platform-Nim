# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Dictionary as DictionaryModule
export DictionaryModule
import org/osgi/framework/Bundle as BundleModule
export BundleModule
import org/osgi/framework/ServiceRegistration as ServiceRegistrationModule
export ServiceRegistrationModule
import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule

type
    BundleContext* = ref object of JObject

proc newBundleContext*(): BundleContext = BundleContext()

import org/osgi/framework/BundleException as BundleExceptionModule
export BundleExceptionModule
import org/osgi/framework/InvalidSyntaxException as InvalidSyntaxExceptionModule
export InvalidSyntaxExceptionModule


method getBundles*(this: BundleContext): JArray[Bundle] {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBundles")

method installBundle*(this: BundleContext, location: string): Bundle {.base, discardable.} =
        raise newJException("AbstractMethodError", "installBundle")

method registerService*(this: BundleContext, clazz: string, service: JObject, properties: Dictionary): ServiceRegistration {.base, discardable.} =
        raise newJException("AbstractMethodError", "registerService")

method getService*(this: BundleContext, reference: ServiceReference): JObject {.base, discardable.} =
        raise newJException("AbstractMethodError", "getService")

method getServiceReferences*(this: BundleContext, clazz: string, filter: string): JArray[ServiceReference] {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServiceReferences")

method getServiceReference*(this: BundleContext, clazz: string): ServiceReference {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServiceReference")

