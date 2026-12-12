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
# package org.allbinary.logic.system.security.licensing

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/security/licensing/TestClientInformation as TestClientInformationModule
export TestClientInformationModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    ServiceClientInformationInterfaceFactory* = ref object of JObject

proc newServiceClientInformationInterfaceFactory*(): ServiceClientInformationInterfaceFactory
proc getInstance*(t: typedesc[ServiceClientInformationInterfaceFactory]): AbeClientInformationInterface {.discardable.}


var ServiceClientInformationInterfaceFactory_instanceValue: TestClientInformation
var ServiceClientInformationInterfaceFactory_instanceSet = false
var ServiceClientInformationInterfaceFactory_instanceFailed = false
proc instance*(t: typedesc[ServiceClientInformationInterfaceFactory]): TestClientInformation =
    if not ServiceClientInformationInterfaceFactory_instanceSet:
        ServiceClientInformationInterfaceFactory_instanceSet = true
        try:
            ServiceClientInformationInterfaceFactory_instanceValue = newTestClientInformation()
        except JException:
            ServiceClientInformationInterfaceFactory_instanceFailed = true
            raise
    elif ServiceClientInformationInterfaceFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ServiceClientInformationInterfaceFactory")
    ServiceClientInformationInterfaceFactory_instanceValue


proc initServiceClientInformationInterfaceFactory*(this: ServiceClientInformationInterfaceFactory) =
    discard

proc newServiceClientInformationInterfaceFactory*(): ServiceClientInformationInterfaceFactory =
    result = jnewNamed(ServiceClientInformationInterfaceFactory(), "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory")
    initServiceClientInformationInterfaceFactory(result)

proc getInstance*(t: typedesc[ServiceClientInformationInterfaceFactory]): AbeClientInformationInterface {.discardable.} =
        return ServiceClientInformationInterfaceFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckServiceClientInformationInterfaceFactory() {.used.} =
        discard ServiceClientInformationInterfaceFactory.getInstance()
        discard ServiceClientInformationInterfaceFactory.instance


when defined(jClinits):
    proc jclinitServiceClientInformationInterfaceFactory*() =
        discard ServiceClientInformationInterfaceFactory.instance


