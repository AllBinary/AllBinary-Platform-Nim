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
import org/osgi/framework/BundleActivator as BundleActivatorModule
export BundleActivatorModule
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/osgi/framework/ServiceFactory as ServiceFactoryModule
export ServiceFactoryModule
import bundle/input/automation/module/configuration/InputAutomationConfigurationModuleChangeListener as InputAutomationConfigurationModuleChangeListenerModule
export InputAutomationConfigurationModuleChangeListenerModule
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    InputAutomationModuleBundleActivator* = ref object of BundleActivator
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        inputAutomationModuleInterface*: JArray[InputAutomationModuleFactoryInterface]
        serviceFactory*: ServiceFactory

proc newInputAutomationModuleBundleActivator*(): InputAutomationModuleBundleActivator
proc initInputAutomationModuleBundleActivator*(this: InputAutomationModuleBundleActivator)
method init*(this: InputAutomationModuleBundleActivator) {.base.}
method getInputAutomationConfigurationModuleChangeListener*(this: InputAutomationModuleBundleActivator, context: BundleContext): InputAutomationConfigurationModuleChangeListener {.base, discardable.}
method addModules*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.}
method registerAsService*(this: InputAutomationModuleBundleActivator, bundleContext: BundleContext) {.base.}
method removeModules*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.}
method start*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.}
method stop*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.}
method getInputAutomationModuleInterface*(this: InputAutomationModuleBundleActivator): JArray[InputAutomationModuleFactoryInterface] {.base, discardable.}
method setInputAutomationModuleInterface*(this: InputAutomationModuleBundleActivator, inputAutomationModuleInterface: JArray[InputAutomationModuleFactoryInterface]) {.base.}
method getServiceFactory*(this: InputAutomationModuleBundleActivator): JObject {.base, discardable.}
method setServiceFactory*(this: InputAutomationModuleBundleActivator, serviceObject: ServiceFactory) {.base.}

import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule
import bundle/input/automation/module/InputAutomationModuleServiceInterface as InputAutomationModuleServiceInterfaceModule
export InputAutomationModuleServiceInterfaceModule
import org/allbinary/input/automation/configuration/InputAutomationConfigurationModuleChangeEvent as InputAutomationConfigurationModuleChangeEventModule
export InputAutomationConfigurationModuleChangeEventModule
import org/allbinary/input/automation/configuration/InputAutomationConfigurationUtil as InputAutomationConfigurationUtilModule
export InputAutomationConfigurationUtilModule
import org/allbinary/osgi/OSGIActivatorUtil as OSGIActivatorUtilModule
export OSGIActivatorUtilModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationModuleBundleActivator(this: InputAutomationModuleBundleActivator) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initInputAutomationModuleBundleActivator*(this: InputAutomationModuleBundleActivator) =
        this.initFieldsInputAutomationModuleBundleActivator()
        this.init()

proc newInputAutomationModuleBundleActivator*(): InputAutomationModuleBundleActivator =
    result = jnewNamed(InputAutomationModuleBundleActivator(), "org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator")
    initInputAutomationModuleBundleActivator(result)

method init*(this: InputAutomationModuleBundleActivator) {.base.} =
        raise newJException("RuntimeException", "")

method getInputAutomationConfigurationModuleChangeListener*(this: InputAutomationModuleBundleActivator, context: BundleContext): InputAutomationConfigurationModuleChangeListener {.base, discardable.} =
        var serviceReference: ServiceReference = context.getServiceReference("InputAutomationConfigurationModuleChangeListener".getName())
        if (not jIsNil(serviceReference)):
            var inputAutomationConfigurationModuleChangeListener: InputAutomationConfigurationModuleChangeListener = InputAutomationConfigurationModuleChangeListener(JObject(context.getService(serviceReference)))
            if (jIsNil(inputAutomationConfigurationModuleChangeListener)):
                raise newJException("Exception", "No Service For ServiceReference")
            return inputAutomationConfigurationModuleChangeListener
        else:
            this.logUtil.putF(jstr("No ServiceReference: ") & jstr("InputAutomationConfigurationModuleChangeListener".getName()), this, "addModules")
            return nil

method addModules*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "addModules")
            var inputAutomationConfigurationModuleChangeListener: InputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener(context)
            if (not jIsNil(inputAutomationConfigurationModuleChangeListener)):
                block:
                    var index: int32 = 0
                    while index < this.getInputAutomationModuleInterface().length:
                        defer: index = index +% 1
                        var inputAutomationConfigurationModuleChangeEvent: InputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent(this.getInputAutomationModuleInterface()[index])
                        inputAutomationConfigurationModuleChangeListener.onAdd(inputAutomationConfigurationModuleChangeEvent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "addModules")

method registerAsService*(this: InputAutomationModuleBundleActivator, bundleContext: BundleContext) {.base.} =
        OSGIActivatorUtil.registerAsService(bundleContext, this.getServiceFactory(), "InputAutomationModuleServiceInterface".getName())

method removeModules*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "removeModules")
            var inputAutomationConfigurationModuleChangeListener: InputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener(context)
            if (not jIsNil(inputAutomationConfigurationModuleChangeListener)):
                block:
                    var index: int32 = 0
                    while index < this.getInputAutomationModuleInterface().length:
                        defer: index = index +% 1
                        var inputAutomationConfigurationModuleChangeEvent: InputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent(this.getInputAutomationModuleInterface()[index])
                        inputAutomationConfigurationModuleChangeListener.onRemove(inputAutomationConfigurationModuleChangeEvent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "removeModules")

method start*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START)
        this.addModules(context)
        this.registerAsService(context)

method stop*(this: InputAutomationModuleBundleActivator, context: BundleContext) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, "stop")
        this.removeModules(context)

method getInputAutomationModuleInterface*(this: InputAutomationModuleBundleActivator): JArray[InputAutomationModuleFactoryInterface] {.base, discardable.} =
        return this.inputAutomationModuleInterface

method setInputAutomationModuleInterface*(this: InputAutomationModuleBundleActivator, inputAutomationModuleInterface: JArray[InputAutomationModuleFactoryInterface]) {.base.} =
        this.inputAutomationModuleInterface = inputAutomationModuleInterface

method getServiceFactory*(this: InputAutomationModuleBundleActivator): JObject {.base, discardable.} =
        return this.serviceFactory

method setServiceFactory*(this: InputAutomationModuleBundleActivator, serviceObject: ServiceFactory) {.base.} =
        this.serviceFactory = serviceObject

