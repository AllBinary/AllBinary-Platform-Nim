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
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/allbinary/osgi/service/InputAutomationServiceConsumer as InputAutomationServiceConsumerModule
export InputAutomationServiceConsumerModule

type
    InputAutomationRobotServiceConsumer* = ref object of InputAutomationServiceConsumer

proc newInputAutomationRobotServiceConsumer*(bundleContext: BundleContext): InputAutomationRobotServiceConsumer
proc initInputAutomationRobotServiceConsumer*(this: InputAutomationRobotServiceConsumer, bundleContext: BundleContext)

import bundle/input/automation/robot/InputAutomationRobotServiceInterface as InputAutomationRobotServiceInterfaceModule
export InputAutomationRobotServiceInterfaceModule
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotOSGIServiceVisitor as InputAutomationRobotOSGIServiceVisitorModule
export InputAutomationRobotOSGIServiceVisitorModule


proc initInputAutomationRobotServiceConsumer*(this: InputAutomationRobotServiceConsumer, bundleContext: BundleContext) =
        initInputAutomationServiceConsumer(this, "InputAutomationRobotServiceInterface".getName(), bundleContext, newInputAutomationRobotOSGIServiceVisitor())

proc newInputAutomationRobotServiceConsumer*(bundleContext: BundleContext): InputAutomationRobotServiceConsumer =
    result = jnewNamed(InputAutomationRobotServiceConsumer(), "org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer")
    initInputAutomationRobotServiceConsumer(result, bundleContext)

when declared(newInputAutomationRobotServiceConsumerHook1):
    newInputAutomationRobotServiceConsumerHook1 = proc (bundleContext: BundleContext): InputAutomationServiceConsumer = newInputAutomationRobotServiceConsumer(bundleContext)

