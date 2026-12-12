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
# package org.allbinary.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/osgi/InputAutomationModuleServiceFactory as InputAutomationModuleServiceFactoryModule
export InputAutomationModuleServiceFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    InputAutomationGenericModuleServiceFactory* = ref object of InputAutomationModuleServiceFactory
        logUtilOfInputAutomationGenericModuleServiceFactory*: LogUtil

proc newInputAutomationGenericModuleServiceFactory*(): InputAutomationGenericModuleServiceFactory
proc initInputAutomationGenericModuleServiceFactory*(this: InputAutomationGenericModuleServiceFactory)
proc getInstance*(t: typedesc[InputAutomationGenericModuleServiceFactory]): InputAutomationGenericModuleServiceFactory {.discardable.}

import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import org/allbinary/input/automation/module/generic/GenericModuleFactory as GenericModuleFactoryModule
export GenericModuleFactoryModule

var InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactoryValue: InputAutomationGenericModuleServiceFactory
var InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactorySet = false
var InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactoryFailed = false
proc inputAutomationGenericModuleServiceFactory*(t: typedesc[InputAutomationGenericModuleServiceFactory]): InputAutomationGenericModuleServiceFactory =
    if not InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactorySet:
        InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactorySet = true
        try:
            InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactoryValue = newInputAutomationGenericModuleServiceFactory()
        except JException:
            InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactoryFailed = true
            raise
    elif InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactoryFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationGenericModuleServiceFactory")
    InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactoryValue
proc `inputAutomationGenericModuleServiceFactory=`*(t: typedesc[InputAutomationGenericModuleServiceFactory], value: InputAutomationGenericModuleServiceFactory) =
    InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactorySet = true
    InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactoryValue = value


# Java field initializers run after the base initializer
proc initFieldsInputAutomationGenericModuleServiceFactory(this: InputAutomationGenericModuleServiceFactory) =
    this.logUtilOfInputAutomationGenericModuleServiceFactory = LogUtil.getInstance()
    discard

proc initInputAutomationGenericModuleServiceFactory*(this: InputAutomationGenericModuleServiceFactory) =
        initInputAutomationModuleServiceFactory(this)
        this.initFieldsInputAutomationGenericModuleServiceFactory()
        try:
            var inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface] = newJArray[InputAutomationModuleFactoryInterface](1, default(InputAutomationModuleFactoryInterface))
            inputAutomationModuleInterfaceArray[0] = newGenericModuleFactory()
            this.setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfInputAutomationGenericModuleServiceFactory.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)

proc newInputAutomationGenericModuleServiceFactory*(): InputAutomationGenericModuleServiceFactory =
    result = jnewNamed(InputAutomationGenericModuleServiceFactory(), "org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory")
    initInputAutomationGenericModuleServiceFactory(result)

proc getInstance*(t: typedesc[InputAutomationGenericModuleServiceFactory]): InputAutomationGenericModuleServiceFactory {.discardable.} =
        return InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationGenericModuleServiceFactory() {.used.} =
        discard InputAutomationGenericModuleServiceFactory.getInstance()
        discard InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory


when defined(jClinits):
    proc jclinitInputAutomationGenericModuleServiceFactory*() =
        discard InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory


when declared(newInputAutomationGenericModuleServiceFactoryHook0):
    newInputAutomationGenericModuleServiceFactoryHook0 = proc (): InputAutomationModuleServiceFactory = newInputAutomationGenericModuleServiceFactory()

