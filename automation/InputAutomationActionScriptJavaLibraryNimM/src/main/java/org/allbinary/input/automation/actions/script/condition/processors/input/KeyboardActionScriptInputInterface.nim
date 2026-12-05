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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputInterface as ProfileActionScriptInputInterfaceModule
export ProfileActionScriptInputInterfaceModule

type
    KeyboardActionScriptInputInterface* = ref object of ProfileActionScriptInputInterface

proc newKeyboardActionScriptInputInterface*(): KeyboardActionScriptInputInterface = KeyboardActionScriptInputInterface()



method getDelayBetweenKeys*(this: KeyboardActionScriptInputInterface): int32 {.discardable.} =
        raise newJException("AbstractMethodError", "getDelayBetweenKeys")

method getKeyArray*(this: KeyboardActionScriptInputInterface): JArray[int32] {.discardable.} =
        raise newJException("AbstractMethodError", "getKeyArray")

method isPress*(this: KeyboardActionScriptInputInterface): bool {.discardable.} =
        raise newJException("AbstractMethodError", "isPress")

method isRelease*(this: KeyboardActionScriptInputInterface): bool {.discardable.} =
        raise newJException("AbstractMethodError", "isRelease")

method isNormal*(this: KeyboardActionScriptInputInterface): bool {.discardable.} =
        raise newJException("AbstractMethodError", "isNormal")

method setPress*(this: KeyboardActionScriptInputInterface, press: bool) =
        raise newJException("AbstractMethodError", "setPress")

method setRelease*(this: KeyboardActionScriptInputInterface, release: bool) =
        raise newJException("AbstractMethodError", "setRelease")

method setNormal*(this: KeyboardActionScriptInputInterface) =
        raise newJException("AbstractMethodError", "setNormal")

method getText*(this: KeyboardActionScriptInputInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "getText")

method setText*(this: KeyboardActionScriptInputInterface, text: string) =
        raise newJException("AbstractMethodError", "setText")

method log*(this: KeyboardActionScriptInputInterface) =
        raise newJException("AbstractMethodError", "log")

