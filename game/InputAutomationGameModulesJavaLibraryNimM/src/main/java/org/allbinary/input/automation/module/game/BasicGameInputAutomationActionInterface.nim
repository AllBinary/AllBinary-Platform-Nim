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
# package org.allbinary.input.automation.module.game

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/InputAutomationActionInterface as InputAutomationActionInterfaceModule
export InputAutomationActionInterfaceModule
import org/allbinary/input/automation/module/game/Rectangle as RectangleModule
export RectangleModule

type
    BasicGameInputAutomationActionInterface* = ref object of InputAutomationActionInterface

proc newBasicGameInputAutomationActionInterface*(): BasicGameInputAutomationActionInterface = BasicGameInputAutomationActionInterface()



method attack*(this: BasicGameInputAutomationActionInterface, rectangle: Rectangle) {.base.} =
        raise newJException("AbstractMethodError", "attack")

method target*(this: BasicGameInputAutomationActionInterface, rectangle: Rectangle) {.base.} =
        raise newJException("AbstractMethodError", "target")

