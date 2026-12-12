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
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule

type
    InputAutomationRobotInterfaceWrapper* = ref object of JObject
        inputRobotInterface*: InputRobotInterface

proc newInputAutomationRobotInterfaceWrapper*(inputRobotInterface: InputRobotInterface): InputAutomationRobotInterfaceWrapper
proc initInputAutomationRobotInterfaceWrapper*(this: InputAutomationRobotInterfaceWrapper, inputRobotInterface: InputRobotInterface)
method getInputRobotInterface*(this: InputAutomationRobotInterfaceWrapper): InputRobotInterface {.base, discardable.}
method setInputRobotInterface*(this: InputAutomationRobotInterfaceWrapper, inputRobotInterface: InputRobotInterface) {.base.}



# Java field initializers run after the base initializer
proc initFieldsInputAutomationRobotInterfaceWrapper(this: InputAutomationRobotInterfaceWrapper) =
    
    discard

proc initInputAutomationRobotInterfaceWrapper*(this: InputAutomationRobotInterfaceWrapper, inputRobotInterface: InputRobotInterface) =
        this.initFieldsInputAutomationRobotInterfaceWrapper()
        this.setInputRobotInterface(inputRobotInterface)

proc newInputAutomationRobotInterfaceWrapper*(inputRobotInterface: InputRobotInterface): InputAutomationRobotInterfaceWrapper =
    result = jnewNamed(InputAutomationRobotInterfaceWrapper(), "org.allbinary.input.automation.robot.osgi.InputAutomationRobotInterfaceWrapper")
    initInputAutomationRobotInterfaceWrapper(result, inputRobotInterface)

method getInputRobotInterface*(this: InputAutomationRobotInterfaceWrapper): InputRobotInterface {.base, discardable.} =
        return this.inputRobotInterface

method setInputRobotInterface*(this: InputAutomationRobotInterfaceWrapper, inputRobotInterface: InputRobotInterface) {.base.} =
        this.inputRobotInterface = inputRobotInterface

