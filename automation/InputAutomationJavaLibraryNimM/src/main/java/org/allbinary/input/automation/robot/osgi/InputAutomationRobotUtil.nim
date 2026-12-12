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
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotChangeEvent as InputAutomationRobotChangeEventModule
export InputAutomationRobotChangeEventModule

type
    InputAutomationRobotUtil* = ref object of JObject

proc newInputAutomationRobotUtil*(): InputAutomationRobotUtil
proc initInputAutomationRobotUtil*(this: InputAutomationRobotUtil)
proc getChangeEvent*(t: typedesc[InputAutomationRobotUtil], inputRobotInterface: InputRobotInterface): InputAutomationRobotChangeEvent {.discardable.}

import org/allbinary/input/automation/robot/osgi/InputAutomationRobotInterfaceWrapper as InputAutomationRobotInterfaceWrapperModule
export InputAutomationRobotInterfaceWrapperModule


proc initInputAutomationRobotUtil*(this: InputAutomationRobotUtil) =
        discard
        discard

proc newInputAutomationRobotUtil*(): InputAutomationRobotUtil =
    result = jnewNamed(InputAutomationRobotUtil(), "org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil")
    initInputAutomationRobotUtil(result)

proc getChangeEvent*(t: typedesc[InputAutomationRobotUtil], inputRobotInterface: InputRobotInterface): InputAutomationRobotChangeEvent {.discardable.} =
        var inputAutomationRobotInterfaceWrapper: InputAutomationRobotInterfaceWrapper = newInputAutomationRobotInterfaceWrapper(inputRobotInterface)
        var inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent = newInputAutomationRobotChangeEvent(inputAutomationRobotInterfaceWrapper)
        return inputAutomationRobotChangeEvent

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationRobotUtil() {.used.} =
        discard InputAutomationRobotUtil.getChangeEvent(default(InputRobotInterface))


