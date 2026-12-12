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
# package org.allbinary.input.automation.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/Bundle as BundleModule
export BundleModule
import org/osgi/framework/ServiceFactory as ServiceFactoryModule
export ServiceFactoryModule
import org/osgi/framework/ServiceRegistration as ServiceRegistrationModule
export ServiceRegistrationModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    InputAutomationServiceFactory* = ref object of ServiceFactory
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newInputAutomationServiceFactory*(): InputAutomationServiceFactory
proc initInputAutomationServiceFactory*(this: InputAutomationServiceFactory)
proc getInstance*(t: typedesc[InputAutomationServiceFactory]): InputAutomationServiceFactory {.discardable.}
method getService*(this: InputAutomationServiceFactory, bundle: Bundle, registration: ServiceRegistration): JObject {.base, discardable.}
method ungetService*(this: InputAutomationServiceFactory, bundle: Bundle, registration: ServiceRegistration, service: JObject) {.base.}

import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule

var InputAutomationServiceFactory_inputAutomationServiceFactoryValue: InputAutomationServiceFactory
var InputAutomationServiceFactory_inputAutomationServiceFactorySet = false
var InputAutomationServiceFactory_inputAutomationServiceFactoryFailed = false
proc inputAutomationServiceFactory*(t: typedesc[InputAutomationServiceFactory]): InputAutomationServiceFactory =
    if not InputAutomationServiceFactory_inputAutomationServiceFactorySet:
        InputAutomationServiceFactory_inputAutomationServiceFactorySet = true
        try:
            InputAutomationServiceFactory_inputAutomationServiceFactoryValue = newInputAutomationServiceFactory()
        except JException:
            InputAutomationServiceFactory_inputAutomationServiceFactoryFailed = true
            raise
    elif InputAutomationServiceFactory_inputAutomationServiceFactoryFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationServiceFactory")
    InputAutomationServiceFactory_inputAutomationServiceFactoryValue


# Java field initializers run after the base initializer
proc initFieldsInputAutomationServiceFactory(this: InputAutomationServiceFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initInputAutomationServiceFactory*(this: InputAutomationServiceFactory) =
        this.initFieldsInputAutomationServiceFactory()
        discard

proc newInputAutomationServiceFactory*(): InputAutomationServiceFactory =
    result = jnewNamed(InputAutomationServiceFactory(), "org.allbinary.input.automation.osgi.InputAutomationServiceFactory")
    initInputAutomationServiceFactory(result)

proc getInstance*(t: typedesc[InputAutomationServiceFactory]): InputAutomationServiceFactory {.discardable.} =
        return InputAutomationServiceFactory.inputAutomationServiceFactory

method getService*(this: InputAutomationServiceFactory, bundle: Bundle, registration: ServiceRegistration): JObject {.base, discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "getService")
        return InputAutomationJFrame.getInstance()

method ungetService*(this: InputAutomationServiceFactory, bundle: Bundle, registration: ServiceRegistration, service: JObject) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationServiceFactory() {.used.} =
        discard InputAutomationServiceFactory.getInstance()
        discard InputAutomationServiceFactory.inputAutomationServiceFactory


when defined(jClinits):
    proc jclinitInputAutomationServiceFactory*() =
        discard InputAutomationServiceFactory.inputAutomationServiceFactory


