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
import org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputInterface as ProfileActionScriptInputInterfaceModule
export ProfileActionScriptInputInterfaceModule
import org/allbinary/input/automation/actions/script/condition/processors/input/Point as PointModule
export PointModule

type
    MouseActionScriptInputInterface* = ref object of ProfileActionScriptInputInterface

proc newMouseActionScriptInputInterface*(): MouseActionScriptInputInterface = MouseActionScriptInputInterface()



method setPoint*(this: MouseActionScriptInputInterface, point: Point) =
        raise newJException("AbstractMethodError", "setPoint")

method getPoint*(this: MouseActionScriptInputInterface): Point {.discardable.} =
        raise newJException("AbstractMethodError", "getPoint")

method getButtonClicks*(this: MouseActionScriptInputInterface): int32 {.discardable.} =
        raise newJException("AbstractMethodError", "getButtonClicks")

method setButtonClicks*(this: MouseActionScriptInputInterface, buttons: int32) =
        raise newJException("AbstractMethodError", "setButtonClicks")

method log*(this: MouseActionScriptInputInterface) =
        raise newJException("AbstractMethodError", "log")

