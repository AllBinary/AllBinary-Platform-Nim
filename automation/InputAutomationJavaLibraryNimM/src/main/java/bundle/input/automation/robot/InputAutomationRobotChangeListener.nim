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
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotChangeEvent as InputAutomationRobotChangeEventModule
export InputAutomationRobotChangeEventModule

type
    InputAutomationRobotChangeListener* = ref object of JObject

proc newInputAutomationRobotChangeListener*(): InputAutomationRobotChangeListener = InputAutomationRobotChangeListener()



method onAdd*(this: InputAutomationRobotChangeListener, inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent) {.base.} =
        raise newJException("AbstractMethodError", "onAdd")

method onRemove*(this: InputAutomationRobotChangeListener, inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent) {.base.} =
        raise newJException("AbstractMethodError", "onRemove")

