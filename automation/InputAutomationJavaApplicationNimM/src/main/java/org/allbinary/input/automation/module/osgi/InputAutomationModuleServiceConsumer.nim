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
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/allbinary/osgi/service/InputAutomationServiceConsumer as InputAutomationServiceConsumerModule
export InputAutomationServiceConsumerModule

type
    InputAutomationModuleServiceConsumer* = ref object of InputAutomationServiceConsumer

proc newInputAutomationModuleServiceConsumer*(bundleContext: BundleContext): InputAutomationModuleServiceConsumer
proc initInputAutomationModuleServiceConsumer*(this: InputAutomationModuleServiceConsumer, bundleContext: BundleContext)

import bundle/input/automation/module/InputAutomationModuleServiceInterface as InputAutomationModuleServiceInterfaceModule
export InputAutomationModuleServiceInterfaceModule
import org/allbinary/input/automation/module/osgi/InputAutomationModuleOSGIServiceVisitor as InputAutomationModuleOSGIServiceVisitorModule
export InputAutomationModuleOSGIServiceVisitorModule


proc initInputAutomationModuleServiceConsumer*(this: InputAutomationModuleServiceConsumer, bundleContext: BundleContext) =
        initInputAutomationServiceConsumer(this, "InputAutomationModuleServiceInterface".getName(), bundleContext, newInputAutomationModuleOSGIServiceVisitor())

proc newInputAutomationModuleServiceConsumer*(bundleContext: BundleContext): InputAutomationModuleServiceConsumer =
    result = jnewNamed(InputAutomationModuleServiceConsumer(), "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer")
    initInputAutomationModuleServiceConsumer(result, bundleContext)

when declared(newInputAutomationModuleServiceConsumerHook1):
    newInputAutomationModuleServiceConsumerHook1 = proc (bundleContext: BundleContext): InputAutomationServiceConsumer = newInputAutomationModuleServiceConsumer(bundleContext)

