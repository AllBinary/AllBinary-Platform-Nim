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
# package org.allbinary.input.automation.actions.script.condition.processors.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface as ProfileActionScriptProcessorInterfaceModule
export ProfileActionScriptProcessorInterfaceModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule

type
    ProfileActionScriptInputInterface* = ref object of ProfileActionScriptProcessorInterface

proc newProfileActionScriptInputInterface*(): ProfileActionScriptInputInterface = ProfileActionScriptInputInterface()



method setInputRobotInterface*(this: ProfileActionScriptInputInterface, inputRobotInterface: InputRobotInterface) =
        raise newJException("AbstractMethodError", "setInputRobotInterface")

method getInputRobotInterface*(this: ProfileActionScriptInputInterface): InputRobotInterface {.discardable.} =
        raise newJException("AbstractMethodError", "getInputRobotInterface")

method getTime*(this: ProfileActionScriptInputInterface): int32 {.discardable.} =
        raise newJException("AbstractMethodError", "getTime")

method setTime*(this: ProfileActionScriptInputInterface, time: int32) =
        raise newJException("AbstractMethodError", "setTime")

