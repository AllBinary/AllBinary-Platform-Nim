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
# package org.allbinary.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule

type
    OSGIActivatorUtil* = ref object of JObject

proc newOSGIActivatorUtil*(): OSGIActivatorUtil
proc initOSGIActivatorUtil*(this: OSGIActivatorUtil)
proc registerAsService*(t: typedesc[OSGIActivatorUtil], bundleContext: BundleContext, anyType: JObject, serviceName: string)
proc registerAsService*(t: typedesc[OSGIActivatorUtil], bundleContext: BundleContext, anyType: JObject, serviceName: string, properties: ABHashtable)

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/osgi/framework/NullServiceReferenceFactory as NullServiceReferenceFactoryModule
export NullServiceReferenceFactoryModule
import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule
import org/osgi/framework/ServiceRegistration as ServiceRegistrationModule
export ServiceRegistrationModule


proc initOSGIActivatorUtil*(this: OSGIActivatorUtil) =
        discard
        discard

proc newOSGIActivatorUtil*(): OSGIActivatorUtil =
    result = jnewNamed(OSGIActivatorUtil(), "org.allbinary.osgi.OSGIActivatorUtil")
    initOSGIActivatorUtil(result)

proc registerAsService*(t: typedesc[OSGIActivatorUtil], bundleContext: BundleContext, anyType: JObject, serviceName: string) =
        OSGIActivatorUtil.registerAsService(bundleContext, anyType, serviceName, StdUtil.getInstance().createHashtable())

proc registerAsService*(t: typedesc[OSGIActivatorUtil], bundleContext: BundleContext, anyType: JObject, serviceName: string, properties: ABHashtable) =
        let serviceRegistration: ServiceRegistration = bundleContext.registerService(serviceName, anyType, properties)
        var serviceReference: ServiceReference = serviceRegistration.getReference()
        serviceReference = bundleContext.getServiceReference(serviceName)
        if (jSame(serviceReference, NullServiceReferenceFactory.getInstance().NULL_SERVICE_REFERENCE)):
            raise newJException("Exception", "No Such Service Reference")

when defined(jStaticCheck):
    proc jStaticCheckOSGIActivatorUtil() {.used.} =
        OSGIActivatorUtil.registerAsService(default(BundleContext), default(JObject), default(string))
        OSGIActivatorUtil.registerAsService(default(BundleContext), default(JObject), default(string), default(ABHashtable))


