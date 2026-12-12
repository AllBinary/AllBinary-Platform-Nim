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
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotInterfaceWrapper as InputAutomationRobotInterfaceWrapperModule
export InputAutomationRobotInterfaceWrapperModule

type
    InputAutomationRobotChangeEvent* = ref object of JObject
        inputAutomationRobotInterfaceWrapper*: InputAutomationRobotInterfaceWrapper

proc newInputAutomationRobotChangeEvent*(inputAutomationRobotInterfaceWrapper: InputAutomationRobotInterfaceWrapper): InputAutomationRobotChangeEvent
proc initInputAutomationRobotChangeEvent*(this: InputAutomationRobotChangeEvent, inputAutomationRobotInterfaceWrapper: InputAutomationRobotInterfaceWrapper)
method getInputAutomationRobotInterfaceWrapper*(this: InputAutomationRobotChangeEvent): InputAutomationRobotInterfaceWrapper {.base, discardable.}
method setInputAutomationRobotInterfaceWrapper*(this: InputAutomationRobotChangeEvent, inputAutomationRobotInterfaceWrapper: InputAutomationRobotInterfaceWrapper) {.base.}



# Java field initializers run after the base initializer
proc initFieldsInputAutomationRobotChangeEvent(this: InputAutomationRobotChangeEvent) =
    
    discard

proc initInputAutomationRobotChangeEvent*(this: InputAutomationRobotChangeEvent, inputAutomationRobotInterfaceWrapper: InputAutomationRobotInterfaceWrapper) =
        this.initFieldsInputAutomationRobotChangeEvent()
        this.setInputAutomationRobotInterfaceWrapper(inputAutomationRobotInterfaceWrapper)

proc newInputAutomationRobotChangeEvent*(inputAutomationRobotInterfaceWrapper: InputAutomationRobotInterfaceWrapper): InputAutomationRobotChangeEvent =
    result = jnewNamed(InputAutomationRobotChangeEvent(), "org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent")
    initInputAutomationRobotChangeEvent(result, inputAutomationRobotInterfaceWrapper)

method getInputAutomationRobotInterfaceWrapper*(this: InputAutomationRobotChangeEvent): InputAutomationRobotInterfaceWrapper {.base, discardable.} =
        return this.inputAutomationRobotInterfaceWrapper

method setInputAutomationRobotInterfaceWrapper*(this: InputAutomationRobotChangeEvent, inputAutomationRobotInterfaceWrapper: InputAutomationRobotInterfaceWrapper) {.base.} =
        this.inputAutomationRobotInterfaceWrapper = inputAutomationRobotInterfaceWrapper

