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
# package org.allbinary.osgi.service

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    OSGIServiceUtil* = ref object of JObject
        logUtil*: LogUtil

proc newOSGIServiceUtil*(): OSGIServiceUtil
proc initOSGIServiceUtil*(this: OSGIServiceUtil)
proc getInstance*(t: typedesc[OSGIServiceUtil]): OSGIServiceUtil {.discardable.}
method getServicesObjectVector*(this: OSGIServiceUtil, bundleContext: BundleContext, serviceReferences: JArray[ServiceReference]): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/osgi/OSGIServiceInterface as OSGIServiceInterfaceModule
export OSGIServiceInterfaceModule

var OSGIServiceUtil_instanceValue: OSGIServiceUtil
var OSGIServiceUtil_instanceSet = false
var OSGIServiceUtil_instanceFailed = false
proc instance*(t: typedesc[OSGIServiceUtil]): OSGIServiceUtil =
    if not OSGIServiceUtil_instanceSet:
        OSGIServiceUtil_instanceSet = true
        try:
            OSGIServiceUtil_instanceValue = newOSGIServiceUtil()
        except JException:
            OSGIServiceUtil_instanceFailed = true
            raise
    elif OSGIServiceUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OSGIServiceUtil")
    OSGIServiceUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOSGIServiceUtil(this: OSGIServiceUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[OSGIServiceUtil]): OSGIServiceUtil {.discardable.} =
        return OSGIServiceUtil.instance

proc initOSGIServiceUtil*(this: OSGIServiceUtil) =
        this.initFieldsOSGIServiceUtil()
        discard

proc newOSGIServiceUtil*(): OSGIServiceUtil =
    result = jnewNamed(OSGIServiceUtil(), "org.allbinary.osgi.service.OSGIServiceUtil")
    initOSGIServiceUtil(result)

method getServicesObjectVector*(this: OSGIServiceUtil, bundleContext: BundleContext, serviceReferences: JArray[ServiceReference]): BasicArrayList {.base, discardable.} =
        let vector: BasicArrayList = newBasicArrayListD()
        if (not jIsNil(serviceReferences)):
            let size: int32 = serviceReferences.length
            this.logUtil.putF(jstr("Service References: ") & jstr(size), this, "getServicesObjectVector")
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var serviceReference: ServiceReference = serviceReferences[index]
                    if (not jIsNil(serviceReference)):
                        let osgiServiceInterface: OSGIServiceInterface = OSGIServiceInterface(JObject(bundleContext.getService(serviceReference)))
                        if (jIsNil(osgiServiceInterface)):
                            raise newJException("Exception", "No Service For Reference")
                        vector.add(osgiServiceInterface)
        return vector

when defined(jStaticCheck):
    proc jStaticCheckOSGIServiceUtil() {.used.} =
        discard OSGIServiceUtil.getInstance()
        discard OSGIServiceUtil.instance


when defined(jClinits):
    proc jclinitOSGIServiceUtil*() =
        discard OSGIServiceUtil.instance


