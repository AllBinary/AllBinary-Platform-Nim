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
# package org.allbinary.input.automation.module.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/Bundle as BundleModule
export BundleModule
import org/osgi/framework/ServiceFactory as ServiceFactoryModule
export ServiceFactoryModule
import org/osgi/framework/ServiceRegistration as ServiceRegistrationModule
export ServiceRegistrationModule
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    InputAutomationModuleServiceFactory* = ref object of ServiceFactory
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        inputAutomationModuleInterfaceArray*: JArray[InputAutomationModuleFactoryInterface]

proc newInputAutomationModuleServiceFactory*(): InputAutomationModuleServiceFactory
proc initInputAutomationModuleServiceFactory*(this: InputAutomationModuleServiceFactory)
method getService*(this: InputAutomationModuleServiceFactory, bundle: Bundle, registration: ServiceRegistration): JObject {.base, discardable.}
method ungetService*(this: InputAutomationModuleServiceFactory, bundle: Bundle, registration: ServiceRegistration, service: JObject) {.base.}
method getInputAutomationModuleInterfaceArray*(this: InputAutomationModuleServiceFactory): JArray[InputAutomationModuleFactoryInterface] {.base, discardable.}
method setInputAutomationModuleInterfaceArray*(this: InputAutomationModuleServiceFactory, inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface]) {.base.}

import bundle/input/automation/module/InputAutomationModuleService as InputAutomationModuleServiceModule
export InputAutomationModuleServiceModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationModuleServiceFactory(this: InputAutomationModuleServiceFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initInputAutomationModuleServiceFactory*(this: InputAutomationModuleServiceFactory) =
        this.initFieldsInputAutomationModuleServiceFactory()
        discard

proc newInputAutomationModuleServiceFactory*(): InputAutomationModuleServiceFactory =
    result = jnewNamed(InputAutomationModuleServiceFactory(), "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory")
    initInputAutomationModuleServiceFactory(result)

method getService*(this: InputAutomationModuleServiceFactory, bundle: Bundle, registration: ServiceRegistration): JObject {.base, discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "getService")
        return newInputAutomationModuleService(this.getInputAutomationModuleInterfaceArray())

method ungetService*(this: InputAutomationModuleServiceFactory, bundle: Bundle, registration: ServiceRegistration, service: JObject) {.base.} =
        discard

method getInputAutomationModuleInterfaceArray*(this: InputAutomationModuleServiceFactory): JArray[InputAutomationModuleFactoryInterface] {.base, discardable.} =
        return this.inputAutomationModuleInterfaceArray

method setInputAutomationModuleInterfaceArray*(this: InputAutomationModuleServiceFactory, inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface]) {.base.} =
        this.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray

