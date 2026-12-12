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
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/osgi/OSGIServiceVisitorInterface as OSGIServiceVisitorInterfaceModule
export OSGIServiceVisitorInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/osgi/service/OSGIServiceUtil as OSGIServiceUtilModule
export OSGIServiceUtilModule

type
    InputAutomationServiceConsumer* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        osgiServiceUtil*: OSGIServiceUtil
        registryName*: string
        bundleContext*: BundleContext
        osgiServiceVisitorInterface*: OSGIServiceVisitorInterface

proc newInputAutomationServiceConsumer*(registryName: string, bundleContext: BundleContext, osgiServiceVisitorInterface: OSGIServiceVisitorInterface): InputAutomationServiceConsumer
proc initInputAutomationServiceConsumer*(this: InputAutomationServiceConsumer, registryName: string, bundleContext: BundleContext, osgiServiceVisitorInterface: OSGIServiceVisitorInterface)
method process*(this: InputAutomationServiceConsumer) {.base.}
method getServiceReferences*(this: InputAutomationServiceConsumer): JArray[ServiceReference] {.base, discardable.}
method getBundleContext*(this: InputAutomationServiceConsumer): BundleContext {.base, discardable.}
method setBundleContext*(this: InputAutomationServiceConsumer, aBundleContext: BundleContext) {.base.}
method getRegistryName*(this: InputAutomationServiceConsumer): string {.base, discardable.}
method setRegistryName*(this: InputAutomationServiceConsumer, registryName: string) {.base.}
method getOsgiServiceVisitorInterface*(this: InputAutomationServiceConsumer): OSGIServiceVisitorInterface {.base, discardable.}
method setOsgiServiceVisitorInterface*(this: InputAutomationServiceConsumer, osgiServiceVisitorInterface: OSGIServiceVisitorInterface) {.base.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/osgi/OSGIServiceInterface as OSGIServiceInterfaceModule
export OSGIServiceInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationServiceConsumer(this: InputAutomationServiceConsumer) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.osgiServiceUtil = OSGIServiceUtil.getInstance()
    this.registryName = ""
    
    
    discard

proc initInputAutomationServiceConsumer*(this: InputAutomationServiceConsumer, registryName: string, bundleContext: BundleContext, osgiServiceVisitorInterface: OSGIServiceVisitorInterface) =
        this.initFieldsInputAutomationServiceConsumer()
        this.setRegistryName(registryName)
        this.setBundleContext(bundleContext)
        this.setOsgiServiceVisitorInterface(osgiServiceVisitorInterface)

proc newInputAutomationServiceConsumer*(registryName: string, bundleContext: BundleContext, osgiServiceVisitorInterface: OSGIServiceVisitorInterface): InputAutomationServiceConsumer =
    result = jnewNamed(InputAutomationServiceConsumer(), "org.allbinary.osgi.service.InputAutomationServiceConsumer")
    initInputAutomationServiceConsumer(result, registryName, bundleContext, osgiServiceVisitorInterface)

method process*(this: InputAutomationServiceConsumer) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
        let vector: BasicArrayList = this.osgiServiceUtil.getServicesObjectVector(this.getBundleContext(), this.getServiceReferences())
        this.logUtil.putF(jstr(jstr("Processing ") & jstr(vector.size())) & jstr(" Services"), this, this.commonStrings.PROCESS)
        let size: int32 = vector.size()
        var osgiServiceInterface: OSGIServiceInterface = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                osgiServiceInterface = OSGIServiceInterface(JObject(vector.get(index)))
                if (not this.getOsgiServiceVisitorInterface().visit(osgiServiceInterface)):
                    raise newJException("Exception", jstr("Unable to process service: ") & jstr(osgiServiceInterface))

method getServiceReferences*(this: InputAutomationServiceConsumer): JArray[ServiceReference] {.base, discardable.} =
        return this.getBundleContext().getServiceReferences(this.getRegistryName(), nil)

method getBundleContext*(this: InputAutomationServiceConsumer): BundleContext {.base, discardable.} =
        return this.bundleContext

method setBundleContext*(this: InputAutomationServiceConsumer, aBundleContext: BundleContext) {.base.} =
        this.bundleContext = aBundleContext

method getRegistryName*(this: InputAutomationServiceConsumer): string {.base, discardable.} =
        return this.registryName

method setRegistryName*(this: InputAutomationServiceConsumer, registryName: string) {.base.} =
        this.registryName = registryName

method getOsgiServiceVisitorInterface*(this: InputAutomationServiceConsumer): OSGIServiceVisitorInterface {.base, discardable.} =
        return this.osgiServiceVisitorInterface

method setOsgiServiceVisitorInterface*(this: InputAutomationServiceConsumer, osgiServiceVisitorInterface: OSGIServiceVisitorInterface) {.base.} =
        this.osgiServiceVisitorInterface = osgiServiceVisitorInterface

