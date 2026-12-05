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
import java/lang/Long as LongModule
export LongModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface as ProfileActionScriptItemInterfaceModule
export ProfileActionScriptItemInterfaceModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface as ProfileActionScriptNodeInterfaceModule
export ProfileActionScriptNodeInterfaceModule
import org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface as ProfileActionScriptProcessorInterfaceModule
export ProfileActionScriptProcessorInterfaceModule
import org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface as CustomTreeNodeInterfaceModule
export CustomTreeNodeInterfaceModule

type
    ProfileActionScriptConditionInterface* = ref object of ProfileActionScriptNodeInterface

converter jAsCustomTreeNodeInterface*(value: ProfileActionScriptConditionInterface): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsMutableTreeNode*(value: ProfileActionScriptConditionInterface): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsProfileActionScriptItemInterface*(value: ProfileActionScriptConditionInterface): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newProfileActionScriptConditionInterface*(): ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface()



method addProcessor*(this: ProfileActionScriptConditionInterface, profileActionProcessorInterface: ProfileActionScriptProcessorInterface) {.base.} =
        raise newJException("AbstractMethodError", "addProcessor")

method removeProcessor*(this: ProfileActionScriptConditionInterface, profileActionProcessorInterface: ProfileActionScriptProcessorInterface) {.base.} =
        raise newJException("AbstractMethodError", "removeProcessor")

method shouldProcess*(this: ProfileActionScriptConditionInterface, frame: int64): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "shouldProcess")

