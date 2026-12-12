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
import bundle/input/automation/robot/InputAutomationRobotServiceInterface as InputAutomationRobotServiceInterfaceModule
export InputAutomationRobotServiceInterfaceModule

type
    InputAutomationRobotService* = ref object of InputAutomationRobotServiceInterface
        inputRobotInterfaceArray*: JArray[InputRobotInterface]

proc newInputAutomationRobotService*(inputRobotInterfaceArray: JArray[InputRobotInterface]): InputAutomationRobotService
proc initInputAutomationRobotService*(this: InputAutomationRobotService, inputRobotInterfaceArray: JArray[InputRobotInterface])
method getInputRobotInterfaceArray*(this: InputAutomationRobotService): JArray[InputRobotInterface] {.discardable.}
method setInputRobotInterfaceArray*(this: InputAutomationRobotService, inputRobotInterfaceArray: JArray[InputRobotInterface]) {.base.}



# Java field initializers run after the base initializer
proc initFieldsInputAutomationRobotService(this: InputAutomationRobotService) =
    
    discard

proc initInputAutomationRobotService*(this: InputAutomationRobotService, inputRobotInterfaceArray: JArray[InputRobotInterface]) =
        this.initFieldsInputAutomationRobotService()
        this.setInputRobotInterfaceArray(inputRobotInterfaceArray)

proc newInputAutomationRobotService*(inputRobotInterfaceArray: JArray[InputRobotInterface]): InputAutomationRobotService =
    result = jnewNamed(InputAutomationRobotService(), "bundle.input.automation.robot.InputAutomationRobotService")
    initInputAutomationRobotService(result, inputRobotInterfaceArray)

method getInputRobotInterfaceArray*(this: InputAutomationRobotService): JArray[InputRobotInterface] {.discardable.} =
        return this.inputRobotInterfaceArray

method setInputRobotInterfaceArray*(this: InputAutomationRobotService, inputRobotInterfaceArray: JArray[InputRobotInterface]) {.base.} =
        this.inputRobotInterfaceArray = inputRobotInterfaceArray

