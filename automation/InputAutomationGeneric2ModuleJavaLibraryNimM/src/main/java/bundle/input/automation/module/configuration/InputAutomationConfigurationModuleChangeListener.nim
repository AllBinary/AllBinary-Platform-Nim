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
# package bundle.input.automation.module.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/configuration/InputAutomationConfigurationModuleChangeEvent as InputAutomationConfigurationModuleChangeEventModule
export InputAutomationConfigurationModuleChangeEventModule

type
    InputAutomationConfigurationModuleChangeListener* = ref object of JObject

proc newInputAutomationConfigurationModuleChangeListener*(): InputAutomationConfigurationModuleChangeListener = InputAutomationConfigurationModuleChangeListener()



method onAdd*(this: InputAutomationConfigurationModuleChangeListener, inputAutomationConfigurationChangeEvent: InputAutomationConfigurationModuleChangeEvent) {.base.} =
        raise newJException("AbstractMethodError", "onAdd")

method onRemove*(this: InputAutomationConfigurationModuleChangeListener, inputAutomationConfigurationChangeEvent: InputAutomationConfigurationModuleChangeEvent) {.base.} =
        raise newJException("AbstractMethodError", "onRemove")

