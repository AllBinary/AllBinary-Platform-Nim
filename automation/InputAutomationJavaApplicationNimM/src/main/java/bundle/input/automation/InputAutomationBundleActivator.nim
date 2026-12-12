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
# package bundle.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import org/osgi/framework/BundleActivator as BundleActivatorModule
export BundleActivatorModule
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import bundle/input/automation/InputAutomationBundleActivatorListenerInterface as InputAutomationBundleActivatorListenerInterfaceModule
export InputAutomationBundleActivatorListenerInterfaceModule

type
    InputAutomationBundleActivator* = ref object of BundleActivator
        logUtil*: LogUtil
        commonStrings*: CommonStrings

converter jAsInputAutomationBundleActivatorListenerInterface*(value: InputAutomationBundleActivator): InputAutomationBundleActivatorListenerInterface = cast[InputAutomationBundleActivatorListenerInterface](value)
proc newInputAutomationBundleActivator*(): InputAutomationBundleActivator
proc getBundleContext*(t: typedesc[InputAutomationBundleActivator]): BundleContext {.discardable.}
method start*(this: InputAutomationBundleActivator, bundleContext: BundleContext) {.base.}
method registerAsService*(this: InputAutomationBundleActivator) {.base.}
method useServices*(this: InputAutomationBundleActivator) {.base.}
method stop*(this: InputAutomationBundleActivator, context: BundleContext) {.base.}

import bundle/input/automation/module/configuration/InputAutomationConfigurationModuleChangeListener as InputAutomationConfigurationModuleChangeListenerModule
export InputAutomationConfigurationModuleChangeListenerModule
import bundle/input/automation/robot/InputAutomationRobotChangeListener as InputAutomationRobotChangeListenerModule
export InputAutomationRobotChangeListenerModule
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule
import org/allbinary/input/automation/module/osgi/InputAutomationModuleServiceConsumer as InputAutomationModuleServiceConsumerModule
export InputAutomationModuleServiceConsumerModule
import org/allbinary/input/automation/module/osgi/InputAutomationNewBundleRunnable as InputAutomationNewBundleRunnableModule
export InputAutomationNewBundleRunnableModule
import org/allbinary/input/automation/osgi/InputAutomationServiceFactory as InputAutomationServiceFactoryModule
export InputAutomationServiceFactoryModule
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotServiceConsumer as InputAutomationRobotServiceConsumerModule
export InputAutomationRobotServiceConsumerModule
import org/allbinary/osgi/OSGIActivatorUtil as OSGIActivatorUtilModule
export OSGIActivatorUtilModule

var InputAutomationBundleActivator_moduleManagementThreadValue: JThread
var InputAutomationBundleActivator_moduleManagementThreadSet = false
var InputAutomationBundleActivator_moduleManagementThreadFailed = false
proc moduleManagementThread*(t: typedesc[InputAutomationBundleActivator]): JThread =
    if not InputAutomationBundleActivator_moduleManagementThreadSet:
        InputAutomationBundleActivator_moduleManagementThreadSet = true
        try:
            InputAutomationBundleActivator_moduleManagementThreadValue = nil
        except JException:
            InputAutomationBundleActivator_moduleManagementThreadFailed = true
            raise
    elif InputAutomationBundleActivator_moduleManagementThreadFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationBundleActivator")
    InputAutomationBundleActivator_moduleManagementThreadValue
proc `moduleManagementThread=`*(t: typedesc[InputAutomationBundleActivator], value: JThread) =
    InputAutomationBundleActivator_moduleManagementThreadSet = true
    InputAutomationBundleActivator_moduleManagementThreadValue = value

var InputAutomationBundleActivator_bundleContextValue: BundleContext
var InputAutomationBundleActivator_bundleContextSet = false
var InputAutomationBundleActivator_bundleContextFailed = false
proc bundleContext*(t: typedesc[InputAutomationBundleActivator]): BundleContext =
    if not InputAutomationBundleActivator_bundleContextSet:
        InputAutomationBundleActivator_bundleContextSet = true
        try:
            InputAutomationBundleActivator_bundleContextValue = nil
        except JException:
            InputAutomationBundleActivator_bundleContextFailed = true
            raise
    elif InputAutomationBundleActivator_bundleContextFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationBundleActivator")
    InputAutomationBundleActivator_bundleContextValue
proc `bundleContext=`*(t: typedesc[InputAutomationBundleActivator], value: BundleContext) =
    InputAutomationBundleActivator_bundleContextSet = true
    InputAutomationBundleActivator_bundleContextValue = value


# Java field initializers run after the base initializer
proc initFieldsInputAutomationBundleActivator(this: InputAutomationBundleActivator) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initInputAutomationBundleActivator*(this: InputAutomationBundleActivator) =
    this.initFieldsInputAutomationBundleActivator()

proc newInputAutomationBundleActivator*(): InputAutomationBundleActivator =
    result = jnewNamed(InputAutomationBundleActivator(), "bundle.input.automation.InputAutomationBundleActivator")
    initInputAutomationBundleActivator(result)

proc getBundleContext*(t: typedesc[InputAutomationBundleActivator]): BundleContext {.discardable.} =
        return InputAutomationBundleActivator.bundleContext

method start*(this: InputAutomationBundleActivator, bundleContext: BundleContext) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START)
            InputAutomationBundleActivator.bundleContext = bundleContext
            InputAutomationBundleActivator.moduleManagementThread = newJThread(newInputAutomationNewBundleRunnable(this))
            InputAutomationBundleActivator.moduleManagementThread.start()
            InputAutomationJFrame.create(this)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START, e)
            raise e

method registerAsService*(this: InputAutomationBundleActivator) {.base.} =
        OSGIActivatorUtil.registerAsService(this.getBundleContext(), InputAutomationServiceFactory.getInstance(), "InputAutomationConfigurationModuleChangeListener".getName())
        OSGIActivatorUtil.registerAsService(this.getBundleContext(), InputAutomationServiceFactory.getInstance(), "InputAutomationRobotChangeListener".getName())

method useServices*(this: InputAutomationBundleActivator) {.base.} =
        newInputAutomationRobotServiceConsumer(this.getBundleContext()).process()
        newInputAutomationModuleServiceConsumer(this.getBundleContext()).process()

method stop*(this: InputAutomationBundleActivator, context: BundleContext) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, "stop")
        if (not jIsNil(InputAutomationJFrame.getInstance())):
            InputAutomationJFrame.destroy()
            discard
        else:
            this.logUtil.putF("Nothing to stop", this, "stop")

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationBundleActivator() {.used.} =
        discard InputAutomationBundleActivator.getBundleContext()
        discard InputAutomationBundleActivator.moduleManagementThread
        discard InputAutomationBundleActivator.bundleContext


when defined(jClinits):
    proc jclinitInputAutomationBundleActivator*() =
        discard InputAutomationBundleActivator.moduleManagementThread
        discard InputAutomationBundleActivator.bundleContext


