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
import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration as InputAutomationModuleConfigurationModule
export InputAutomationModuleConfigurationModule

type
    InputAutomationConfigurationModuleChangeEvent* = ref object of JObject
        inputAutomationModuleConfiguration*: InputAutomationModuleConfiguration

proc newInputAutomationConfigurationModuleChangeEvent*(inputAutomationModuleConfiguration: InputAutomationModuleConfiguration): InputAutomationConfigurationModuleChangeEvent
proc initInputAutomationConfigurationModuleChangeEvent*(this: InputAutomationConfigurationModuleChangeEvent, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration)
method getInputAutomationModuleConfiguration*(this: InputAutomationConfigurationModuleChangeEvent): InputAutomationModuleConfiguration {.base, discardable.}
method setInputAutomationModuleConfiguration*(this: InputAutomationConfigurationModuleChangeEvent, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.}



# Java field initializers run after the base initializer
proc initFieldsInputAutomationConfigurationModuleChangeEvent(this: InputAutomationConfigurationModuleChangeEvent) =
    
    discard

proc initInputAutomationConfigurationModuleChangeEvent*(this: InputAutomationConfigurationModuleChangeEvent, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) =
        this.initFieldsInputAutomationConfigurationModuleChangeEvent()
        this.setInputAutomationModuleConfiguration(inputAutomationModuleConfiguration)

proc newInputAutomationConfigurationModuleChangeEvent*(inputAutomationModuleConfiguration: InputAutomationModuleConfiguration): InputAutomationConfigurationModuleChangeEvent =
    result = jnewNamed(InputAutomationConfigurationModuleChangeEvent(), "org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent")
    initInputAutomationConfigurationModuleChangeEvent(result, inputAutomationModuleConfiguration)

method getInputAutomationModuleConfiguration*(this: InputAutomationConfigurationModuleChangeEvent): InputAutomationModuleConfiguration {.base, discardable.} =
        return this.inputAutomationModuleConfiguration

method setInputAutomationModuleConfiguration*(this: InputAutomationConfigurationModuleChangeEvent, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.} =
        this.inputAutomationModuleConfiguration = inputAutomationModuleConfiguration

