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
import org/allbinary/osgi/OSGIServiceInterface as OSGIServiceInterfaceModule
export OSGIServiceInterfaceModule

type
    InputAutomationModuleServiceInterface* = ref object of OSGIServiceInterface

proc newInputAutomationModuleServiceInterface*(): InputAutomationModuleServiceInterface = InputAutomationModuleServiceInterface()



method getInputAutomationModuleInterfaceArray*(this: InputAutomationModuleServiceInterface): JArray[InputAutomationModuleFactoryInterface] {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInputAutomationModuleInterfaceArray")

