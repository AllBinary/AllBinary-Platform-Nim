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
# package bundle.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/osgi/InputAutomationModuleBundleActivator as InputAutomationModuleBundleActivatorModule
export InputAutomationModuleBundleActivatorModule

type
    InputAutomationGenericModuleBundleActivator* = ref object of InputAutomationModuleBundleActivator

proc newInputAutomationGenericModuleBundleActivator*(): InputAutomationGenericModuleBundleActivator
proc initInputAutomationGenericModuleBundleActivator*(this: InputAutomationGenericModuleBundleActivator)
method init*(this: InputAutomationGenericModuleBundleActivator)

import org/allbinary/input/automation/module/generic/InputAutomationGenericModuleServiceFactory as InputAutomationGenericModuleServiceFactoryModule
export InputAutomationGenericModuleServiceFactoryModule


proc initInputAutomationGenericModuleBundleActivator*(this: InputAutomationGenericModuleBundleActivator) =
        initInputAutomationModuleBundleActivator(this)
        discard
        discard

proc newInputAutomationGenericModuleBundleActivator*(): InputAutomationGenericModuleBundleActivator =
    result = jnewNamed(InputAutomationGenericModuleBundleActivator(), "bundle.input.automation.module.generic.InputAutomationGenericModuleBundleActivator")
    initInputAutomationGenericModuleBundleActivator(result)

method init*(this: InputAutomationGenericModuleBundleActivator) =
        var inputAutomationGenericModuleServiceFactory: InputAutomationGenericModuleServiceFactory = InputAutomationGenericModuleServiceFactory.getInstance()
        this.setInputAutomationModuleInterface(inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray())
        this.setServiceFactory(inputAutomationGenericModuleServiceFactory)

when declared(newInputAutomationGenericModuleBundleActivatorHook0):
    newInputAutomationGenericModuleBundleActivatorHook0 = proc (): InputAutomationModuleBundleActivator = newInputAutomationGenericModuleBundleActivator()

