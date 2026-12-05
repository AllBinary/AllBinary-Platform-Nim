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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AlwaysActionScriptConditionInterface* = ref object of JObject

proc newAlwaysActionScriptConditionInterface*(): AlwaysActionScriptConditionInterface = AlwaysActionScriptConditionInterface()



method setIsOn*(this: AlwaysActionScriptConditionInterface, isOn: bool) {.base.} =
        raise newJException("AbstractMethodError", "setIsOn")

method isIsOn*(this: AlwaysActionScriptConditionInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isIsOn")

method log*(this: AlwaysActionScriptConditionInterface) {.base.} =
        raise newJException("AbstractMethodError", "log")

