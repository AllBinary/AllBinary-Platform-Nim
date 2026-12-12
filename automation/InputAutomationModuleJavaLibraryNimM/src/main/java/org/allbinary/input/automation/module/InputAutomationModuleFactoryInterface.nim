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
# package org.allbinary.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule
import org/allbinary/input/automation/module/JPanel as JPanelModule
export JPanelModule

type
    InputAutomationModuleFactoryInterface* = ref object of JObject

proc newInputAutomationModuleFactoryInterface*(): InputAutomationModuleFactoryInterface
method getName*(this: InputAutomationModuleFactoryInterface): string {.base, discardable.}
method getConfigurationJPanel*(this: InputAutomationModuleFactoryInterface): JPanel {.base, discardable.}
method getHelpSet*(this: InputAutomationModuleFactoryInterface): HelpSet {.base, discardable.}
method getInstance*(this: InputAutomationModuleFactoryInterface): RunnableInterface {.base, discardable.}



proc initInputAutomationModuleFactoryInterface*(this: InputAutomationModuleFactoryInterface) =
    discard

proc newInputAutomationModuleFactoryInterface*(): InputAutomationModuleFactoryInterface =
    result = jnewNamed(InputAutomationModuleFactoryInterface(), "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface")
    initInputAutomationModuleFactoryInterface(result)

method getName*(this: InputAutomationModuleFactoryInterface): string {.base, discardable.} =
        return ""

method getConfigurationJPanel*(this: InputAutomationModuleFactoryInterface): JPanel {.base, discardable.} =
        return nil

method getHelpSet*(this: InputAutomationModuleFactoryInterface): HelpSet {.base, discardable.} =
        return nil

method getInstance*(this: InputAutomationModuleFactoryInterface): RunnableInterface {.base, discardable.} =
        return nil

