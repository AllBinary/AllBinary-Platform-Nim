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
# package org.allbinary.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/InputAutomationActionInterface as InputAutomationActionInterfaceModule
export InputAutomationActionInterfaceModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule

type
    GenericInputAutomationAction* = ref object of InputAutomationActionInterface

proc newGenericInputAutomationAction*(): GenericInputAutomationAction
proc initGenericInputAutomationAction*(this: GenericInputAutomationAction)
method test*(this: GenericInputAutomationAction) {.base.}
method getInputRobotInterfaceArray*(this: GenericInputAutomationAction): JArray[InputRobotInterface] {.base, discardable.}



proc initGenericInputAutomationAction*(this: GenericInputAutomationAction) =
        discard
        discard

proc newGenericInputAutomationAction*(): GenericInputAutomationAction =
    result = jnewNamed(GenericInputAutomationAction(), "org.allbinary.input.automation.module.generic.GenericInputAutomationAction")
    initGenericInputAutomationAction(result)

method test*(this: GenericInputAutomationAction) {.base.} =
        discard

method getInputRobotInterfaceArray*(this: GenericInputAutomationAction): JArray[InputRobotInterface] {.base, discardable.} =
        return nil

