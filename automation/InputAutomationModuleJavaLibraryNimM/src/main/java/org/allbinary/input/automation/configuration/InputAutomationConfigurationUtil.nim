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
# package org.allbinary.input.automation.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import org/allbinary/input/automation/configuration/InputAutomationConfigurationModuleChangeEvent as InputAutomationConfigurationModuleChangeEventModule
export InputAutomationConfigurationModuleChangeEventModule

type
    InputAutomationConfigurationUtil* = ref object of JObject

proc newInputAutomationConfigurationUtil*(): InputAutomationConfigurationUtil
proc initInputAutomationConfigurationUtil*(this: InputAutomationConfigurationUtil)
proc getChangeEvent*(t: typedesc[InputAutomationConfigurationUtil], inputAutomationModuleInterface: InputAutomationModuleFactoryInterface): InputAutomationConfigurationModuleChangeEvent {.discardable.}

import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration as InputAutomationModuleConfigurationModule
export InputAutomationModuleConfigurationModule


proc initInputAutomationConfigurationUtil*(this: InputAutomationConfigurationUtil) =
        discard
        discard

proc newInputAutomationConfigurationUtil*(): InputAutomationConfigurationUtil =
    result = jnewNamed(InputAutomationConfigurationUtil(), "org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil")
    initInputAutomationConfigurationUtil(result)

proc getChangeEvent*(t: typedesc[InputAutomationConfigurationUtil], inputAutomationModuleInterface: InputAutomationModuleFactoryInterface): InputAutomationConfigurationModuleChangeEvent {.discardable.} =
        var inputAutomationModuleConfiguration: InputAutomationModuleConfiguration = newInputAutomationModuleConfiguration(inputAutomationModuleInterface)
        var inputAutomationConfigurationModuleChangeEvent: InputAutomationConfigurationModuleChangeEvent = newInputAutomationConfigurationModuleChangeEvent(inputAutomationModuleConfiguration)
        return inputAutomationConfigurationModuleChangeEvent

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationConfigurationUtil() {.used.} =
        discard InputAutomationConfigurationUtil.getChangeEvent(default(InputAutomationModuleFactoryInterface))


