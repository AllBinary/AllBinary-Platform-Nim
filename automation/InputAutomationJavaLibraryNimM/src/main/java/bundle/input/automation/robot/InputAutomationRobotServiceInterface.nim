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
# package bundle.input.automation.robot

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/osgi/OSGIServiceInterface as OSGIServiceInterfaceModule
export OSGIServiceInterfaceModule

type
    InputAutomationRobotServiceInterface* = ref object of OSGIServiceInterface

proc newInputAutomationRobotServiceInterface*(): InputAutomationRobotServiceInterface = InputAutomationRobotServiceInterface()



method getInputRobotInterfaceArray*(this: InputAutomationRobotServiceInterface): JArray[InputRobotInterface] {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInputRobotInterfaceArray")

