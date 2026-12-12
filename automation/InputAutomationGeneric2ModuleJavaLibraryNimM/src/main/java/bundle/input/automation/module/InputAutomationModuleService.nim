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
# package bundle.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import bundle/input/automation/module/InputAutomationModuleServiceInterface as InputAutomationModuleServiceInterfaceModule
export InputAutomationModuleServiceInterfaceModule

type
    InputAutomationModuleService* = ref object of InputAutomationModuleServiceInterface
        inputAutomationModuleInterfaceArray*: JArray[InputAutomationModuleFactoryInterface]

proc newInputAutomationModuleService*(inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface]): InputAutomationModuleService
proc initInputAutomationModuleService*(this: InputAutomationModuleService, inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface])
method getInputAutomationModuleInterfaceArray*(this: InputAutomationModuleService): JArray[InputAutomationModuleFactoryInterface] {.discardable.}
method setInputAutomationModuleInterfaceArray*(this: InputAutomationModuleService, inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface]) {.base.}



# Java field initializers run after the base initializer
proc initFieldsInputAutomationModuleService(this: InputAutomationModuleService) =
    
    discard

proc initInputAutomationModuleService*(this: InputAutomationModuleService, inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface]) =
        this.initFieldsInputAutomationModuleService()
        this.setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray)

proc newInputAutomationModuleService*(inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface]): InputAutomationModuleService =
    result = jnewNamed(InputAutomationModuleService(), "bundle.input.automation.module.InputAutomationModuleService")
    initInputAutomationModuleService(result, inputAutomationModuleInterfaceArray)

method getInputAutomationModuleInterfaceArray*(this: InputAutomationModuleService): JArray[InputAutomationModuleFactoryInterface] {.discardable.} =
        return this.inputAutomationModuleInterfaceArray

method setInputAutomationModuleInterfaceArray*(this: InputAutomationModuleService, inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface]) {.base.} =
        this.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray

