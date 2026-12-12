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
# package org.allbinary.input.automation.robot.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/BundleActivator as BundleActivatorModule
export BundleActivatorModule
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/osgi/framework/ServiceFactory as ServiceFactoryModule
export ServiceFactoryModule
import bundle/input/automation/robot/InputAutomationRobotChangeListener as InputAutomationRobotChangeListenerModule
export InputAutomationRobotChangeListenerModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    InputAutomationRobotBundleActivator* = ref object of BundleActivator
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        inputRobotInterface*: JArray[InputRobotInterface]
        serviceFactory*: ServiceFactory

proc newInputAutomationRobotBundleActivator*(): InputAutomationRobotBundleActivator
proc initInputAutomationRobotBundleActivator*(this: InputAutomationRobotBundleActivator)
method init*(this: InputAutomationRobotBundleActivator) {.base.}
method registerAsService*(this: InputAutomationRobotBundleActivator, bundleContext: BundleContext) {.base.}
method getInputAutomationRobotChangeListener*(this: InputAutomationRobotBundleActivator, context: BundleContext): InputAutomationRobotChangeListener {.base, discardable.}
method addRobots*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.}
method removeRobots*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.}
method start*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.}
method stop*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.}
method getServiceFactory*(this: InputAutomationRobotBundleActivator): JObject {.base, discardable.}
method setServiceFactory*(this: InputAutomationRobotBundleActivator, serviceObject: ServiceFactory) {.base.}
method getInputRobotInterface*(this: InputAutomationRobotBundleActivator): JArray[InputRobotInterface] {.base, discardable.}
method setInputRobotInterface*(this: InputAutomationRobotBundleActivator, inputRobotInterface: JArray[InputRobotInterface]) {.base.}

import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule
import bundle/input/automation/robot/InputAutomationRobotServiceInterface as InputAutomationRobotServiceInterfaceModule
export InputAutomationRobotServiceInterfaceModule
import org/allbinary/osgi/OSGIActivatorUtil as OSGIActivatorUtilModule
export OSGIActivatorUtilModule
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotUtil as InputAutomationRobotUtilModule
export InputAutomationRobotUtilModule
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotChangeEvent as InputAutomationRobotChangeEventModule
export InputAutomationRobotChangeEventModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationRobotBundleActivator(this: InputAutomationRobotBundleActivator) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initInputAutomationRobotBundleActivator*(this: InputAutomationRobotBundleActivator) =
        this.initFieldsInputAutomationRobotBundleActivator()
        this.init()

proc newInputAutomationRobotBundleActivator*(): InputAutomationRobotBundleActivator =
    result = jnewNamed(InputAutomationRobotBundleActivator(), "org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator")
    initInputAutomationRobotBundleActivator(result)

method init*(this: InputAutomationRobotBundleActivator) {.base.} =
        raise newJException("RuntimeException", "")

method registerAsService*(this: InputAutomationRobotBundleActivator, bundleContext: BundleContext) {.base.} =
        OSGIActivatorUtil.registerAsService(bundleContext, this.getServiceFactory(), "InputAutomationRobotServiceInterface".getName())

method getInputAutomationRobotChangeListener*(this: InputAutomationRobotBundleActivator, context: BundleContext): InputAutomationRobotChangeListener {.base, discardable.} =
        var serviceReference: ServiceReference = context.getServiceReference("InputAutomationRobotChangeListener".getName())
        if (not jIsNil(serviceReference)):
            var inputAutomationRobotChangeListener: InputAutomationRobotChangeListener = InputAutomationRobotChangeListener(JObject(context.getService(serviceReference)))
            if (jIsNil(inputAutomationRobotChangeListener)):
                raise newJException("Exception", "No Service For ServiceReference")
            return inputAutomationRobotChangeListener
        else:
            this.logUtil.putF(jstr("No ServiceReference: ") & jstr("InputAutomationRobotChangeListener".getName()), this, "getInputAutomationRobotChangeListener")
            return nil

method addRobots*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "addRobots")
            var inputAutomationRobotChangeListener: InputAutomationRobotChangeListener = this.getInputAutomationRobotChangeListener(context)
            if (not jIsNil(inputAutomationRobotChangeListener)):
                block:
                    var index: int32 = 0
                    while index < this.getInputRobotInterface().length:
                        defer: index = index +% 1
                        var inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent(this.getInputRobotInterface()[index])
                        inputAutomationRobotChangeListener.onAdd(inputAutomationRobotChangeEvent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "addModules")

method removeRobots*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "removeRobots")
            var inputAutomationRobotChangeListener: InputAutomationRobotChangeListener = this.getInputAutomationRobotChangeListener(context)
            if (not jIsNil(inputAutomationRobotChangeListener)):
                block:
                    var index: int32 = 0
                    while index < this.getInputRobotInterface().length:
                        defer: index = index +% 1
                        var inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent(this.getInputRobotInterface()[index])
                        inputAutomationRobotChangeListener.onRemove(inputAutomationRobotChangeEvent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "removeRobots")

method start*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START)
        this.addRobots(context)
        this.registerAsService(context)

method stop*(this: InputAutomationRobotBundleActivator, context: BundleContext) {.base.} =
        this.logUtil.putF("Stop", this, this.commonStrings.START)
        this.removeRobots(context)

method getServiceFactory*(this: InputAutomationRobotBundleActivator): JObject {.base, discardable.} =
        return this.serviceFactory

method setServiceFactory*(this: InputAutomationRobotBundleActivator, serviceObject: ServiceFactory) {.base.} =
        this.serviceFactory = serviceObject

method getInputRobotInterface*(this: InputAutomationRobotBundleActivator): JArray[InputRobotInterface] {.base, discardable.} =
        return this.inputRobotInterface

method setInputRobotInterface*(this: InputAutomationRobotBundleActivator, inputRobotInterface: JArray[InputRobotInterface]) {.base.} =
        this.inputRobotInterface = inputRobotInterface

